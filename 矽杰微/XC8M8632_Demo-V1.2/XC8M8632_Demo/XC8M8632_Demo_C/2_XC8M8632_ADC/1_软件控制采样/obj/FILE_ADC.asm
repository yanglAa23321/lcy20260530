;--------------------------------------------------------
; File Created by SLCC : free open source ANSI-C Compiler
; Version 3.6.0 #May 19 2025 (MSVC)
;--------------------------------------------------------
; SL port for the RISC core
;--------------------------------------------------------
;	.file	"F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\1_软件控制采样\FILE_ADC.C"
	list	p=XC8M8632
	radix dec
	include "XC8M8632.inc"
;--------------------------------------------------------
; external declarations
;--------------------------------------------------------
	extern	_file_clrRam
	extern	_file_init
	extern	_delay
	extern	_File_UART_TX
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
	extern	_reg_Rxdat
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
	global	_file_adc_start
	global	_file_adcSet
	global	_reg_adCont
	global	_adcData_buff
	global	_adcData_sum_temp
	global	_adcData_sum
	global	_reg_delayT
	global	_flag_mode
	global	_flag_key

;--------------------------------------------------------
; global definitions
;--------------------------------------------------------
UD_FILE_ADC_0	udata
_reg_adCont	res	1

UD_FILE_ADC_1	udata
_adcData_buff	res	2

UD_FILE_ADC_2	udata
_adcData_sum_temp	res	2

UD_FILE_ADC_3	udata
_adcData_sum	res	2

UD_FILE_ADC_4	udata
_reg_delayT	res	2

UD_FILE_ADC_5	udata
_flag_mode	res	1

UD_FILE_ADC_6	udata
_flag_key	res	1

;--------------------------------------------------------
; absolute symbol definitions
;--------------------------------------------------------
;--------------------------------------------------------
; compiler-defined variables
;--------------------------------------------------------
UDL_FILE_ADC_0	udata
r0x100B	res	1
r0x100C	res	1
r0x100D	res	1
r0x100E	res	1
;--------------------------------------------------------
; initialized data
;--------------------------------------------------------

