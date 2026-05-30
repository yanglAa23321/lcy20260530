;--------------------------------------------------------
; File Created by SLCC : free open source ANSI-C Compiler
; Version 3.6.0 #Feb  6 2025 (MSVC)
;--------------------------------------------------------
; SL port for the RISC core
;--------------------------------------------------------
;	.file	"F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\11_XC8M8632_CAP捕获\1-INT外部中断门控-脉宽捕获\FILE_CAP.C"
	list	p=XC8M8632
	radix dec
	include "XC8M8632.inc"
;--------------------------------------------------------
; external declarations
;--------------------------------------------------------
	extern	_file_clrRam
	extern	_file_init
	extern	_file_adcSet
	extern	_file_adc_start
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
	global	_file_CAP_lvbo
	global	_file_CAP
	global	_reg_DatBuff_L1
	global	_reg_DatBuff_H1
	global	_reg_DatBuff_L2
	global	_reg_DatBuff_H2
	global	_reg_count1
	global	_reg_count2
	global	_reg_DatBuff_temp1
	global	_reg_DatBuff_sum1
	global	_reg_Time_now1
	global	_reg_Time_set1
	global	_reg_DatBuff_temp2
	global	_reg_DatBuff_sum2
	global	_reg_Time_now2
	global	_reg_Time_set2
	global	_flag_mode
	global	_flag_key

;--------------------------------------------------------
; global definitions
;--------------------------------------------------------
UD_FILE_CAP_0	udata
_reg_DatBuff_L1	res	1

UD_FILE_CAP_1	udata
_reg_DatBuff_H1	res	1

UD_FILE_CAP_2	udata
_reg_DatBuff_L2	res	1

UD_FILE_CAP_3	udata
_reg_DatBuff_H2	res	1

UD_FILE_CAP_4	udata
_reg_count1	res	1

UD_FILE_CAP_5	udata
_reg_count2	res	1

UD_FILE_CAP_6	udata
_reg_DatBuff_temp1	res	2

UD_FILE_CAP_7	udata
_reg_DatBuff_sum1	res	4

UD_FILE_CAP_8	udata
_reg_Time_now1	res	2

UD_FILE_CAP_9	udata
_reg_Time_set1	res	2

UD_FILE_CAP_10	udata
_reg_DatBuff_temp2	res	2

UD_FILE_CAP_11	udata
_reg_DatBuff_sum2	res	4

UD_FILE_CAP_12	udata
_reg_Time_now2	res	2

UD_FILE_CAP_13	udata
_reg_Time_set2	res	2

UD_FILE_CAP_14	udata
_flag_mode	res	1

UD_FILE_CAP_15	udata
_flag_key	res	1

;--------------------------------------------------------
; absolute symbol definitions
;--------------------------------------------------------
;--------------------------------------------------------
; compiler-defined variables
;--------------------------------------------------------
UDL_FILE_CAP_0	udata
r0x1017	res	1
r0x1018	res	1
r0x1019	res	1
r0x101A	res	1
;--------------------------------------------------------
; initialized data
;--------------------------------------------------------

