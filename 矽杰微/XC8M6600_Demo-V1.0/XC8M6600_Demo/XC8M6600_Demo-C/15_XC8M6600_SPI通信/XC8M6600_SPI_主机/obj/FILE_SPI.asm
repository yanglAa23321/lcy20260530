;--------------------------------------------------------
; File Created by SLCC : free open source ANSI-C Compiler
; Version 3.6.0 #May 19 2025 (MSVC)
;--------------------------------------------------------
; SL port for the RISC core
;--------------------------------------------------------
;	.file	"F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\15_XC8M6600_SPI通信\XC8M6600_SPI_主机\FILE_SPI.C"
	list	p=XC8M6600
	radix dec
	include "XC8M6600.inc"
;--------------------------------------------------------
; external declarations
;--------------------------------------------------------
	extern	_file_clrRam
	extern	_file_init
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
	global	_DelayMs
	global	_Read_DeviceID
	global	_SPI_Init
	global	_delayUs

;--------------------------------------------------------
; global definitions
;--------------------------------------------------------
;--------------------------------------------------------
; absolute symbol definitions
;--------------------------------------------------------
;--------------------------------------------------------
; compiler-defined variables
;--------------------------------------------------------
UDL_FILE_SPI_0	udata
r0x1005	res	1
r0x1000	res	1
r0x1001	res	1
r0x1002	res	1
r0x1003	res	1
r0x1004	res	1
;--------------------------------------------------------
; initialized data
;--------------------------------------------------------

