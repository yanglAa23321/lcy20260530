;--------------------------------------------------------
; File Created by SLCC : free open source ANSI-C Compiler
; Version 3.6.0 #May 19 2025 (MSVC)
;--------------------------------------------------------
; SL port for the RISC core
;--------------------------------------------------------
;	.file	"F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\10_XC8M6600_LED级联\FILE_LED.C"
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
	extern	_reg_Rxdat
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
	global	_file_led_out
	global	_file_LED
	global	_file_FA_2811
	global	_flag_mode
	global	_reg_data
	global	_temp_0

;--------------------------------------------------------
; global definitions
;--------------------------------------------------------
UD_FILE_LED_0	udata
_flag_mode	res	1

UD_FILE_LED_1	udata
_reg_data	res	1

UD_FILE_LED_2	udata
_temp_0	res	1

;--------------------------------------------------------
; absolute symbol definitions
;--------------------------------------------------------
;--------------------------------------------------------
; compiler-defined variables
;--------------------------------------------------------
;--------------------------------------------------------
; initialized data
;--------------------------------------------------------

;@Allocation info for local variables in function 'file_LED'
;@file_LED file_clrRam               Allocated to registers ;size:2
;@file_LED file_init                 Allocated to registers ;size:2
;@file_LED file_led_out              Allocated to registers ;size:2
;@file_LED RSRbits                   Allocated to registers ;size:1
;@file_LED PCHbits                   Allocated to registers ;size:1
;@file_LED PCLbits                   Allocated to registers ;size:1
;@file_LED STATUSbits                Allocated to registers ;size:1
;@file_LED TBRDHbits                 Allocated to registers ;size:1
;@file_LED TBRDLbits                 Allocated to registers ;size:1
;@file_LED CPUCONbits                Allocated to registers ;size:1
;@file_LED IHRCCALbits               Allocated to registers ;size:1
;@file_LED PORT5bits                 Allocated to registers ;size:1
;@file_LED PORT6bits                 Allocated to registers ;size:1
;@file_LED PORT7bits                 Allocated to registers ;size:1
;@file_LED P5CONbits                 Allocated to registers ;size:1
;@file_LED P6CONbits                 Allocated to registers ;size:1
;@file_LED P7CONbits                 Allocated to registers ;size:1
;@file_LED P5PHbits                  Allocated to registers ;size:1
;@file_LED P6PHbits                  Allocated to registers ;size:1
;@file_LED P7PHbits                  Allocated to registers ;size:1
;@file_LED P5PDbits                  Allocated to registers ;size:1
;@file_LED P6PDbits                  Allocated to registers ;size:1
;@file_LED P7PDbits                  Allocated to registers ;size:1
;@file_LED P5IWEbits                 Allocated to registers ;size:1
;@file_LED P6IWEbits                 Allocated to registers ;size:1
;@file_LED P7IWEbits                 Allocated to registers ;size:1
;@file_LED P5AEbits                  Allocated to registers ;size:1
;@file_LED P6AEbits                  Allocated to registers ;size:1
;@file_LED P7AEbits                  Allocated to registers ;size:1
;@file_LED ADATHbits                 Allocated to registers ;size:1
;@file_LED ADATLbits                 Allocated to registers ;size:1
;@file_LED DACONbits                 Allocated to registers ;size:1
;@file_LED ADCON0bits                Allocated to registers ;size:1
;@file_LED ADCON1bits                Allocated to registers ;size:1
;@file_LED VREFCALbits               Allocated to registers ;size:1
;@file_LED TPREbits                  Allocated to registers ;size:1
;@file_LED EXINTCONbits              Allocated to registers ;size:1
;@file_LED WDTCONbits                Allocated to registers ;size:1
;@file_LED TC1CONbits                Allocated to registers ;size:1
;@file_LED TC1PRDLbits               Allocated to registers ;size:1
;@file_LED PWM1DTLbits               Allocated to registers ;size:1
;@file_LED PWM2DTLbits               Allocated to registers ;size:1
;@file_LED PWM3DTLbits               Allocated to registers ;size:1
;@file_LED TC1PRDTHbits              Allocated to registers ;size:1
;@file_LED PWM21DTHbits              Allocated to registers ;size:1
;@file_LED PWMCON1bits               Allocated to registers ;size:1
;@file_LED TC2CONbits                Allocated to registers ;size:1
;@file_LED TC2PRDLbits               Allocated to registers ;size:1
;@file_LED PWM4DTLbits               Allocated to registers ;size:1
;@file_LED PWM5DTLbits               Allocated to registers ;size:1
;@file_LED PWM6DTLbits               Allocated to registers ;size:1
;@file_LED TC2PRDTHbits              Allocated to registers ;size:1
;@file_LED PWM54DTHbits              Allocated to registers ;size:1
;@file_LED PWMCON2bits               Allocated to registers ;size:1
;@file_LED TC0CONbits                Allocated to registers ;size:1
;@file_LED TC0Cbits                  Allocated to registers ;size:1
;@file_LED PWM7DTLbits               Allocated to registers ;size:1
;@file_LED PWM7CONbits               Allocated to registers ;size:1
;@file_LED TC3CONbits                Allocated to registers ;size:1
;@file_LED TC3CLbits                 Allocated to registers ;size:1
;@file_LED TC3CHbits                 Allocated to registers ;size:1
;@file_LED INTE0bits                 Allocated to registers ;size:1
;@file_LED INTE1bits                 Allocated to registers ;size:1
;@file_LED INTF0bits                 Allocated to registers ;size:1
;@file_LED INTF1bits                 Allocated to registers ;size:1
;@file_LED E2PCONbits                Allocated to registers ;size:1
;@file_LED E2PDATLbits               Allocated to registers ;size:1
;@file_LED E2PDATHbits               Allocated to registers ;size:1
;@file_LED SSICON0bits               Allocated to registers ;size:1
;@file_LED SSICON1bits               Allocated to registers ;size:1
;@file_LED I2CADDRbits               Allocated to registers ;size:1
;@file_LED SSIBUFbits                Allocated to registers ;size:1
;@file_LED SSISR0bits                Allocated to registers ;size:1
;@file_LED SSISR1bits                Allocated to registers ;size:1
;@file_LED CMPCON0bits               Allocated to registers ;size:1
;@file_LED CMPCON1bits               Allocated to registers ;size:1
;@file_LED LEDRAM0bits               Allocated to registers ;size:1
;@file_LED LEDRAM1bits               Allocated to registers ;size:1
;@file_LED LEDRAM2bits               Allocated to registers ;size:1
;@file_LED LEDRAM3bits               Allocated to registers ;size:1
;@file_LED LEDRAM4bits               Allocated to registers ;size:1
;@file_LED LEDRAM5bits               Allocated to registers ;size:1
;@file_LED LEDRAM6bits               Allocated to registers ;size:1
;@file_LED LEDRAM7bits               Allocated to registers ;size:1
;@file_LED LEDCONbits                Allocated to registers ;size:1
;@file_LED LEDDTbits                 Allocated to registers ;size:1
;@file_LED IARbits                   Allocated to registers ;size:1
;@file_LED reg_Rxdat                 Allocated to registers ;size:1
;@file_LED flag_key                  Allocated to registers ;size:1
;@file_LED flag_mode                 Allocated to registers ;size:1
;@file_LED reg_data                  Allocated to registers ;size:1
;@file_LED temp_0                    Allocated to registers ;size:1
;@file_LED RSR                       Allocated to registers ;size:1
;@file_LED PCH                       Allocated to registers ;size:1
;@file_LED PCL                       Allocated to registers ;size:1
;@file_LED STATUS                    Allocated to registers ;size:1
;@file_LED TBRDH                     Allocated to registers ;size:1
;@file_LED TBRDL                     Allocated to registers ;size:1
;@file_LED CPUCON                    Allocated to registers ;size:1
;@file_LED IHRCCAL                   Allocated to registers ;size:1
;@file_LED PORT5                     Allocated to registers ;size:1
;@file_LED PORT6                     Allocated to registers ;size:1
;@file_LED PORT7                     Allocated to registers ;size:1
;@file_LED P5CON                     Allocated to registers ;size:1
;@file_LED P6CON                     Allocated to registers ;size:1
;@file_LED P7CON                     Allocated to registers ;size:1
;@file_LED P5PH                      Allocated to registers ;size:1
;@file_LED P6PH                      Allocated to registers ;size:1
;@file_LED P7PH                      Allocated to registers ;size:1
;@file_LED P5PD                      Allocated to registers ;size:1
;@file_LED P6PD                      Allocated to registers ;size:1
;@file_LED P7PD                      Allocated to registers ;size:1
;@file_LED P5IWE                     Allocated to registers ;size:1
;@file_LED P6IWE                     Allocated to registers ;size:1
;@file_LED P7IWE                     Allocated to registers ;size:1
;@file_LED P5AE                      Allocated to registers ;size:1
;@file_LED P6AE                      Allocated to registers ;size:1
;@file_LED P7AE                      Allocated to registers ;size:1
;@file_LED ADATH                     Allocated to registers ;size:1
;@file_LED ADATL                     Allocated to registers ;size:1
;@file_LED DACON                     Allocated to registers ;size:1
;@file_LED ADCON0                    Allocated to registers ;size:1
;@file_LED ADCON1                    Allocated to registers ;size:1
;@file_LED VREFCAL                   Allocated to registers ;size:1
;@file_LED TPRE                      Allocated to registers ;size:1
;@file_LED EXINTCON                  Allocated to registers ;size:1
;@file_LED WDTCON                    Allocated to registers ;size:1
;@file_LED TC1CON                    Allocated to registers ;size:1
;@file_LED TC1PRDL                   Allocated to registers ;size:1
;@file_LED PWM1DTL                   Allocated to registers ;size:1
;@file_LED PWM2DTL                   Allocated to registers ;size:1
;@file_LED PWM3DTL                   Allocated to registers ;size:1
;@file_LED TC1PRDTH                  Allocated to registers ;size:1
;@file_LED PWM21DTH                  Allocated to registers ;size:1
;@file_LED PWMCON1                   Allocated to registers ;size:1
;@file_LED TC2CON                    Allocated to registers ;size:1
;@file_LED TC2PRDL                   Allocated to registers ;size:1
;@file_LED PWM4DTL                   Allocated to registers ;size:1
;@file_LED PWM5DTL                   Allocated to registers ;size:1
;@file_LED PWM6DTL                   Allocated to registers ;size:1
;@file_LED TC2PRDTH                  Allocated to registers ;size:1
;@file_LED PWM54DTH                  Allocated to registers ;size:1
;@file_LED PWMCON2                   Allocated to registers ;size:1
;@file_LED TC0CON                    Allocated to registers ;size:1
;@file_LED TC0C                      Allocated to registers ;size:1
;@file_LED PWM7DTL                   Allocated to registers ;size:1
;@file_LED PWM7CON                   Allocated to registers ;size:1
;@file_LED TC3CON                    Allocated to registers ;size:1
;@file_LED TC3CL                     Allocated to registers ;size:1
;@file_LED TC3CH                     Allocated to registers ;size:1
;@file_LED INTE0                     Allocated to registers ;size:1
;@file_LED INTE1                     Allocated to registers ;size:1
;@file_LED INTF0                     Allocated to registers ;size:1
;@file_LED INTF1                     Allocated to registers ;size:1
;@file_LED E2PCON                    Allocated to registers ;size:1
;@file_LED E2PDATL                   Allocated to registers ;size:1
;@file_LED E2PDATH                   Allocated to registers ;size:1
;@file_LED SSICON0                   Allocated to registers ;size:1
;@file_LED SSICON1                   Allocated to registers ;size:1
;@file_LED I2CADDR                   Allocated to registers ;size:1
;@file_LED SSIBUF                    Allocated to registers ;size:1
;@file_LED SSISR0                    Allocated to registers ;size:1
;@file_LED SSISR1                    Allocated to registers ;size:1
;@file_LED CMPCON0                   Allocated to registers ;size:1
;@file_LED CMPCON1                   Allocated to registers ;size:1
;@file_LED LEDRAM0                   Allocated to registers ;size:1
;@file_LED LEDRAM1                   Allocated to registers ;size:1
;@file_LED LEDRAM2                   Allocated to registers ;size:1
;@file_LED LEDRAM3                   Allocated to registers ;size:1
;@file_LED LEDRAM4                   Allocated to registers ;size:1
;@file_LED LEDRAM5                   Allocated to registers ;size:1
;@file_LED LEDRAM6                   Allocated to registers ;size:1
;@file_LED LEDRAM7                   Allocated to registers ;size:1
;@file_LED LEDCON                    Allocated to registers ;size:1
;@file_LED LEDDT                     Allocated to registers ;size:1
;@file_LED IAR                       Allocated to registers ;size:1
;@end Allocation info for local variables in function 'file_LED';

