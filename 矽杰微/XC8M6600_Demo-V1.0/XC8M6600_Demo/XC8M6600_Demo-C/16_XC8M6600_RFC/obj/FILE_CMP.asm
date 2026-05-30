;--------------------------------------------------------
; File Created by SLCC : free open source ANSI-C Compiler
; Version 3.6.0 #May 19 2025 (MSVC)
;--------------------------------------------------------
; SL port for the RISC core
;--------------------------------------------------------
;	.file	"F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\16_XC8M6600_RFC\FILE_CMP.C"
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
	global	_DelayMs
	global	_file_UART_TXD
	global	__UART_h_l
	global	_file_discharge
	global	_file_CMP
	global	_delayUs
	global	_flag_mode
	global	_flag_key
	global	_reg_CMP_L
	global	_reg_CMP_H
	global	_R_UART_TX_DELAY

;--------------------------------------------------------
; global definitions
;--------------------------------------------------------
UD_FILE_CMP_0	udata
_flag_mode	res	1

UD_FILE_CMP_1	udata
_flag_key	res	1

UD_FILE_CMP_2	udata
_reg_CMP_L	res	1

UD_FILE_CMP_3	udata
_reg_CMP_H	res	1

UD_FILE_CMP_4	udata
_R_UART_TX_DELAY	res	1

;--------------------------------------------------------
; absolute symbol definitions
;--------------------------------------------------------
;--------------------------------------------------------
; compiler-defined variables
;--------------------------------------------------------
UDL_FILE_CMP_0	udata
r0x1002	res	1
r0x1003	res	1
r0x1004	res	1
r0x1005	res	1
r0x1006	res	1
;--------------------------------------------------------
; initialized data
;--------------------------------------------------------