;@Allocation info for local variables in function 'SPI_Init'
;@SPI_Init file_clrRam               Allocated to registers ;size:2
;@SPI_Init file_init                 Allocated to registers ;size:2
;@SPI_Init Read_DeviceID             Allocated to registers ;size:2
;@SPI_Init DelayMs                   Allocated to registers ;size:2
;@SPI_Init RSRbits                   Allocated to registers ;size:1
;@SPI_Init PCHbits                   Allocated to registers ;size:1
;@SPI_Init PCLbits                   Allocated to registers ;size:1
;@SPI_Init STATUSbits                Allocated to registers ;size:1
;@SPI_Init TBRDHbits                 Allocated to registers ;size:1
;@SPI_Init TBRDLbits                 Allocated to registers ;size:1
;@SPI_Init CPUCONbits                Allocated to registers ;size:1
;@SPI_Init IHRCCALbits               Allocated to registers ;size:1
;@SPI_Init PORT5bits                 Allocated to registers ;size:1
;@SPI_Init PORT6bits                 Allocated to registers ;size:1
;@SPI_Init PORT7bits                 Allocated to registers ;size:1
;@SPI_Init P5CONbits                 Allocated to registers ;size:1
;@SPI_Init P6CONbits                 Allocated to registers ;size:1
;@SPI_Init P7CONbits                 Allocated to registers ;size:1
;@SPI_Init P5PHbits                  Allocated to registers ;size:1
;@SPI_Init P6PHbits                  Allocated to registers ;size:1
;@SPI_Init P7PHbits                  Allocated to registers ;size:1
;@SPI_Init P5PDbits                  Allocated to registers ;size:1
;@SPI_Init P6PDbits                  Allocated to registers ;size:1
;@SPI_Init P7PDbits                  Allocated to registers ;size:1
;@SPI_Init P5IWEbits                 Allocated to registers ;size:1
;@SPI_Init P6IWEbits                 Allocated to registers ;size:1
;@SPI_Init P7IWEbits                 Allocated to registers ;size:1
;@SPI_Init P5AEbits                  Allocated to registers ;size:1
;@SPI_Init P6AEbits                  Allocated to registers ;size:1
;@SPI_Init P7AEbits                  Allocated to registers ;size:1
;@SPI_Init ADATHbits                 Allocated to registers ;size:1
;@SPI_Init ADATLbits                 Allocated to registers ;size:1
;@SPI_Init DACONbits                 Allocated to registers ;size:1
;@SPI_Init ADCON0bits                Allocated to registers ;size:1
;@SPI_Init ADCON1bits                Allocated to registers ;size:1
;@SPI_Init VREFCALbits               Allocated to registers ;size:1
;@SPI_Init TPREbits                  Allocated to registers ;size:1
;@SPI_Init EXINTCONbits              Allocated to registers ;size:1
;@SPI_Init WDTCONbits                Allocated to registers ;size:1
;@SPI_Init TC1CONbits                Allocated to registers ;size:1
;@SPI_Init TC1PRDLbits               Allocated to registers ;size:1
;@SPI_Init PWM1DTLbits               Allocated to registers ;size:1
;@SPI_Init PWM2DTLbits               Allocated to registers ;size:1
;@SPI_Init PWM3DTLbits               Allocated to registers ;size:1
;@SPI_Init TC1PRDTHbits              Allocated to registers ;size:1
;@SPI_Init PWM21DTHbits              Allocated to registers ;size:1
;@SPI_Init PWMCON1bits               Allocated to registers ;size:1
;@SPI_Init TC2CONbits                Allocated to registers ;size:1
;@SPI_Init TC2PRDLbits               Allocated to registers ;size:1
;@SPI_Init PWM4DTLbits               Allocated to registers ;size:1
;@SPI_Init PWM5DTLbits               Allocated to registers ;size:1
;@SPI_Init PWM6DTLbits               Allocated to registers ;size:1
;@SPI_Init TC2PRDTHbits              Allocated to registers ;size:1
;@SPI_Init PWM54DTHbits              Allocated to registers ;size:1
;@SPI_Init PWMCON2bits               Allocated to registers ;size:1
;@SPI_Init TC0CONbits                Allocated to registers ;size:1
;@SPI_Init TC0Cbits                  Allocated to registers ;size:1
;@SPI_Init PWM7DTLbits               Allocated to registers ;size:1
;@SPI_Init PWM7CONbits               Allocated to registers ;size:1
;@SPI_Init TC3CONbits                Allocated to registers ;size:1
;@SPI_Init TC3CLbits                 Allocated to registers ;size:1
;@SPI_Init TC3CHbits                 Allocated to registers ;size:1
;@SPI_Init INTE0bits                 Allocated to registers ;size:1
;@SPI_Init INTE1bits                 Allocated to registers ;size:1
;@SPI_Init INTF0bits                 Allocated to registers ;size:1
;@SPI_Init INTF1bits                 Allocated to registers ;size:1
;@SPI_Init E2PCONbits                Allocated to registers ;size:1
;@SPI_Init E2PDATLbits               Allocated to registers ;size:1
;@SPI_Init E2PDATHbits               Allocated to registers ;size:1
;@SPI_Init SSICON0bits               Allocated to registers ;size:1
;@SPI_Init SSICON1bits               Allocated to registers ;size:1
;@SPI_Init I2CADDRbits               Allocated to registers ;size:1
;@SPI_Init SSIBUFbits                Allocated to registers ;size:1
;@SPI_Init SSISR0bits                Allocated to registers ;size:1
;@SPI_Init SSISR1bits                Allocated to registers ;size:1
;@SPI_Init CMPCON0bits               Allocated to registers ;size:1
;@SPI_Init CMPCON1bits               Allocated to registers ;size:1
;@SPI_Init LEDRAM0bits               Allocated to registers ;size:1
;@SPI_Init LEDRAM1bits               Allocated to registers ;size:1
;@SPI_Init LEDRAM2bits               Allocated to registers ;size:1
;@SPI_Init LEDRAM3bits               Allocated to registers ;size:1
;@SPI_Init LEDRAM4bits               Allocated to registers ;size:1
;@SPI_Init LEDRAM5bits               Allocated to registers ;size:1
;@SPI_Init LEDRAM6bits               Allocated to registers ;size:1
;@SPI_Init LEDRAM7bits               Allocated to registers ;size:1
;@SPI_Init LEDCONbits                Allocated to registers ;size:1
;@SPI_Init LEDDTbits                 Allocated to registers ;size:1
;@SPI_Init IARbits                   Allocated to registers ;size:1
;@SPI_Init flag_mode                 Allocated to registers ;size:1
;@SPI_Init flag_key                  Allocated to registers ;size:1
;@SPI_Init RSR                       Allocated to registers ;size:1
;@SPI_Init PCH                       Allocated to registers ;size:1
;@SPI_Init PCL                       Allocated to registers ;size:1
;@SPI_Init STATUS                    Allocated to registers ;size:1
;@SPI_Init TBRDH                     Allocated to registers ;size:1
;@SPI_Init TBRDL                     Allocated to registers ;size:1
;@SPI_Init CPUCON                    Allocated to registers ;size:1
;@SPI_Init IHRCCAL                   Allocated to registers ;size:1
;@SPI_Init PORT5                     Allocated to registers ;size:1
;@SPI_Init PORT6                     Allocated to registers ;size:1
;@SPI_Init PORT7                     Allocated to registers ;size:1
;@SPI_Init P5CON                     Allocated to registers ;size:1
;@SPI_Init P6CON                     Allocated to registers ;size:1
;@SPI_Init P7CON                     Allocated to registers ;size:1
;@SPI_Init P5PH                      Allocated to registers ;size:1
;@SPI_Init P6PH                      Allocated to registers ;size:1
;@SPI_Init P7PH                      Allocated to registers ;size:1
;@SPI_Init P5PD                      Allocated to registers ;size:1
;@SPI_Init P6PD                      Allocated to registers ;size:1
;@SPI_Init P7PD                      Allocated to registers ;size:1
;@SPI_Init P5IWE                     Allocated to registers ;size:1
;@SPI_Init P6IWE                     Allocated to registers ;size:1
;@SPI_Init P7IWE                     Allocated to registers ;size:1
;@SPI_Init P5AE                      Allocated to registers ;size:1
;@SPI_Init P6AE                      Allocated to registers ;size:1
;@SPI_Init P7AE                      Allocated to registers ;size:1
;@SPI_Init ADATH                     Allocated to registers ;size:1
;@SPI_Init ADATL                     Allocated to registers ;size:1
;@SPI_Init DACON                     Allocated to registers ;size:1
;@SPI_Init ADCON0                    Allocated to registers ;size:1
;@SPI_Init ADCON1                    Allocated to registers ;size:1
;@SPI_Init VREFCAL                   Allocated to registers ;size:1
;@SPI_Init TPRE                      Allocated to registers ;size:1
;@SPI_Init EXINTCON                  Allocated to registers ;size:1
;@SPI_Init WDTCON                    Allocated to registers ;size:1
;@SPI_Init TC1CON                    Allocated to registers ;size:1
;@SPI_Init TC1PRDL                   Allocated to registers ;size:1
;@SPI_Init PWM1DTL                   Allocated to registers ;size:1
;@SPI_Init PWM2DTL                   Allocated to registers ;size:1
;@SPI_Init PWM3DTL                   Allocated to registers ;size:1
;@SPI_Init TC1PRDTH                  Allocated to registers ;size:1
;@SPI_Init PWM21DTH                  Allocated to registers ;size:1
;@SPI_Init PWMCON1                   Allocated to registers ;size:1
;@SPI_Init TC2CON                    Allocated to registers ;size:1
;@SPI_Init TC2PRDL                   Allocated to registers ;size:1
;@SPI_Init PWM4DTL                   Allocated to registers ;size:1
;@SPI_Init PWM5DTL                   Allocated to registers ;size:1
;@SPI_Init PWM6DTL                   Allocated to registers ;size:1
;@SPI_Init TC2PRDTH                  Allocated to registers ;size:1
;@SPI_Init PWM54DTH                  Allocated to registers ;size:1
;@SPI_Init PWMCON2                   Allocated to registers ;size:1
;@SPI_Init TC0CON                    Allocated to registers ;size:1
;@SPI_Init TC0C                      Allocated to registers ;size:1
;@SPI_Init PWM7DTL                   Allocated to registers ;size:1
;@SPI_Init PWM7CON                   Allocated to registers ;size:1
;@SPI_Init TC3CON                    Allocated to registers ;size:1
;@SPI_Init TC3CL                     Allocated to registers ;size:1
;@SPI_Init TC3CH                     Allocated to registers ;size:1
;@SPI_Init INTE0                     Allocated to registers ;size:1
;@SPI_Init INTE1                     Allocated to registers ;size:1
;@SPI_Init INTF0                     Allocated to registers ;size:1
;@SPI_Init INTF1                     Allocated to registers ;size:1
;@SPI_Init E2PCON                    Allocated to registers ;size:1
;@SPI_Init E2PDATL                   Allocated to registers ;size:1
;@SPI_Init E2PDATH                   Allocated to registers ;size:1
;@SPI_Init SSICON0                   Allocated to registers ;size:1
;@SPI_Init SSICON1                   Allocated to registers ;size:1
;@SPI_Init I2CADDR                   Allocated to registers ;size:1
;@SPI_Init SSIBUF                    Allocated to registers ;size:1
;@SPI_Init SSISR0                    Allocated to registers ;size:1
;@SPI_Init SSISR1                    Allocated to registers ;size:1
;@SPI_Init CMPCON0                   Allocated to registers ;size:1
;@SPI_Init CMPCON1                   Allocated to registers ;size:1
;@SPI_Init LEDRAM0                   Allocated to registers ;size:1
;@SPI_Init LEDRAM1                   Allocated to registers ;size:1
;@SPI_Init LEDRAM2                   Allocated to registers ;size:1
;@SPI_Init LEDRAM3                   Allocated to registers ;size:1
;@SPI_Init LEDRAM4                   Allocated to registers ;size:1
;@SPI_Init LEDRAM5                   Allocated to registers ;size:1
;@SPI_Init LEDRAM6                   Allocated to registers ;size:1
;@SPI_Init LEDRAM7                   Allocated to registers ;size:1
;@SPI_Init LEDCON                    Allocated to registers ;size:1
;@SPI_Init LEDDT                     Allocated to registers ;size:1
;@SPI_Init IAR                       Allocated to registers ;size:1
;@end Allocation info for local variables in function 'SPI_Init';
;@Allocation info for local variables in function 'delayUs'
;@delayUs Time                      Allocated to registers r0x1000 ;size:1
;@delayUs a                         Allocated to registers r0x1001 ;size:1
;@end Allocation info for local variables in function 'delayUs';
;@Allocation info for local variables in function 'DelayMs'
;@DelayMs Time                      Allocated to registers r0x1002 ;size:1
;@DelayMs a                         Allocated to registers r0x1003 ;size:1
;@DelayMs b                         Allocated to registers r0x1004 ;size:1
;@end Allocation info for local variables in function 'DelayMs';

