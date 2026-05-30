Add-Type -AssemblyName System.Windows.Forms
Add-Type -AssemblyName System.Drawing

[System.Windows.Forms.Application]::EnableVisualStyles()

$script:serial = New-Object System.IO.Ports.SerialPort
$script:serial.ReadTimeout = 100
$script:serial.WriteTimeout = 300
$script:lastReadBlocks = @{}
$script:curveOpen = New-Object 'System.UInt16[]' 100
$script:curveClosed = New-Object 'System.UInt16[]' 100
$script:isCurveDragging = $false
$script:isUpdatingCurveGrid = $false
$script:lastDragIndex = -1
$script:lastDragValue = 0
$script:lastGridScrollIndex = -1
$script:dragSmoothAlpha = 0.45
$script:dragSmoothRadius = 5
$script:dragSmoothPasses = 3
$script:strokeMinIdx = 100
$script:strokeMaxIdx = -1

$script:paramSpecs = @(
    'Start_duty 启动占空比（默认 240 = 30%）',
    'Stop_duty 停转占空比（默认 48 = 6%）',
    'Low_speed 低速阈值（默认 160 = 20%）',
    'Slow_start 软启动系数（默认 171，约 0.85）',
    'Re_speed 再启动速度阈值（默认 0）',
    'Retime 延时参数（默认 200，约 5 秒）',
    'Lim_current 过流保护阈值（默认 481）',
    'Adva_phase 相位提前角（默认 15）',
    'Single_frequency FG 分频系数（默认 1）',
    'Single 停转模式（0 = 停转）',
    'Dir 方向控制（默认 1）',
    'Restr 限速使能（0 = 不限速）',
    'Open_close 开环/闭环（0 = 开环）',
    'FR_single FG/RD 输出模式（0 = RD）',
    'Over_current 过流保护使能（0 = 关闭）',
    'Cw_ccw 正反转使能（0 = 关闭）',
    'Pwm_adj PWM 调速选择（0 = PWM）',
    'Curve_table 自定义曲线使能（0 = 关闭）',
    'Check 参数校验和（默认 0x0B81 = 2945）',
    'Y_date 出厂日期（保留）'
)

function Write-Log {
    param([string]$msg)
    $ts = (Get-Date).ToString('HH:mm:ss.fff')
    $script:txtLog.AppendText("[$ts] $msg`r`n")
    $script:txtLog.SelectionStart = $script:txtLog.TextLength
    $script:txtLog.ScrollToCaret()
}

function Get-PortNames {
    [System.IO.Ports.SerialPort]::GetPortNames() | Sort-Object
}

function Build-ReadFrame {
    param([byte]$addr)
    return [byte[]](0xAA,0x01,$addr,0x55)
}

function Build-WriteFrame {
    param([byte]$addr,[UInt16[]]$values)
    if($values.Count -ne 20){ throw '写入数据必须为 20 个 uint16 参数。' }
    $bytes = New-Object System.Collections.Generic.List[byte]
    $bytes.Add(0xAA)
    $bytes.Add(0x02)
    $bytes.Add($addr)
    foreach($v in $values){
        $bytes.Add([byte](($v -shr 8) -band 0xFF))
        $bytes.Add([byte]($v -band 0xFF))
    }
    $bytes.Add(0x55)
    return $bytes.ToArray()
}

function Try-ParseReadResponse {
    param([byte[]]$buf,[byte]$addr)
    $need = 44
    if(-not $buf -or $buf.Length -lt $need){ return $null }
    for($i=0; $i -le $buf.Length-$need; $i++){
        if($buf[$i] -ne 0xBB){ continue }
        if($buf[$i+1] -ne 0x01){ continue }
        if($buf[$i+2] -ne $addr){ continue }
        if($buf[$i+43] -ne 0x55){ continue }
        $vals = New-Object 'System.UInt16[]' 20
        $p = $i + 3
        for($k=0; $k -lt 20; $k++){
            $hi = [UInt16]$buf[$p++]
            $lo = [UInt16]$buf[$p++]
            $vals[$k] = [UInt16](($hi -shl 8) -bor $lo)
        }
        return $vals
    }
    return $null
}

function Try-ParseWriteAck {
    param([byte[]]$buf,[byte]$addr)
    if(-not $buf -or $buf.Length -lt 4){ return $false }
    for($i=0; $i -le $buf.Length-4; $i++){
        if($buf[$i] -eq 0xBB -and $buf[$i+1] -eq 0x02 -and $buf[$i+2] -eq $addr -and $buf[$i+3] -eq 0x55){
            return $true
        }
    }
    return $false
}

function Invoke-Exchange {
    param(
        [byte[]]$frame,
        [ScriptBlock]$parse,
        [int]$totalTimeoutMs,
        [int]$intervalMs,
        [string]$desc
    )

    $sw = [System.Diagnostics.Stopwatch]::StartNew()
    $tryCount = 0
    while($sw.ElapsedMilliseconds -lt $totalTimeoutMs){
        $tryCount++
        try {
            $script:serial.DiscardInBuffer()
            $script:serial.Write($frame,0,$frame.Length)
        } catch {
            throw "串口发送失败: $($_.Exception.Message)"
        }

        $chunk = New-Object System.Collections.Generic.List[byte]
        $inner = [System.Diagnostics.Stopwatch]::StartNew()
        while($inner.ElapsedMilliseconds -lt $intervalMs){
            $n = $script:serial.BytesToRead
            if($n -gt 0){
                $tmp = New-Object byte[] $n
                $read = $script:serial.Read($tmp,0,$tmp.Length)
                for($i=0;$i -lt $read;$i++){ $chunk.Add($tmp[$i]) }
                $parsed = & $parse $chunk.ToArray()
                if($parsed -ne $null -and $parsed -ne $false){
                    Write-Log "$desc 成功（第 $tryCount 次尝试）。"
                    return $parsed
                }
            }
            Start-Sleep -Milliseconds 2
        }
    }

    return $null
}

function Get-RetryWindowMs {
    $retryMs = 0
    if(-not [int]::TryParse($script:txtRetry.Text,[ref]$retryMs)){ throw '重试窗口格式错误。' }
    if($retryMs -lt 50){ throw '重试窗口建议不小于 50ms。' }
    return $retryMs
}

function Read-BlockFromChip {
    param([byte]$addr,[int]$retryMs)
    $frame = Build-ReadFrame -addr $addr
    Write-Log ("发送读取帧 addr=$addr : " + (($frame | ForEach-Object { $_.ToString('X2') }) -join ' '))
    $vals = Invoke-Exchange -frame $frame -parse { param($buf) Try-ParseReadResponse -buf $buf -addr $addr } -totalTimeoutMs $retryMs -intervalMs 60 -desc "读取 addr=$addr"
    if($vals -eq $null){ throw "读取 addr=$addr 超时或响应无效。" }
    $script:lastReadBlocks[$addr] = $vals
    return $vals
}

