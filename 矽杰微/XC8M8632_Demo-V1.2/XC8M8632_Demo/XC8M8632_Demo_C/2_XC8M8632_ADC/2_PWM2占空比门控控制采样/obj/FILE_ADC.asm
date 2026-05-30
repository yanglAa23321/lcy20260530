;--------------------------------------------------------
; File Created by SLCC : free open source ANSI-C Compiler
; Version 3.6.0 #Feb  6 2025 (MSVC)
;--------------------------------------------------------
; SL port for the RISC core
;--------------------------------------------------------
;	.file	"F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\2_PWM2占空比门控控制采样\FILE_ADC.C"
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
	global	_file_PWM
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
r0x1009	res	1
r0x100A	res	1
r0x100B	res	1
r0x100C	res	1
;--------------------------------------------------------
; initialized data
;--------------------------------------------------------

;@Allocation info for local variables in function 'file_PWM'
;@file_PWM file_clrRam               Allocated to registers ;size:2
;@file_PWM file_init                 Allocated to registers ;size:2
;@file_PWM file_adcSet               Allocated to registers ;size:2
;@file_PWM file_adc_start            Allocated to registers ;size:2
;@file_PWM delay                     Allocated to registers ;size:2
;@file_PWM File_UART_TX              Allocated to registers ;size:2
;@file_PWM RSRbits                   Allocated to registers ;size:1
;@file_PWM PCHbits                   Allocated to registers ;size:1
;@file_PWM PCLbits                   Allocated to registers ;size:1
;@file_PWM STATUSbits                Allocated to registers ;size:1
;@file_PWM TC0CONbits                Allocated to registers ;size:1
;@file_PWM TC0Cbits                  Allocated to registers ;size:1
;@file_PWM TBRDHbits                 Allocated to registers ;size:1
;@file_PWM TBRDLbits                 Allocated to registers ;size:1
;@file_PWM CPUCONbits                Allocated to registers ;size:1
;@file_PWM IHRCCALbits               Allocated to registers ;size:1
;@file_PWM PORT5bits                 Allocated to registers ;size:1
;@file_PWM PORT6bits                 Allocated to registers ;size:1
;@file_PWM P5CONbits                 Allocated to registers ;size:1
;@file_PWM P6CONbits                 Allocated to registers ;size:1
;@file_PWM P5PHbits                  Allocated to registers ;size:1
;@file_PWM P6PHbits                  Allocated to registers ;size:1
;@file_PWM P5PDbits                  Allocated to registers ;size:1
;@file_PWM P6PDbits                  Allocated to registers ;size:1
;@file_PWM P5IWEbits                 Allocated to registers ;size:1
;@file_PWM P6IWEbits                 Allocated to registers ;size:1
;@file_PWM P5AEbits                  Allocated to registers ;size:1
;@file_PWM P6AEbits                  Allocated to registers ;size:1
;@file_PWM ADATHbits                 Allocated to registers ;size:1
;@file_PWM ADATLbits                 Allocated to registers ;size:1
;@file_PWM ADCON0bits                Allocated to registers ;size:1
;@file_PWM ADCON1bits                Allocated to registers ;size:1
;@file_PWM TPREbits                  Allocated to registers ;size:1
;@file_PWM EXINTCONbits              Allocated to registers ;size:1
;@file_PWM WDTCONbits                Allocated to registers ;size:1
;@file_PWM TC1CONbits                Allocated to registers ;size:1
;@file_PWM TC1PRDLbits               Allocated to registers ;size:1
;@file_PWM PWM1DTLbits               Allocated to registers ;size:1
;@file_PWM PWM2DTLbits               Allocated to registers ;size:1
;@file_PWM PWM3DTLbits               Allocated to registers ;size:1
;@file_PWM TC1PRDTHbits              Allocated to registers ;size:1
;@file_PWM PWM21DTHbits              Allocated to registers ;size:1
;@file_PWM PWMCON1bits               Allocated to registers ;size:1
;@file_PWM TC2CONbits                Allocated to registers ;size:1
;@file_PWM TC2PRDLbits               Allocated to registers ;size:1
;@file_PWM PWM4DTLbits               Allocated to registers ;size:1
;@file_PWM PWM5DTLbits               Allocated to registers ;size:1
;@file_PWM PWM6DTLbits               Allocated to registers ;size:1
;@file_PWM TC2PRDTHbits              Allocated to registers ;size:1
;@file_PWM PWM54DTHbits              Allocated to registers ;size:1
;@file_PWM PWMCON2bits               Allocated to registers ;size:1
;@file_PWM LEDRAM0bits               Allocated to registers ;size:1
;@file_PWM LEDRAM1bits               Allocated to registers ;size:1
;@file_PWM LEDRAM2bits               Allocated to registers ;size:1
;@file_PWM LEDRAM3bits               Allocated to registers ;size:1
;@file_PWM LEDRAM4bits               Allocated to registers ;size:1
;@file_PWM LEDRAM5bits               Allocated to registers ;size:1
;@file_PWM LEDCONbits                Allocated to registers ;size:1
;@file_PWM LEDDTbits                 Allocated to registers ;size:1
;@file_PWM CMPCON0bits               Allocated to registers ;size:1
;@file_PWM CMPCON1bits               Allocated to registers ;size:1
;@file_PWM E2PCONbits                Allocated to registers ;size:1
;@file_PWM E2PDATLbits               Allocated to registers ;size:1
;@file_PWM E2PDATHbits               Allocated to registers ;size:1
;@file_PWM INTE0bits                 Allocated to registers ;size:1
;@file_PWM INTE1bits                 Allocated to registers ;size:1
;@file_PWM INTF0bits                 Allocated to registers ;size:1
;@file_PWM INTF1bits                 Allocated to registers ;size:1
;@file_PWM IARbits                   Allocated to registers ;size:1
;@file_PWM R_UART_TX_BUF             Allocated to registers ;size:1
;@file_PWM R_UART_TX_CNT             Allocated to registers ;size:1
;@file_PWM R_UART_TX_DELAY           Allocated to registers ;size:1
;@file_PWM reg_Rxdat                 Allocated to registers ;size:1
;@file_PWM reg_adCont                Allocated to registers ;size:1
;@file_PWM adcData_buff              Allocated to registers ;size:2
;@file_PWM adcData_sum_temp          Allocated to registers ;size:2
;@file_PWM adcData_sum               Allocated to registers ;size:2
;@file_PWM reg_delayT                Allocated to registers ;size:2
;@file_PWM flag_mode                 Allocated to registers ;size:1
;@file_PWM flag_key                  Allocated to registers ;size:1
;@file_PWM RSR                       Allocated to registers ;size:1
;@file_PWM PCH                       Allocated to registers ;size:1
;@file_PWM PCL                       Allocated to registers ;size:1
;@file_PWM STATUS                    Allocated to registers ;size:1
;@file_PWM TC0CON                    Allocated to registers ;size:1
;@file_PWM TC0C                      Allocated to registers ;size:1
;@file_PWM TBRDH                     Allocated to registers ;size:1
;@file_PWM TBRDL                     Allocated to registers ;size:1
;@file_PWM CPUCON                    Allocated to registers ;size:1
;@file_PWM IHRCCAL                   Allocated to registers ;size:1
;@file_PWM PORT5                     Allocated to registers ;size:1
;@file_PWM PORT6                     Allocated to registers ;size:1
;@file_PWM P5CON                     Allocated to registers ;size:1
;@file_PWM P6CON                     Allocated to registers ;size:1
;@file_PWM P5PH                      Allocated to registers ;size:1
;@file_PWM P6PH                      Allocated to registers ;size:1
;@file_PWM P5PD                      Allocated to registers ;size:1
;@file_PWM P6PD                      Allocated to registers ;size:1
;@file_PWM P5IWE                     Allocated to registers ;size:1
;@file_PWM P6IWE                     Allocated to registers ;size:1
;@file_PWM P5AE                      Allocated to registers ;size:1
;@file_PWM P6AE                      Allocated to registers ;size:1
;@file_PWM ADATH                     Allocated to registers ;size:1
;@file_PWM ADATL                     Allocated to registers ;size:1
;@file_PWM ADCON0                    Allocated to registers ;size:1
;@file_PWM ADCON1                    Allocated to registers ;size:1
;@file_PWM TPRE                      Allocated to registers ;size:1
;@file_PWM EXINTCON                  Allocated to registers ;size:1
;@file_PWM WDTCON                    Allocated to registers ;size:1
;@file_PWM TC1CON                    Allocated to registers ;size:1
;@file_PWM TC1PRDL                   Allocated to registers ;size:1
;@file_PWM PWM1DTL                   Allocated to registers ;size:1
;@file_PWM PWM2DTL                   Allocated to registers ;size:1
;@file_PWM PWM3DTL                   Allocated to registers ;size:1
;@file_PWM TC1PRDTH                  Allocated to registers ;size:1
;@file_PWM PWM21DTH                  Allocated to registers ;size:1
;@file_PWM PWMCON1                   Allocated to registers ;size:1
;@file_PWM TC2CON                    Allocated to registers ;size:1
;@file_PWM TC2PRDL                   Allocated to registers ;size:1
;@file_PWM PWM4DTL                   Allocated to registers ;size:1
;@file_PWM PWM5DTL                   Allocated to registers ;size:1
;@file_PWM PWM6DTL                   Allocated to registers ;size:1
;@file_PWM TC2PRDTH                  Allocated to registers ;size:1
;@file_PWM PWM54DTH                  Allocated to registers ;size:1
;@file_PWM PWMCON2                   Allocated to registers ;size:1
;@file_PWM LEDRAM0                   Allocated to registers ;size:1
;@file_PWM LEDRAM1                   Allocated to registers ;size:1
;@file_PWM LEDRAM2                   Allocated to registers ;size:1
;@file_PWM LEDRAM3                   Allocated to registers ;size:1
;@file_PWM LEDRAM4                   Allocated to registers ;size:1
;@file_PWM LEDRAM5                   Allocated to registers ;size:1
;@file_PWM LEDCON                    Allocated to registers ;size:1
;@file_PWM LEDDT                     Allocated to registers ;size:1
;@file_PWM CMPCON0                   Allocated to registers ;size:1
;@file_PWM CMPCON1                   Allocated to registers ;size:1
;@file_PWM E2PCON                    Allocated to registers ;size:1
;@file_PWM E2PDATL                   Allocated to registers ;size:1
;@file_PWM E2PDATH                   Allocated to registers ;size:1
;@file_PWM INTE0                     Allocated to registers ;size:1
;@file_PWM INTE1                     Allocated to registers ;size:1
;@file_PWM INTF0                     Allocated to registers ;size:1
;@file_PWM INTF1                     Allocated to registers ;size:1
;@file_PWM IAR                       Allocated to registers ;size:1
;@end Allocation info for local variables in function 'file_PWM';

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
;   r0x1009
;   r0x100A
;   r0x100B
;   r0x100C
;; Starting pCode block
S_FILE_ADC__file_adc_start	code
_file_adc_start:	;Function start
; 2 exit points
;	.line	59; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\2_PWM2占空比门控控制采样\FILE_ADC.C	if(bit_adrun_EN)
	JBTS	_flag_mode,1
	JMP	_00117_DS_
