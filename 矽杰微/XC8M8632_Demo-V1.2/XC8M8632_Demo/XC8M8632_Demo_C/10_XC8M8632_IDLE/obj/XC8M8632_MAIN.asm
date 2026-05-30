;--------------------------------------------------------
; File Created by SLCC : free open source ANSI-C Compiler
; Version 3.6.0 #Feb  6 2025 (MSVC)
;--------------------------------------------------------
; SL port for the RISC core
;--------------------------------------------------------
;	.file	"F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\10_XC8M8632_IDLE\XC8M8632_MAIN.C"
	list	p=XC8M8632
	radix dec
	include "XC8M8632.inc"
;--------------------------------------------------------
; external declarations
;--------------------------------------------------------
	extern	_file_project_init
	extern	_file_IDLEWake_slep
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
	extern	_reg_Rxdat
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
;--------------------------------------------------------
; global declarations
;--------------------------------------------------------
	global	_file_init
	global	_file_clrRam
	global	_main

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
;@file_clrRam file_IDLEWake_slep        Allocated to registers ;size:2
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
;@file_clrRam reg_Rxdat                 Allocated to registers ;size:1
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
code_XC8M8632_MAIN	code
;***
;  pBlock Stats: dbName = M
;***
;has an exit
;functions called:
;   _file_clrRam
;   _file_init
;   _file_IDLEWake_slep
;   _file_clrRam
;   _file_init
;   _file_IDLEWake_slep
;; Starting pCode block
S_XC8M8632_MAIN__main	code
_main:	;Function start
; 2 exit points
;	.line	69; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\10_XC8M8632_IDLE\XC8M8632_MAIN.C	file_clrRam();			//清RAM
	CALL	_file_clrRam
;	.line	70; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\10_XC8M8632_IDLE\XC8M8632_MAIN.C	file_init();			//io寄存器初始化
	CALL	_file_init
;	.line	71; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\10_XC8M8632_IDLE\XC8M8632_MAIN.C	EI();					//打开总中断
	ei	
_00117_DS_:
;	.line	74; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\10_XC8M8632_IDLE\XC8M8632_MAIN.C	CWDT();	
	CWDT	
;	.line	75; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\10_XC8M8632_IDLE\XC8M8632_MAIN.C	file_IDLEWake_slep();
	CALL	_file_IDLEWake_slep
	JMP	_00117_DS_
;	.line	77; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\10_XC8M8632_IDLE\XC8M8632_MAIN.C	}
	RET	
; exit point of _main

;***
;  pBlock Stats: dbName = C
;***
;has an exit
;; Starting pCode block
S_XC8M8632_MAIN__file_init	code
_file_init:	;Function start
; 2 exit points
;	.line	42; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\10_XC8M8632_IDLE\XC8M8632_MAIN.C	DI();
	di	
;	.line	43; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\10_XC8M8632_IDLE\XC8M8632_MAIN.C	WDTCON = 0;				//close WDT
	CLR	_WDTCON
;	.line	44; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\10_XC8M8632_IDLE\XC8M8632_MAIN.C	TC0CON = 0x00;			//bit5=0,P62为输出口
	CLR	_TC0CON
;	.line	46; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\10_XC8M8632_IDLE\XC8M8632_MAIN.C	PORT5 = 0x00;			//P5口输出低
	CLR	_PORT5
;	.line	47; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\10_XC8M8632_IDLE\XC8M8632_MAIN.C	PORT6 = 0x00;			//P6
	CLR	_PORT6
;	.line	49; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\10_XC8M8632_IDLE\XC8M8632_MAIN.C	P5CON = 0x00;			//P5口设为输出 0:out 1:in
	CLR	_P5CON
;	.line	50; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\10_XC8M8632_IDLE\XC8M8632_MAIN.C	P6CON = 0x00;			//P6  
	CLR	_P6CON
;	.line	52; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\10_XC8M8632_IDLE\XC8M8632_MAIN.C	P5PH = 0xff;			//P5上拉 0:enadle 
	MOV	A,@0xff
	MOV	_P5PH,A
;	.line	53; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\10_XC8M8632_IDLE\XC8M8632_MAIN.C	P6PH = 0xff;			//P6
	MOV	A,@0xff
	MOV	_P6PH,A
;	.line	55; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\10_XC8M8632_IDLE\XC8M8632_MAIN.C	P5PD = 0xff;			//P5下拉 0:enadle
	MOV	A,@0xff
	MOV	_P5PD,A
;	.line	56; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\10_XC8M8632_IDLE\XC8M8632_MAIN.C	P6PD = 0xff;			//P6
	MOV	A,@0xff
	MOV	_P6PD,A
;	.line	58; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\10_XC8M8632_IDLE\XC8M8632_MAIN.C	INTE0 = 0x00;			//
	CLR	_INTE0
;	.line	59; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\10_XC8M8632_IDLE\XC8M8632_MAIN.C	INTE1 = 0x00;			//TC0
	CLR	_INTE1
;	.line	60; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\10_XC8M8632_IDLE\XC8M8632_MAIN.C	INTF0 = 0;
	CLR	_INTF0
;	.line	61; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\10_XC8M8632_IDLE\XC8M8632_MAIN.C	INTF1 = 0;
	CLR	_INTF1
;	.line	62; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\10_XC8M8632_IDLE\XC8M8632_MAIN.C	}
	RET	
; exit point of _file_init

;***
;  pBlock Stats: dbName = C
;***
;has an exit
;; Starting pCode block
S_XC8M8632_MAIN__file_clrRam	code
_file_clrRam:	;Function start
; 2 exit points
;	.line	33; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\10_XC8M8632_IDLE\XC8M8632_MAIN.C	for(RSR = 0x00;RSR < 0xAF;RSR++)	//清零 BANK0 RAM 
	CLR	_RSR
_00107_DS_:
	MOV	A,@0xaf
	SUB	A,_RSR
	JBTC	STATUS,0
	JMP	_00105_DS_
;	.line	34; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\10_XC8M8632_IDLE\XC8M8632_MAIN.C	{IAR = 0;}
	CLR	_IAR
;	.line	33; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\10_XC8M8632_IDLE\XC8M8632_MAIN.C	for(RSR = 0x00;RSR < 0xAF;RSR++)	//清零 BANK0 RAM 
	INC	_RSR
	JMP	_00107_DS_
_00105_DS_:
;	.line	35; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\10_XC8M8632_IDLE\XC8M8632_MAIN.C	IAR = 0;
	CLR	_IAR
;	.line	36; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\10_XC8M8632_IDLE\XC8M8632_MAIN.C	}
	RET	
; exit point of _file_clrRam


;	code size estimation:
;	   34+    0 =    34 instructions (   68 byte)

	end
