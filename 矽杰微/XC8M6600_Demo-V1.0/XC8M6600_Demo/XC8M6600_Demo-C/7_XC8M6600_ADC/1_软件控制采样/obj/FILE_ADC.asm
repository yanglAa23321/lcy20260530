;--------------------------------------------------------
; File Created by SLCC : free open source ANSI-C Compiler
; Version 3.6.0 #Sep 28 2025 (MSVC)
;--------------------------------------------------------
; SL port for the RISC core
;--------------------------------------------------------
;	.file	"D:\矽杰微\XC8M6600_DEMO-V1.0\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\1_软件控制采样\FILE_ADC.C"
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
r0x100A	res	1
r0x100B	res	1
r0x100C	res	1
r0x100D	res	1
;--------------------------------------------------------
; initialized data
;--------------------------------------------------------

;@Allocation info for local variables in function 'file_adcSet'
;@file_adcSet file_clrRam               Allocated to registers ;size:2
;@file_adcSet file_init                 Allocated to registers ;size:2
;@file_adcSet file_adc_start            Allocated to registers ;size:2
;@file_adcSet file_UART_TXD             Allocated to registers ;size:2
;@file_adcSet RSRbits                   Allocated to registers ;size:1
;@file_adcSet PCHbits                   Allocated to registers ;size:1
;@file_adcSet PCLbits                   Allocated to registers ;size:1
;@file_adcSet STATUSbits                Allocated to registers ;size:1
;@file_adcSet TBRDHbits                 Allocated to registers ;size:1
;@file_adcSet TBRDLbits                 Allocated to registers ;size:1
;@file_adcSet CPUCONbits                Allocated to registers ;size:1
;@file_adcSet IHRCCALbits               Allocated to registers ;size:1
;@file_adcSet PORT5bits                 Allocated to registers ;size:1
;@file_adcSet PORT6bits                 Allocated to registers ;size:1
;@file_adcSet PORT7bits                 Allocated to registers ;size:1
;@file_adcSet P5CONbits                 Allocated to registers ;size:1
;@file_adcSet P6CONbits                 Allocated to registers ;size:1
;@file_adcSet P7CONbits                 Allocated to registers ;size:1
;@file_adcSet P5PHbits                  Allocated to registers ;size:1
;@file_adcSet P6PHbits                  Allocated to registers ;size:1
;@file_adcSet P7PHbits                  Allocated to registers ;size:1
;@file_adcSet P5PDbits                  Allocated to registers ;size:1
;@file_adcSet P6PDbits                  Allocated to registers ;size:1
;@file_adcSet P7PDbits                  Allocated to registers ;size:1
;@file_adcSet P5IWEbits                 Allocated to registers ;size:1
;@file_adcSet P6IWEbits                 Allocated to registers ;size:1
;@file_adcSet P7IWEbits                 Allocated to registers ;size:1
;@file_adcSet P5AEbits                  Allocated to registers ;size:1
;@file_adcSet P6AEbits                  Allocated to registers ;size:1
;@file_adcSet P7AEbits                  Allocated to registers ;size:1
;@file_adcSet ADATHbits                 Allocated to registers ;size:1
;@file_adcSet ADATLbits                 Allocated to registers ;size:1
;@file_adcSet DACONbits                 Allocated to registers ;size:1
;@file_adcSet ADCON0bits                Allocated to registers ;size:1
;@file_adcSet ADCON1bits                Allocated to registers ;size:1
;@file_adcSet VREFCALbits               Allocated to registers ;size:1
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
;@file_adcSet TC0CONbits                Allocated to registers ;size:1
;@file_adcSet TC0Cbits                  Allocated to registers ;size:1
;@file_adcSet PWM7DTLbits               Allocated to registers ;size:1
;@file_adcSet PWM7CONbits               Allocated to registers ;size:1
;@file_adcSet TC3CONbits                Allocated to registers ;size:1
;@file_adcSet TC3CLbits                 Allocated to registers ;size:1
;@file_adcSet TC3CHbits                 Allocated to registers ;size:1
;@file_adcSet INTE0bits                 Allocated to registers ;size:1
;@file_adcSet INTE1bits                 Allocated to registers ;size:1
;@file_adcSet INTF0bits                 Allocated to registers ;size:1
;@file_adcSet INTF1bits                 Allocated to registers ;size:1
;@file_adcSet E2PCONbits                Allocated to registers ;size:1
;@file_adcSet E2PDATLbits               Allocated to registers ;size:1
;@file_adcSet E2PDATHbits               Allocated to registers ;size:1
;@file_adcSet SSICON0bits               Allocated to registers ;size:1
;@file_adcSet SSICON1bits               Allocated to registers ;size:1
;@file_adcSet I2CADDRbits               Allocated to registers ;size:1
;@file_adcSet SSIBUFbits                Allocated to registers ;size:1
;@file_adcSet SSISR0bits                Allocated to registers ;size:1
;@file_adcSet SSISR1bits                Allocated to registers ;size:1
;@file_adcSet CMPCON0bits               Allocated to registers ;size:1
;@file_adcSet CMPCON1bits               Allocated to registers ;size:1
;@file_adcSet LEDRAM0bits               Allocated to registers ;size:1
;@file_adcSet LEDRAM1bits               Allocated to registers ;size:1
;@file_adcSet LEDRAM2bits               Allocated to registers ;size:1
;@file_adcSet LEDRAM3bits               Allocated to registers ;size:1
;@file_adcSet LEDRAM4bits               Allocated to registers ;size:1
;@file_adcSet LEDRAM5bits               Allocated to registers ;size:1
;@file_adcSet LEDRAM6bits               Allocated to registers ;size:1
;@file_adcSet LEDRAM7bits               Allocated to registers ;size:1
;@file_adcSet LEDCONbits                Allocated to registers ;size:1
;@file_adcSet LEDDTbits                 Allocated to registers ;size:1
;@file_adcSet IARbits                   Allocated to registers ;size:1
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
;@file_adcSet TBRDH                     Allocated to registers ;size:1
;@file_adcSet TBRDL                     Allocated to registers ;size:1
;@file_adcSet CPUCON                    Allocated to registers ;size:1
;@file_adcSet IHRCCAL                   Allocated to registers ;size:1
;@file_adcSet PORT5                     Allocated to registers ;size:1
;@file_adcSet PORT6                     Allocated to registers ;size:1
;@file_adcSet PORT7                     Allocated to registers ;size:1
;@file_adcSet P5CON                     Allocated to registers ;size:1
;@file_adcSet P6CON                     Allocated to registers ;size:1
;@file_adcSet P7CON                     Allocated to registers ;size:1
;@file_adcSet P5PH                      Allocated to registers ;size:1
;@file_adcSet P6PH                      Allocated to registers ;size:1
;@file_adcSet P7PH                      Allocated to registers ;size:1
;@file_adcSet P5PD                      Allocated to registers ;size:1
;@file_adcSet P6PD                      Allocated to registers ;size:1
;@file_adcSet P7PD                      Allocated to registers ;size:1
;@file_adcSet P5IWE                     Allocated to registers ;size:1
;@file_adcSet P6IWE                     Allocated to registers ;size:1
;@file_adcSet P7IWE                     Allocated to registers ;size:1
;@file_adcSet P5AE                      Allocated to registers ;size:1
;@file_adcSet P6AE                      Allocated to registers ;size:1
;@file_adcSet P7AE                      Allocated to registers ;size:1
;@file_adcSet ADATH                     Allocated to registers ;size:1
;@file_adcSet ADATL                     Allocated to registers ;size:1
;@file_adcSet DACON                     Allocated to registers ;size:1
;@file_adcSet ADCON0                    Allocated to registers ;size:1
;@file_adcSet ADCON1                    Allocated to registers ;size:1
;@file_adcSet VREFCAL                   Allocated to registers ;size:1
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
;@file_adcSet TC0CON                    Allocated to registers ;size:1
;@file_adcSet TC0C                      Allocated to registers ;size:1
;@file_adcSet PWM7DTL                   Allocated to registers ;size:1
;@file_adcSet PWM7CON                   Allocated to registers ;size:1
;@file_adcSet TC3CON                    Allocated to registers ;size:1
;@file_adcSet TC3CL                     Allocated to registers ;size:1
;@file_adcSet TC3CH                     Allocated to registers ;size:1
;@file_adcSet INTE0                     Allocated to registers ;size:1
;@file_adcSet INTE1                     Allocated to registers ;size:1
;@file_adcSet INTF0                     Allocated to registers ;size:1
;@file_adcSet INTF1                     Allocated to registers ;size:1
;@file_adcSet E2PCON                    Allocated to registers ;size:1
;@file_adcSet E2PDATL                   Allocated to registers ;size:1
;@file_adcSet E2PDATH                   Allocated to registers ;size:1
;@file_adcSet SSICON0                   Allocated to registers ;size:1
;@file_adcSet SSICON1                   Allocated to registers ;size:1
;@file_adcSet I2CADDR                   Allocated to registers ;size:1
;@file_adcSet SSIBUF                    Allocated to registers ;size:1
;@file_adcSet SSISR0                    Allocated to registers ;size:1
;@file_adcSet SSISR1                    Allocated to registers ;size:1
;@file_adcSet CMPCON0                   Allocated to registers ;size:1
;@file_adcSet CMPCON1                   Allocated to registers ;size:1
;@file_adcSet LEDRAM0                   Allocated to registers ;size:1
;@file_adcSet LEDRAM1                   Allocated to registers ;size:1
;@file_adcSet LEDRAM2                   Allocated to registers ;size:1
;@file_adcSet LEDRAM3                   Allocated to registers ;size:1
;@file_adcSet LEDRAM4                   Allocated to registers ;size:1
;@file_adcSet LEDRAM5                   Allocated to registers ;size:1
;@file_adcSet LEDRAM6                   Allocated to registers ;size:1
;@file_adcSet LEDRAM7                   Allocated to registers ;size:1
;@file_adcSet LEDCON                    Allocated to registers ;size:1
;@file_adcSet LEDDT                     Allocated to registers ;size:1
;@file_adcSet IAR                       Allocated to registers ;size:1
;@end Allocation info for local variables in function 'file_adcSet';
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
;	.line	124; D:\矽杰微\XC8M6600_DEMO-V1.0\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\1_软件控制采样\FILE_ADC.C	void file_UART_TXD(unsigned char reg_uartTXD)
	MOV	_SSIBUF,A
