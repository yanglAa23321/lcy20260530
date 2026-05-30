;--------------------------------------------------------
; File Created by SLCC : free open source ANSI-C Compiler
; Version 3.6.0 #May 19 2025 (MSVC)
;--------------------------------------------------------
; SL port for the RISC core
;--------------------------------------------------------
;	.file	"F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\FILE_IIC.C"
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
	global	_delayUs
	global	_IIC_Read
	global	_I2C_Write
	global	_I2C_Init
	global	_RX_DAT1
	global	_RX_DAT2
	global	_RX_DAT3

;--------------------------------------------------------
; global definitions
;--------------------------------------------------------
UD_FILE_IIC_0	udata
_RX_DAT1	res	1

UD_FILE_IIC_1	udata
_RX_DAT2	res	1

UD_FILE_IIC_2	udata
_RX_DAT3	res	1

;--------------------------------------------------------
; absolute symbol definitions
;--------------------------------------------------------
;--------------------------------------------------------
; compiler-defined variables
;--------------------------------------------------------
UDL_FILE_IIC_0	udata
r0x1009	res	1
r0x100A	res	1
r0x100B	res	1
r0x100C	res	1
r0x1008	res	1
r0x1003	res	1
r0x1004	res	1
r0x1005	res	1
r0x1006	res	1
r0x1007	res	1
;--------------------------------------------------------
; initialized data
;--------------------------------------------------------

