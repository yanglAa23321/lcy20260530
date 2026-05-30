;--------------------------------------------------------
; File Created by SLCC : free open source ANSI-C Compiler
; Version 3.6.0 #May 19 2025 (MSVC)
;--------------------------------------------------------
; SL port for the RISC core
;--------------------------------------------------------
;	.file	"F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\8_XC8M6600_IDLE\FILE_IDLE.C"
	list	p=XC8M6600
	radix dec
	include "XC8M6600.inc"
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
	extern	_TBRDHbits
	extern	_TBRDLbits
	extern	_CPUCONbits
	extern	_IHRCCALbits
	extern	_PORT5bits
	extern	_PORT6bits
	extern	_PORT7bits
	extern	_P5CONbits
	extern	_P6CONbits
	extern	_P7CONbits
	extern	_P5PHbits
	extern	_P6PHbits
	extern	_P7PHbits
	extern	_P5PDbits
	extern	_P6PDbits
	extern	_P7PDbits
	extern	_P5IWEbits
	extern	_P6IWEbits
	extern	_P7IWEbits
	extern	_P5AEbits
	extern	_P6AEbits
	extern	_P7AEbits
	extern	_ADATHbits
	extern	_ADATLbits
	extern	_DACONbits
	extern	_ADCON0bits
	extern	_ADCON1bits
	extern	_VREFCALbits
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
	extern	_TC0CONbits
	extern	_TC0Cbits
	extern	_PWM7DTLbits
	extern	_PWM7CONbits
	extern	_TC3CONbits
	extern	_TC3CLbits
	extern	_TC3CHbits
	extern	_INTE0bits
	extern	_INTE1bits
	extern	_INTF0bits
	extern	_INTF1bits
	extern	_E2PCONbits
	extern	_E2PDATLbits
	extern	_E2PDATHbits
	extern	_SSICON0bits
	extern	_SSICON1bits
	extern	_I2CADDRbits
	extern	_SSIBUFbits
	extern	_SSISR0bits
	extern	_SSISR1bits
	extern	_CMPCON0bits
	extern	_CMPCON1bits
	extern	_LEDRAM0bits
	extern	_LEDRAM1bits
	extern	_LEDRAM2bits
	extern	_LEDRAM3bits
	extern	_LEDRAM4bits
	extern	_LEDRAM5bits
	extern	_LEDRAM6bits
	extern	_LEDRAM7bits
	extern	_LEDCONbits
	extern	_LEDDTbits
	extern	_IARbits
	extern	_reg_Rxdat
	extern	_flag_mode
	extern	_flag_key
	extern	_RSR
	extern	_PCH
	extern	_PCL
	extern	_STATUS
	extern	_TBRDH
	extern	_TBRDL
	extern	_CPUCON
	extern	_IHRCCAL
	extern	_PORT5
	extern	_PORT6
	extern	_PORT7
	extern	_P5CON
	extern	_P6CON
	extern	_P7CON
	extern	_P5PH
	extern	_P6PH
	extern	_P7PH
	extern	_P5PD
	extern	_P6PD
	extern	_P7PD
	extern	_P5IWE
	extern	_P6IWE
	extern	_P7IWE
	extern	_P5AE
	extern	_P6AE
	extern	_P7AE
	extern	_ADATH
	extern	_ADATL
	extern	_DACON
	extern	_ADCON0
	extern	_ADCON1
	extern	_VREFCAL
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
	extern	_TC0CON
	extern	_TC0C
	extern	_PWM7DTL
	extern	_PWM7CON
	extern	_TC3CON
	extern	_TC3CL
	extern	_TC3CH
	extern	_INTE0
	extern	_INTE1
	extern	_INTF0
	extern	_INTF1
	extern	_E2PCON
	extern	_E2PDATL
	extern	_E2PDATH
	extern	_SSICON0
	extern	_SSICON1
	extern	_I2CADDR
	extern	_SSIBUF
	extern	_SSISR0
	extern	_SSISR1
	extern	_CMPCON0
	extern	_CMPCON1
	extern	_LEDRAM0
	extern	_LEDRAM1
	extern	_LEDRAM2
	extern	_LEDRAM3
	extern	_LEDRAM4
	extern	_LEDRAM5
	extern	_LEDRAM6
	extern	_LEDRAM7
	extern	_LEDCON
	extern	_LEDDT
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
	global	_file_tc3_wakeIDLE_set
	global	_file_tc3_exitIDLE_set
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
;@file_tc0_wakeIDLE_set TBRDHbits                 Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set TBRDLbits                 Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set CPUCONbits                Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set IHRCCALbits               Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set PORT5bits                 Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set PORT6bits                 Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set PORT7bits                 Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set P5CONbits                 Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set P6CONbits                 Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set P7CONbits                 Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set P5PHbits                  Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set P6PHbits                  Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set P7PHbits                  Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set P5PDbits                  Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set P6PDbits                  Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set P7PDbits                  Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set P5IWEbits                 Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set P6IWEbits                 Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set P7IWEbits                 Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set P5AEbits                  Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set P6AEbits                  Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set P7AEbits                  Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set ADATHbits                 Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set ADATLbits                 Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set DACONbits                 Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set ADCON0bits                Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set ADCON1bits                Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set VREFCALbits               Allocated to registers ;size:1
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
;@file_tc0_wakeIDLE_set TC0CONbits                Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set TC0Cbits                  Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set PWM7DTLbits               Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set PWM7CONbits               Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set TC3CONbits                Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set TC3CLbits                 Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set TC3CHbits                 Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set INTE0bits                 Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set INTE1bits                 Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set INTF0bits                 Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set INTF1bits                 Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set E2PCONbits                Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set E2PDATLbits               Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set E2PDATHbits               Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set SSICON0bits               Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set SSICON1bits               Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set I2CADDRbits               Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set SSIBUFbits                Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set SSISR0bits                Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set SSISR1bits                Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set CMPCON0bits               Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set CMPCON1bits               Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set LEDRAM0bits               Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set LEDRAM1bits               Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set LEDRAM2bits               Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set LEDRAM3bits               Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set LEDRAM4bits               Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set LEDRAM5bits               Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set LEDRAM6bits               Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set LEDRAM7bits               Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set LEDCONbits                Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set LEDDTbits                 Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set IARbits                   Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set reg_Rxdat                 Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set flag_mode                 Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set flag_key                  Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set reg_sleep_cnt1            Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set RSR                       Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set PCH                       Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set PCL                       Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set STATUS                    Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set TBRDH                     Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set TBRDL                     Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set CPUCON                    Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set IHRCCAL                   Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set PORT5                     Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set PORT6                     Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set PORT7                     Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set P5CON                     Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set P6CON                     Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set P7CON                     Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set P5PH                      Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set P6PH                      Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set P7PH                      Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set P5PD                      Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set P6PD                      Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set P7PD                      Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set P5IWE                     Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set P6IWE                     Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set P7IWE                     Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set P5AE                      Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set P6AE                      Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set P7AE                      Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set ADATH                     Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set ADATL                     Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set DACON                     Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set ADCON0                    Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set ADCON1                    Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set VREFCAL                   Allocated to registers ;size:1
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
;@file_tc0_wakeIDLE_set TC0CON                    Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set TC0C                      Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set PWM7DTL                   Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set PWM7CON                   Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set TC3CON                    Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set TC3CL                     Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set TC3CH                     Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set INTE0                     Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set INTE1                     Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set INTF0                     Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set INTF1                     Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set E2PCON                    Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set E2PDATL                   Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set E2PDATH                   Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set SSICON0                   Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set SSICON1                   Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set I2CADDR                   Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set SSIBUF                    Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set SSISR0                    Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set SSISR1                    Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set CMPCON0                   Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set CMPCON1                   Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set LEDRAM0                   Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set LEDRAM1                   Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set LEDRAM2                   Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set LEDRAM3                   Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set LEDRAM4                   Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set LEDRAM5                   Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set LEDRAM6                   Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set LEDRAM7                   Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set LEDCON                    Allocated to registers ;size:1
;@file_tc0_wakeIDLE_set LEDDT                     Allocated to registers ;size:1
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
;	.line	121; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\8_XC8M6600_IDLE\FILE_IDLE.C	for(reg_sleep_cnt1 = 0;reg_sleep_cnt1 < 10;reg_sleep_cnt1++)
	CLR	_reg_sleep_cnt1
