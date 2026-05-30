;--------------------------------------------------------
; File Created by SLCC : free open source ANSI-C Compiler
; Version 3.6.0 #Sep 28 2025 (MSVC)
;--------------------------------------------------------
; SL port for the RISC core
;--------------------------------------------------------
;	.file	"D:\Îù½ÜÎ¢\XC8M8632_DEMO-V1.2\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\1_PWMANDIPWM\FILE_PWM.C"
	list	p=XC8M8632
	radix dec
	include "XC8M8632.inc"
;--------------------------------------------------------
; external declarations
;--------------------------------------------------------
	extern	_file_project_init
	extern	_file_Timer
	extern	_file_scanKey
	extern	_file_keyDeal
	extern	_file_SLEEP
	extern	_file_CAP
	extern	_file_CAP_lvbo
	extern	_file_UART
	extern	_file_UART_DATE
	extern	_file_UART_TXD
	extern	_file_adcSet
	extern	_file_adc_start
	extern	_file_INT
	extern	_file_IDLEWake_slep
	extern	_file_CMP
	extern	_file_LED
	extern	_file_RTC
	extern	_file_LCD
	extern	_file_display
	extern	_file_led_out
	extern	_EEPROM_WRITE_BYTE
	extern	_EEPROM_READ_BYTE
	extern	_file_clr_allseg
	extern	_delayMs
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
	global	_file_PWM
	global	_file_init
	global	_file_clrRam
	global	_int_isr
	global	_main
	global	_flag_mode
	global	_flag_key
	global	_n
	global	_n1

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
UD_FILE_PWM_0	udata
_flag_mode	res	1

UD_FILE_PWM_1	udata
_flag_key	res	1

;--------------------------------------------------------
; absolute symbol definitions
;--------------------------------------------------------
;--------------------------------------------------------
; compiler-defined variables
;--------------------------------------------------------
UDL_FILE_PWM_0	udata
r0x1002	res	1
;--------------------------------------------------------
; initialized data
;--------------------------------------------------------

ID_FILE_PWM_0	idata
_n
	add 0x182,a
	db	0x00


ID_FILE_PWM_1	idata
_n1
	add 0x182,a
	db	0x00


;@Allocation info for local variables in function 'int_isr'
;@int_isr file_clrRam               Allocated to registers ;size:2
;@int_isr file_init                 Allocated to registers ;size:2
;@int_isr file_project_init         Allocated to registers ;size:2
;@int_isr file_PWM                  Allocated to registers ;size:2
;@int_isr file_Timer                Allocated to registers ;size:2
;@int_isr file_scanKey              Allocated to registers ;size:2
;@int_isr file_keyDeal              Allocated to registers ;size:2
;@int_isr file_SLEEP                Allocated to registers ;size:2
;@int_isr file_CAP                  Allocated to registers ;size:2
;@int_isr file_CAP_lvbo             Allocated to registers ;size:2
;@int_isr file_UART                 Allocated to registers ;size:2
;@int_isr file_UART_DATE            Allocated to registers ;size:2
;@int_isr file_UART_TXD             Allocated to registers ;size:2
;@int_isr file_adcSet               Allocated to registers ;size:2
;@int_isr file_adc_start            Allocated to registers ;size:2
;@int_isr file_INT                  Allocated to registers ;size:2
;@int_isr file_IDLEWake_slep        Allocated to registers ;size:2
;@int_isr file_CMP                  Allocated to registers ;size:2
;@int_isr file_LED                  Allocated to registers ;size:2
;@int_isr file_RTC                  Allocated to registers ;size:2
;@int_isr file_LCD                  Allocated to registers ;size:2
;@int_isr file_display              Allocated to registers ;size:2
;@int_isr file_led_out              Allocated to registers ;size:2
;@int_isr EEPROM_WRITE_BYTE         Allocated to registers ;size:2
;@int_isr EEPROM_READ_BYTE          Allocated to registers ;size:2
;@int_isr file_clr_allseg           Allocated to registers ;size:2
;@int_isr delayMs                   Allocated to registers ;size:2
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
;@int_isr flag_mode                 Allocated to registers ;size:1
;@int_isr flag_key                  Allocated to registers ;size:1
;@int_isr n                         Allocated to registers ;size:1
;@int_isr n1                        Allocated to registers ;size:1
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
;	.line	35; D:\Îù½ÜÎ¢\XC8M8632_DEMO-V1.2\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\1_PWMANDIPWM\FILE_PWM.C	__asm__("org 0x08");	//ÖÐ¶ÏÈë¿ÚµØÖ·
	org	0x08