;@Allocation info for local variables in function 'file_CMP'
;@file_CMP file_clrRam               Allocated to registers ;size:2
;@file_CMP file_init                 Allocated to registers ;size:2
;@file_CMP file_project_init         Allocated to registers ;size:2
;@file_CMP file_UART_TXD             Allocated to registers ;size:2
;@file_CMP DelayMs                   Allocated to registers ;size:2
;@file_CMP _UART_h_l                 Allocated to registers ;size:2
;@file_CMP file_discharge            Allocated to registers ;size:2
;@file_CMP RSRbits                   Allocated to registers ;size:1
;@file_CMP PCHbits                   Allocated to registers ;size:1
;@file_CMP PCLbits                   Allocated to registers ;size:1
;@file_CMP STATUSbits                Allocated to registers ;size:1
;@file_CMP TBRDHbits                 Allocated to registers ;size:1
;@file_CMP TBRDLbits                 Allocated to registers ;size:1
;@file_CMP CPUCONbits                Allocated to registers ;size:1
;@file_CMP IHRCCALbits               Allocated to registers ;size:1
;@file_CMP PORT5bits                 Allocated to registers ;size:1
;@file_CMP PORT6bits                 Allocated to registers ;size:1
;@file_CMP PORT7bits                 Allocated to registers ;size:1
;@file_CMP P5CONbits                 Allocated to registers ;size:1
;@file_CMP P6CONbits                 Allocated to registers ;size:1
;@file_CMP P7CONbits                 Allocated to registers ;size:1
;@file_CMP P5PHbits                  Allocated to registers ;size:1
;@file_CMP P6PHbits                  Allocated to registers ;size:1
;@file_CMP P7PHbits                  Allocated to registers ;size:1
;@file_CMP P5PDbits                  Allocated to registers ;size:1
;@file_CMP P6PDbits                  Allocated to registers ;size:1
;@file_CMP P7PDbits                  Allocated to registers ;size:1
;@file_CMP P5IWEbits                 Allocated to registers ;size:1
;@file_CMP P6IWEbits                 Allocated to registers ;size:1
;@file_CMP P7IWEbits                 Allocated to registers ;size:1
;@file_CMP P5AEbits                  Allocated to registers ;size:1
;@file_CMP P6AEbits                  Allocated to registers ;size:1
;@file_CMP P7AEbits                  Allocated to registers ;size:1
;@file_CMP ADATHbits                 Allocated to registers ;size:1
;@file_CMP ADATLbits                 Allocated to registers ;size:1
;@file_CMP DACONbits                 Allocated to registers ;size:1
;@file_CMP ADCON0bits                Allocated to registers ;size:1
;@file_CMP ADCON1bits                Allocated to registers ;size:1
;@file_CMP VREFCALbits               Allocated to registers ;size:1
;@file_CMP TPREbits                  Allocated to registers ;size:1
;@file_CMP EXINTCONbits              Allocated to registers ;size:1
;@file_CMP WDTCONbits                Allocated to registers ;size:1
;@file_CMP TC1CONbits                Allocated to registers ;size:1
;@file_CMP TC1PRDLbits               Allocated to registers ;size:1
;@file_CMP PWM1DTLbits               Allocated to registers ;size:1
;@file_CMP PWM2DTLbits               Allocated to registers ;size:1
;@file_CMP PWM3DTLbits               Allocated to registers ;size:1
;@file_CMP TC1PRDTHbits              Allocated to registers ;size:1
;@file_CMP PWM21DTHbits              Allocated to registers ;size:1
;@file_CMP PWMCON1bits               Allocated to registers ;size:1
;@file_CMP TC2CONbits                Allocated to registers ;size:1
;@file_CMP TC2PRDLbits               Allocated to registers ;size:1
;@file_CMP PWM4DTLbits               Allocated to registers ;size:1
;@file_CMP PWM5DTLbits               Allocated to registers ;size:1
;@file_CMP PWM6DTLbits               Allocated to registers ;size:1
;@file_CMP TC2PRDTHbits              Allocated to registers ;size:1
;@file_CMP PWM54DTHbits              Allocated to registers ;size:1
;@file_CMP PWMCON2bits               Allocated to registers ;size:1
;@file_CMP TC0CONbits                Allocated to registers ;size:1
;@file_CMP TC0Cbits                  Allocated to registers ;size:1
;@file_CMP PWM7DTLbits               Allocated to registers ;size:1
;@file_CMP PWM7CONbits               Allocated to registers ;size:1
;@file_CMP TC3CONbits                Allocated to registers ;size:1
;@file_CMP TC3CLbits                 Allocated to registers ;size:1
;@file_CMP TC3CHbits                 Allocated to registers ;size:1
;@file_CMP INTE0bits                 Allocated to registers ;size:1
;@file_CMP INTE1bits                 Allocated to registers ;size:1
;@file_CMP INTF0bits                 Allocated to registers ;size:1
;@file_CMP INTF1bits                 Allocated to registers ;size:1
;@file_CMP E2PCONbits                Allocated to registers ;size:1
;@file_CMP E2PDATLbits               Allocated to registers ;size:1
;@file_CMP E2PDATHbits               Allocated to registers ;size:1
;@file_CMP SSICON0bits               Allocated to registers ;size:1
;@file_CMP SSICON1bits               Allocated to registers ;size:1
;@file_CMP I2CADDRbits               Allocated to registers ;size:1
;@file_CMP SSIBUFbits                Allocated to registers ;size:1
;@file_CMP SSISR0bits                Allocated to registers ;size:1
;@file_CMP SSISR1bits                Allocated to registers ;size:1
;@file_CMP CMPCON0bits               Allocated to registers ;size:1
;@file_CMP CMPCON1bits               Allocated to registers ;size:1
;@file_CMP LEDRAM0bits               Allocated to registers ;size:1
;@file_CMP LEDRAM1bits               Allocated to registers ;size:1
;@file_CMP LEDRAM2bits               Allocated to registers ;size:1
;@file_CMP LEDRAM3bits               Allocated to registers ;size:1
;@file_CMP LEDRAM4bits               Allocated to registers ;size:1
;@file_CMP LEDRAM5bits               Allocated to registers ;size:1
;@file_CMP LEDRAM6bits               Allocated to registers ;size:1
;@file_CMP LEDRAM7bits               Allocated to registers ;size:1
;@file_CMP LEDCONbits                Allocated to registers ;size:1
;@file_CMP LEDDTbits                 Allocated to registers ;size:1
;@file_CMP IARbits                   Allocated to registers ;size:1
;@file_CMP flag_mode                 Allocated to registers ;size:1
;@file_CMP flag_key                  Allocated to registers ;size:1
;@file_CMP reg_CMP_L                 Allocated to registers ;size:1
;@file_CMP reg_CMP_H                 Allocated to registers ;size:1
;@file_CMP R_UART_TX_DELAY           Allocated to registers ;size:1
;@file_CMP RSR                       Allocated to registers ;size:1
;@file_CMP PCH                       Allocated to registers ;size:1
;@file_CMP PCL                       Allocated to registers ;size:1
;@file_CMP STATUS                    Allocated to registers ;size:1
;@file_CMP TBRDH                     Allocated to registers ;size:1
;@file_CMP TBRDL                     Allocated to registers ;size:1
;@file_CMP CPUCON                    Allocated to registers ;size:1
;@file_CMP IHRCCAL                   Allocated to registers ;size:1
;@file_CMP PORT5                     Allocated to registers ;size:1
;@file_CMP PORT6                     Allocated to registers ;size:1
;@file_CMP PORT7                     Allocated to registers ;size:1
;@file_CMP P5CON                     Allocated to registers ;size:1
;@file_CMP P6CON                     Allocated to registers ;size:1
;@file_CMP P7CON                     Allocated to registers ;size:1
;@file_CMP P5PH                      Allocated to registers ;size:1
;@file_CMP P6PH                      Allocated to registers ;size:1
;@file_CMP P7PH                      Allocated to registers ;size:1
;@file_CMP P5PD                      Allocated to registers ;size:1
;@file_CMP P6PD                      Allocated to registers ;size:1
;@file_CMP P7PD                      Allocated to registers ;size:1
;@file_CMP P5IWE                     Allocated to registers ;size:1
;@file_CMP P6IWE                     Allocated to registers ;size:1
;@file_CMP P7IWE                     Allocated to registers ;size:1
;@file_CMP P5AE                      Allocated to registers ;size:1
;@file_CMP P6AE                      Allocated to registers ;size:1
;@file_CMP P7AE                      Allocated to registers ;size:1
;@file_CMP ADATH                     Allocated to registers ;size:1
;@file_CMP ADATL                     Allocated to registers ;size:1
;@file_CMP DACON                     Allocated to registers ;size:1
;@file_CMP ADCON0                    Allocated to registers ;size:1
;@file_CMP ADCON1                    Allocated to registers ;size:1
;@file_CMP VREFCAL                   Allocated to registers ;size:1
;@file_CMP TPRE                      Allocated to registers ;size:1
;@file_CMP EXINTCON                  Allocated to registers ;size:1
;@file_CMP WDTCON                    Allocated to registers ;size:1
;@file_CMP TC1CON                    Allocated to registers ;size:1
;@file_CMP TC1PRDL                   Allocated to registers ;size:1
;@file_CMP PWM1DTL                   Allocated to registers ;size:1
;@file_CMP PWM2DTL                   Allocated to registers ;size:1
;@file_CMP PWM3DTL                   Allocated to registers ;size:1
;@file_CMP TC1PRDTH                  Allocated to registers ;size:1
;@file_CMP PWM21DTH                  Allocated to registers ;size:1
;@file_CMP PWMCON1                   Allocated to registers ;size:1
;@file_CMP TC2CON                    Allocated to registers ;size:1
;@file_CMP TC2PRDL                   Allocated to registers ;size:1
;@file_CMP PWM4DTL                   Allocated to registers ;size:1
;@file_CMP PWM5DTL                   Allocated to registers ;size:1
;@file_CMP PWM6DTL                   Allocated to registers ;size:1
;@file_CMP TC2PRDTH                  Allocated to registers ;size:1
;@file_CMP PWM54DTH                  Allocated to registers ;size:1
;@file_CMP PWMCON2                   Allocated to registers ;size:1
;@file_CMP TC0CON                    Allocated to registers ;size:1
;@file_CMP TC0C                      Allocated to registers ;size:1
;@file_CMP PWM7DTL                   Allocated to registers ;size:1
;@file_CMP PWM7CON                   Allocated to registers ;size:1
;@file_CMP TC3CON                    Allocated to registers ;size:1
;@file_CMP TC3CL                     Allocated to registers ;size:1
;@file_CMP TC3CH                     Allocated to registers ;size:1
;@file_CMP INTE0                     Allocated to registers ;size:1
;@file_CMP INTE1                     Allocated to registers ;size:1
;@file_CMP INTF0                     Allocated to registers ;size:1
;@file_CMP INTF1                     Allocated to registers ;size:1
;@file_CMP E2PCON                    Allocated to registers ;size:1
;@file_CMP E2PDATL                   Allocated to registers ;size:1
;@file_CMP E2PDATH                   Allocated to registers ;size:1
;@file_CMP SSICON0                   Allocated to registers ;size:1
;@file_CMP SSICON1                   Allocated to registers ;size:1
;@file_CMP I2CADDR                   Allocated to registers ;size:1
;@file_CMP SSIBUF                    Allocated to registers ;size:1
;@file_CMP SSISR0                    Allocated to registers ;size:1
;@file_CMP SSISR1                    Allocated to registers ;size:1
;@file_CMP CMPCON0                   Allocated to registers ;size:1
;@file_CMP CMPCON1                   Allocated to registers ;size:1
;@file_CMP LEDRAM0                   Allocated to registers ;size:1
;@file_CMP LEDRAM1                   Allocated to registers ;size:1
;@file_CMP LEDRAM2                   Allocated to registers ;size:1
;@file_CMP LEDRAM3                   Allocated to registers ;size:1
;@file_CMP LEDRAM4                   Allocated to registers ;size:1
;@file_CMP LEDRAM5                   Allocated to registers ;size:1
;@file_CMP LEDRAM6                   Allocated to registers ;size:1
;@file_CMP LEDRAM7                   Allocated to registers ;size:1
;@file_CMP LEDCON                    Allocated to registers ;size:1
;@file_CMP LEDDT                     Allocated to registers ;size:1
;@file_CMP IAR                       Allocated to registers ;size:1
;@end Allocation info for local variables in function 'file_CMP';
;@Allocation info for local variables in function 'file_UART_TXD'
;@file_UART_TXD reg_uartTXD               Allocated to registers ;size:1
;@end Allocation info for local variables in function 'file_UART_TXD';
;@Allocation info for local variables in function 'delayUs'
;@delayUs Time                      Allocated to registers r0x1002 ;size:1
;@delayUs a                         Allocated to registers r0x1003 ;size:1
;@end Allocation info for local variables in function 'delayUs';
;@Allocation info for local variables in function 'DelayMs'
;@DelayMs Time                      Allocated to registers r0x1004 ;size:1
;@DelayMs a                         Allocated to registers r0x1005 ;size:1
;@DelayMs b                         Allocated to registers r0x1006 ;size:1
;@end Allocation info for local variables in function 'DelayMs';