;@Allocation info for local variables in function 'file_adcSet'
;@file_adcSet file_clrRam               Allocated to registers ;size:2
;@file_adcSet file_init                 Allocated to registers ;size:2
;@file_adcSet file_adc_start            Allocated to registers ;size:2
;@file_adcSet delay                     Allocated to registers ;size:2
;@file_adcSet File_UART_TX              Allocated to registers ;size:2
;@file_adcSet RSRbits                   Allocated to registers ;size:1
;@file_adcSet PCHbits                   Allocated to registers ;size:1
;@file_adcSet PCLbits                   Allocated to registers ;size:1
;@file_adcSet STATUSbits                Allocated to registers ;size:1
;@file_adcSet TC0CONbits                Allocated to registers ;size:1
;@file_adcSet TC0Cbits                  Allocated to registers ;size:1
;@file_adcSet TBRDHbits                 Allocated to registers ;size:1
;@file_adcSet TBRDLbits                 Allocated to registers ;size:1
;@file_adcSet CPUCONbits                Allocated to registers ;size:1
;@file_adcSet IHRCCALbits               Allocated to registers ;size:1
;@file_adcSet PORT5bits                 Allocated to registers ;size:1
;@file_adcSet PORT6bits                 Allocated to registers ;size:1
;@file_adcSet P5CONbits                 Allocated to registers ;size:1
;@file_adcSet P6CONbits                 Allocated to registers ;size:1
;@file_adcSet P5PHbits                  Allocated to registers ;size:1
;@file_adcSet P6PHbits                  Allocated to registers ;size:1
;@file_adcSet P5PDbits                  Allocated to registers ;size:1
;@file_adcSet P6PDbits                  Allocated to registers ;size:1
;@file_adcSet P5IWEbits                 Allocated to registers ;size:1
;@file_adcSet P6IWEbits                 Allocated to registers ;size:1
;@file_adcSet P5AEbits                  Allocated to registers ;size:1
;@file_adcSet P6AEbits                  Allocated to registers ;size:1
;@file_adcSet ADATHbits                 Allocated to registers ;size:1
;@file_adcSet ADATLbits                 Allocated to registers ;size:1
;@file_adcSet ADCON0bits                Allocated to registers ;size:1
;@file_adcSet ADCON1bits                Allocated to registers ;size:1
;@file_adcSet TPREbits                  Allocated to registers ;size:1
;@file_adcSet EXINTCONbits              Allocated to registers ;size:1
;@file_adcSet WDTCONbits                Allocated to registers ;size:1
;@file_adcSet TC1CONbits                Allocated to registers ;size:1
;@file_adcSet TC1PRDLbits               Allocated to registers ;size:1
;@file_adcSet PWM1DTLbits               Allocated to registers ;size:1
;@file_adcSet PWM2DTLbits               Allocated to registers ;size:1
;@file_adcSet PWM3DTLbits               Allocated to registers ;size:1
;@file_adcSet TC1PRDTHbits              Allocated to registers ;size:1
;@file_adcSet PWM21DTHbits              Allocated to registers ;size:1
;@file_adcSet PWMCON1bits               Allocated to registers ;size:1
;@file_adcSet TC2CONbits                Allocated to registers ;size:1
;@file_adcSet TC2PRDLbits               Allocated to registers ;size:1
;@file_adcSet PWM4DTLbits               Allocated to registers ;size:1
;@file_adcSet PWM5DTLbits               Allocated to registers ;size:1
;@file_adcSet PWM6DTLbits               Allocated to registers ;size:1
;@file_adcSet TC2PRDTHbits              Allocated to registers ;size:1
;@file_adcSet PWM54DTHbits              Allocated to registers ;size:1
;@file_adcSet PWMCON2bits               Allocated to registers ;size:1
;@file_adcSet LEDRAM0bits               Allocated to registers ;size:1
;@file_adcSet LEDRAM1bits               Allocated to registers ;size:1
;@file_adcSet LEDRAM2bits               Allocated to registers ;size:1
;@file_adcSet LEDRAM3bits               Allocated to registers ;size:1
;@file_adcSet LEDRAM4bits               Allocated to registers ;size:1
;@file_adcSet LEDRAM5bits               Allocated to registers ;size:1
;@file_adcSet LEDCONbits                Allocated to registers ;size:1
;@file_adcSet LEDDTbits                 Allocated to registers ;size:1
;@file_adcSet CMPCON0bits               Allocated to registers ;size:1
;@file_adcSet CMPCON1bits               Allocated to registers ;size:1
;@file_adcSet E2PCONbits                Allocated to registers ;size:1
;@file_adcSet E2PDATLbits               Allocated to registers ;size:1
;@file_adcSet E2PDATHbits               Allocated to registers ;size:1
;@file_adcSet INTE0bits                 Allocated to registers ;size:1
;@file_adcSet INTE1bits                 Allocated to registers ;size:1
;@file_adcSet INTF0bits                 Allocated to registers ;size:1
;@file_adcSet INTF1bits                 Allocated to registers ;size:1
;@file_adcSet IARbits                   Allocated to registers ;size:1
;@file_adcSet R_UART_TX_BUF             Allocated to registers ;size:1
;@file_adcSet R_UART_TX_CNT             Allocated to registers ;size:1
;@file_adcSet R_UART_TX_DELAY           Allocated to registers ;size:1
;@file_adcSet reg_Rxdat                 Allocated to registers ;size:1
;@file_adcSet reg_adCont                Allocated to registers ;size:1
;@file_adcSet adcData_buff              Allocated to registers ;size:2
;@file_adcSet adcData_sum_temp          Allocated to registers ;size:2
;@file_adcSet adcData_sum               Allocated to registers ;size:2
;@file_adcSet reg_delayT                Allocated to registers ;size:2
;@file_adcSet flag_mode                 Allocated to registers ;size:1
;@file_adcSet flag_key                  Allocated to registers ;size:1
;@file_adcSet RSR                       Allocated to registers ;size:1
;@file_adcSet PCH                       Allocated to registers ;size:1
;@file_adcSet PCL                       Allocated to registers ;size:1
;@file_adcSet STATUS                    Allocated to registers ;size:1
;@file_adcSet TC0CON                    Allocated to registers ;size:1
;@file_adcSet TC0C                      Allocated to registers ;size:1
;@file_adcSet TBRDH                     Allocated to registers ;size:1
;@file_adcSet TBRDL                     Allocated to registers ;size:1
;@file_adcSet CPUCON                    Allocated to registers ;size:1
;@file_adcSet IHRCCAL                   Allocated to registers ;size:1
;@file_adcSet PORT5                     Allocated to registers ;size:1
;@file_adcSet PORT6                     Allocated to registers ;size:1
;@file_adcSet P5CON                     Allocated to registers ;size:1
;@file_adcSet P6CON                     Allocated to registers ;size:1
;@file_adcSet P5PH                      Allocated to registers ;size:1
;@file_adcSet P6PH                      Allocated to registers ;size:1
;@file_adcSet P5PD                      Allocated to registers ;size:1
;@file_adcSet P6PD                      Allocated to registers ;size:1
;@file_adcSet P5IWE                     Allocated to registers ;size:1
;@file_adcSet P6IWE                     Allocated to registers ;size:1
;@file_adcSet P5AE                      Allocated to registers ;size:1
;@file_adcSet P6AE                      Allocated to registers ;size:1
;@file_adcSet ADATH                     Allocated to registers ;size:1
;@file_adcSet ADATL                     Allocated to registers ;size:1
;@file_adcSet ADCON0                    Allocated to registers ;size:1
;@file_adcSet ADCON1                    Allocated to registers ;size:1
;@file_adcSet TPRE                      Allocated to registers ;size:1
;@file_adcSet EXINTCON                  Allocated to registers ;size:1
;@file_adcSet WDTCON                    Allocated to registers ;size:1
;@file_adcSet TC1CON                    Allocated to registers ;size:1
;@file_adcSet TC1PRDL                   Allocated to registers ;size:1
;@file_adcSet PWM1DTL                   Allocated to registers ;size:1
;@file_adcSet PWM2DTL                   Allocated to registers ;size:1
;@file_adcSet PWM3DTL                   Allocated to registers ;size:1
;@file_adcSet TC1PRDTH                  Allocated to registers ;size:1
;@file_adcSet PWM21DTH                  Allocated to registers ;size:1
;@file_adcSet PWMCON1                   Allocated to registers ;size:1
;@file_adcSet TC2CON                    Allocated to registers ;size:1
;@file_adcSet TC2PRDL                   Allocated to registers ;size:1
;@file_adcSet PWM4DTL                   Allocated to registers ;size:1
;@file_adcSet PWM5DTL                   Allocated to registers ;size:1
;@file_adcSet PWM6DTL                   Allocated to registers ;size:1
;@file_adcSet TC2PRDTH                  Allocated to registers ;size:1
;@file_adcSet PWM54DTH                  Allocated to registers ;size:1
;@file_adcSet PWMCON2                   Allocated to registers ;size:1
;@file_adcSet LEDRAM0                   Allocated to registers ;size:1
;@file_adcSet LEDRAM1                   Allocated to registers ;size:1
;@file_adcSet LEDRAM2                   Allocated to registers ;size:1
;@file_adcSet LEDRAM3                   Allocated to registers ;size:1
;@file_adcSet LEDRAM4                   Allocated to registers ;size:1
;@file_adcSet LEDRAM5                   Allocated to registers ;size:1
;@file_adcSet LEDCON                    Allocated to registers ;size:1
;@file_adcSet LEDDT                     Allocated to registers ;size:1
;@file_adcSet CMPCON0                   Allocated to registers ;size:1
;@file_adcSet CMPCON1                   Allocated to registers ;size:1
;@file_adcSet E2PCON                    Allocated to registers ;size:1
;@file_adcSet E2PDATL                   Allocated to registers ;size:1
;@file_adcSet E2PDATH                   Allocated to registers ;size:1
;@file_adcSet INTE0                     Allocated to registers ;size:1
;@file_adcSet INTE1                     Allocated to registers ;size:1
;@file_adcSet INTF0                     Allocated to registers ;size:1
;@file_adcSet INTF1                     Allocated to registers ;size:1
;@file_adcSet IAR                       Allocated to registers ;size:1
;@end Allocation info for local variables in function 'file_adcSet';

