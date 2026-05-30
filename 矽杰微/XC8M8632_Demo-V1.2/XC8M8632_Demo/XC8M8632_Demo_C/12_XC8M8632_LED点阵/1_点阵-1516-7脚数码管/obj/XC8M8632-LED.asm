;--------------------------------------------------------
; File Created by SLCC : free open source ANSI-C Compiler
; Version 3.6.0 #May 19 2025 (MSVC)
;--------------------------------------------------------
; SL port for the RISC core
;--------------------------------------------------------
;	.file	"F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C"
	list	p=XC8M8632
	radix dec
	include "XC8M8632.inc"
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
	global	_file_led_scan
	global	_file_SMG_display
	global	_led_BD_init
	global	_file_init
	global	_file_clrRam
	global	_int_isr
	global	_main
	global	_led_num
	global	_Reg_SMGBuff
	global	_flag_mode
	global	_Reg_SMG_Ge
	global	_Reg_SMG_Shi
	global	_Reg_SMG_Bai
	global	_Reg_SMG_Qian
	global	_Reg_SMG_Bz1
	global	_Reg_SMG_Bz2
	global	_SCAN_NUM_TAB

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
UD_XC8M8632_LED_0	udata
_led_num	res	1

UD_XC8M8632_LED_1	udata
_Reg_SMGBuff	res	1

UD_XC8M8632_LED_2	udata
_flag_mode	res	1

UD_XC8M8632_LED_3	udata
_Reg_SMG_Ge	res	1

UD_XC8M8632_LED_4	udata
_Reg_SMG_Shi	res	1

UD_XC8M8632_LED_5	udata
_Reg_SMG_Bai	res	1

UD_XC8M8632_LED_6	udata
_Reg_SMG_Qian	res	1

UD_XC8M8632_LED_7	udata
_Reg_SMG_Bz1	res	1

UD_XC8M8632_LED_8	udata
_Reg_SMG_Bz2	res	1

;--------------------------------------------------------
; absolute symbol definitions
;--------------------------------------------------------
;--------------------------------------------------------
; compiler-defined variables
;--------------------------------------------------------
UDL_XC8M8632_LED_0	udata
r0x100A	res	1
r0x1009	res	1
;--------------------------------------------------------
; initialized data
;--------------------------------------------------------

ID_XC8M8632_LED_0	code
_SCAN_NUM_TAB
	add 0x182,a
	retl 0x3f
	retl 0x06
	retl 0x5b
	retl 0x4f
	retl 0x66
	retl 0x6d
	retl 0x7d
	retl 0x07
	retl 0x7f
	retl 0x6f


;@Allocation info for local variables in function 'int_isr'
;@int_isr file_clrRam               Allocated to registers ;size:2
;@int_isr file_init                 Allocated to registers ;size:2
;@int_isr led_BD_init               Allocated to registers ;size:2
;@int_isr file_led_scan             Allocated to registers ;size:2
;@int_isr file_SMG_display          Allocated to registers ;size:2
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
;@int_isr Reg_SMGBuff               Allocated to registers ;size:1
;@int_isr flag_mode                 Allocated to registers ;size:1
;@int_isr Reg_SMG_Ge                Allocated to registers ;size:1
;@int_isr Reg_SMG_Shi               Allocated to registers ;size:1
;@int_isr Reg_SMG_Bai               Allocated to registers ;size:1
;@int_isr Reg_SMG_Qian              Allocated to registers ;size:1
;@int_isr Reg_SMG_Bz1               Allocated to registers ;size:1
;@int_isr Reg_SMG_Bz2               Allocated to registers ;size:1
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
;   r0x100A
;   r0x100B
;; Starting pCode block
_int_isr:	;Function start
; 0 exit points
;	.line	31; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	__asm__("org 0x08");			//			
	org	0x08
;	.line	33; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	if(TC0IF)						//
	JBTS	_INTF1bits,0
	JMP	END_OF_INTERRUPT
;	.line	35; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	INTF1 = 0xfe;				//
	MOV	A,@0xfe
	MOV	_INTF1,A
;	.line	36; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	TC0C += 0x06;				//1/2 * 8 * (256-6) = 1000us
	MOV	A,@0x06
	ADD	_TC0C,A