;	.line	61; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\2_PWM2占空比门控控制采样\FILE_ADC.C	bit_adrun_EN = 0;
	BTC	_flag_mode,1
;	.line	62; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\2_PWM2占空比门控控制采样\FILE_ADC.C	adcData_buff = ((ADCON0 & 0x0F) << 8) + ADATL;	//存放AD采集结果
	MOV	A,@0x0f
	AND	A,_ADCON0
	MOV	r0x100C,A
	MOV	r0x100A,A
	MOV	r0x1009,A
;;99	MOV	A,r0x1009
	CLR	r0x100B
;;100	MOV	A,r0x100A
	CLR	r0x1009
	MOV	A,_ADATL
	MOV	r0x100A,A
	CLR	r0x100B
	MOV	A,r0x100A
	ADD	A,r0x1009
	MOV	_adcData_buff,A
	MOV	A,r0x100C
	MOV	(_adcData_buff + 1),A
	MOV	A,@0x00
	MOV	A,@0x00
	JBTC	STATUS,0
	IJA	r0x100B
	ADD	(_adcData_buff + 1),A
;	.line	63; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\2_PWM2占空比门控控制采样\FILE_ADC.C	adcData_sum_temp += adcData_buff;	
	MOV	A,_adcData_buff
	ADD	_adcData_sum_temp,A
	MOV	A,(_adcData_buff + 1)
	MOV	A,(_adcData_buff + 1)
	JBTC	STATUS,0
	IJA	(_adcData_buff + 1)
	ADD	(_adcData_sum_temp + 1),A
