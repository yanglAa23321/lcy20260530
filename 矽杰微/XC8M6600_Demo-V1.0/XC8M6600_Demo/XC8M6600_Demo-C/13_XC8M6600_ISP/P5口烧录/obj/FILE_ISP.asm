;--------------------------------------------------------
; File Created by SLCC : free open source ANSI-C Compiler
; Version 3.6.0 #May 19 2025 (MSVC)
;--------------------------------------------------------
; SL port for the RISC core
;--------------------------------------------------------
;	.file	"F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\13_XC8M6600_ISP\P5口烧录\FILE_ISP.C"
	list	p=XC8M6600
	radix dec
	include "XC8M6600.inc"
;--------------------------------------------------------
; external declarations
;--------------------------------------------------------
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
;--------------------------------------------------------
; global declarations
;--------------------------------------------------------
	global	_delayMs
	global	_delayUs
	global	_file_ISP
	global	_file_init
	global	_file_clrRam
	global	_int_isr
	global	_file_SLEEP
	global	_main
	global	_reg_ISP_Dat
	global	_reg_sleep_cnt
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
UD_FILE_ISP_0	udata
_reg_ISP_Dat	res	2

UD_FILE_ISP_1	udata
_reg_sleep_cnt	res	1

UD_FILE_ISP_2	udata
_flag_mode	res	1

UD_FILE_ISP_3	udata
_flag_key	res	1

;--------------------------------------------------------
; absolute symbol definitions
;--------------------------------------------------------
;--------------------------------------------------------
; compiler-defined variables
;--------------------------------------------------------
UDL_FILE_ISP_0	udata
r0x1009	res	1
r0x100A	res	1
r0x1004	res	1
r0x1005	res	1
r0x1006	res	1
r0x1007	res	1
r0x1008	res	1
;--------------------------------------------------------
; initialized data
;--------------------------------------------------------