;	.line	37; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	bit_time_1ms = 1;
	BTS	_flag_mode,2
;	.line	38; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	io_ledOut = !io_ledOut;		//P61
	CLR	r0x100A
	JBTC	_PORT6bits,1
	INC	r0x100A
	MOV	A,r0x100A
	MOV	A,@0x00
	JBTC	STATUS,2
	MOV	A,@0x01
	MOV	r0x100A,A
;;1	MOV	r0x100B,A
;;99	MOV	A,r0x100B
	RCA	r0x100A
	JBTS	STATUS,0
	BTC	_PORT6bits,1
	JBTC	STATUS,0
	BTS	_PORT6bits,1
;	.line	40; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	}
END_OF_INTERRUPT:
	RETI	

;--------------------------------------------------------
; code
;--------------------------------------------------------
code_XC8M8632_LED	code
;***
;  pBlock Stats: dbName = M
;***
;has an exit
;functions called:
;   _file_clrRam
;   _file_init
;   _led_BD_init
;   _file_led_scan
;   _file_SMG_display
;   _file_clrRam
;   _file_init
;   _led_BD_init
;   _file_led_scan
;   _file_SMG_display
;; Starting pCode block
S_XC8M8632_LED__main	code
_main:	;Function start
; 2 exit points
;	.line	108; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	file_clrRam();					//
	CALL	_file_clrRam
;	.line	109; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	file_init();					//	
	CALL	_file_init
;	.line	110; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	led_BD_init();
	CALL	_led_BD_init
_00136_DS_:
;	.line	113; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	EI();
	ei	
;	.line	114; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	CWDT();
	CWDT	
;	.line	115; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	if(bit_time_1ms)
	JBTS	_flag_mode,2
	JMP	_00136_DS_
;	.line	117; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	bit_time_1ms = 0;	
	BTC	_flag_mode,2
;	.line	118; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	file_led_scan();
	CALL	_file_led_scan
;	.line	119; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	file_SMG_display();
	CALL	_file_SMG_display
;	.line	120; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	led_num++;
	INC	_led_num
;	.line	121; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	if(led_num == 10) led_num = 0;
	MOV	A,_led_num
	XOR	A,@0x0a
	JBTS	STATUS,2
	JMP	_00136_DS_
	CLR	_led_num
	JMP	_00136_DS_
;	.line	124; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	}
	RET	
; exit point of _main

;***
;  pBlock Stats: dbName = C
;***
;has an exit
;; Starting pCode block
S_XC8M8632_LED__file_led_scan	code
_file_led_scan:	;Function start
; 2 exit points
;	.line	130; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	Reg_SMGBuff = 0;
	CLR	_Reg_SMGBuff
;	.line	131; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	if(bit_A4) Reg_SMGBuff |= 0x01;
	JBTS	_Reg_SMG_Ge,0
	JMP	_00142_DS_
	MOV	A,@0x01
	MOV	_Reg_SMGBuff,A
_00142_DS_:
;	.line	132; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	if(bit_F1) Reg_SMGBuff |= 0x02;
	JBTS	_Reg_SMG_Qian,5
	JMP	_00144_DS_
	BTS	_Reg_SMGBuff,1
_00144_DS_:
;	.line	133; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	if(bit_G1) Reg_SMGBuff |= 0x04;
	JBTS	_Reg_SMG_Qian,6
	JMP	_00146_DS_
	BTS	_Reg_SMGBuff,2
_00146_DS_:
;	.line	134; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	if(bit_C1) Reg_SMGBuff |= 0x08;
	JBTS	_Reg_SMG_Qian,2
	JMP	_00148_DS_
	BTS	_Reg_SMGBuff,3
_00148_DS_:
;	.line	135; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	if(bit_D1) Reg_SMGBuff |= 0x10;
	JBTS	_Reg_SMG_Qian,3
	JMP	_00150_DS_
	BTS	_Reg_SMGBuff,4
_00150_DS_:
;	.line	136; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	if(bit_D3) Reg_SMGBuff |= 0x20;
	JBTS	_Reg_SMG_Shi,3
	JMP	_00152_DS_
	BTS	_Reg_SMGBuff,5
