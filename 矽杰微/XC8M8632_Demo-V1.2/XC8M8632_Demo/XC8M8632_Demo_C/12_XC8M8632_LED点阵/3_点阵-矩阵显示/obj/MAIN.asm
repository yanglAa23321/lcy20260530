;--------------------------------------------------------
; File Created by SLCC : free open source ANSI-C Compiler
; Version 3.6.0 #May 19 2025 (MSVC)
;--------------------------------------------------------
; SL port for the RISC core
;--------------------------------------------------------
;	.file	"F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\3_点阵-矩阵显示\MAIN.C"
	list	p=XC8M8632
	radix dec
	include "XC8M8632.inc"
;--------------------------------------------------------
; external declarations
;--------------------------------------------------------
	extern	_bsp_clock_init
	extern	_bsp_delay_ms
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
;--------------------------------------------------------
; global declarations
;--------------------------------------------------------
	global	_led_BD_init
	global	_file_init
	global	_file_clrRam
	global	_int_isr
	global	_main
	global	_led_num
	global	_flag_mode
	global	_flag_key
	global	_LEDRAM0_NUM
	global	_LEDRAM1_NUM
	global	_LEDRAM2_NUM
	global	_LEDRAM3_NUM
	global	_LEDRAM4_NUM
	global	_LEDRAM5_NUM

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
UD_MAIN_0	udata
_led_num	res	1

UD_MAIN_1	udata
_flag_mode	res	1

UD_MAIN_2	udata
_flag_key	res	1

;--------------------------------------------------------
; absolute symbol definitions
;--------------------------------------------------------
;--------------------------------------------------------
; compiler-defined variables
;--------------------------------------------------------
UDL_MAIN_0	udata
r0x1002	res	1
;--------------------------------------------------------
; initialized data
;--------------------------------------------------------

ID_MAIN_0	code
_LEDRAM0_NUM
	add 0x182,a
	retl 0x1c
	retl 0x08
	retl 0x1c
	retl 0x3e
	retl 0x06
	retl 0x3c
	retl 0x1c
	retl 0x3e
	retl 0x1c
	retl 0x1c


ID_MAIN_1	code
_LEDRAM1_NUM
	add 0x182,a
	retl 0x32
	retl 0x18
	retl 0x22
	retl 0x04
	retl 0x0a
	retl 0x20
	retl 0x22
	retl 0x22
	retl 0x22
	retl 0x22


ID_MAIN_2	code
_LEDRAM2_NUM
	add 0x182,a
	retl 0x2a
	retl 0x28
	retl 0x02
	retl 0x0c
	retl 0x12
	retl 0x38
	retl 0x3c
	retl 0x04
	retl 0x1c
	retl 0x22


ID_MAIN_3	code
_LEDRAM3_NUM
	add 0x182,a
	retl 0x26
	retl 0x08
	retl 0x0c
	retl 0x02
	retl 0x3e
	retl 0x04
	retl 0x22
	retl 0x04
	retl 0x22
	retl 0x1e


ID_MAIN_4	code
_LEDRAM4_NUM
	add 0x182,a
	retl 0x22
	retl 0x08
	retl 0x10
	retl 0x20
	retl 0x02
	retl 0x04
	retl 0x22
	retl 0x04
	retl 0x22
	retl 0x22


ID_MAIN_5	code
_LEDRAM5_NUM
	add 0x182,a
	retl 0x1c
	retl 0x3e
	retl 0x3e
	retl 0x1c
	retl 0x02
	retl 0x38
	retl 0x1c
	retl 0x04
	retl 0x1c
	retl 0x1c