;--------------------------------------------------------
; overlayable items in internal ram 
;--------------------------------------------------------
;	udata_ovr
;--------------------------------------------------------
; code
;--------------------------------------------------------
code_FILE_ADC	code
;***
;  pBlock Stats: dbName = C
;***
;has an exit
;functions called:
;   _File_UART_TX
;   _File_UART_TX
;   _File_UART_TX
;   _File_UART_TX
;   _File_UART_TX
;   _File_UART_TX
;   _File_UART_TX
;   _File_UART_TX
;4 compiler assigned registers:
;   r0x100B
;   r0x100C
;   r0x100D
;   r0x100E
;; Starting pCode block
S_FILE_ADC__file_adc_start	code
_file_adc_start:	;Function start
; 2 exit points
;	.line	42; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\1_软件控制采样\FILE_ADC.C	if(!bit_adrun_EN)
	JBTC	_flag_mode,1
	JMP	_00110_DS_
;	.line	44; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\1_软件控制采样\FILE_ADC.C	ADRUN = 1;			//使能AD转换	
	BTS	_ADCON1bits,7
;	.line	45; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\1_软件控制采样\FILE_ADC.C	bit_adrun_EN = 1;	//
	BTS	_flag_mode,1
_00110_DS_:
;	.line	47; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\1_软件控制采样\FILE_ADC.C	if(ADRUN)
	JBTS	_ADCON1bits,7
	JMP	_00116_DS_