_00152_DS_:
;	.line	137; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	if(bit_K8) Reg_SMGBuff |= 0x40;
	JBTS	_Reg_SMG_Bz2,0
	JMP	_00154_DS_
	BTS	_Reg_SMGBuff,6
_00154_DS_:
;	.line	138; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	LEDRAM0 = Reg_SMGBuff;
	MOV	A,_Reg_SMGBuff
	MOV	_LEDRAM0,A
;	.line	140; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	Reg_SMGBuff = 0;
	CLR	_Reg_SMGBuff
;	.line	141; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	if(bit_B1) Reg_SMGBuff  |= 0x01;
	JBTS	_Reg_SMG_Qian,1
	JMP	_00156_DS_
	MOV	A,@0x01
	MOV	_Reg_SMGBuff,A
_00156_DS_:
;	.line	142; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	if(bit_A2) Reg_SMGBuff  |= 0x02;
	JBTS	_Reg_SMG_Bai,0
	JMP	_00158_DS_
	BTS	_Reg_SMGBuff,1
_00158_DS_:
;	.line	143; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	if(bit_F2) Reg_SMGBuff  |= 0x04;
	JBTS	_Reg_SMG_Bai,5
	JMP	_00160_DS_
	BTS	_Reg_SMGBuff,2
_00160_DS_:
;	.line	144; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	if(bit_G2) Reg_SMGBuff  |= 0x08;
	JBTS	_Reg_SMG_Bai,6
	JMP	_00162_DS_
	BTS	_Reg_SMGBuff,3
_00162_DS_:
;	.line	145; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	if(bit_C2) Reg_SMGBuff  |= 0x10;
	JBTS	_Reg_SMG_Bai,2
	JMP	_00164_DS_
	BTS	_Reg_SMGBuff,4
_00164_DS_:
;	.line	146; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	if(bit_K12) Reg_SMGBuff |= 0x20;
	JBTS	_Reg_SMG_Bz2,4
	JMP	_00166_DS_
	BTS	_Reg_SMGBuff,5
_00166_DS_:
;	.line	147; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	if(bit_K11) Reg_SMGBuff |= 0x40;
	JBTS	_Reg_SMG_Bz2,3
	JMP	_00168_DS_
	BTS	_Reg_SMGBuff,6
_00168_DS_:
;	.line	148; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	LEDRAM1 = Reg_SMGBuff;
	MOV	A,_Reg_SMGBuff
	MOV	_LEDRAM1,A
;	.line	150; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	Reg_SMGBuff = 0;
	CLR	_Reg_SMGBuff
;	.line	151; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	if(bit_E1) Reg_SMGBuff |= 0x01;
	JBTS	_Reg_SMG_Qian,4
	JMP	_00170_DS_
	MOV	A,@0x01
	MOV	_Reg_SMGBuff,A
_00170_DS_:
;	.line	152; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	if(bit_B2) Reg_SMGBuff |= 0x02;
	JBTS	_Reg_SMG_Bai,1
	JMP	_00172_DS_
	BTS	_Reg_SMGBuff,1
_00172_DS_:
;	.line	153; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	if(bit_F3) Reg_SMGBuff |= 0x08;
	JBTS	_Reg_SMG_Shi,5
	JMP	_00174_DS_
	BTS	_Reg_SMGBuff,3
_00174_DS_:
;	.line	154; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	if(bit_G3) Reg_SMGBuff |= 0x10;
	JBTS	_Reg_SMG_Shi,6
	JMP	_00176_DS_
	BTS	_Reg_SMGBuff,4
_00176_DS_:
;	.line	155; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	if(bit_E3) Reg_SMGBuff |= 0x20;
	JBTS	_Reg_SMG_Shi,4
	JMP	_00178_DS_
	BTS	_Reg_SMGBuff,5
_00178_DS_:
;	.line	156; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	if(bit_K1) Reg_SMGBuff |= 0x40;
	JBTS	_Reg_SMG_Bz1,0
	JMP	_00180_DS_
	BTS	_Reg_SMGBuff,6
_00180_DS_:
;	.line	157; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	LEDRAM2 = Reg_SMGBuff;
	MOV	A,_Reg_SMGBuff
	MOV	_LEDRAM2,A
