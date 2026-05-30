;--------------------------------------------------------
; File Created by SLCC : free open source ANSI-C Compiler
; Version 3.6.0 #Sep 28 2025 (MSVC)
;--------------------------------------------------------
; SL port for the RISC core
;--------------------------------------------------------
;	.file	"E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\FILE_ADC.C"
	list	p=XC8M6600
	radix dec
	include "XC8M6600.inc"
;--------------------------------------------------------
; external declarations
;--------------------------------------------------------
	extern	_file_clrRam
	extern	_file_init
	extern	_file_project_init
	extern	_file_PWM
	extern	_file_Timer
	extern	_file_scanKey
	extern	_file_keyDeal
	extern	_file_SLEEP
	extern	_file_CAP_lvbo
	extern	_file_UART
	extern	_file_UART_DATE
	extern	_file_INT
	extern	_file_IDLEWake_slep
	extern	_file_CMP
	extern	_file_LED
	extern	_file_RTC
	extern	_file_LCD
	extern	_file_display
	extern	_file_led_out
	extern	_file_WDTWake_slep
	extern	_EEPROM_WRITE_INT
	extern	_EEPROM_READ_INT
	extern	_file_clr_allseg
	extern	_delayMs
	extern	_Memory_Write
	extern	_Memory_Read
	extern	_Write_parameter
	extern	_Read_parameter
	extern	_ADC_Select
	extern	_AD_Init
	extern	_Cycle
	extern	_Delay_ms
	extern	_Delay_us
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
	extern	_E2PDAT_READH
	extern	_E2PDAT_READL
	extern	_reg_DatBuff_L1
	extern	_reg_DatBuff_H1
	extern	_Pwm
	extern	_Duty
	extern	_Speed
	extern	_Time_Hall
	extern	_My_flag
	extern	_Q2
	extern	_flag_mode
	extern	_flag_mode1
	extern	_flag_mode2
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
	global	_file_adc_start
	global	_file_adcSet
	global	_reg_adCont
	global	_adcData_buff
	global	_adcData_sum
	global	_Read_data

;--------------------------------------------------------
; global definitions
;--------------------------------------------------------
UD_FILE_ADC_0	udata
_reg_adCont	res	1

UD_FILE_ADC_1	udata
_adcData_buff	res	2

UD_FILE_ADC_2	udata
_adcData_sum	res	2

UD_FILE_ADC_3	udata
_Read_data	res	2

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

;@Allocation info for local variables in function 'file_adcSet'
;@file_adcSet file_clrRam               Allocated to registers ;size:2
;@file_adcSet file_init                 Allocated to registers ;size:2
;@file_adcSet file_project_init         Allocated to registers ;size:2
;@file_adcSet file_PWM                  Allocated to registers ;size:2
;@file_adcSet file_Timer                Allocated to registers ;size:2
;@file_adcSet file_scanKey              Allocated to registers ;size:2
;@file_adcSet file_keyDeal              Allocated to registers ;size:2
;@file_adcSet file_SLEEP                Allocated to registers ;size:2
;@file_adcSet file_CAP_lvbo             Allocated to registers ;size:2
;@file_adcSet file_UART                 Allocated to registers ;size:2
;@file_adcSet file_UART_DATE            Allocated to registers ;size:2
;@file_adcSet file_adc_start            Allocated to registers ;size:2
;@file_adcSet file_INT                  Allocated to registers ;size:2
;@file_adcSet file_IDLEWake_slep        Allocated to registers ;size:2
;@file_adcSet file_CMP                  Allocated to registers ;size:2
;@file_adcSet file_LED                  Allocated to registers ;size:2
;@file_adcSet file_RTC                  Allocated to registers ;size:2
;@file_adcSet file_LCD                  Allocated to registers ;size:2
;@file_adcSet file_display              Allocated to registers ;size:2
;@file_adcSet file_led_out              Allocated to registers ;size:2
;@file_adcSet file_WDTWake_slep         Allocated to registers ;size:2
;@file_adcSet EEPROM_WRITE_INT          Allocated to registers ;size:2
;@file_adcSet EEPROM_READ_INT           Allocated to registers ;size:2
;@file_adcSet file_clr_allseg           Allocated to registers ;size:2
;@file_adcSet delayMs                   Allocated to registers ;size:2
;@file_adcSet Memory_Write              Allocated to registers ;size:2
;@file_adcSet Memory_Read               Allocated to registers ;size:2
;@file_adcSet Write_parameter           Allocated to registers ;size:2
;@file_adcSet Read_parameter            Allocated to registers ;size:2
;@file_adcSet ADC_Select                Allocated to registers ;size:2
;@file_adcSet AD_Init                   Allocated to registers ;size:2
;@file_adcSet Cycle                     Allocated to registers ;size:2
;@file_adcSet Delay_ms                  Allocated to registers ;size:2
;@file_adcSet Delay_us                  Allocated to registers ;size:2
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
;@file_adcSet E2PDAT_READH              Allocated to registers ;size:1
;@file_adcSet E2PDAT_READL              Allocated to registers ;size:1
;@file_adcSet reg_DatBuff_L1            Allocated to registers ;size:1
;@file_adcSet reg_DatBuff_H1            Allocated to registers ;size:1
;@file_adcSet Pwm                       Allocated to registers ;size:2
;@file_adcSet Duty                      Allocated to registers ;size:2
;@file_adcSet Speed                     Allocated to registers ;size:2
;@file_adcSet Time_Hall                 Allocated to registers ;size:2
;@file_adcSet My_flag                   Allocated to registers ;size:40
;@file_adcSet Q2                        Allocated to registers ;size:2
;@file_adcSet flag_mode                 Allocated to registers ;size:1
;@file_adcSet flag_mode1                Allocated to registers ;size:1
;@file_adcSet flag_mode2                Allocated to registers ;size:1
;@file_adcSet flag_key                  Allocated to registers ;size:1
;@file_adcSet reg_adCont                Allocated to registers ;size:1
;@file_adcSet adcData_buff              Allocated to registers ;size:2
;@file_adcSet adcData_sum               Allocated to registers ;size:2
;@file_adcSet Read_data                 Allocated to registers ;size:2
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
;4 compiler assigned registers:
;   r0x1008
;   r0x1009
;   r0x100A
;   r0x100B
;; Starting pCode block
S_FILE_ADC__file_adc_start	code
_file_adc_start:	;Function start
; 2 exit points
;	.line	75; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\FILE_ADC.C	if(bit_adrun_EN)
	JBTS	_flag_mode1,2
	JMP	_00115_DS_
