;--------------------------------------------------------
; File Created by SLCC : free open source ANSI-C Compiler
; Version 3.6.0 #Feb  6 2025 (MSVC)
;--------------------------------------------------------
; SL port for the RISC core
;--------------------------------------------------------
;	.file	"F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\10_XC8M8632_IDLE\FILE_IDLE.C"
	list	p=XC8M8632
	radix dec
	include "XC8M8632.inc"
;--------------------------------------------------------
; external declarations
;--------------------------------------------------------
	extern	_file_clrRam
	extern	_file_init
	extern	_file_project_init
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
	global	_file_IDLEWake_slep
	global	_file_tc0_wakeIDLE_set
	global	_file_tc0_exitIDLE_set
	global	_file_tc1_wakeIDLE_set
	global	_file_tc1_exitIDLE_set
	global	_file_tc2_wakeIDLE_set
	global	_file_tc2_exitIDLE_set
	global	_reg_sleep_cnt1

;--------------------------------------------------------
; global definitions
;--------------------------------------------------------
UD_FILE_IDLE_0	udata
_reg_sleep_cnt1	res	1

;--------------------------------------------------------
; absolute symbol definitions
;--------------------------------------------------------
;--------------------------------------------------------
; compiler-defined variables
;--------------------------------------------------------
;--------------------------------------------------------
; initialized data
;--------------------------------------------------------

;@Allocation info for local variables in function 'file_tc0_wakeIDLE_set'
;@file_tc0_wakeIDLE_set file_clrRam               Allocated to registers ;size:2
;@file_tc0_wakeIDLE_set file_init                 Allocated to registers ;size:2
;@file_tc0_wakeIDLE_set file_project_init         Allocated to registers ;size:2
;@file_tc0_wakeIDLE_set file_IDLEWake_slep        Allocated to registers ;size:2
;@file_tc0_wakeIDLE_set file_tc0_wakeIDLE_set     Allocated to registers ;size:2
;@file_tc0_wakeIDLE_set RSRbits                   Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set PCHbits                   Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set PCLbits                   Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set STATUSbits                Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set TC0CONbits                Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set TC0Cbits                  Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set TBRDHbits                 Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set TBRDLbits                 Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set CPUCONbits                Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set IHRCCALbits               Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set PORT5bits                 Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set PORT6bits                 Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set P5CONbits                 Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set P6CONbits                 Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set P5PHbits                  Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set P6PHbits                  Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set P5PDbits                  Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set P6PDbits                  Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set P5IWEbits                 Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set P6IWEbits                 Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set P5AEbits                  Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set P6AEbits                  Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set ADATHbits                 Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set ADATLbits                 Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set ADCON0bits                Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set ADCON1bits                Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set TPREbits                  Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set EXINTCONbits              Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set WDTCONbits                Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set TC1CONbits                Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set TC1PRDLbits               Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set PWM1DTLbits               Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set PWM2DTLbits               Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set PWM3DTLbits               Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set TC1PRDTHbits              Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set PWM21DTHbits              Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set PWMCON1bits               Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set TC2CONbits                Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set TC2PRDLbits               Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set PWM4DTLbits               Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set PWM5DTLbits               Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set PWM6DTLbits               Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set TC2PRDTHbits              Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set PWM54DTHbits              Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set PWMCON2bits               Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set LEDRAM0bits               Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set LEDRAM1bits               Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set LEDRAM2bits               Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set LEDRAM3bits               Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set LEDRAM4bits               Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set LEDRAM5bits               Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set LEDCONbits                Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set LEDDTbits                 Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set CMPCON0bits               Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set CMPCON1bits               Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set E2PCONbits                Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set E2PDATLbits               Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set E2PDATHbits               Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set INTE0bits                 Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set INTE1bits                 Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set INTF0bits                 Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set INTF1bits                 Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set IARbits                   Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set reg_Rxdat                 Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set flag_mode                 Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set flag_key                  Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set reg_sleep_cnt1            Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set RSR                       Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set PCH                       Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set PCL                       Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set STATUS                    Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set TC0CON                    Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set TC0C                      Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set TBRDH                     Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set TBRDL                     Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set CPUCON                    Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set IHRCCAL                   Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set PORT5                     Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set PORT6                     Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set P5CON                     Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set P6CON                     Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set P5PH                      Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set P6PH                      Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set P5PD                      Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set P6PD                      Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set P5IWE                     Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set P6IWE                     Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set P5AE                      Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set P6AE                      Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set ADATH                     Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set ADATL                     Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set ADCON0                    Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set ADCON1                    Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set TPRE                      Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set EXINTCON                  Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set WDTCON                    Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set TC1CON                    Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set TC1PRDL                   Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set PWM1DTL                   Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set PWM2DTL                   Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set PWM3DTL                   Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set TC1PRDTH                  Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set PWM21DTH                  Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set PWMCON1                   Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set TC2CON                    Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set TC2PRDL                   Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set PWM4DTL                   Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set PWM5DTL                   Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set PWM6DTL                   Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set TC2PRDTH                  Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set PWM54DTH                  Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set PWMCON2                   Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set LEDRAM0                   Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set LEDRAM1                   Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set LEDRAM2                   Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set LEDRAM3                   Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set LEDRAM4                   Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set LEDRAM5                   Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set LEDCON                    Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set LEDDT                     Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set CMPCON0                   Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set CMPCON1                   Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set E2PCON                    Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set E2PDATL                   Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set E2PDATH                   Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set INTE0                     Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set INTE1                     Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set INTF0                     Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set INTF1                     Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set IAR                       Allocated to registers ;size:1
;@end Allocation info for local variables in function 'file_tc0_wakeIDLE_set';

