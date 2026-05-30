;--------------------------------------------------------
; File Created by SLCC : free open source ANSI-C Compiler
; Version 3.6.0 #Jan 29 2024 (MSVC)
;--------------------------------------------------------
; SL port for the RISC core
;--------------------------------------------------------
;	.file	"F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C"
	list	p=XC8P8610
	radix dec
	include "XC8P8610.inc"
;--------------------------------------------------------
; external declarations
;--------------------------------------------------------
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
	extern	_reg_temp1
	extern	_reg_temp2
	extern	_reg_temp3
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
	global	_file_read24C02
	global	_file_write24C02
	global	_file_i2c_read8bit
	global	_file_i2c_write8bit
	global	_i2c_ack
	global	_i2c_stop
	global	_i2c_start
	global	_delayMs
	global	_delayUs
	global	_file_delayUs
	global	_i2c_Wait_ack
	global	_mnack
	global	_file_i2c_writeByte
	global	_file_i2c_readByte
	global	_reg_AckCnt
	global	_i2c_dataTemp
	global	_i2c_cnt
	global	_r_add
	global	_w24_data
	global	_data24
	global	_flag_mode8

;--------------------------------------------------------
; global definitions
;--------------------------------------------------------
UD_FILE_24C02_0	udata
_reg_AckCnt	res	1

UD_FILE_24C02_1	udata
_i2c_dataTemp	res	1

UD_FILE_24C02_2	udata
_i2c_cnt	res	1

UD_FILE_24C02_3	udata
_r_add	res	1

UD_FILE_24C02_4	udata
_w24_data	res	1

UD_FILE_24C02_5	udata
_data24	res	1

UD_FILE_24C02_6	udata
_flag_mode8	res	1

;--------------------------------------------------------
; absolute symbol definitions
;--------------------------------------------------------
;--------------------------------------------------------
; compiler-defined variables
;--------------------------------------------------------
UDL_FILE_24C02_0	udata
r0x100C	res	1
r0x100D	res	1
r0x100E	res	1
r0x100F	res	1
r0x1010	res	1
r0x1009	res	1
r0x100A	res	1
r0x100B	res	1
;--------------------------------------------------------
; initialized data
;--------------------------------------------------------

