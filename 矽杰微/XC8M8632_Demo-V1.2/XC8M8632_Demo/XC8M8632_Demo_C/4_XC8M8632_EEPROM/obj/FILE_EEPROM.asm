;--------------------------------------------------------
; File Created by SLCC : free open source ANSI-C Compiler
; Version 3.6.0 #Feb  6 2025 (MSVC)
;--------------------------------------------------------
; SL port for the RISC core
;--------------------------------------------------------
;	.file	"F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\4_XC8M8632_EEPROM\FILE_EEPROM.C"
	list	p=XC8M8632
	radix dec
	include "XC8M8632.inc"
;--------------------------------------------------------
; external declarations
;--------------------------------------------------------
	extern	_file_clrRam
	extern	_file_init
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
	global	_EEPROM_READ_BYTE
	global	_EEPROM_WRITE_BYTE
	global	_E2PDAT_READH
	global	_E2PDAT_READL
	global	_reg_EEPDATH
	global	_reg_EEPDATL
	global	_reg_EEPADR
	global	_reg_delay_count
	global	_E2PDAT_READ
	global	_flag_mode
	global	_flag_key

;--------------------------------------------------------
; global definitions
;--------------------------------------------------------
UD_FILE_EEPROM_0	udata
_E2PDAT_READH	res	1

UD_FILE_EEPROM_1	udata
_E2PDAT_READL	res	1

UD_FILE_EEPROM_2	udata
_reg_EEPDATH	res	1

UD_FILE_EEPROM_3	udata
_reg_EEPDATL	res	1

UD_FILE_EEPROM_4	udata
_reg_EEPADR	res	1

UD_FILE_EEPROM_5	udata
_reg_delay_count	res	1

UD_FILE_EEPROM_6	udata
_E2PDAT_READ	res	2

UD_FILE_EEPROM_7	udata
_flag_mode	res	1

UD_FILE_EEPROM_8	udata
_flag_key	res	1

;--------------------------------------------------------
; absolute symbol definitions
;--------------------------------------------------------
;--------------------------------------------------------
; compiler-defined variables
;--------------------------------------------------------
UDL_FILE_EEPROM_0	udata
r0x1001	res	1
r0x1002	res	1
r0x1003	res	1
;--------------------------------------------------------
; initialized data
;--------------------------------------------------------

