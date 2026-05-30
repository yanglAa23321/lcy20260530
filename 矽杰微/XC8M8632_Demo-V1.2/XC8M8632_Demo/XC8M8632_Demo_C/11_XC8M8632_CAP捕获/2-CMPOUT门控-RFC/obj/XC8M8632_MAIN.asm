;--------------------------------------------------------
; File Created by SLCC : free open source ANSI-C Compiler
; Version 3.6.0 #Feb  6 2025 (MSVC)
;--------------------------------------------------------
; SL port for the RISC core
;--------------------------------------------------------
;	.file	"F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\11_XC8M8632_CAP捕获\2-CMPOUT门控-RFC\XC8M8632_MAIN.C"
	list	p=XC8M8632
	radix dec
	include "XC8M8632.inc"
;--------------------------------------------------------
; external declarations
;--------------------------------------------------------
	extern	_file_adcSet
	extern	_file_adc_start
	extern	_delay
	extern	_File_UART_TX
	extern	_file_CAP
	extern	_file_discharge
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
	extern	_R_UART_TX_BUF
	extern	_R_UART_TX_CNT
	extern	_R_UART_TX_DELAY
	extern	_reg_CMP_L
	extern	_reg_CMP_H
	extern	_flag_mode
	extern	_flag_key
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
	global	_file_init
	global	_file_clrRam
	global	_int_isr
	global	_main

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
;--------------------------------------------------------
; absolute symbol definitions
;--------------------------------------------------------
;--------------------------------------------------------
; compiler-defined variables
;--------------------------------------------------------
;--------------------------------------------------------
; initialized data
;--------------------------------------------------------

;@Allocation info for local variables in function 'int_isr'
;@int_isr file_clrRam               Allocated to registers ;size:2
;@int_isr file_init                 Allocated to registers ;size:2
;@int_isr file_adcSet               Allocated to registers ;size:2
;@int_isr file_adc_start            Allocated to registers ;size:2
;@int_isr delay                     Allocated to registers ;size:2
;@int_isr File_UART_TX              Allocated to registers ;size:2
;@int_isr file_CAP                  Allocated to registers ;size:2
;@int_isr file_discharge            Allocated to registers ;size:2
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
;@int_isr R_UART_TX_BUF             Allocated to registers ;size:1
;@int_isr R_UART_TX_CNT             Allocated to registers ;size:1
;@int_isr R_UART_TX_DELAY           Allocated to registers ;size:1
;@int_isr reg_CMP_L                 Allocated to registers ;size:1
;@int_isr reg_CMP_H                 Allocated to registers ;size:1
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
;; Starting pCode block
_int_isr:	;Function start
; 0 exit points
;	.line	21; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\11_XC8M8632_CAP捕获\2-CMPOUT门控-RFC\XC8M8632_MAIN.C	__asm__("org 0x08");	//中断入口地址
	org	0x08
;	.line	23; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\11_XC8M8632_CAP捕获\2-CMPOUT门控-RFC\XC8M8632_MAIN.C	if(TC0IF)				//bit0:TC0IF清0
	JBTS	_INTF1bits,0
	JMP	_00106_DS_
;	.line	25; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\11_XC8M8632_CAP捕获\2-CMPOUT门控-RFC\XC8M8632_MAIN.C	INTF1 = 0xfe;
	MOV	A,@0xfe
	MOV	_INTF1,A
_00106_DS_:
;	.line	29; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\11_XC8M8632_CAP捕获\2-CMPOUT门控-RFC\XC8M8632_MAIN.C	if(CMPIF)				//bit5:CMPIF清0
	JBTS	_INTF0bits,5
	JMP	END_OF_INTERRUPT
;	.line	31; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\11_XC8M8632_CAP捕获\2-CMPOUT门控-RFC\XC8M8632_MAIN.C	INTF0 = 0xdf;
	MOV	A,@0xdf
	MOV	_INTF0,A
;	.line	33; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\11_XC8M8632_CAP捕获\2-CMPOUT门控-RFC\XC8M8632_MAIN.C	if(CMPOUT == 0)		//是否停止计数	
	JBTC	_CMPCON0bits,6
	JMP	END_OF_INTERRUPT