;@Allocation info for local variables in function 'file_delayUs'
;@file_delayUs i2c_start                 Allocated to registers ;size:2
;@file_delayUs i2c_stop                  Allocated to registers ;size:2
;@file_delayUs i2c_ack                   Allocated to registers ;size:2
;@file_delayUs file_i2c_write8bit        Allocated to registers ;size:2
;@file_delayUs file_i2c_read8bit         Allocated to registers ;size:2
;@file_delayUs delayUs                   Allocated to registers ;size:2
;@file_delayUs delayMs                   Allocated to registers ;size:2
;@file_delayUs file_write24C02           Allocated to registers ;size:2
;@file_delayUs file_read24C02            Allocated to registers ;size:2
;@file_delayUs RSRbits                   Allocated to registers ;size:1
;@file_delayUs PCHbits                   Allocated to registers ;size:1
;@file_delayUs PCLbits                   Allocated to registers ;size:1
;@file_delayUs STATUSbits                Allocated to registers ;size:1
;@file_delayUs TC0CONbits                Allocated to registers ;size:1
;@file_delayUs TC0Cbits                  Allocated to registers ;size:1
;@file_delayUs TBRDHbits                 Allocated to registers ;size:1
;@file_delayUs TBRDLbits                 Allocated to registers ;size:1
;@file_delayUs CPUCONbits                Allocated to registers ;size:1
;@file_delayUs IHRCCALbits               Allocated to registers ;size:1
;@file_delayUs PORT6bits                 Allocated to registers ;size:1
;@file_delayUs P6CONbits                 Allocated to registers ;size:1
;@file_delayUs P6PHbits                  Allocated to registers ;size:1
;@file_delayUs P6PDbits                  Allocated to registers ;size:1
;@file_delayUs P6HSWDbits                Allocated to registers ;size:1
;@file_delayUs P6IWEbits                 Allocated to registers ;size:1
;@file_delayUs P6ADEbits                 Allocated to registers ;size:1
;@file_delayUs ADATLbits                 Allocated to registers ;size:1
;@file_delayUs ADISbits                  Allocated to registers ;size:1
;@file_delayUs ADCON0bits                Allocated to registers ;size:1
;@file_delayUs ADCON1bits                Allocated to registers ;size:1
;@file_delayUs WDTCONbits                Allocated to registers ;size:1
;@file_delayUs TC1CONbits                Allocated to registers ;size:1
;@file_delayUs TC1PRDLbits               Allocated to registers ;size:1
;@file_delayUs PWM1DTLbits               Allocated to registers ;size:1
;@file_delayUs PWM2DTLbits               Allocated to registers ;size:1
;@file_delayUs PWM3DTLbits               Allocated to registers ;size:1
;@file_delayUs TC1PRDTHbits              Allocated to registers ;size:1
;@file_delayUs PWM23DTHbits              Allocated to registers ;size:1
;@file_delayUs WDTCHbits                 Allocated to registers ;size:1
;@file_delayUs WDTCLbits                 Allocated to registers ;size:1
;@file_delayUs PWMISbits                 Allocated to registers ;size:1
;@file_delayUs INTEbits                  Allocated to registers ;size:1
;@file_delayUs INTFbits                  Allocated to registers ;size:1
;@file_delayUs IARbits                   Allocated to registers ;size:1
;@file_delayUs reg_temp1                 Allocated to registers ;size:1
;@file_delayUs reg_temp2                 Allocated to registers ;size:1
;@file_delayUs reg_temp3                 Allocated to registers ;size:1
;@file_delayUs reg_AckCnt                Allocated to registers ;size:1
;@file_delayUs i2c_dataTemp              Allocated to registers ;size:1
;@file_delayUs i2c_cnt                   Allocated to registers ;size:1
;@file_delayUs r_add                     Allocated to registers ;size:1
;@file_delayUs w24_data                  Allocated to registers ;size:1
;@file_delayUs data24                    Allocated to registers ;size:1
;@file_delayUs flag_mode8                Allocated to registers ;size:1
;@file_delayUs RSR                       Allocated to registers ;size:1
;@file_delayUs PCH                       Allocated to registers ;size:1
;@file_delayUs PCL                       Allocated to registers ;size:1
;@file_delayUs STATUS                    Allocated to registers ;size:1
;@file_delayUs TC0CON                    Allocated to registers ;size:1
;@file_delayUs TC0C                      Allocated to registers ;size:1
;@file_delayUs TBRDH                     Allocated to registers ;size:1
;@file_delayUs TBRDL                     Allocated to registers ;size:1
;@file_delayUs CPUCON                    Allocated to registers ;size:1
;@file_delayUs IHRCCAL                   Allocated to registers ;size:1
;@file_delayUs PORT6                     Allocated to registers ;size:1
;@file_delayUs P6CON                     Allocated to registers ;size:1
;@file_delayUs P6PH                      Allocated to registers ;size:1
;@file_delayUs P6PD                      Allocated to registers ;size:1
;@file_delayUs P6HSWD                    Allocated to registers ;size:1
;@file_delayUs P6IWE                     Allocated to registers ;size:1
;@file_delayUs P6ADE                     Allocated to registers ;size:1
;@file_delayUs ADATL                     Allocated to registers ;size:1
;@file_delayUs ADIS                      Allocated to registers ;size:1
;@file_delayUs ADCON0                    Allocated to registers ;size:1
;@file_delayUs ADCON1                    Allocated to registers ;size:1
;@file_delayUs WDTCON                    Allocated to registers ;size:1
;@file_delayUs TC1CON                    Allocated to registers ;size:1
;@file_delayUs TC1PRDL                   Allocated to registers ;size:1
;@file_delayUs PWM1DTL                   Allocated to registers ;size:1
;@file_delayUs PWM2DTL                   Allocated to registers ;size:1
;@file_delayUs PWM3DTL                   Allocated to registers ;size:1
;@file_delayUs TC1PRDTH                  Allocated to registers ;size:1
;@file_delayUs PWM23DTH                  Allocated to registers ;size:1
;@file_delayUs WDTCH                     Allocated to registers ;size:1
;@file_delayUs WDTCL                     Allocated to registers ;size:1
;@file_delayUs PWMIS                     Allocated to registers ;size:1
;@file_delayUs INTE                      Allocated to registers ;size:1
;@file_delayUs INTF                      Allocated to registers ;size:1
;@file_delayUs IAR                       Allocated to registers ;size:1
;@end Allocation info for local variables in function 'file_delayUs';
;@Allocation info for local variables in function 'delayUs'
;@delayUs Time                      Allocated to registers r0x100C ;size:1
;@delayUs a                         Allocated to registers r0x100D ;size:1
;@end Allocation info for local variables in function 'delayUs';
;@Allocation info for local variables in function 'delayMs'
;@delayMs Time                      Allocated to registers r0x100E ;size:1
;@delayMs a                         Allocated to registers r0x100F ;size:1
;@delayMs b                         Allocated to registers r0x1010 ;size:1
;@end Allocation info for local variables in function 'delayMs';
;@Allocation info for local variables in function 'file_i2c_write8bit'
;@file_i2c_write8bit date_w24                  Allocated to registers r0x1009 ;size:1
;@end Allocation info for local variables in function 'file_i2c_write8bit';
;@Allocation info for local variables in function 'file_i2c_read8bit'
;@file_i2c_read8bit ack                       Allocated to registers r0x1009 ;size:1
;@end Allocation info for local variables in function 'file_i2c_read8bit';