;@Allocation info for local variables in function 'int_isr'
;@int_isr file_clrRam               Allocated to registers ;size:2
;@int_isr file_init                 Allocated to registers ;size:2
;@int_isr bsp_clock_init            Allocated to registers ;size:2
;@int_isr bsp_delay_ms              Allocated to registers ;size:2
;@int_isr led_BD_init               Allocated to registers ;size:2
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
;@int_isr PORT5bits                 Allocated to registers ;size:1
;@int_isr PORT6bits                 Allocated to registers ;size:1
;@int_isr P5CONbits                 Allocated to registers ;size:1
;@int_isr P6CONbits                 Allocated to registers ;size:1
;@int_isr P5PHbits                  Allocated to registers ;size:1
;@int_isr P6PHbits                  Allocated to registers ;size:1
;@int_isr P5PDbits                  Allocated to registers ;size:1
;@int_isr P6PDbits                  Allocated to registers ;size:1
;@int_isr P5IWEbits                 Allocated to registers ;size:1
;@int_isr P6IWEbits                 Allocated to registers ;size:1
;@int_isr P5AEbits                  Allocated to registers ;size:1
;@int_isr P6AEbits                  Allocated to registers ;size:1
;@int_isr ADATHbits                 Allocated to registers ;size:1
;@int_isr ADATLbits                 Allocated to registers ;size:1
;@int_isr ADCON0bits                Allocated to registers ;size:1
;@int_isr ADCON1bits                Allocated to registers ;size:1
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
;@int_isr LEDRAM0bits               Allocated to registers ;size:1
;@int_isr LEDRAM1bits               Allocated to registers ;size:1
;@int_isr LEDRAM2bits               Allocated to registers ;size:1
;@int_isr LEDRAM3bits               Allocated to registers ;size:1
;@int_isr LEDRAM4bits               Allocated to registers ;size:1
;@int_isr LEDRAM5bits               Allocated to registers ;size:1
;@int_isr LEDCONbits                Allocated to registers ;size:1
;@int_isr LEDDTbits                 Allocated to registers ;size:1
;@int_isr CMPCON0bits               Allocated to registers ;size:1
;@int_isr CMPCON1bits               Allocated to registers ;size:1
;@int_isr E2PCONbits                Allocated to registers ;size:1
;@int_isr E2PDATLbits               Allocated to registers ;size:1
;@int_isr E2PDATHbits               Allocated to registers ;size:1
;@int_isr INTE0bits                 Allocated to registers ;size:1
;@int_isr INTE1bits                 Allocated to registers ;size:1
;@int_isr INTF0bits                 Allocated to registers ;size:1
;@int_isr INTF1bits                 Allocated to registers ;size:1
;@int_isr IARbits                   Allocated to registers ;size:1
;@int_isr led_num                   Allocated to registers ;size:1
;@int_isr flag_mode                 Allocated to registers ;size:1
;@int_isr flag_key                  Allocated to registers ;size:1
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
;@int_isr PORT5                     Allocated to registers ;size:1
;@int_isr PORT6                     Allocated to registers ;size:1
;@int_isr P5CON                     Allocated to registers ;size:1
;@int_isr P6CON                     Allocated to registers ;size:1
;@int_isr P5PH                      Allocated to registers ;size:1
;@int_isr P6PH                      Allocated to registers ;size:1
;@int_isr P5PD                      Allocated to registers ;size:1
;@int_isr P6PD                      Allocated to registers ;size:1
;@int_isr P5IWE                     Allocated to registers ;size:1
;@int_isr P6IWE                     Allocated to registers ;size:1
;@int_isr P5AE                      Allocated to registers ;size:1
;@int_isr P6AE                      Allocated to registers ;size:1
;@int_isr ADATH                     Allocated to registers ;size:1
;@int_isr ADATL                     Allocated to registers ;size:1
;@int_isr ADCON0                    Allocated to registers ;size:1
;@int_isr ADCON1                    Allocated to registers ;size:1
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
;@int_isr LEDRAM0                   Allocated to registers ;size:1
;@int_isr LEDRAM1                   Allocated to registers ;size:1
;@int_isr LEDRAM2                   Allocated to registers ;size:1
;@int_isr LEDRAM3                   Allocated to registers ;size:1
;@int_isr LEDRAM4                   Allocated to registers ;size:1
;@int_isr LEDRAM5                   Allocated to registers ;size:1
;@int_isr LEDCON                    Allocated to registers ;size:1
;@int_isr LEDDT                     Allocated to registers ;size:1
;@int_isr CMPCON0                   Allocated to registers ;size:1
;@int_isr CMPCON1                   Allocated to registers ;size:1
;@int_isr E2PCON                    Allocated to registers ;size:1
;@int_isr E2PDATL                   Allocated to registers ;size:1
;@int_isr E2PDATH                   Allocated to registers ;size:1
;@int_isr INTE0                     Allocated to registers ;size:1
;@int_isr INTE1                     Allocated to registers ;size:1
;@int_isr INTF0                     Allocated to registers ;size:1
;@int_isr INTF1                     Allocated to registers ;size:1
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
; interrupt and initialization code
;--------------------------------------------------------
c_interrupt	code	0x0003
__sdcc_interrupt:
;***
;  pBlock Stats: dbName = I
;***
;2 compiler assigned registers:
;   r0x1002
;   r0x1003
;; Starting pCode block
_int_isr:	;Function start
; 0 exit points
;	.line	29; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\3_点阵-矩阵显示\MAIN.C	__asm__("org 0x08");			//			
	org	0x08