;--------------------------------------------------------
; overlayable items in internal ram 
;--------------------------------------------------------
;	udata_ovr
;--------------------------------------------------------
; code
;--------------------------------------------------------
code_FILE_SPI	code
;***
;  pBlock Stats: dbName = C
;***
;has an exit
;functions called:
;   _delayUs
;   _delayUs
;3 compiler assigned registers:
;   r0x1002
;   r0x1003
;   r0x1004
;; Starting pCode block
S_FILE_SPI__DelayMs	code
_DelayMs:	;Function start
; 2 exit points
;	.line	94; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\15_XC8M6600_SPI通信\XC8M6600_SPI_主机\FILE_SPI.C	void DelayMs(unsigned char Time)
	MOV	r0x1002,A
;	.line	97; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\15_XC8M6600_SPI通信\XC8M6600_SPI_主机\FILE_SPI.C	for(a=0;a<Time;a++)
	CLR	r0x1003
_00145_DS_:
	MOV	A,r0x1002
	SUB	A,r0x1003
	JBTC	STATUS,0
	JMP	_00147_DS_
;	.line	99; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\15_XC8M6600_SPI通信\XC8M6600_SPI_主机\FILE_SPI.C	for(b=0;b<5;b++)
	CLR	r0x1004
_00142_DS_:
;	.line	101; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\15_XC8M6600_SPI通信\XC8M6600_SPI_主机\FILE_SPI.C	delayUs(48); //快1%
	MOV	A,@0x30
	CALL	_delayUs