_00138_DS_:
;	.line	123; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\8_XC8M6600_IDLE\FILE_IDLE.C	DI();
	di	
;	.line	124; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\8_XC8M6600_IDLE\FILE_IDLE.C	CWDT();
	CWDT	
;	.line	126; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\8_XC8M6600_IDLE\FILE_IDLE.C	file_tc0_wakeIDLE_set();	//低速模式下,TC0唤醒IDLE
	CALL	_file_tc0_wakeIDLE_set
;	.line	132; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\8_XC8M6600_IDLE\FILE_IDLE.C	SLEEP();
	sleep	
;	.line	133; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\8_XC8M6600_IDLE\FILE_IDLE.C	NOP();
	nop	
;	.line	134; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\8_XC8M6600_IDLE\FILE_IDLE.C	NOP();
	nop	
;	.line	136; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\8_XC8M6600_IDLE\FILE_IDLE.C	file_tc0_exitIDLE_set();	//低速模式下,TC0唤醒IDLE
	CALL	_file_tc0_exitIDLE_set
;	.line	121; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\8_XC8M6600_IDLE\FILE_IDLE.C	for(reg_sleep_cnt1 = 0;reg_sleep_cnt1 < 10;reg_sleep_cnt1++)
	INC	_reg_sleep_cnt1
	MOV	A,@0x0a
	SUB	A,_reg_sleep_cnt1
	JBTS	STATUS,0
	JMP	_00138_DS_