;@Allocation info for local variables in function 'I2C_Init'
;@I2C_Init file_clrRam               Allocated to registers ;size:2
;@I2C_Init file_init                 Allocated to registers ;size:2
;@I2C_Init IIC_Read                  Allocated to registers ;size:2
;@I2C_Init I2C_Write                 Allocated to registers ;size:2
;@I2C_Init delayUs                   Allocated to registers ;size:2
;@I2C_Init DelayMs                   Allocated to registers ;size:2
;@I2C_Init RSRbits                   Allocated to registers ;size:1
;@I2C_Init PCHbits                   Allocated to registers ;size:1
;@I2C_Init PCLbits                   Allocated to registers ;size:1
;@I2C_Init STATUSbits                Allocated to registers ;size:1
;@I2C_Init TBRDHbits                 Allocated to registers ;size:1
;@I2C_Init TBRDLbits                 Allocated to registers ;size:1
;@I2C_Init CPUCONbits                Allocated to registers ;size:1
;@I2C_Init IHRCCALbits               Allocated to registers ;size:1
;@I2C_Init PORT5bits                 Allocated to registers ;size:1
;@I2C_Init PORT6bits                 Allocated to registers ;size:1
;@I2C_Init PORT7bits                 Allocated to registers ;size:1
;@I2C_Init P5CONbits                 Allocated to registers ;size:1
;@I2C_Init P6CONbits                 Allocated to registers ;size:1
;@I2C_Init P7CONbits                 Allocated to registers ;size:1
;@I2C_Init P5PHbits                  Allocated to registers ;size:1
;@I2C_Init P6PHbits                  Allocated to registers ;size:1
;@I2C_Init P7PHbits                  Allocated to registers ;size:1
;@I2C_Init P5PDbits                  Allocated to registers ;size:1
;@I2C_Init P6PDbits                  Allocated to registers ;size:1
;@I2C_Init P7PDbits                  Allocated to registers ;size:1
;@I2C_Init P5IWEbits                 Allocated to registers ;size:1
;@I2C_Init P6IWEbits                 Allocated to registers ;size:1
;@I2C_Init P7IWEbits                 Allocated to registers ;size:1
;@I2C_Init P5AEbits                  Allocated to registers ;size:1
;@I2C_Init P6AEbits                  Allocated to registers ;size:1
;@I2C_Init P7AEbits                  Allocated to registers ;size:1
;@I2C_Init ADATHbits                 Allocated to registers ;size:1
;@I2C_Init ADATLbits                 Allocated to registers ;size:1
;@I2C_Init DACONbits                 Allocated to registers ;size:1
;@I2C_Init ADCON0bits                Allocated to registers ;size:1
;@I2C_Init ADCON1bits                Allocated to registers ;size:1
;@I2C_Init VREFCALbits               Allocated to registers ;size:1
;@I2C_Init TPREbits                  Allocated to registers ;size:1
;@I2C_Init EXINTCONbits              Allocated to registers ;size:1
;@I2C_Init WDTCONbits                Allocated to registers ;size:1
;@I2C_Init TC1CONbits                Allocated to registers ;size:1
;@I2C_Init TC1PRDLbits               Allocated to registers ;size:1
;@I2C_Init PWM1DTLbits               Allocated to registers ;size:1
;@I2C_Init PWM2DTLbits               Allocated to registers ;size:1
;@I2C_Init PWM3DTLbits               Allocated to registers ;size:1
;@I2C_Init TC1PRDTHbits              Allocated to registers ;size:1
;@I2C_Init PWM21DTHbits              Allocated to registers ;size:1
;@I2C_Init PWMCON1bits               Allocated to registers ;size:1
;@I2C_Init TC2CONbits                Allocated to registers ;size:1
;@I2C_Init TC2PRDLbits               Allocated to registers ;size:1
;@I2C_Init PWM4DTLbits               Allocated to registers ;size:1
;@I2C_Init PWM5DTLbits               Allocated to registers ;size:1
;@I2C_Init PWM6DTLbits               Allocated to registers ;size:1
;@I2C_Init TC2PRDTHbits              Allocated to registers ;size:1
;@I2C_Init PWM54DTHbits              Allocated to registers ;size:1
;@I2C_Init PWMCON2bits               Allocated to registers ;size:1
;@I2C_Init TC0CONbits                Allocated to registers ;size:1
;@I2C_Init TC0Cbits                  Allocated to registers ;size:1
;@I2C_Init PWM7DTLbits               Allocated to registers ;size:1
;@I2C_Init PWM7CONbits               Allocated to registers ;size:1
;@I2C_Init TC3CONbits                Allocated to registers ;size:1
;@I2C_Init TC3CLbits                 Allocated to registers ;size:1
;@I2C_Init TC3CHbits                 Allocated to registers ;size:1
;@I2C_Init INTE0bits                 Allocated to registers ;size:1
;@I2C_Init INTE1bits                 Allocated to registers ;size:1
;@I2C_Init INTF0bits                 Allocated to registers ;size:1
;@I2C_Init INTF1bits                 Allocated to registers ;size:1
;@I2C_Init E2PCONbits                Allocated to registers ;size:1
;@I2C_Init E2PDATLbits               Allocated to registers ;size:1
;@I2C_Init E2PDATHbits               Allocated to registers ;size:1
;@I2C_Init SSICON0bits               Allocated to registers ;size:1
;@I2C_Init SSICON1bits               Allocated to registers ;size:1
;@I2C_Init I2CADDRbits               Allocated to registers ;size:1
;@I2C_Init SSIBUFbits                Allocated to registers ;size:1
;@I2C_Init SSISR0bits                Allocated to registers ;size:1
;@I2C_Init SSISR1bits                Allocated to registers ;size:1
;@I2C_Init CMPCON0bits               Allocated to registers ;size:1
;@I2C_Init CMPCON1bits               Allocated to registers ;size:1
;@I2C_Init LEDRAM0bits               Allocated to registers ;size:1
;@I2C_Init LEDRAM1bits               Allocated to registers ;size:1
;@I2C_Init LEDRAM2bits               Allocated to registers ;size:1
;@I2C_Init LEDRAM3bits               Allocated to registers ;size:1
;@I2C_Init LEDRAM4bits               Allocated to registers ;size:1
;@I2C_Init LEDRAM5bits               Allocated to registers ;size:1
;@I2C_Init LEDRAM6bits               Allocated to registers ;size:1
;@I2C_Init LEDRAM7bits               Allocated to registers ;size:1
;@I2C_Init LEDCONbits                Allocated to registers ;size:1
;@I2C_Init LEDDTbits                 Allocated to registers ;size:1
;@I2C_Init IARbits                   Allocated to registers ;size:1
;@I2C_Init flag_mode                 Allocated to registers ;size:1
;@I2C_Init RX_DAT1                   Allocated to registers ;size:1
;@I2C_Init RX_DAT2                   Allocated to registers ;size:1
;@I2C_Init RX_DAT3                   Allocated to registers ;size:1
;@I2C_Init RSR                       Allocated to registers ;size:1
;@I2C_Init PCH                       Allocated to registers ;size:1
;@I2C_Init PCL                       Allocated to registers ;size:1
;@I2C_Init STATUS                    Allocated to registers ;size:1
;@I2C_Init TBRDH                     Allocated to registers ;size:1
;@I2C_Init TBRDL                     Allocated to registers ;size:1
;@I2C_Init CPUCON                    Allocated to registers ;size:1
;@I2C_Init IHRCCAL                   Allocated to registers ;size:1
;@I2C_Init PORT5                     Allocated to registers ;size:1
;@I2C_Init PORT6                     Allocated to registers ;size:1
;@I2C_Init PORT7                     Allocated to registers ;size:1
;@I2C_Init P5CON                     Allocated to registers ;size:1
;@I2C_Init P6CON                     Allocated to registers ;size:1
;@I2C_Init P7CON                     Allocated to registers ;size:1
;@I2C_Init P5PH                      Allocated to registers ;size:1
;@I2C_Init P6PH                      Allocated to registers ;size:1
;@I2C_Init P7PH                      Allocated to registers ;size:1
;@I2C_Init P5PD                      Allocated to registers ;size:1
;@I2C_Init P6PD                      Allocated to registers ;size:1
;@I2C_Init P7PD                      Allocated to registers ;size:1
;@I2C_Init P5IWE                     Allocated to registers ;size:1
;@I2C_Init P6IWE                     Allocated to registers ;size:1
;@I2C_Init P7IWE                     Allocated to registers ;size:1
;@I2C_Init P5AE                      Allocated to registers ;size:1
;@I2C_Init P6AE                      Allocated to registers ;size:1
;@I2C_Init P7AE                      Allocated to registers ;size:1
;@I2C_Init ADATH                     Allocated to registers ;size:1
;@I2C_Init ADATL                     Allocated to registers ;size:1
;@I2C_Init DACON                     Allocated to registers ;size:1
;@I2C_Init ADCON0                    Allocated to registers ;size:1
;@I2C_Init ADCON1                    Allocated to registers ;size:1
;@I2C_Init VREFCAL                   Allocated to registers ;size:1
;@I2C_Init TPRE                      Allocated to registers ;size:1
;@I2C_Init EXINTCON                  Allocated to registers ;size:1
;@I2C_Init WDTCON                    Allocated to registers ;size:1
;@I2C_Init TC1CON                    Allocated to registers ;size:1
;@I2C_Init TC1PRDL                   Allocated to registers ;size:1
;@I2C_Init PWM1DTL                   Allocated to registers ;size:1
;@I2C_Init PWM2DTL                   Allocated to registers ;size:1
;@I2C_Init PWM3DTL                   Allocated to registers ;size:1
;@I2C_Init TC1PRDTH                  Allocated to registers ;size:1
;@I2C_Init PWM21DTH                  Allocated to registers ;size:1
;@I2C_Init PWMCON1                   Allocated to registers ;size:1
;@I2C_Init TC2CON                    Allocated to registers ;size:1
;@I2C_Init TC2PRDL                   Allocated to registers ;size:1
;@I2C_Init PWM4DTL                   Allocated to registers ;size:1
;@I2C_Init PWM5DTL                   Allocated to registers ;size:1
;@I2C_Init PWM6DTL                   Allocated to registers ;size:1
;@I2C_Init TC2PRDTH                  Allocated to registers ;size:1
;@I2C_Init PWM54DTH                  Allocated to registers ;size:1
;@I2C_Init PWMCON2                   Allocated to registers ;size:1
;@I2C_Init TC0CON                    Allocated to registers ;size:1
;@I2C_Init TC0C                      Allocated to registers ;size:1
;@I2C_Init PWM7DTL                   Allocated to registers ;size:1
;@I2C_Init PWM7CON                   Allocated to registers ;size:1
;@I2C_Init TC3CON                    Allocated to registers ;size:1
;@I2C_Init TC3CL                     Allocated to registers ;size:1
;@I2C_Init TC3CH                     Allocated to registers ;size:1
;@I2C_Init INTE0                     Allocated to registers ;size:1
;@I2C_Init INTE1                     Allocated to registers ;size:1
;@I2C_Init INTF0                     Allocated to registers ;size:1
;@I2C_Init INTF1                     Allocated to registers ;size:1
;@I2C_Init E2PCON                    Allocated to registers ;size:1
;@I2C_Init E2PDATL                   Allocated to registers ;size:1
;@I2C_Init E2PDATH                   Allocated to registers ;size:1
;@I2C_Init SSICON0                   Allocated to registers ;size:1
;@I2C_Init SSICON1                   Allocated to registers ;size:1
;@I2C_Init I2CADDR                   Allocated to registers ;size:1
;@I2C_Init SSIBUF                    Allocated to registers ;size:1
;@I2C_Init SSISR0                    Allocated to registers ;size:1
;@I2C_Init SSISR1                    Allocated to registers ;size:1
;@I2C_Init CMPCON0                   Allocated to registers ;size:1
;@I2C_Init CMPCON1                   Allocated to registers ;size:1
;@I2C_Init LEDRAM0                   Allocated to registers ;size:1
;@I2C_Init LEDRAM1                   Allocated to registers ;size:1
;@I2C_Init LEDRAM2                   Allocated to registers ;size:1
;@I2C_Init LEDRAM3                   Allocated to registers ;size:1
;@I2C_Init LEDRAM4                   Allocated to registers ;size:1
;@I2C_Init LEDRAM5                   Allocated to registers ;size:1
;@I2C_Init LEDRAM6                   Allocated to registers ;size:1
;@I2C_Init LEDRAM7                   Allocated to registers ;size:1
;@I2C_Init LEDCON                    Allocated to registers ;size:1
;@I2C_Init LEDDT                     Allocated to registers ;size:1
;@I2C_Init IAR                       Allocated to registers ;size:1
;@end Allocation info for local variables in function 'I2C_Init';
;@Allocation info for local variables in function 'I2C_Write'
;@I2C_Write reg_dat3                  Allocated to registers r0x100C ;size:1
;@I2C_Write reg_dat2                  Allocated to registers r0x100B ;size:1
;@I2C_Write reg_dat1                  Allocated to registers r0x100A ;size:1
;@I2C_Write reg_add                   Allocated to registers r0x1009 ;size:1
;@end Allocation info for local variables in function 'I2C_Write';
;@Allocation info for local variables in function 'IIC_Read'
;@IIC_Read reg_add                   Allocated to registers r0x1008 ;size:1
;@end Allocation info for local variables in function 'IIC_Read';
;@Allocation info for local variables in function 'delayUs'
;@delayUs Time                      Allocated to registers r0x1003 ;size:1
;@delayUs a                         Allocated to registers r0x1004 ;size:1
;@end Allocation info for local variables in function 'delayUs';
;@Allocation info for local variables in function 'DelayMs'
;@DelayMs Time                      Allocated to registers r0x1005 ;size:1
;@DelayMs a                         Allocated to registers r0x1006 ;size:1
;@DelayMs b                         Allocated to registers r0x1007 ;size:1
;@end Allocation info for local variables in function 'DelayMs';

