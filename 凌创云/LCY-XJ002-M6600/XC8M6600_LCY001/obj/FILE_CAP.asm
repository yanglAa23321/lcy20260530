;--------------------------------------------------------
; File Created by SLCC : free open source ANSI-C Compiler
; Version 3.6.0 #Sep 28 2025 (MSVC)
;--------------------------------------------------------
; SL port for the RISC core
;--------------------------------------------------------
;	.file	"E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\FILE_CAP.C"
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
	extern	_file_UART
	extern	_file_UART_DATE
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
	extern	_Pwm
	extern	_Duty
	extern	_Speed
	extern	_Read_data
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
	global	_file_CAP_lvbo
	global	_reg_DatBuff_L1
	global	_reg_DatBuff_H1
	global	_Time_Hall
	global	_reg_Time_set1
	global	_reg_count1
	global	_reg_DatBuff_temp1
	global	_reg_DatBuff_sum1

;--------------------------------------------------------
; global definitions
;--------------------------------------------------------
UD_FILE_CAP_0	udata
_reg_DatBuff_L1	res	1

UD_FILE_CAP_1	udata
_reg_DatBuff_H1	res	1

UD_FILE_CAP_2	udata
_Time_Hall	res	2

UD_FILE_CAP_3	udata
_reg_Time_set1	res	2

UD_FILE_CAP_4	udata
_reg_count1	res	1

UD_FILE_CAP_5	udata
_reg_DatBuff_temp1	res	2

UD_FILE_CAP_6	udata
_reg_DatBuff_sum1	res	4

;--------------------------------------------------------
; absolute symbol definitions
;--------------------------------------------------------
;--------------------------------------------------------
; compiler-defined variables
;--------------------------------------------------------
UDL_FILE_CAP_0	udata
r0x1036	res	1
r0x1037	res	1
r0x1038	res	1
r0x1039	res	1
;--------------------------------------------------------
; initialized data
;--------------------------------------------------------