_00137_DS_:
;	.line	127; D:\矽杰微\XC8M6600_DEMO-V1.0\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\1_软件控制采样\FILE_ADC.C	while(!TI);
	JBTS	_SSISR1bits,5
	JMP	_00137_DS_
;	.line	128; D:\矽杰微\XC8M6600_DEMO-V1.0\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\1_软件控制采样\FILE_ADC.C	TI = 0;
	BTC	_SSISR1bits,5
;	.line	129; D:\矽杰微\XC8M6600_DEMO-V1.0\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\1_软件控制采样\FILE_ADC.C	}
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
;   r0x100A
;   r0x100B
;   r0x100C
;   r0x100D
;; Starting pCode block
S_FILE_ADC__file_adc_start	code
_file_adc_start:	;Function start
; 2 exit points
;	.line	84; D:\矽杰微\XC8M6600_DEMO-V1.0\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\1_软件控制采样\FILE_ADC.C	if(!bit_adrun_EN)
	JBTC	_flag_mode,1
	JMP	_00110_DS_
;	.line	86; D:\矽杰微\XC8M6600_DEMO-V1.0\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\1_软件控制采样\FILE_ADC.C	ADRUN = 1;			//使能AD转换	
	BTS	_ADCON1bits,7
;	.line	87; D:\矽杰微\XC8M6600_DEMO-V1.0\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\1_软件控制采样\FILE_ADC.C	bit_adrun_EN = 1;	//
	BTS	_flag_mode,1