;@Allocation info for local variables in function 'file_CAP'
;@file_CAP file_clrRam               Allocated to registers ;size:2
;@file_CAP file_init                 Allocated to registers ;size:2
;@file_CAP file_adcSet               Allocated to registers ;size:2
;@file_CAP file_adc_start            Allocated to registers ;size:2
;@file_CAP delay                     Allocated to registers ;size:2
;@file_CAP File_UART_TX              Allocated to registers ;size:2
;@file_CAP file_CAP_lvbo             Allocated to registers ;size:2
;@file_CAP RSRbits                   Allocated to registers ;size:1
;@file_CAP PCHbits                   Allocated to registers ;size:1
;@file_CAP PCLbits                   Allocated to registers ;size:1
;@file_CAP STATUSbits                Allocated to registers ;size:1
;@file_CAP TC0CONbits                Allocated to registers ;size:1
;@file_CAP TC0Cbits                  Allocated to registers ;size:1
;@file_CAP TBRDHbits                 Allocated to registers ;size:1
;@file_CAP TBRDLbits                 Allocated to registers ;size:1
;@file_CAP CPUCONbits                Allocated to registers ;size:1
;@file_CAP IHRCCALbits               Allocated to registers ;size:1
;@file_CAP PORT5bits                 Allocated to registers ;size:1
;@file_CAP PORT6bits                 Allocated to registers ;size:1
;@file_CAP P5CONbits                 Allocated to registers ;size:1
;@file_CAP P6CONbits                 Allocated to registers ;size:1
;@file_CAP P5PHbits                  Allocated to registers ;size:1
;@file_CAP P6PHbits                  Allocated to registers ;size:1
;@file_CAP P5PDbits                  Allocated to registers ;size:1
;@file_CAP P6PDbits                  Allocated to registers ;size:1
;@file_CAP P5IWEbits                 Allocated to registers ;size:1
;@file_CAP P6IWEbits                 Allocated to registers ;size:1
;@file_CAP P5AEbits                  Allocated to registers ;size:1
;@file_CAP P6AEbits                  Allocated to registers ;size:1
;@file_CAP ADATHbits                 Allocated to registers ;size:1
;@file_CAP ADATLbits                 Allocated to registers ;size:1
;@file_CAP ADCON0bits                Allocated to registers ;size:1
;@file_CAP ADCON1bits                Allocated to registers ;size:1
;@file_CAP TPREbits                  Allocated to registers ;size:1
;@file_CAP EXINTCONbits              Allocated to registers ;size:1
;@file_CAP WDTCONbits                Allocated to registers ;size:1
;@file_CAP TC1CONbits                Allocated to registers ;size:1
;@file_CAP TC1PRDLbits               Allocated to registers ;size:1
;@file_CAP PWM1DTLbits               Allocated to registers ;size:1
;@file_CAP PWM2DTLbits               Allocated to registers ;size:1
;@file_CAP PWM3DTLbits               Allocated to registers ;size:1
;@file_CAP TC1PRDTHbits              Allocated to registers ;size:1
;@file_CAP PWM21DTHbits              Allocated to registers ;size:1
;@file_CAP PWMCON1bits               Allocated to registers ;size:1
;@file_CAP TC2CONbits                Allocated to registers ;size:1
;@file_CAP TC2PRDLbits               Allocated to registers ;size:1
;@file_CAP PWM4DTLbits               Allocated to registers ;size:1
;@file_CAP PWM5DTLbits               Allocated to registers ;size:1
;@file_CAP PWM6DTLbits               Allocated to registers ;size:1
;@file_CAP TC2PRDTHbits              Allocated to registers ;size:1
;@file_CAP PWM54DTHbits              Allocated to registers ;size:1
;@file_CAP PWMCON2bits               Allocated to registers ;size:1
;@file_CAP LEDRAM0bits               Allocated to registers ;size:1
;@file_CAP LEDRAM1bits               Allocated to registers ;size:1
;@file_CAP LEDRAM2bits               Allocated to registers ;size:1
;@file_CAP LEDRAM3bits               Allocated to registers ;size:1
;@file_CAP LEDRAM4bits               Allocated to registers ;size:1
;@file_CAP LEDRAM5bits               Allocated to registers ;size:1
;@file_CAP LEDCONbits                Allocated to registers ;size:1
;@file_CAP LEDDTbits                 Allocated to registers ;size:1
;@file_CAP CMPCON0bits               Allocated to registers ;size:1
;@file_CAP CMPCON1bits               Allocated to registers ;size:1
;@file_CAP E2PCONbits                Allocated to registers ;size:1
;@file_CAP E2PDATLbits               Allocated to registers ;size:1
;@file_CAP E2PDATHbits               Allocated to registers ;size:1
;@file_CAP INTE0bits                 Allocated to registers ;size:1
;@file_CAP INTE1bits                 Allocated to registers ;size:1
;@file_CAP INTF0bits                 Allocated to registers ;size:1
;@file_CAP INTF1bits                 Allocated to registers ;size:1
;@file_CAP IARbits                   Allocated to registers ;size:1
;@file_CAP R_UART_TX_BUF             Allocated to registers ;size:1
;@file_CAP R_UART_TX_CNT             Allocated to registers ;size:1
;@file_CAP R_UART_TX_DELAY           Allocated to registers ;size:1
;@file_CAP reg_DatBuff_L1            Allocated to registers ;size:1
;@file_CAP reg_DatBuff_H1            Allocated to registers ;size:1
;@file_CAP reg_DatBuff_L2            Allocated to registers ;size:1
;@file_CAP reg_DatBuff_H2            Allocated to registers ;size:1
;@file_CAP reg_count1                Allocated to registers ;size:1
;@file_CAP reg_count2                Allocated to registers ;size:1
;@file_CAP reg_DatBuff_temp1         Allocated to registers ;size:2
;@file_CAP reg_DatBuff_sum1          Allocated to registers ;size:4
;@file_CAP reg_Time_now1             Allocated to registers ;size:2
;@file_CAP reg_Time_set1             Allocated to registers ;size:2
;@file_CAP reg_DatBuff_temp2         Allocated to registers ;size:2
;@file_CAP reg_DatBuff_sum2          Allocated to registers ;size:4
;@file_CAP reg_Time_now2             Allocated to registers ;size:2
;@file_CAP reg_Time_set2             Allocated to registers ;size:2
;@file_CAP flag_mode                 Allocated to registers ;size:1
;@file_CAP flag_key                  Allocated to registers ;size:1
;@file_CAP RSR                       Allocated to registers ;size:1
;@file_CAP PCH                       Allocated to registers ;size:1
;@file_CAP PCL                       Allocated to registers ;size:1
;@file_CAP STATUS                    Allocated to registers ;size:1
;@file_CAP TC0CON                    Allocated to registers ;size:1
;@file_CAP TC0C                      Allocated to registers ;size:1
;@file_CAP TBRDH                     Allocated to registers ;size:1
;@file_CAP TBRDL                     Allocated to registers ;size:1
;@file_CAP CPUCON                    Allocated to registers ;size:1
;@file_CAP IHRCCAL                   Allocated to registers ;size:1
;@file_CAP PORT5                     Allocated to registers ;size:1
;@file_CAP PORT6                     Allocated to registers ;size:1
;@file_CAP P5CON                     Allocated to registers ;size:1
;@file_CAP P6CON                     Allocated to registers ;size:1
;@file_CAP P5PH                      Allocated to registers ;size:1
;@file_CAP P6PH                      Allocated to registers ;size:1
;@file_CAP P5PD                      Allocated to registers ;size:1
;@file_CAP P6PD                      Allocated to registers ;size:1
;@file_CAP P5IWE                     Allocated to registers ;size:1
;@file_CAP P6IWE                     Allocated to registers ;size:1
;@file_CAP P5AE                      Allocated to registers ;size:1
;@file_CAP P6AE                      Allocated to registers ;size:1
;@file_CAP ADATH                     Allocated to registers ;size:1
;@file_CAP ADATL                     Allocated to registers ;size:1
;@file_CAP ADCON0                    Allocated to registers ;size:1
;@file_CAP ADCON1                    Allocated to registers ;size:1
;@file_CAP TPRE                      Allocated to registers ;size:1
;@file_CAP EXINTCON                  Allocated to registers ;size:1
;@file_CAP WDTCON                    Allocated to registers ;size:1
;@file_CAP TC1CON                    Allocated to registers ;size:1
;@file_CAP TC1PRDL                   Allocated to registers ;size:1
;@file_CAP PWM1DTL                   Allocated to registers ;size:1
;@file_CAP PWM2DTL                   Allocated to registers ;size:1
;@file_CAP PWM3DTL                   Allocated to registers ;size:1
;@file_CAP TC1PRDTH                  Allocated to registers ;size:1
;@file_CAP PWM21DTH                  Allocated to registers ;size:1
;@file_CAP PWMCON1                   Allocated to registers ;size:1
;@file_CAP TC2CON                    Allocated to registers ;size:1
;@file_CAP TC2PRDL                   Allocated to registers ;size:1
;@file_CAP PWM4DTL                   Allocated to registers ;size:1
;@file_CAP PWM5DTL                   Allocated to registers ;size:1
;@file_CAP PWM6DTL                   Allocated to registers ;size:1
;@file_CAP TC2PRDTH                  Allocated to registers ;size:1
;@file_CAP PWM54DTH                  Allocated to registers ;size:1
;@file_CAP PWMCON2                   Allocated to registers ;size:1
;@file_CAP LEDRAM0                   Allocated to registers ;size:1
;@file_CAP LEDRAM1                   Allocated to registers ;size:1
;@file_CAP LEDRAM2                   Allocated to registers ;size:1
;@file_CAP LEDRAM3                   Allocated to registers ;size:1
;@file_CAP LEDRAM4                   Allocated to registers ;size:1
;@file_CAP LEDRAM5                   Allocated to registers ;size:1
;@file_CAP LEDCON                    Allocated to registers ;size:1
;@file_CAP LEDDT                     Allocated to registers ;size:1
;@file_CAP CMPCON0                   Allocated to registers ;size:1
;@file_CAP CMPCON1                   Allocated to registers ;size:1
;@file_CAP E2PCON                    Allocated to registers ;size:1
;@file_CAP E2PDATL                   Allocated to registers ;size:1
;@file_CAP E2PDATH                   Allocated to registers ;size:1
;@file_CAP INTE0                     Allocated to registers ;size:1
;@file_CAP INTE1                     Allocated to registers ;size:1
;@file_CAP INTF0                     Allocated to registers ;size:1
;@file_CAP INTF1                     Allocated to registers ;size:1
;@file_CAP IAR                       Allocated to registers ;size:1
;@end Allocation info for local variables in function 'file_CAP';