;	.line	35; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\11_XC8M8632_CAP捕获\2-CMPOUT门控-RFC\XC8M8632_MAIN.C	reg_CMP_L = TPRE;
	MOV	A,_TPRE
	MOV	_reg_CMP_L,A
;	.line	36; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\11_XC8M8632_CAP捕获\2-CMPOUT门控-RFC\XC8M8632_MAIN.C	reg_CMP_H = TC0C;		//取值
	MOV	A,_TC0C
	MOV	_reg_CMP_H,A
;	.line	38; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\11_XC8M8632_CAP捕获\2-CMPOUT门控-RFC\XC8M8632_MAIN.C	bit_cmp = 1;
	BTS	_flag_mode,0
;	.line	40; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\11_XC8M8632_CAP捕获\2-CMPOUT门控-RFC\XC8M8632_MAIN.C	EXINTCON = 0x0;			//采一次后禁止
	CLR	_EXINTCON
;	.line	41; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\11_XC8M8632_CAP捕获\2-CMPOUT门控-RFC\XC8M8632_MAIN.C	INTE0 = 0x00;
	CLR	_INTE0
;	.line	43; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\11_XC8M8632_CAP捕获\2-CMPOUT门控-RFC\XC8M8632_MAIN.C	TC0PTEN = 0;			//关分频清除计数
	BTC	_TC0CONbits,3
;	.line	44; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\11_XC8M8632_CAP捕获\2-CMPOUT门控-RFC\XC8M8632_MAIN.C	TC0PTEN = 1;
	BTS	_TC0CONbits,3
;	.line	45; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\11_XC8M8632_CAP捕获\2-CMPOUT门控-RFC\XC8M8632_MAIN.C	TC0C = 0;			
	CLR	_TC0C
;	.line	48; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\11_XC8M8632_CAP捕获\2-CMPOUT门控-RFC\XC8M8632_MAIN.C	}
END_OF_INTERRUPT:
	RETI	

;--------------------------------------------------------
; code
;--------------------------------------------------------
code_XC8M8632_MAIN	code
;***
;  pBlock Stats: dbName = M
;***
;has an exit
;functions called:
;   _file_clrRam
;   _file_init
;   _file_CAP
;   _File_UART_TX
;   _File_UART_TX
;   _File_UART_TX
;   _File_UART_TX
;   _file_discharge
;   _file_clrRam
;   _file_init
;   _file_CAP
;   _File_UART_TX
;   _File_UART_TX
;   _File_UART_TX
;   _File_UART_TX
;   _file_discharge
;; Starting pCode block
S_XC8M8632_MAIN__main	code
_main:	;Function start
; 2 exit points
;	.line	90; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\11_XC8M8632_CAP捕获\2-CMPOUT门控-RFC\XC8M8632_MAIN.C	file_clrRam();			//清RAM
	CALL	_file_clrRam
;	.line	91; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\11_XC8M8632_CAP捕获\2-CMPOUT门控-RFC\XC8M8632_MAIN.C	file_init();			//io寄存器初始化
	CALL	_file_init
;	.line	92; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\11_XC8M8632_CAP捕获\2-CMPOUT门控-RFC\XC8M8632_MAIN.C	file_CAP();				//CAP初始化
	CALL	_file_CAP
;	.line	93; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\11_XC8M8632_CAP捕获\2-CMPOUT门控-RFC\XC8M8632_MAIN.C	EI();					//打开总中断
	ei	
_00130_DS_:
;	.line	96; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\11_XC8M8632_CAP捕获\2-CMPOUT门控-RFC\XC8M8632_MAIN.C	CWDT();	
	CWDT	
;	.line	97; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\11_XC8M8632_CAP捕获\2-CMPOUT门控-RFC\XC8M8632_MAIN.C	PORT6_5 = 0;
	BTC	_PORT6bits,5
;	.line	98; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\11_XC8M8632_CAP捕获\2-CMPOUT门控-RFC\XC8M8632_MAIN.C	if(bit_cmp)
	JBTS	_flag_mode,0
	JMP	_00130_DS_
;	.line	100; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\11_XC8M8632_CAP捕获\2-CMPOUT门控-RFC\XC8M8632_MAIN.C	bit_cmp = 0;
	BTC	_flag_mode,0