;--------------------------------------------------------
; overlayable items in internal ram 
;--------------------------------------------------------
;	udata_ovr
;--------------------------------------------------------
; code
;--------------------------------------------------------
code_FILE_24C02	code
;***
;  pBlock Stats: dbName = C
;***
;has an exit
;functions called:
;   _file_i2c_readByte
;   _file_i2c_readByte
;   _file_i2c_readByte
;   _file_i2c_readByte
;   _file_i2c_readByte
;   _file_i2c_readByte
;; Starting pCode block
S_FILE_24C02__file_read24C02	code
_file_read24C02:	;Function start
; 2 exit points
;	.line	302; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	r_add = 0x20;
	MOV	A,@0x20
	MOV	_r_add,A
;	.line	303; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	file_i2c_readByte();
	CALL	_file_i2c_readByte
;	.line	304; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	reg_temp1=data24;
	MOV	A,_data24
	MOV	_reg_temp1,A
;	.line	305; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	r_add = 0x21;
	MOV	A,@0x21
	MOV	_r_add,A
;	.line	306; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	file_i2c_readByte();
	CALL	_file_i2c_readByte
;	.line	307; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	reg_temp2=data24;
	MOV	A,_data24
	MOV	_reg_temp2,A
;	.line	308; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	r_add = 0x22;
	MOV	A,@0x22
	MOV	_r_add,A
;	.line	309; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	file_i2c_readByte();
	CALL	_file_i2c_readByte
;	.line	310; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	reg_temp3=data24;
	MOV	A,_data24
	MOV	_reg_temp3,A
;	.line	311; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	}
	RET	
; exit point of _file_read24C02

;***
;  pBlock Stats: dbName = C
;***
;has an exit
;functions called:
;   _file_i2c_writeByte
;   _delayMs
;   _file_i2c_writeByte
;   _delayMs
;   _file_i2c_writeByte
;   _delayMs
;   _file_i2c_writeByte
;   _delayMs
;   _file_i2c_writeByte
;   _delayMs
;   _file_i2c_writeByte
;   _delayMs
;; Starting pCode block
S_FILE_24C02__file_write24C02	code
_file_write24C02:	;Function start
; 2 exit points
;	.line	279; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	r_add = 0x20;
	MOV	A,@0x20
	MOV	_r_add,A
;	.line	280; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	w24_data=0xab;
	MOV	A,@0xab
	MOV	_w24_data,A