;--------------------------------------------------------
; overlayable items in internal ram 
;--------------------------------------------------------
;	udata_ovr
;--------------------------------------------------------
; code
;--------------------------------------------------------
code_FILE_CAP	code
;***
;  pBlock Stats: dbName = C
;***
;has an exit
;4 compiler assigned registers:
;   r0x1017
;   r0x1018
;   r0x1019
;   r0x101A
;; Starting pCode block
S_FILE_CAP__file_CAP_lvbo	code
_file_CAP_lvbo:	;Function start
; 2 exit points
;	.line	57; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\11_XC8M8632_CAP捕获\1-INT外部中断门控-脉宽捕获\FILE_CAP.C	if(bit_capture1)//INT0-P60				
	JBTS	_flag_mode,0
	JMP	_00112_DS_
;	.line	59; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\11_XC8M8632_CAP捕获\1-INT外部中断门控-脉宽捕获\FILE_CAP.C	bit_capture1 = 0;
	BTC	_flag_mode,0
;	.line	60; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\11_XC8M8632_CAP捕获\1-INT外部中断门控-脉宽捕获\FILE_CAP.C	reg_DatBuff_temp1 = reg_DatBuff_H1 << 8;
	MOV	A,_reg_DatBuff_H1
	MOV	(_reg_DatBuff_temp1 + 1),A
	MOV	r0x1017,A
	CLR	r0x1018