;	.line	99; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\15_XC8M6600_SPI通信\XC8M6600_SPI_主机\FILE_SPI.C	for(b=0;b<5;b++)
	INC	r0x1004
	MOV	A,@0x05
	SUB	A,r0x1004
	JBTS	STATUS,0
	JMP	_00142_DS_
;	.line	97; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\15_XC8M6600_SPI通信\XC8M6600_SPI_主机\FILE_SPI.C	for(a=0;a<Time;a++)
	INC	r0x1003
	JMP	_00145_DS_
;	.line	104; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\15_XC8M6600_SPI通信\XC8M6600_SPI_主机\FILE_SPI.C	}
_00147_DS_:
	RET	
; exit point of _DelayMs

;***
;  pBlock Stats: dbName = C
;***
;has an exit
;2 compiler assigned registers:
;   r0x1000
;   r0x1001
;; Starting pCode block
S_FILE_SPI__delayUs	code
_delayUs:	;Function start
; 2 exit points
;	.line	85; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\15_XC8M6600_SPI通信\XC8M6600_SPI_主机\FILE_SPI.C	void delayUs(unsigned char Time)//
	MOV	r0x1000,A
;	.line	88; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\15_XC8M6600_SPI通信\XC8M6600_SPI_主机\FILE_SPI.C	for(a=0;a<Time;a++)
	CLR	r0x1001