;@Allocation info for local variables in function 'EEPROM_WRITE_BYTE'
;@EEPROM_WRITE_BYTE file_clrRam               Allocated to registers ;size:2
;@EEPROM_WRITE_BYTE file_init                 Allocated to registers ;size:2
;@EEPROM_WRITE_BYTE EEPROM_READ_BYTE          Allocated to registers ;size:2
;@EEPROM_WRITE_BYTE RSRbits                   Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE PCHbits                   Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE PCLbits                   Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE STATUSbits                Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE TC0CONbits                Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE TC0Cbits                  Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE TBRDHbits                 Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE TBRDLbits                 Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE CPUCONbits                Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE IHRCCALbits               Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE PORT5bits                 Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE PORT6bits                 Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE P5CONbits                 Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE P6CONbits                 Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE P5PHbits                  Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE P6PHbits                  Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE P5PDbits                  Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE P6PDbits                  Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE P5IWEbits                 Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE P6IWEbits                 Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE P5AEbits                  Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE P6AEbits                  Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE ADATHbits                 Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE ADATLbits                 Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE ADCON0bits                Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE ADCON1bits                Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE TPREbits                  Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE EXINTCONbits              Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE WDTCONbits                Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE TC1CONbits                Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE TC1PRDLbits               Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE PWM1DTLbits               Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE PWM2DTLbits               Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE PWM3DTLbits               Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE TC1PRDTHbits              Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE PWM21DTHbits              Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE PWMCON1bits               Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE TC2CONbits                Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE TC2PRDLbits               Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE PWM4DTLbits               Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE PWM5DTLbits               Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE PWM6DTLbits               Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE TC2PRDTHbits              Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE PWM54DTHbits              Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE PWMCON2bits               Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE LEDRAM0bits               Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE LEDRAM1bits               Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE LEDRAM2bits               Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE LEDRAM3bits               Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE LEDRAM4bits               Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE LEDRAM5bits               Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE LEDCONbits                Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE LEDDTbits                 Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE CMPCON0bits               Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE CMPCON1bits               Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE E2PCONbits                Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE E2PDATLbits               Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE E2PDATHbits               Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE INTE0bits                 Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE INTE1bits                 Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE INTF0bits                 Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE INTF1bits                 Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE IARbits                   Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE E2PDAT_READH              Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE E2PDAT_READL              Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE reg_EEPDATH               Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE reg_EEPDATL               Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE reg_EEPADR                Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE reg_delay_count           Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE E2PDAT_READ               Allocated to registers ;size:2
;@EEPROM_WRITE_BYTE flag_mode                 Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE flag_key                  Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE reg_EEPADR                Allocated to registers r0x1003 ;size:1
;@EEPROM_WRITE_BYTE reg_EEPDATL               Allocated to registers r0x1002 ;size:1
;@EEPROM_WRITE_BYTE reg_EEPDATH               Allocated to registers r0x1001 ;size:1
;@EEPROM_WRITE_BYTE RSR                       Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE PCH                       Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE PCL                       Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE STATUS                    Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE TC0CON                    Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE TC0C                      Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE TBRDH                     Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE TBRDL                     Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE CPUCON                    Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE IHRCCAL                   Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE PORT5                     Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE PORT6                     Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE P5CON                     Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE P6CON                     Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE P5PH                      Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE P6PH                      Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE P5PD                      Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE P6PD                      Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE P5IWE                     Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE P6IWE                     Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE P5AE                      Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE P6AE                      Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE ADATH                     Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE ADATL                     Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE ADCON0                    Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE ADCON1                    Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE TPRE                      Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE EXINTCON                  Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE WDTCON                    Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE TC1CON                    Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE TC1PRDL                   Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE PWM1DTL                   Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE PWM2DTL                   Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE PWM3DTL                   Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE TC1PRDTH                  Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE PWM21DTH                  Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE PWMCON1                   Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE TC2CON                    Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE TC2PRDL                   Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE PWM4DTL                   Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE PWM5DTL                   Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE PWM6DTL                   Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE TC2PRDTH                  Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE PWM54DTH                  Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE PWMCON2                   Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE LEDRAM0                   Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE LEDRAM1                   Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE LEDRAM2                   Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE LEDRAM3                   Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE LEDRAM4                   Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE LEDRAM5                   Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE LEDCON                    Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE LEDDT                     Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE CMPCON0                   Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE CMPCON1                   Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE E2PCON                    Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE E2PDATL                   Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE E2PDATH                   Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE INTE0                     Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE INTE1                     Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE INTF0                     Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE INTF1                     Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE IAR                       Allocated to registers ;size:1
;@end Allocation info for local variables in function 'EEPROM_WRITE_BYTE';
;@Allocation info for local variables in function 'EEPROM_READ_BYTE'
;@EEPROM_READ_BYTE reg_EEPADR                Allocated to registers ;size:1
;@end Allocation info for local variables in function 'EEPROM_READ_BYTE';

;--------------------------------------------------------
; overlayable items in internal ram 
;--------------------------------------------------------
;	udata_ovr
;--------------------------------------------------------
; code
;--------------------------------------------------------
code_FILE_EEPROM	code
;***
;  pBlock Stats: dbName = C
;***
;has an exit
;; Starting pCode block
S_FILE_EEPROM__EEPROM_READ_BYTE	code
_EEPROM_READ_BYTE:	;Function start
; 2 exit points
;	.line	39; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\4_XC8M8632_EEPROM\FILE_EEPROM.C	void EEPROM_READ_BYTE(unsigned char reg_EEPADR)
	MOV	_TBRDL,A
;	.line	42; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\4_XC8M8632_EEPROM\FILE_EEPROM.C	E2PRDEN = 1;				//读使能
	BTS	_E2PCONbits,1
;	.line	43; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\4_XC8M8632_EEPROM\FILE_EEPROM.C	NOP();
	nop	
;	.line	44; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\4_XC8M8632_EEPROM\FILE_EEPROM.C	NOP();
	nop	
;	.line	45; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\4_XC8M8632_EEPROM\FILE_EEPROM.C	NOP();
	nop	