;	.line	142; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\8_XC8M6600_IDLE\FILE_IDLE.C	reg_sleep_cnt1 = 0;
	CLR	_reg_sleep_cnt1
;	.line	143; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\8_XC8M6600_IDLE\FILE_IDLE.C	io_ledOut = 1;	
	BTS	_PORT7bits,1
;	.line	144; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\8_XC8M6600_IDLE\FILE_IDLE.C	NOP();
	nop	
;	.line	145; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\8_XC8M6600_IDLE\FILE_IDLE.C	NOP();
	nop	
;	.line	146; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\8_XC8M6600_IDLE\FILE_IDLE.C	io_ledOut = 0; 
	BTC	_PORT7bits,1
;	.line	147; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\8_XC8M6600_IDLE\FILE_IDLE.C	}
	RET	
; exit point of _file_IDLEWake_slep

;***
;  pBlock Stats: dbName = C
;***
;has an exit
;; Starting pCode block
S_FILE_IDLE__file_tc3_exitIDLE_set	code
_file_tc3_exitIDLE_set:	;Function start
; 2 exit points
;	.line	109; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\8_XC8M6600_IDLE\FILE_IDLE.C	IDLE = 0;				//系统执行 SLEEP 指令时进入睡眠模式	
	BTC	_CPUCONbits,0
;	.line	110; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\8_XC8M6600_IDLE\FILE_IDLE.C	TC3CKS = 0;				//1:ILRC  0:Fosc
	BTC	_TC3CONbits,6
;	.line	111; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\8_XC8M6600_IDLE\FILE_IDLE.C	TC3WE = 0;				//0:唤醒禁止
	BTC	_CPUCONbits,6
;	.line	112; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\8_XC8M6600_IDLE\FILE_IDLE.C	STPHX = 0;				//0:IHRC使能 
	BTC	_CPUCONbits,2
;	.line	113; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\8_XC8M6600_IDLE\FILE_IDLE.C	CLKMD = 0;				//0:系统时钟使用IHRC
	BTC	_CPUCONbits,1
;	.line	114; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\8_XC8M6600_IDLE\FILE_IDLE.C	}
	RET	
; exit point of _file_tc3_exitIDLE_set

;***
;  pBlock Stats: dbName = C
;***
;has an exit
;; Starting pCode block
S_FILE_IDLE__file_tc3_wakeIDLE_set	code
_file_tc3_wakeIDLE_set:	;Function start
; 2 exit points
;	.line	94; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\8_XC8M6600_IDLE\FILE_IDLE.C	TC3CL = 0;				//
	CLR	_TC3CL
;	.line	95; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\8_XC8M6600_IDLE\FILE_IDLE.C	TC3CH = 0;				//	
	CLR	_TC3CH
;	.line	96; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\8_XC8M6600_IDLE\FILE_IDLE.C	TC3CON = 0xa8;
	MOV	A,@0xa8
	MOV	_TC3CON,A
;	.line	97; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\8_XC8M6600_IDLE\FILE_IDLE.C	NOP();
	nop	
;	.line	98; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\8_XC8M6600_IDLE\FILE_IDLE.C	NOP();		
	nop	
;	.line	99; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\8_XC8M6600_IDLE\FILE_IDLE.C	INTF1 = 0x00;
	CLR	_INTF1
;	.line	100; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\8_XC8M6600_IDLE\FILE_IDLE.C	IDLE = 1;				//1:系统执行 SLEEP 指令时进入空闲模式，系统时钟正常工作
	BTS	_CPUCONbits,0
;	.line	101; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\8_XC8M6600_IDLE\FILE_IDLE.C	TC3WE = 1;				//1:TC3唤醒使能，可唤醒空闲模式 
	BTS	_CPUCONbits,6