;--------------------------------------------------------
; overlayable items in internal ram 
;--------------------------------------------------------
;	udata_ovr
;--------------------------------------------------------
; code
;--------------------------------------------------------
code_FILE_LED	code
;***
;  pBlock Stats: dbName = C
;***
;has an exit
;functions called:
;   _file_FA_2811
;   _file_FA_2811
;   _file_FA_2811
;   _file_FA_2811
;   _file_FA_2811
;   _file_FA_2811
;; Starting pCode block
S_FILE_LED__file_led_out	code
_file_led_out:	;Function start
; 2 exit points
;	.line	69; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\10_XC8M6600_LED级联\FILE_LED.C	temp_0 = 0;
	CLR	_temp_0
_00114_DS_:
;	.line	70; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\10_XC8M6600_LED级联\FILE_LED.C	while(temp_0 < 20)
	MOV	A,@0x14
	SUB	A,_temp_0
	JBTC	STATUS,0
	JMP	_00117_DS_
;	.line	72; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\10_XC8M6600_LED级联\FILE_LED.C	reg_data = 0xff;			//数据
	MOV	A,@0xff
	MOV	_reg_data,A
;	.line	73; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\10_XC8M6600_LED级联\FILE_LED.C	file_FA_2811();				// G  发一个字节
	CALL	_file_FA_2811
