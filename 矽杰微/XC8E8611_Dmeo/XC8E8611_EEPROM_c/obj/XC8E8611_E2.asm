;--------------------------------------------------------
; File Created by SLCC : free open source ANSI-C Compiler
; Version 3.6.0 #Jan 29 2024 (MSVC)
;--------------------------------------------------------
; SL port for the RISC core
;--------------------------------------------------------
;	.file	"F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\XC8E8611_E2.C"
	list	p=XC8P8610
	radix dec
	include "XC8P8610.inc"
;--------------------------------------------------------
; external declarations
;--------------------------------------------------------
	extern	_i2c_start
	extern	_i2c_stop
	extern	_i2c_ack
	extern	_file_i2c_write8bit
	extern	_file_i2c_read8bit
	extern	_file_delayUs
	extern	_delayUs
	extern	_delayMs
	extern	_file_write24C02
	extern	_file_read24C02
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
	extern	_PORT6bits
	extern	_P6CONbits
	extern	_P6PHbits
	extern	_P6PDbits
	extern	_P6HSWDbits
	extern	_P6IWEbits
	extern	_P6ADEbits
	extern	_ADATLbits
	extern	_ADISbits
	extern	_ADCON0bits
	extern	_ADCON1bits
	extern	_WDTCONbits
	extern	_TC1CONbits
	extern	_TC1PRDLbits
	extern	_PWM1DTLbits
	extern	_PWM2DTLbits
	extern	_PWM3DTLbits
	extern	_TC1PRDTHbits
	extern	_PWM23DTHbits
	extern	_WDTCHbits
	extern	_WDTCLbits
	extern	_PWMISbits
	extern	_INTEbits
	extern	_INTFbits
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
	extern	_PORT6
	extern	_P6CON
	extern	_P6PH
	extern	_P6PD
	extern	_P6HSWD
	extern	_P6IWE
	extern	_P6ADE
	extern	_ADATL
	extern	_ADIS
	extern	_ADCON0
	extern	_ADCON1
	extern	_WDTCON
	extern	_TC1CON
	extern	_TC1PRDL
	extern	_PWM1DTL
	extern	_PWM2DTL
	extern	_PWM3DTL
	extern	_TC1PRDTH
	extern	_PWM23DTH
	extern	_WDTCH
	extern	_WDTCL
	extern	_PWMIS
	extern	_INTE
	extern	_INTF
	extern	_IAR
;--------------------------------------------------------
; global declarations
;--------------------------------------------------------
	global	_int_isr
	global	_file_ClrRam
	global	_file_init
	global	_File_UART_TX
	global	_delay
	global	_main
	global	_reg_temp1
	global	_reg_temp2
	global	_reg_temp3
	global	_R_UART_TX_BUF
	global	_R_UART_TX_CNT
	global	_R_UART_TX_DELAY
	global	_A_BUFF
	global	_R3_BUFF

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
UD_XC8E8611_E2_0	udata
_reg_temp1	res	1

UD_XC8E8611_E2_1	udata
_reg_temp2	res	1

UD_XC8E8611_E2_2	udata
_reg_temp3	res	1

UD_XC8E8611_E2_3	udata
_R_UART_TX_BUF	res	1

UD_XC8E8611_E2_4	udata
_R_UART_TX_CNT	res	1

UD_XC8E8611_E2_5	udata
_R_UART_TX_DELAY	res	1

;--------------------------------------------------------
; absolute symbol definitions
;--------------------------------------------------------
UD_abs_XC8E8611_E2_0	udata_ovr	0x0000
_A_BUFF
	res	1
UD_abs_XC8E8611_E2_1	udata_ovr	0x0001
_R3_BUFF
	res	1
;--------------------------------------------------------
; compiler-defined variables
;--------------------------------------------------------
;--------------------------------------------------------
; initialized data
;--------------------------------------------------------