;	.line	159; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	Reg_SMGBuff = 0;
	CLR	_Reg_SMGBuff
;	.line	160; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	if(bit_K10) Reg_SMGBuff |= 0x01;
	JBTS	_Reg_SMG_Bz2,2
	JMP	_00182_DS_
	MOV	A,@0x01
	MOV	_Reg_SMGBuff,A
_00182_DS_:
;	.line	161; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	if(bit_E2) Reg_SMGBuff  |= 0x02;
	JBTS	_Reg_SMG_Bai,4
	JMP	_00184_DS_
	BTS	_Reg_SMGBuff,1
_00184_DS_:
;	.line	162; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	if(bit_B3) Reg_SMGBuff  |= 0x04;
	JBTS	_Reg_SMG_Shi,1
	JMP	_00186_DS_
	BTS	_Reg_SMGBuff,2
_00186_DS_:
;	.line	163; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	if(bit_C3) Reg_SMGBuff  |= 0x08;
	JBTS	_Reg_SMG_Shi,2
	JMP	_00188_DS_
	BTS	_Reg_SMGBuff,3
_00188_DS_:
;	.line	164; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	if(bit_A3) Reg_SMGBuff  |= 0x10;
	JBTS	_Reg_SMG_Shi,0
	JMP	_00190_DS_
	BTS	_Reg_SMGBuff,4
_00190_DS_:
;	.line	165; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	if(bit_D4) Reg_SMGBuff  |= 0x20;
	JBTS	_Reg_SMG_Ge,3
	JMP	_00192_DS_
	BTS	_Reg_SMGBuff,5
_00192_DS_:
;	.line	166; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	LEDRAM3 = Reg_SMGBuff;
	MOV	A,_Reg_SMGBuff
	MOV	_LEDRAM3,A
;	.line	168; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	Reg_SMGBuff = 0;
	CLR	_Reg_SMGBuff
;	.line	169; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	if(bit_K4) Reg_SMGBuff |= 0x01;
	JBTS	_Reg_SMG_Bz1,3
	JMP	_00194_DS_
	MOV	A,@0x01
	MOV	_Reg_SMGBuff,A
_00194_DS_:
;	.line	170; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	if(bit_D2) Reg_SMGBuff |= 0x02;
	JBTS	_Reg_SMG_Bai,3
	JMP	_00196_DS_
	BTS	_Reg_SMGBuff,1
_00196_DS_:
;	.line	171; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	if(bit_K3) Reg_SMGBuff |= 0x04;
	JBTS	_Reg_SMG_Bz1,2
	JMP	_00198_DS_
	BTS	_Reg_SMGBuff,2
_00198_DS_:
;	.line	172; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	if(bit_E4) Reg_SMGBuff |= 0x08;
	JBTS	_Reg_SMG_Ge,4
	JMP	_00200_DS_
	BTS	_Reg_SMGBuff,3
_00200_DS_:
;	.line	173; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	if(bit_C4) Reg_SMGBuff |= 0x10;
	JBTS	_Reg_SMG_Ge,2
	JMP	_00202_DS_
	BTS	_Reg_SMGBuff,4
_00202_DS_:
;	.line	174; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	if(bit_F4) Reg_SMGBuff |= 0x20;
	JBTS	_Reg_SMG_Ge,5
	JMP	_00204_DS_
	BTS	_Reg_SMGBuff,5
_00204_DS_:
;	.line	175; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	if(bit_K9) Reg_SMGBuff |= 0x40;
	JBTS	_Reg_SMG_Bz2,1
	JMP	_00206_DS_
	BTS	_Reg_SMGBuff,6
_00206_DS_:
;	.line	176; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	LEDRAM4 = Reg_SMGBuff;
	MOV	A,_Reg_SMGBuff
	MOV	_LEDRAM4,A
;	.line	178; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	Reg_SMGBuff = 0;
	CLR	_Reg_SMGBuff
;	.line	179; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	if(bit_K5) Reg_SMGBuff |= 0x01;
	JBTS	_Reg_SMG_Bz1,4
	JMP	_00208_DS_
	MOV	A,@0x01
	MOV	_Reg_SMGBuff,A