;	.line	37; D:\Îù½ÜÎ¢\XC8M8632_DEMO-V1.2\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\1_PWMANDIPWM\FILE_PWM.C	if(TC0IF)				//bit0:TC0IFÇå0
	JBTS	_INTF1bits,0
	JMP	_00106_DS_
;	.line	39; D:\Îù½ÜÎ¢\XC8M8632_DEMO-V1.2\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\1_PWMANDIPWM\FILE_PWM.C	INTF1 = 0xfe;
	MOV	A,@0xfe
	MOV	_INTF1,A
;	.line	40; D:\Îù½ÜÎ¢\XC8M8632_DEMO-V1.2\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\1_PWMANDIPWM\FILE_PWM.C	bit_time_1ms = 1;
	BTS	_flag_mode,2
;	.line	41; D:\Îù½ÜÎ¢\XC8M8632_DEMO-V1.2\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\1_PWMANDIPWM\FILE_PWM.C	TC0C += data_tc0;
	MOV	A,@0x9c
	ADD	_TC0C,A
_00106_DS_:
;	.line	45; D:\Îù½ÜÎ¢\XC8M8632_DEMO-V1.2\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\1_PWMANDIPWM\FILE_PWM.C	if(TC1IF)				//bit1:TC1IFÇå0
	JBTS	_INTF1bits,1
	JMP	_00110_DS_
;	.line	47; D:\Îù½ÜÎ¢\XC8M8632_DEMO-V1.2\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\1_PWMANDIPWM\FILE_PWM.C	INTF1 = 0xfd;		
	MOV	A,@0xfd
	MOV	_INTF1,A
;	.line	48; D:\Îù½ÜÎ¢\XC8M8632_DEMO-V1.2\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\1_PWMANDIPWM\FILE_PWM.C	n++;
	INC	_n
;;swapping arguments (AOP_TYPEs 1/3)
;	.line	49; D:\Îù½ÜÎ¢\XC8M8632_DEMO-V1.2\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\1_PWMANDIPWM\FILE_PWM.C	if(n>20)
	MOV	A,@0x15
	SUB	A,_n
	JBTS	STATUS,0
	JMP	_00110_DS_
;	.line	51; D:\Îù½ÜÎ¢\XC8M8632_DEMO-V1.2\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\1_PWMANDIPWM\FILE_PWM.C	n = 0;		
	CLR	_n
;	.line	52; D:\Îù½ÜÎ¢\XC8M8632_DEMO-V1.2\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\1_PWMANDIPWM\FILE_PWM.C	PORT6_2 = !PORT6_2;
	CLR	r0x1002
	JBTC	_PORT6bits,2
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
	BTC	_PORT6bits,2
	JBTC	STATUS,0
	BTS	_PORT6bits,2
_00110_DS_:
;	.line	56; D:\Îù½ÜÎ¢\XC8M8632_DEMO-V1.2\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\1_PWMANDIPWM\FILE_PWM.C	if(TC2IF)				//bit2:TC2IFÇå0
	JBTS	_INTF1bits,2
	JMP	_00112_DS_
;	.line	58; D:\Îù½ÜÎ¢\XC8M8632_DEMO-V1.2\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\1_PWMANDIPWM\FILE_PWM.C	INTF1 = 0xfb;
	MOV	A,@0xfb
	MOV	_INTF1,A
_00112_DS_:
;	.line	62; D:\Îù½ÜÎ¢\XC8M8632_DEMO-V1.2\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\1_PWMANDIPWM\FILE_PWM.C	if(PWM2DTIF)			//bit7:PWM2DTIFÇå0
	JBTS	_INTF0bits,7
	JMP	END_OF_INTERRUPT