function Write-BlockToChip {
    param([byte]$addr,[UInt16[]]$values,[int]$retryMs)
    $frame = Build-WriteFrame -addr $addr -values $values
    Write-Log ("发送写入帧 addr=$addr : " + (($frame | ForEach-Object { $_.ToString('X2') }) -join ' '))
    $ack = Invoke-Exchange -frame $frame -parse { param($buf) Try-ParseWriteAck -buf $buf -addr $addr } -totalTimeoutMs $retryMs -intervalMs 60 -desc "写入 addr=$addr"
    if(-not $ack){ throw "写入 addr=$addr 超时或确认帧无效。" }
    Write-Log "接收写入确认: addr=$addr"
}

function Read-ParamGridValues {
    $arr = New-Object 'System.UInt16[]' 20
    for($i=0; $i -lt 20; $i++){
        $txt = [string]$script:gridParam.Rows[$i].Cells[2].Value
        if([string]::IsNullOrWhiteSpace($txt)){ $txt = '0' }
        $num = 0
        if(-not [int]::TryParse($txt,[ref]$num)){ throw "第 $($i+1) 行数值不是整数。" }
        if($num -lt 0 -or $num -gt 65535){ throw "第 $($i+1) 行数值超出范围 0..65535。" }
        $arr[$i] = [UInt16]$num
    }
    return $arr
}

function Fill-ParamGridValues {
    param([UInt16[]]$vals)
    if($vals.Count -ne 20){ return }
    for($i=0; $i -lt 20; $i++){
        $script:gridParam.Rows[$i].Cells[2].Value = [int]$vals[$i]
    }
}

function Get-ActiveCurve {
    if($script:cmbCurveMode.SelectedIndex -eq 1){ return ,$script:curveClosed }
    return ,$script:curveOpen
}

function Set-ActiveCurve {
    param([UInt16[]]$vals)
    if($vals.Count -ne 100){ throw '曲线数据必须为 100 点。' }
    $copy = New-Object 'System.UInt16[]' 100
    [Array]::Copy($vals, $copy, 100)
    if($script:cmbCurveMode.SelectedIndex -eq 1){
        $script:curveClosed = $copy
    } else {
        $script:curveOpen = $copy
    }
}

function Get-ActiveCurveName {
    if($script:cmbCurveMode.SelectedIndex -eq 1){ return '闭环曲线' }
    return '开环曲线'
}

function Get-CurveMaxY {
    $yMax = 0
    if(-not [int]::TryParse($script:txtCurveMax.Text,[ref]$yMax)){ throw '曲线Y轴上限格式错误。' }
    if($yMax -le 0 -or $yMax -gt 65535){ throw '曲线Y轴上限范围应为 1..65535。' }
    return $yMax
}

function Get-CurveMaxYSafe {
    $yMax = 0
    if(-not [int]::TryParse($script:txtCurveMax.Text,[ref]$yMax)){ return 1000 }
    if($yMax -le 0){ return 1000 }
    if($yMax -gt 65535){ return 65535 }
    return $yMax
}

function Refresh-CurveGrid {
    $arr = Get-ActiveCurve
    $script:isUpdatingCurveGrid = $true
    try {
        for($i=0; $i -lt 100; $i++){
            $script:gridCurve.Rows[$i].Cells[1].Value = [int]$arr[$i]
        }
    } finally {
        $script:isUpdatingCurveGrid = $false
    }
}

function Fill-AnchorsFromCurve {
    $arr = Get-ActiveCurve
    for($i=0; $i -le 10; $i++){
        $pct = $i * 10
        $point = $pct
        if($point -le 0){ $point = 1 }
        if($point -gt 100){ $point = 100 }
        $idx = $point - 1
        $v = [int]$arr[$idx]
        $script:gridAnchor.Rows[$i].Cells[1].Value = $v
    }
}

function Read-Anchors {
    $vals = New-Object 'System.Int32[]' 11
    for($i=0; $i -le 10; $i++){
        $txt = [string]$script:gridAnchor.Rows[$i].Cells[1].Value
        if([string]::IsNullOrWhiteSpace($txt)){ $txt = '0' }
        $num = 0
        if(-not [int]::TryParse($txt,[ref]$num)){ throw "锚点 $($i*10)% 的值不是整数。" }
        if($num -lt 0 -or $num -gt 65535){ throw "锚点 $($i*10)% 的值超出范围 0..65535。" }
        $vals[$i] = $num
    }
    return $vals
}

function Build-CurveFromAnchors {
    $anchors = Read-Anchors
    $arr = New-Object 'System.UInt16[]' 100
    for($x=1; $x -le 100; $x++){
        $seg = [Math]::Floor($x / 10)
        if($seg -ge 10){ $seg = 9 }
        $x0 = $seg * 10
        $x1 = ($seg + 1) * 10
        $y0 = [double]$anchors[$seg]
        $y1 = [double]$anchors[$seg + 1]
        $t = 0.0
        if($x1 -ne $x0){ $t = ([double]$x - [double]$x0) / ([double]$x1 - [double]$x0) }
        $y = [Math]::Round($y0 + ($y1 - $y0) * $t)
        if($y -lt 0){ $y = 0 }
        if($y -gt 65535){ $y = 65535 }
        $arr[$x-1] = [UInt16]$y
    }
    return $arr
}

function Get-CurveBlockValues {
    param([byte]$addr)
    if($addr -lt 1 -or $addr -gt 5){ throw '曲线块地址必须为 1..5。' }
    $arr = Get-ActiveCurve
    $part = New-Object 'System.UInt16[]' 20
    $offset = ([int]$addr - 1) * 20
    [Array]::Copy($arr, $offset, $part, 0, 20)
    return $part
}