_00208_DS_:
;	.line	180; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	if(bit_K6) Reg_SMGBuff |= 0x02;
	JBTS	_Reg_SMG_Bz1,5
	JMP	_00210_DS_
	BTS	_Reg_SMGBuff,1
_00210_DS_:
;	.line	181; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	if(bit_K2) Reg_SMGBuff |= 0x04;
	JBTS	_Reg_SMG_Bz1,1
	JMP	_00212_DS_
	BTS	_Reg_SMGBuff,2
_00212_DS_:
;	.line	182; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	if(bit_K7) Reg_SMGBuff |= 0x08;
	JBTS	_Reg_SMG_Bz1,6
	JMP	_00214_DS_
	BTS	_Reg_SMGBuff,3
_00214_DS_:
;	.line	183; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	if(bit_G4) Reg_SMGBuff |= 0x10;
	JBTS	_Reg_SMG_Ge,6
	JMP	_00216_DS_
	BTS	_Reg_SMGBuff,4
_00216_DS_:
;	.line	184; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	if(bit_B4) Reg_SMGBuff |= 0x20;
	JBTS	_Reg_SMG_Ge,1
	JMP	_00218_DS_
	BTS	_Reg_SMGBuff,5
_00218_DS_:
;	.line	185; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	if(bit_A4) Reg_SMGBuff |= 0x40;
	JBTS	_Reg_SMG_Ge,0
	JMP	_00220_DS_
	BTS	_Reg_SMGBuff,6
_00220_DS_:
;	.line	186; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	LEDRAM5 = Reg_SMGBuff;
	MOV	A,_Reg_SMGBuff
	MOV	_LEDRAM5,A
;	.line	187; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	}
	RET	
; exit point of _file_led_scan

;***
;  pBlock Stats: dbName = C
;***
;has an exit
;functions called:
;   (_SCAN_NUM_TAB + 2)
;   (_SCAN_NUM_TAB + 3)
;   (_SCAN_NUM_TAB + 4)
;   (_SCAN_NUM_TAB + 5)
;   (_SCAN_NUM_TAB + 2)
;   (_SCAN_NUM_TAB + 3)
;   (_SCAN_NUM_TAB + 4)
;   (_SCAN_NUM_TAB + 5)
;1 compiler assigned register :
;   r0x1009
;; Starting pCode block
S_XC8M8632_LED__file_SMG_display	code
_file_SMG_display:	;Function start
; 2 exit points
;	.line	95; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	Reg_SMG_Qian.allBit = SCAN_NUM_TAB[1];
	CALL	(_SCAN_NUM_TAB + 2)
	MOV	r0x1009,A
;;gen.c:6913: size=0, offset=0, AOP_TYPE(res)=8
	MOV	A,r0x1009
	MOV	(_Reg_SMG_Qian + 0),A
;	.line	96; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	Reg_SMG_Bai.allBit	= SCAN_NUM_TAB[2];
	CALL	(_SCAN_NUM_TAB + 3)
	MOV	r0x1009,A
;;gen.c:6913: size=0, offset=0, AOP_TYPE(res)=8
	MOV	A,r0x1009
	MOV	(_Reg_SMG_Bai + 0),A
;	.line	97; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	Reg_SMG_Shi.allBit	= SCAN_NUM_TAB[3];
	CALL	(_SCAN_NUM_TAB + 4)
	MOV	r0x1009,A
;;gen.c:6913: size=0, offset=0, AOP_TYPE(res)=8
	MOV	A,r0x1009
	MOV	(_Reg_SMG_Shi + 0),A
;	.line	98; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	Reg_SMG_Ge.allBit	= SCAN_NUM_TAB[4];
	CALL	(_SCAN_NUM_TAB + 5)
	MOV	r0x1009,A
;;gen.c:6913: size=0, offset=0, AOP_TYPE(res)=8
	MOV	A,r0x1009
	MOV	(_Reg_SMG_Ge + 0),A
;;gen.c:6913: size=0, offset=0, AOP_TYPE(res)=8
;	.line	100; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	Reg_SMG_Bz1.allBit	= 0;
	CLR	(_Reg_SMG_Bz1 + 0)
