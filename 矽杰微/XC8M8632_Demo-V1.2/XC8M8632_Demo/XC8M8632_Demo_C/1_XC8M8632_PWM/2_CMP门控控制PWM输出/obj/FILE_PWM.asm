;--------------------------------------------------------
; File Created by SLCC : free open source ANSI-C Compiler
; Version 3.6.0 #Feb  6 2025 (MSVC)
;--------------------------------------------------------
; SL port for the RISC core
;--------------------------------------------------------
;	.file	"F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\2_CMP门控控制PWM输出\FILE_PWM.C"
	list	p=XC8M8632
	radix dec
	include "XC8M8632.inc"
;--------------------------------------------------------
; external declarations
;--------------------------------------------------------
	extern	_file_project_init
	extern	_file_Timer
	extern	_file_scanKey
	extern	_file_keyDeal
	extern	_file_SLEEP
	extern	_file_CAP
	extern	_file_CAP_lvbo
	extern	_file_UART
	extern	_file_UART_DATE
	extern	_file_UART_TXD
	extern	_file_adcSet
	extern	_file_adc_start
	extern	_file_INT
	extern	_file_IDLEWake_slep
	extern	_file_LED
	extern	_file_RTC
	extern	_file_LCD
	extern	_file_display
	extern	_file_led_out
	extern	_EEPROM_WRITE_BYTE
	extern	_EEPROM_READ_BYTE
	extern	_file_clr_allseg
	extern	_delayMs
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
;--------------------------------------------------------
; global declarations
;--------------------------------------------------------
	global	_file_CMP
	global	_file_PWM
	global	_file_init
	global	_file_clrRam
	global	_main
	global	_flag_mode
	global	_flag_key

	global STK06
	global STK05
	global STK04
	global STK03
	global STK02
	global STK01
	global STK00

sharebank udata_ovr 0x0020
STK06	res 1
STK05	res 1
STK04	res 1
STK03	res 1
STK02	res 1
STK01	res 1
STK00	res 1

;--------------------------------------------------------
; global definitions
;--------------------------------------------------------
UD_FILE_PWM_0	udata
_flag_mode	res	1

UD_FILE_PWM_1	udata
_flag_key	res	1

;--------------------------------------------------------
; absolute symbol definitions
;--------------------------------------------------------
;--------------------------------------------------------
; compiler-defined variables
;--------------------------------------------------------
;--------------------------------------------------------
; initialized data
;--------------------------------------------------------