;@Allocation info for local variables in function 'file_CAP_lvbo'
;@file_CAP_lvbo file_clrRam               Allocated to registers ;size:2
;@file_CAP_lvbo file_init                 Allocated to registers ;size:2
;@file_CAP_lvbo file_project_init         Allocated to registers ;size:2
;@file_CAP_lvbo file_PWM                  Allocated to registers ;size:2
;@file_CAP_lvbo file_Timer                Allocated to registers ;size:2
;@file_CAP_lvbo file_scanKey              Allocated to registers ;size:2
;@file_CAP_lvbo file_keyDeal              Allocated to registers ;size:2
;@file_CAP_lvbo file_SLEEP                Allocated to registers ;size:2
;@file_CAP_lvbo file_UART                 Allocated to registers ;size:2
;@file_CAP_lvbo file_UART_DATE            Allocated to registers ;size:2
;@file_CAP_lvbo file_adcSet               Allocated to registers ;size:2
;@file_CAP_lvbo file_adc_start            Allocated to registers ;size:2
;@file_CAP_lvbo file_INT                  Allocated to registers ;size:2
;@file_CAP_lvbo file_IDLEWake_slep        Allocated to registers ;size:2
;@file_CAP_lvbo file_CMP                  Allocated to registers ;size:2
;@file_CAP_lvbo file_LED                  Allocated to registers ;size:2
;@file_CAP_lvbo file_RTC                  Allocated to registers ;size:2
;@file_CAP_lvbo file_LCD                  Allocated to registers ;size:2
;@file_CAP_lvbo file_display              Allocated to registers ;size:2
;@file_CAP_lvbo file_led_out              Allocated to registers ;size:2
;@file_CAP_lvbo file_WDTWake_slep         Allocated to registers ;size:2
;@file_CAP_lvbo EEPROM_WRITE_INT          Allocated to registers ;size:2
;@file_CAP_lvbo EEPROM_READ_INT           Allocated to registers ;size:2
;@file_CAP_lvbo file_clr_allseg           Allocated to registers ;size:2
;@file_CAP_lvbo delayMs                   Allocated to registers ;size:2
;@file_CAP_lvbo Memory_Write              Allocated to registers ;size:2
;@file_CAP_lvbo Memory_Read               Allocated to registers ;size:2
;@file_CAP_lvbo Write_parameter           Allocated to registers ;size:2
;@file_CAP_lvbo Read_parameter            Allocated to registers ;size:2
;@file_CAP_lvbo ADC_Select                Allocated to registers ;size:2
;@file_CAP_lvbo AD_Init                   Allocated to registers ;size:2
;@file_CAP_lvbo Cycle                     Allocated to registers ;size:2
;@file_CAP_lvbo Delay_ms                  Allocated to registers ;size:2
;@file_CAP_lvbo Delay_us                  Allocated to registers ;size:2
;@file_CAP_lvbo RSRbits                   Allocated to registers ;size:1
;@file_CAP_lvbo PCHbits                   Allocated to registers ;size:1
;@file_CAP_lvbo PCLbits                   Allocated to registers ;size:1
;@file_CAP_lvbo STATUSbits                Allocated to registers ;size:1
;@file_CAP_lvbo TBRDHbits                 Allocated to registers ;size:1
;@file_CAP_lvbo TBRDLbits                 Allocated to registers ;size:1
;@file_CAP_lvbo CPUCONbits                Allocated to registers ;size:1
;@file_CAP_lvbo IHRCCALbits               Allocated to registers ;size:1
;@file_CAP_lvbo PORT5bits                 Allocated to registers ;size:1
;@file_CAP_lvbo PORT6bits                 Allocated to registers ;size:1
;@file_CAP_lvbo PORT7bits                 Allocated to registers ;size:1
;@file_CAP_lvbo P5CONbits                 Allocated to registers ;size:1
;@file_CAP_lvbo P6CONbits                 Allocated to registers ;size:1
;@file_CAP_lvbo P7CONbits                 Allocated to registers ;size:1
;@file_CAP_lvbo P5PHbits                  Allocated to registers ;size:1
;@file_CAP_lvbo P6PHbits                  Allocated to registers ;size:1
;@file_CAP_lvbo P7PHbits                  Allocated to registers ;size:1
;@file_CAP_lvbo P5PDbits                  Allocated to registers ;size:1
;@file_CAP_lvbo P6PDbits                  Allocated to registers ;size:1
;@file_CAP_lvbo P7PDbits                  Allocated to registers ;size:1
;@file_CAP_lvbo P5IWEbits                 Allocated to registers ;size:1
;@file_CAP_lvbo P6IWEbits                 Allocated to registers ;size:1
;@file_CAP_lvbo P7IWEbits                 Allocated to registers ;size:1
;@file_CAP_lvbo P5AEbits                  Allocated to registers ;size:1
;@file_CAP_lvbo P6AEbits                  Allocated to registers ;size:1
;@file_CAP_lvbo P7AEbits                  Allocated to registers ;size:1
;@file_CAP_lvbo ADATHbits                 Allocated to registers ;size:1
;@file_CAP_lvbo ADATLbits                 Allocated to registers ;size:1
;@file_CAP_lvbo DACONbits                 Allocated to registers ;size:1
;@file_CAP_lvbo ADCON0bits                Allocated to registers ;size:1
;@file_CAP_lvbo ADCON1bits                Allocated to registers ;size:1
;@file_CAP_lvbo VREFCALbits               Allocated to registers ;size:1
;@file_CAP_lvbo TPREbits                  Allocated to registers ;size:1
;@file_CAP_lvbo EXINTCONbits              Allocated to registers ;size:1
;@file_CAP_lvbo WDTCONbits                Allocated to registers ;size:1
;@file_CAP_lvbo TC1CONbits                Allocated to registers ;size:1
;@file_CAP_lvbo TC1PRDLbits               Allocated to registers ;size:1
;@file_CAP_lvbo PWM1DTLbits               Allocated to registers ;size:1
;@file_CAP_lvbo PWM2DTLbits               Allocated to registers ;size:1
;@file_CAP_lvbo PWM3DTLbits               Allocated to registers ;size:1
;@file_CAP_lvbo TC1PRDTHbits              Allocated to registers ;size:1
;@file_CAP_lvbo PWM21DTHbits              Allocated to registers ;size:1
;@file_CAP_lvbo PWMCON1bits               Allocated to registers ;size:1
;@file_CAP_lvbo TC2CONbits                Allocated to registers ;size:1
;@file_CAP_lvbo TC2PRDLbits               Allocated to registers ;size:1
;@file_CAP_lvbo PWM4DTLbits               Allocated to registers ;size:1
;@file_CAP_lvbo PWM5DTLbits               Allocated to registers ;size:1
;@file_CAP_lvbo PWM6DTLbits               Allocated to registers ;size:1
;@file_CAP_lvbo TC2PRDTHbits              Allocated to registers ;size:1
;@file_CAP_lvbo PWM54DTHbits              Allocated to registers ;size:1
;@file_CAP_lvbo PWMCON2bits               Allocated to registers ;size:1
;@file_CAP_lvbo TC0CONbits                Allocated to registers ;size:1
;@file_CAP_lvbo TC0Cbits                  Allocated to registers ;size:1
;@file_CAP_lvbo PWM7DTLbits               Allocated to registers ;size:1
;@file_CAP_lvbo PWM7CONbits               Allocated to registers ;size:1
;@file_CAP_lvbo TC3CONbits                Allocated to registers ;size:1
;@file_CAP_lvbo TC3CLbits                 Allocated to registers ;size:1
;@file_CAP_lvbo TC3CHbits                 Allocated to registers ;size:1
;@file_CAP_lvbo INTE0bits                 Allocated to registers ;size:1
;@file_CAP_lvbo INTE1bits                 Allocated to registers ;size:1
;@file_CAP_lvbo INTF0bits                 Allocated to registers ;size:1
;@file_CAP_lvbo INTF1bits                 Allocated to registers ;size:1
;@file_CAP_lvbo E2PCONbits                Allocated to registers ;size:1
;@file_CAP_lvbo E2PDATLbits               Allocated to registers ;size:1
;@file_CAP_lvbo E2PDATHbits               Allocated to registers ;size:1
;@file_CAP_lvbo SSICON0bits               Allocated to registers ;size:1
;@file_CAP_lvbo SSICON1bits               Allocated to registers ;size:1
;@file_CAP_lvbo I2CADDRbits               Allocated to registers ;size:1
;@file_CAP_lvbo SSIBUFbits                Allocated to registers ;size:1
;@file_CAP_lvbo SSISR0bits                Allocated to registers ;size:1
;@file_CAP_lvbo SSISR1bits                Allocated to registers ;size:1
;@file_CAP_lvbo CMPCON0bits               Allocated to registers ;size:1
;@file_CAP_lvbo CMPCON1bits               Allocated to registers ;size:1
;@file_CAP_lvbo LEDRAM0bits               Allocated to registers ;size:1
;@file_CAP_lvbo LEDRAM1bits               Allocated to registers ;size:1
;@file_CAP_lvbo LEDRAM2bits               Allocated to registers ;size:1
;@file_CAP_lvbo LEDRAM3bits               Allocated to registers ;size:1
;@file_CAP_lvbo LEDRAM4bits               Allocated to registers ;size:1
;@file_CAP_lvbo LEDRAM5bits               Allocated to registers ;size:1
;@file_CAP_lvbo LEDRAM6bits               Allocated to registers ;size:1
;@file_CAP_lvbo LEDRAM7bits               Allocated to registers ;size:1
;@file_CAP_lvbo LEDCONbits                Allocated to registers ;size:1
;@file_CAP_lvbo LEDDTbits                 Allocated to registers ;size:1
;@file_CAP_lvbo IARbits                   Allocated to registers ;size:1
;@file_CAP_lvbo E2PDAT_READH              Allocated to registers ;size:1
;@file_CAP_lvbo E2PDAT_READL              Allocated to registers ;size:1
;@file_CAP_lvbo Pwm                       Allocated to registers ;size:2
;@file_CAP_lvbo Duty                      Allocated to registers ;size:2
;@file_CAP_lvbo Speed                     Allocated to registers ;size:2
;@file_CAP_lvbo Read_data                 Allocated to registers ;size:2
;@file_CAP_lvbo My_flag                   Allocated to registers ;size:40
;@file_CAP_lvbo Q2                        Allocated to registers ;size:2
;@file_CAP_lvbo flag_mode                 Allocated to registers ;size:1
;@file_CAP_lvbo flag_mode1                Allocated to registers ;size:1
;@file_CAP_lvbo flag_mode2                Allocated to registers ;size:1
;@file_CAP_lvbo flag_key                  Allocated to registers ;size:1
;@file_CAP_lvbo reg_DatBuff_L1            Allocated to registers ;size:1
;@file_CAP_lvbo reg_DatBuff_H1            Allocated to registers ;size:1
;@file_CAP_lvbo Time_Hall                 Allocated to registers ;size:2
;@file_CAP_lvbo reg_Time_set1             Allocated to registers ;size:2
;@file_CAP_lvbo reg_count1                Allocated to registers ;size:1
;@file_CAP_lvbo reg_DatBuff_temp1         Allocated to registers ;size:2
;@file_CAP_lvbo reg_DatBuff_sum1          Allocated to registers ;size:4
;@file_CAP_lvbo RSR                       Allocated to registers ;size:1
;@file_CAP_lvbo PCH                       Allocated to registers ;size:1
;@file_CAP_lvbo PCL                       Allocated to registers ;size:1
;@file_CAP_lvbo STATUS                    Allocated to registers ;size:1
;@file_CAP_lvbo TBRDH                     Allocated to registers ;size:1
;@file_CAP_lvbo TBRDL                     Allocated to registers ;size:1
;@file_CAP_lvbo CPUCON                    Allocated to registers ;size:1
;@file_CAP_lvbo IHRCCAL                   Allocated to registers ;size:1
;@file_CAP_lvbo PORT5                     Allocated to registers ;size:1
;@file_CAP_lvbo PORT6                     Allocated to registers ;size:1
;@file_CAP_lvbo PORT7                     Allocated to registers ;size:1
;@file_CAP_lvbo P5CON                     Allocated to registers ;size:1
;@file_CAP_lvbo P6CON                     Allocated to registers ;size:1
;@file_CAP_lvbo P7CON                     Allocated to registers ;size:1
;@file_CAP_lvbo P5PH                      Allocated to registers ;size:1
;@file_CAP_lvbo P6PH                      Allocated to registers ;size:1
;@file_CAP_lvbo P7PH                      Allocated to registers ;size:1
;@file_CAP_lvbo P5PD                      Allocated to registers ;size:1
;@file_CAP_lvbo P6PD                      Allocated to registers ;size:1
;@file_CAP_lvbo P7PD                      Allocated to registers ;size:1
;@file_CAP_lvbo P5IWE                     Allocated to registers ;size:1
;@file_CAP_lvbo P6IWE                     Allocated to registers ;size:1
;@file_CAP_lvbo P7IWE                     Allocated to registers ;size:1
;@file_CAP_lvbo P5AE                      Allocated to registers ;size:1
;@file_CAP_lvbo P6AE                      Allocated to registers ;size:1
;@file_CAP_lvbo P7AE                      Allocated to registers ;size:1
;@file_CAP_lvbo ADATH                     Allocated to registers ;size:1
;@file_CAP_lvbo ADATL                     Allocated to registers ;size:1
;@file_CAP_lvbo DACON                     Allocated to registers ;size:1
;@file_CAP_lvbo ADCON0                    Allocated to registers ;size:1
;@file_CAP_lvbo ADCON1                    Allocated to registers ;size:1
;@file_CAP_lvbo VREFCAL                   Allocated to registers ;size:1
;@file_CAP_lvbo TPRE                      Allocated to registers ;size:1
;@file_CAP_lvbo EXINTCON                  Allocated to registers ;size:1
;@file_CAP_lvbo WDTCON                    Allocated to registers ;size:1
;@file_CAP_lvbo TC1CON                    Allocated to registers ;size:1
;@file_CAP_lvbo TC1PRDL                   Allocated to registers ;size:1
;@file_CAP_lvbo PWM1DTL                   Allocated to registers ;size:1
;@file_CAP_lvbo PWM2DTL                   Allocated to registers ;size:1
;@file_CAP_lvbo PWM3DTL                   Allocated to registers ;size:1
;@file_CAP_lvbo TC1PRDTH                  Allocated to registers ;size:1
;@file_CAP_lvbo PWM21DTH                  Allocated to registers ;size:1
;@file_CAP_lvbo PWMCON1                   Allocated to registers ;size:1
;@file_CAP_lvbo TC2CON                    Allocated to registers ;size:1
;@file_CAP_lvbo TC2PRDL                   Allocated to registers ;size:1
;@file_CAP_lvbo PWM4DTL                   Allocated to registers ;size:1
;@file_CAP_lvbo PWM5DTL                   Allocated to registers ;size:1
;@file_CAP_lvbo PWM6DTL                   Allocated to registers ;size:1
;@file_CAP_lvbo TC2PRDTH                  Allocated to registers ;size:1
;@file_CAP_lvbo PWM54DTH                  Allocated to registers ;size:1
;@file_CAP_lvbo PWMCON2                   Allocated to registers ;size:1
;@file_CAP_lvbo TC0CON                    Allocated to registers ;size:1
;@file_CAP_lvbo TC0C                      Allocated to registers ;size:1
;@file_CAP_lvbo PWM7DTL                   Allocated to registers ;size:1
;@file_CAP_lvbo PWM7CON                   Allocated to registers ;size:1
;@file_CAP_lvbo TC3CON                    Allocated to registers ;size:1
;@file_CAP_lvbo TC3CL                     Allocated to registers ;size:1
;@file_CAP_lvbo TC3CH                     Allocated to registers ;size:1
;@file_CAP_lvbo INTE0                     Allocated to registers ;size:1
;@file_CAP_lvbo INTE1                     Allocated to registers ;size:1
;@file_CAP_lvbo INTF0                     Allocated to registers ;size:1
;@file_CAP_lvbo INTF1                     Allocated to registers ;size:1
;@file_CAP_lvbo E2PCON                    Allocated to registers ;size:1
;@file_CAP_lvbo E2PDATL                   Allocated to registers ;size:1
;@file_CAP_lvbo E2PDATH                   Allocated to registers ;size:1
;@file_CAP_lvbo SSICON0                   Allocated to registers ;size:1
;@file_CAP_lvbo SSICON1                   Allocated to registers ;size:1
;@file_CAP_lvbo I2CADDR                   Allocated to registers ;size:1
;@file_CAP_lvbo SSIBUF                    Allocated to registers ;size:1
;@file_CAP_lvbo SSISR0                    Allocated to registers ;size:1
;@file_CAP_lvbo SSISR1                    Allocated to registers ;size:1
;@file_CAP_lvbo CMPCON0                   Allocated to registers ;size:1
;@file_CAP_lvbo CMPCON1                   Allocated to registers ;size:1
;@file_CAP_lvbo LEDRAM0                   Allocated to registers ;size:1
;@file_CAP_lvbo LEDRAM1                   Allocated to registers ;size:1
;@file_CAP_lvbo LEDRAM2                   Allocated to registers ;size:1
;@file_CAP_lvbo LEDRAM3                   Allocated to registers ;size:1
;@file_CAP_lvbo LEDRAM4                   Allocated to registers ;size:1
;@file_CAP_lvbo LEDRAM5                   Allocated to registers ;size:1
;@file_CAP_lvbo LEDRAM6                   Allocated to registers ;size:1
;@file_CAP_lvbo LEDRAM7                   Allocated to registers ;size:1
;@file_CAP_lvbo LEDCON                    Allocated to registers ;size:1
;@file_CAP_lvbo LEDDT                     Allocated to registers ;size:1
;@file_CAP_lvbo IAR                       Allocated to registers ;size:1
;@end Allocation info for local variables in function 'file_CAP_lvbo';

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
;   r0x1036
;   r0x1037
;   r0x1038
;   r0x1039
;; Starting pCode block
S_FILE_CAP__file_CAP_lvbo	code
_file_CAP_lvbo:	;Function start
; 2 exit points
;	.line	18; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\FILE_CAP.C	if(bit_capture1)//EX0-P50
	JBTS	_flag_mode1,0
	JMP	_00109_DS_