;--------------------------------------------------------
; overlayable items in internal ram 
;--------------------------------------------------------
;	udata_ovr
;--------------------------------------------------------
; code
;--------------------------------------------------------
code_FILE_IIC	code
;***
;  pBlock Stats: dbName = C
;***
;has an exit
;functions called:
;   _delayUs
;   _delayUs
;3 compiler assigned registers:
;   r0x1005
;   r0x1006
;   r0x1007
;; Starting pCode block
S_FILE_IIC__DelayMs	code
_DelayMs:	;Function start
; 2 exit points
;	.line	155; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\FILE_IIC.C	void DelayMs(unsigned char Time)
	MOV	r0x1005,A
;	.line	158; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\FILE_IIC.C	for(a=0;a<Time;a++)
	CLR	r0x1006
_00160_DS_:
	MOV	A,r0x1005
	SUB	A,r0x1006
	JBTC	STATUS,0
	JMP	_00162_DS_
;	.line	160; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\FILE_IIC.C	for(b=0;b<10;b++)
	CLR	r0x1007
_00157_DS_:
;	.line	162; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\FILE_IIC.C	delayUs(50); 
	MOV	A,@0x32
	CALL	_delayUs
;	.line	160; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\FILE_IIC.C	for(b=0;b<10;b++)
	INC	r0x1007
	MOV	A,@0x0a
	SUB	A,r0x1007
	JBTS	STATUS,0
	JMP	_00157_DS_