;	.line	102; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\11_XC8M8632_CAP捕获\2-CMPOUT门控-RFC\XC8M8632_MAIN.C	R_UART_TX_BUF = 0x11;
	MOV	A,@0x11
	MOV	_R_UART_TX_BUF,A
;	.line	103; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\11_XC8M8632_CAP捕获\2-CMPOUT门控-RFC\XC8M8632_MAIN.C	File_UART_TX();
	CALL	_File_UART_TX
;	.line	104; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\11_XC8M8632_CAP捕获\2-CMPOUT门控-RFC\XC8M8632_MAIN.C	R_UART_TX_BUF = reg_CMP_H;//捕获高8位
	MOV	A,_reg_CMP_H
	MOV	_R_UART_TX_BUF,A
;	.line	105; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\11_XC8M8632_CAP捕获\2-CMPOUT门控-RFC\XC8M8632_MAIN.C	File_UART_TX();
	CALL	_File_UART_TX
;	.line	106; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\11_XC8M8632_CAP捕获\2-CMPOUT门控-RFC\XC8M8632_MAIN.C	R_UART_TX_BUF = reg_CMP_L;//捕获低8位
	MOV	A,_reg_CMP_L
	MOV	_R_UART_TX_BUF,A
;	.line	107; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\11_XC8M8632_CAP捕获\2-CMPOUT门控-RFC\XC8M8632_MAIN.C	File_UART_TX();
	CALL	_File_UART_TX
;	.line	108; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\11_XC8M8632_CAP捕获\2-CMPOUT门控-RFC\XC8M8632_MAIN.C	R_UART_TX_BUF = 0xaa;
	MOV	A,@0xaa
	MOV	_R_UART_TX_BUF,A
;	.line	109; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\11_XC8M8632_CAP捕获\2-CMPOUT门控-RFC\XC8M8632_MAIN.C	File_UART_TX();
	CALL	_File_UART_TX
;	.line	111; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\11_XC8M8632_CAP捕获\2-CMPOUT门控-RFC\XC8M8632_MAIN.C	file_discharge();	//放电
	CALL	_file_discharge
;	.line	113; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\11_XC8M8632_CAP捕获\2-CMPOUT门控-RFC\XC8M8632_MAIN.C	TC0C = 0;
	CLR	_TC0C
;	.line	114; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\11_XC8M8632_CAP捕获\2-CMPOUT门控-RFC\XC8M8632_MAIN.C	TC0PTEN = 0;		//关分频清除计数
	BTC	_TC0CONbits,3
;	.line	115; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\11_XC8M8632_CAP捕获\2-CMPOUT门控-RFC\XC8M8632_MAIN.C	TC0PTEN = 1;
	BTS	_TC0CONbits,3
;	.line	117; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\11_XC8M8632_CAP捕获\2-CMPOUT门控-RFC\XC8M8632_MAIN.C	EXINTCON = 0x02;	//放电完成后打开
	MOV	A,@0x02
	MOV	_EXINTCON,A
;	.line	118; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\11_XC8M8632_CAP捕获\2-CMPOUT门控-RFC\XC8M8632_MAIN.C	INTE0 = 0x20;	
	MOV	A,@0x20
	MOV	_INTE0,A
	JMP	_00130_DS_
;	.line	121; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\11_XC8M8632_CAP捕获\2-CMPOUT门控-RFC\XC8M8632_MAIN.C	}
	RET	
; exit point of _main

;***
;  pBlock Stats: dbName = C
;***
;has an exit
;; Starting pCode block
S_XC8M8632_MAIN__file_init	code
_file_init:	;Function start
; 2 exit points
;	.line	63; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\11_XC8M8632_CAP捕获\2-CMPOUT门控-RFC\XC8M8632_MAIN.C	DI();
	di	
;	.line	64; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\11_XC8M8632_CAP捕获\2-CMPOUT门控-RFC\XC8M8632_MAIN.C	WDTCON = 0;				//close WDT
	CLR	_WDTCON
;	.line	65; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\11_XC8M8632_CAP捕获\2-CMPOUT门控-RFC\XC8M8632_MAIN.C	TC0CON = 0x00;			//bit5=0,P62为输出口
	CLR	_TC0CON
;	.line	67; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\11_XC8M8632_CAP捕获\2-CMPOUT门控-RFC\XC8M8632_MAIN.C	PORT5 = 0x00;			//P5口输出低
	CLR	_PORT5