;	.line	281; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	file_i2c_writeByte();
	CALL	_file_i2c_writeByte
;	.line	282; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	delayMs(10);
	MOV	A,@0x0a
	CALL	_delayMs
;	.line	284; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	r_add = 0x21;
	MOV	A,@0x21
	MOV	_r_add,A
;	.line	285; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	w24_data=0xcd;
	MOV	A,@0xcd
	MOV	_w24_data,A
;	.line	286; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	file_i2c_writeByte();
	CALL	_file_i2c_writeByte
;	.line	287; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	delayMs(10);
	MOV	A,@0x0a
	CALL	_delayMs
;	.line	289; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	r_add = 0x22; 
	MOV	A,@0x22
	MOV	_r_add,A
;	.line	290; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	w24_data=0xef;
	MOV	A,@0xef
	MOV	_w24_data,A
;	.line	291; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	file_i2c_writeByte();
	CALL	_file_i2c_writeByte
;	.line	292; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	delayMs(10);
	MOV	A,@0x0a
	CALL	_delayMs
;	.line	293; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	}
	RET	
; exit point of _file_write24C02

;***
;  pBlock Stats: dbName = C
;***
;has an exit
;functions called:
;   _i2c_start
;   _file_i2c_write8bit
;   _i2c_Wait_ack
;   _file_i2c_write8bit
;   _i2c_Wait_ack
;   _i2c_start
;   _file_i2c_write8bit
;   _i2c_Wait_ack
;   _file_i2c_read8bit
;   _i2c_stop
;   _i2c_start
;   _file_i2c_write8bit
;   _i2c_Wait_ack
;   _file_i2c_write8bit
;   _i2c_Wait_ack
;   _i2c_start
;   _file_i2c_write8bit
;   _i2c_Wait_ack
;   _file_i2c_read8bit
;   _i2c_stop
;; Starting pCode block
S_FILE_24C02__file_i2c_readByte	code
_file_i2c_readByte:	;Function start
; 2 exit points
;	.line	259; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	i2c_start();					//启动IIC总线
	CALL	_i2c_start
;	.line	260; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	file_i2c_write8bit(0xa0);		//向SDA线上发送一个数据字节
	MOV	A,@0xa0
	CALL	_file_i2c_write8bit
;	.line	261; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	i2c_Wait_ack();
	CALL	_i2c_Wait_ack
;	.line	262; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	file_i2c_write8bit(r_add);		//地址
	MOV	A,_r_add
	CALL	_file_i2c_write8bit
;	.line	263; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	i2c_Wait_ack();
	CALL	_i2c_Wait_ack
;	.line	264; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	i2c_start();
	CALL	_i2c_start
;	.line	265; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	file_i2c_write8bit(0xa1);		//读24C02
	MOV	A,@0xa1
	CALL	_file_i2c_write8bit
;	.line	266; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	i2c_Wait_ack();
	CALL	_i2c_Wait_ack
;	.line	267; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	data24=file_i2c_read8bit(0);	//在仿真环境中执行到下一步观察temp_1的值,从SDA线上读取一个数据字节
	MOV	A,@0x00
	CALL	_file_i2c_read8bit
	MOV	_data24,A
;	.line	269; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	i2c_stop(); 
	CALL	_i2c_stop
;	.line	270; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	}
	RET	
; exit point of _file_i2c_readByte

;***
;  pBlock Stats: dbName = C
;***
;has an exit
;functions called:
;   _i2c_start
;   _file_i2c_write8bit
;   _i2c_Wait_ack
;   _file_i2c_write8bit
;   _i2c_Wait_ack
;   _file_i2c_write8bit
;   _i2c_Wait_ack
;   _i2c_stop
;   _i2c_start
;   _file_i2c_write8bit
;   _i2c_Wait_ack
;   _file_i2c_write8bit
;   _i2c_Wait_ack
;   _file_i2c_write8bit
;   _i2c_Wait_ack
;   _i2c_stop
;; Starting pCode block
S_FILE_24C02__file_i2c_writeByte	code
_file_i2c_writeByte:	;Function start
; 2 exit points
;	.line	240; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	i2c_start();
	CALL	_i2c_start