;	.line	64; D:\Îù½ÜÎ¢\XC8M8632_DEMO-V1.2\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\1_PWMANDIPWM\FILE_PWM.C	INTF0 = 0x7f;
	MOV	A,@0x7f
	MOV	_INTF0,A
;	.line	67; D:\Îù½ÜÎ¢\XC8M8632_DEMO-V1.2\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\1_PWMANDIPWM\FILE_PWM.C	}
END_OF_INTERRUPT:
	RETI	

;--------------------------------------------------------
; code
;--------------------------------------------------------
code_FILE_PWM	code
;***
;  pBlock Stats: dbName = M
;***
;has an exit
;functions called:
;   _file_clrRam
;   _file_init
;   _file_PWM
;   _file_clrRam
;   _file_init
;   _file_PWM
;; Starting pCode block
S_FILE_PWM__main	code
_main:	;Function start
; 2 exit points
;	.line	129; D:\Îù½ÜÎ¢\XC8M8632_DEMO-V1.2\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\1_PWMANDIPWM\FILE_PWM.C	file_clrRam();			//ÇåRAM
	CALL	_file_clrRam
;	.line	130; D:\Îù½ÜÎ¢\XC8M8632_DEMO-V1.2\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\1_PWMANDIPWM\FILE_PWM.C	file_init();			//io¼Ä´æÆ÷³õÊ¼»¯
	CALL	_file_init
;	.line	131; D:\Îù½ÜÎ¢\XC8M8632_DEMO-V1.2\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\1_PWMANDIPWM\FILE_PWM.C	file_PWM();				//PWMÉèÖÃ
	CALL	_file_PWM
;	.line	132; D:\Îù½ÜÎ¢\XC8M8632_DEMO-V1.2\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\1_PWMANDIPWM\FILE_PWM.C	EI();					//´ò¿ª×ÜÖÐ¶Ï
	ei	
_00136_DS_:
;	.line	135; D:\Îù½ÜÎ¢\XC8M8632_DEMO-V1.2\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\1_PWMANDIPWM\FILE_PWM.C	CWDT();
	CWDT	
;	.line	136; D:\Îù½ÜÎ¢\XC8M8632_DEMO-V1.2\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\1_PWMANDIPWM\FILE_PWM.C	NOP();
	nop	
;	.line	137; D:\Îù½ÜÎ¢\XC8M8632_DEMO-V1.2\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\1_PWMANDIPWM\FILE_PWM.C	NOP();
	nop	
	JMP	_00136_DS_
;	.line	139; D:\Îù½ÜÎ¢\XC8M8632_DEMO-V1.2\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\1_PWMANDIPWM\FILE_PWM.C	}
	RET	
; exit point of _main

;***
;  pBlock Stats: dbName = C
;***
;has an exit
;; Starting pCode block
S_FILE_PWM__file_PWM	code
_file_PWM:	;Function start
; 2 exit points
;	.line	112; D:\Îù½ÜÎ¢\XC8M8632_DEMO-V1.2\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\1_PWMANDIPWM\FILE_PWM.C	TC1PRDL = 0x20;			//PWM1/2/3ÖÜÆÚµÍ8Î» 4000=fa0
	MOV	A,@0x20
	MOV	_TC1PRDL,A
;	.line	113; D:\Îù½ÜÎ¢\XC8M8632_DEMO-V1.2\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\1_PWMANDIPWM\FILE_PWM.C	TC1PRDTH = 0x33;		//PWM1/2/3ÖÜÆÚ¸ßËÄÎ»,PWM3Õ¼¿Õ±È¸ß4Î»
	MOV	A,@0x33
	MOV	_TC1PRDTH,A
;	.line	114; D:\Îù½ÜÎ¢\XC8M8632_DEMO-V1.2\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\1_PWMANDIPWM\FILE_PWM.C	PWM1DTL = 0x64;			//PWM1Õ¼¿Õ±ÈµÍ8Î» 3000=bb8
	MOV	A,@0x64
	MOV	_PWM1DTL,A