;	.line	75; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\10_XC8M6600_LED级联\FILE_LED.C	reg_data = 0xff;
	MOV	A,@0xff
	MOV	_reg_data,A
;	.line	76; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\10_XC8M6600_LED级联\FILE_LED.C	file_FA_2811();				// R  发一个字节
	CALL	_file_FA_2811
;	.line	78; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\10_XC8M6600_LED级联\FILE_LED.C	reg_data = 0x00;
	CLR	_reg_data
;	.line	79; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\10_XC8M6600_LED级联\FILE_LED.C	file_FA_2811();				// B  发一个字节
	CALL	_file_FA_2811
;	.line	80; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\10_XC8M6600_LED级联\FILE_LED.C	temp_0++;
	INC	_temp_0
	JMP	_00114_DS_
;	.line	82; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\10_XC8M6600_LED级联\FILE_LED.C	}
_00117_DS_:
	RET	
; exit point of _file_led_out

;***
;  pBlock Stats: dbName = C
;***
;has an exit
;; Starting pCode block
S_FILE_LED__file_FA_2811	code
_file_FA_2811:	;Function start
; 2 exit points
_00109_DS_:
;	.line	59; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\10_XC8M6600_LED级联\FILE_LED.C	while(TC2EN);					//TC2EN为0时代表pwm发送数据空闲,才允许改变数据PWM6DTL的值
	JBTC	_TC2CONbits,7
	JMP	_00109_DS_