;	.line	31; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\3_点阵-矩阵显示\MAIN.C	if(TC0IF)						//
	JBTS	_INTF1bits,0
	JMP	END_OF_INTERRUPT
;	.line	33; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\3_点阵-矩阵显示\MAIN.C	INTF1 = 0xfe;				//
	MOV	A,@0xfe
	MOV	_INTF1,A
;	.line	34; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\3_点阵-矩阵显示\MAIN.C	TC0C += 0x06;				//1/2 * 8 * (256-6) = 1000us
	MOV	A,@0x06
	ADD	_TC0C,A
;	.line	35; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\3_点阵-矩阵显示\MAIN.C	bit_time_1ms = 1;
	BTS	_flag_mode,2
;	.line	36; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\3_点阵-矩阵显示\MAIN.C	io_ledOut = !io_ledOut;		//P61
	CLR	r0x1002
	JBTC	_PORT6bits,1
	INC	r0x1002
	MOV	A,r0x1002
	MOV	A,@0x00
	JBTC	STATUS,2
	MOV	A,@0x01
	MOV	r0x1002,A
;;1	MOV	r0x1003,A
;;99	MOV	A,r0x1003
	RCA	r0x1002
	JBTS	STATUS,0
	BTC	_PORT6bits,1
	JBTC	STATUS,0
	BTS	_PORT6bits,1
;	.line	38; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\3_点阵-矩阵显示\MAIN.C	}
END_OF_INTERRUPT:
	RETI	

;--------------------------------------------------------
; code
;--------------------------------------------------------
code_MAIN	code
;***
;  pBlock Stats: dbName = M
;***
;has an exit
;functions called:
;   _file_clrRam
;   _file_init
;   _led_BD_init
;   (_LEDRAM0_NUM + 0)
;   (_LEDRAM1_NUM + 0)
;   (_LEDRAM2_NUM + 0)
;   (_LEDRAM3_NUM + 0)
;   (_LEDRAM4_NUM + 0)
;   (_LEDRAM5_NUM + 0)
;   _file_clrRam
;   _file_init
;   _led_BD_init
;   (_LEDRAM0_NUM + 0)
;   (_LEDRAM1_NUM + 0)
;   (_LEDRAM2_NUM + 0)
;   (_LEDRAM3_NUM + 0)
;   (_LEDRAM4_NUM + 0)
;   (_LEDRAM5_NUM + 0)
;; Starting pCode block
S_MAIN__main	code
_main:	;Function start
; 2 exit points
;	.line	93; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\3_点阵-矩阵显示\MAIN.C	file_clrRam();			//
	CALL	_file_clrRam
;	.line	94; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\3_点阵-矩阵显示\MAIN.C	file_init();			//	
	CALL	_file_init
;	.line	95; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\3_点阵-矩阵显示\MAIN.C	led_BD_init();
	CALL	_led_BD_init