;	.line	68; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\11_XC8M8632_CAP捕获\2-CMPOUT门控-RFC\XC8M8632_MAIN.C	PORT6 = 0x00;			//P6
	CLR	_PORT6
;	.line	70; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\11_XC8M8632_CAP捕获\2-CMPOUT门控-RFC\XC8M8632_MAIN.C	P5CON = 0x00;			//P5口设为输出 0:out 1:in  
	CLR	_P5CON
;	.line	71; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\11_XC8M8632_CAP捕获\2-CMPOUT门控-RFC\XC8M8632_MAIN.C	P6CON = 0x00;			//P6 
	CLR	_P6CON
;	.line	73; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\11_XC8M8632_CAP捕获\2-CMPOUT门控-RFC\XC8M8632_MAIN.C	P5PH = 0xff;			//P5上拉 0:enadle 
	MOV	A,@0xff
	MOV	_P5PH,A
;	.line	74; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\11_XC8M8632_CAP捕获\2-CMPOUT门控-RFC\XC8M8632_MAIN.C	P6PH = 0xff;			//P6
	MOV	A,@0xff
	MOV	_P6PH,A
;	.line	76; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\11_XC8M8632_CAP捕获\2-CMPOUT门控-RFC\XC8M8632_MAIN.C	P5PD = 0xff;			//P5下拉 0:enadle
	MOV	A,@0xff
	MOV	_P5PD,A
;	.line	77; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\11_XC8M8632_CAP捕获\2-CMPOUT门控-RFC\XC8M8632_MAIN.C	P6PD = 0xff;			//P6
	MOV	A,@0xff
	MOV	_P6PD,A
;	.line	79; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\11_XC8M8632_CAP捕获\2-CMPOUT门控-RFC\XC8M8632_MAIN.C	INTE1 = 0x00;			//bit0:TC0中断
	CLR	_INTE1
;	.line	80; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\11_XC8M8632_CAP捕获\2-CMPOUT门控-RFC\XC8M8632_MAIN.C	INTE0 = 0x20;			//bit5:CMP
	MOV	A,@0x20
	MOV	_INTE0,A
;	.line	81; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\11_XC8M8632_CAP捕获\2-CMPOUT门控-RFC\XC8M8632_MAIN.C	INTF1 = 0;
	CLR	_INTF1
;	.line	82; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\11_XC8M8632_CAP捕获\2-CMPOUT门控-RFC\XC8M8632_MAIN.C	INTF0 = 0;
	CLR	_INTF0
;	.line	83; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\11_XC8M8632_CAP捕获\2-CMPOUT门控-RFC\XC8M8632_MAIN.C	}
	RET	
; exit point of _file_init

;***
;  pBlock Stats: dbName = C
;***
;has an exit
;; Starting pCode block
S_XC8M8632_MAIN__file_clrRam	code
_file_clrRam:	;Function start
; 2 exit points
;	.line	54; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\11_XC8M8632_CAP捕获\2-CMPOUT门控-RFC\XC8M8632_MAIN.C	for(RSR = 0x00;RSR < 0xAF;RSR++)	//清零 BANK0 RAM 
	CLR	_RSR
_00118_DS_:
	MOV	A,@0xaf
	SUB	A,_RSR
	JBTC	STATUS,0
	JMP	_00116_DS_
;	.line	55; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\11_XC8M8632_CAP捕获\2-CMPOUT门控-RFC\XC8M8632_MAIN.C	{IAR = 0;}
	CLR	_IAR
;	.line	54; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\11_XC8M8632_CAP捕获\2-CMPOUT门控-RFC\XC8M8632_MAIN.C	for(RSR = 0x00;RSR < 0xAF;RSR++)	//清零 BANK0 RAM 
	INC	_RSR
	JMP	_00118_DS_
_00116_DS_:
;	.line	56; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\11_XC8M8632_CAP捕获\2-CMPOUT门控-RFC\XC8M8632_MAIN.C	IAR = 0;
	CLR	_IAR
;	.line	57; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\11_XC8M8632_CAP捕获\2-CMPOUT门控-RFC\XC8M8632_MAIN.C	}
	RET	
; exit point of _file_clrRam


;	code size estimation:
;	   80+    0 =    80 instructions (  160 byte)

	end