;	.line	241; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	file_i2c_write8bit(0xa0);		//写24C02 
	MOV	A,@0xa0
	CALL	_file_i2c_write8bit
;	.line	242; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	i2c_Wait_ack();
	CALL	_i2c_Wait_ack
;	.line	243; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	file_i2c_write8bit(r_add);		//地址 
	MOV	A,_r_add
	CALL	_file_i2c_write8bit
;	.line	244; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	i2c_Wait_ack();
	CALL	_i2c_Wait_ack
;	.line	245; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	file_i2c_write8bit(w24_data);	//写数据
	MOV	A,_w24_data
	CALL	_file_i2c_write8bit
;	.line	246; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	i2c_Wait_ack();
	CALL	_i2c_Wait_ack
;	.line	247; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	i2c_stop(); 
	CALL	_i2c_stop
;	.line	248; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	}
	RET	
; exit point of _file_i2c_writeByte

;***
;  pBlock Stats: dbName = C
;***
;has an exit
;functions called:
;   _file_delayUs
;   _file_delayUs
;   _file_delayUs
;   _mnack
;   _i2c_ack
;   _file_delayUs
;   _file_delayUs
;   _file_delayUs
;   _mnack
;   _i2c_ack
;1 compiler assigned register :
;   r0x1009
;; Starting pCode block
S_FILE_24C02__file_i2c_read8bit	code
_file_i2c_read8bit:	;Function start
; 2 exit points
;	.line	207; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	uchar file_i2c_read8bit(unsigned char ack)//从SDA线上读取一个数据字节
	MOV	r0x1009,A
;	.line	209; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	setSdaIn;			//sda设为输入 
	MOV	A,@0x10
	MOV	_P6CON,A
;	.line	211; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	i2c_dataTemp=0x00;
	CLR	_i2c_dataTemp
;	.line	212; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	for(i2c_cnt=0;i2c_cnt<8;i2c_cnt++)
	CLR	_i2c_cnt
_00171_DS_:
;	.line	214; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	I2C_SCL=0;
	BTC	_PORT6bits,6
;	.line	215; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	file_delayUs(); 
	CALL	_file_delayUs
;	.line	216; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	I2C_SCL=1;
	BTS	_PORT6bits,6
;	.line	217; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	file_delayUs(); 
	CALL	_file_delayUs
;	.line	219; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	i2c_dataTemp<<=1;
	BTC	STATUS,0
	LCR	_i2c_dataTemp
;	.line	220; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	if(I2C_SDA)  i2c_dataTemp++;
	JBTS	_PORT6bits,4
	JMP	_00166_DS_
	INC	_i2c_dataTemp
_00166_DS_:
;	.line	221; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	file_delayUs();
	CALL	_file_delayUs
;	.line	212; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	for(i2c_cnt=0;i2c_cnt<8;i2c_cnt++)
	INC	_i2c_cnt
	MOV	A,@0x08
	SUB	A,_i2c_cnt
	JBTS	STATUS,0
	JMP	_00171_DS_
;	.line	223; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	if (!ack)
	MOV	A,@0x00
	OR	A,r0x1009
	JBTS	STATUS,2
	JMP	_00169_DS_
;	.line	224; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	mnack();	//发送nACK
	CALL	_mnack
	JMP	_00170_DS_
_00169_DS_:
;	.line	226; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	i2c_ack(); //发送ACK 
	CALL	_i2c_ack
_00170_DS_:
;	.line	227; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	return i2c_dataTemp;
	MOV	A,_i2c_dataTemp
;	.line	228; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	}
	RET	
; exit point of _file_i2c_read8bit

