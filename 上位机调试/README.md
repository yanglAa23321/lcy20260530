# MCU 串口通讯调试工具说明

## 1. 文件
- 主程序：`SerialProtocolDebugger.ps1`
- 说明：`README.md`

## 2. 运行环境
- Windows PowerShell 5.1 或更高
- 串口可用（USB 转串口）

## 3. 启动方式
在 PowerShell 中进入目录后执行：

```powershell
powershell -ExecutionPolicy Bypass -File .\SerialProtocolDebugger.ps1
```

## 4. 协议（按《上位机通讯协议.xlsx》）
- 上位机请求帧：
  - 读：`AA 01 ADDR 55`
  - 写：`AA 02 ADDR DATA(40字节) 55`
- 下位机响应帧：
  - 读响应：`BB 01 ADDR DATA(40字节) 55`
  - 写确认：`BB 02 ADDR 55`
- `ADDR` 范围：`0x00 ~ 0x05`
- 数据字节序：每个 16 位数据为**高字节在前，低字节在后**

## 5. 操作步骤
1. 选择 `Port` 和 `Baud`（默认 `9600`）。
2. 点击 `Open` 打开串口。
3. 设置 `Retry Window(ms)`（建议 `800~1500ms`，默认 `1200ms`）。
4. 设备重新上电后，立即点击 `Read Block` / `Write Block`。
5. `Address(0-5)` 选择要访问的 20 字地址块。
6. `Read 0..5` 可一次读取所有地址块。
7. 可用 `Import CSV` / `Export CSV` 导入导出数据。

## 6. CSV 格式
首行表头：

```text
addr,index,value
```

数据行示例：

```text
0,1,1234
0,2,5678
...
```

说明：
- `addr`：地址块（0~5）
- `index`：块内索引（1~20）
- `value`：16 位无符号整数（0~65535）

## 7. 常见问题
- 打开串口失败：确认端口号未被其他软件占用。
- 读写超时：提高 `Retry Window`，并在设备上电后尽快点击读写。
- 数据异常：确认波特率、地线共地、TX/RX 接线方向和电平匹配。