;@Allocation info for local variables in function 'int_isr'
;@int_isr file_clrRam               Allocated to registers ;size:2
;@int_isr file_init                 Allocated to registers ;size:2
;@int_isr file_project_init         Allocated to registers ;size:2
;@int_isr file_ISP                  Allocated to registers ;size:2
;@int_isr delayUs                   Allocated to registers ;size:2
;@int_isr delayMs                   Allocated to registers ;size:2
;@int_isr int_isr                   Allocated to registers ;size:2
;@int_isr RSRbits                   Allocated to registers ;size:1
;@int_isr PCHbits                   Allocated to registers ;size:1
;@int_isr PCLbits                   Allocated to registers ;size:1
;@int_isr STATUSbits                Allocated to registers ;size:1
;@int_isr TBRDHbits                 Allocated to registers ;size:1
;@int_isr TBRDLbits                 Allocated to registers ;size:1
;@int_isr CPUCONbits                Allocated to registers ;size:1
;@int_isr IHRCCALbits               Allocated to registers ;size:1
;@int_isr PORT5bits                 Allocated to registers ;size:1
;@int_isr PORT6bits                 Allocated to registers ;size:1
;@int_isr PORT7bits                 Allocated to registers ;size:1
;@int_isr P5CONbits                 Allocated to registers ;size:1
;@int_isr P6CONbits                 Allocated to registers ;size:1
;@int_isr P7CONbits                 Allocated to registers ;size:1
;@int_isr P5PHbits                  Allocated to registers ;size:1
;@int_isr P6PHbits                  Allocated to registers ;size:1
;@int_isr P7PHbits                  Allocated to registers ;size:1
;@int_isr P5PDbits                  Allocated to registers ;size:1
;@int_isr P6PDbits                  Allocated to registers ;size:1
;@int_isr P7PDbits                  Allocated to registers ;size:1
;@int_isr P5IWEbits                 Allocated to registers ;size:1
;@int_isr P6IWEbits                 Allocated to registers ;size:1
;@int_isr P7IWEbits                 Allocated to registers ;size:1
;@int_isr P5AEbits                  Allocated to registers ;size:1
;@int_isr P6AEbits                  Allocated to registers ;size:1
;@int_isr P7AEbits                  Allocated to registers ;size:1
;@int_isr ADATHbits                 Allocated to registers ;size:1
;@int_isr ADATLbits                 Allocated to registers ;size:1
;@int_isr DACONbits                 Allocated to registers ;size:1
;@int_isr ADCON0bits                Allocated to registers ;size:1
;@int_isr ADCON1bits                Allocated to registers ;size:1
;@int_isr VREFCALbits               Allocated to registers ;size:1
;@int_isr TPREbits                  Allocated to registers ;size:1
;@int_isr EXINTCONbits              Allocated to registers ;size:1
;@int_isr WDTCONbits                Allocated to registers ;size:1
;@int_isr TC1CONbits                Allocated to registers ;size:1
;@int_isr TC1PRDLbits               Allocated to registers ;size:1
;@int_isr PWM1DTLbits               Allocated to registers ;size:1
;@int_isr PWM2DTLbits               Allocated to registers ;size:1
;@int_isr PWM3DTLbits               Allocated to registers ;size:1
;@int_isr TC1PRDTHbits              Allocated to registers ;size:1
;@int_isr PWM21DTHbits              Allocated to registers ;size:1
;@int_isr PWMCON1bits               Allocated to registers ;size:1
;@int_isr TC2CONbits                Allocated to registers ;size:1
;@int_isr TC2PRDLbits               Allocated to registers ;size:1
;@int_isr PWM4DTLbits               Allocated to registers ;size:1
;@int_isr PWM5DTLbits               Allocated to registers ;size:1
;@int_isr PWM6DTLbits               Allocated to registers ;size:1
;@int_isr TC2PRDTHbits              Allocated to registers ;size:1
;@int_isr PWM54DTHbits              Allocated to registers ;size:1
;@int_isr PWMCON2bits               Allocated to registers ;size:1
;@int_isr TC0CONbits                Allocated to registers ;size:1
;@int_isr TC0Cbits                  Allocated to registers ;size:1
;@int_isr PWM7DTLbits               Allocated to registers ;size:1
;@int_isr PWM7CONbits               Allocated to registers ;size:1
;@int_isr TC3CONbits                Allocated to registers ;size:1
;@int_isr TC3CLbits                 Allocated to registers ;size:1
;@int_isr TC3CHbits                 Allocated to registers ;size:1
;@int_isr INTE0bits                 Allocated to registers ;size:1
;@int_isr INTE1bits                 Allocated to registers ;size:1
;@int_isr INTF0bits                 Allocated to registers ;size:1
;@int_isr INTF1bits                 Allocated to registers ;size:1
;@int_isr E2PCONbits                Allocated to registers ;size:1
;@int_isr E2PDATLbits               Allocated to registers ;size:1
;@int_isr E2PDATHbits               Allocated to registers ;size:1
;@int_isr SSICON0bits               Allocated to registers ;size:1
;@int_isr SSICON1bits               Allocated to registers ;size:1
;@int_isr I2CADDRbits               Allocated to registers ;size:1
;@int_isr SSIBUFbits                Allocated to registers ;size:1
;@int_isr SSISR0bits                Allocated to registers ;size:1
;@int_isr SSISR1bits                Allocated to registers ;size:1
;@int_isr CMPCON0bits               Allocated to registers ;size:1
;@int_isr CMPCON1bits               Allocated to registers ;size:1
;@int_isr LEDRAM0bits               Allocated to registers ;size:1
;@int_isr LEDRAM1bits               Allocated to registers ;size:1
;@int_isr LEDRAM2bits               Allocated to registers ;size:1
;@int_isr LEDRAM3bits               Allocated to registers ;size:1
;@int_isr LEDRAM4bits               Allocated to registers ;size:1
;@int_isr LEDRAM5bits               Allocated to registers ;size:1
;@int_isr LEDRAM6bits               Allocated to registers ;size:1
;@int_isr LEDRAM7bits               Allocated to registers ;size:1
;@int_isr LEDCONbits                Allocated to registers ;size:1
;@int_isr LEDDTbits                 Allocated to registers ;size:1
;@int_isr IARbits                   Allocated to registers ;size:1
;@int_isr reg_ISP_Dat               Allocated to registers ;size:2
;@int_isr reg_sleep_cnt             Allocated to registers ;size:1
;@int_isr flag_mode                 Allocated to registers ;size:1
;@int_isr flag_key                  Allocated to registers ;size:1
;@int_isr RSR                       Allocated to registers ;size:1
;@int_isr PCH                       Allocated to registers ;size:1
;@int_isr PCL                       Allocated to registers ;size:1
;@int_isr STATUS                    Allocated to registers ;size:1
;@int_isr TBRDH                     Allocated to registers ;size:1
;@int_isr TBRDL                     Allocated to registers ;size:1
;@int_isr CPUCON                    Allocated to registers ;size:1
;@int_isr IHRCCAL                   Allocated to registers ;size:1
;@int_isr PORT5                     Allocated to registers ;size:1
;@int_isr PORT6                     Allocated to registers ;size:1
;@int_isr PORT7                     Allocated to registers ;size:1
;@int_isr P5CON                     Allocated to registers ;size:1
;@int_isr P6CON                     Allocated to registers ;size:1
;@int_isr P7CON                     Allocated to registers ;size:1
;@int_isr P5PH                      Allocated to registers ;size:1
;@int_isr P6PH                      Allocated to registers ;size:1
;@int_isr P7PH                      Allocated to registers ;size:1
;@int_isr P5PD                      Allocated to registers ;size:1
;@int_isr P6PD                      Allocated to registers ;size:1
;@int_isr P7PD                      Allocated to registers ;size:1
;@int_isr P5IWE                     Allocated to registers ;size:1
;@int_isr P6IWE                     Allocated to registers ;size:1
;@int_isr P7IWE                     Allocated to registers ;size:1
;@int_isr P5AE                      Allocated to registers ;size:1
;@int_isr P6AE                      Allocated to registers ;size:1
;@int_isr P7AE                      Allocated to registers ;size:1
;@int_isr ADATH                     Allocated to registers ;size:1
;@int_isr ADATL                     Allocated to registers ;size:1
;@int_isr DACON                     Allocated to registers ;size:1
;@int_isr ADCON0                    Allocated to registers ;size:1
;@int_isr ADCON1                    Allocated to registers ;size:1
;@int_isr VREFCAL                   Allocated to registers ;size:1
;@int_isr TPRE                      Allocated to registers ;size:1
;@int_isr EXINTCON                  Allocated to registers ;size:1
;@int_isr WDTCON                    Allocated to registers ;size:1
;@int_isr TC1CON                    Allocated to registers ;size:1
;@int_isr TC1PRDL                   Allocated to registers ;size:1
;@int_isr PWM1DTL                   Allocated to registers ;size:1
;@int_isr PWM2DTL                   Allocated to registers ;size:1
;@int_isr PWM3DTL                   Allocated to registers ;size:1
;@int_isr TC1PRDTH                  Allocated to registers ;size:1
;@int_isr PWM21DTH                  Allocated to registers ;size:1
;@int_isr PWMCON1                   Allocated to registers ;size:1
;@int_isr TC2CON                    Allocated to registers ;size:1
;@int_isr TC2PRDL                   Allocated to registers ;size:1
;@int_isr PWM4DTL                   Allocated to registers ;size:1
;@int_isr PWM5DTL                   Allocated to registers ;size:1
;@int_isr PWM6DTL                   Allocated to registers ;size:1
;@int_isr TC2PRDTH                  Allocated to registers ;size:1
;@int_isr PWM54DTH                  Allocated to registers ;size:1
;@int_isr PWMCON2                   Allocated to registers ;size:1
;@int_isr TC0CON                    Allocated to registers ;size:1
;@int_isr TC0C                      Allocated to registers ;size:1
;@int_isr PWM7DTL                   Allocated to registers ;size:1
;@int_isr PWM7CON                   Allocated to registers ;size:1
;@int_isr TC3CON                    Allocated to registers ;size:1
;@int_isr TC3CL                     Allocated to registers ;size:1
;@int_isr TC3CH                     Allocated to registers ;size:1
;@int_isr INTE0                     Allocated to registers ;size:1
;@int_isr INTE1                     Allocated to registers ;size:1
;@int_isr INTF0                     Allocated to registers ;size:1
;@int_isr INTF1                     Allocated to registers ;size:1
;@int_isr E2PCON                    Allocated to registers ;size:1
;@int_isr E2PDATL                   Allocated to registers ;size:1
;@int_isr E2PDATH                   Allocated to registers ;size:1
;@int_isr SSICON0                   Allocated to registers ;size:1
;@int_isr SSICON1                   Allocated to registers ;size:1
;@int_isr I2CADDR                   Allocated to registers ;size:1
;@int_isr SSIBUF                    Allocated to registers ;size:1
;@int_isr SSISR0                    Allocated to registers ;size:1
;@int_isr SSISR1                    Allocated to registers ;size:1
;@int_isr CMPCON0                   Allocated to registers ;size:1
;@int_isr CMPCON1                   Allocated to registers ;size:1
;@int_isr LEDRAM0                   Allocated to registers ;size:1
;@int_isr LEDRAM1                   Allocated to registers ;size:1
;@int_isr LEDRAM2                   Allocated to registers ;size:1
;@int_isr LEDRAM3                   Allocated to registers ;size:1
;@int_isr LEDRAM4                   Allocated to registers ;size:1
;@int_isr LEDRAM5                   Allocated to registers ;size:1
;@int_isr LEDRAM6                   Allocated to registers ;size:1
;@int_isr LEDRAM7                   Allocated to registers ;size:1
;@int_isr LEDCON                    Allocated to registers ;size:1
;@int_isr LEDDT                     Allocated to registers ;size:1
;@int_isr IAR                       Allocated to registers ;size:1
;@end Allocation info for local variables in function 'int_isr';
;@Allocation info for local variables in function 'delayUs'
;@delayUs Time                      Allocated to registers r0x1004 ;size:1
;@delayUs a                         Allocated to registers r0x1005 ;size:1
;@end Allocation info for local variables in function 'delayUs';
;@Allocation info for local variables in function 'delayMs'
;@delayMs Time                      Allocated to registers r0x1006 ;size:1
;@delayMs a                         Allocated to registers r0x1007 ;size:1
;@delayMs b                         Allocated to registers r0x1008 ;size:1
;@end Allocation info for local variables in function 'delayMs';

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
; interrupt and initialization code
;--------------------------------------------------------
c_interrupt	code	0x0003
__sdcc_interrupt:
;***
;  pBlock Stats: dbName = I
;***
;2 compiler assigned registers:
;   r0x1009
;   r0x100A
;; Starting pCode block
_int_isr:	;Function start
; 0 exit points
;	.line	31; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\13_XC8M6600_ISP\P5口烧录\FILE_ISP.C	__asm__("org 0x08");	//中断入口地址
	org	0x08