;	.line	115; D:\Îù½ÜÎ¢\XC8M8632_DEMO-V1.2\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\1_PWMANDIPWM\FILE_PWM.C	PWM2DTL = 0x64;			//PWM2Õ¼¿Õ±ÈµÍ8Î» 2000=7d0
	MOV	A,@0x64
	MOV	_PWM2DTL,A
;	.line	116; D:\Îù½ÜÎ¢\XC8M8632_DEMO-V1.2\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\1_PWMANDIPWM\FILE_PWM.C	PWM3DTL = 0x64;			//PWM3Õ¼¿Õ±ÈµÍ8Î» 1000=3e8
	MOV	A,@0x64
	MOV	_PWM3DTL,A
;	.line	117; D:\Îù½ÜÎ¢\XC8M8632_DEMO-V1.2\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\1_PWMANDIPWM\FILE_PWM.C	PWM21DTH = 0x11;		//PWM2/1Õ¼¿Õ±È¸ß4Î»
	MOV	A,@0x11
	MOV	_PWM21DTH,A
;	.line	118; D:\Îù½ÜÎ¢\XC8M8632_DEMO-V1.2\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\1_PWMANDIPWM\FILE_PWM.C	PWMCON1 = 0x07;			//bit<6:4>=0/1:pwm3-P63/51,pwm2-P61/52,pwm1-P60/53
	MOV	A,@0x07
	MOV	_PWMCON1,A
;	.line	120; D:\Îù½ÜÎ¢\XC8M8632_DEMO-V1.2\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\1_PWMANDIPWM\FILE_PWM.C	TC1CON = 0x90;			//bit4:0:Fcpu  1:Fosc(²»Ëãclocks·ÖÆµ)
	MOV	A,@0x90
	MOV	_TC1CON,A
;	.line	123; D:\Îù½ÜÎ¢\XC8M8632_DEMO-V1.2\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\1_PWMANDIPWM\FILE_PWM.C	}
	RET	
; exit point of _file_PWM

;***
;  pBlock Stats: dbName = C
;***
;has an exit
;; Starting pCode block
S_FILE_PWM__file_init	code
_file_init:	;Function start
; 2 exit points
;	.line	82; D:\Îù½ÜÎ¢\XC8M8632_DEMO-V1.2\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\1_PWMANDIPWM\FILE_PWM.C	DI();
	di	
;	.line	83; D:\Îù½ÜÎ¢\XC8M8632_DEMO-V1.2\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\1_PWMANDIPWM\FILE_PWM.C	WDTCON = 0;				//close WDT
	CLR	_WDTCON
;	.line	84; D:\Îù½ÜÎ¢\XC8M8632_DEMO-V1.2\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\1_PWMANDIPWM\FILE_PWM.C	TC0C = data_tc0;		//(256-TC0C) * clocks/Fosc * TC0·ÖÆµ
	MOV	A,@0x9c
	MOV	_TC0C,A
;	.line	85; D:\Îù½ÜÎ¢\XC8M8632_DEMO-V1.2\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\1_PWMANDIPWM\FILE_PWM.C	TC0CON = 0x89;			//bit5=0,P62ÎªÊä³ö¿Ú
	MOV	A,@0x89
	MOV	_TC0CON,A
;	.line	87; D:\Îù½ÜÎ¢\XC8M8632_DEMO-V1.2\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\1_PWMANDIPWM\FILE_PWM.C	PORT5 = 0x00;			//P5¿ÚÊä³öµÍ
	CLR	_PORT5
;	.line	88; D:\Îù½ÜÎ¢\XC8M8632_DEMO-V1.2\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\1_PWMANDIPWM\FILE_PWM.C	PORT6 = 0x00;			//P6
	CLR	_PORT6
;	.line	90; D:\Îù½ÜÎ¢\XC8M8632_DEMO-V1.2\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\1_PWMANDIPWM\FILE_PWM.C	P5CON = 0x00;			//P5¿ÚÉèÎªÊä³ö 0:out 1:in
	CLR	_P5CON
;	.line	91; D:\Îù½ÜÎ¢\XC8M8632_DEMO-V1.2\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\1_PWMANDIPWM\FILE_PWM.C	P6CON = 0x00;			//P6
	CLR	_P6CON