function Apply-LocalSmoothing {
    param(
        [UInt16[]]$arr,
        [int]$startIdx,
        [int]$endIdx,
        [int]$radius,
        [double]$alpha
    )
    if($arr.Count -ne 100){ return }
    if($radius -lt 1){ return }
    if($alpha -le 0){ return }
    if($alpha -gt 1){ $alpha = 1 }

    if($startIdx -gt $endIdx){
        $tmp = $startIdx
        $startIdx = $endIdx
        $endIdx = $tmp
    }
    if($startIdx -lt 0){ $startIdx = 0 }
    if($endIdx -gt 99){ $endIdx = 99 }

    $src = New-Object 'System.UInt16[]' 100
    [Array]::Copy($arr, $src, 100)

    for($i=$startIdx; $i -le $endIdx; $i++){
        $sum = 0.0
        $wSum = 0.0
        for($k=-$radius; $k -le $radius; $k++){
            $j = $i + $k
            if($j -lt 0){ $j = 0 }
            if($j -gt 99){ $j = 99 }
            # Triangular kernel: center weight higher, edge weight lower.
            $w = [double](($radius + 1) - [Math]::Abs($k))
            if($w -lt 1){ $w = 1 }
            $sum += $w * [double]$src[$j]
            $wSum += $w
        }
        if($wSum -le 0){ continue }
        $avg = $sum / $wSum
        $orig = [double]$src[$i]
        $val = [Math]::Round($orig * (1.0 - $alpha) + $avg * $alpha)
        if($val -lt 0){ $val = 0 }
        if($val -gt 65535){ $val = 65535 }
        $arr[$i] = [UInt16]$val
    }
}

function Apply-BlockToActiveCurve {
    param([byte]$addr,[UInt16[]]$vals)
    if($addr -lt 1 -or $addr -gt 5){ return }
    if($vals.Count -ne 20){ return }
    $arr = Get-ActiveCurve
    $offset = ([int]$addr - 1) * 20
    [Array]::Copy($vals, 0, $arr, $offset, 20)
}

function Draw-Curve {
    try {
        $arr = Get-ActiveCurve
        $yMax = Get-CurveMaxYSafe
        $w = $script:picCurve.Width
        $h = $script:picCurve.Height
        if($w -le 20 -or $h -le 20){ return }

        $marginLeft = 45
        $marginTop = 18
        $marginRight = 15
        $marginBottom = 28
        $plotW = $w - $marginLeft - $marginRight
        $plotH = $h - $marginTop - $marginBottom
        if($plotW -le 10 -or $plotH -le 10){ return }

        $bmp = New-Object System.Drawing.Bitmap $w, $h
        $g = [System.Drawing.Graphics]::FromImage($bmp)
        try {
            $g.SmoothingMode = [System.Drawing.Drawing2D.SmoothingMode]::HighQuality
            $g.Clear([System.Drawing.Color]::White)

            $axisPen = New-Object System.Drawing.Pen([System.Drawing.Color]::FromArgb(60,60,60),1.2)
            $gridPen = New-Object System.Drawing.Pen([System.Drawing.Color]::FromArgb(225,225,225),1)
            $linePen = New-Object System.Drawing.Pen([System.Drawing.Color]::FromArgb(33,122,255),2.0)
            $anchorBrush = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(220,48,48))
            $txtBrush = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(60,60,60))
            $font = New-Object System.Drawing.Font('Microsoft YaHei',8.5)

            for($i=0; $i -le 10; $i++){
                $x = $marginLeft + [int]([double]$i * $plotW / 10.0)
                $g.DrawLine($gridPen, $x, $marginTop, $x, $marginTop + $plotH)
                $label = ($i * 10).ToString() + '%'
                $g.DrawString($label, $font, $txtBrush, $x - 12, $marginTop + $plotH + 4)
            }

            for($i=0; $i -le 5; $i++){
                $y = $marginTop + [int]([double]$i * $plotH / 5.0)
                $g.DrawLine($gridPen, $marginLeft, $y, $marginLeft + $plotW, $y)
                $vLabel = ([Math]::Round(($yMax * (5 - $i)) / 5.0)).ToString()
                $g.DrawString($vLabel, $font, $txtBrush, 3, $y - 7)
            }

            $g.DrawLine($axisPen, $marginLeft, $marginTop, $marginLeft, $marginTop + $plotH)
            $g.DrawLine($axisPen, $marginLeft, $marginTop + $plotH, $marginLeft + $plotW, $marginTop + $plotH)

            $points = New-Object 'System.Drawing.PointF[]' 100
            for($i=0; $i -lt 100; $i++){
                $x = $marginLeft + ([single]$i * [single]$plotW / 99.0)
                $vy = [double]$arr[$i]
                if($vy -lt 0){ $vy = 0 }
                if($vy -gt $yMax){ $vy = $yMax }
                $y = $marginTop + $plotH - ([single]$vy * [single]$plotH / [single]$yMax)
                $points[$i] = New-Object System.Drawing.PointF($x,$y)
            }
            $g.DrawLines($linePen, $points)

            foreach($pct in 0,10,20,30,40,50,60,70,80,90,100){
                $idx = $pct
                if($idx -le 0){ $idx = 1 }
                if($idx -gt 100){ $idx = 100 }
                $p = $points[$idx-1]
                $g.FillEllipse($anchorBrush, $p.X - 3, $p.Y - 3, 6, 6)
            }

            $g.DrawString("模式: $(Get-ActiveCurveName)    Y上限: $yMax", $font, $txtBrush, $marginLeft + 8, 2)
        } finally {
            $g.Dispose()
        }

        $old = $script:picCurve.Image
        $script:picCurve.Image = $bmp
        if($old -ne $null){ $old.Dispose() }
        $script:picCurve.Refresh()
    } catch {
        Write-Log "曲线绘制失败: $($_.Exception.Message)"
    }
}

