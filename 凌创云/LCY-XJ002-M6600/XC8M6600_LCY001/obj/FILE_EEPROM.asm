;--------------------------------------------------------
; File Created by SLCC : free open source ANSI-C Compiler
; Version 3.6.0 #Sep 28 2025 (MSVC)
;--------------------------------------------------------
; SL port for the RISC core
;--------------------------------------------------------
;	.file	"E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\FILE_EEPROM.C"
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
	extern	_reg_DatBuff_L1
	extern	_reg_DatBuff_H1
	extern	_Pwm
	extern	_Duty
	extern	_Speed
	extern	_Time_Hall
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
	global	_EEPROM_READ_INT
	global	_EEPROM_WRITE_INT
	global	_E2PDAT_READH
	global	_E2PDAT_READL

;--------------------------------------------------------
; global definitions
;--------------------------------------------------------
UD_FILE_EEPROM_0	udata
_E2PDAT_READH	res	1

UD_FILE_EEPROM_1	udata
_E2PDAT_READL	res	1

;--------------------------------------------------------
; absolute symbol definitions
;--------------------------------------------------------
;--------------------------------------------------------
; compiler-defined variables
;--------------------------------------------------------
UDL_FILE_EEPROM_0	udata
r0x1009	res	1
r0x1008	res	1
r0x100A	res	1
r0x100B	res	1
r0x1004	res	1
r0x1005	res	1
r0x1007	res	1
;--------------------------------------------------------
; initialized data
;--------------------------------------------------------