;;gen.c:6913: size=0, offset=0, AOP_TYPE(res)=8
;	.line	101; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	Reg_SMG_Bz2.allBit	= 0;
	CLR	(_Reg_SMG_Bz2 + 0)
;	.line	102; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	}
	RET	
; exit point of _file_SMG_display

;***
;  pBlock Stats: dbName = C
;***
;has an exit
;; Starting pCode block
S_XC8M8632_LED__led_BD_init	code
_led_BD_init:	;Function start
; 2 exit points
;	.line	77; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	LEDCON = 0xe0;				 	//bit7:1使能 bit<6:5>:00-4*4,01-5*5,10-6*6,11-6*7
	MOV	A,@0xe0
	MOV	_LEDCON,A
;	.line	81; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	LEDDT = 0x3f;					//bit<6:0>:亮度控制
	MOV	A,@0x3f
	MOV	_LEDDT,A
;	.line	82; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	LEDRAM0 = 0;
	CLR	_LEDRAM0
;	.line	83; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	LEDRAM1 = 0;
	CLR	_LEDRAM1
;	.line	84; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	LEDRAM2 = 0;
	CLR	_LEDRAM2
;	.line	85; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	LEDRAM3 = 0;
	CLR	_LEDRAM3
;	.line	86; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	LEDRAM4 = 0;
	CLR	_LEDRAM4
;	.line	87; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	LEDRAM5 = 0;
	CLR	_LEDRAM5
;	.line	89; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	}
	RET	
; exit point of _led_BD_init

;***
;  pBlock Stats: dbName = C
;***
;has an exit
;; Starting pCode block
S_XC8M8632_LED__file_init	code
_file_init:	;Function start
; 2 exit points
;	.line	55; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	WDTCON = 0x00;			//WDT 
	CLR	_WDTCON
;	.line	56; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	TC0CON = 0x8f;			//TC0C  
	MOV	A,@0x8f
	MOV	_TC0CON,A
;	.line	57; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	TC0C = 6;				//4/16 * 8 * (256-6) = 500us
	MOV	A,@0x06
	MOV	_TC0C,A
;	.line	59; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	PORT5 = 0;				//P5
	CLR	_PORT5
;	.line	60; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	PORT6 = 0;				//P6
	CLR	_PORT6
;	.line	61; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	P5CON = 0x00;			//P5
	CLR	_P5CON
;	.line	62; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	P6CON = 0x00;			//P6
	CLR	_P6CON
;	.line	64; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	P5PH = 0xff;			//P55-P50
	MOV	A,@0xff
	MOV	_P5PH,A
;	.line	65; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	P5PD = 0xff;			//P55-P50
	MOV	A,@0xff
	MOV	_P5PD,A
;	.line	66; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	P6PH = 0xff;			//P67-P60
	MOV	A,@0xff
	MOV	_P6PH,A
;	.line	67; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	P6PD = 0xff;			//P67-P60
	MOV	A,@0xff
	MOV	_P6PD,A
;	.line	69; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	INTE1 = 0x01;			//
	MOV	A,@0x01
	MOV	_INTE1,A
;	.line	70; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	INTF1 = 0x0;			//
	CLR	_INTF1
;	.line	71; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	}
	RET	
; exit point of _file_init

;***
;  pBlock Stats: dbName = C
;***
;has an exit
;; Starting pCode block
S_XC8M8632_LED__file_clrRam	code
_file_clrRam:	;Function start
; 2 exit points
;	.line	46; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	for(RSR=0x00;RSR<0xAF;RSR++)	//					
	CLR	_RSR
_00114_DS_:
	MOV	A,@0xaf
	SUB	A,_RSR
	JBTC	STATUS,0
	JMP	_00112_DS_
;	.line	47; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	{IAR = 0;}
	CLR	_IAR
;	.line	46; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	for(RSR=0x00;RSR<0xAF;RSR++)	//					
	INC	_RSR
	JMP	_00114_DS_
_00112_DS_:
;	.line	48; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	IAR = 0;
	CLR	_IAR
;	.line	49; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	}
	RET	
; exit point of _file_clrRam


;	code size estimation:
;	  243+    0 =   243 instructions (  486 byte)

	end