;	.line	33; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\13_XC8M6600_ISP\P5口烧录\FILE_ISP.C	if(TC0IF)				//bit0:TC0IF清0
	JBTS	_INTF1bits,0
	JMP	_00106_DS_
;	.line	35; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\13_XC8M6600_ISP\P5口烧录\FILE_ISP.C	INTF1 = 0xfe;
	MOV	A,@0xfe
	MOV	_INTF1,A
;	.line	36; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\13_XC8M6600_ISP\P5口烧录\FILE_ISP.C	TC0C += 0x6;
	MOV	A,@0x06
	ADD	_TC0C,A
;	.line	37; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\13_XC8M6600_ISP\P5口烧录\FILE_ISP.C	PORT7_0 = !PORT7_0;
	CLR	r0x1009
	JBTC	_PORT7bits,0
	INC	r0x1009
	MOV	A,r0x1009
	MOV	A,@0x00
	JBTC	STATUS,2
	MOV	A,@0x01
	MOV	r0x1009,A
	MOV	r0x100A,A
;;100	MOV	A,r0x100A
	RCA	r0x1009
	JBTS	STATUS,0
	BTC	_PORT7bits,0
	JBTC	STATUS,0
	BTS	_PORT7bits,0
_00106_DS_:
;	.line	40; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\13_XC8M6600_ISP\P5口烧录\FILE_ISP.C	if(EX0IF)				//bit3:EX0IF清0
	JBTS	_INTF0bits,3
	JMP	END_OF_INTERRUPT