;	.line	102; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\8_XC8M6600_IDLE\FILE_IDLE.C	TC3CKS = 1;				//1:ILRC  0:Fosc
	BTS	_TC3CONbits,6
;	.line	103; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\8_XC8M6600_IDLE\FILE_IDLE.C	CLKMD = 1;				//1:ILRC  0:IHRC  
	BTS	_CPUCONbits,1
;	.line	104; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\8_XC8M6600_IDLE\FILE_IDLE.C	STPHX = 1;				//1:IHRC禁止 0:IHRC使能 
	BTS	_CPUCONbits,2
;	.line	105; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\8_XC8M6600_IDLE\FILE_IDLE.C	}
	RET	
; exit point of _file_tc3_wakeIDLE_set

;***
;  pBlock Stats: dbName = C
;***
;has an exit
;; Starting pCode block
S_FILE_IDLE__file_tc2_exitIDLE_set	code
_file_tc2_exitIDLE_set:	;Function start
; 2 exit points
;	.line	81; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\8_XC8M6600_IDLE\FILE_IDLE.C	IDLE = 0;				//系统执行 SLEEP 指令时进入睡眠模式	
	BTC	_CPUCONbits,0
;	.line	83; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\8_XC8M6600_IDLE\FILE_IDLE.C	TC2WE = 0;				//0:PWM唤醒禁止
	BTC	_CPUCONbits,5
;	.line	84; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\8_XC8M6600_IDLE\FILE_IDLE.C	STPHX = 0;				//0:IHRC使能 
	BTC	_CPUCONbits,2
;	.line	85; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\8_XC8M6600_IDLE\FILE_IDLE.C	CLKMD = 0;				//0:系统时钟使用IHRC
	BTC	_CPUCONbits,1
;	.line	86; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\8_XC8M6600_IDLE\FILE_IDLE.C	}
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
;	.line	67; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\8_XC8M6600_IDLE\FILE_IDLE.C	TC2PRDL = 255;			//周期寄存器	
	MOV	A,@0xff
	MOV	_TC2PRDL,A
;	.line	68; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\8_XC8M6600_IDLE\FILE_IDLE.C	TC2CON = 0x88;
	MOV	A,@0x88
	MOV	_TC2CON,A
;	.line	69; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\8_XC8M6600_IDLE\FILE_IDLE.C	NOP();
	nop	
;	.line	70; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\8_XC8M6600_IDLE\FILE_IDLE.C	NOP();		
	nop	
;	.line	71; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\8_XC8M6600_IDLE\FILE_IDLE.C	INTF1 = 0x00;
	CLR	_INTF1
;	.line	72; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\8_XC8M6600_IDLE\FILE_IDLE.C	IDLE = 1;				//1:系统执行 SLEEP 指令时进入空闲模式，系统时钟正常工作
	BTS	_CPUCONbits,0
;	.line	73; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\8_XC8M6600_IDLE\FILE_IDLE.C	TC2WE = 1;				//1:TC2唤醒使能，可唤醒空闲模式 
	BTS	_CPUCONbits,5
;	.line	75; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\8_XC8M6600_IDLE\FILE_IDLE.C	CLKMD = 1;				//1:ILRC  0:IHRC  
	BTS	_CPUCONbits,1
;	.line	76; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\8_XC8M6600_IDLE\FILE_IDLE.C	STPHX = 1;				//1:IHRC禁止 0:IHRC使能 
	BTS	_CPUCONbits,2
;	.line	77; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\8_XC8M6600_IDLE\FILE_IDLE.C	}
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
;	.line	55; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\8_XC8M6600_IDLE\FILE_IDLE.C	IDLE = 0;				//系统执行 SLEEP 指令时进入睡眠模式	
	BTC	_CPUCONbits,0
;	.line	57; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\8_XC8M6600_IDLE\FILE_IDLE.C	TC1WE = 0;				//0:PWM唤醒禁止
	BTC	_CPUCONbits,4
;	.line	58; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\8_XC8M6600_IDLE\FILE_IDLE.C	STPHX = 0;				//0:IHRC使能 
	BTC	_CPUCONbits,2
;	.line	59; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\8_XC8M6600_IDLE\FILE_IDLE.C	CLKMD = 0;				//0:系统时钟使用IHRC
	BTC	_CPUCONbits,1
