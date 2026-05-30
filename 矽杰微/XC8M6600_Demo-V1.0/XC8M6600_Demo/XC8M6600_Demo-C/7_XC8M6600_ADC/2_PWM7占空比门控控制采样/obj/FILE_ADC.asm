;--------------------------------------------------------
; File Created by SLCC : free open source ANSI-C Compiler
; Version 3.6.0 #May 19 2025 (MSVC)
;--------------------------------------------------------
; SL port for the RISC core
;--------------------------------------------------------
;	.file	"F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\2_PWM7占空比门控控制采样\FILE_ADC.C"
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
	global	_file_UART_TXD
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
r0x1008	res	1
r0x1009	res	1
r0x100A	res	1
r0x100B	res	1
;--------------------------------------------------------
; initialized data
;--------------------------------------------------------

;@Allocation info for local variables in function 'file_PWM'
;@file_PWM file_clrRam               Allocated to registers ;size:2
;@file_PWM file_init                 Allocated to registers ;size:2
;@file_PWM file_adcSet               Allocated to registers ;size:2
;@file_PWM file_adc_start            Allocated to registers ;size:2
;@file_PWM file_UART_TXD             Allocated to registers ;size:2
;@file_PWM RSRbits                   Allocated to registers ;size:1
;@file_PWM PCHbits                   Allocated to registers ;size:1
;@file_PWM PCLbits                   Allocated to registers ;size:1
;@file_PWM STATUSbits                Allocated to registers ;size:1
;@file_PWM TBRDHbits                 Allocated to registers ;size:1
;@file_PWM TBRDLbits                 Allocated to registers ;size:1
;@file_PWM CPUCONbits                Allocated to registers ;size:1
;@file_PWM IHRCCALbits               Allocated to registers ;size:1
;@file_PWM PORT5bits                 Allocated to registers ;size:1
;@file_PWM PORT6bits                 Allocated to registers ;size:1
;@file_PWM PORT7bits                 Allocated to registers ;size:1
;@file_PWM P5CONbits                 Allocated to registers ;size:1
;@file_PWM P6CONbits                 Allocated to registers ;size:1
;@file_PWM P7CONbits                 Allocated to registers ;size:1
;@file_PWM P5PHbits                  Allocated to registers ;size:1
;@file_PWM P6PHbits                  Allocated to registers ;size:1
;@file_PWM P7PHbits                  Allocated to registers ;size:1
;@file_PWM P5PDbits                  Allocated to registers ;size:1
;@file_PWM P6PDbits                  Allocated to registers ;size:1
;@file_PWM P7PDbits                  Allocated to registers ;size:1
;@file_PWM P5IWEbits                 Allocated to registers ;size:1
;@file_PWM P6IWEbits                 Allocated to registers ;size:1
;@file_PWM P7IWEbits                 Allocated to registers ;size:1
;@file_PWM P5AEbits                  Allocated to registers ;size:1
;@file_PWM P6AEbits                  Allocated to registers ;size:1
;@file_PWM P7AEbits                  Allocated to registers ;size:1
;@file_PWM ADATHbits                 Allocated to registers ;size:1
;@file_PWM ADATLbits                 Allocated to registers ;size:1
;@file_PWM DACONbits                 Allocated to registers ;size:1
;@file_PWM ADCON0bits                Allocated to registers ;size:1
;@file_PWM ADCON1bits                Allocated to registers ;size:1
;@file_PWM VREFCALbits               Allocated to registers ;size:1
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
;@file_PWM TC0CONbits                Allocated to registers ;size:1
;@file_PWM TC0Cbits                  Allocated to registers ;size:1
;@file_PWM PWM7DTLbits               Allocated to registers ;size:1
;@file_PWM PWM7CONbits               Allocated to registers ;size:1
;@file_PWM TC3CONbits                Allocated to registers ;size:1
;@file_PWM TC3CLbits                 Allocated to registers ;size:1
;@file_PWM TC3CHbits                 Allocated to registers ;size:1
;@file_PWM INTE0bits                 Allocated to registers ;size:1
;@file_PWM INTE1bits                 Allocated to registers ;size:1
;@file_PWM INTF0bits                 Allocated to registers ;size:1
;@file_PWM INTF1bits                 Allocated to registers ;size:1
;@file_PWM E2PCONbits                Allocated to registers ;size:1
;@file_PWM E2PDATLbits               Allocated to registers ;size:1
;@file_PWM E2PDATHbits               Allocated to registers ;size:1
;@file_PWM SSICON0bits               Allocated to registers ;size:1
;@file_PWM SSICON1bits               Allocated to registers ;size:1
;@file_PWM I2CADDRbits               Allocated to registers ;size:1
;@file_PWM SSIBUFbits                Allocated to registers ;size:1
;@file_PWM SSISR0bits                Allocated to registers ;size:1
;@file_PWM SSISR1bits                Allocated to registers ;size:1
;@file_PWM CMPCON0bits               Allocated to registers ;size:1
;@file_PWM CMPCON1bits               Allocated to registers ;size:1
;@file_PWM LEDRAM0bits               Allocated to registers ;size:1
;@file_PWM LEDRAM1bits               Allocated to registers ;size:1
;@file_PWM LEDRAM2bits               Allocated to registers ;size:1
;@file_PWM LEDRAM3bits               Allocated to registers ;size:1
;@file_PWM LEDRAM4bits               Allocated to registers ;size:1
;@file_PWM LEDRAM5bits               Allocated to registers ;size:1
;@file_PWM LEDRAM6bits               Allocated to registers ;size:1
;@file_PWM LEDRAM7bits               Allocated to registers ;size:1
;@file_PWM LEDCONbits                Allocated to registers ;size:1
;@file_PWM LEDDTbits                 Allocated to registers ;size:1
;@file_PWM IARbits                   Allocated to registers ;size:1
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
;@file_PWM TBRDH                     Allocated to registers ;size:1
;@file_PWM TBRDL                     Allocated to registers ;size:1
;@file_PWM CPUCON                    Allocated to registers ;size:1
;@file_PWM IHRCCAL                   Allocated to registers ;size:1
;@file_PWM PORT5                     Allocated to registers ;size:1
;@file_PWM PORT6                     Allocated to registers ;size:1
;@file_PWM PORT7                     Allocated to registers ;size:1
;@file_PWM P5CON                     Allocated to registers ;size:1
;@file_PWM P6CON                     Allocated to registers ;size:1
;@file_PWM P7CON                     Allocated to registers ;size:1
;@file_PWM P5PH                      Allocated to registers ;size:1
;@file_PWM P6PH                      Allocated to registers ;size:1
;@file_PWM P7PH                      Allocated to registers ;size:1
;@file_PWM P5PD                      Allocated to registers ;size:1
;@file_PWM P6PD                      Allocated to registers ;size:1
;@file_PWM P7PD                      Allocated to registers ;size:1
;@file_PWM P5IWE                     Allocated to registers ;size:1
;@file_PWM P6IWE                     Allocated to registers ;size:1
;@file_PWM P7IWE                     Allocated to registers ;size:1
;@file_PWM P5AE                      Allocated to registers ;size:1
;@file_PWM P6AE                      Allocated to registers ;size:1
;@file_PWM P7AE                      Allocated to registers ;size:1
;@file_PWM ADATH                     Allocated to registers ;size:1
;@file_PWM ADATL                     Allocated to registers ;size:1
;@file_PWM DACON                     Allocated to registers ;size:1
;@file_PWM ADCON0                    Allocated to registers ;size:1
;@file_PWM ADCON1                    Allocated to registers ;size:1
;@file_PWM VREFCAL                   Allocated to registers ;size:1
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
;@file_PWM TC0CON                    Allocated to registers ;size:1
;@file_PWM TC0C                      Allocated to registers ;size:1
;@file_PWM PWM7DTL                   Allocated to registers ;size:1
;@file_PWM PWM7CON                   Allocated to registers ;size:1
;@file_PWM TC3CON                    Allocated to registers ;size:1
;@file_PWM TC3CL                     Allocated to registers ;size:1
;@file_PWM TC3CH                     Allocated to registers ;size:1
;@file_PWM INTE0                     Allocated to registers ;size:1
;@file_PWM INTE1                     Allocated to registers ;size:1
;@file_PWM INTF0                     Allocated to registers ;size:1
;@file_PWM INTF1                     Allocated to registers ;size:1
;@file_PWM E2PCON                    Allocated to registers ;size:1
;@file_PWM E2PDATL                   Allocated to registers ;size:1
;@file_PWM E2PDATH                   Allocated to registers ;size:1
;@file_PWM SSICON0                   Allocated to registers ;size:1
;@file_PWM SSICON1                   Allocated to registers ;size:1
;@file_PWM I2CADDR                   Allocated to registers ;size:1
;@file_PWM SSIBUF                    Allocated to registers ;size:1
;@file_PWM SSISR0                    Allocated to registers ;size:1
;@file_PWM SSISR1                    Allocated to registers ;size:1
;@file_PWM CMPCON0                   Allocated to registers ;size:1
;@file_PWM CMPCON1                   Allocated to registers ;size:1
;@file_PWM LEDRAM0                   Allocated to registers ;size:1
;@file_PWM LEDRAM1                   Allocated to registers ;size:1
;@file_PWM LEDRAM2                   Allocated to registers ;size:1
;@file_PWM LEDRAM3                   Allocated to registers ;size:1
;@file_PWM LEDRAM4                   Allocated to registers ;size:1
;@file_PWM LEDRAM5                   Allocated to registers ;size:1
;@file_PWM LEDRAM6                   Allocated to registers ;size:1
;@file_PWM LEDRAM7                   Allocated to registers ;size:1
;@file_PWM LEDCON                    Allocated to registers ;size:1
;@file_PWM LEDDT                     Allocated to registers ;size:1
;@file_PWM IAR                       Allocated to registers ;size:1
;@end Allocation info for local variables in function 'file_PWM';
;@Allocation info for local variables in function 'file_UART_TXD'
;@file_UART_TXD reg_uartTXD               Allocated to registers ;size:1
;@end Allocation info for local variables in function 'file_UART_TXD';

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
;; Starting pCode block
S_FILE_ADC__file_UART_TXD	code
_file_UART_TXD:	;Function start
; 2 exit points
;	.line	128; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\2_PWM7占空比门控控制采样\FILE_ADC.C	void file_UART_TXD(unsigned char reg_uartTXD)
	MOV	_SSIBUF,A