function Update-CurvePointByMouse {
    param([int]$mx,[int]$my)
    $arr = Get-ActiveCurve
    $w = $script:picCurve.Width
    $h = $script:picCurve.Height
    $marginLeft = 45
    $marginTop = 18
    $marginRight = 15
    $marginBottom = 28
    $plotW = $w - $marginLeft - $marginRight
    $plotH = $h - $marginTop - $marginBottom
    if($plotW -le 10 -or $plotH -le 10){ return }

    $idx = [Math]::Round((([double]$mx - $marginLeft) * 99.0) / [double]$plotW)
    if($idx -lt 0){ $idx = 0 }
    if($idx -gt 99){ $idx = 99 }

    $yMax = Get-CurveMaxYSafe
    $yNorm = ([double]($marginTop + $plotH - $my)) / [double]$plotH
    if($yNorm -lt 0){ $yNorm = 0 }
    if($yNorm -gt 1){ $yNorm = 1 }
    $val = [Math]::Round($yNorm * $yMax)
    if($val -lt 0){ $val = 0 }
    if($val -gt 65535){ $val = 65535 }

    $script:isUpdatingCurveGrid = $true
    $changedFrom = $idx
    $changedTo = $idx
    try {
        if($script:isCurveDragging -and $script:lastDragIndex -ge 0 -and $script:lastDragIndex -ne $idx){
            $fromIdx = [int]$script:lastDragIndex
            $toIdx = [int]$idx
            $fromVal = [double]$script:lastDragValue
            $toVal = [double]$val
            $step = [Math]::Abs($toIdx - $fromIdx)
            $changedFrom = [Math]::Min($fromIdx, $toIdx)
            $changedTo = [Math]::Max($fromIdx, $toIdx)
            for($k=0; $k -le $step; $k++){
                if($step -eq 0){
                    $j = $fromIdx
                    $yv = $toVal
                } else {
                    if($fromIdx -le $toIdx){
                        $j = $fromIdx + $k
                    } else {
                        $j = $fromIdx - $k
                    }
                    $t = [double]$k / [double]$step
                    $yv = [Math]::Round($fromVal + ($toVal - $fromVal) * $t)
                }
                if($j -lt 0 -or $j -gt 99){ continue }
                if($yv -lt 0){ $yv = 0 }
                if($yv -gt 65535){ $yv = 65535 }
                $arr[$j] = [UInt16]$yv
                $script:gridCurve.Rows[$j].Cells[1].Value = [int]$arr[$j]
            }
        } else {
            $arr[$idx] = [UInt16]$val
            $script:gridCurve.Rows[$idx].Cells[1].Value = [int]$arr[$idx]
        }

        # Keep cursor-follow exact while dragging: do not smooth here.
        # Smoothing is applied on MouseUp to avoid cursor-position lag.
    } finally {
        $script:isUpdatingCurveGrid = $false
    }
    $script:lastDragIndex = $idx
    $script:lastDragValue = [int]$val
    if([Math]::Abs($idx - $script:lastGridScrollIndex) -ge 3){
        $topRow = $idx - 6
        if($topRow -lt 0){ $topRow = 0 }
        if($topRow -gt 99){ $topRow = 99 }
        try { $script:gridCurve.FirstDisplayedScrollingRowIndex = $topRow } catch {}
        $script:lastGridScrollIndex = $idx
    }
    if($idx -lt $script:strokeMinIdx){ $script:strokeMinIdx = $idx }
    if($idx -gt $script:strokeMaxIdx){ $script:strokeMaxIdx = $idx }

    # Force full-table sync so users can see values follow dragging in real time.
    Refresh-CurveGrid
    Fill-AnchorsFromCurve
    $script:gridCurve.Invalidate()
    $script:gridCurve.Update()
    $script:gridAnchor.Refresh()
    Draw-Curve
}

# UI
$form = New-Object System.Windows.Forms.Form
$form.Text = '下位机串口通讯调试工具（AA/BB 帧）'
$form.Size = New-Object System.Drawing.Size(1400,820)
$form.StartPosition = 'CenterScreen'

$lblPort = New-Object System.Windows.Forms.Label
$lblPort.Text = '串口:'
$lblPort.Location = New-Object System.Drawing.Point(15,15)
$lblPort.AutoSize = $true
$form.Controls.Add($lblPort)

$cmbPort = New-Object System.Windows.Forms.ComboBox
$cmbPort.DropDownStyle = 'DropDownList'
$cmbPort.Location = New-Object System.Drawing.Point(60,12)
$cmbPort.Width = 110
$form.Controls.Add($cmbPort)

$btnRefresh = New-Object System.Windows.Forms.Button
$btnRefresh.Text = '刷新'
$btnRefresh.Location = New-Object System.Drawing.Point(180,10)
$btnRefresh.Width = 70
$form.Controls.Add($btnRefresh)

$lblBaud = New-Object System.Windows.Forms.Label
$lblBaud.Text = '波特率:'
$lblBaud.Location = New-Object System.Drawing.Point(270,15)
$lblBaud.AutoSize = $true
$form.Controls.Add($lblBaud)

$txtBaud = New-Object System.Windows.Forms.TextBox
$txtBaud.Text = '9600'
$txtBaud.Location = New-Object System.Drawing.Point(320,12)
$txtBaud.Width = 70
$form.Controls.Add($txtBaud)

$btnOpen = New-Object System.Windows.Forms.Button
$btnOpen.Text = '打开'
$btnOpen.Location = New-Object System.Drawing.Point(405,10)
$btnOpen.Width = 70
$form.Controls.Add($btnOpen)

$btnClose = New-Object System.Windows.Forms.Button
$btnClose.Text = '关闭'
$btnClose.Location = New-Object System.Drawing.Point(483,10)
$btnClose.Width = 70
$form.Controls.Add($btnClose)

$lblAddr = New-Object System.Windows.Forms.Label
$lblAddr.Text = '通用地址(0-5):'
$lblAddr.Location = New-Object System.Drawing.Point(570,15)
$lblAddr.AutoSize = $true
$form.Controls.Add($lblAddr)

$numAddr = New-Object System.Windows.Forms.NumericUpDown
$numAddr.Minimum = 0
$numAddr.Maximum = 5
$numAddr.Value = 0
$numAddr.Location = New-Object System.Drawing.Point(665,12)
$numAddr.Width = 55
$form.Controls.Add($numAddr)

$lblTimeout = New-Object System.Windows.Forms.Label
$lblTimeout.Text = '重试窗口(ms):'
$lblTimeout.Location = New-Object System.Drawing.Point(740,15)
$lblTimeout.AutoSize = $true
$form.Controls.Add($lblTimeout)

$txtRetry = New-Object System.Windows.Forms.TextBox
$txtRetry.Text = '1200'
$txtRetry.Location = New-Object System.Drawing.Point(850,12)
$txtRetry.Width = 70
$form.Controls.Add($txtRetry)

$btnRead = New-Object System.Windows.Forms.Button
$btnRead.Text = '读取当前地址'
$btnRead.Location = New-Object System.Drawing.Point(15,50)
$btnRead.Width = 110
$form.Controls.Add($btnRead)

$btnWrite = New-Object System.Windows.Forms.Button
$btnWrite.Text = '写入当前地址'
$btnWrite.Location = New-Object System.Drawing.Point(135,50)
$btnWrite.Width = 110
$form.Controls.Add($btnWrite)

$btnReadAll = New-Object System.Windows.Forms.Button
$btnReadAll.Text = '读取 0..5'
$btnReadAll.Location = New-Object System.Drawing.Point(255,50)
$btnReadAll.Width = 90
$form.Controls.Add($btnReadAll)

$btnExport = New-Object System.Windows.Forms.Button
$btnExport.Text = '导出 CSV'
$btnExport.Location = New-Object System.Drawing.Point(355,50)
$btnExport.Width = 100
$form.Controls.Add($btnExport)

$btnImport = New-Object System.Windows.Forms.Button
$btnImport.Text = '导入 CSV'
$btnImport.Location = New-Object System.Drawing.Point(465,50)
$btnImport.Width = 100
$form.Controls.Add($btnImport)