;;103	MOV	A,r0x1017
	CLR	_reg_DatBuff_temp1
;	.line	61; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\11_XC8M8632_CAP捕获\1-INT外部中断门控-脉宽捕获\FILE_CAP.C	reg_DatBuff_temp1 += reg_DatBuff_L1;
	MOV	A,_reg_DatBuff_L1
	MOV	r0x1017,A
	CLR	r0x1018
;;101	MOV	A,r0x1017
	MOV	A,@0x00
	MOV	r0x101A,A
;;100	MOV	A,r0x1019
	MOV	A,r0x1017
	MOV	r0x1019,A
	ADD	_reg_DatBuff_temp1,A
	MOV	A,r0x101A
	MOV	A,r0x101A
	JBTC	STATUS,0
	IJA	r0x101A
	ADD	(_reg_DatBuff_temp1 + 1),A
;	.line	62; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\11_XC8M8632_CAP捕获\1-INT外部中断门控-脉宽捕获\FILE_CAP.C	reg_DatBuff_sum1 += reg_DatBuff_temp1;
	MOV	A,_reg_DatBuff_temp1
	MOV	r0x1017,A
	MOV	A,(_reg_DatBuff_temp1 + 1)
	MOV	r0x1018,A
	CLR	r0x1019
	CLR	r0x101A
	MOV	A,r0x1017
	ADD	_reg_DatBuff_sum1,A
	MOV	A,r0x1018
	MOV	A,r0x1018
	JBTC	STATUS,0
	IJA	r0x1018
	ADD	(_reg_DatBuff_sum1 + 1),A
	MOV	A,r0x1019
	MOV	A,r0x1019
	JBTC	STATUS,0
	IJA	r0x1019
	ADD	(_reg_DatBuff_sum1 + 2),A
	MOV	A,r0x101A
	MOV	A,r0x101A
	JBTC	STATUS,0
	IJA	r0x101A
	ADD	(_reg_DatBuff_sum1 + 3),A