;	.line	93; D:\Îù½ÜÎ¢\XC8M8632_DEMO-V1.2\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\1_PWMANDIPWM\FILE_PWM.C	P5PH = 0xff;			//P5ÉÏÀ­ 0:enadle 
	MOV	A,@0xff
	MOV	_P5PH,A
;	.line	94; D:\Îù½ÜÎ¢\XC8M8632_DEMO-V1.2\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\1_PWMANDIPWM\FILE_PWM.C	P6PH = 0xff;			//P6
	MOV	A,@0xff
	MOV	_P6PH,A
;	.line	96; D:\Îù½ÜÎ¢\XC8M8632_DEMO-V1.2\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\1_PWMANDIPWM\FILE_PWM.C	P5PD = 0xff;			//P5ÏÂÀ­ 0:enadle
	MOV	A,@0xff
	MOV	_P5PD,A
;	.line	97; D:\Îù½ÜÎ¢\XC8M8632_DEMO-V1.2\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\1_PWMANDIPWM\FILE_PWM.C	P6PD = 0xff;			//P6
	MOV	A,@0xff
	MOV	_P6PD,A
;	.line	99; D:\Îù½ÜÎ¢\XC8M8632_DEMO-V1.2\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\1_PWMANDIPWM\FILE_PWM.C	INTE1 = 0x07;			//bit2:TC2ÖÐ¶Ï  bit1:TC1ÖÐ¶Ï bit0:TC0ÖÐ¶Ï
	MOV	A,@0x07
	MOV	_INTE1,A
;	.line	100; D:\Îù½ÜÎ¢\XC8M8632_DEMO-V1.2\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\1_PWMANDIPWM\FILE_PWM.C	INTE0 = 0x80;			//bit7:PWM2Õ¼¿Õ±ÈÖÐ¶Ï
	MOV	A,@0x80
	MOV	_INTE0,A
;	.line	101; D:\Îù½ÜÎ¢\XC8M8632_DEMO-V1.2\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\1_PWMANDIPWM\FILE_PWM.C	INTF1 = 0;
	CLR	_INTF1
;	.line	102; D:\Îù½ÜÎ¢\XC8M8632_DEMO-V1.2\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\1_PWMANDIPWM\FILE_PWM.C	INTF0 = 0;
	CLR	_INTF0
;	.line	103; D:\Îù½ÜÎ¢\XC8M8632_DEMO-V1.2\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\1_PWMANDIPWM\FILE_PWM.C	}
	RET	
; exit point of _file_init

;***
;  pBlock Stats: dbName = C
;***
;has an exit
;; Starting pCode block
S_FILE_PWM__file_clrRam	code
_file_clrRam:	;Function start
; 2 exit points
;	.line	73; D:\Îù½ÜÎ¢\XC8M8632_DEMO-V1.2\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\1_PWMANDIPWM\FILE_PWM.C	for(RSR = 0x00;RSR < 0xAF;RSR++)	//ÇåÁã BANK0 RAM 
	CLR	_RSR
_00122_DS_:
	MOV	A,@0xaf
	SUB	A,_RSR
	JBTC	STATUS,0
	JMP	_00120_DS_
;	.line	74; D:\Îù½ÜÎ¢\XC8M8632_DEMO-V1.2\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\1_PWMANDIPWM\FILE_PWM.C	{IAR = 0;}
	CLR	_IAR
;	.line	73; D:\Îù½ÜÎ¢\XC8M8632_DEMO-V1.2\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\1_PWMANDIPWM\FILE_PWM.C	for(RSR = 0x00;RSR < 0xAF;RSR++)	//ÇåÁã BANK0 RAM 
	INC	_RSR
	JMP	_00122_DS_
_00120_DS_:
;	.line	75; D:\Îù½ÜÎ¢\XC8M8632_DEMO-V1.2\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\1_PWMANDIPWM\FILE_PWM.C	IAR = 0;
	CLR	_IAR
;	.line	76; D:\Îù½ÜÎ¢\XC8M8632_DEMO-V1.2\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\1_PWMANDIPWM\FILE_PWM.C	}
	RET	
; exit point of _file_clrRam


;	code size estimation:
;	   95+    0 =    95 instructions (  190 byte)

	end