$lblHint = New-Object System.Windows.Forms.Label
$lblHint.Text = '说明：地址0是前20个常规参数；地址1~5是100点曲线表（每块20点）。曲线页支持拖动、锚点插值、读写芯片。'
$lblHint.Location = New-Object System.Drawing.Point(15,88)
$lblHint.Size = New-Object System.Drawing.Size(1330,20)
$form.Controls.Add($lblHint)

$tabs = New-Object System.Windows.Forms.TabControl
$tabs.Location = New-Object System.Drawing.Point(15,115)
$tabs.Size = New-Object System.Drawing.Size(920,650)
$form.Controls.Add($tabs)

$tabParam = New-Object System.Windows.Forms.TabPage
$tabParam.Text = '常规参数(20项)'
$tabs.TabPages.Add($tabParam)

$gridParam = New-Object System.Windows.Forms.DataGridView
$gridParam.Location = New-Object System.Drawing.Point(10,10)
$gridParam.Size = New-Object System.Drawing.Size(892,603)
$gridParam.AllowUserToAddRows = $false
$gridParam.AllowUserToDeleteRows = $false
$gridParam.RowHeadersVisible = $false
$gridParam.ColumnCount = 3
$gridParam.Columns[0].Name = '序号'
$gridParam.Columns[0].ReadOnly = $true
$gridParam.Columns[0].Width = 60
$gridParam.Columns[1].Name = '参数说明'
$gridParam.Columns[1].ReadOnly = $true
$gridParam.Columns[1].Width = 580
$gridParam.Columns[2].Name = '数值(uint16)'
$gridParam.Columns[2].Width = 220
for($i=0; $i -lt 20; $i++){
    [void]$gridParam.Rows.Add(($i+1),$script:paramSpecs[$i],0)
}
$tabParam.Controls.Add($gridParam)

$tabCurve = New-Object System.Windows.Forms.TabPage
$tabCurve.Text = '曲线表(100点)'
$tabs.TabPages.Add($tabCurve)

$lblCurveMode = New-Object System.Windows.Forms.Label
$lblCurveMode.Text = '曲线模式:'
$lblCurveMode.Location = New-Object System.Drawing.Point(12,14)
$lblCurveMode.AutoSize = $true
$tabCurve.Controls.Add($lblCurveMode)

$cmbCurveMode = New-Object System.Windows.Forms.ComboBox
$cmbCurveMode.DropDownStyle = 'DropDownList'
$cmbCurveMode.Location = New-Object System.Drawing.Point(80,10)
$cmbCurveMode.Width = 120
[void]$cmbCurveMode.Items.Add('开环（PWM占空比）')
[void]$cmbCurveMode.Items.Add('闭环（目标转速）')
$cmbCurveMode.SelectedIndex = 0
$tabCurve.Controls.Add($cmbCurveMode)

$lblCurveMax = New-Object System.Windows.Forms.Label
$lblCurveMax.Text = 'Y上限:'
$lblCurveMax.Location = New-Object System.Drawing.Point(220,14)
$lblCurveMax.AutoSize = $true
$tabCurve.Controls.Add($lblCurveMax)

$txtCurveMax = New-Object System.Windows.Forms.TextBox
$txtCurveMax.Text = '1000'
$txtCurveMax.Location = New-Object System.Drawing.Point(266,10)
$txtCurveMax.Width = 90
$tabCurve.Controls.Add($txtCurveMax)

$btnCurveReadChip = New-Object System.Windows.Forms.Button
$btnCurveReadChip.Text = '读取芯片曲线(1~5)'
$btnCurveReadChip.Location = New-Object System.Drawing.Point(380,8)
$btnCurveReadChip.Size = New-Object System.Drawing.Size(140,28)
$tabCurve.Controls.Add($btnCurveReadChip)

$btnCurveWriteChip = New-Object System.Windows.Forms.Button
$btnCurveWriteChip.Text = '写入芯片曲线(1~5)'
$btnCurveWriteChip.Location = New-Object System.Drawing.Point(530,8)
$btnCurveWriteChip.Size = New-Object System.Drawing.Size(140,28)
$tabCurve.Controls.Add($btnCurveWriteChip)

$btnCurveClear = New-Object System.Windows.Forms.Button
$btnCurveClear.Text = '清零当前曲线'
$btnCurveClear.Location = New-Object System.Drawing.Point(680,8)
$btnCurveClear.Size = New-Object System.Drawing.Size(115,28)
$tabCurve.Controls.Add($btnCurveClear)

$picCurve = New-Object System.Windows.Forms.PictureBox
$picCurve.Location = New-Object System.Drawing.Point(12,45)
$picCurve.Size = New-Object System.Drawing.Size(600,560)
$picCurve.BorderStyle = 'FixedSingle'
$picCurve.BackColor = [System.Drawing.Color]::White
$picCurve.Cursor = [System.Windows.Forms.Cursors]::Cross
$tabCurve.Controls.Add($picCurve)

$lblDragHint = New-Object System.Windows.Forms.Label
$lblDragHint.Text = '操作：按住鼠标左键可直接拖动曲线；释放后可“从100点回填锚点”。'
$lblDragHint.Location = New-Object System.Drawing.Point(12,612)
$lblDragHint.Size = New-Object System.Drawing.Size(600,20)
$tabCurve.Controls.Add($lblDragHint)

$grpAnchor = New-Object System.Windows.Forms.GroupBox
$grpAnchor.Text = '每10%锚点输入'
$grpAnchor.Location = New-Object System.Drawing.Point(622,45)
$grpAnchor.Size = New-Object System.Drawing.Size(270,300)
$tabCurve.Controls.Add($grpAnchor)

$gridAnchor = New-Object System.Windows.Forms.DataGridView
$gridAnchor.Location = New-Object System.Drawing.Point(10,20)
$gridAnchor.Size = New-Object System.Drawing.Size(250,238)
$gridAnchor.AllowUserToAddRows = $false
$gridAnchor.AllowUserToDeleteRows = $false
$gridAnchor.RowHeadersVisible = $false
$gridAnchor.ColumnCount = 2
$gridAnchor.Columns[0].Name = '百分比'
$gridAnchor.Columns[0].ReadOnly = $true
$gridAnchor.Columns[0].Width = 90
$gridAnchor.Columns[1].Name = '数值'
$gridAnchor.Columns[1].Width = 140
for($i=0; $i -le 10; $i++){
    [void]$gridAnchor.Rows.Add(($i*10).ToString() + '%',0)
}
$grpAnchor.Controls.Add($gridAnchor)