;	.line	42; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\13_XC8M6600_ISP\P5口烧录\FILE_ISP.C	INTF0 = 0xf7;
	MOV	A,@0xf7
	MOV	_INTF0,A
;	.line	43; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\13_XC8M6600_ISP\P5口烧录\FILE_ISP.C	PORT7_1 = !PORT7_1;
	CLR	r0x1009
	JBTC	_PORT7bits,1
	INC	r0x1009
	MOV	A,r0x1009
	MOV	A,@0x00
	JBTC	STATUS,2
	MOV	A,@0x01
	MOV	r0x1009,A
	MOV	r0x100A,A
;;99	MOV	A,r0x100A
	RCA	r0x1009
	JBTS	STATUS,0
	BTC	_PORT7bits,1
	JBTC	STATUS,0
	BTS	_PORT7bits,1
;	.line	45; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\13_XC8M6600_ISP\P5口烧录\FILE_ISP.C	reg_ISP_Dat <<= 1;
	BTC	STATUS,0
	LCR	_reg_ISP_Dat
	LCR	(_reg_ISP_Dat + 1)
;	.line	46; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\13_XC8M6600_ISP\P5口烧录\FILE_ISP.C	if(IO_ISP_DAT)	reg_ISP_Dat = reg_ISP_Dat + 1;	//1
	JBTS	_PORT5bits,3
	JMP	END_OF_INTERRUPT
	INC	_reg_ISP_Dat
	JBTC	STATUS,2
	INC	(_reg_ISP_Dat + 1)
	JMP	END_OF_INTERRUPT
;	.line	49; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\13_XC8M6600_ISP\P5口烧录\FILE_ISP.C	}
END_OF_INTERRUPT:
;	.line	47; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\13_XC8M6600_ISP\P5口烧录\FILE_ISP.C	else reg_ISP_Dat = reg_ISP_Dat + 0;				//0
	RETI	