_00122_DS_:
;	.line	131; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\2_PWM7占空比门控控制采样\FILE_ADC.C	while(!TI);
	JBTS	_SSISR1bits,5
	JMP	_00122_DS_
;	.line	132; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\2_PWM7占空比门控控制采样\FILE_ADC.C	TI = 0;
	BTC	_SSISR1bits,5
;	.line	133; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\2_PWM7占空比门控控制采样\FILE_ADC.C	}
	RET	
; exit point of _file_UART_TXD

;***
;  pBlock Stats: dbName = C
;***
;has an exit
;functions called:
;   _file_UART_TXD
;   _file_UART_TXD
;   _file_UART_TXD
;   _file_UART_TXD
;   _file_UART_TXD
;   _file_UART_TXD
;   _file_UART_TXD
;   _file_UART_TXD
;4 compiler assigned registers:
;   r0x1008
;   r0x1009
;   r0x100A
;   r0x100B
;; Starting pCode block
S_FILE_ADC__file_adc_start	code
_file_adc_start:	;Function start
; 2 exit points
;	.line	105; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\2_PWM7占空比门控控制采样\FILE_ADC.C	if(bit_adrun_EN)
	JBTS	_flag_mode,1
	JMP	_00117_DS_
;	.line	107; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\2_PWM7占空比门控控制采样\FILE_ADC.C	bit_adrun_EN = 0;	//
	BTC	_flag_mode,1