;@Allocation info for local variables in function 'int_isr'
;@int_isr i2c_start                 Allocated to registers ;size:2
;@int_isr i2c_stop                  Allocated to registers ;size:2
;@int_isr i2c_ack                   Allocated to registers ;size:2
;@int_isr file_i2c_write8bit        Allocated to registers ;size:2
;@int_isr file_i2c_read8bit         Allocated to registers ;size:2
;@int_isr file_delayUs              Allocated to registers ;size:2
;@int_isr delayUs                   Allocated to registers ;size:2
;@int_isr delayMs                   Allocated to registers ;size:2
;@int_isr file_write24C02           Allocated to registers ;size:2
;@int_isr file_read24C02            Allocated to registers ;size:2
;@int_isr int_isr                   Allocated to registers ;size:2
;@int_isr RSRbits                   Allocated to registers ;size:1
;@int_isr PCHbits                   Allocated to registers ;size:1
;@int_isr PCLbits                   Allocated to registers ;size:1
;@int_isr STATUSbits                Allocated to registers ;size:1
;@int_isr TC0CONbits                Allocated to registers ;size:1
;@int_isr TC0Cbits                  Allocated to registers ;size:1
;@int_isr TBRDHbits                 Allocated to registers ;size:1
;@int_isr TBRDLbits                 Allocated to registers ;size:1
;@int_isr CPUCONbits                Allocated to registers ;size:1
;@int_isr IHRCCALbits               Allocated to registers ;size:1
;@int_isr PORT6bits                 Allocated to registers ;size:1
;@int_isr P6CONbits                 Allocated to registers ;size:1
;@int_isr P6PHbits                  Allocated to registers ;size:1
;@int_isr P6PDbits                  Allocated to registers ;size:1
;@int_isr P6HSWDbits                Allocated to registers ;size:1
;@int_isr P6IWEbits                 Allocated to registers ;size:1
;@int_isr P6ADEbits                 Allocated to registers ;size:1
;@int_isr ADATLbits                 Allocated to registers ;size:1
;@int_isr ADISbits                  Allocated to registers ;size:1
;@int_isr ADCON0bits                Allocated to registers ;size:1
;@int_isr ADCON1bits                Allocated to registers ;size:1
;@int_isr WDTCONbits                Allocated to registers ;size:1
;@int_isr TC1CONbits                Allocated to registers ;size:1
;@int_isr TC1PRDLbits               Allocated to registers ;size:1
;@int_isr PWM1DTLbits               Allocated to registers ;size:1
;@int_isr PWM2DTLbits               Allocated to registers ;size:1
;@int_isr PWM3DTLbits               Allocated to registers ;size:1
;@int_isr TC1PRDTHbits              Allocated to registers ;size:1
;@int_isr PWM23DTHbits              Allocated to registers ;size:1
;@int_isr WDTCHbits                 Allocated to registers ;size:1
;@int_isr WDTCLbits                 Allocated to registers ;size:1
;@int_isr PWMISbits                 Allocated to registers ;size:1
;@int_isr INTEbits                  Allocated to registers ;size:1
;@int_isr INTFbits                  Allocated to registers ;size:1
;@int_isr IARbits                   Allocated to registers ;size:1
;@int_isr reg_temp1                 Allocated to registers ;size:1
;@int_isr reg_temp2                 Allocated to registers ;size:1
;@int_isr reg_temp3                 Allocated to registers ;size:1
;@int_isr R_UART_TX_BUF             Allocated to registers ;size:1
;@int_isr R_UART_TX_CNT             Allocated to registers ;size:1
;@int_isr R_UART_TX_DELAY           Allocated to registers ;size:1
;@int_isr A_BUFF                    Allocated to registers ;size:1
;@int_isr R3_BUFF                   Allocated to registers ;size:1
;@int_isr RSR                       Allocated to registers ;size:1
;@int_isr PCH                       Allocated to registers ;size:1
;@int_isr PCL                       Allocated to registers ;size:1
;@int_isr STATUS                    Allocated to registers ;size:1
;@int_isr TC0CON                    Allocated to registers ;size:1
;@int_isr TC0C                      Allocated to registers ;size:1
;@int_isr TBRDH                     Allocated to registers ;size:1
;@int_isr TBRDL                     Allocated to registers ;size:1
;@int_isr CPUCON                    Allocated to registers ;size:1
;@int_isr IHRCCAL                   Allocated to registers ;size:1
;@int_isr PORT6                     Allocated to registers ;size:1
;@int_isr P6CON                     Allocated to registers ;size:1
;@int_isr P6PH                      Allocated to registers ;size:1
;@int_isr P6PD                      Allocated to registers ;size:1
;@int_isr P6HSWD                    Allocated to registers ;size:1
;@int_isr P6IWE                     Allocated to registers ;size:1
;@int_isr P6ADE                     Allocated to registers ;size:1
;@int_isr ADATL                     Allocated to registers ;size:1
;@int_isr ADIS                      Allocated to registers ;size:1
;@int_isr ADCON0                    Allocated to registers ;size:1
;@int_isr ADCON1                    Allocated to registers ;size:1
;@int_isr WDTCON                    Allocated to registers ;size:1
;@int_isr TC1CON                    Allocated to registers ;size:1
;@int_isr TC1PRDL                   Allocated to registers ;size:1
;@int_isr PWM1DTL                   Allocated to registers ;size:1
;@int_isr PWM2DTL                   Allocated to registers ;size:1
;@int_isr PWM3DTL                   Allocated to registers ;size:1
;@int_isr TC1PRDTH                  Allocated to registers ;size:1
;@int_isr PWM23DTH                  Allocated to registers ;size:1
;@int_isr WDTCH                     Allocated to registers ;size:1
;@int_isr WDTCL                     Allocated to registers ;size:1
;@int_isr PWMIS                     Allocated to registers ;size:1
;@int_isr INTE                      Allocated to registers ;size:1
;@int_isr INTF                      Allocated to registers ;size:1
;@int_isr IAR                       Allocated to registers ;size:1
;@end Allocation info for local variables in function 'int_isr';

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
code_XC8E8611_E2	code
;***
;  pBlock Stats: dbName = M
;***
;has an exit
;functions called:
;   _file_ClrRam
;   _file_init
;   _file_read24C02
;   _file_write24C02
;   _file_read24C02
;   _File_UART_TX
;   _File_UART_TX
;   _File_UART_TX
;   _File_UART_TX
;   _File_UART_TX
;   _file_ClrRam
;   _file_init
;   _file_read24C02
;   _file_write24C02
;   _file_read24C02
;   _File_UART_TX
;   _File_UART_TX
;   _File_UART_TX
;   _File_UART_TX
;   _File_UART_TX
;; Starting pCode block
S_XC8E8611_E2__main	code
_main:	;Function start
; 2 exit points
;	.line	148; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\XC8E8611_E2.C	file_ClrRam();			//清寄存器
	CALL	_file_ClrRam