;	.line	158; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\FILE_IIC.C	for(a=0;a<Time;a++)
	INC	r0x1006
	JMP	_00160_DS_
;	.line	165; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\FILE_IIC.C	}
_00162_DS_:
	RET	
; exit point of _DelayMs

;***
;  pBlock Stats: dbName = C
;***
;has an exit
;2 compiler assigned registers:
;   r0x1003
;   r0x1004
;; Starting pCode block
S_FILE_IIC__delayUs	code
_delayUs:	;Function start
; 2 exit points
;	.line	146; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\FILE_IIC.C	void delayUs(unsigned char Time)
	MOV	r0x1003,A
;	.line	149; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\FILE_IIC.C	for(a=0;a<Time;a++)
	CLR	r0x1004
_00148_DS_:
	MOV	A,r0x1003
	SUB	A,r0x1004
	JBTC	STATUS,0
	JMP	_00150_DS_
;	.line	151; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\FILE_IIC.C	NOP();
	nop	
;	.line	149; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\FILE_IIC.C	for(a=0;a<Time;a++)
	INC	r0x1004
	JMP	_00148_DS_
;	.line	153; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\FILE_IIC.C	}
_00150_DS_:
	RET	
; exit point of _delayUs

;***
;  pBlock Stats: dbName = C
;***
;has an exit
;1 compiler assigned register :
;   r0x1008
;; Starting pCode block
S_FILE_IIC__IIC_Read	code
_IIC_Read:	;Function start
; 2 exit points
;	.line	84; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\FILE_IIC.C	void IIC_Read(unsigned char reg_add)
	MOV	r0x1008,A