;	.line	63; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\11_XC8M8632_CAP捕获\1-INT外部中断门控-脉宽捕获\FILE_CAP.C	reg_count1++;
	INC	_reg_count1
;	.line	64; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\11_XC8M8632_CAP捕获\1-INT外部中断门控-脉宽捕获\FILE_CAP.C	if(reg_count1 >= 8)
	MOV	A,@0x08
	SUB	A,_reg_count1
	JBTS	STATUS,0
	JMP	_00112_DS_
;	.line	66; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\11_XC8M8632_CAP捕获\1-INT外部中断门控-脉宽捕获\FILE_CAP.C	reg_count1 = 0;
	CLR	_reg_count1
;	.line	67; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\11_XC8M8632_CAP捕获\1-INT外部中断门控-脉宽捕获\FILE_CAP.C	reg_Time_now1 = reg_DatBuff_sum1 / 8;	//8次捕获值求平均
	BTC	STATUS,0
	RCA	(_reg_DatBuff_sum1 + 3)
	MOV	r0x101A,A
	RCA	(_reg_DatBuff_sum1 + 2)
	MOV	r0x1019,A
	RCA	(_reg_DatBuff_sum1 + 1)
	MOV	r0x1018,A
	RCA	_reg_DatBuff_sum1
	MOV	r0x1017,A
	BTC	STATUS,0
	RCR	r0x101A
	RCR	r0x1019
	RCR	r0x1018
	RCR	r0x1017
	BTC	STATUS,0
	RCR	r0x101A
	RCR	r0x1019
	RCR	r0x1018
	RCR	r0x1017
	MOV	A,r0x1017
	MOV	_reg_Time_now1,A
	MOV	A,r0x1018
	MOV	(_reg_Time_now1 + 1),A
;	.line	68; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\11_XC8M8632_CAP捕获\1-INT外部中断门控-脉宽捕获\FILE_CAP.C	reg_DatBuff_sum1 = 0;
	CLR	_reg_DatBuff_sum1
	CLR	(_reg_DatBuff_sum1 + 1)
	CLR	(_reg_DatBuff_sum1 + 2)
	CLR	(_reg_DatBuff_sum1 + 3)
_00112_DS_:
;	.line	72; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\11_XC8M8632_CAP捕获\1-INT外部中断门控-脉宽捕获\FILE_CAP.C	if(bit_capture2)//INT1-P50
	JBTS	_flag_mode,1
	JMP	_00117_DS_