;	.line	108; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\2_PWM7占空比门控控制采样\FILE_ADC.C	adcData_buff = ((DACON & 0x0F) << 8) + ADATL;	//存放AD采集结果
	MOV	A,@0x0f
	AND	A,_DACON
	MOV	r0x1008,A
	MOV	A,r0x1008
	MOV	r0x100B,A
	MOV	r0x1009,A
	CLR	r0x100A
;;100	MOV	A,r0x1009
	CLR	r0x1008
	MOV	A,_ADATL
	MOV	r0x1009,A
	CLR	r0x100A
	MOV	A,r0x1009
	ADD	A,r0x1008
	MOV	_adcData_buff,A
	MOV	A,r0x100B
	MOV	(_adcData_buff + 1),A
	MOV	A,@0x00
	MOV	A,@0x00
	JBTC	STATUS,0
	IJA	r0x100A
	ADD	(_adcData_buff + 1),A
;	.line	109; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\2_PWM7占空比门控控制采样\FILE_ADC.C	adcData_sum_temp += adcData_buff;	
	MOV	A,_adcData_buff
	ADD	_adcData_sum_temp,A
	MOV	A,(_adcData_buff + 1)
	MOV	A,(_adcData_buff + 1)
	JBTC	STATUS,0
	IJA	(_adcData_buff + 1)
	ADD	(_adcData_sum_temp + 1),A
;	.line	110; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\2_PWM7占空比门控控制采样\FILE_ADC.C	reg_adCont++;
	INC	_reg_adCont
;	.line	111; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\2_PWM7占空比门控控制采样\FILE_ADC.C	if(reg_adCont >= 8)
	MOV	A,@0x08
	SUB	A,_reg_adCont
	JBTS	STATUS,0
	JMP	_00117_DS_
;	.line	113; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\2_PWM7占空比门控控制采样\FILE_ADC.C	reg_adCont = 0;
	CLR	_reg_adCont
;	.line	114; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\2_PWM7占空比门控控制采样\FILE_ADC.C	adcData_sum = adcData_sum_temp / 8;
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
;	.line	116; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\2_PWM7占空比门控控制采样\FILE_ADC.C	file_UART_TXD(0x22);
	MOV	A,@0x22
	CALL	_file_UART_TXD
