;--------------------------------------------------------
; File Created by SLCC : free open source ANSI-C Compiler
; Version 3.6.0 #Feb  6 2025 (MSVC)
;--------------------------------------------------------
; SL port for the RISC core
;--------------------------------------------------------
;	.file	"F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\11_XC8M8632_CAP捕获\2-CMPOUT门控-RFC\FILE_UART.C"
	list	p=XC8M8632
	radix dec
	include "XC8M8632.inc"
;--------------------------------------------------------
; external declarations
;--------------------------------------------------------
	extern	_file_clrRam
	extern	_file_init
	extern	_file_adcSet
	extern	_file_adc_start
	extern	_file_CAP
	extern	_file_discharge
	extern	_RSRbits
	extern	_PCHbits
	extern	_PCLbits
	extern	_STATUSbits
	extern	_TC0CONbits
	extern	_TC0Cbits
	extern	_TBRDHbits
	extern	_TBRDLbits
	extern	_CPUCONbits
	extern	_IHRCCALbits
	extern	_PORT5bits
	extern	_PORT6bits
	extern	_P5CONbits
	extern	_P6CONbits
	extern	_P5PHbits
	extern	_P6PHbits
	extern	_P5PDbits
	extern	_P6PDbits
	extern	_P5IWEbits
	extern	_P6IWEbits
	extern	_P5AEbits
	extern	_P6AEbits
	extern	_ADATHbits
	extern	_ADATLbits
	extern	_ADCON0bits
	extern	_ADCON1bits
	extern	_TPREbits
	extern	_EXINTCONbits
	extern	_WDTCONbits
	extern	_TC1CONbits
	extern	_TC1PRDLbits
	extern	_PWM1DTLbits
	extern	_PWM2DTLbits
	extern	_PWM3DTLbits
	extern	_TC1PRDTHbits
	extern	_PWM21DTHbits
	extern	_PWMCON1bits
	extern	_TC2CONbits
	extern	_TC2PRDLbits
	extern	_PWM4DTLbits
	extern	_PWM5DTLbits
	extern	_PWM6DTLbits
	extern	_TC2PRDTHbits
	extern	_PWM54DTHbits
	extern	_PWMCON2bits
	extern	_LEDRAM0bits
	extern	_LEDRAM1bits
	extern	_LEDRAM2bits
	extern	_LEDRAM3bits
	extern	_LEDRAM4bits
	extern	_LEDRAM5bits
	extern	_LEDCONbits
	extern	_LEDDTbits
	extern	_CMPCON0bits
	extern	_CMPCON1bits
	extern	_E2PCONbits
	extern	_E2PDATLbits
	extern	_E2PDATHbits
	extern	_INTE0bits
	extern	_INTE1bits
	extern	_INTF0bits
	extern	_INTF1bits
	extern	_IARbits
	extern	_reg_CMP_L
	extern	_reg_CMP_H
	extern	_flag_mode
	extern	_flag_key
	extern	_RSR
	extern	_PCH
	extern	_PCL
	extern	_STATUS
	extern	_TC0CON
	extern	_TC0C
	extern	_TBRDH
	extern	_TBRDL
	extern	_CPUCON
	extern	_IHRCCAL
	extern	_PORT5
	extern	_PORT6
	extern	_P5CON
	extern	_P6CON
	extern	_P5PH
	extern	_P6PH
	extern	_P5PD
	extern	_P6PD
	extern	_P5IWE
	extern	_P6IWE
	extern	_P5AE
	extern	_P6AE
	extern	_ADATH
	extern	_ADATL
	extern	_ADCON0
	extern	_ADCON1
	extern	_TPRE
	extern	_EXINTCON
	extern	_WDTCON
	extern	_TC1CON
	extern	_TC1PRDL
	extern	_PWM1DTL
	extern	_PWM2DTL
	extern	_PWM3DTL
	extern	_TC1PRDTH
	extern	_PWM21DTH
	extern	_PWMCON1
	extern	_TC2CON
	extern	_TC2PRDL
	extern	_PWM4DTL
	extern	_PWM5DTL
	extern	_PWM6DTL
	extern	_TC2PRDTH
	extern	_PWM54DTH
	extern	_PWMCON2
	extern	_LEDRAM0
	extern	_LEDRAM1
	extern	_LEDRAM2
	extern	_LEDRAM3
	extern	_LEDRAM4
	extern	_LEDRAM5
	extern	_LEDCON
	extern	_LEDDT
	extern	_CMPCON0
	extern	_CMPCON1
	extern	_E2PCON
	extern	_E2PDATL
	extern	_E2PDATH
	extern	_INTE0
	extern	_INTE1
	extern	_INTF0
	extern	_INTF1
	extern	_IAR

	extern STK06
	extern STK05
	extern STK04
	extern STK03
	extern STK02
	extern STK01
	extern STK00