;	.line	149; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\XC8E8611_E2.C	file_init();			//初始化
	CALL	_file_init
_00136_DS_:
;	.line	153; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\XC8E8611_E2.C	CWDT();				//清看门狗
	cwdt	
;	.line	154; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\XC8E8611_E2.C	DI();				//24c02读写调用
	di	
;	.line	155; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\XC8E8611_E2.C	file_read24C02();	//读24c02
	CALL	_file_read24C02
;	.line	156; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\XC8E8611_E2.C	NOP();
	nop	
;	.line	157; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\XC8E8611_E2.C	NOP();
	nop	
;	.line	158; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\XC8E8611_E2.C	NOP();
	nop	
;	.line	159; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\XC8E8611_E2.C	file_write24C02();	//写24c02
	CALL	_file_write24C02
;	.line	160; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\XC8E8611_E2.C	NOP();
	nop	
;	.line	161; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\XC8E8611_E2.C	NOP();
	nop	
;	.line	162; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\XC8E8611_E2.C	NOP();
	nop	
;	.line	163; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\XC8E8611_E2.C	file_read24C02();	//读24c02
	CALL	_file_read24C02
;	.line	164; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\XC8E8611_E2.C	NOP();
	nop	
;	.line	165; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\XC8E8611_E2.C	NOP();
	nop	
;	.line	166; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\XC8E8611_E2.C	NOP();
	nop	
;	.line	167; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\XC8E8611_E2.C	PORT6_1 = 1;
	BTS	_PORT6bits,1
;	.line	169; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\XC8E8611_E2.C	R_UART_TX_BUF = 0x11;
	MOV	A,@0x11
	MOV	_R_UART_TX_BUF,A
;	.line	170; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\XC8E8611_E2.C	File_UART_TX();
	CALL	_File_UART_TX
;	.line	171; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\XC8E8611_E2.C	R_UART_TX_BUF = reg_temp1;
	MOV	A,_reg_temp1
	MOV	_R_UART_TX_BUF,A
;	.line	172; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\XC8E8611_E2.C	File_UART_TX();	
	CALL	_File_UART_TX
;	.line	173; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\XC8E8611_E2.C	R_UART_TX_BUF = reg_temp2;
	MOV	A,_reg_temp2
	MOV	_R_UART_TX_BUF,A