_00132_DS_:
;	.line	98; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\3_点阵-矩阵显示\MAIN.C	EI();
	ei	
;	.line	99; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\3_点阵-矩阵显示\MAIN.C	CWDT();
	CWDT	
;	.line	100; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\3_点阵-矩阵显示\MAIN.C	if(bit_time_1ms)
	JBTS	_flag_mode,2
	JMP	_00132_DS_
;	.line	102; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\3_点阵-矩阵显示\MAIN.C	bit_time_1ms = 0;	
	BTC	_flag_mode,2
;	.line	103; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\3_点阵-矩阵显示\MAIN.C	LEDRAM0 = LEDRAM0_NUM[led_num];
	MOV	A,_led_num
	CALL	(_LEDRAM0_NUM + 0)
	MOV	_LEDRAM0,A
;	.line	104; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\3_点阵-矩阵显示\MAIN.C	LEDRAM1 = LEDRAM1_NUM[led_num];
	MOV	A,_led_num
	CALL	(_LEDRAM1_NUM + 0)
	MOV	_LEDRAM1,A
;	.line	105; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\3_点阵-矩阵显示\MAIN.C	LEDRAM2 = LEDRAM2_NUM[led_num];
	MOV	A,_led_num
	CALL	(_LEDRAM2_NUM + 0)
	MOV	_LEDRAM2,A
;	.line	106; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\3_点阵-矩阵显示\MAIN.C	LEDRAM3 = LEDRAM3_NUM[led_num];
	MOV	A,_led_num
	CALL	(_LEDRAM3_NUM + 0)
	MOV	_LEDRAM3,A
;	.line	107; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\3_点阵-矩阵显示\MAIN.C	LEDRAM4 = LEDRAM4_NUM[led_num];
	MOV	A,_led_num
	CALL	(_LEDRAM4_NUM + 0)
	MOV	_LEDRAM4,A
;	.line	108; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\3_点阵-矩阵显示\MAIN.C	LEDRAM5 = LEDRAM5_NUM[led_num];
	MOV	A,_led_num
	CALL	(_LEDRAM5_NUM + 0)
	MOV	_LEDRAM5,A
;	.line	109; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\3_点阵-矩阵显示\MAIN.C	led_num++;
	INC	_led_num
;	.line	110; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\3_点阵-矩阵显示\MAIN.C	if(led_num == 10) led_num = 0;
	MOV	A,_led_num
	XOR	A,@0x0a
	JBTS	STATUS,2
	JMP	_00132_DS_
	CLR	_led_num
	JMP	_00132_DS_
;	.line	113; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\3_点阵-矩阵显示\MAIN.C	}
	RET	
; exit point of _main

;***
;  pBlock Stats: dbName = C
;***
;has an exit
;; Starting pCode block
S_MAIN__led_BD_init	code
_led_BD_init:	;Function start
; 2 exit points
;	.line	76; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\3_点阵-矩阵显示\MAIN.C	LEDCON = 0xa0;			//bit7:使能 bit<6:5>:00-4*4,01-5*5,10-6*6,11-7*7
	MOV	A,@0xa0
	MOV	_LEDCON,A
;	.line	80; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\3_点阵-矩阵显示\MAIN.C	LEDDT = 0x7f;			//bit<6:0>:亮度控制
	MOV	A,@0x7f
	MOV	_LEDDT,A
;	.line	81; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\3_点阵-矩阵显示\MAIN.C	LEDRAM0 = 0;
	CLR	_LEDRAM0
;	.line	82; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\3_点阵-矩阵显示\MAIN.C	LEDRAM1 = 0;
	CLR	_LEDRAM1
;	.line	83; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\3_点阵-矩阵显示\MAIN.C	LEDRAM2 = 0;
	CLR	_LEDRAM2
;	.line	84; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\3_点阵-矩阵显示\MAIN.C	LEDRAM3 = 0;
	CLR	_LEDRAM3