;	.line	74; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\11_XC8M8632_CAP捕获\1-INT外部中断门控-脉宽捕获\FILE_CAP.C	bit_capture2 = 0;
	BTC	_flag_mode,1
;	.line	75; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\11_XC8M8632_CAP捕获\1-INT外部中断门控-脉宽捕获\FILE_CAP.C	reg_DatBuff_temp2 = reg_DatBuff_H2 << 8;
	MOV	A,_reg_DatBuff_H2
	MOV	(_reg_DatBuff_temp2 + 1),A
	MOV	r0x1017,A
	CLR	r0x1018
;;102	MOV	A,r0x1017
	CLR	_reg_DatBuff_temp2
;	.line	76; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\11_XC8M8632_CAP捕获\1-INT外部中断门控-脉宽捕获\FILE_CAP.C	reg_DatBuff_temp2 += reg_DatBuff_L2;
	MOV	A,_reg_DatBuff_L2
	MOV	r0x1019,A
	MOV	r0x1017,A
	CLR	r0x1018
;;99	MOV	A,r0x1017
	MOV	A,@0x00
	MOV	r0x101A,A
	MOV	A,r0x1019
	ADD	_reg_DatBuff_temp2,A
	MOV	A,r0x101A
	MOV	A,r0x101A
	JBTC	STATUS,0
	IJA	r0x101A
	ADD	(_reg_DatBuff_temp2 + 1),A
;	.line	77; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\11_XC8M8632_CAP捕获\1-INT外部中断门控-脉宽捕获\FILE_CAP.C	reg_DatBuff_sum2 += reg_DatBuff_temp2;
	MOV	A,_reg_DatBuff_temp2
	MOV	r0x1017,A
	MOV	A,(_reg_DatBuff_temp2 + 1)
	MOV	r0x1018,A
	CLR	r0x1019
	CLR	r0x101A
	MOV	A,r0x1017
	ADD	_reg_DatBuff_sum2,A
	MOV	A,r0x1018
	MOV	A,r0x1018
	JBTC	STATUS,0
	IJA	r0x1018
	ADD	(_reg_DatBuff_sum2 + 1),A
	MOV	A,r0x1019
	MOV	A,r0x1019
	JBTC	STATUS,0
	IJA	r0x1019
	ADD	(_reg_DatBuff_sum2 + 2),A
	MOV	A,r0x101A
	MOV	A,r0x101A
	JBTC	STATUS,0
	IJA	r0x101A
	ADD	(_reg_DatBuff_sum2 + 3),A
;	.line	78; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\11_XC8M8632_CAP捕获\1-INT外部中断门控-脉宽捕获\FILE_CAP.C	reg_count2++;
	INC	_reg_count2
;	.line	79; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\11_XC8M8632_CAP捕获\1-INT外部中断门控-脉宽捕获\FILE_CAP.C	if(reg_count2 >= 8)
	MOV	A,@0x08
	SUB	A,_reg_count2
	JBTS	STATUS,0
	JMP	_00117_DS_
;	.line	81; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\11_XC8M8632_CAP捕获\1-INT外部中断门控-脉宽捕获\FILE_CAP.C	reg_count2 = 0;
	CLR	_reg_count2
;	.line	82; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\11_XC8M8632_CAP捕获\1-INT外部中断门控-脉宽捕获\FILE_CAP.C	reg_Time_now2 = reg_DatBuff_sum2 / 8;	//8次捕获值求平均
	BTC	STATUS,0
	RCA	(_reg_DatBuff_sum2 + 3)
	MOV	r0x101A,A
	RCA	(_reg_DatBuff_sum2 + 2)
	MOV	r0x1019,A
	RCA	(_reg_DatBuff_sum2 + 1)
	MOV	r0x1018,A
	RCA	_reg_DatBuff_sum2
	MOV	r0x1017,A
	BTC	STATUS,0
	RCR	r0x101A
	RCR	r0x1019
	RCR	r0x1018
	RCR	r0x1017
	BTC	STATUS,0
	RCR	r0x101A
	RCR	r0x1019
	RCR	r0x1018
	RCR	r0x1017
	MOV	A,r0x1017
	MOV	_reg_Time_now2,A
	MOV	A,r0x1018
	MOV	(_reg_Time_now2 + 1),A