;@Allocation info for local variables in function 'EEPROM_WRITE_INT'
;@EEPROM_WRITE_INT file_clrRam               Allocated to registers ;size:2
;@EEPROM_WRITE_INT file_init                 Allocated to registers ;size:2
;@EEPROM_WRITE_INT file_project_init         Allocated to registers ;size:2
;@EEPROM_WRITE_INT file_PWM                  Allocated to registers ;size:2
;@EEPROM_WRITE_INT file_Timer                Allocated to registers ;size:2
;@EEPROM_WRITE_INT file_scanKey              Allocated to registers ;size:2
;@EEPROM_WRITE_INT file_keyDeal              Allocated to registers ;size:2
;@EEPROM_WRITE_INT file_SLEEP                Allocated to registers ;size:2
;@EEPROM_WRITE_INT file_CAP_lvbo             Allocated to registers ;size:2
;@EEPROM_WRITE_INT file_UART                 Allocated to registers ;size:2
;@EEPROM_WRITE_INT file_UART_DATE            Allocated to registers ;size:2
;@EEPROM_WRITE_INT file_adcSet               Allocated to registers ;size:2
;@EEPROM_WRITE_INT file_adc_start            Allocated to registers ;size:2
;@EEPROM_WRITE_INT file_INT                  Allocated to registers ;size:2
;@EEPROM_WRITE_INT file_IDLEWake_slep        Allocated to registers ;size:2
;@EEPROM_WRITE_INT file_CMP                  Allocated to registers ;size:2
;@EEPROM_WRITE_INT file_LED                  Allocated to registers ;size:2
;@EEPROM_WRITE_INT file_RTC                  Allocated to registers ;size:2
;@EEPROM_WRITE_INT file_LCD                  Allocated to registers ;size:2
;@EEPROM_WRITE_INT file_display              Allocated to registers ;size:2
;@EEPROM_WRITE_INT file_led_out              Allocated to registers ;size:2
;@EEPROM_WRITE_INT file_WDTWake_slep         Allocated to registers ;size:2
;@EEPROM_WRITE_INT EEPROM_READ_INT           Allocated to registers ;size:2
;@EEPROM_WRITE_INT file_clr_allseg           Allocated to registers ;size:2
;@EEPROM_WRITE_INT delayMs                   Allocated to registers ;size:2
;@EEPROM_WRITE_INT Memory_Write              Allocated to registers ;size:2
;@EEPROM_WRITE_INT Memory_Read               Allocated to registers ;size:2
;@EEPROM_WRITE_INT Write_parameter           Allocated to registers ;size:2
;@EEPROM_WRITE_INT Read_parameter            Allocated to registers ;size:2
;@EEPROM_WRITE_INT ADC_Select                Allocated to registers ;size:2
;@EEPROM_WRITE_INT AD_Init                   Allocated to registers ;size:2
;@EEPROM_WRITE_INT Cycle                     Allocated to registers ;size:2
;@EEPROM_WRITE_INT Delay_ms                  Allocated to registers ;size:2
;@EEPROM_WRITE_INT Delay_us                  Allocated to registers ;size:2
;@EEPROM_WRITE_INT RSRbits                   Allocated to registers ;size:1
;@EEPROM_WRITE_INT PCHbits                   Allocated to registers ;size:1
;@EEPROM_WRITE_INT PCLbits                   Allocated to registers ;size:1
;@EEPROM_WRITE_INT STATUSbits                Allocated to registers ;size:1
;@EEPROM_WRITE_INT TBRDHbits                 Allocated to registers ;size:1
;@EEPROM_WRITE_INT TBRDLbits                 Allocated to registers ;size:1
;@EEPROM_WRITE_INT CPUCONbits                Allocated to registers ;size:1
;@EEPROM_WRITE_INT IHRCCALbits               Allocated to registers ;size:1
;@EEPROM_WRITE_INT PORT5bits                 Allocated to registers ;size:1
;@EEPROM_WRITE_INT PORT6bits                 Allocated to registers ;size:1
;@EEPROM_WRITE_INT PORT7bits                 Allocated to registers ;size:1
;@EEPROM_WRITE_INT P5CONbits                 Allocated to registers ;size:1
;@EEPROM_WRITE_INT P6CONbits                 Allocated to registers ;size:1
;@EEPROM_WRITE_INT P7CONbits                 Allocated to registers ;size:1
;@EEPROM_WRITE_INT P5PHbits                  Allocated to registers ;size:1
;@EEPROM_WRITE_INT P6PHbits                  Allocated to registers ;size:1
;@EEPROM_WRITE_INT P7PHbits                  Allocated to registers ;size:1
;@EEPROM_WRITE_INT P5PDbits                  Allocated to registers ;size:1
;@EEPROM_WRITE_INT P6PDbits                  Allocated to registers ;size:1
;@EEPROM_WRITE_INT P7PDbits                  Allocated to registers ;size:1
;@EEPROM_WRITE_INT P5IWEbits                 Allocated to registers ;size:1
;@EEPROM_WRITE_INT P6IWEbits                 Allocated to registers ;size:1
;@EEPROM_WRITE_INT P7IWEbits                 Allocated to registers ;size:1
;@EEPROM_WRITE_INT P5AEbits                  Allocated to registers ;size:1
;@EEPROM_WRITE_INT P6AEbits                  Allocated to registers ;size:1
;@EEPROM_WRITE_INT P7AEbits                  Allocated to registers ;size:1
;@EEPROM_WRITE_INT ADATHbits                 Allocated to registers ;size:1
;@EEPROM_WRITE_INT ADATLbits                 Allocated to registers ;size:1
;@EEPROM_WRITE_INT DACONbits                 Allocated to registers ;size:1
;@EEPROM_WRITE_INT ADCON0bits                Allocated to registers ;size:1
;@EEPROM_WRITE_INT ADCON1bits                Allocated to registers ;size:1
;@EEPROM_WRITE_INT VREFCALbits               Allocated to registers ;size:1
;@EEPROM_WRITE_INT TPREbits                  Allocated to registers ;size:1
;@EEPROM_WRITE_INT EXINTCONbits              Allocated to registers ;size:1
;@EEPROM_WRITE_INT WDTCONbits                Allocated to registers ;size:1
;@EEPROM_WRITE_INT TC1CONbits                Allocated to registers ;size:1
;@EEPROM_WRITE_INT TC1PRDLbits               Allocated to registers ;size:1
;@EEPROM_WRITE_INT PWM1DTLbits               Allocated to registers ;size:1
;@EEPROM_WRITE_INT PWM2DTLbits               Allocated to registers ;size:1
;@EEPROM_WRITE_INT PWM3DTLbits               Allocated to registers ;size:1
;@EEPROM_WRITE_INT TC1PRDTHbits              Allocated to registers ;size:1
;@EEPROM_WRITE_INT PWM21DTHbits              Allocated to registers ;size:1
;@EEPROM_WRITE_INT PWMCON1bits               Allocated to registers ;size:1
;@EEPROM_WRITE_INT TC2CONbits                Allocated to registers ;size:1
;@EEPROM_WRITE_INT TC2PRDLbits               Allocated to registers ;size:1
;@EEPROM_WRITE_INT PWM4DTLbits               Allocated to registers ;size:1
;@EEPROM_WRITE_INT PWM5DTLbits               Allocated to registers ;size:1
;@EEPROM_WRITE_INT PWM6DTLbits               Allocated to registers ;size:1
;@EEPROM_WRITE_INT TC2PRDTHbits              Allocated to registers ;size:1
;@EEPROM_WRITE_INT PWM54DTHbits              Allocated to registers ;size:1
;@EEPROM_WRITE_INT PWMCON2bits               Allocated to registers ;size:1
;@EEPROM_WRITE_INT TC0CONbits                Allocated to registers ;size:1
;@EEPROM_WRITE_INT TC0Cbits                  Allocated to registers ;size:1
;@EEPROM_WRITE_INT PWM7DTLbits               Allocated to registers ;size:1
;@EEPROM_WRITE_INT PWM7CONbits               Allocated to registers ;size:1
;@EEPROM_WRITE_INT TC3CONbits                Allocated to registers ;size:1
;@EEPROM_WRITE_INT TC3CLbits                 Allocated to registers ;size:1
;@EEPROM_WRITE_INT TC3CHbits                 Allocated to registers ;size:1
;@EEPROM_WRITE_INT INTE0bits                 Allocated to registers ;size:1
;@EEPROM_WRITE_INT INTE1bits                 Allocated to registers ;size:1
;@EEPROM_WRITE_INT INTF0bits                 Allocated to registers ;size:1
;@EEPROM_WRITE_INT INTF1bits                 Allocated to registers ;size:1
;@EEPROM_WRITE_INT E2PCONbits                Allocated to registers ;size:1
;@EEPROM_WRITE_INT E2PDATLbits               Allocated to registers ;size:1
;@EEPROM_WRITE_INT E2PDATHbits               Allocated to registers ;size:1
;@EEPROM_WRITE_INT SSICON0bits               Allocated to registers ;size:1
;@EEPROM_WRITE_INT SSICON1bits               Allocated to registers ;size:1
;@EEPROM_WRITE_INT I2CADDRbits               Allocated to registers ;size:1
;@EEPROM_WRITE_INT SSIBUFbits                Allocated to registers ;size:1
;@EEPROM_WRITE_INT SSISR0bits                Allocated to registers ;size:1
;@EEPROM_WRITE_INT SSISR1bits                Allocated to registers ;size:1
;@EEPROM_WRITE_INT CMPCON0bits               Allocated to registers ;size:1
;@EEPROM_WRITE_INT CMPCON1bits               Allocated to registers ;size:1
;@EEPROM_WRITE_INT LEDRAM0bits               Allocated to registers ;size:1
;@EEPROM_WRITE_INT LEDRAM1bits               Allocated to registers ;size:1
;@EEPROM_WRITE_INT LEDRAM2bits               Allocated to registers ;size:1
;@EEPROM_WRITE_INT LEDRAM3bits               Allocated to registers ;size:1
;@EEPROM_WRITE_INT LEDRAM4bits               Allocated to registers ;size:1
;@EEPROM_WRITE_INT LEDRAM5bits               Allocated to registers ;size:1
;@EEPROM_WRITE_INT LEDRAM6bits               Allocated to registers ;size:1
;@EEPROM_WRITE_INT LEDRAM7bits               Allocated to registers ;size:1
;@EEPROM_WRITE_INT LEDCONbits                Allocated to registers ;size:1
;@EEPROM_WRITE_INT LEDDTbits                 Allocated to registers ;size:1
;@EEPROM_WRITE_INT IARbits                   Allocated to registers ;size:1
;@EEPROM_WRITE_INT reg_DatBuff_L1            Allocated to registers ;size:1
;@EEPROM_WRITE_INT reg_DatBuff_H1            Allocated to registers ;size:1
;@EEPROM_WRITE_INT Pwm                       Allocated to registers ;size:2
;@EEPROM_WRITE_INT Duty                      Allocated to registers ;size:2
;@EEPROM_WRITE_INT Speed                     Allocated to registers ;size:2
;@EEPROM_WRITE_INT Time_Hall                 Allocated to registers ;size:2
;@EEPROM_WRITE_INT Read_data                 Allocated to registers ;size:2
;@EEPROM_WRITE_INT My_flag                   Allocated to registers ;size:40
;@EEPROM_WRITE_INT Q2                        Allocated to registers ;size:2
;@EEPROM_WRITE_INT flag_mode                 Allocated to registers ;size:1
;@EEPROM_WRITE_INT flag_mode1                Allocated to registers ;size:1
;@EEPROM_WRITE_INT flag_mode2                Allocated to registers ;size:1
;@EEPROM_WRITE_INT flag_key                  Allocated to registers ;size:1
;@EEPROM_WRITE_INT E2PDAT_READH              Allocated to registers ;size:1
;@EEPROM_WRITE_INT E2PDAT_READL              Allocated to registers ;size:1
;@EEPROM_WRITE_INT reg_EEPADR                Allocated to registers r0x100A ;size:1
;@EEPROM_WRITE_INT reg_EEPDAT                Allocated to registers r0x1009 r0x1008 ;size:2
;@EEPROM_WRITE_INT timeout                   Allocated to registers r0x1009 ;size:1
;@EEPROM_WRITE_INT RSR                       Allocated to registers ;size:1
;@EEPROM_WRITE_INT PCH                       Allocated to registers ;size:1
;@EEPROM_WRITE_INT PCL                       Allocated to registers ;size:1
;@EEPROM_WRITE_INT STATUS                    Allocated to registers ;size:1
;@EEPROM_WRITE_INT TBRDH                     Allocated to registers ;size:1
;@EEPROM_WRITE_INT TBRDL                     Allocated to registers ;size:1
;@EEPROM_WRITE_INT CPUCON                    Allocated to registers ;size:1
;@EEPROM_WRITE_INT IHRCCAL                   Allocated to registers ;size:1
;@EEPROM_WRITE_INT PORT5                     Allocated to registers ;size:1
;@EEPROM_WRITE_INT PORT6                     Allocated to registers ;size:1
;@EEPROM_WRITE_INT PORT7                     Allocated to registers ;size:1
;@EEPROM_WRITE_INT P5CON                     Allocated to registers ;size:1
;@EEPROM_WRITE_INT P6CON                     Allocated to registers ;size:1
;@EEPROM_WRITE_INT P7CON                     Allocated to registers ;size:1
;@EEPROM_WRITE_INT P5PH                      Allocated to registers ;size:1
;@EEPROM_WRITE_INT P6PH                      Allocated to registers ;size:1
;@EEPROM_WRITE_INT P7PH                      Allocated to registers ;size:1
;@EEPROM_WRITE_INT P5PD                      Allocated to registers ;size:1
;@EEPROM_WRITE_INT P6PD                      Allocated to registers ;size:1
;@EEPROM_WRITE_INT P7PD                      Allocated to registers ;size:1
;@EEPROM_WRITE_INT P5IWE                     Allocated to registers ;size:1
;@EEPROM_WRITE_INT P6IWE                     Allocated to registers ;size:1
;@EEPROM_WRITE_INT P7IWE                     Allocated to registers ;size:1
;@EEPROM_WRITE_INT P5AE                      Allocated to registers ;size:1
;@EEPROM_WRITE_INT P6AE                      Allocated to registers ;size:1
;@EEPROM_WRITE_INT P7AE                      Allocated to registers ;size:1
;@EEPROM_WRITE_INT ADATH                     Allocated to registers ;size:1
;@EEPROM_WRITE_INT ADATL                     Allocated to registers ;size:1
;@EEPROM_WRITE_INT DACON                     Allocated to registers ;size:1
;@EEPROM_WRITE_INT ADCON0                    Allocated to registers ;size:1
;@EEPROM_WRITE_INT ADCON1                    Allocated to registers ;size:1
;@EEPROM_WRITE_INT VREFCAL                   Allocated to registers ;size:1
;@EEPROM_WRITE_INT TPRE                      Allocated to registers ;size:1
;@EEPROM_WRITE_INT EXINTCON                  Allocated to registers ;size:1
;@EEPROM_WRITE_INT WDTCON                    Allocated to registers ;size:1
;@EEPROM_WRITE_INT TC1CON                    Allocated to registers ;size:1
;@EEPROM_WRITE_INT TC1PRDL                   Allocated to registers ;size:1
;@EEPROM_WRITE_INT PWM1DTL                   Allocated to registers ;size:1
;@EEPROM_WRITE_INT PWM2DTL                   Allocated to registers ;size:1
;@EEPROM_WRITE_INT PWM3DTL                   Allocated to registers ;size:1
;@EEPROM_WRITE_INT TC1PRDTH                  Allocated to registers ;size:1
;@EEPROM_WRITE_INT PWM21DTH                  Allocated to registers ;size:1
;@EEPROM_WRITE_INT PWMCON1                   Allocated to registers ;size:1
;@EEPROM_WRITE_INT TC2CON                    Allocated to registers ;size:1
;@EEPROM_WRITE_INT TC2PRDL                   Allocated to registers ;size:1
;@EEPROM_WRITE_INT PWM4DTL                   Allocated to registers ;size:1
;@EEPROM_WRITE_INT PWM5DTL                   Allocated to registers ;size:1
;@EEPROM_WRITE_INT PWM6DTL                   Allocated to registers ;size:1
;@EEPROM_WRITE_INT TC2PRDTH                  Allocated to registers ;size:1
;@EEPROM_WRITE_INT PWM54DTH                  Allocated to registers ;size:1
;@EEPROM_WRITE_INT PWMCON2                   Allocated to registers ;size:1
;@EEPROM_WRITE_INT TC0CON                    Allocated to registers ;size:1
;@EEPROM_WRITE_INT TC0C                      Allocated to registers ;size:1
;@EEPROM_WRITE_INT PWM7DTL                   Allocated to registers ;size:1
;@EEPROM_WRITE_INT PWM7CON                   Allocated to registers ;size:1
;@EEPROM_WRITE_INT TC3CON                    Allocated to registers ;size:1
;@EEPROM_WRITE_INT TC3CL                     Allocated to registers ;size:1
;@EEPROM_WRITE_INT TC3CH                     Allocated to registers ;size:1
;@EEPROM_WRITE_INT INTE0                     Allocated to registers ;size:1
;@EEPROM_WRITE_INT INTE1                     Allocated to registers ;size:1
;@EEPROM_WRITE_INT INTF0                     Allocated to registers ;size:1
;@EEPROM_WRITE_INT INTF1                     Allocated to registers ;size:1
;@EEPROM_WRITE_INT E2PCON                    Allocated to registers ;size:1
;@EEPROM_WRITE_INT E2PDATL                   Allocated to registers ;size:1
;@EEPROM_WRITE_INT E2PDATH                   Allocated to registers ;size:1
;@EEPROM_WRITE_INT SSICON0                   Allocated to registers ;size:1
;@EEPROM_WRITE_INT SSICON1                   Allocated to registers ;size:1
;@EEPROM_WRITE_INT I2CADDR                   Allocated to registers ;size:1
;@EEPROM_WRITE_INT SSIBUF                    Allocated to registers ;size:1
;@EEPROM_WRITE_INT SSISR0                    Allocated to registers ;size:1
;@EEPROM_WRITE_INT SSISR1                    Allocated to registers ;size:1
;@EEPROM_WRITE_INT CMPCON0                   Allocated to registers ;size:1
;@EEPROM_WRITE_INT CMPCON1                   Allocated to registers ;size:1
;@EEPROM_WRITE_INT LEDRAM0                   Allocated to registers ;size:1
;@EEPROM_WRITE_INT LEDRAM1                   Allocated to registers ;size:1
;@EEPROM_WRITE_INT LEDRAM2                   Allocated to registers ;size:1
;@EEPROM_WRITE_INT LEDRAM3                   Allocated to registers ;size:1
;@EEPROM_WRITE_INT LEDRAM4                   Allocated to registers ;size:1
;@EEPROM_WRITE_INT LEDRAM5                   Allocated to registers ;size:1
;@EEPROM_WRITE_INT LEDRAM6                   Allocated to registers ;size:1
;@EEPROM_WRITE_INT LEDRAM7                   Allocated to registers ;size:1
;@EEPROM_WRITE_INT LEDCON                    Allocated to registers ;size:1
;@EEPROM_WRITE_INT LEDDT                     Allocated to registers ;size:1
;@EEPROM_WRITE_INT IAR                       Allocated to registers ;size:1
;@end Allocation info for local variables in function 'EEPROM_WRITE_INT';
;@Allocation info for local variables in function 'EEPROM_READ_INT'
;@EEPROM_READ_INT reg_EEPADR                Allocated to registers ;size:1
;@end Allocation info for local variables in function 'EEPROM_READ_INT';