;	.line	86; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\FILE_IIC.C	SSIBUF = 0;					//清数据
	CLR	_SSIBUF
;	.line	87; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\FILE_IIC.C	I2CADDR = 0xA0;  			//从机地址+写（0）
	MOV	A,@0xa0
	MOV	_I2CADDR,A
;	.line	88; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\FILE_IIC.C	NOP();
	nop	
;	.line	89; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\FILE_IIC.C	NOP();
	nop	
;	.line	90; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\FILE_IIC.C	NOP(); 
	nop	
;	.line	91; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\FILE_IIC.C	SSICON1 |= 0xc0;			//bit7:RUN_EN开始发送
	MOV	A,@0xc0
	OR	_SSICON1,A
;	.line	93; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\FILE_IIC.C	PORT7_0 = 1;
	BTS	_PORT7bits,0
_00126_DS_:
;	.line	94; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\FILE_IIC.C	while(RUN_EN);
	JBTC	_SSICON1bits,7
	JMP	_00126_DS_
;	.line	95; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\FILE_IIC.C	PORT7_0 = 0;	
	BTC	_PORT7bits,0
;	.line	96; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\FILE_IIC.C	START_EN = 0;				//手动清除起始信号
	BTC	_SSICON1bits,6
;	.line	98; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\FILE_IIC.C	SSIBUF = reg_add;  			//写要读的寄存器
	MOV	A,r0x1008
	MOV	_SSIBUF,A