$btnAnchorToCurve = New-Object System.Windows.Forms.Button
$btnAnchorToCurve.Text = '锚点生成100点'
$btnAnchorToCurve.Location = New-Object System.Drawing.Point(10,264)
$btnAnchorToCurve.Size = New-Object System.Drawing.Size(118,28)
$grpAnchor.Controls.Add($btnAnchorToCurve)

$btnCurveToAnchor = New-Object System.Windows.Forms.Button
$btnCurveToAnchor.Text = '100点回填锚点'
$btnCurveToAnchor.Location = New-Object System.Drawing.Point(142,264)
$btnCurveToAnchor.Size = New-Object System.Drawing.Size(118,28)
$grpAnchor.Controls.Add($btnCurveToAnchor)

$lblCurveGrid = New-Object System.Windows.Forms.Label
$lblCurveGrid.Text = '100点曲线数据（可直接编辑）'
$lblCurveGrid.Location = New-Object System.Drawing.Point(622,352)
$lblCurveGrid.AutoSize = $true
$tabCurve.Controls.Add($lblCurveGrid)

$gridCurve = New-Object System.Windows.Forms.DataGridView
$gridCurve.Location = New-Object System.Drawing.Point(622,374)
$gridCurve.Size = New-Object System.Drawing.Size(270,239)
$gridCurve.AllowUserToAddRows = $false
$gridCurve.AllowUserToDeleteRows = $false
$gridCurve.RowHeadersVisible = $false
$gridCurve.ColumnCount = 2
$gridCurve.Columns[0].Name = '点位(1-100)'
$gridCurve.Columns[0].ReadOnly = $true
$gridCurve.Columns[0].Width = 80
$gridCurve.Columns[1].Name = '数值'
$gridCurve.Columns[1].Width = 170
for($i=1; $i -le 100; $i++){
    [void]$gridCurve.Rows.Add($i,0)
}
$tabCurve.Controls.Add($gridCurve)

$txtLog = New-Object System.Windows.Forms.TextBox
$txtLog.Location = New-Object System.Drawing.Point(950,115)
$txtLog.Size = New-Object System.Drawing.Size(415,650)
$txtLog.Multiline = $true
$txtLog.ScrollBars = 'Vertical'
$txtLog.ReadOnly = $true
$form.Controls.Add($txtLog)

$script:gridParam = $gridParam
$script:cmbCurveMode = $cmbCurveMode
$script:txtCurveMax = $txtCurveMax
$script:gridAnchor = $gridAnchor
$script:gridCurve = $gridCurve
$script:picCurve = $picCurve
$script:txtRetry = $txtRetry
$script:txtLog = $txtLog

function Refresh-Ports {
    $ports = Get-PortNames
    $cmbPort.Items.Clear()
    foreach($p in $ports){ [void]$cmbPort.Items.Add($p) }
    if($cmbPort.Items.Count -gt 0 -and $cmbPort.SelectedIndex -lt 0){ $cmbPort.SelectedIndex = 0 }
    Write-Log ("串口列表: " + (($ports -join ', ') -replace '^$','<无>'))
}

$btnRefresh.Add_Click({ Refresh-Ports })

$btnOpen.Add_Click({
    try {
        if($script:serial.IsOpen){ $script:serial.Close() }
        if($cmbPort.SelectedItem -eq $null){ throw '未选择串口。' }
        $baud = 0
        if(-not [int]::TryParse($txtBaud.Text,[ref]$baud)){ throw '波特率格式错误。' }
        $script:serial.PortName = [string]$cmbPort.SelectedItem
        $script:serial.BaudRate = $baud
        $script:serial.Parity = [System.IO.Ports.Parity]::None
        $script:serial.DataBits = 8
        $script:serial.StopBits = [System.IO.Ports.StopBits]::One
        $script:serial.Handshake = [System.IO.Ports.Handshake]::None
        $script:serial.Open()
        Write-Log "已打开串口 $($script:serial.PortName)，波特率 $baud"
    } catch {
        [System.Windows.Forms.MessageBox]::Show($_.Exception.Message,'打开失败','OK','Error') | Out-Null
        Write-Log "打开失败: $($_.Exception.Message)"
    }
})

$btnClose.Add_Click({
    if($script:serial.IsOpen){
        $script:serial.Close()
        Write-Log '串口已关闭。'
    }
})

$btnRead.Add_Click({
    try {
        if(-not $script:serial.IsOpen){ throw '串口未打开。' }
        $addr = [byte][int]$numAddr.Value
        $retryMs = Get-RetryWindowMs
        $vals = Read-BlockFromChip -addr $addr -retryMs $retryMs
        if($addr -eq 0){
            Fill-ParamGridValues -vals $vals
            $tabs.SelectedTab = $tabParam
            Write-Log '地址0参数已更新到常规参数页。'
        } else {
            Apply-BlockToActiveCurve -addr $addr -vals $vals
            Refresh-CurveGrid
            Draw-Curve
            $tabs.SelectedTab = $tabCurve
            Write-Log "地址$addr 已更新到 $(Get-ActiveCurveName) 的对应20点。"
        }
    } catch {
        [System.Windows.Forms.MessageBox]::Show($_.Exception.Message,'读取失败','OK','Error') | Out-Null
        Write-Log "读取失败: $($_.Exception.Message)"
    }
})

$btnWrite.Add_Click({
    try {
        if(-not $script:serial.IsOpen){ throw '串口未打开。' }
        $addr = [byte][int]$numAddr.Value
        $retryMs = Get-RetryWindowMs
        if($addr -eq 0){
            $vals = Read-ParamGridValues
            Write-BlockToChip -addr 0 -values $vals -retryMs $retryMs
        } else {
            $vals = Get-CurveBlockValues -addr $addr
            Write-BlockToChip -addr $addr -values $vals -retryMs $retryMs
            Write-Log "已将 $(Get-ActiveCurveName) 的块 addr=$addr 写入芯片。"
        }
    } catch {
        [System.Windows.Forms.MessageBox]::Show($_.Exception.Message,'写入失败','OK','Error') | Out-Null
        Write-Log "写入失败: $($_.Exception.Message)"
    }
})

$btnReadAll.Add_Click({
    try {
        if(-not $script:serial.IsOpen){ throw '串口未打开。' }
        $retryMs = Get-RetryWindowMs

        $pvals = Read-BlockFromChip -addr 0 -retryMs $retryMs
        Fill-ParamGridValues -vals $pvals

        $curve = New-Object 'System.UInt16[]' 100
        for($a=1; $a -le 5; $a++){
            $vals = Read-BlockFromChip -addr ([byte]$a) -retryMs $retryMs
            [Array]::Copy($vals, 0, $curve, ($a-1)*20, 20)
        }
        Set-ActiveCurve -vals $curve
        Refresh-CurveGrid
        Fill-AnchorsFromCurve
        Draw-Curve
        Write-Log "读取 0..5 完成：参数页和 $(Get-ActiveCurveName) 均已更新。"
    } catch {
        [System.Windows.Forms.MessageBox]::Show($_.Exception.Message,'批量读取失败','OK','Error') | Out-Null
        Write-Log "批量读取失败: $($_.Exception.Message)"
    }
})