;--------------------------------------------------------
; overlayable items in internal ram 
;--------------------------------------------------------
;	udata_ovr
;--------------------------------------------------------
; code
;--------------------------------------------------------
code_FILE_EEPROM	code
;***
;  pBlock Stats: dbName = C
;***
;has an exit
;4 compiler assigned registers:
;   r0x1004
;   r0x1005
;   r0x1006
;   r0x1007
;; Starting pCode block
S_FILE_EEPROM__EEPROM_READ_INT	code
_EEPROM_READ_INT:	;Function start
; 2 exit points
;	.line	31; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\FILE_EEPROM.C	void EEPROM_READ_INT(unsigned char reg_EEPADR)
	MOV	_TBRDL,A
;	.line	34; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\FILE_EEPROM.C	E2PRDEN = 1;				// translated_text enable
	BTS	_E2PCONbits,1
;	.line	35; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\FILE_EEPROM.C	NOP();
	nop	
;	.line	36; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\FILE_EEPROM.C	NOP();
	nop	
;	.line	37; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\FILE_EEPROM.C	NOP();
	nop	
;	.line	38; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\FILE_EEPROM.C	NOP();
	nop	
;	.line	39; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\FILE_EEPROM.C	NOP();
	nop	
;	.line	40; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\FILE_EEPROM.C	NOP();
	nop	