;--------------------------------------------------------
; overlayable items in internal ram 
;--------------------------------------------------------
;	udata_ovr
;--------------------------------------------------------
; code
;--------------------------------------------------------
code_FILE_CMP	code
;***
;  pBlock Stats: dbName = C
;***
;has an exit
;functions called:
;   _delayUs
;   _delayUs
;3 compiler assigned registers:
;   r0x1004
;   r0x1005
;   r0x1006
;; Starting pCode block
S_FILE_CMP__DelayMs	code
_DelayMs:	;Function start
; 2 exit points
;	.line	88; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\16_XC8M6600_RFC\FILE_CMP.C	void DelayMs(unsigned char Time)
	MOV	r0x1004,A
;	.line	91; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\16_XC8M6600_RFC\FILE_CMP.C	for(a=0;a<Time;a++)
	CLR	r0x1005
_00136_DS_:
	MOV	A,r0x1004
	SUB	A,r0x1005
	JBTC	STATUS,0
	JMP	_00138_DS_
;	.line	93; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\16_XC8M6600_RFC\FILE_CMP.C	for(b=0;b<5;b++)
	CLR	r0x1006
_00133_DS_:
;	.line	95; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\16_XC8M6600_RFC\FILE_CMP.C	delayUs(48); //快1%
	MOV	A,@0x30
	CALL	_delayUs