;--------------------------------------------------------
; code
;--------------------------------------------------------
code_FILE_ISP	code
;***
;  pBlock Stats: dbName = M
;***
;has an exit
;functions called:
;   _file_clrRam
;   _file_init
;   _file_SLEEP
;   _file_ISP
;   _file_clrRam
;   _file_init
;   _file_SLEEP
;   _file_ISP
;; Starting pCode block
S_FILE_ISP__main	code
_main:	;Function start
; 2 exit points
;	.line	159; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\13_XC8M6600_ISP\P5口烧录\FILE_ISP.C	file_clrRam();				//清RAM
	CALL	_file_clrRam
;	.line	160; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\13_XC8M6600_ISP\P5口烧录\FILE_ISP.C	file_init();				//io寄存器初始化
	CALL	_file_init
;	.line	161; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\13_XC8M6600_ISP\P5口烧录\FILE_ISP.C	EI();						//打开总中断
	ei	
_00147_DS_:
;	.line	164; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\13_XC8M6600_ISP\P5口烧录\FILE_ISP.C	CWDT();
	CWDT	
;	.line	165; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\13_XC8M6600_ISP\P5口烧录\FILE_ISP.C	file_SLEEP();
	CALL	_file_SLEEP
;	.line	166; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\13_XC8M6600_ISP\P5口烧录\FILE_ISP.C	file_ISP();
	CALL	_file_ISP
	JMP	_00147_DS_
;	.line	168; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\13_XC8M6600_ISP\P5口烧录\FILE_ISP.C	}
	RET	
; exit point of _main

;***
;  pBlock Stats: dbName = C
;***
;has an exit
;functions called:
;   _delayUs
;   _delayUs
;3 compiler assigned registers:
;   r0x1006
;   r0x1007
;   r0x1008
;; Starting pCode block
S_FILE_ISP__delayMs	code
_delayMs:	;Function start
; 2 exit points
;	.line	190; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\13_XC8M6600_ISP\P5口烧录\FILE_ISP.C	void delayMs(unsigned char Time)
	MOV	r0x1006,A
;	.line	193; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\13_XC8M6600_ISP\P5口烧录\FILE_ISP.C	for(a = 0;a < Time;a++)
	CLR	r0x1007
_00166_DS_:
	MOV	A,r0x1006
	SUB	A,r0x1007
	JBTC	STATUS,0
	JMP	_00168_DS_
;	.line	195; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\13_XC8M6600_ISP\P5口烧录\FILE_ISP.C	for(b = 0;b < 5;b++)
	CLR	r0x1008
_00163_DS_:
;	.line	197; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\13_XC8M6600_ISP\P5口烧录\FILE_ISP.C	delayUs(99); 
	MOV	A,@0x63
	CALL	_delayUs
;	.line	195; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\13_XC8M6600_ISP\P5口烧录\FILE_ISP.C	for(b = 0;b < 5;b++)
	INC	r0x1008
	MOV	A,@0x05
	SUB	A,r0x1008
	JBTS	STATUS,0
	JMP	_00163_DS_
;	.line	193; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\13_XC8M6600_ISP\P5口烧录\FILE_ISP.C	for(a = 0;a < Time;a++)
	INC	r0x1007
	JMP	_00166_DS_
;	.line	200; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\13_XC8M6600_ISP\P5口烧录\FILE_ISP.C	}
_00168_DS_:
	RET	
; exit point of _delayMs

;***
;  pBlock Stats: dbName = C
;***
;has an exit
;2 compiler assigned registers:
;   r0x1004
;   r0x1005
;; Starting pCode block
S_FILE_ISP__delayUs	code
_delayUs:	;Function start
; 2 exit points
;	.line	173; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\13_XC8M6600_ISP\P5口烧录\FILE_ISP.C	void delayUs(unsigned char Time)
	MOV	r0x1004,A
;	.line	176; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\13_XC8M6600_ISP\P5口烧录\FILE_ISP.C	for(a = 0;a < Time;a++)
	CLR	r0x1005
_00154_DS_:
	MOV	A,r0x1004
	SUB	A,r0x1005
	JBTC	STATUS,0
	JMP	_00156_DS_
;	.line	178; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\13_XC8M6600_ISP\P5口烧录\FILE_ISP.C	NOP();
	nop	
;	.line	179; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\13_XC8M6600_ISP\P5口烧录\FILE_ISP.C	NOP();
	nop	
;	.line	180; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\13_XC8M6600_ISP\P5口烧录\FILE_ISP.C	NOP();
	nop	