;***
;  pBlock Stats: dbName = C
;***
;has an exit
;functions called:
;   _file_delayUs
;   _file_delayUs
;   _file_delayUs
;   _file_delayUs
;   _file_delayUs
;   _file_delayUs
;3 compiler assigned registers:
;   r0x1009
;   r0x100A
;   r0x100B
;; Starting pCode block
S_FILE_24C02__file_i2c_write8bit	code
_file_i2c_write8bit:	;Function start
; 2 exit points
;	.line	174; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	void file_i2c_write8bit(uchar date_w24)	//向SDA线上发送一个数据字节
	MOV	r0x1009,A
;	.line	176; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	setSdaOut;		//;sda设为输出 
	MOV	A,@0xef
	MOV	_P6CON,A
;	.line	177; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	setSclOut;		//;scl设为输出 
	MOV	A,@0xaf
	MOV	_P6CON,A
;	.line	178; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	I2C_SCL=0;
	BTC	_PORT6bits,6
;	.line	180; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	for(i2c_cnt=0;i2c_cnt<8;i2c_cnt++)
	CLR	_i2c_cnt
_00160_DS_:
;	.line	182; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	if((date_w24&0x80)>>7)
	MOV	A,@0x80
	AND	A,r0x1009
	MOV	r0x100A,A
	LCA	r0x100A
	CLR	r0x100B
	LCR	r0x100B
	MOV	A,@0x00
	OR	A,r0x100B
	JBTC	STATUS,2
	JMP	_00157_DS_
;	.line	184; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	I2C_SDA=1; 
	BTS	_PORT6bits,4
	JMP	_00158_DS_
_00157_DS_:
;	.line	188; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	I2C_SDA=0; 
	BTC	_PORT6bits,4
_00158_DS_:
;	.line	190; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	date_w24<<=1; 	  
	BTC	STATUS,0
	LCR	r0x1009
;	.line	191; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	file_delayUs();   //对TEA5767这三个延时都是必须的
	CALL	_file_delayUs
;	.line	192; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	I2C_SCL=1;
	BTS	_PORT6bits,6
;	.line	193; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	file_delayUs();
	CALL	_file_delayUs
;	.line	194; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	I2C_SCL=0;	
	BTC	_PORT6bits,6
;	.line	195; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	file_delayUs();
	CALL	_file_delayUs
;	.line	180; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	for(i2c_cnt=0;i2c_cnt<8;i2c_cnt++)
	INC	_i2c_cnt
	MOV	A,@0x08
	SUB	A,_i2c_cnt
	JBTS	STATUS,0
	JMP	_00160_DS_
;	.line	197; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	}
	RET	
; exit point of _file_i2c_write8bit

;***
;  pBlock Stats: dbName = C
;***
;has an exit
;functions called:
;   _file_delayUs
;   _file_delayUs
;   _file_delayUs
;   _file_delayUs
;; Starting pCode block
S_FILE_24C02__mnack	code
_mnack:	;Function start
; 2 exit points
;	.line	158; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	I2C_SCL = 0;
	BTC	_PORT6bits,6
;	.line	159; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	setSdaOut;
	MOV	A,@0xef
	MOV	_P6CON,A
;	.line	160; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	I2C_SDA = 1;
	BTS	_PORT6bits,4
;	.line	161; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	file_delayUs();
	CALL	_file_delayUs
;	.line	162; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	I2C_SCL = 1;
	BTS	_PORT6bits,6
;	.line	163; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	file_delayUs();
	CALL	_file_delayUs
;	.line	164; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	I2C_SCL = 0;
	BTC	_PORT6bits,6
;	.line	165; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	}
	RET	
; exit point of _mnack

;***
;  pBlock Stats: dbName = C
;***
;has an exit
;functions called:
;   _file_delayUs
;   _file_delayUs
;   _file_delayUs
;   _file_delayUs
;; Starting pCode block
S_FILE_24C02__i2c_ack	code
_i2c_ack:	;Function start
; 2 exit points
;	.line	140; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	I2C_SCL=0;
	BTC	_PORT6bits,6
;	.line	141; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	setSdaOut;
	MOV	A,@0xef
	MOV	_P6CON,A
;	.line	142; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	I2C_SDA=0;
	BTC	_PORT6bits,4
;	.line	143; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	file_delayUs();
	CALL	_file_delayUs