$btnExport.Add_Click({
    try {
        $dlg = New-Object System.Windows.Forms.SaveFileDialog
        $dlg.Filter = 'CSV 文件 (*.csv)|*.csv|所有文件 (*.*)|*.*'
        $dlg.FileName = 'mcu_data.csv'
        if($dlg.ShowDialog() -ne [System.Windows.Forms.DialogResult]::OK){ return }

        $lines = New-Object System.Collections.Generic.List[string]
        $lines.Add('section,mode,addr,index,value')

        for($i=0; $i -lt 20; $i++){
            $v = [string]$gridParam.Rows[$i].Cells[2].Value
            if([string]::IsNullOrWhiteSpace($v)){ $v = '0' }
            $lines.Add("param,NA,0,$($i+1),$v")
        }

        $openArr = $script:curveOpen
        for($i=0; $i -lt 100; $i++){
            $addr = [Math]::Floor($i / 20) + 1
            $idx = $i + 1
            $lines.Add("curve,open,$addr,$idx,$([int]$openArr[$i])")
        }

        $closedArr = $script:curveClosed
        for($i=0; $i -lt 100; $i++){
            $addr = [Math]::Floor($i / 20) + 1
            $idx = $i + 1
            $lines.Add("curve,closed,$addr,$idx,$([int]$closedArr[$i])")
        }

        [System.IO.File]::WriteAllLines($dlg.FileName,$lines)
        Write-Log "CSV 已导出: $($dlg.FileName)"
    } catch {
        [System.Windows.Forms.MessageBox]::Show($_.Exception.Message,'导出失败','OK','Error') | Out-Null
        Write-Log "导出失败: $($_.Exception.Message)"
    }
})

$btnImport.Add_Click({
    try {
        $dlg = New-Object System.Windows.Forms.OpenFileDialog
        $dlg.Filter = 'CSV 文件 (*.csv)|*.csv|所有文件 (*.*)|*.*'
        if($dlg.ShowDialog() -ne [System.Windows.Forms.DialogResult]::OK){ return }
        $lines = [System.IO.File]::ReadAllLines($dlg.FileName)
        if($lines.Count -lt 2){ throw 'CSV 内容为空。' }

        $paramVals = New-Object 'System.UInt16[]' 20
        $paramSeen = New-Object 'System.Boolean[]' 20
        $openVals = New-Object 'System.UInt16[]' 100
        $openSeen = New-Object 'System.Boolean[]' 100
        $closedVals = New-Object 'System.UInt16[]' 100
        $closedSeen = New-Object 'System.Boolean[]' 100

        foreach($ln in $lines){
            if([string]::IsNullOrWhiteSpace($ln)){ continue }
            if($ln.Trim().ToLower().StartsWith('section,')){ continue }
            $parts = $ln.Split(',')
            if($parts.Count -lt 5){ continue }
            $section = $parts[0].Trim().ToLower()
            $mode = $parts[1].Trim().ToLower()
            $idx = 0
            $val = 0
            if(-not [int]::TryParse($parts[3],[ref]$idx)){ continue }
            if(-not [int]::TryParse($parts[4],[ref]$val)){ continue }
            if($val -lt 0 -or $val -gt 65535){ throw "CSV 数值超出范围: $val" }

            if($section -eq 'param'){
                if($idx -lt 1 -or $idx -gt 20){ continue }
                $paramVals[$idx-1] = [UInt16]$val
                $paramSeen[$idx-1] = $true
                continue
            }

            if($section -eq 'curve'){
                if($idx -lt 1 -or $idx -gt 100){ continue }
                if($mode -eq 'open'){
                    $openVals[$idx-1] = [UInt16]$val
                    $openSeen[$idx-1] = $true
                } elseif($mode -eq 'closed'){
                    $closedVals[$idx-1] = [UInt16]$val
                    $closedSeen[$idx-1] = $true
                }
            }
        }

        for($i=0;$i -lt 20;$i++){
            if(-not $paramSeen[$i]){ throw "CSV 缺少参数 index=$($i+1)" }
        }
        Fill-ParamGridValues -vals $paramVals

        $openComplete = $true
        for($i=0;$i -lt 100;$i++){ if(-not $openSeen[$i]){ $openComplete = $false; break } }
        if($openComplete){ $script:curveOpen = $openVals }

        $closedComplete = $true
        for($i=0;$i -lt 100;$i++){ if(-not $closedSeen[$i]){ $closedComplete = $false; break } }
        if($closedComplete){ $script:curveClosed = $closedVals }

        Refresh-CurveGrid
        Fill-AnchorsFromCurve
        Draw-Curve

        Write-Log "CSV 已导入: $($dlg.FileName)"
        if(-not $openComplete){ Write-Log 'CSV 未包含完整开环曲线100点，已跳过开环更新。' }
        if(-not $closedComplete){ Write-Log 'CSV 未包含完整闭环曲线100点，已跳过闭环更新。' }
    } catch {
        [System.Windows.Forms.MessageBox]::Show($_.Exception.Message,'导入失败','OK','Error') | Out-Null
        Write-Log "导入失败: $($_.Exception.Message)"
    }
})

$btnCurveReadChip.Add_Click({
    try {
        if(-not $script:serial.IsOpen){ throw '串口未打开。' }
        $retryMs = Get-RetryWindowMs
        $curve = New-Object 'System.UInt16[]' 100
        for($a=1; $a -le 5; $a++){
            $vals = Read-BlockFromChip -addr ([byte]$a) -retryMs $retryMs
            [Array]::Copy($vals, 0, $curve, ($a-1)*20, 20)
        }
        Set-ActiveCurve -vals $curve
        Refresh-CurveGrid
        Fill-AnchorsFromCurve
        Draw-Curve
        Write-Log "$(Get-ActiveCurveName) 已从芯片读取完成。"
    } catch {
        [System.Windows.Forms.MessageBox]::Show($_.Exception.Message,'读取曲线失败','OK','Error') | Out-Null
        Write-Log "读取曲线失败: $($_.Exception.Message)"
    }
})