;	.line	99; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\FILE_IIC.C	RUN_EN = 1;
	BTS	_SSICON1bits,7
;	.line	100; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\FILE_IIC.C	PORT7_0 = 1;
	BTS	_PORT7bits,0
_00129_DS_:
;	.line	101; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\FILE_IIC.C	while(RUN_EN);
	JBTC	_SSICON1bits,7
	JMP	_00129_DS_
;	.line	102; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\FILE_IIC.C	PORT7_0 = 0;
	BTC	_PORT7bits,0
;	.line	104; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\FILE_IIC.C	SSIBUF = 0x1;				//bit0=1使能读，必须同步写1
	MOV	A,@0x01
	MOV	_SSIBUF,A
;	.line	105; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\FILE_IIC.C	I2CADDR = 0xA1;				//配置从机地址，最低位写1（读）	
	MOV	A,@0xa1
	MOV	_I2CADDR,A
;	.line	106; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\FILE_IIC.C	NOP();
	nop	
;	.line	107; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\FILE_IIC.C	NOP();
	nop	
;	.line	108; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\FILE_IIC.C	NOP();
	nop	
;	.line	109; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\FILE_IIC.C	SSICON1 |= 0xc0;			//bit7:RUN_EN开始发送
	MOV	A,@0xc0
	OR	_SSICON1,A
;	.line	111; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\FILE_IIC.C	PORT7_0 = 1;	
	BTS	_PORT7bits,0
_00132_DS_:
;	.line	112; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\FILE_IIC.C	while(RUN_EN);
	JBTC	_SSICON1bits,7
	JMP	_00132_DS_
;	.line	113; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\FILE_IIC.C	PORT7_0 = 0;
	BTC	_PORT7bits,0
;	.line	114; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\FILE_IIC.C	START_EN = 0;				//手动清除起始信号
	BTC	_SSICON1bits,6
;	.line	116; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\FILE_IIC.C	AA = 1;						//ACK-写在RUN之前
	BTS	_SSICON1bits,1
;	.line	117; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\FILE_IIC.C	RUN_EN = 1;	
	BTS	_SSICON1bits,7
;	.line	118; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\FILE_IIC.C	PORT7_0 = 1;
	BTS	_PORT7bits,0
_00135_DS_:
;	.line	119; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\FILE_IIC.C	while(RUN_EN);
	JBTC	_SSICON1bits,7
	JMP	_00135_DS_
;	.line	120; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\FILE_IIC.C	PORT7_0 = 0;
	BTC	_PORT7bits,0
;	.line	121; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\FILE_IIC.C	RX_DAT1 = SSIBUF;
	MOV	A,_SSIBUF
	MOV	_RX_DAT1,A
;	.line	123; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\FILE_IIC.C	AA = 1;						//ACK-写在RUN之前
	BTS	_SSICON1bits,1
;	.line	124; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\FILE_IIC.C	RUN_EN = 1;	
	BTS	_SSICON1bits,7
;	.line	125; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\FILE_IIC.C	PORT7_0 = 1;
	BTS	_PORT7bits,0
_00138_DS_:
;	.line	126; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\FILE_IIC.C	while(RUN_EN);
	JBTC	_SSICON1bits,7
	JMP	_00138_DS_