;	.line	60; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\10_XC8M6600_LED级联\FILE_LED.C	PWM6DTL = reg_data;				//发送数据
	MOV	A,_reg_data
	MOV	_PWM6DTL,A
;	.line	61; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\10_XC8M6600_LED级联\FILE_LED.C	TC2EN = 1;						//TC2EN=1  使能发送,发送结束自动清零
	BTS	_TC2CONbits,7
;	.line	63; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\10_XC8M6600_LED级联\FILE_LED.C	}
	RET	
; exit point of _file_FA_2811

;***
;  pBlock Stats: dbName = C
;***
;has an exit
;; Starting pCode block
S_FILE_LED__file_LED	code
_file_LED:	;Function start
; 2 exit points
;	.line	15; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\10_XC8M6600_LED级联\FILE_LED.C	TC0C = 0x6;				//(256-6)*4/32M*128=4ms
	MOV	A,@0x06
	MOV	_TC0C,A
;	.line	16; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\10_XC8M6600_LED级联\FILE_LED.C	TC0CON = 0x8e;			//bit<5:4>:01-ILRC时钟源
	MOV	A,@0x8e
	MOV	_TC0CON,A
;	.line	37; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\10_XC8M6600_LED级联\FILE_LED.C	TBRDH = 0x80;		//bit7:PWM4_LED级联
	MOV	A,@0x80
	MOV	_TBRDH,A
;	.line	39; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\10_XC8M6600_LED级联\FILE_LED.C	TC2PRDL = 29;		//PWM1/2/3周期低8位
	MOV	A,@0x1d
	MOV	_TC2PRDL,A
;	.line	40; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\10_XC8M6600_LED级联\FILE_LED.C	PWM4DTL = 10;		//设置0码高电平长度
	MOV	A,@0x0a
	MOV	_PWM4DTL,A
;	.line	41; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\10_XC8M6600_LED级联\FILE_LED.C	PWM5DTL = 19;		//设置1码高电平长度
	MOV	A,@0x13
	MOV	_PWM5DTL,A
;	.line	42; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\10_XC8M6600_LED级联\FILE_LED.C	PWM6DTL = 0xf;		//数据寄存器
	MOV	A,@0x0f
	MOV	_PWM6DTL,A
;	.line	43; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\10_XC8M6600_LED级联\FILE_LED.C	PWMCON2 = 0x01;		//bit<6:4>=0/1:pwm6-P64/50,pwm5-P63/52,pwm4-P62/51
	MOV	A,@0x01
	MOV	_PWMCON2,A
;	.line	45; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\10_XC8M6600_LED级联\FILE_LED.C	TC2CON = 0x80;		//bit4:0:Fcpu  1:Fosc	
	MOV	A,@0x80
	MOV	_TC2CON,A
;	.line	47; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\10_XC8M6600_LED级联\FILE_LED.C	}
	RET	
; exit point of _file_LED


;	code size estimation:
;	   41+    0 =    41 instructions (   82 byte)

	end