;	.line	85; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\3_点阵-矩阵显示\MAIN.C	LEDRAM4 = 0;
	CLR	_LEDRAM4
;	.line	86; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\3_点阵-矩阵显示\MAIN.C	LEDRAM5 = 0;
	CLR	_LEDRAM5
;	.line	87; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\3_点阵-矩阵显示\MAIN.C	}
	RET	
; exit point of _led_BD_init

;***
;  pBlock Stats: dbName = C
;***
;has an exit
;; Starting pCode block
S_MAIN__file_init	code
_file_init:	;Function start
; 2 exit points
;	.line	53; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\3_点阵-矩阵显示\MAIN.C	WDTCON = 0x00;			//WDT 
	CLR	_WDTCON
;	.line	54; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\3_点阵-矩阵显示\MAIN.C	TC0CON = 0x8f;			//TC0C  
	MOV	A,@0x8f
	MOV	_TC0CON,A
;	.line	55; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\3_点阵-矩阵显示\MAIN.C	TC0C = 6;				//4/16 * 8 * (256-6) = 500us
	MOV	A,@0x06
	MOV	_TC0C,A
;	.line	57; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\3_点阵-矩阵显示\MAIN.C	PORT5 = 0;				//P5
	CLR	_PORT5
;	.line	58; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\3_点阵-矩阵显示\MAIN.C	PORT6 = 0;				//P6
	CLR	_PORT6
;	.line	59; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\3_点阵-矩阵显示\MAIN.C	P5CON = 0x00;			//P5
	CLR	_P5CON
;	.line	60; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\3_点阵-矩阵显示\MAIN.C	P6CON = 0x00;			//P6
	CLR	_P6CON
;	.line	62; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\3_点阵-矩阵显示\MAIN.C	P5PH = 0xff;			//P55-P50
	MOV	A,@0xff
	MOV	_P5PH,A
;	.line	63; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\3_点阵-矩阵显示\MAIN.C	P5PD = 0xff;			//P55-P50
	MOV	A,@0xff
	MOV	_P5PD,A
;	.line	64; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\3_点阵-矩阵显示\MAIN.C	P6PH = 0xff;			//P67-P60
	MOV	A,@0xff
	MOV	_P6PH,A
;	.line	65; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\3_点阵-矩阵显示\MAIN.C	P6PD = 0xff;			//P67-P60
	MOV	A,@0xff
	MOV	_P6PD,A
;	.line	67; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\3_点阵-矩阵显示\MAIN.C	INTE1 = 0x01;			//
	MOV	A,@0x01
	MOV	_INTE1,A
;	.line	68; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\3_点阵-矩阵显示\MAIN.C	INTF1 = 0x0;			//
	CLR	_INTF1
;	.line	69; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\3_点阵-矩阵显示\MAIN.C	}
	RET	
; exit point of _file_init

;***
;  pBlock Stats: dbName = C
;***
;has an exit
;; Starting pCode block
S_MAIN__file_clrRam	code
_file_clrRam:	;Function start
; 2 exit points
;	.line	44; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\3_点阵-矩阵显示\MAIN.C	for(RSR=0x00;RSR<0xAF;RSR++)	//					
	CLR	_RSR
_00114_DS_:
	MOV	A,@0xaf
	SUB	A,_RSR
	JBTC	STATUS,0
	JMP	_00112_DS_
;	.line	45; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\3_点阵-矩阵显示\MAIN.C	{IAR = 0;}
	CLR	_IAR
;	.line	44; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\3_点阵-矩阵显示\MAIN.C	for(RSR=0x00;RSR<0xAF;RSR++)	//					
	INC	_RSR
	JMP	_00114_DS_
_00112_DS_:
;	.line	46; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\3_点阵-矩阵显示\MAIN.C	IAR = 0;
	CLR	_IAR
;	.line	47; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\3_点阵-矩阵显示\MAIN.C	}
	RET	
; exit point of _file_clrRam


;	code size estimation:
;	   95+    0 =    95 instructions (  190 byte)

	end