;	.line	174; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\XC8E8611_E2.C	File_UART_TX();	
	CALL	_File_UART_TX
;	.line	175; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\XC8E8611_E2.C	R_UART_TX_BUF = reg_temp3;
	MOV	A,_reg_temp3
	MOV	_R_UART_TX_BUF,A
;	.line	176; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\XC8E8611_E2.C	File_UART_TX();	
	CALL	_File_UART_TX
;	.line	177; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\XC8E8611_E2.C	R_UART_TX_BUF = 0x55;
	MOV	A,@0x55
	MOV	_R_UART_TX_BUF,A
;	.line	178; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\XC8E8611_E2.C	File_UART_TX();	
	CALL	_File_UART_TX
;	.line	180; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\XC8E8611_E2.C	if((reg_temp1 == 0xab)&&(reg_temp2 == 0xcd)&&(reg_temp3 == 0xef))
	MOV	A,_reg_temp1
	XOR	A,@0xab
	JBTS	STATUS,2
	JMP	_00131_DS_
	MOV	A,_reg_temp2
	XOR	A,@0xcd
	JBTS	STATUS,2
	JMP	_00131_DS_
	MOV	A,_reg_temp3
	XOR	A,@0xef
	JBTS	STATUS,2
	JMP	_00131_DS_
;	.line	182; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\XC8E8611_E2.C	PORT6_0 = 1;	//P60点亮
	BTS	_PORT6bits,0
;	.line	183; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\XC8E8611_E2.C	reg_temp1 = 0;
	CLR	_reg_temp1
;	.line	184; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\XC8E8611_E2.C	reg_temp2 = 0;
	CLR	_reg_temp2
;	.line	185; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\XC8E8611_E2.C	reg_temp3 = 0;
	CLR	_reg_temp3
	JMP	_00136_DS_
_00131_DS_:
;	.line	187; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\XC8E8611_E2.C	else PORT6_0 = 0;
	BTC	_PORT6bits,0
	JMP	_00136_DS_
;	.line	189; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\XC8E8611_E2.C	}
	RET	
; exit point of _main

;***
;  pBlock Stats: dbName = C
;***
;has an exit
;; Starting pCode block
S_XC8E8611_E2__delay	code
_delay:	;Function start
; 2 exit points
;	.line	140; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\XC8E8611_E2.C	__endasm;
	;
File_Delay_26us:
	mov	a,@12
	mov	_R_UART_TX_DELAY,a
	jmp	Delay_26us_1
Delay_26us_1:
	dj	_R_UART_TX_DELAY
	jmp	Delay_26us_1
	ret
;	.line	141; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\XC8E8611_E2.C	}
	RET	
; exit point of _delay

;***
;  pBlock Stats: dbName = C
;***
;has an exit
;; Starting pCode block
S_XC8E8611_E2__File_UART_TX	code
_File_UART_TX:	;Function start
; 2 exit points
;	.line	123; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\XC8E8611_E2.C	__endasm;
	;
	nop
	btc	P6CON,5
	mov	_R_UART_TX_BUF,a
	mov	a,@8
	mov	_R_UART_TX_CNT,a
Start:
	btc	PORT6,5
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
	bts	PORT6,5
	jmp	Send_Dly
Send_0:
	btc	PORT6,5
	jmp	Send_Dly
Send_Dly:
	call	File_Delay_26us
	dj	_R_UART_TX_CNT
	jmp	Uart_TxData
Stop:
	bts	PORT6,5
	call	File_Delay_26us
	call	File_Delay_26us
	nop
	ret
;	.line	124; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\XC8E8611_E2.C	}
	RET	
; exit point of _File_UART_TX

;***
;  pBlock Stats: dbName = C
;***
;has an exit
;; Starting pCode block
S_XC8E8611_E2__file_init	code
_file_init:	;Function start
; 2 exit points
;	.line	65; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\XC8E8611_E2.C	WDTCON = 0x00;					//bit6:5，P63功能控制位,00:普通IO口，bit7，看门狗使能位，1使能
	CLR	_WDTCON
;	.line	66; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\XC8E8611_E2.C	TC0C = data_tc0;				//1/2 * 8 * (256-6) = 1000us	公式：1/IRC频率 * 预分频 *（256-初值）
	MOV	A,@0x06
	MOV	_TC0C,A