;	.line	49; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\1_软件控制采样\FILE_ADC.C	reg_delayT++;		
	INC	_reg_delayT
	JBTC	STATUS,2
	INC	(_reg_delayT + 1)
;	.line	50; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\1_软件控制采样\FILE_ADC.C	if(reg_delayT >= 50)//超时
	MOV	A,@0x00
	SUB	A,(_reg_delayT + 1)
	JBTS	STATUS,2
	JMP	_00132_DS_
	MOV	A,@0x32
	SUB	A,_reg_delayT
_00132_DS_:
	JBTS	STATUS,0
	JMP	_00118_DS_
;	.line	52; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\1_软件控制采样\FILE_ADC.C	reg_delayT = 0;					
	CLR	_reg_delayT
	CLR	(_reg_delayT + 1)
;	.line	53; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\1_软件控制采样\FILE_ADC.C	ADEN = 0;
	BTC	_ADCON1bits,6
;	.line	54; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\1_软件控制采样\FILE_ADC.C	ADEN = 1;
	BTS	_ADCON1bits,6
	JMP	_00118_DS_
_00116_DS_:
;	.line	60; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\1_软件控制采样\FILE_ADC.C	bit_adrun_EN = 0;
	BTC	_flag_mode,1
;	.line	61; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\1_软件控制采样\FILE_ADC.C	reg_delayT = 0;
	CLR	_reg_delayT
	CLR	(_reg_delayT + 1)
;	.line	62; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\1_软件控制采样\FILE_ADC.C	adcData_buff = ((ADCON0 & 0x0F) << 8) + ADATL;	//存放AD采集结果
	MOV	A,@0x0f
	AND	A,_ADCON0
	MOV	r0x100E,A
	MOV	r0x100C,A
	MOV	r0x100B,A
;;99	MOV	A,r0x100B
	CLR	r0x100D
;;100	MOV	A,r0x100C
	CLR	r0x100B
	MOV	A,_ADATL
	MOV	r0x100C,A
	CLR	r0x100D
	MOV	A,r0x100C
	ADD	A,r0x100B
	MOV	_adcData_buff,A
	MOV	A,r0x100E
	MOV	(_adcData_buff + 1),A
	MOV	A,@0x00
	MOV	A,@0x00
	JBTC	STATUS,0
	IJA	r0x100D
	ADD	(_adcData_buff + 1),A