;--------------------------------------------------------
; overlayable items in internal ram 
;--------------------------------------------------------
;	udata_ovr
;--------------------------------------------------------
; code
;--------------------------------------------------------
code_FILE_IDLE	code
;***
;  pBlock Stats: dbName = C
;***
;has an exit
;functions called:
;   _file_tc0_wakeIDLE_set
;   _file_tc0_exitIDLE_set
;   _file_tc0_wakeIDLE_set
;   _file_tc0_exitIDLE_set
;; Starting pCode block
S_FILE_IDLE__file_IDLEWake_slep	code
_file_IDLEWake_slep:	;Function start
; 2 exit points
;	.line	93; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\10_XC8M8632_IDLE\FILE_IDLE.C	for(reg_sleep_cnt1 = 0;reg_sleep_cnt1 < 10;reg_sleep_cnt1++)
	CLR	_reg_sleep_cnt1
_00130_DS_:
;	.line	95; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\10_XC8M8632_IDLE\FILE_IDLE.C	DI();
	di	
;	.line	96; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\10_XC8M8632_IDLE\FILE_IDLE.C	CWDT();
	CWDT	
;	.line	98; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\10_XC8M8632_IDLE\FILE_IDLE.C	file_tc0_wakeIDLE_set();	//低速模式下,TC0唤醒IDLE
	CALL	_file_tc0_wakeIDLE_set
;	.line	103; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\10_XC8M8632_IDLE\FILE_IDLE.C	SLEEP();
	sleep	
;	.line	104; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\10_XC8M8632_IDLE\FILE_IDLE.C	NOP();
	nop	
;	.line	105; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\10_XC8M8632_IDLE\FILE_IDLE.C	NOP();
	nop	
;	.line	107; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\10_XC8M8632_IDLE\FILE_IDLE.C	file_tc0_exitIDLE_set();	//低速模式下,TC0唤醒IDLE
	CALL	_file_tc0_exitIDLE_set
;	.line	93; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\10_XC8M8632_IDLE\FILE_IDLE.C	for(reg_sleep_cnt1 = 0;reg_sleep_cnt1 < 10;reg_sleep_cnt1++)
	INC	_reg_sleep_cnt1
	MOV	A,@0x0a
	SUB	A,_reg_sleep_cnt1
	JBTS	STATUS,0
	JMP	_00130_DS_