;	.line	67; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\XC8E8611_E2.C	TC0CON = data_contw;
	MOV	A,@0x8a
	MOV	_TC0CON,A
;	.line	68; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\XC8E8611_E2.C	PORT6 = 0;						//P6口输出低
	CLR	_PORT6
;	.line	69; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\XC8E8611_E2.C	P6CON = 0x00;					//P6口设为输出,1输入
	CLR	_P6CON
;	.line	70; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\XC8E8611_E2.C	P6HSWD = 0x00;					//强弱驱动禁止
	CLR	_P6HSWD
;	.line	76; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\XC8E8611_E2.C	P6PD = 0xff;					//下拉寄存器，0使能，bit0~bit7对应P60~P67
	MOV	A,@0xff
	MOV	_P6PD,A
;	.line	77; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\XC8E8611_E2.C	P6PH = 0xef;					//上拉寄存器，0使能，bit0~bit7对应P60~P67 SDA-P64上拉
	MOV	A,@0xef
	MOV	_P6PH,A
;	.line	78; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\XC8E8611_E2.C	INTE = 0x03;					//bit0对应TCC中断，bit1对应tc1/pwm中断			
	MOV	A,@0x03
	MOV	_INTE,A
;	.line	79; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\XC8E8611_E2.C	INTF = 0x00;					//中断标志寄存器		
	CLR	_INTF
;	.line	80; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\XC8E8611_E2.C	}
	RET	
; exit point of _file_init

;***
;  pBlock Stats: dbName = C
;***
;has an exit
;; Starting pCode block
S_XC8E8611_E2__file_ClrRam	code
_file_ClrRam:	;Function start
; 2 exit points
;	.line	55; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\XC8E8611_E2.C	for(RSR = 0x80;RSR < 0xff;RSR++)//RAM清零 高位默认只读为1
	MOV	A,@0x80
	MOV	_RSR,A
_00113_DS_:
	MOV	A,@0xff
	SUB	A,_RSR
	JBTC	STATUS,0
	JMP	_00111_DS_
;	.line	56; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\XC8E8611_E2.C	{IAR = 0;}
	CLR	_IAR
;	.line	55; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\XC8E8611_E2.C	for(RSR = 0x80;RSR < 0xff;RSR++)//RAM清零 高位默认只读为1
	INC	_RSR
	JMP	_00113_DS_
_00111_DS_:
;	.line	57; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\XC8E8611_E2.C	IAR = 0;		
	CLR	_IAR
;	.line	58; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\XC8E8611_E2.C	}
	RET	
; exit point of _file_ClrRam

;***
;  pBlock Stats: dbName = C
;***
;has an exit
;; Starting pCode block
S_XC8E8611_E2__int_isr	code
_int_isr:	;Function start
; 2 exit points
;	.line	35; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\XC8E8611_E2.C	__asm__("org 0x08");			//中断入口地址
	org	0x08
;	.line	36; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\XC8E8611_E2.C	PUSH(_A_BUFF,_R3_BUFF);			//中断入栈保护
	mov	_A_BUFF,a
	swap	_A_BUFF
	swapa	STATUS
	mov	_R3_BUFF,a
;	.line	39; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\XC8E8611_E2.C	if(TC0IF)						//判断TC0IF是否为1
	JBTS	_INTFbits,0
	JMP	_00106_DS_
;	.line	41; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\XC8E8611_E2.C	TC0C = data_tc0;			//1/2 * 8 * (256-6) = 1000us	公式：1/IRC频率 * 预分频 * （256-初值）
	MOV	A,@0x06
	MOV	_TC0C,A
;	.line	42; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\XC8E8611_E2.C	INTF  = 0xfe;				//清TC0中断标志位
	MOV	A,@0xfe
	MOV	_INTF,A
_00106_DS_:
;	.line	45; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\XC8E8611_E2.C	POP(_A_BUFF,_R3_BUFF);			//中断出栈保护恢复
	swapa	_R3_BUFF
	mov	STATUS,a
	swapa	_A_BUFF
;	.line	46; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\XC8E8611_E2.C	EI();							//如果用2个及以上中断，注意堆栈层级
	ei	
;	.line	48; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\XC8E8611_E2.C	}
	RET	
; exit point of _int_isr


;	code size estimation:
;	   77+    0 =    77 instructions (  154 byte)

	end