_00110_DS_:
;	.line	89; D:\矽杰微\XC8M6600_DEMO-V1.0\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\1_软件控制采样\FILE_ADC.C	if(ADRUN)
	JBTS	_ADCON1bits,7
	JMP	_00116_DS_
;	.line	91; D:\矽杰微\XC8M6600_DEMO-V1.0\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\1_软件控制采样\FILE_ADC.C	reg_delayT++;		
	INC	_reg_delayT
	JBTC	STATUS,2
	INC	(_reg_delayT + 1)
;	.line	92; D:\矽杰微\XC8M6600_DEMO-V1.0\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\1_软件控制采样\FILE_ADC.C	if(reg_delayT >= 50)//超时
	MOV	A,@0x00
	SUB	A,(_reg_delayT + 1)
	JBTS	STATUS,2
	JMP	_00132_DS_
	MOV	A,@0x32
	SUB	A,_reg_delayT
_00132_DS_:
	JBTS	STATUS,0
	JMP	_00118_DS_
;	.line	94; D:\矽杰微\XC8M6600_DEMO-V1.0\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\1_软件控制采样\FILE_ADC.C	reg_delayT = 0;					
	CLR	_reg_delayT
	CLR	(_reg_delayT + 1)
;	.line	95; D:\矽杰微\XC8M6600_DEMO-V1.0\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\1_软件控制采样\FILE_ADC.C	ADEN = 0;
	BTC	_ADCON1bits,6