;	.line	144; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	I2C_SCL=1;
	BTS	_PORT6bits,6
;	.line	145; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	file_delayUs();
	CALL	_file_delayUs
;	.line	146; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	I2C_SCL=0;
	BTC	_PORT6bits,6
;	.line	147; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	}
	RET	
; exit point of _i2c_ack

;***
;  pBlock Stats: dbName = C
;***
;has an exit
;functions called:
;   _file_delayUs
;   _file_delayUs
;   _i2c_stop
;   _file_delayUs
;   _file_delayUs
;   _i2c_stop
;; Starting pCode block
S_FILE_24C02__i2c_Wait_ack	code
_i2c_Wait_ack:	;Function start
; 2 exit points
;	.line	111; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	setSdaIn;		//sda设为输入
	MOV	A,@0x10
	MOV	_P6CON,A
;	.line	112; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	I2C_SDA	=1;
	BTS	_PORT6bits,4
;	.line	113; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	file_delayUs(); 
	CALL	_file_delayUs
;	.line	114; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	I2C_SCL	=1;
	BTS	_PORT6bits,6
;	.line	115; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	file_delayUs();
	CALL	_file_delayUs
;	.line	117; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	reg_AckCnt=0;
	CLR	_reg_AckCnt
_00140_DS_:
;	.line	118; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	while(I2C_SDA) 	//为0检测到应答信号，跳出;为1，没应答，死循环
	JBTS	_PORT6bits,4
	JMP	_00142_DS_
;	.line	120; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	if(++reg_AckCnt>250)
	INC	_reg_AckCnt
;;swapping arguments (AOP_TYPEs 1/3)
	MOV	A,@0xfb
	SUB	A,_reg_AckCnt
	JBTS	STATUS,0
	JMP	_00140_DS_
;	.line	122; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	i2c_stop();
	CALL	_i2c_stop
;	.line	123; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	return 1;
	MOV	A,@0x01
	JMP	_00143_DS_
_00142_DS_:
;	.line	126; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	I2C_SCL	=0;
	BTC	_PORT6bits,6
;	.line	127; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	NOP();
	nop	
;	.line	128; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	return 0;
	MOV	A,@0x00
;	.line	129; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	}
_00143_DS_:
	RET	
; exit point of _i2c_Wait_ack

;***
;  pBlock Stats: dbName = C
;***
;has an exit
;functions called:
;   _file_delayUs
;   _file_delayUs
;   _file_delayUs
;   _file_delayUs
;   _file_delayUs
;   _file_delayUs
;; Starting pCode block
S_FILE_24C02__i2c_stop	code
_i2c_stop:	;Function start
; 2 exit points
;	.line	95; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	setSdaOut;		//;sda设为输出 
	MOV	A,@0xef
	MOV	_P6CON,A
;	.line	96; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	setSclOut;		//;scl设为输出 
	MOV	A,@0xaf
	MOV	_P6CON,A
;	.line	98; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	I2C_SCL = 0;
	BTC	_PORT6bits,6
;	.line	99; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	I2C_SDA = 0;	//结束条件的数据信号
	BTC	_PORT6bits,4
;	.line	100; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	file_delayUs();
	CALL	_file_delayUs
;	.line	101; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	I2C_SCL = 1;	//结束条件的时钟信号
	BTS	_PORT6bits,6
;	.line	102; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	file_delayUs();
	CALL	_file_delayUs
;	.line	103; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	I2C_SDA = 1;	//结束信号
	BTS	_PORT6bits,4
;	.line	104; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	file_delayUs();       
	CALL	_file_delayUs
;	.line	105; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	}
	RET	
; exit point of _i2c_stop

;***
;  pBlock Stats: dbName = C
;***
;has an exit
;functions called:
;   _file_delayUs
;   _file_delayUs
;   _file_delayUs
;   _file_delayUs
;   _file_delayUs
;   _file_delayUs
;; Starting pCode block
S_FILE_24C02__i2c_start	code
_i2c_start:	;Function start
; 2 exit points
;	.line	73; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	setSdaOut;		//sda设为输出 
	MOV	A,@0xef
	MOV	_P6CON,A