;	.line	112; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\10_XC8M8632_IDLE\FILE_IDLE.C	reg_sleep_cnt1 = 0;
	CLR	_reg_sleep_cnt1
;	.line	113; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\10_XC8M8632_IDLE\FILE_IDLE.C	io_ledOut = 1;	
	BTS	_PORT5bits,1
;	.line	114; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\10_XC8M8632_IDLE\FILE_IDLE.C	NOP();
	nop	
;	.line	115; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\10_XC8M8632_IDLE\FILE_IDLE.C	NOP();
	nop	
;	.line	116; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\10_XC8M8632_IDLE\FILE_IDLE.C	io_ledOut = 0; 
	BTC	_PORT5bits,1
;	.line	117; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\10_XC8M8632_IDLE\FILE_IDLE.C	}
	RET	
; exit point of _file_IDLEWake_slep

;***
;  pBlock Stats: dbName = C
;***
;has an exit
;; Starting pCode block
S_FILE_IDLE__file_tc2_exitIDLE_set	code
_file_tc2_exitIDLE_set:	;Function start
; 2 exit points
;	.line	81; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\10_XC8M8632_IDLE\FILE_IDLE.C	IDLE = 0;				//系统执行 SLEEP 指令时进入睡眠模式	
	BTC	_CPUCONbits,0
;	.line	82; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\10_XC8M8632_IDLE\FILE_IDLE.C	TC2CKS = 0;				//1:Fosc  0:Fcpu
	BTC	_TC2CONbits,4
;	.line	83; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\10_XC8M8632_IDLE\FILE_IDLE.C	TC2WE = 0;				//0:PWM唤醒禁止
	BTC	_CPUCONbits,5
;	.line	84; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\10_XC8M8632_IDLE\FILE_IDLE.C	STPHX = 0;				//0:IHRC使能 
	BTC	_CPUCONbits,2
;	.line	85; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\10_XC8M8632_IDLE\FILE_IDLE.C	CLKMD = 0;				//0:系统时钟使用IHRC
	BTC	_CPUCONbits,1
;	.line	86; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\10_XC8M8632_IDLE\FILE_IDLE.C	}
	RET	
; exit point of _file_tc2_exitIDLE_set

;***
;  pBlock Stats: dbName = C
;***
;has an exit
;; Starting pCode block
S_FILE_IDLE__file_tc2_wakeIDLE_set	code
_file_tc2_wakeIDLE_set:	;Function start
; 2 exit points
;	.line	67; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\10_XC8M8632_IDLE\FILE_IDLE.C	TC2PRDL = 255;			//周期寄存器	
	MOV	A,@0xff
	MOV	_TC2PRDL,A
;	.line	68; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\10_XC8M8632_IDLE\FILE_IDLE.C	TC2CON = 0x88;
	MOV	A,@0x88
	MOV	_TC2CON,A
;	.line	69; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\10_XC8M8632_IDLE\FILE_IDLE.C	NOP();
	nop	
;	.line	70; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\10_XC8M8632_IDLE\FILE_IDLE.C	NOP();		
	nop	
;	.line	71; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\10_XC8M8632_IDLE\FILE_IDLE.C	INTF1 = 0x00;
	CLR	_INTF1
;	.line	72; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\10_XC8M8632_IDLE\FILE_IDLE.C	IDLE = 1;				//1:系统执行 SLEEP 指令时进入空闲模式，系统时钟正常工作
	BTS	_CPUCONbits,0
;	.line	73; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\10_XC8M8632_IDLE\FILE_IDLE.C	TC2WE = 1;				//1:TC2唤醒使能，可唤醒空闲模式 
	BTS	_CPUCONbits,5
;	.line	74; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\10_XC8M8632_IDLE\FILE_IDLE.C	TC2CKS = 1;				//1:Fosc  0:Fcpu 
	BTS	_TC2CONbits,4