;	.line	93; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\16_XC8M6600_RFC\FILE_CMP.C	for(b=0;b<5;b++)
	INC	r0x1006
	MOV	A,@0x05
	SUB	A,r0x1006
	JBTS	STATUS,0
	JMP	_00133_DS_
;	.line	91; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\16_XC8M6600_RFC\FILE_CMP.C	for(a=0;a<Time;a++)
	INC	r0x1005
	JMP	_00136_DS_
;	.line	98; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\16_XC8M6600_RFC\FILE_CMP.C	}
_00138_DS_:
	RET	
; exit point of _DelayMs

;***
;  pBlock Stats: dbName = C
;***
;has an exit
;2 compiler assigned registers:
;   r0x1002
;   r0x1003
;; Starting pCode block
S_FILE_CMP__delayUs	code
_delayUs:	;Function start
; 2 exit points
;	.line	79; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\16_XC8M6600_RFC\FILE_CMP.C	void delayUs(unsigned char Time)//delayUs(10)=47us
	MOV	r0x1002,A
;	.line	82; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\16_XC8M6600_RFC\FILE_CMP.C	for(a=0;a<Time;a++)
	CLR	r0x1003
_00124_DS_:
	MOV	A,r0x1002
	SUB	A,r0x1003
	JBTC	STATUS,0
	JMP	_00126_DS_