$btnCurveWriteChip.Add_Click({
    try {
        if(-not $script:serial.IsOpen){ throw '串口未打开。' }
        $retryMs = Get-RetryWindowMs
        for($a=1; $a -le 5; $a++){
            $part = Get-CurveBlockValues -addr ([byte]$a)
            Write-BlockToChip -addr ([byte]$a) -values $part -retryMs $retryMs
        }
        Write-Log "$(Get-ActiveCurveName) 已写入芯片地址 1~5。"
    } catch {
        [System.Windows.Forms.MessageBox]::Show($_.Exception.Message,'写入曲线失败','OK','Error') | Out-Null
        Write-Log "写入曲线失败: $($_.Exception.Message)"
    }
})

$btnCurveClear.Add_Click({
    $arr = New-Object 'System.UInt16[]' 100
    Set-ActiveCurve -vals $arr
    Refresh-CurveGrid
    Fill-AnchorsFromCurve
    Draw-Curve
    Write-Log "$(Get-ActiveCurveName) 已清零。"
})

$btnAnchorToCurve.Add_Click({
    try {
        $curve = Build-CurveFromAnchors
        Set-ActiveCurve -vals $curve
        Refresh-CurveGrid
        Draw-Curve
        Write-Log "已按 0~100% 每10%锚点生成 $(Get-ActiveCurveName) 的100点曲线。"
    } catch {
        [System.Windows.Forms.MessageBox]::Show($_.Exception.Message,'生成曲线失败','OK','Error') | Out-Null
        Write-Log "生成曲线失败: $($_.Exception.Message)"
    }
})

$btnCurveToAnchor.Add_Click({
    try {
        try {
            if($script:gridCurve.IsCurrentCellInEditMode){ [void]$script:gridCurve.EndEdit() }
        } catch {}
        Fill-AnchorsFromCurve
        $script:gridAnchor.Invalidate()
        $script:gridAnchor.Update()
        Write-Log "已将 $(Get-ActiveCurveName) 的100点回填到每10%锚点。"
    } catch {
        [System.Windows.Forms.MessageBox]::Show($_.Exception.Message,'回填锚点失败','OK','Error') | Out-Null
        Write-Log "回填锚点失败: $($_.Exception.Message)"
    }
})

$cmbCurveMode.Add_SelectedIndexChanged({
    if($cmbCurveMode.SelectedIndex -eq 0 -and $txtCurveMax.Text -eq '6000'){ $txtCurveMax.Text = '1000' }
    if($cmbCurveMode.SelectedIndex -eq 1 -and $txtCurveMax.Text -eq '1000'){ $txtCurveMax.Text = '6000' }
    Refresh-CurveGrid
    Fill-AnchorsFromCurve
    Draw-Curve
    Write-Log "已切换为 $(Get-ActiveCurveName)。"
})

$txtCurveMax.Add_Leave({
    Draw-Curve
})

$gridCurve.Add_CellEndEdit({
    param($sender,$e)
    if($script:isUpdatingCurveGrid){ return }
    try {
        $r = $e.RowIndex
        if($r -lt 0 -or $r -gt 99){ return }
        $txt = [string]$gridCurve.Rows[$r].Cells[1].Value
        if([string]::IsNullOrWhiteSpace($txt)){ $txt = '0' }
        $num = 0
        if(-not [int]::TryParse($txt,[ref]$num)){ throw "第 $($r+1) 点不是整数。" }
        if($num -lt 0 -or $num -gt 65535){ throw "第 $($r+1) 点超出范围 0..65535。" }
        $arr = Get-ActiveCurve
        $arr[$r] = [UInt16]$num
        Draw-Curve
    } catch {
        [System.Windows.Forms.MessageBox]::Show($_.Exception.Message,'曲线数据错误','OK','Error') | Out-Null
        Refresh-CurveGrid
    }
})

$picCurve.Add_MouseDown({
    param($sender,$e)
    if($e.Button -eq [System.Windows.Forms.MouseButtons]::Left){
        try {
            if($script:gridCurve.IsCurrentCellInEditMode){ [void]$script:gridCurve.EndEdit() }
            $script:gridCurve.CurrentCell = $null
        } catch {}
        $script:isCurveDragging = $true
        $script:lastDragIndex = -1
        $script:lastDragValue = 0
        $script:lastGridScrollIndex = -1
        $script:strokeMinIdx = 100
        $script:strokeMaxIdx = -1
        $script:picCurve.Capture = $true
        try { Update-CurvePointByMouse -mx $e.X -my $e.Y } catch { Write-Log "拖动起点失败: $($_.Exception.Message)" }
    }
})

$picCurve.Add_MouseMove({
    param($sender,$e)
    if($script:isCurveDragging){
        try { Update-CurvePointByMouse -mx $e.X -my $e.Y } catch { Write-Log "拖动更新失败: $($_.Exception.Message)" }
    }
})

$picCurve.Add_MouseUp({
    if($script:strokeMaxIdx -ge $script:strokeMinIdx){
        $arr = Get-ActiveCurve
        $s0 = $script:strokeMinIdx - ($script:dragSmoothRadius * 2)
        $s1 = $script:strokeMaxIdx + ($script:dragSmoothRadius * 2)
        if($s0 -lt 0){ $s0 = 0 }
        if($s1 -gt 99){ $s1 = 99 }
        for($pass=0; $pass -lt $script:dragSmoothPasses; $pass++){
            Apply-LocalSmoothing -arr $arr -startIdx $s0 -endIdx $s1 -radius $script:dragSmoothRadius -alpha $script:dragSmoothAlpha
        }
        Refresh-CurveGrid
        Fill-AnchorsFromCurve
        Draw-Curve
    }
    $script:isCurveDragging = $false
    $script:lastDragIndex = -1
    $script:lastGridScrollIndex = -1
    $script:strokeMinIdx = 100
    $script:strokeMaxIdx = -1
    $script:picCurve.Capture = $false
})

$picCurve.Add_MouseLeave({
    if(-not [System.Windows.Forms.Control]::MouseButtons.HasFlag([System.Windows.Forms.MouseButtons]::Left)){
        $script:isCurveDragging = $false
        $script:lastDragIndex = -1
        $script:picCurve.Capture = $false
    }
})

$picCurve.Add_Resize({
    Draw-Curve
})

$form.Add_FormClosing({
    if($script:serial.IsOpen){ $script:serial.Close() }
    if($script:picCurve.Image -ne $null){ $script:picCurve.Image.Dispose() }
})

Refresh-Ports
Refresh-CurveGrid
Fill-AnchorsFromCurve
Draw-Curve

Write-Log '调试工具已就绪。'
Write-Log '协议: 请求 AA CMD ADDR [写入40字节] 55，响应 BB CMD ADDR [读取40字节] 55。'
Write-Log '地址映射: 0=常规参数20项，1~5=曲线100点（每块20点）。'

[void]$form.ShowDialog()