_00133_DS_:
	MOV	A,r0x1000
	SUB	A,r0x1001
	JBTC	STATUS,0
	JMP	_00135_DS_
;	.line	90; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\15_XC8M6600_SPI通信\XC8M6600_SPI_主机\FILE_SPI.C	NOP();
	nop	
;	.line	88; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\15_XC8M6600_SPI通信\XC8M6600_SPI_主机\FILE_SPI.C	for(a=0;a<Time;a++)
	INC	r0x1001
	JMP	_00133_DS_
;	.line	92; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\15_XC8M6600_SPI通信\XC8M6600_SPI_主机\FILE_SPI.C	}
_00135_DS_:
	RET	
; exit point of _delayUs

;***
;  pBlock Stats: dbName = C
;***
;has an exit
;functions called:
;   _DelayMs
;   _DelayMs
;2 compiler assigned registers:
;   r0x1005
;   r0x1006
;; Starting pCode block
S_FILE_SPI__Read_DeviceID	code
_Read_DeviceID:	;Function start
; 2 exit points
;	.line	39; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\15_XC8M6600_SPI通信\XC8M6600_SPI_主机\FILE_SPI.C	PORT6_2= 0;					//CS位拉低
	BTC	_PORT6bits,2
;	.line	40; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\15_XC8M6600_SPI通信\XC8M6600_SPI_主机\FILE_SPI.C	SSIBUF = 0xAB;				//发送指令AB
	MOV	A,@0xab
	MOV	_SSIBUF,A
;	.line	41; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\15_XC8M6600_SPI通信\XC8M6600_SPI_主机\FILE_SPI.C	RUN_EN = 1;
	BTS	_SSICON1bits,7
;	.line	42; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\15_XC8M6600_SPI通信\XC8M6600_SPI_主机\FILE_SPI.C	PORT7_0 = 1;
	BTS	_PORT7bits,0
_00109_DS_:
;	.line	44; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\15_XC8M6600_SPI通信\XC8M6600_SPI_主机\FILE_SPI.C	while(RUN_EN);
	JBTC	_SSICON1bits,7
	JMP	_00109_DS_
;	.line	45; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\15_XC8M6600_SPI通信\XC8M6600_SPI_主机\FILE_SPI.C	PORT7_0 = 0;
	BTC	_PORT7bits,0
;	.line	47; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\15_XC8M6600_SPI通信\XC8M6600_SPI_主机\FILE_SPI.C	SSIBUF = 0x00;
	CLR	_SSIBUF
;	.line	48; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\15_XC8M6600_SPI通信\XC8M6600_SPI_主机\FILE_SPI.C	RUN_EN = 1;
	BTS	_SSICON1bits,7
;	.line	49; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\15_XC8M6600_SPI通信\XC8M6600_SPI_主机\FILE_SPI.C	PORT7_0 = 1;	
	BTS	_PORT7bits,0
_00112_DS_:
;	.line	51; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\15_XC8M6600_SPI通信\XC8M6600_SPI_主机\FILE_SPI.C	while(RUN_EN);
	JBTC	_SSICON1bits,7
	JMP	_00112_DS_
;	.line	52; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\15_XC8M6600_SPI通信\XC8M6600_SPI_主机\FILE_SPI.C	PORT7_0 = 0;
	BTC	_PORT7bits,0
;	.line	54; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\15_XC8M6600_SPI通信\XC8M6600_SPI_主机\FILE_SPI.C	SSIBUF = 0x00;
	CLR	_SSIBUF
;	.line	55; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\15_XC8M6600_SPI通信\XC8M6600_SPI_主机\FILE_SPI.C	RUN_EN = 1;
	BTS	_SSICON1bits,7
;	.line	56; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\15_XC8M6600_SPI通信\XC8M6600_SPI_主机\FILE_SPI.C	PORT7_0 = 1;
	BTS	_PORT7bits,0
_00115_DS_:
;	.line	58; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\15_XC8M6600_SPI通信\XC8M6600_SPI_主机\FILE_SPI.C	while(RUN_EN);
	JBTC	_SSICON1bits,7
	JMP	_00115_DS_
;	.line	59; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\15_XC8M6600_SPI通信\XC8M6600_SPI_主机\FILE_SPI.C	PORT7_0 = 0; 
	BTC	_PORT7bits,0
;	.line	61; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\15_XC8M6600_SPI通信\XC8M6600_SPI_主机\FILE_SPI.C	SSIBUF = 0x00;				//发送24byte地址
	CLR	_SSIBUF