;	.line	74; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	setSclOut;		//scl设为输出 
	MOV	A,@0xaf
	MOV	_P6CON,A
;	.line	76; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	I2C_SDA=1;		//起始条件的数据信号
	BTS	_PORT6bits,4
;	.line	77; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	NOP();
	nop	
;	.line	78; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	I2C_SCL=1;		//起始条件时钟信号
	BTS	_PORT6bits,6
;	.line	79; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	file_delayUs();
	CALL	_file_delayUs
;	.line	80; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	I2C_SDA=0;		//起始信号
	BTC	_PORT6bits,4
;	.line	81; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	file_delayUs();
	CALL	_file_delayUs
;	.line	82; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	I2C_SCL=0;		//钳住I2C总线, 准备发送或者接受数据
	BTC	_PORT6bits,6
;	.line	83; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	file_delayUs();
	CALL	_file_delayUs
;	.line	84; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	}
	RET	
; exit point of _i2c_start

;***
;  pBlock Stats: dbName = C
;***
;has an exit
;functions called:
;   _delayUs
;   _delayUs
;3 compiler assigned registers:
;   r0x100E
;   r0x100F
;   r0x1010
;; Starting pCode block
S_FILE_24C02__delayMs	code
_delayMs:	;Function start
; 2 exit points
;	.line	51; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	void delayMs(unsigned char Time)
	MOV	r0x100E,A
;	.line	54; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	for(a=0;a<Time;a++)
	CLR	r0x100F
_00123_DS_:
	MOV	A,r0x100E
	SUB	A,r0x100F
	JBTC	STATUS,0
	JMP	_00125_DS_
;	.line	56; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	for(b=0;b<5;b++)
	CLR	r0x1010
_00120_DS_:
;	.line	58; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	delayUs(48); //快1%
	MOV	A,@0x30
	CALL	_delayUs
;	.line	56; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	for(b=0;b<5;b++)
	INC	r0x1010
	MOV	A,@0x05
	SUB	A,r0x1010
	JBTS	STATUS,0
	JMP	_00120_DS_
;	.line	54; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	for(a=0;a<Time;a++)
	INC	r0x100F
	JMP	_00123_DS_
;	.line	61; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	}
_00125_DS_:
	RET	
; exit point of _delayMs

;***
;  pBlock Stats: dbName = C
;***
;has an exit
;2 compiler assigned registers:
;   r0x100C
;   r0x100D
;; Starting pCode block
S_FILE_24C02__delayUs	code
_delayUs:	;Function start
; 2 exit points
;	.line	37; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	void delayUs(unsigned char Time)//delayUs(10)=47us
	MOV	r0x100C,A
;	.line	40; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	for(a=0;a<Time;a++)
	CLR	r0x100D
_00111_DS_:
	MOV	A,r0x100C
	SUB	A,r0x100D
	JBTC	STATUS,0
	JMP	_00113_DS_
;	.line	42; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	NOP();
	nop	
;	.line	40; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	for(a=0;a<Time;a++)
	INC	r0x100D
	JMP	_00111_DS_
;	.line	44; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	}
_00113_DS_:
	RET	
; exit point of _delayUs

;***
;  pBlock Stats: dbName = C
;***
;has an exit
;; Starting pCode block
S_FILE_24C02__file_delayUs	code
_file_delayUs:	;Function start
; 2 exit points
;	.line	20; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	NOP();
	nop	
;	.line	21; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	NOP();
	nop	
;	.line	22; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	NOP();
	nop	
;	.line	23; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	NOP();
	nop	
;	.line	24; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	NOP();
	nop	
;	.line	25; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	NOP();
	nop	
;	.line	26; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	NOP();
	nop	
;	.line	27; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	NOP();
	nop	
;	.line	28; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	NOP();
	nop	
;	.line	29; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	NOP();
	nop	
;	.line	30; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	}
	RET	
; exit point of _file_delayUs


;	code size estimation:
;	  217+    0 =   217 instructions (  434 byte)

	end