;	.line	77; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\FILE_ADC.C	bit_adrun_EN = 0;	//
	BTC	_flag_mode1,2
;	.line	78; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\FILE_ADC.C	adcData_buff = ((DACON & 0x0F) << 8) + ADATL;	// translated_text ADsample translated_text
	MOV	A,@0x0f
	AND	A,_DACON
	MOV	r0x100B,A
	MOV	r0x1009,A
	MOV	r0x1008,A
;;99	MOV	A,r0x1008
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
;;swapping arguments (AOP_TYPEs 1/3)
;	.line	79; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\FILE_ADC.C	if(adcData_buff>4000)
	MOV	A,@0x0f
	SUB	A,(_adcData_buff + 1)
	JBTS	STATUS,2
	JMP	_00126_DS_
	MOV	A,@0xa1
	SUB	A,_adcData_buff
_00126_DS_:
	JBTS	STATUS,0
	JMP	_00110_DS_
;	.line	80; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\FILE_ADC.C	adcData_buff = 4000;
	MOV	A,@0xa0
	MOV	_adcData_buff,A
	MOV	A,@0x0f
	MOV	(_adcData_buff + 1),A
_00110_DS_:
;	.line	81; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\FILE_ADC.C	adcData_sum += adcData_buff;	
	MOV	A,_adcData_buff
	ADD	_adcData_sum,A
	MOV	A,(_adcData_buff + 1)
	MOV	A,(_adcData_buff + 1)
	JBTC	STATUS,0
	IJA	(_adcData_buff + 1)
	ADD	(_adcData_sum + 1),A
;	.line	82; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\FILE_ADC.C	reg_adCont++;
	INC	_reg_adCont
;	.line	83; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\FILE_ADC.C	if(reg_adCont >= 8)
	MOV	A,@0x08
	SUB	A,_reg_adCont
	JBTS	STATUS,0
	JMP	_00115_DS_
;	.line	85; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\FILE_ADC.C	reg_adCont = 0;
	CLR	_reg_adCont
;	.line	86; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\FILE_ADC.C	bit_adrun_OK = 1;
	BTS	_flag_mode1,7
;	.line	87; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\FILE_ADC.C	Read_data = adcData_sum / 8;
	BTC	STATUS,0
	RCA	(_adcData_sum + 1)
	MOV	(_Read_data + 1),A
	RCA	_adcData_sum
	MOV	_Read_data,A
	BTC	STATUS,0
	RCR	(_Read_data + 1)
	RCR	_Read_data
	BTC	STATUS,0
	RCR	(_Read_data + 1)
	RCR	_Read_data
;	.line	88; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\FILE_ADC.C	adcData_sum = 0;
	CLR	_adcData_sum
	CLR	(_adcData_sum + 1)
;	.line	91; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\FILE_ADC.C	}
_00115_DS_:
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
;	.line	18; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\FILE_ADC.C	P5CON  = 0x01;			//P50 translated_text input
	MOV	A,@0x01
	MOV	_P5CON,A
;	.line	19; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\FILE_ADC.C	P5AE   = 0x01;			//analog pin bit7~0:71 70 57 56 | 55 52 51 50
	MOV	A,@0x01
	MOV	_P5AE,A
;	.line	20; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\FILE_ADC.C	P5IWE = 0x00;           //P5-0 translated_text inputlevel changeinterruptdisable
	CLR	_P5IWE
;	.line	21; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\FILE_ADC.C	VCMPS = 1;              //1- translated_text reference voltageVDD, 0- translated_text 1.2Vreference voltage
	BTS	_ADCON0bits,2
;	.line	25; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\FILE_ADC.C	ADCON1  = 0x20;			//bit<2:0>:reference voltage-000-VBG(1.25V),001-2V,010-3V
	MOV	A,@0x20
	MOV	_ADCON1,A
;	.line	68; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\FILE_ADC.C	ADEN = 1;				//ADenable
	BTS	_ADCON1bits,6
;	.line	69; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\FILE_ADC.C	}
	RET	
; exit point of _file_adcSet


;	code size estimation:
;	   73+    0 =    73 instructions (  146 byte)

	end