;	.line	96; D:\矽杰微\XC8M6600_DEMO-V1.0\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\1_软件控制采样\FILE_ADC.C	ADEN = 1;
	BTS	_ADCON1bits,6
	JMP	_00118_DS_
_00116_DS_:
;	.line	102; D:\矽杰微\XC8M6600_DEMO-V1.0\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\1_软件控制采样\FILE_ADC.C	bit_adrun_EN = 0;
	BTC	_flag_mode,1
;	.line	103; D:\矽杰微\XC8M6600_DEMO-V1.0\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\1_软件控制采样\FILE_ADC.C	reg_delayT = 0;
	CLR	_reg_delayT
	CLR	(_reg_delayT + 1)
;	.line	104; D:\矽杰微\XC8M6600_DEMO-V1.0\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\1_软件控制采样\FILE_ADC.C	adcData_buff = ((DACON & 0x0F) << 8) + ADATL;	//存放AD采集结果
	MOV	A,@0x0f
	AND	A,_DACON
	MOV	r0x100A,A
	MOV	A,r0x100A
	MOV	r0x100D,A
	MOV	r0x100B,A
	CLR	r0x100C
;;100	MOV	A,r0x100B
	CLR	r0x100A
	MOV	A,_ADATL
	MOV	r0x100B,A
	CLR	r0x100C
	MOV	A,r0x100B
	ADD	A,r0x100A
	MOV	_adcData_buff,A
	MOV	A,r0x100D
	MOV	(_adcData_buff + 1),A
	MOV	A,@0x00
	MOV	A,@0x00
	JBTC	STATUS,0
	IJA	r0x100C
	ADD	(_adcData_buff + 1),A
;	.line	105; D:\矽杰微\XC8M6600_DEMO-V1.0\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\1_软件控制采样\FILE_ADC.C	adcData_sum_temp += adcData_buff;	
	MOV	A,_adcData_buff
	ADD	_adcData_sum_temp,A
	MOV	A,(_adcData_buff + 1)
	MOV	A,(_adcData_buff + 1)
	JBTC	STATUS,0
	IJA	(_adcData_buff + 1)
	ADD	(_adcData_sum_temp + 1),A
;	.line	106; D:\矽杰微\XC8M6600_DEMO-V1.0\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\1_软件控制采样\FILE_ADC.C	reg_adCont++;
	INC	_reg_adCont
;	.line	107; D:\矽杰微\XC8M6600_DEMO-V1.0\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\1_软件控制采样\FILE_ADC.C	if(reg_adCont >= 8)
	MOV	A,@0x08
	SUB	A,_reg_adCont
	JBTS	STATUS,0
	JMP	_00118_DS_
;	.line	109; D:\矽杰微\XC8M6600_DEMO-V1.0\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\1_软件控制采样\FILE_ADC.C	reg_adCont = 0;
	CLR	_reg_adCont
;	.line	110; D:\矽杰微\XC8M6600_DEMO-V1.0\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\1_软件控制采样\FILE_ADC.C	adcData_sum = adcData_sum_temp / 8;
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
;	.line	112; D:\矽杰微\XC8M6600_DEMO-V1.0\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\1_软件控制采样\FILE_ADC.C	file_UART_TXD(0x22);
	MOV	A,@0x22
	CALL	_file_UART_TXD
;	.line	113; D:\矽杰微\XC8M6600_DEMO-V1.0\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\1_软件控制采样\FILE_ADC.C	file_UART_TXD(adcData_sum >> 8);//高位
	MOV	A,(_adcData_sum + 1)
	MOV	r0x100C,A
	MOV	r0x100A,A
	CLR	r0x100B