;	.line	127; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\FILE_IIC.C	PORT7_0 = 0;
	BTC	_PORT7bits,0
;	.line	128; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\FILE_IIC.C	RX_DAT2 = SSIBUF;
	MOV	A,_SSIBUF
	MOV	_RX_DAT2,A
;	.line	129; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\FILE_IIC.C	SSIBUF = 0;
	CLR	_SSIBUF
;	.line	131; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\FILE_IIC.C	AA = 0;						//NACK-写在RUN之前
	BTC	_SSICON1bits,1
;	.line	132; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\FILE_IIC.C	SSICON1 |= 0xa0;			//bit7:RUN_EN开始发送
	MOV	A,@0xa0
	OR	_SSICON1,A
;	.line	134; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\FILE_IIC.C	PORT7_0 = 1;
	BTS	_PORT7bits,0
_00141_DS_:
;	.line	135; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\FILE_IIC.C	while(RUN_EN);
	JBTC	_SSICON1bits,7
	JMP	_00141_DS_
;	.line	136; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\FILE_IIC.C	PORT7_0 = 0;
	BTC	_PORT7bits,0
;	.line	137; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\FILE_IIC.C	RX_DAT3 = SSIBUF;
	MOV	A,_SSIBUF
	MOV	_RX_DAT3,A
;	.line	139; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\FILE_IIC.C	STOP_EN = 0;				//手动清停止信号
	BTC	_SSICON1bits,5
;	.line	140; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\FILE_IIC.C	SSIBUF = 0;
	CLR	_SSIBUF
;	.line	141; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\FILE_IIC.C	}
	RET	
; exit point of _IIC_Read

;***
;  pBlock Stats: dbName = C
;***
;has an exit
;7 compiler assigned registers:
;   r0x1009
;   STK00
;   r0x100A
;   STK01
;   r0x100B
;   STK02
;   r0x100C
;; Starting pCode block
S_FILE_IIC__I2C_Write	code
_I2C_Write:	;Function start
; 2 exit points
;	.line	34; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\FILE_IIC.C	void I2C_Write(unsigned char reg_add,unsigned char reg_dat1,unsigned char reg_dat2,unsigned char reg_dat3)
	MOV	r0x1009,A
	MOV	A,STK00
	MOV	r0x100A,A
	MOV	A,STK01
	MOV	r0x100B,A
	MOV	A,STK02
	MOV	r0x100C,A
;	.line	36; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\FILE_IIC.C	SSIBUF = 0;					//清数据
	CLR	_SSIBUF
;	.line	37; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\FILE_IIC.C	I2CADDR = 0xA0;  			//从机地址+写（0）
	MOV	A,@0xa0
	MOV	_I2CADDR,A
;	.line	38; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\FILE_IIC.C	NOP();
	nop	
;	.line	39; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\FILE_IIC.C	NOP();
	nop	
;	.line	40; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\FILE_IIC.C	NOP(); 
	nop	
;	.line	41; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\FILE_IIC.C	SSICON1 |= 0xc0;			//bit7:RUN_EN开始发送
	MOV	A,@0xc0
	OR	_SSICON1,A
;	.line	43; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\FILE_IIC.C	PORT7_0 = 1;
	BTS	_PORT7bits,0
_00109_DS_:
;	.line	45; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\FILE_IIC.C	while(RUN_EN);
	JBTC	_SSICON1bits,7
	JMP	_00109_DS_
;	.line	46; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\FILE_IIC.C	PORT7_0 = 0;	
	BTC	_PORT7bits,0
;	.line	47; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\FILE_IIC.C	START_EN = 0;				//手动清除起始信号
	BTC	_SSICON1bits,6
;	.line	49; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\FILE_IIC.C	SSIBUF = reg_add;  			//写要写的寄存器
	MOV	A,r0x1009
	MOV	_SSIBUF,A