;	.line	46; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\4_XC8M8632_EEPROM\FILE_EEPROM.C	NOP();
	nop	
;	.line	47; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\4_XC8M8632_EEPROM\FILE_EEPROM.C	NOP();
	nop	
;	.line	48; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\4_XC8M8632_EEPROM\FILE_EEPROM.C	NOP();
	nop	
;	.line	52; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\4_XC8M8632_EEPROM\FILE_EEPROM.C	__endasm;
	TBRD	_E2PDAT_READH
	MOV	_E2PDAT_READL,a
	
;	.line	53; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\4_XC8M8632_EEPROM\FILE_EEPROM.C	E2PRDEN = 0;
	BTC	_E2PCONbits,1
;	.line	54; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\4_XC8M8632_EEPROM\FILE_EEPROM.C	}
	RET	
; exit point of _EEPROM_READ_BYTE

;***
;  pBlock Stats: dbName = C
;***
;has an exit
;5 compiler assigned registers:
;   r0x1001
;   STK00
;   r0x1002
;   STK01
;   r0x1003
;; Starting pCode block
S_FILE_EEPROM__EEPROM_WRITE_BYTE	code
_EEPROM_WRITE_BYTE:	;Function start
; 2 exit points
;	.line	16; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\4_XC8M8632_EEPROM\FILE_EEPROM.C	void EEPROM_WRITE_BYTE(unsigned char reg_EEPDATH,unsigned char reg_EEPDATL,unsigned char reg_EEPADR)
	MOV	r0x1001,A
	MOV	A,STK00
	MOV	r0x1002,A
	MOV	A,STK01
	MOV	r0x1003,A
;	.line	18; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\4_XC8M8632_EEPROM\FILE_EEPROM.C	E2PCON = 0x90;				//bit<7:4>:1001解锁EEPROM写操作
	MOV	A,@0x90
	MOV	_E2PCON,A
;	.line	20; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\4_XC8M8632_EEPROM\FILE_EEPROM.C	TBRDL = reg_EEPADR;			//写地址
	MOV	A,r0x1003
	MOV	_TBRDL,A
;	.line	21; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\4_XC8M8632_EEPROM\FILE_EEPROM.C	E2PDATL	= reg_EEPDATL;		//写数据
	MOV	A,r0x1002
	MOV	_E2PDATL,A
;	.line	22; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\4_XC8M8632_EEPROM\FILE_EEPROM.C	E2PDATH = reg_EEPDATH;
	MOV	A,r0x1001
	MOV	_E2PDATH,A
;	.line	23; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\4_XC8M8632_EEPROM\FILE_EEPROM.C	E2PWREN = 1;				//写使能
	BTS	_E2PCONbits,0
_00107_DS_:
;	.line	24; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\4_XC8M8632_EEPROM\FILE_EEPROM.C	while(E2PWREN)				//防止写超时
	JBTS	_E2PCONbits,0
	JMP	_00109_DS_
;	.line	26; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\4_XC8M8632_EEPROM\FILE_EEPROM.C	if(reg_delay_count++ >= 50) 
	MOV	A,_reg_delay_count
	MOV	r0x1001,A
	INC	_reg_delay_count
	MOV	A,@0x32
	SUB	A,r0x1001
	JBTS	STATUS,0
	JMP	_00107_DS_
;	.line	28; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\4_XC8M8632_EEPROM\FILE_EEPROM.C	reg_delay_count = 0;
	CLR	_reg_delay_count
;	.line	29; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\4_XC8M8632_EEPROM\FILE_EEPROM.C	io_e2_err = 1;
	BTS	_PORT5bits,1
_00109_DS_:
;	.line	33; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\4_XC8M8632_EEPROM\FILE_EEPROM.C	reg_delay_count = 0;
	CLR	_reg_delay_count
;	.line	35; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\4_XC8M8632_EEPROM\FILE_EEPROM.C	}
	RET	
; exit point of _EEPROM_WRITE_BYTE


;	code size estimation:
;	   31+    0 =    31 instructions (   62 byte)

	end