;	.line	181; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\13_XC8M6600_ISP\P5口烧录\FILE_ISP.C	NOP();
	nop	
;	.line	182; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\13_XC8M6600_ISP\P5口烧录\FILE_ISP.C	NOP();
	nop	
;	.line	183; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\13_XC8M6600_ISP\P5口烧录\FILE_ISP.C	NOP();
	nop	
;	.line	184; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\13_XC8M6600_ISP\P5口烧录\FILE_ISP.C	NOP();
	nop	
;	.line	185; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\13_XC8M6600_ISP\P5口烧录\FILE_ISP.C	NOP();
	nop	
;	.line	186; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\13_XC8M6600_ISP\P5口烧录\FILE_ISP.C	NOP();
	nop	
;	.line	187; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\13_XC8M6600_ISP\P5口烧录\FILE_ISP.C	NOP();
	nop	
;	.line	176; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\13_XC8M6600_ISP\P5口烧录\FILE_ISP.C	for(a = 0;a < Time;a++)
	INC	r0x1005
	JMP	_00154_DS_
;	.line	189; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\13_XC8M6600_ISP\P5口烧录\FILE_ISP.C	}
_00156_DS_:
	RET	
; exit point of _delayUs

;***
;  pBlock Stats: dbName = C
;***
;has an exit
;; Starting pCode block
S_FILE_ISP__file_SLEEP	code
_file_SLEEP:	;Function start
; 2 exit points
;	.line	124; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\13_XC8M6600_ISP\P5口烧录\FILE_ISP.C	if(!bit_modeOpen)			//
	JBTC	_flag_key,2
	JMP	_00139_DS_
;	.line	126; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\13_XC8M6600_ISP\P5口烧录\FILE_ISP.C	reg_sleep_cnt++;
	INC	_reg_sleep_cnt
;	.line	127; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\13_XC8M6600_ISP\P5口烧录\FILE_ISP.C	if(reg_sleep_cnt >= 50) //
	MOV	A,@0x32
	SUB	A,_reg_sleep_cnt
	JBTS	STATUS,0
	JMP	_00141_DS_
;	.line	129; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\13_XC8M6600_ISP\P5口烧录\FILE_ISP.C	reg_sleep_cnt = 0; 
	CLR	_reg_sleep_cnt
;	.line	131; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\13_XC8M6600_ISP\P5口烧录\FILE_ISP.C	DI();				//禁止唤醒进入中断		
	di	
;	.line	132; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\13_XC8M6600_ISP\P5口烧录\FILE_ISP.C	INTF0 = 0;
	CLR	_INTF0
;	.line	133; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\13_XC8M6600_ISP\P5口烧录\FILE_ISP.C	INTF1 = 0;
	CLR	_INTF1
;	.line	135; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\13_XC8M6600_ISP\P5口烧录\FILE_ISP.C	WDTCON = 0x01;		//bit0:EX0唤醒
	MOV	A,@0x01
	MOV	_WDTCON,A
;	.line	138; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\13_XC8M6600_ISP\P5口烧录\FILE_ISP.C	SLEEP();
	sleep	
;	.line	139; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\13_XC8M6600_ISP\P5口烧录\FILE_ISP.C	NOP(); 
	nop	
;	.line	140; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\13_XC8M6600_ISP\P5口烧录\FILE_ISP.C	NOP();
	nop	
;	.line	141; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\13_XC8M6600_ISP\P5口烧录\FILE_ISP.C	NOP();
	nop	
;	.line	142; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\13_XC8M6600_ISP\P5口烧录\FILE_ISP.C	NOP();
	nop	
;	.line	144; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\13_XC8M6600_ISP\P5口烧录\FILE_ISP.C	CWDT();
	CWDT	
;	.line	146; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\13_XC8M6600_ISP\P5口烧录\FILE_ISP.C	bit_modeOpen = 1;
	BTS	_flag_key,2
;	.line	147; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\13_XC8M6600_ISP\P5口烧录\FILE_ISP.C	INTF0 = 0;			//如睡眠之前有其它设置，需要还原设置
	CLR	_INTF0
;	.line	148; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\13_XC8M6600_ISP\P5口烧录\FILE_ISP.C	INTF1 = 0;
	CLR	_INTF1
;	.line	149; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\13_XC8M6600_ISP\P5口烧录\FILE_ISP.C	EI();	
	ei	
	JMP	_00141_DS_
_00139_DS_:
;	.line	152; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\13_XC8M6600_ISP\P5口烧录\FILE_ISP.C	else reg_sleep_cnt = 0; 	
	CLR	_reg_sleep_cnt
;	.line	153; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\13_XC8M6600_ISP\P5口烧录\FILE_ISP.C	}
_00141_DS_:
	RET	