;	.line	84; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\16_XC8M6600_RFC\FILE_CMP.C	NOP();
	nop	
;	.line	82; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\16_XC8M6600_RFC\FILE_CMP.C	for(a=0;a<Time;a++)
	INC	r0x1003
	JMP	_00124_DS_
;	.line	86; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\16_XC8M6600_RFC\FILE_CMP.C	}
_00126_DS_:
	RET	
; exit point of _delayUs

;***
;  pBlock Stats: dbName = C
;***
;has an exit
;; Starting pCode block
S_FILE_CMP__file_UART_TXD	code
_file_UART_TXD:	;Function start
; 2 exit points
;	.line	71; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\16_XC8M6600_RFC\FILE_CMP.C	void file_UART_TXD(unsigned char reg_uartTXD)
	MOV	_SSIBUF,A
_00117_DS_:
;	.line	74; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\16_XC8M6600_RFC\FILE_CMP.C	while(!TI);
	JBTS	_SSISR1bits,5
	JMP	_00117_DS_
;	.line	75; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\16_XC8M6600_RFC\FILE_CMP.C	TI = 0;
	BTC	_SSISR1bits,5
;	.line	76; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\16_XC8M6600_RFC\FILE_CMP.C	}
	RET	
; exit point of _file_UART_TXD

;***
;  pBlock Stats: dbName = C
;***
;has an exit
;functions called:
;   _file_UART_TXD
;   _file_UART_TXD
;   _file_UART_TXD
;   _file_UART_TXD
;   _file_UART_TXD
;   _file_UART_TXD
;   _file_UART_TXD
;   _file_UART_TXD
;; Starting pCode block
S_FILE_CMP___UART_h_l	code
__UART_h_l:	;Function start
; 2 exit points
;	.line	62; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\16_XC8M6600_RFC\FILE_CMP.C	file_UART_TXD(0x22);
	MOV	A,@0x22
	CALL	_file_UART_TXD
;	.line	63; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\16_XC8M6600_RFC\FILE_CMP.C	file_UART_TXD(reg_CMP_H);	//高位
	MOV	A,_reg_CMP_H
	CALL	_file_UART_TXD
;	.line	64; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\16_XC8M6600_RFC\FILE_CMP.C	file_UART_TXD(reg_CMP_L);	//低位
	MOV	A,_reg_CMP_L
	CALL	_file_UART_TXD
;	.line	65; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\16_XC8M6600_RFC\FILE_CMP.C	file_UART_TXD(0xaa);
	MOV	A,@0xaa
	CALL	_file_UART_TXD
;	.line	66; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\16_XC8M6600_RFC\FILE_CMP.C	}
	RET	
; exit point of __UART_h_l

;***
;  pBlock Stats: dbName = C
;***
;has an exit
;functions called:
;   _DelayMs
;   _DelayMs
;; Starting pCode block
S_FILE_CMP__file_discharge	code
_file_discharge:	;Function start
; 2 exit points
;	.line	48; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\16_XC8M6600_RFC\FILE_CMP.C	P5CON = 0x00;
	CLR	_P5CON
;	.line	49; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\16_XC8M6600_RFC\FILE_CMP.C	PORT6_5 = 1;
	BTS	_PORT6bits,5
;	.line	50; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\16_XC8M6600_RFC\FILE_CMP.C	PORT5_1 = 0;
	BTC	_PORT5bits,1