;	.line	64; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\2_PWM2占空比门控控制采样\FILE_ADC.C	reg_adCont++;
	INC	_reg_adCont
;	.line	65; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\2_PWM2占空比门控控制采样\FILE_ADC.C	if(reg_adCont >= 8)
	MOV	A,@0x08
	SUB	A,_reg_adCont
	JBTS	STATUS,0
	JMP	_00117_DS_
;	.line	67; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\2_PWM2占空比门控控制采样\FILE_ADC.C	reg_adCont = 0;
	CLR	_reg_adCont
;	.line	68; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\2_PWM2占空比门控控制采样\FILE_ADC.C	adcData_sum = adcData_sum_temp / 8;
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
;	.line	70; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\2_PWM2占空比门控控制采样\FILE_ADC.C	R_UART_TX_BUF = 0x11;
	MOV	A,@0x11
	MOV	_R_UART_TX_BUF,A
;	.line	71; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\2_PWM2占空比门控控制采样\FILE_ADC.C	File_UART_TX();
	CALL	_File_UART_TX
;	.line	72; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\2_PWM2占空比门控控制采样\FILE_ADC.C	R_UART_TX_BUF = adcData_sum >> 8;
	MOV	A,(_adcData_sum + 1)
	MOV	r0x1009,A
	CLR	r0x100A
	MOV	A,r0x1009
	MOV	_R_UART_TX_BUF,A