;	.line	75; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\10_XC8M8632_IDLE\FILE_IDLE.C	CLKMD = 1;				//1:ILRC  0:IHRC  
	BTS	_CPUCONbits,1
;	.line	76; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\10_XC8M8632_IDLE\FILE_IDLE.C	STPHX = 1;				//1:IHRC禁止 0:IHRC使能 
	BTS	_CPUCONbits,2
;	.line	77; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\10_XC8M8632_IDLE\FILE_IDLE.C	}
	RET	
; exit point of _file_tc2_wakeIDLE_set

;***
;  pBlock Stats: dbName = C
;***
;has an exit
;; Starting pCode block
S_FILE_IDLE__file_tc1_exitIDLE_set	code
_file_tc1_exitIDLE_set:	;Function start
; 2 exit points
;	.line	55; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\10_XC8M8632_IDLE\FILE_IDLE.C	IDLE = 0;				//系统执行 SLEEP 指令时进入睡眠模式	
	BTC	_CPUCONbits,0
;	.line	56; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\10_XC8M8632_IDLE\FILE_IDLE.C	TC1CKS = 0;				//1:Fosc  0:Fcpu
	BTC	_TC1CONbits,4
;	.line	57; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\10_XC8M8632_IDLE\FILE_IDLE.C	TC1WE = 0;				//0:PWM唤醒禁止
	BTC	_CPUCONbits,4
;	.line	58; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\10_XC8M8632_IDLE\FILE_IDLE.C	STPHX = 0;				//0:IHRC使能 
	BTC	_CPUCONbits,2
;	.line	59; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\10_XC8M8632_IDLE\FILE_IDLE.C	CLKMD = 0;				//0:系统时钟使用IHRC
	BTC	_CPUCONbits,1
;	.line	60; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\10_XC8M8632_IDLE\FILE_IDLE.C	}
	RET	
; exit point of _file_tc1_exitIDLE_set

;***
;  pBlock Stats: dbName = C
;***
;has an exit
;; Starting pCode block
S_FILE_IDLE__file_tc1_wakeIDLE_set	code
_file_tc1_wakeIDLE_set:	;Function start
; 2 exit points
;	.line	40; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\10_XC8M8632_IDLE\FILE_IDLE.C	TC1PRDL = 255;			//周期寄存器	
	MOV	A,@0xff
	MOV	_TC1PRDL,A
;	.line	41; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\10_XC8M8632_IDLE\FILE_IDLE.C	TC1CON = 0x88;
	MOV	A,@0x88
	MOV	_TC1CON,A
;	.line	42; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\10_XC8M8632_IDLE\FILE_IDLE.C	NOP();
	nop	
;	.line	43; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\10_XC8M8632_IDLE\FILE_IDLE.C	NOP();		
	nop	
;	.line	44; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\10_XC8M8632_IDLE\FILE_IDLE.C	INTF0 = 0x00;
	CLR	_INTF0
;	.line	45; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\10_XC8M8632_IDLE\FILE_IDLE.C	INTF1 = 0x00;
	CLR	_INTF1
;	.line	46; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\10_XC8M8632_IDLE\FILE_IDLE.C	IDLE = 1;				//1:系统执行 SLEEP 指令时进入空闲模式，系统时钟正常工作
	BTS	_CPUCONbits,0
;	.line	47; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\10_XC8M8632_IDLE\FILE_IDLE.C	TC1WE = 1;				//1:TC1唤醒使能，可唤醒空闲模式 
	BTS	_CPUCONbits,4
;	.line	48; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\10_XC8M8632_IDLE\FILE_IDLE.C	TC1CKS = 1;				//1:Fosc  0:Fcpu
	BTS	_TC1CONbits,4