;	.line	63; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\1_软件控制采样\FILE_ADC.C	adcData_sum_temp += adcData_buff;	
	MOV	A,_adcData_buff
	ADD	_adcData_sum_temp,A
	MOV	A,(_adcData_buff + 1)
	MOV	A,(_adcData_buff + 1)
	JBTC	STATUS,0
	IJA	(_adcData_buff + 1)
	ADD	(_adcData_sum_temp + 1),A
;	.line	64; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\1_软件控制采样\FILE_ADC.C	reg_adCont++;
	INC	_reg_adCont
;	.line	65; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\1_软件控制采样\FILE_ADC.C	if(reg_adCont >= 8)
	MOV	A,@0x08
	SUB	A,_reg_adCont
	JBTS	STATUS,0
	JMP	_00118_DS_
;	.line	67; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\1_软件控制采样\FILE_ADC.C	reg_adCont = 0;
	CLR	_reg_adCont
;	.line	68; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\1_软件控制采样\FILE_ADC.C	adcData_sum = adcData_sum_temp / 8;
	BTC	STATUS,0
	RCA	(_adcData_sum_temp + 1)
	MOV	(_adcData_sum + 1),A
	RCA	_adcData_sum_temp
	MOV	_adcData_sum,A
	BTC	STATUS,0
	RCR	(_adcData_sum + 1)
	RCR	_adcData_sum
	BTC	STATUS,0
	RCR	(_adcData_sum + 1)
	RCR	_adcData_sum
;	.line	70; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\1_软件控制采样\FILE_ADC.C	R_UART_TX_BUF = 0x11;
	MOV	A,@0x11
	MOV	_R_UART_TX_BUF,A
;	.line	71; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\1_软件控制采样\FILE_ADC.C	File_UART_TX();
	CALL	_File_UART_TX
;	.line	72; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\1_软件控制采样\FILE_ADC.C	R_UART_TX_BUF = adcData_sum >> 8;
	MOV	A,(_adcData_sum + 1)
	MOV	r0x100B,A
	CLR	r0x100C
	MOV	A,r0x100B
	MOV	_R_UART_TX_BUF,A
;	.line	73; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\1_软件控制采样\FILE_ADC.C	File_UART_TX();
	CALL	_File_UART_TX
;	.line	74; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\1_软件控制采样\FILE_ADC.C	R_UART_TX_BUF = adcData_sum;
	MOV	A,_adcData_sum
	MOV	_R_UART_TX_BUF,A
;	.line	75; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\1_软件控制采样\FILE_ADC.C	File_UART_TX();
	CALL	_File_UART_TX
;	.line	76; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\1_软件控制采样\FILE_ADC.C	R_UART_TX_BUF = 0xAA;
	MOV	A,@0xaa
	MOV	_R_UART_TX_BUF,A
;	.line	77; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\1_软件控制采样\FILE_ADC.C	File_UART_TX();		
	CALL	_File_UART_TX
;	.line	79; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\1_软件控制采样\FILE_ADC.C	adcData_sum_temp = 0;
	CLR	_adcData_sum_temp
	CLR	(_adcData_sum_temp + 1)
;	.line	82; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\1_软件控制采样\FILE_ADC.C	}
_00118_DS_:
	RET	
; exit point of _file_adc_start

;***
;  pBlock Stats: dbName = C
;***
;has an exit
;; Starting pCode block
S_FILE_ADC__file_adcSet	code
_file_adcSet:	;Function start
; 2 exit points
;	.line	31; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\1_软件控制采样\FILE_ADC.C	ADCON0 = 0xe0;			//bit<7:4>:通道:0.254VDD
	MOV	A,@0xe0
	MOV	_ADCON0,A
;	.line	32; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\1_软件控制采样\FILE_ADC.C	ADCON1  = 0x01;			//2V
	MOV	A,@0x01
	MOV	_ADCON1,A
;	.line	35; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\1_软件控制采样\FILE_ADC.C	ADEN = 1;				//AD使能
	BTS	_ADCON1bits,6
;	.line	36; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\1_软件控制采样\FILE_ADC.C	}
	RET	
; exit point of _file_adcSet


;	code size estimation:
;	   93+    0 =    93 instructions (  186 byte)

	end