;	.line	73; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\2_PWM2占空比门控控制采样\FILE_ADC.C	File_UART_TX();
	CALL	_File_UART_TX
;	.line	74; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\2_PWM2占空比门控控制采样\FILE_ADC.C	R_UART_TX_BUF = adcData_sum;
	MOV	A,_adcData_sum
	MOV	_R_UART_TX_BUF,A
;	.line	75; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\2_PWM2占空比门控控制采样\FILE_ADC.C	File_UART_TX();
	CALL	_File_UART_TX
;	.line	76; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\2_PWM2占空比门控控制采样\FILE_ADC.C	R_UART_TX_BUF = 0xAA;
	MOV	A,@0xaa
	MOV	_R_UART_TX_BUF,A
;	.line	77; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\2_PWM2占空比门控控制采样\FILE_ADC.C	File_UART_TX();		
	CALL	_File_UART_TX
;	.line	79; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\2_PWM2占空比门控控制采样\FILE_ADC.C	adcData_sum_temp = 0;
	CLR	_adcData_sum_temp
	CLR	(_adcData_sum_temp + 1)
;	.line	82; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\2_PWM2占空比门控控制采样\FILE_ADC.C	}
_00117_DS_:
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
;	.line	39; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\2_PWM2占空比门控控制采样\FILE_ADC.C	P6CON  = 0x01;			//P60设为输入
	MOV	A,@0x01
	MOV	_P6CON,A
;	.line	40; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\2_PWM2占空比门控控制采样\FILE_ADC.C	P6AE = 0x01;			//模拟口 
	MOV	A,@0x01
	MOV	_P6AE,A
;	.line	41; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\2_PWM2占空比门控控制采样\FILE_ADC.C	ADCON0 = 0x60;			//bit<7:4>:AD6-P60
	MOV	A,@0x60
	MOV	_ADCON0,A
;	.line	42; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\2_PWM2占空比门控控制采样\FILE_ADC.C	ADCON1  = 0x09;			//Fosc/16 bit3:0:软件控制	1:PWM2占空比下降沿触发AD采样使能
	MOV	A,@0x09
	MOV	_ADCON1,A
;	.line	52; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\2_PWM2占空比门控控制采样\FILE_ADC.C	ADEN = 1;				//AD使能
	BTS	_ADCON1bits,6
;	.line	53; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\2_PWM2占空比门控控制采样\FILE_ADC.C	}
	RET	
; exit point of _file_adcSet

;***
;  pBlock Stats: dbName = C
;***
;has an exit
;; Starting pCode block
S_FILE_ADC__file_PWM	code
_file_PWM:	;Function start
; 2 exit points
;	.line	20; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\2_PWM2占空比门控控制采样\FILE_ADC.C	TC1PRDL = 0xa0;			//PWM1/2/3周期低8位 4000=fa0
	MOV	A,@0xa0
	MOV	_TC1PRDL,A
;	.line	21; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\2_PWM2占空比门控控制采样\FILE_ADC.C	TC1PRDTH = 0xf0;		//PWM1/2/3周期高四位,PWM3占空比高4位
	MOV	A,@0xf0
	MOV	_TC1PRDTH,A
;	.line	22; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\2_PWM2占空比门控控制采样\FILE_ADC.C	PWM2DTL = 0xd0;			//PWM2占空比低8位 2000=7d0
	MOV	A,@0xd0
	MOV	_PWM2DTL,A
;	.line	23; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\2_PWM2占空比门控控制采样\FILE_ADC.C	PWM21DTH = 0x70;		//PWM2/1占空比高4位
	MOV	A,@0x70
	MOV	_PWM21DTH,A
;	.line	24; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\2_PWM2占空比门控控制采样\FILE_ADC.C	PWMCON1 = 0x02;			//bit<6:4>=0/1:pwm3-P63/51,pwm2-P61/52,pwm1-P60/53
	MOV	A,@0x02
	MOV	_PWMCON1,A
;	.line	26; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\2_PWM2占空比门控控制采样\FILE_ADC.C	TC1CON = 0x80;			//bit4:0:Fcpu  1:Fosc(不算clocks分频)
	MOV	A,@0x80
	MOV	_TC1CON,A
;	.line	29; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\2_PWM2占空比门控控制采样\FILE_ADC.C	}
	RET	
; exit point of _file_PWM


;	code size estimation:
;	   88+    0 =    88 instructions (  176 byte)

	end