;--------------------------------------------------------
; global declarations
;--------------------------------------------------------
	global	_delay
	global	_File_UART_TX
	global	_R_UART_TX_BUF
	global	_R_UART_TX_CNT
	global	_R_UART_TX_DELAY

;--------------------------------------------------------
; global definitions
;--------------------------------------------------------
UD_FILE_UART_0	udata
_R_UART_TX_BUF	res	1

UD_FILE_UART_1	udata
_R_UART_TX_CNT	res	1

UD_FILE_UART_2	udata
_R_UART_TX_DELAY	res	1

;--------------------------------------------------------
; absolute symbol definitions
;--------------------------------------------------------
;--------------------------------------------------------
; compiler-defined variables
;--------------------------------------------------------
;--------------------------------------------------------
; initialized data
;--------------------------------------------------------

;@Allocation info for local variables in function 'File_UART_TX'
;@File_UART_TX file_clrRam               Allocated to registers ;size:2
;@File_UART_TX file_init                 Allocated to registers ;size:2
;@File_UART_TX file_adcSet               Allocated to registers ;size:2
;@File_UART_TX file_adc_start            Allocated to registers ;size:2
;@File_UART_TX delay                     Allocated to registers ;size:2
;@File_UART_TX file_CAP                  Allocated to registers ;size:2
;@File_UART_TX file_discharge            Allocated to registers ;size:2
;@File_UART_TX RSRbits                   Allocated to registers ;size:1
;@File_UART_TX PCHbits                   Allocated to registers ;size:1
;@File_UART_TX PCLbits                   Allocated to registers ;size:1
;@File_UART_TX STATUSbits                Allocated to registers ;size:1
;@File_UART_TX TC0CONbits                Allocated to registers ;size:1
;@File_UART_TX TC0Cbits                  Allocated to registers ;size:1
;@File_UART_TX TBRDHbits                 Allocated to registers ;size:1
;@File_UART_TX TBRDLbits                 Allocated to registers ;size:1
;@File_UART_TX CPUCONbits                Allocated to registers ;size:1
;@File_UART_TX IHRCCALbits               Allocated to registers ;size:1
;@File_UART_TX PORT5bits                 Allocated to registers ;size:1
;@File_UART_TX PORT6bits                 Allocated to registers ;size:1
;@File_UART_TX P5CONbits                 Allocated to registers ;size:1
;@File_UART_TX P6CONbits                 Allocated to registers ;size:1
;@File_UART_TX P5PHbits                  Allocated to registers ;size:1
;@File_UART_TX P6PHbits                  Allocated to registers ;size:1
;@File_UART_TX P5PDbits                  Allocated to registers ;size:1
;@File_UART_TX P6PDbits                  Allocated to registers ;size:1
;@File_UART_TX P5IWEbits                 Allocated to registers ;size:1
;@File_UART_TX P6IWEbits                 Allocated to registers ;size:1
;@File_UART_TX P5AEbits                  Allocated to registers ;size:1
;@File_UART_TX P6AEbits                  Allocated to registers ;size:1
;@File_UART_TX ADATHbits                 Allocated to registers ;size:1
;@File_UART_TX ADATLbits                 Allocated to registers ;size:1
;@File_UART_TX ADCON0bits                Allocated to registers ;size:1
;@File_UART_TX ADCON1bits                Allocated to registers ;size:1
;@File_UART_TX TPREbits                  Allocated to registers ;size:1
;@File_UART_TX EXINTCONbits              Allocated to registers ;size:1
;@File_UART_TX WDTCONbits                Allocated to registers ;size:1
;@File_UART_TX TC1CONbits                Allocated to registers ;size:1
;@File_UART_TX TC1PRDLbits               Allocated to registers ;size:1
;@File_UART_TX PWM1DTLbits               Allocated to registers ;size:1
;@File_UART_TX PWM2DTLbits               Allocated to registers ;size:1
;@File_UART_TX PWM3DTLbits               Allocated to registers ;size:1
;@File_UART_TX TC1PRDTHbits              Allocated to registers ;size:1
;@File_UART_TX PWM21DTHbits              Allocated to registers ;size:1
;@File_UART_TX PWMCON1bits               Allocated to registers ;size:1
;@File_UART_TX TC2CONbits                Allocated to registers ;size:1
;@File_UART_TX TC2PRDLbits               Allocated to registers ;size:1
;@File_UART_TX PWM4DTLbits               Allocated to registers ;size:1
;@File_UART_TX PWM5DTLbits               Allocated to registers ;size:1
;@File_UART_TX PWM6DTLbits               Allocated to registers ;size:1
;@File_UART_TX TC2PRDTHbits              Allocated to registers ;size:1
;@File_UART_TX PWM54DTHbits              Allocated to registers ;size:1
;@File_UART_TX PWMCON2bits               Allocated to registers ;size:1
;@File_UART_TX LEDRAM0bits               Allocated to registers ;size:1
;@File_UART_TX LEDRAM1bits               Allocated to registers ;size:1
;@File_UART_TX LEDRAM2bits               Allocated to registers ;size:1
;@File_UART_TX LEDRAM3bits               Allocated to registers ;size:1
;@File_UART_TX LEDRAM4bits               Allocated to registers ;size:1
;@File_UART_TX LEDRAM5bits               Allocated to registers ;size:1
;@File_UART_TX LEDCONbits                Allocated to registers ;size:1
;@File_UART_TX LEDDTbits                 Allocated to registers ;size:1
;@File_UART_TX CMPCON0bits               Allocated to registers ;size:1
;@File_UART_TX CMPCON1bits               Allocated to registers ;size:1
;@File_UART_TX E2PCONbits                Allocated to registers ;size:1
;@File_UART_TX E2PDATLbits               Allocated to registers ;size:1
;@File_UART_TX E2PDATHbits               Allocated to registers ;size:1
;@File_UART_TX INTE0bits                 Allocated to registers ;size:1
;@File_UART_TX INTE1bits                 Allocated to registers ;size:1
;@File_UART_TX INTF0bits                 Allocated to registers ;size:1
;@File_UART_TX INTF1bits                 Allocated to registers ;size:1
;@File_UART_TX IARbits                   Allocated to registers ;size:1
;@File_UART_TX reg_CMP_L                 Allocated to registers ;size:1
;@File_UART_TX reg_CMP_H                 Allocated to registers ;size:1
;@File_UART_TX flag_mode                 Allocated to registers ;size:1
;@File_UART_TX flag_key                  Allocated to registers ;size:1
;@File_UART_TX R_UART_TX_BUF             Allocated to registers ;size:1
;@File_UART_TX R_UART_TX_CNT             Allocated to registers ;size:1
;@File_UART_TX R_UART_TX_DELAY           Allocated to registers ;size:1
;@File_UART_TX RSR                       Allocated to registers ;size:1
;@File_UART_TX PCH                       Allocated to registers ;size:1
;@File_UART_TX PCL                       Allocated to registers ;size:1
;@File_UART_TX STATUS                    Allocated to registers ;size:1
;@File_UART_TX TC0CON                    Allocated to registers ;size:1
;@File_UART_TX TC0C                      Allocated to registers ;size:1
;@File_UART_TX TBRDH                     Allocated to registers ;size:1
;@File_UART_TX TBRDL                     Allocated to registers ;size:1
;@File_UART_TX CPUCON                    Allocated to registers ;size:1
;@File_UART_TX IHRCCAL                   Allocated to registers ;size:1
;@File_UART_TX PORT5                     Allocated to registers ;size:1
;@File_UART_TX PORT6                     Allocated to registers ;size:1
;@File_UART_TX P5CON                     Allocated to registers ;size:1
;@File_UART_TX P6CON                     Allocated to registers ;size:1
;@File_UART_TX P5PH                      Allocated to registers ;size:1
;@File_UART_TX P6PH                      Allocated to registers ;size:1
;@File_UART_TX P5PD                      Allocated to registers ;size:1
;@File_UART_TX P6PD                      Allocated to registers ;size:1
;@File_UART_TX P5IWE                     Allocated to registers ;size:1
;@File_UART_TX P6IWE                     Allocated to registers ;size:1
;@File_UART_TX P5AE                      Allocated to registers ;size:1
;@File_UART_TX P6AE                      Allocated to registers ;size:1
;@File_UART_TX ADATH                     Allocated to registers ;size:1
;@File_UART_TX ADATL                     Allocated to registers ;size:1
;@File_UART_TX ADCON0                    Allocated to registers ;size:1
;@File_UART_TX ADCON1                    Allocated to registers ;size:1
;@File_UART_TX TPRE                      Allocated to registers ;size:1
;@File_UART_TX EXINTCON                  Allocated to registers ;size:1
;@File_UART_TX WDTCON                    Allocated to registers ;size:1
;@File_UART_TX TC1CON                    Allocated to registers ;size:1
;@File_UART_TX TC1PRDL                   Allocated to registers ;size:1
;@File_UART_TX PWM1DTL                   Allocated to registers ;size:1
;@File_UART_TX PWM2DTL                   Allocated to registers ;size:1
;@File_UART_TX PWM3DTL                   Allocated to registers ;size:1
;@File_UART_TX TC1PRDTH                  Allocated to registers ;size:1
;@File_UART_TX PWM21DTH                  Allocated to registers ;size:1
;@File_UART_TX PWMCON1                   Allocated to registers ;size:1
;@File_UART_TX TC2CON                    Allocated to registers ;size:1
;@File_UART_TX TC2PRDL                   Allocated to registers ;size:1
;@File_UART_TX PWM4DTL                   Allocated to registers ;size:1
;@File_UART_TX PWM5DTL                   Allocated to registers ;size:1
;@File_UART_TX PWM6DTL                   Allocated to registers ;size:1
;@File_UART_TX TC2PRDTH                  Allocated to registers ;size:1
;@File_UART_TX PWM54DTH                  Allocated to registers ;size:1
;@File_UART_TX PWMCON2                   Allocated to registers ;size:1
;@File_UART_TX LEDRAM0                   Allocated to registers ;size:1
;@File_UART_TX LEDRAM1                   Allocated to registers ;size:1
;@File_UART_TX LEDRAM2                   Allocated to registers ;size:1
;@File_UART_TX LEDRAM3                   Allocated to registers ;size:1
;@File_UART_TX LEDRAM4                   Allocated to registers ;size:1
;@File_UART_TX LEDRAM5                   Allocated to registers ;size:1
;@File_UART_TX LEDCON                    Allocated to registers ;size:1
;@File_UART_TX LEDDT                     Allocated to registers ;size:1
;@File_UART_TX CMPCON0                   Allocated to registers ;size:1
;@File_UART_TX CMPCON1                   Allocated to registers ;size:1
;@File_UART_TX E2PCON                    Allocated to registers ;size:1
;@File_UART_TX E2PDATL                   Allocated to registers ;size:1
;@File_UART_TX E2PDATH                   Allocated to registers ;size:1
;@File_UART_TX INTE0                     Allocated to registers ;size:1
;@File_UART_TX INTE1                     Allocated to registers ;size:1
;@File_UART_TX INTF0                     Allocated to registers ;size:1
;@File_UART_TX INTF1                     Allocated to registers ;size:1
;@File_UART_TX IAR                       Allocated to registers ;size:1
;@end Allocation info for local variables in function 'File_UART_TX';