;	.line	44; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\FILE_EEPROM.C	__endasm;
	TBRD	_E2PDAT_READH
	MOV	_E2PDAT_READL,a
	
;	.line	45; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\FILE_EEPROM.C	Read_data = E2PDAT_READH<<8;
	MOV	A,_E2PDAT_READH
	MOV	r0x1004,A
	CLR	r0x1005
	MOV	A,r0x1004
	MOV	(_Read_data + 1),A
	CLR	_Read_data
;	.line	46; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\FILE_EEPROM.C	Read_data +=  E2PDAT_READL;
	MOV	A,_E2PDAT_READL
	MOV	r0x1004,A
	CLR	r0x1005
;;101	MOV	A,r0x1004
;;99	MOV	r0x1006,A
	MOV	A,@0x00
	MOV	r0x1007,A
;;100	MOV	A,r0x1006
	MOV	A,r0x1004
	ADD	_Read_data,A
	MOV	A,r0x1007
	MOV	A,r0x1007
	JBTC	STATUS,0
	IJA	r0x1007
	ADD	(_Read_data + 1),A
;	.line	47; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\FILE_EEPROM.C	E2PRDEN = 0;
	BTC	_E2PCONbits,1
;	.line	48; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\FILE_EEPROM.C	}
	RET	
; exit point of _EEPROM_READ_INT