; exit point of _file_SLEEP

;***
;  pBlock Stats: dbName = C
;***
;has an exit
;functions called:
;   _delayMs
;   _delayMs
;   _delayMs
;   _delayMs
;; Starting pCode block
S_FILE_ISP__file_ISP	code
_file_ISP:	;Function start
; 2 exit points
;	.line	100; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\13_XC8M6600_ISP\P5口烧录\FILE_ISP.C	if(reg_ISP_Dat == 0x4321)
	MOV	A,_reg_ISP_Dat
	XOR	A,@0x21
	JBTS	STATUS,2
	JMP	_00129_DS_
	MOV	A,(_reg_ISP_Dat + 1)
	XOR	A,@0x43
	JBTS	STATUS,2
	JMP	_00129_DS_
;	.line	102; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\13_XC8M6600_ISP\P5口烧录\FILE_ISP.C	E2PCON = 0x60;		//两步解锁ISP模式 
	MOV	A,@0x60
	MOV	_E2PCON,A
;	.line	103; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\13_XC8M6600_ISP\P5口烧录\FILE_ISP.C	E2PDATH = 0xC5;
	MOV	A,@0xc5
	MOV	_E2PDATH,A
;	.line	104; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\13_XC8M6600_ISP\P5口烧录\FILE_ISP.C	E2PDATL = 0x3A;	
	MOV	A,@0x3a
	MOV	_E2PDATL,A
;	.line	105; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\13_XC8M6600_ISP\P5口烧录\FILE_ISP.C	PORT5_1 = 1;
	BTS	_PORT5bits,1
;	.line	106; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\13_XC8M6600_ISP\P5口烧录\FILE_ISP.C	NOP();
	nop	
;	.line	107; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\13_XC8M6600_ISP\P5口烧录\FILE_ISP.C	NOP();
	nop	
;	.line	108; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\13_XC8M6600_ISP\P5口烧录\FILE_ISP.C	PORT5_1 = 0;
	BTC	_PORT5bits,1
;	.line	109; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\13_XC8M6600_ISP\P5口烧录\FILE_ISP.C	delayMs(200);		//等待1s	
	MOV	A,@0xc8
	CALL	_delayMs
;	.line	110; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\13_XC8M6600_ISP\P5口烧录\FILE_ISP.C	delayMs(200);
	MOV	A,@0xc8
	CALL	_delayMs
	JMP	_00131_DS_
_00129_DS_:
;	.line	114; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\13_XC8M6600_ISP\P5口烧录\FILE_ISP.C	E2PCON = 0x00;		//关闭ISP模式
	CLR	_E2PCON
;	.line	115; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\13_XC8M6600_ISP\P5口烧录\FILE_ISP.C	E2PDATH = 0x0;
	CLR	_E2PDATH
;	.line	116; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\13_XC8M6600_ISP\P5口烧录\FILE_ISP.C	E2PDATL = 0x0;
	CLR	_E2PDATL
;	.line	118; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\13_XC8M6600_ISP\P5口烧录\FILE_ISP.C	}
_00131_DS_:
	RET	
; exit point of _file_ISP

;***
;  pBlock Stats: dbName = C
;***
;has an exit
;; Starting pCode block
S_FILE_ISP__file_init	code
_file_init:	;Function start
; 2 exit points
;	.line	64; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\13_XC8M6600_ISP\P5口烧录\FILE_ISP.C	DI();
	di	
;	.line	65; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\13_XC8M6600_ISP\P5口烧录\FILE_ISP.C	WDTCON = 0;				//close WDT
	CLR	_WDTCON
;	.line	66; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\13_XC8M6600_ISP\P5口烧录\FILE_ISP.C	MTP_POWER = 1;
	BTS	_TBRDHbits,5
;	.line	67; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\13_XC8M6600_ISP\P5口烧录\FILE_ISP.C	VDD_POWER = 1;
	BTS	_TBRDHbits,4
;	.line	68; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\13_XC8M6600_ISP\P5口烧录\FILE_ISP.C	TC0C = 0x6;				//(256-TC0C) * 1/Fcpu * TC0分频
	MOV	A,@0x06
	MOV	_TC0C,A
;	.line	69; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\13_XC8M6600_ISP\P5口烧录\FILE_ISP.C	TC0CON = 0x8b;			//bit5=0,P62为输出口
	MOV	A,@0x8b
	MOV	_TC0CON,A
;	.line	71; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\13_XC8M6600_ISP\P5口烧录\FILE_ISP.C	PORT5 = 0x00;			//P5口输出低
	CLR	_PORT5