;@Allocation info for local variables in function 'file_clrRam'
;@file_clrRam file_init                 Allocated to registers ;size:2
;@file_clrRam file_project_init         Allocated to registers ;size:2
;@file_clrRam file_PWM                  Allocated to registers ;size:2
;@file_clrRam file_Timer                Allocated to registers ;size:2
;@file_clrRam file_scanKey              Allocated to registers ;size:2
;@file_clrRam file_keyDeal              Allocated to registers ;size:2
;@file_clrRam file_SLEEP                Allocated to registers ;size:2
;@file_clrRam file_CAP                  Allocated to registers ;size:2
;@file_clrRam file_CAP_lvbo             Allocated to registers ;size:2
;@file_clrRam file_UART                 Allocated to registers ;size:2
;@file_clrRam file_UART_DATE            Allocated to registers ;size:2
;@file_clrRam file_UART_TXD             Allocated to registers ;size:2
;@file_clrRam file_adcSet               Allocated to registers ;size:2
;@file_clrRam file_adc_start            Allocated to registers ;size:2
;@file_clrRam file_INT                  Allocated to registers ;size:2
;@file_clrRam file_IDLEWake_slep        Allocated to registers ;size:2
;@file_clrRam file_CMP                  Allocated to registers ;size:2
;@file_clrRam file_LED                  Allocated to registers ;size:2
;@file_clrRam file_RTC                  Allocated to registers ;size:2
;@file_clrRam file_LCD                  Allocated to registers ;size:2
;@file_clrRam file_display              Allocated to registers ;size:2
;@file_clrRam file_led_out              Allocated to registers ;size:2
;@file_clrRam EEPROM_WRITE_BYTE         Allocated to registers ;size:2
;@file_clrRam EEPROM_READ_BYTE          Allocated to registers ;size:2
;@file_clrRam file_clr_allseg           Allocated to registers ;size:2
;@file_clrRam delayMs                   Allocated to registers ;size:2
;@file_clrRam RSRbits                   Allocated to registers ;size:1
;@file_clrRam PCHbits                   Allocated to registers ;size:1
;@file_clrRam PCLbits                   Allocated to registers ;size:1
;@file_clrRam STATUSbits                Allocated to registers ;size:1
;@file_clrRam TC0CONbits                Allocated to registers ;size:1
;@file_clrRam TC0Cbits                  Allocated to registers ;size:1
;@file_clrRam TBRDHbits                 Allocated to registers ;size:1
;@file_clrRam TBRDLbits                 Allocated to registers ;size:1
;@file_clrRam CPUCONbits                Allocated to registers ;size:1
;@file_clrRam IHRCCALbits               Allocated to registers ;size:1
;@file_clrRam PORT5bits                 Allocated to registers ;size:1
;@file_clrRam PORT6bits                 Allocated to registers ;size:1
;@file_clrRam P5CONbits                 Allocated to registers ;size:1
;@file_clrRam P6CONbits                 Allocated to registers ;size:1
;@file_clrRam P5PHbits                  Allocated to registers ;size:1
;@file_clrRam P6PHbits                  Allocated to registers ;size:1
;@file_clrRam P5PDbits                  Allocated to registers ;size:1
;@file_clrRam P6PDbits                  Allocated to registers ;size:1
;@file_clrRam P5IWEbits                 Allocated to registers ;size:1
;@file_clrRam P6IWEbits                 Allocated to registers ;size:1
;@file_clrRam P5AEbits                  Allocated to registers ;size:1
;@file_clrRam P6AEbits                  Allocated to registers ;size:1
;@file_clrRam ADATHbits                 Allocated to registers ;size:1
;@file_clrRam ADATLbits                 Allocated to registers ;size:1
;@file_clrRam ADCON0bits                Allocated to registers ;size:1
;@file_clrRam ADCON1bits                Allocated to registers ;size:1
;@file_clrRam TPREbits                  Allocated to registers ;size:1
;@file_clrRam EXINTCONbits              Allocated to registers ;size:1
;@file_clrRam WDTCONbits                Allocated to registers ;size:1
;@file_clrRam TC1CONbits                Allocated to registers ;size:1
;@file_clrRam TC1PRDLbits               Allocated to registers ;size:1
;@file_clrRam PWM1DTLbits               Allocated to registers ;size:1
;@file_clrRam PWM2DTLbits               Allocated to registers ;size:1
;@file_clrRam PWM3DTLbits               Allocated to registers ;size:1
;@file_clrRam TC1PRDTHbits              Allocated to registers ;size:1
;@file_clrRam PWM21DTHbits              Allocated to registers ;size:1
;@file_clrRam PWMCON1bits               Allocated to registers ;size:1
;@file_clrRam TC2CONbits                Allocated to registers ;size:1
;@file_clrRam TC2PRDLbits               Allocated to registers ;size:1
;@file_clrRam PWM4DTLbits               Allocated to registers ;size:1
;@file_clrRam PWM5DTLbits               Allocated to registers ;size:1
;@file_clrRam PWM6DTLbits               Allocated to registers ;size:1
;@file_clrRam TC2PRDTHbits              Allocated to registers ;size:1
;@file_clrRam PWM54DTHbits              Allocated to registers ;size:1
;@file_clrRam PWMCON2bits               Allocated to registers ;size:1
;@file_clrRam LEDRAM0bits               Allocated to registers ;size:1
;@file_clrRam LEDRAM1bits               Allocated to registers ;size:1
;@file_clrRam LEDRAM2bits               Allocated to registers ;size:1
;@file_clrRam LEDRAM3bits               Allocated to registers ;size:1
;@file_clrRam LEDRAM4bits               Allocated to registers ;size:1
;@file_clrRam LEDRAM5bits               Allocated to registers ;size:1
;@file_clrRam LEDCONbits                Allocated to registers ;size:1
;@file_clrRam LEDDTbits                 Allocated to registers ;size:1
;@file_clrRam CMPCON0bits               Allocated to registers ;size:1
;@file_clrRam CMPCON1bits               Allocated to registers ;size:1
;@file_clrRam E2PCONbits                Allocated to registers ;size:1
;@file_clrRam E2PDATLbits               Allocated to registers ;size:1
;@file_clrRam E2PDATHbits               Allocated to registers ;size:1
;@file_clrRam INTE0bits                 Allocated to registers ;size:1
;@file_clrRam INTE1bits                 Allocated to registers ;size:1
;@file_clrRam INTF0bits                 Allocated to registers ;size:1
;@file_clrRam INTF1bits                 Allocated to registers ;size:1
;@file_clrRam IARbits                   Allocated to registers ;size:1
;@file_clrRam flag_mode                 Allocated to registers ;size:1
;@file_clrRam flag_key                  Allocated to registers ;size:1
;@file_clrRam RSR                       Allocated to registers ;size:1
;@file_clrRam PCH                       Allocated to registers ;size:1
;@file_clrRam PCL                       Allocated to registers ;size:1
;@file_clrRam STATUS                    Allocated to registers ;size:1
;@file_clrRam TC0CON                    Allocated to registers ;size:1
;@file_clrRam TC0C                      Allocated to registers ;size:1
;@file_clrRam TBRDH                     Allocated to registers ;size:1
;@file_clrRam TBRDL                     Allocated to registers ;size:1
;@file_clrRam CPUCON                    Allocated to registers ;size:1
;@file_clrRam IHRCCAL                   Allocated to registers ;size:1
;@file_clrRam PORT5                     Allocated to registers ;size:1
;@file_clrRam PORT6                     Allocated to registers ;size:1
;@file_clrRam P5CON                     Allocated to registers ;size:1
;@file_clrRam P6CON                     Allocated to registers ;size:1
;@file_clrRam P5PH                      Allocated to registers ;size:1
;@file_clrRam P6PH                      Allocated to registers ;size:1
;@file_clrRam P5PD                      Allocated to registers ;size:1
;@file_clrRam P6PD                      Allocated to registers ;size:1
;@file_clrRam P5IWE                     Allocated to registers ;size:1
;@file_clrRam P6IWE                     Allocated to registers ;size:1
;@file_clrRam P5AE                      Allocated to registers ;size:1
;@file_clrRam P6AE                      Allocated to registers ;size:1
;@file_clrRam ADATH                     Allocated to registers ;size:1
;@file_clrRam ADATL                     Allocated to registers ;size:1
;@file_clrRam ADCON0                    Allocated to registers ;size:1
;@file_clrRam ADCON1                    Allocated to registers ;size:1
;@file_clrRam TPRE                      Allocated to registers ;size:1
;@file_clrRam EXINTCON                  Allocated to registers ;size:1
;@file_clrRam WDTCON                    Allocated to registers ;size:1
;@file_clrRam TC1CON                    Allocated to registers ;size:1
;@file_clrRam TC1PRDL                   Allocated to registers ;size:1
;@file_clrRam PWM1DTL                   Allocated to registers ;size:1
;@file_clrRam PWM2DTL                   Allocated to registers ;size:1
;@file_clrRam PWM3DTL                   Allocated to registers ;size:1
;@file_clrRam TC1PRDTH                  Allocated to registers ;size:1
;@file_clrRam PWM21DTH                  Allocated to registers ;size:1
;@file_clrRam PWMCON1                   Allocated to registers ;size:1
;@file_clrRam TC2CON                    Allocated to registers ;size:1
;@file_clrRam TC2PRDL                   Allocated to registers ;size:1
;@file_clrRam PWM4DTL                   Allocated to registers ;size:1
;@file_clrRam PWM5DTL                   Allocated to registers ;size:1
;@file_clrRam PWM6DTL                   Allocated to registers ;size:1
;@file_clrRam TC2PRDTH                  Allocated to registers ;size:1
;@file_clrRam PWM54DTH                  Allocated to registers ;size:1
;@file_clrRam PWMCON2                   Allocated to registers ;size:1
;@file_clrRam LEDRAM0                   Allocated to registers ;size:1
;@file_clrRam LEDRAM1                   Allocated to registers ;size:1
;@file_clrRam LEDRAM2                   Allocated to registers ;size:1
;@file_clrRam LEDRAM3                   Allocated to registers ;size:1
;@file_clrRam LEDRAM4                   Allocated to registers ;size:1
;@file_clrRam LEDRAM5                   Allocated to registers ;size:1
;@file_clrRam LEDCON                    Allocated to registers ;size:1
;@file_clrRam LEDDT                     Allocated to registers ;size:1
;@file_clrRam CMPCON0                   Allocated to registers ;size:1
;@file_clrRam CMPCON1                   Allocated to registers ;size:1
;@file_clrRam E2PCON                    Allocated to registers ;size:1
;@file_clrRam E2PDATL                   Allocated to registers ;size:1
;@file_clrRam E2PDATH                   Allocated to registers ;size:1
;@file_clrRam INTE0                     Allocated to registers ;size:1
;@file_clrRam INTE1                     Allocated to registers ;size:1
;@file_clrRam INTF0                     Allocated to registers ;size:1
;@file_clrRam INTF1                     Allocated to registers ;size:1
;@file_clrRam IAR                       Allocated to registers ;size:1
;@end Allocation info for local variables in function 'file_clrRam';