;	.line	51; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\16_XC8M6600_RFC\FILE_CMP.C	DelayMs(3);
	MOV	A,@0x03
	CALL	_DelayMs
;	.line	52; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\16_XC8M6600_RFC\FILE_CMP.C	P5CON = 0x02;		//P51输入	
	MOV	A,@0x02
	MOV	_P5CON,A
;	.line	53; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\16_XC8M6600_RFC\FILE_CMP.C	TC0C = 0X00;
	CLR	_TC0C
;	.line	54; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\16_XC8M6600_RFC\FILE_CMP.C	TC0PTEN = 0;		//关分频清除计数
	BTC	_TC0CONbits,3
;	.line	55; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\16_XC8M6600_RFC\FILE_CMP.C	TC0PTEN = 1;
	BTS	_TC0CONbits,3
;	.line	56; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\16_XC8M6600_RFC\FILE_CMP.C	}
	RET	
; exit point of _file_discharge

;***
;  pBlock Stats: dbName = C
;***
;has an exit
;; Starting pCode block
S_FILE_CMP__file_CMP	code
_file_CMP:	;Function start
; 2 exit points
;	.line	17; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\16_XC8M6600_RFC\FILE_CMP.C	SSICON0 = 0xa0;
	MOV	A,@0xa0
	MOV	_SSICON0,A
;	.line	18; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\16_XC8M6600_RFC\FILE_CMP.C	SSICON1 = 0x08;			//
	MOV	A,@0x08
	MOV	_SSICON1,A
;	.line	19; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\16_XC8M6600_RFC\FILE_CMP.C	SSICON0 |= 0x18;
	MOV	A,@0x18
	OR	_SSICON0,A
;	.line	20; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\16_XC8M6600_RFC\FILE_CMP.C	TC3CH = 0xf3;			//tc3=26*1/16M*2=3.25us
	MOV	A,@0xf3
	MOV	_TC3CH,A
;	.line	21; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\16_XC8M6600_RFC\FILE_CMP.C	TC3CL = 0xf3;			//3.25*32=104us--对应波特率9600
	MOV	A,@0xf3
	MOV	_TC3CL,A
;	.line	22; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\16_XC8M6600_RFC\FILE_CMP.C	TC3CON = 0xa0;
	MOV	A,@0xa0
	MOV	_TC3CON,A
;	.line	27; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\16_XC8M6600_RFC\FILE_CMP.C	TC0CON = 0x8f;
	MOV	A,@0x8f
	MOV	_TC0CON,A
;	.line	28; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\16_XC8M6600_RFC\FILE_CMP.C	TC0C = 0;
	CLR	_TC0C
;	.line	29; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\16_XC8M6600_RFC\FILE_CMP.C	PORT5 = 0;
	CLR	_PORT5
;	.line	30; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\16_XC8M6600_RFC\FILE_CMP.C	P5CON = 0x02;		//0:out   1:in
	MOV	A,@0x02
	MOV	_P5CON,A
;	.line	31; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\16_XC8M6600_RFC\FILE_CMP.C	P5AE = 0x02;		//模拟口	
	MOV	A,@0x02
	MOV	_P5AE,A
;	.line	32; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\16_XC8M6600_RFC\FILE_CMP.C	DACON = 0xa0;		//bit7:DAC使能
	MOV	A,@0xa0
	MOV	_DACON,A
;	.line	35; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\16_XC8M6600_RFC\FILE_CMP.C	VREFCAL = 0x00;		//调整电压1.2V~4.9V
	CLR	_VREFCAL
;	.line	36; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\16_XC8M6600_RFC\FILE_CMP.C	CMPCON0 = 0x80;		//CMP使能与分压设置
	MOV	A,@0x80
	MOV	_CMPCON0,A
;	.line	37; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\16_XC8M6600_RFC\FILE_CMP.C	CMPCON1 = 0x06;		//bit7:比较结果取反 0:不取反  1:取反
	MOV	A,@0x06
	MOV	_CMPCON1,A
;	.line	42; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\16_XC8M6600_RFC\FILE_CMP.C	}
	RET	
; exit point of _file_CMP


;	code size estimation:
;	   79+    0 =    79 instructions (  158 byte)

	end