;	.line	60; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\8_XC8M6600_IDLE\FILE_IDLE.C	}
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
;	.line	41; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\8_XC8M6600_IDLE\FILE_IDLE.C	TC1PRDL = 255;			//周期寄存器	
	MOV	A,@0xff
	MOV	_TC1PRDL,A
;	.line	42; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\8_XC8M6600_IDLE\FILE_IDLE.C	TC1CON = 0x88;
	MOV	A,@0x88
	MOV	_TC1CON,A
;	.line	43; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\8_XC8M6600_IDLE\FILE_IDLE.C	NOP();
	nop	
;	.line	44; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\8_XC8M6600_IDLE\FILE_IDLE.C	NOP();		
	nop	
;	.line	45; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\8_XC8M6600_IDLE\FILE_IDLE.C	INTF1 = 0x00;
	CLR	_INTF1
;	.line	46; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\8_XC8M6600_IDLE\FILE_IDLE.C	IDLE = 1;				//1:系统执行 SLEEP 指令时进入空闲模式，系统时钟正常工作
	BTS	_CPUCONbits,0
;	.line	47; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\8_XC8M6600_IDLE\FILE_IDLE.C	TC1WE = 1;				//1:TC1唤醒使能，可唤醒空闲模式 
	BTS	_CPUCONbits,4
;	.line	49; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\8_XC8M6600_IDLE\FILE_IDLE.C	CLKMD = 1;				//1:ILRC  0:IHRC  
	BTS	_CPUCONbits,1
;	.line	50; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\8_XC8M6600_IDLE\FILE_IDLE.C	STPHX = 1;				//1:IHRC禁止 0:IHRC使能 
	BTS	_CPUCONbits,2
;	.line	51; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\8_XC8M6600_IDLE\FILE_IDLE.C	}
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
;	.line	30; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\8_XC8M6600_IDLE\FILE_IDLE.C	IDLE = 0;				//0:系统执行 SLEEP 指令时进入睡眠模式
	BTC	_CPUCONbits,0
;	.line	31; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\8_XC8M6600_IDLE\FILE_IDLE.C	TC0WE = 0;				//0:TC0 唤醒禁止	
	BTC	_CPUCONbits,3
;	.line	32; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\8_XC8M6600_IDLE\FILE_IDLE.C	STPHX = 0;				//0:IHRC使能 
	BTC	_CPUCONbits,2
;	.line	33; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\8_XC8M6600_IDLE\FILE_IDLE.C	CLKMD = 0;				//0:系统时钟使用IHRC
	BTC	_CPUCONbits,1
;	.line	34; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\8_XC8M6600_IDLE\FILE_IDLE.C	}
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
;	.line	17; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\8_XC8M6600_IDLE\FILE_IDLE.C	TC0C = 0;	
	CLR	_TC0C
;	.line	18; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\8_XC8M6600_IDLE\FILE_IDLE.C	TC0CON = 0xc8;			//2分频
	MOV	A,@0xc8
	MOV	_TC0CON,A
;	.line	19; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\8_XC8M6600_IDLE\FILE_IDLE.C	NOP();
	nop	
;	.line	20; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\8_XC8M6600_IDLE\FILE_IDLE.C	NOP();
	nop	
;	.line	21; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\8_XC8M6600_IDLE\FILE_IDLE.C	INTF1 = 0x00;
	CLR	_INTF1
;	.line	22; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\8_XC8M6600_IDLE\FILE_IDLE.C	INTF0 = 0x00;				
	CLR	_INTF0
;	.line	23; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\8_XC8M6600_IDLE\FILE_IDLE.C	IDLE = 1;				//1:系统执行 SLEEP 指令时进入空闲模式，系统时钟正常工作
	BTS	_CPUCONbits,0
;	.line	24; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\8_XC8M6600_IDLE\FILE_IDLE.C	TC0WE = 1;				//1:TC0唤醒使能,可唤醒空闲模式
	BTS	_CPUCONbits,3
;	.line	25; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\8_XC8M6600_IDLE\FILE_IDLE.C	CLKMD = 1;				//1:ILRC  0:IHRC  
	BTS	_CPUCONbits,1
;	.line	26; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\8_XC8M6600_IDLE\FILE_IDLE.C	STPHX = 1;				//1:IHRC禁止 0:IHRC使能 	
	BTS	_CPUCONbits,2
;	.line	27; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\8_XC8M6600_IDLE\FILE_IDLE.C	}
	RET	
; exit point of _file_tc0_wakeIDLE_set


;	code size estimation:
;	   74+    0 =    74 instructions (  148 byte)

	end