;	.line	117; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\2_PWM7占空比门控控制采样\FILE_ADC.C	file_UART_TXD(adcData_sum >> 8);//高位
	MOV	A,(_adcData_sum + 1)
	MOV	r0x100A,A
	MOV	r0x1008,A
	CLR	r0x1009
;;99	MOV	A,r0x1008
	MOV	A,r0x100A
	CALL	_file_UART_TXD
;	.line	118; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\2_PWM7占空比门控控制采样\FILE_ADC.C	file_UART_TXD(adcData_sum);		//低位
	MOV	A,_adcData_sum
	MOV	r0x1008,A
	MOV	A,r0x1008
	CALL	_file_UART_TXD
;	.line	119; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\2_PWM7占空比门控控制采样\FILE_ADC.C	file_UART_TXD(0xaa);
	MOV	A,@0xaa
	CALL	_file_UART_TXD
;	.line	121; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\2_PWM7占空比门控控制采样\FILE_ADC.C	adcData_sum_temp = 0;
	CLR	_adcData_sum_temp
	CLR	(_adcData_sum_temp + 1)
;	.line	124; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\2_PWM7占空比门控控制采样\FILE_ADC.C	}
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
;	.line	35; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\2_PWM7占空比门控控制采样\FILE_ADC.C	SSICON0 = 0xa0;
	MOV	A,@0xa0
	MOV	_SSICON0,A
;	.line	36; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\2_PWM7占空比门控控制采样\FILE_ADC.C	SSICON1 = 0x08;			//
	MOV	A,@0x08
	MOV	_SSICON1,A
;	.line	37; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\2_PWM7占空比门控控制采样\FILE_ADC.C	SSICON0 |= 0x18;
	MOV	A,@0x18
	OR	_SSICON0,A
;	.line	38; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\2_PWM7占空比门控控制采样\FILE_ADC.C	TC3CH = 0xe6;			//tc3=26*1/16M*2=3.25us
	MOV	A,@0xe6
	MOV	_TC3CH,A
;	.line	39; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\2_PWM7占空比门控控制采样\FILE_ADC.C	TC3CL = 0xe6;			//3.25*32=104us--对应波特率9600
	MOV	A,@0xe6
	MOV	_TC3CL,A
;	.line	40; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\2_PWM7占空比门控控制采样\FILE_ADC.C	TC3CON = 0xa8;
	MOV	A,@0xa8
	MOV	_TC3CON,A
;	.line	45; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\2_PWM7占空比门控控制采样\FILE_ADC.C	P5CON  = 0x01;			//P50设为输入
	MOV	A,@0x01
	MOV	_P5CON,A
;	.line	46; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\2_PWM7占空比门控控制采样\FILE_ADC.C	P5AE = 0x01;			//模拟口
	MOV	A,@0x01
	MOV	_P5AE,A
;	.line	47; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\2_PWM7占空比门控控制采样\FILE_ADC.C	ADCON0 = 0x00;			//bit<7:3>:AD口选择
	CLR	_ADCON0
;	.line	51; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\2_PWM7占空比门控控制采样\FILE_ADC.C	ADCON1  = 0x09;			//bit3:1:PWM7占空比下降沿控制ADC采样
	MOV	A,@0x09
	MOV	_ADCON1,A
;	.line	98; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\2_PWM7占空比门控控制采样\FILE_ADC.C	ADEN = 1;
	BTS	_ADCON1bits,6
;	.line	99; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\2_PWM7占空比门控控制采样\FILE_ADC.C	}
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
;	.line	21; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\2_PWM7占空比门控控制采样\FILE_ADC.C	TC2PRDL = 0xa0;			//周期低8位 4000=fa0
	MOV	A,@0xa0
	MOV	_TC2PRDL,A
;	.line	22; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\2_PWM7占空比门控控制采样\FILE_ADC.C	TC2PRDTH = 0xf0;		//周期高四位
	MOV	A,@0xf0
	MOV	_TC2PRDTH,A
;	.line	23; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\2_PWM7占空比门控控制采样\FILE_ADC.C	PWM7DTL = 0xd0;			//占空比低8位 2000=7d0
	MOV	A,@0xd0
	MOV	_PWM7DTL,A
;	.line	24; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\2_PWM7占空比门控控制采样\FILE_ADC.C	PWM7CON = 0x07;			//PWM7控制及占空比高4位寄存器
	MOV	A,@0x07
	MOV	_PWM7CON,A
;	.line	26; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\2_PWM7占空比门控控制采样\FILE_ADC.C	TC2CON = 0x89;			//bit4:0:Fosc  1:ILRC
	MOV	A,@0x89
	MOV	_TC2CON,A
;	.line	28; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\2_PWM7占空比门控控制采样\FILE_ADC.C	}
	RET	
; exit point of _file_PWM


;	code size estimation:
;	  102+    0 =   102 instructions (  204 byte)

	end