;	.line	50; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\FILE_IIC.C	RUN_EN = 1;
	BTS	_SSICON1bits,7
;	.line	51; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\FILE_IIC.C	PORT7_0 = 1;
	BTS	_PORT7bits,0
_00112_DS_:
;	.line	53; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\FILE_IIC.C	while(RUN_EN);
	JBTC	_SSICON1bits,7
	JMP	_00112_DS_
;	.line	54; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\FILE_IIC.C	PORT7_0 = 0;
	BTC	_PORT7bits,0
;	.line	56; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\FILE_IIC.C	SSIBUF = reg_dat1;  		//写数据
	MOV	A,r0x100A
	MOV	_SSIBUF,A
;	.line	57; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\FILE_IIC.C	RUN_EN = 1;
	BTS	_SSICON1bits,7
;	.line	58; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\FILE_IIC.C	PORT7_0 = 1;
	BTS	_PORT7bits,0
_00115_DS_:
;	.line	60; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\FILE_IIC.C	while(RUN_EN);
	JBTC	_SSICON1bits,7
	JMP	_00115_DS_
;	.line	61; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\FILE_IIC.C	PORT7_0 = 0;
	BTC	_PORT7bits,0
;	.line	63; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\FILE_IIC.C	SSIBUF = reg_dat2;  		//写数据
	MOV	A,r0x100B
	MOV	_SSIBUF,A
;	.line	64; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\FILE_IIC.C	RUN_EN = 1;
	BTS	_SSICON1bits,7
;	.line	65; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\FILE_IIC.C	PORT7_0 = 1;
	BTS	_PORT7bits,0
_00118_DS_:
;	.line	67; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\FILE_IIC.C	while(RUN_EN);
	JBTC	_SSICON1bits,7
	JMP	_00118_DS_
;	.line	68; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\FILE_IIC.C	PORT7_0 = 0;
	BTC	_PORT7bits,0
;	.line	70; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\FILE_IIC.C	SSIBUF = reg_dat3;  		//写数据
	MOV	A,r0x100C
	MOV	_SSIBUF,A
;	.line	71; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\FILE_IIC.C	SSICON1 |= 0xa0;			//bit7:RUN_EN开始发送
	MOV	A,@0xa0
	OR	_SSICON1,A
;	.line	73; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\FILE_IIC.C	PORT7_0 = 1;
	BTS	_PORT7bits,0
_00121_DS_:
;	.line	75; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\FILE_IIC.C	while(RUN_EN);
	JBTC	_SSICON1bits,7
	JMP	_00121_DS_
;	.line	76; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\FILE_IIC.C	PORT7_0 = 0;
	BTC	_PORT7bits,0
;	.line	78; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\FILE_IIC.C	STOP_EN = 0;				//手动清停止信号			
	BTC	_SSICON1bits,5
;	.line	79; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\FILE_IIC.C	}
	RET	
; exit point of _I2C_Write

;***
;  pBlock Stats: dbName = C
;***
;has an exit
;; Starting pCode block
S_FILE_IIC__I2C_Init	code
_I2C_Init:	;Function start
; 2 exit points
;	.line	13; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\FILE_IIC.C	SSICON0 = 0xce;  		//bit7:SSIEN-三合一模块使能
	MOV	A,@0xce
	MOV	_SSICON0,A
;	.line	17; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\FILE_IIC.C	SSICON1 = 0x1c;  		//bit7:RUN-发送开始（UART自动）
	MOV	A,@0x1c
	MOV	_SSICON1,A
;	.line	28; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\FILE_IIC.C	SSISR0 = 0x00;			//
	CLR	_SSISR0
;	.line	29; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\FILE_IIC.C	SSISR1 = 0x00;			//	
	CLR	_SSISR1
;	.line	30; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\FILE_IIC.C	}
	RET	
; exit point of _I2C_Init


;	code size estimation:
;	  139+    0 =   139 instructions (  278 byte)

	end