;	.line	49; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\10_XC8M8632_IDLE\FILE_IDLE.C	CLKMD = 1;				//1:ILRC  0:IHRC  
	BTS	_CPUCONbits,1
;	.line	50; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\10_XC8M8632_IDLE\FILE_IDLE.C	STPHX = 1;				//1:IHRC禁止 0:IHRC使能 
	BTS	_CPUCONbits,2
;	.line	51; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\10_XC8M8632_IDLE\FILE_IDLE.C	}
	RET	
; exit point of _file_tc1_wakeIDLE_set

;***
;  pBlock Stats: dbName = C
;***
;has an exit
;; Starting pCode block
S_FILE_IDLE__file_tc0_exitIDLE_set	code
_file_tc0_exitIDLE_set:	;Function start
; 2 exit points
;	.line	29; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\10_XC8M8632_IDLE\FILE_IDLE.C	IDLE = 0;				//0:系统执行 SLEEP 指令时进入睡眠模式
	BTC	_CPUCONbits,0
;	.line	30; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\10_XC8M8632_IDLE\FILE_IDLE.C	TC0WE = 0;				//0:TC0 唤醒禁止	
	BTC	_CPUCONbits,3
;	.line	31; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\10_XC8M8632_IDLE\FILE_IDLE.C	STPHX = 0;				//0:IHRC使能 
	BTC	_CPUCONbits,2
;	.line	32; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\10_XC8M8632_IDLE\FILE_IDLE.C	CLKMD = 0;				//0:系统时钟使用IHRC
	BTC	_CPUCONbits,1
;	.line	33; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\10_XC8M8632_IDLE\FILE_IDLE.C	}
	RET	
; exit point of _file_tc0_exitIDLE_set

;***
;  pBlock Stats: dbName = C
;***
;has an exit
;; Starting pCode block
S_FILE_IDLE__file_tc0_wakeIDLE_set	code
_file_tc0_wakeIDLE_set:	;Function start
; 2 exit points
;	.line	16; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\10_XC8M8632_IDLE\FILE_IDLE.C	TC0C = 0;	
	CLR	_TC0C
;	.line	17; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\10_XC8M8632_IDLE\FILE_IDLE.C	TC0CON = 0xc8;			//Fosc 2分频
	MOV	A,@0xc8
	MOV	_TC0CON,A
;	.line	18; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\10_XC8M8632_IDLE\FILE_IDLE.C	NOP();
	nop	
;	.line	19; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\10_XC8M8632_IDLE\FILE_IDLE.C	NOP();
	nop	
;	.line	20; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\10_XC8M8632_IDLE\FILE_IDLE.C	INTF1 = 0x00;
	CLR	_INTF1
;	.line	21; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\10_XC8M8632_IDLE\FILE_IDLE.C	INTF0 = 0x00;				
	CLR	_INTF0
;	.line	22; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\10_XC8M8632_IDLE\FILE_IDLE.C	IDLE = 1;				//1:系统执行 SLEEP 指令时进入空闲模式，系统时钟正常工作
	BTS	_CPUCONbits,0
;	.line	23; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\10_XC8M8632_IDLE\FILE_IDLE.C	TC0WE = 1;				//1:TC0唤醒使能,可唤醒空闲模式
	BTS	_CPUCONbits,3
;	.line	24; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\10_XC8M8632_IDLE\FILE_IDLE.C	CLKMD = 1;				//1:ILRC  0:IHRC  
	BTS	_CPUCONbits,1
;	.line	25; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\10_XC8M8632_IDLE\FILE_IDLE.C	STPHX = 1;				//1:IHRC禁止 0:IHRC使能 	
	BTS	_CPUCONbits,2
;	.line	26; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\10_XC8M8632_IDLE\FILE_IDLE.C	}
	RET	
; exit point of _file_tc0_wakeIDLE_set


;	code size estimation:
;	   62+    0 =    62 instructions (  124 byte)

	end