;	.line	20; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\FILE_CAP.C	bit_capture1 = 0;
	BTC	_flag_mode1,0
;	.line	21; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\FILE_CAP.C	reg_DatBuff_temp1 = reg_DatBuff_H1 << 8;
	MOV	A,_reg_DatBuff_H1
	MOV	(_reg_DatBuff_temp1 + 1),A
	MOV	r0x1036,A
	CLR	r0x1037
;;100	MOV	A,r0x1036
	CLR	_reg_DatBuff_temp1
;	.line	22; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\FILE_CAP.C	reg_DatBuff_temp1 += reg_DatBuff_L1;
	MOV	A,_reg_DatBuff_L1
	MOV	r0x1038,A
	MOV	r0x1036,A
	CLR	r0x1037
;;99	MOV	A,r0x1036
	MOV	A,@0x00
	MOV	r0x1039,A
	MOV	A,r0x1038
	ADD	_reg_DatBuff_temp1,A
	MOV	A,r0x1039
	MOV	A,r0x1039
	JBTC	STATUS,0
	IJA	r0x1039
	ADD	(_reg_DatBuff_temp1 + 1),A
;	.line	23; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\FILE_CAP.C	reg_DatBuff_sum1 += reg_DatBuff_temp1;
	MOV	A,_reg_DatBuff_temp1
	MOV	r0x1036,A
	MOV	A,(_reg_DatBuff_temp1 + 1)
	MOV	r0x1037,A
	CLR	r0x1038
	CLR	r0x1039
	MOV	A,r0x1036
	ADD	_reg_DatBuff_sum1,A
	MOV	A,r0x1037
	MOV	A,r0x1037
	JBTC	STATUS,0
	IJA	r0x1037
	ADD	(_reg_DatBuff_sum1 + 1),A
	MOV	A,r0x1038
	MOV	A,r0x1038
	JBTC	STATUS,0
	IJA	r0x1038
	ADD	(_reg_DatBuff_sum1 + 2),A
	MOV	A,r0x1039
	MOV	A,r0x1039
	JBTC	STATUS,0
	IJA	r0x1039
	ADD	(_reg_DatBuff_sum1 + 3),A