;	.line	83; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\11_XC8M8632_CAP捕获\1-INT外部中断门控-脉宽捕获\FILE_CAP.C	reg_DatBuff_sum2 = 0;
	CLR	_reg_DatBuff_sum2
	CLR	(_reg_DatBuff_sum2 + 1)
	CLR	(_reg_DatBuff_sum2 + 2)
	CLR	(_reg_DatBuff_sum2 + 3)
;	.line	86; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\11_XC8M8632_CAP捕获\1-INT外部中断门控-脉宽捕获\FILE_CAP.C	}
_00117_DS_:
	RET	
; exit point of _file_CAP_lvbo

;***
;  pBlock Stats: dbName = C
;***
;has an exit
;; Starting pCode block
S_FILE_CAP__file_CAP	code
_file_CAP:	;Function start
; 2 exit points
;	.line	27; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\11_XC8M8632_CAP捕获\1-INT外部中断门控-脉宽捕获\FILE_CAP.C	PORT5 = 0x00;
	CLR	_PORT5
;	.line	28; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\11_XC8M8632_CAP捕获\1-INT外部中断门控-脉宽捕获\FILE_CAP.C	P5CON = 0x01;			//in
	MOV	A,@0x01
	MOV	_P5CON,A
;	.line	29; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\11_XC8M8632_CAP捕获\1-INT外部中断门控-脉宽捕获\FILE_CAP.C	PORT6 = 0x00;
	CLR	_PORT6
;	.line	30; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\11_XC8M8632_CAP捕获\1-INT外部中断门控-脉宽捕获\FILE_CAP.C	P6CON = 0x01;			//in
	MOV	A,@0x01
	MOV	_P6CON,A
;	.line	31; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\11_XC8M8632_CAP捕获\1-INT外部中断门控-脉宽捕获\FILE_CAP.C	TC0C = 0;
	CLR	_TC0C
;	.line	32; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\11_XC8M8632_CAP捕获\1-INT外部中断门控-脉宽捕获\FILE_CAP.C	TC0CON = 0x8f;			//256分频
	MOV	A,@0x8f
	MOV	_TC0CON,A
;	.line	43; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\11_XC8M8632_CAP捕获\1-INT外部中断门控-脉宽捕获\FILE_CAP.C	EXINTCON = 0x85;		//INT1下降沿-捕获高电平
	MOV	A,@0x85
	MOV	_EXINTCON,A
;	.line	45; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\11_XC8M8632_CAP捕获\1-INT外部中断门控-脉宽捕获\FILE_CAP.C	INTE1 = 0x00;			//bit0:TC0中断
	CLR	_INTE1
;	.line	46; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\11_XC8M8632_CAP捕获\1-INT外部中断门控-脉宽捕获\FILE_CAP.C	INTE0 = 0x10;			//bit4:INT1 bit3:INT0
	MOV	A,@0x10
	MOV	_INTE0,A
;	.line	47; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\11_XC8M8632_CAP捕获\1-INT外部中断门控-脉宽捕获\FILE_CAP.C	INTF1 = 0;
	CLR	_INTF1
;	.line	48; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\11_XC8M8632_CAP捕获\1-INT外部中断门控-脉宽捕获\FILE_CAP.C	INTF0 = 0;
	CLR	_INTF0
;	.line	49; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\11_XC8M8632_CAP捕获\1-INT外部中断门控-脉宽捕获\FILE_CAP.C	}
	RET	
; exit point of _file_CAP


;	code size estimation:
;	  172+    0 =   172 instructions (  344 byte)

	end