;--------------------------------------------------------
; overlayable items in internal ram 
;--------------------------------------------------------
;	udata_ovr
;--------------------------------------------------------
; reset vector 
;--------------------------------------------------------
STARTUP	code 0x0000
	jmp	_main
;--------------------------------------------------------
; code
;--------------------------------------------------------
code_FILE_PWM	code
;***
;  pBlock Stats: dbName = M
;***
;has an exit
;functions called:
;   _file_clrRam
;   _file_init
;   _file_PWM
;   _file_CMP
;   _file_clrRam
;   _file_init
;   _file_PWM
;   _file_CMP
;; Starting pCode block
S_FILE_PWM__main	code
_main:	;Function start
; 2 exit points
;	.line	146; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\2_CMP门控控制PWM输出\FILE_PWM.C	file_clrRam();			//清RAM
	CALL	_file_clrRam
;	.line	147; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\2_CMP门控控制PWM输出\FILE_PWM.C	file_init();			//io寄存器初始化
	CALL	_file_init
;	.line	148; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\2_CMP门控控制PWM输出\FILE_PWM.C	file_PWM();				//PWM设置
	CALL	_file_PWM
;	.line	149; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\2_CMP门控控制PWM输出\FILE_PWM.C	file_CMP();				//CMP初始化
	CALL	_file_CMP