;	.line	24; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\FILE_CAP.C	reg_count1++;
	INC	_reg_count1
;	.line	25; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\FILE_CAP.C	if(reg_count1 >= 4)
	MOV	A,@0x04
	SUB	A,_reg_count1
	JBTS	STATUS,0
	JMP	_00109_DS_
;	.line	27; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\FILE_CAP.C	reg_count1 = 0;
	CLR	_reg_count1
;	.line	28; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\FILE_CAP.C	bit_cap_OK = 1;
	BTS	_flag_mode1,1
;	.line	29; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\FILE_CAP.C	Time_Hall = reg_DatBuff_sum1 / 4;	//4 translated_text captured value translated_text
	BTC	STATUS,0
	RCA	(_reg_DatBuff_sum1 + 3)
	MOV	r0x1039,A
	RCA	(_reg_DatBuff_sum1 + 2)
	MOV	r0x1038,A
	RCA	(_reg_DatBuff_sum1 + 1)
	MOV	r0x1037,A
	RCA	_reg_DatBuff_sum1
	MOV	r0x1036,A
	BTC	STATUS,0
	RCR	r0x1039
	RCR	r0x1038
	RCR	r0x1037
	RCR	r0x1036
	MOV	A,r0x1036
	MOV	_Time_Hall,A
	MOV	A,r0x1037
	MOV	(_Time_Hall + 1),A
;	.line	30; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\FILE_CAP.C	reg_DatBuff_sum1 = 0;
	CLR	_reg_DatBuff_sum1
	CLR	(_reg_DatBuff_sum1 + 1)
	CLR	(_reg_DatBuff_sum1 + 2)
	CLR	(_reg_DatBuff_sum1 + 3)
;	.line	31; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\FILE_CAP.C	Q2 = Time_Hall-My_flag[Adva_phase];
	MOV	A,(_My_flag + 14)
	MOV	r0x1036,A
	MOV	A,(_My_flag + 15)
	MOV	r0x1037,A
	MOV	A,r0x1036
	SUB	A,_Time_Hall
	MOV	_Q2,A
	MOV	A,r0x1037
	JBTS	STATUS,0
	INCA	r0x1037
	SUB	A,(_Time_Hall + 1)
	MOV	(_Q2 + 1),A
;	.line	35; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\FILE_CAP.C	}
_00109_DS_:
	RET	
; exit point of _file_CAP_lvbo


;	code size estimation:
;	   86+    0 =    86 instructions (  172 byte)

	end