;***
;  pBlock Stats: dbName = C
;***
;has an exit
;6 compiler assigned registers:
;   r0x1008
;   STK00
;   r0x1009
;   STK01
;   r0x100A
;   r0x100B
;; Starting pCode block
S_FILE_EEPROM__EEPROM_WRITE_INT	code
_EEPROM_WRITE_INT:	;Function start
; 2 exit points
;	.line	10; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\FILE_EEPROM.C	void EEPROM_WRITE_INT(unsigned int reg_EEPDAT,unsigned char reg_EEPADR)
	MOV	r0x1008,A
	MOV	A,STK00
	MOV	r0x1009,A
	MOV	A,STK01
	MOV	r0x100A,A
;	.line	13; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\FILE_EEPROM.C	E2PCON = 0x90;				//bit<7:4>:1001 translated_text EEPROM translated_text
	MOV	A,@0x90
	MOV	_E2PCON,A
;	.line	15; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\FILE_EEPROM.C	TBRDL = reg_EEPADR;			// translated_text address
	MOV	A,r0x100A
	MOV	_TBRDL,A
;;105	MOV	A,r0x1009
;	.line	16; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\FILE_EEPROM.C	E2PDATL	= reg_EEPDAT&0xFF;		// translated_text data
	CLR	r0x100B