;	.line	150; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\2_CMP门控控制PWM输出\FILE_PWM.C	EI();					//打开总中断
	ei	
_00125_DS_:
;	.line	153; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\2_CMP门控控制PWM输出\FILE_PWM.C	CWDT();
	CWDT	
;	.line	154; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\2_CMP门控控制PWM输出\FILE_PWM.C	NOP();
	nop	
;	.line	155; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\2_CMP门控控制PWM输出\FILE_PWM.C	NOP();
	nop	
	JMP	_00125_DS_
;	.line	157; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\2_CMP门控控制PWM输出\FILE_PWM.C	}
	RET	
; exit point of _main

;***
;  pBlock Stats: dbName = C
;***
;has an exit
;; Starting pCode block
S_FILE_PWM__file_CMP	code
_file_CMP:	;Function start
; 2 exit points
;	.line	134; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\2_CMP门控控制PWM输出\FILE_PWM.C	ADCON1 = 0x01;			//bit<2:0>:000-VDD,001-2V,010-3V,011-4V,111-P62输入
	MOV	A,@0x01
	MOV	_ADCON1,A
;	.line	135; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\2_CMP门控控制PWM输出\FILE_PWM.C	CMPCON0 = 0x95;			//CMP使能与分压设置
	MOV	A,@0x95
	MOV	_CMPCON0,A
;	.line	136; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\2_CMP门控控制PWM输出\FILE_PWM.C	CMPCON1 = 0x87;			//67输出 不取反 
	MOV	A,@0x87
	MOV	_CMPCON1,A
;	.line	140; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\2_CMP门控控制PWM输出\FILE_PWM.C	}
	RET	
; exit point of _file_CMP

;***
;  pBlock Stats: dbName = C
;***
;has an exit
;; Starting pCode block
S_FILE_PWM__file_PWM	code
_file_PWM:	;Function start
; 2 exit points
;	.line	101; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\2_CMP门控控制PWM输出\FILE_PWM.C	TC1PRDL = 0xa0;			//PWM1/2/3周期低8位  周期=4000*4/16M*1=1ms
	MOV	A,@0xa0
	MOV	_TC1PRDL,A