;;99	MOV	A,r0x100A
	MOV	A,r0x100C
	CALL	_file_UART_TXD
;	.line	114; D:\矽杰微\XC8M6600_DEMO-V1.0\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\1_软件控制采样\FILE_ADC.C	file_UART_TXD(adcData_sum);		//低位
	MOV	A,_adcData_sum
	MOV	r0x100A,A
	MOV	A,r0x100A
	CALL	_file_UART_TXD
;	.line	115; D:\矽杰微\XC8M6600_DEMO-V1.0\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\1_软件控制采样\FILE_ADC.C	file_UART_TXD(0xaa);
	MOV	A,@0xaa
	CALL	_file_UART_TXD
;	.line	117; D:\矽杰微\XC8M6600_DEMO-V1.0\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\1_软件控制采样\FILE_ADC.C	adcData_sum_temp = 0;
	CLR	_adcData_sum_temp
	CLR	(_adcData_sum_temp + 1)
;	.line	120; D:\矽杰微\XC8M6600_DEMO-V1.0\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\1_软件控制采样\FILE_ADC.C	}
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
;	.line	18; D:\矽杰微\XC8M6600_DEMO-V1.0\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\1_软件控制采样\FILE_ADC.C	SSICON0 = 0xa0;
	MOV	A,@0xa0
	MOV	_SSICON0,A
;	.line	19; D:\矽杰微\XC8M6600_DEMO-V1.0\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\1_软件控制采样\FILE_ADC.C	SSICON1 = 0x08;			//
	MOV	A,@0x08
	MOV	_SSICON1,A
;	.line	20; D:\矽杰微\XC8M6600_DEMO-V1.0\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\1_软件控制采样\FILE_ADC.C	SSICON0 |= 0x18;
	MOV	A,@0x18
	OR	_SSICON0,A
;	.line	21; D:\矽杰微\XC8M6600_DEMO-V1.0\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\1_软件控制采样\FILE_ADC.C	TC3CH = 0xe6;			//tc3=26*1/16M*2=3.25us
	MOV	A,@0xe6
	MOV	_TC3CH,A
;	.line	22; D:\矽杰微\XC8M6600_DEMO-V1.0\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\1_软件控制采样\FILE_ADC.C	TC3CL = 0xe6;			//3.25*32=104us--对应波特率9600
	MOV	A,@0xe6
	MOV	_TC3CL,A
;	.line	23; D:\矽杰微\XC8M6600_DEMO-V1.0\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\1_软件控制采样\FILE_ADC.C	TC3CON = 0xa8;
	MOV	A,@0xa8
	MOV	_TC3CON,A
;	.line	64; D:\矽杰微\XC8M6600_DEMO-V1.0\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\1_软件控制采样\FILE_ADC.C	DACON  = 0xc0;			//bit7:DAC使能	
	MOV	A,@0xc0
	MOV	_DACON,A
;	.line	68; D:\矽杰微\XC8M6600_DEMO-V1.0\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\1_软件控制采样\FILE_ADC.C	VREFCAL = 0x00;			//调整电压1.2V~4.9V	
	CLR	_VREFCAL
;	.line	69; D:\矽杰微\XC8M6600_DEMO-V1.0\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\1_软件控制采样\FILE_ADC.C	ADCON0 = 0x98;			//bit<7:3>:AD口选择
	MOV	A,@0x98
	MOV	_ADCON0,A
;	.line	73; D:\矽杰微\XC8M6600_DEMO-V1.0\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\1_软件控制采样\FILE_ADC.C	ADCON1  = 0x01;			//bit<2:0>:参考电压-000-VBG(1.25V),001-2V,010-3V	
	MOV	A,@0x01
	MOV	_ADCON1,A
;	.line	77; D:\矽杰微\XC8M6600_DEMO-V1.0\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\1_软件控制采样\FILE_ADC.C	ADEN = 1;				//AD使能
	BTS	_ADCON1bits,6
;	.line	78; D:\矽杰微\XC8M6600_DEMO-V1.0\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\1_软件控制采样\FILE_ADC.C	}
	RET	
; exit point of _file_adcSet


;	code size estimation:
;	  113+    0 =   113 instructions (  226 byte)

	end