;--------------------------------------------------------
; overlayable items in internal ram 
;--------------------------------------------------------
;	udata_ovr
;--------------------------------------------------------
; code
;--------------------------------------------------------
code_FILE_UART	code
;***
;  pBlock Stats: dbName = C
;***
;has an exit
;; Starting pCode block
S_FILE_UART__delay	code
_delay:	;Function start
; 2 exit points
;	.line	73; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\11_XC8M8632_CAP捕获\2-CMPOUT门控-RFC\FILE_UART.C	__endasm;
	;
File_Delay_26us:
	mov	a,@29
	mov	_R_UART_TX_DELAY,a
	jmp	Delay_26us_1
Delay_26us_1:
	dj	_R_UART_TX_DELAY
	jmp	Delay_26us_1
	ret
;	.line	74; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\11_XC8M8632_CAP捕获\2-CMPOUT门控-RFC\FILE_UART.C	}
	RET	
; exit point of _delay

;***
;  pBlock Stats: dbName = C
;***
;has an exit
;; Starting pCode block
S_FILE_UART__File_UART_TX	code
_File_UART_TX:	;Function start
; 2 exit points
;	.line	55; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\11_XC8M8632_CAP捕获\2-CMPOUT门控-RFC\FILE_UART.C	__endasm;
	;
	nop
	btc	P6CON,6
	mov	_R_UART_TX_BUF,a
	mov	a,@8
	mov	_R_UART_TX_CNT,a
Start:
	btc	PORT6,6
	nop
	jmp	$+1
	jmp	$+1
	call	File_Delay_26us
Uart_TxData:
	rcr	_R_UART_TX_BUF
	jbts	STATUS,0
	jmp	Send_0
Send_1:
	nop
	bts	PORT6,6
	jmp	Send_Dly
Send_0:
	btc	PORT6,6
	jmp	Send_Dly
Send_Dly:
	call	File_Delay_26us
	dj	_R_UART_TX_CNT
	jmp	Uart_TxData
Stop:
	bts	PORT6,6
	call	File_Delay_26us
	call	File_Delay_26us
	nop
	ret
	
;	.line	56; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\11_XC8M8632_CAP捕获\2-CMPOUT门控-RFC\FILE_UART.C	}
	RET	
; exit point of _File_UART_TX


;	code size estimation:
;	    2+    0 =     2 instructions (    4 byte)

	end