;	.line	102; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\2_CMP门控控制PWM输出\FILE_PWM.C	TC1PRDTH = 0xf3;		//PWM1/2/3周期高四位,PWM3占空比高4位 4000=fa0
	MOV	A,@0xf3
	MOV	_TC1PRDTH,A
;	.line	103; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\2_CMP门控控制PWM输出\FILE_PWM.C	PWM1DTL = 0xb8;			//PWM1占空比低8位 3000=bb8
	MOV	A,@0xb8
	MOV	_PWM1DTL,A
;	.line	104; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\2_CMP门控控制PWM输出\FILE_PWM.C	PWM2DTL = 0xd0;			//PWM2占空比低8位 2000=7d0
	MOV	A,@0xd0
	MOV	_PWM2DTL,A
;	.line	105; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\2_CMP门控控制PWM输出\FILE_PWM.C	PWM3DTL = 0xe8;			//PWM3占空比低8位 1000=3e8
	MOV	A,@0xe8
	MOV	_PWM3DTL,A
;	.line	106; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\2_CMP门控控制PWM输出\FILE_PWM.C	PWM21DTH = 0x7b;		//PWM2/1占空比高4位
	MOV	A,@0x7b
	MOV	_PWM21DTH,A
;	.line	107; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\2_CMP门控控制PWM输出\FILE_PWM.C	PWMCON1 = 0x01;			//bit<6:4>=0/1:pwm3-P63/51,pwm2-P61/52,pwm1-P60/53
	MOV	A,@0x01
	MOV	_PWMCON1,A
;	.line	109; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\2_CMP门控控制PWM输出\FILE_PWM.C	TC1CON = 0xa0;			//bit4:0:Fcpu  1:Fosc(不算clocks分频)
	MOV	A,@0xa0
	MOV	_TC1CON,A
;	.line	112; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\2_CMP门控控制PWM输出\FILE_PWM.C	TC2PRDL = 0xa0;			//PWM4/5/6周期低8位 周期=4000*1/16M*1=250us
	MOV	A,@0xa0
	MOV	_TC2PRDL,A
;	.line	113; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\2_CMP门控控制PWM输出\FILE_PWM.C	TC2PRDTH = 0xf3;		//PWM4/5/6周期高四位,PWM6占空比高4位 4000=fa0
	MOV	A,@0xf3
	MOV	_TC2PRDTH,A
;	.line	114; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\2_CMP门控控制PWM输出\FILE_PWM.C	PWM4DTL = 0xb8;			//PWM4占空比低8位 3000=bb8
	MOV	A,@0xb8
	MOV	_PWM4DTL,A
;	.line	115; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\2_CMP门控控制PWM输出\FILE_PWM.C	PWM5DTL = 0xd0;			//PWM5占空比低8位 2000=7d0
	MOV	A,@0xd0
	MOV	_PWM5DTL,A
;	.line	116; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\2_CMP门控控制PWM输出\FILE_PWM.C	PWM6DTL = 0xe8;			//PWM6占空比低8位 1000=3e8
	MOV	A,@0xe8
	MOV	_PWM6DTL,A
;	.line	117; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\2_CMP门控控制PWM输出\FILE_PWM.C	PWM54DTH = 0x7b;		//PWM5/4占空比高4位
	MOV	A,@0x7b
	MOV	_PWM54DTH,A
;	.line	118; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\2_CMP门控控制PWM输出\FILE_PWM.C	PWMCON2 = 0x01;			//bit<6:4>=0/1:pwm6-P64/66,pwm5-P65/67,pwm4-P62/50
	MOV	A,@0x01
	MOV	_PWMCON2,A
;	.line	120; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\2_CMP门控控制PWM输出\FILE_PWM.C	TC2CON = 0xb0;			//bit4:0:Fcpu  1:Fosc(不算clocks分频)
	MOV	A,@0xb0
	MOV	_TC2CON,A
;	.line	122; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\2_CMP门控控制PWM输出\FILE_PWM.C	}
	RET	
; exit point of _file_PWM

;***
;  pBlock Stats: dbName = C
;***
;has an exit
;; Starting pCode block
S_FILE_PWM__file_init	code
_file_init:	;Function start
; 2 exit points
;	.line	70; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\2_CMP门控控制PWM输出\FILE_PWM.C	DI();
	di	