;	.line	72; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\13_XC8M6600_ISP\P5口烧录\FILE_ISP.C	PORT6 = 0x00;			//P6
	CLR	_PORT6
;	.line	73; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\13_XC8M6600_ISP\P5口烧录\FILE_ISP.C	PORT7 = 0x00;			//P7
	CLR	_PORT7
;	.line	75; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\13_XC8M6600_ISP\P5口烧录\FILE_ISP.C	P5CON = 0x18;			//P5口设为输出 0:out 1:in 
	MOV	A,@0x18
	MOV	_P5CON,A
;	.line	76; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\13_XC8M6600_ISP\P5口烧录\FILE_ISP.C	P6CON = 0x00;			//P6 
	CLR	_P6CON
;	.line	77; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\13_XC8M6600_ISP\P5口烧录\FILE_ISP.C	P7CON = 0x00;			//P7
	CLR	_P7CON
;	.line	79; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\13_XC8M6600_ISP\P5口烧录\FILE_ISP.C	P5PH = 0xff;			//P5上拉 0:enadle  
	MOV	A,@0xff
	MOV	_P5PH,A
;	.line	80; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\13_XC8M6600_ISP\P5口烧录\FILE_ISP.C	P6PH = 0xff;			//P6
	MOV	A,@0xff
	MOV	_P6PH,A
;	.line	81; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\13_XC8M6600_ISP\P5口烧录\FILE_ISP.C	P7PH = 0xff;			//P7
	MOV	A,@0xff
	MOV	_P7PH,A
;	.line	83; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\13_XC8M6600_ISP\P5口烧录\FILE_ISP.C	P5PD = 0xff;			//P5下拉 0:enadle
	MOV	A,@0xff
	MOV	_P5PD,A
;	.line	84; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\13_XC8M6600_ISP\P5口烧录\FILE_ISP.C	P6PD = 0xff;			//P6
	MOV	A,@0xff
	MOV	_P6PD,A
;	.line	85; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\13_XC8M6600_ISP\P5口烧录\FILE_ISP.C	P7PD = 0xff;			//P7
	MOV	A,@0xff
	MOV	_P7PD,A
;	.line	87; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\13_XC8M6600_ISP\P5口烧录\FILE_ISP.C	EXINTCON = 0x14;		//EX0上升沿，P54
	MOV	A,@0x14
	MOV	_EXINTCON,A
;	.line	89; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\13_XC8M6600_ISP\P5口烧录\FILE_ISP.C	INTE1 = 0x01;			//bit0:TC0中断
	MOV	A,@0x01
	MOV	_INTE1,A
;	.line	90; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\13_XC8M6600_ISP\P5口烧录\FILE_ISP.C	INTE0 = 0x08;			//bit3:EX0中断
	MOV	A,@0x08
	MOV	_INTE0,A
;	.line	91; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\13_XC8M6600_ISP\P5口烧录\FILE_ISP.C	INTF1 = 0;
	CLR	_INTF1
;	.line	92; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\13_XC8M6600_ISP\P5口烧录\FILE_ISP.C	INTF0 = 0;
	CLR	_INTF0
;	.line	93; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\13_XC8M6600_ISP\P5口烧录\FILE_ISP.C	}
	RET	
; exit point of _file_init

;***
;  pBlock Stats: dbName = C
;***
;has an exit
;; Starting pCode block
S_FILE_ISP__file_clrRam	code
_file_clrRam:	;Function start
; 2 exit points
;	.line	55; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\13_XC8M6600_ISP\P5口烧录\FILE_ISP.C	for(RSR = 0x00;RSR < 0xFF;RSR++)	//清零 BANK0 RAM 
	CLR	_RSR
_00119_DS_:
	MOV	A,@0xff
	SUB	A,_RSR
	JBTC	STATUS,0
	JMP	_00117_DS_
;	.line	56; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\13_XC8M6600_ISP\P5口烧录\FILE_ISP.C	{IAR = 0;}
	CLR	_IAR
;	.line	55; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\13_XC8M6600_ISP\P5口烧录\FILE_ISP.C	for(RSR = 0x00;RSR < 0xFF;RSR++)	//清零 BANK0 RAM 
	INC	_RSR
	JMP	_00119_DS_
_00117_DS_:
;	.line	57; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\13_XC8M6600_ISP\P5口烧录\FILE_ISP.C	IAR = 0;
	CLR	_IAR
;	.line	58; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\13_XC8M6600_ISP\P5口烧录\FILE_ISP.C	}
	RET	
; exit point of _file_clrRam


;	code size estimation:
;	  168+    0 =   168 instructions (  336 byte)

	end