;;104	MOV	A,r0x100A
	MOV	A,r0x1009
	MOV	r0x100A,A
	MOV	_E2PDATL,A
;;103	MOV	A,r0x1008
;	.line	17; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\FILE_EEPROM.C	E2PDATH = reg_EEPDAT>>8;
	CLR	r0x100B
;;102	MOV	A,r0x100A
	MOV	A,r0x1008
	MOV	r0x100A,A
	MOV	_E2PDATH,A
;	.line	18; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\FILE_EEPROM.C	E2PWREN = 1;				// translated_text enable
	BTS	_E2PCONbits,0
;	.line	19; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\FILE_EEPROM.C	while(E2PWREN)				// translated_text
	CLR	r0x1009
_00107_DS_:
	JBTS	_E2PCONbits,0
	JMP	_00110_DS_
;	.line	21; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\FILE_EEPROM.C	if(timeout++ >= 50)
	MOV	A,r0x1009
	MOV	r0x1008,A
	INC	r0x1009
	MOV	A,@0x32
	SUB	A,r0x1008
	JBTS	STATUS,0
	JMP	_00107_DS_
;	.line	27; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\FILE_EEPROM.C	}
_00110_DS_:
;	.line	23; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\FILE_EEPROM.C	break;
	RET	
; exit point of _EEPROM_WRITE_INT


;	code size estimation:
;	   51+    0 =    51 instructions (  102 byte)

	end