;	.line	71; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\2_CMP门控控制PWM输出\FILE_PWM.C	WDTCON = 0;				//close WDT
	CLR	_WDTCON
;	.line	72; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\2_CMP门控控制PWM输出\FILE_PWM.C	TC0C = data_tc0;		//(256-TC0C) * clocks/Fosc * TC0分频
	MOV	A,@0x9c
	MOV	_TC0C,A
;	.line	73; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\2_CMP门控控制PWM输出\FILE_PWM.C	TC0CON = 0x89;			//bit5=0,P62为输出口
	MOV	A,@0x89
	MOV	_TC0CON,A
;	.line	75; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\2_CMP门控控制PWM输出\FILE_PWM.C	PORT5 = 0x00;			//P5口输出低
	CLR	_PORT5
;	.line	76; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\2_CMP门控控制PWM输出\FILE_PWM.C	PORT6 = 0x00;			//P6
	CLR	_PORT6
;	.line	78; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\2_CMP门控控制PWM输出\FILE_PWM.C	P5CON = 0x00;			//P5口设为输出 0:out 1:in
	CLR	_P5CON
;	.line	79; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\2_CMP门控控制PWM输出\FILE_PWM.C	P6CON = 0x00;			//P6
	CLR	_P6CON
;	.line	81; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\2_CMP门控控制PWM输出\FILE_PWM.C	P5PH = 0xff;			//P5上拉 0:enadle 
	MOV	A,@0xff
	MOV	_P5PH,A
;	.line	82; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\2_CMP门控控制PWM输出\FILE_PWM.C	P6PH = 0xff;			//P6
	MOV	A,@0xff
	MOV	_P6PH,A
;	.line	84; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\2_CMP门控控制PWM输出\FILE_PWM.C	P5PD = 0xff;			//P5下拉 0:enadle
	MOV	A,@0xff
	MOV	_P5PD,A
;	.line	85; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\2_CMP门控控制PWM输出\FILE_PWM.C	P6PD = 0xff;			//P6
	MOV	A,@0xff
	MOV	_P6PD,A
;	.line	87; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\2_CMP门控控制PWM输出\FILE_PWM.C	INTE1 = 0x00;			//bit2:TC2中断  bit1:TC1中断
	CLR	_INTE1
;	.line	88; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\2_CMP门控控制PWM输出\FILE_PWM.C	INTE0 = 0x00;			//bit7:PWM2占空比中断
	CLR	_INTE0
;	.line	89; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\2_CMP门控控制PWM输出\FILE_PWM.C	INTF1 = 0;
	CLR	_INTF1
;	.line	90; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\2_CMP门控控制PWM输出\FILE_PWM.C	INTF0 = 0;
	CLR	_INTF0
;	.line	91; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\2_CMP门控控制PWM输出\FILE_PWM.C	}
	RET	
; exit point of _file_init

;***
;  pBlock Stats: dbName = C
;***
;has an exit
;; Starting pCode block
S_FILE_PWM__file_clrRam	code
_file_clrRam:	;Function start
; 2 exit points
;	.line	61; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\2_CMP门控控制PWM输出\FILE_PWM.C	for(RSR = 0x00;RSR < 0xAF;RSR++)	//清零 BANK0 RAM 
	CLR	_RSR
_00107_DS_:
	MOV	A,@0xaf
	SUB	A,_RSR
	JBTC	STATUS,0
	JMP	_00105_DS_
;	.line	62; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\2_CMP门控控制PWM输出\FILE_PWM.C	{IAR = 0;}
	CLR	_IAR
;	.line	61; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\2_CMP门控控制PWM输出\FILE_PWM.C	for(RSR = 0x00;RSR < 0xAF;RSR++)	//清零 BANK0 RAM 
	INC	_RSR
	JMP	_00107_DS_
_00105_DS_:
;	.line	63; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\2_CMP门控控制PWM输出\FILE_PWM.C	IAR = 0;
	CLR	_IAR
;	.line	64; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\2_CMP门控控制PWM输出\FILE_PWM.C	}
	RET	
; exit point of _file_clrRam


;	code size estimation:
;	   78+    0 =    78 instructions (  156 byte)

	end