;	.line	62; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\15_XC8M6600_SPI通信\XC8M6600_SPI_主机\FILE_SPI.C	RUN_EN = 1;
	BTS	_SSICON1bits,7
;	.line	63; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\15_XC8M6600_SPI通信\XC8M6600_SPI_主机\FILE_SPI.C	PORT7_0 = 1;
	BTS	_PORT7bits,0
_00118_DS_:
;	.line	65; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\15_XC8M6600_SPI通信\XC8M6600_SPI_主机\FILE_SPI.C	while(RUN_EN);
	JBTC	_SSICON1bits,7
	JMP	_00118_DS_
;	.line	66; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\15_XC8M6600_SPI通信\XC8M6600_SPI_主机\FILE_SPI.C	PORT7_0 = 0;
	BTC	_PORT7bits,0
;	.line	68; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\15_XC8M6600_SPI通信\XC8M6600_SPI_主机\FILE_SPI.C	SSIBUF = 0x00;				//发送空字节
	CLR	_SSIBUF
;	.line	69; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\15_XC8M6600_SPI通信\XC8M6600_SPI_主机\FILE_SPI.C	RUN_EN = 1;	
	BTS	_SSICON1bits,7
;	.line	70; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\15_XC8M6600_SPI通信\XC8M6600_SPI_主机\FILE_SPI.C	PORT7_0 = 1;		
	BTS	_PORT7bits,0
_00121_DS_:
;	.line	72; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\15_XC8M6600_SPI通信\XC8M6600_SPI_主机\FILE_SPI.C	while(RUN_EN);
	JBTC	_SSICON1bits,7
	JMP	_00121_DS_
;	.line	73; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\15_XC8M6600_SPI通信\XC8M6600_SPI_主机\FILE_SPI.C	PORT7_0 = 0;
	BTC	_PORT7bits,0
;	.line	74; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\15_XC8M6600_SPI通信\XC8M6600_SPI_主机\FILE_SPI.C	PORT6_2 = 1;				//CS位拉高
	BTS	_PORT6bits,2
;	.line	75; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\15_XC8M6600_SPI通信\XC8M6600_SPI_主机\FILE_SPI.C	DelayMs(2); 
	MOV	A,@0x02
	CALL	_DelayMs
;	.line	77; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\15_XC8M6600_SPI通信\XC8M6600_SPI_主机\FILE_SPI.C	if(SSIBUF == 0x4)			//判断从机接收数据
	MOV	A,_SSIBUF
	XOR	A,@0x04
	JBTS	STATUS,2
	JMP	_00126_DS_
;	.line	79; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\15_XC8M6600_SPI通信\XC8M6600_SPI_主机\FILE_SPI.C	PORT7_1 = !PORT7_1;
	CLR	r0x1005
	JBTC	_PORT7bits,1
	INC	r0x1005
	MOV	A,r0x1005
	MOV	A,@0x00
	JBTC	STATUS,2
	MOV	A,@0x01
	MOV	r0x1005,A
;;1	MOV	r0x1006,A
;;99	MOV	A,r0x1006
	RCA	r0x1005
	JBTS	STATUS,0
	BTC	_PORT7bits,1
	JBTC	STATUS,0
	BTS	_PORT7bits,1
;	.line	81; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\15_XC8M6600_SPI通信\XC8M6600_SPI_主机\FILE_SPI.C	}
_00126_DS_:
	RET	
; exit point of _Read_DeviceID

;***
;  pBlock Stats: dbName = C
;***
;has an exit
;; Starting pCode block
S_FILE_SPI__SPI_Init	code
_SPI_Init:	;Function start
; 2 exit points
;	.line	17; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\15_XC8M6600_SPI通信\XC8M6600_SPI_主机\FILE_SPI.C	SSICON0 = 0xec;  			//bit7:SSIEN-三合一模块使能	
	MOV	A,@0xec
	MOV	_SSICON0,A
;	.line	22; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\15_XC8M6600_SPI通信\XC8M6600_SPI_主机\FILE_SPI.C	SSICON1 = 0x1C; //模式0	  //bit7:RUN_EN-发送开始	
	MOV	A,@0x1c
	MOV	_SSICON1,A
;	.line	32; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\15_XC8M6600_SPI通信\XC8M6600_SPI_主机\FILE_SPI.C	}
	RET	
; exit point of _SPI_Init


;	code size estimation:
;	   84+    0 =    84 instructions (  168 byte)

	end
