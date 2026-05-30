;--------------------------------------------------------
; File Created by SLCC : free open source ANSI-C Compiler
; Version 3.6.0 #Sep 28 2025 (MSVC)
;--------------------------------------------------------
; SL port for the RISC core
;--------------------------------------------------------
;	.file	"E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\FILE_WDT.C"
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
	global	_file_WDTWake_slep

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

;@Allocation info for local variables in function 'file_WDTWake_slep'
;@file_WDTWake_slep file_clrRam               Allocated to registers ;size:2
;@file_WDTWake_slep file_init                 Allocated to registers ;size:2
;@file_WDTWake_slep file_project_init         Allocated to registers ;size:2
;@file_WDTWake_slep file_PWM                  Allocated to registers ;size:2
;@file_WDTWake_slep file_Timer                Allocated to registers ;size:2
;@file_WDTWake_slep file_scanKey              Allocated to registers ;size:2
;@file_WDTWake_slep file_keyDeal              Allocated to registers ;size:2
;@file_WDTWake_slep file_SLEEP                Allocated to registers ;size:2
;@file_WDTWake_slep file_CAP_lvbo             Allocated to registers ;size:2
;@file_WDTWake_slep file_UART                 Allocated to registers ;size:2
;@file_WDTWake_slep file_UART_DATE            Allocated to registers ;size:2
;@file_WDTWake_slep file_adcSet               Allocated to registers ;size:2
;@file_WDTWake_slep file_adc_start            Allocated to registers ;size:2
;@file_WDTWake_slep file_INT                  Allocated to registers ;size:2
;@file_WDTWake_slep file_IDLEWake_slep        Allocated to registers ;size:2
;@file_WDTWake_slep file_CMP                  Allocated to registers ;size:2
;@file_WDTWake_slep file_LED                  Allocated to registers ;size:2
;@file_WDTWake_slep file_RTC                  Allocated to registers ;size:2
;@file_WDTWake_slep file_LCD                  Allocated to registers ;size:2
;@file_WDTWake_slep file_display              Allocated to registers ;size:2
;@file_WDTWake_slep file_led_out              Allocated to registers ;size:2
;@file_WDTWake_slep EEPROM_WRITE_INT          Allocated to registers ;size:2
;@file_WDTWake_slep EEPROM_READ_INT           Allocated to registers ;size:2
;@file_WDTWake_slep file_clr_allseg           Allocated to registers ;size:2
;@file_WDTWake_slep delayMs                   Allocated to registers ;size:2
;@file_WDTWake_slep Memory_Write              Allocated to registers ;size:2
;@file_WDTWake_slep Memory_Read               Allocated to registers ;size:2
;@file_WDTWake_slep Write_parameter           Allocated to registers ;size:2
;@file_WDTWake_slep Read_parameter            Allocated to registers ;size:2
;@file_WDTWake_slep ADC_Select                Allocated to registers ;size:2
;@file_WDTWake_slep AD_Init                   Allocated to registers ;size:2
;@file_WDTWake_slep Cycle                     Allocated to registers ;size:2
;@file_WDTWake_slep Delay_ms                  Allocated to registers ;size:2
;@file_WDTWake_slep Delay_us                  Allocated to registers ;size:2
;@file_WDTWake_slep RSRbits                   Allocated to registers ;size:1
;@file_WDTWake_slep PCHbits                   Allocated to registers ;size:1
;@file_WDTWake_slep PCLbits                   Allocated to registers ;size:1
;@file_WDTWake_slep STATUSbits                Allocated to registers ;size:1
;@file_WDTWake_slep TBRDHbits                 Allocated to registers ;size:1
;@file_WDTWake_slep TBRDLbits                 Allocated to registers ;size:1
;@file_WDTWake_slep CPUCONbits                Allocated to registers ;size:1
;@file_WDTWake_slep IHRCCALbits               Allocated to registers ;size:1
;@file_WDTWake_slep PORT5bits                 Allocated to registers ;size:1
;@file_WDTWake_slep PORT6bits                 Allocated to registers ;size:1
;@file_WDTWake_slep PORT7bits                 Allocated to registers ;size:1
;@file_WDTWake_slep P5CONbits                 Allocated to registers ;size:1
;@file_WDTWake_slep P6CONbits                 Allocated to registers ;size:1
;@file_WDTWake_slep P7CONbits                 Allocated to registers ;size:1
;@file_WDTWake_slep P5PHbits                  Allocated to registers ;size:1
;@file_WDTWake_slep P6PHbits                  Allocated to registers ;size:1
;@file_WDTWake_slep P7PHbits                  Allocated to registers ;size:1
;@file_WDTWake_slep P5PDbits                  Allocated to registers ;size:1
;@file_WDTWake_slep P6PDbits                  Allocated to registers ;size:1
;@file_WDTWake_slep P7PDbits                  Allocated to registers ;size:1
;@file_WDTWake_slep P5IWEbits                 Allocated to registers ;size:1
;@file_WDTWake_slep P6IWEbits                 Allocated to registers ;size:1
;@file_WDTWake_slep P7IWEbits                 Allocated to registers ;size:1
;@file_WDTWake_slep P5AEbits                  Allocated to registers ;size:1
;@file_WDTWake_slep P6AEbits                  Allocated to registers ;size:1
;@file_WDTWake_slep P7AEbits                  Allocated to registers ;size:1
;@file_WDTWake_slep ADATHbits                 Allocated to registers ;size:1
;@file_WDTWake_slep ADATLbits                 Allocated to registers ;size:1
;@file_WDTWake_slep DACONbits                 Allocated to registers ;size:1
;@file_WDTWake_slep ADCON0bits                Allocated to registers ;size:1
;@file_WDTWake_slep ADCON1bits                Allocated to registers ;size:1
;@file_WDTWake_slep VREFCALbits               Allocated to registers ;size:1
;@file_WDTWake_slep TPREbits                  Allocated to registers ;size:1
;@file_WDTWake_slep EXINTCONbits              Allocated to registers ;size:1
;@file_WDTWake_slep WDTCONbits                Allocated to registers ;size:1
;@file_WDTWake_slep TC1CONbits                Allocated to registers ;size:1
;@file_WDTWake_slep TC1PRDLbits               Allocated to registers ;size:1
;@file_WDTWake_slep PWM1DTLbits               Allocated to registers ;size:1
;@file_WDTWake_slep PWM2DTLbits               Allocated to registers ;size:1
;@file_WDTWake_slep PWM3DTLbits               Allocated to registers ;size:1
;@file_WDTWake_slep TC1PRDTHbits              Allocated to registers ;size:1
;@file_WDTWake_slep PWM21DTHbits              Allocated to registers ;size:1
;@file_WDTWake_slep PWMCON1bits               Allocated to registers ;size:1
;@file_WDTWake_slep TC2CONbits                Allocated to registers ;size:1
;@file_WDTWake_slep TC2PRDLbits               Allocated to registers ;size:1
;@file_WDTWake_slep PWM4DTLbits               Allocated to registers ;size:1
;@file_WDTWake_slep PWM5DTLbits               Allocated to registers ;size:1
;@file_WDTWake_slep PWM6DTLbits               Allocated to registers ;size:1
;@file_WDTWake_slep TC2PRDTHbits              Allocated to registers ;size:1
;@file_WDTWake_slep PWM54DTHbits              Allocated to registers ;size:1
;@file_WDTWake_slep PWMCON2bits               Allocated to registers ;size:1
;@file_WDTWake_slep TC0CONbits                Allocated to registers ;size:1
;@file_WDTWake_slep TC0Cbits                  Allocated to registers ;size:1
;@file_WDTWake_slep PWM7DTLbits               Allocated to registers ;size:1
;@file_WDTWake_slep PWM7CONbits               Allocated to registers ;size:1
;@file_WDTWake_slep TC3CONbits                Allocated to registers ;size:1
;@file_WDTWake_slep TC3CLbits                 Allocated to registers ;size:1
;@file_WDTWake_slep TC3CHbits                 Allocated to registers ;size:1
;@file_WDTWake_slep INTE0bits                 Allocated to registers ;size:1
;@file_WDTWake_slep INTE1bits                 Allocated to registers ;size:1
;@file_WDTWake_slep INTF0bits                 Allocated to registers ;size:1
;@file_WDTWake_slep INTF1bits                 Allocated to registers ;size:1
;@file_WDTWake_slep E2PCONbits                Allocated to registers ;size:1
;@file_WDTWake_slep E2PDATLbits               Allocated to registers ;size:1
;@file_WDTWake_slep E2PDATHbits               Allocated to registers ;size:1
;@file_WDTWake_slep SSICON0bits               Allocated to registers ;size:1
;@file_WDTWake_slep SSICON1bits               Allocated to registers ;size:1
;@file_WDTWake_slep I2CADDRbits               Allocated to registers ;size:1
;@file_WDTWake_slep SSIBUFbits                Allocated to registers ;size:1
;@file_WDTWake_slep SSISR0bits                Allocated to registers ;size:1
;@file_WDTWake_slep SSISR1bits                Allocated to registers ;size:1
;@file_WDTWake_slep CMPCON0bits               Allocated to registers ;size:1
;@file_WDTWake_slep CMPCON1bits               Allocated to registers ;size:1
;@file_WDTWake_slep LEDRAM0bits               Allocated to registers ;size:1
;@file_WDTWake_slep LEDRAM1bits               Allocated to registers ;size:1
;@file_WDTWake_slep LEDRAM2bits               Allocated to registers ;size:1
;@file_WDTWake_slep LEDRAM3bits               Allocated to registers ;size:1
;@file_WDTWake_slep LEDRAM4bits               Allocated to registers ;size:1
;@file_WDTWake_slep LEDRAM5bits               Allocated to registers ;size:1
;@file_WDTWake_slep LEDRAM6bits               Allocated to registers ;size:1
;@file_WDTWake_slep LEDRAM7bits               Allocated to registers ;size:1
;@file_WDTWake_slep LEDCONbits                Allocated to registers ;size:1
;@file_WDTWake_slep LEDDTbits                 Allocated to registers ;size:1
;@file_WDTWake_slep IARbits                   Allocated to registers ;size:1
;@file_WDTWake_slep E2PDAT_READH              Allocated to registers ;size:1
;@file_WDTWake_slep E2PDAT_READL              Allocated to registers ;size:1
;@file_WDTWake_slep reg_DatBuff_L1            Allocated to registers ;size:1
;@file_WDTWake_slep reg_DatBuff_H1            Allocated to registers ;size:1
;@file_WDTWake_slep Pwm                       Allocated to registers ;size:2
;@file_WDTWake_slep Duty                      Allocated to registers ;size:2
;@file_WDTWake_slep Speed                     Allocated to registers ;size:2
;@file_WDTWake_slep Time_Hall                 Allocated to registers ;size:2
;@file_WDTWake_slep Read_data                 Allocated to registers ;size:2
;@file_WDTWake_slep My_flag                   Allocated to registers ;size:40
;@file_WDTWake_slep Q2                        Allocated to registers ;size:2
;@file_WDTWake_slep flag_mode                 Allocated to registers ;size:1
;@file_WDTWake_slep flag_mode1                Allocated to registers ;size:1
;@file_WDTWake_slep flag_mode2                Allocated to registers ;size:1
;@file_WDTWake_slep flag_key                  Allocated to registers ;size:1
;@file_WDTWake_slep RSR                       Allocated to registers ;size:1
;@file_WDTWake_slep PCH                       Allocated to registers ;size:1
;@file_WDTWake_slep PCL                       Allocated to registers ;size:1
;@file_WDTWake_slep STATUS                    Allocated to registers ;size:1
;@file_WDTWake_slep TBRDH                     Allocated to registers ;size:1
;@file_WDTWake_slep TBRDL                     Allocated to registers ;size:1
;@file_WDTWake_slep CPUCON                    Allocated to registers ;size:1
;@file_WDTWake_slep IHRCCAL                   Allocated to registers ;size:1
;@file_WDTWake_slep PORT5                     Allocated to registers ;size:1
;@file_WDTWake_slep PORT6                     Allocated to registers ;size:1
;@file_WDTWake_slep PORT7                     Allocated to registers ;size:1
;@file_WDTWake_slep P5CON                     Allocated to registers ;size:1
;@file_WDTWake_slep P6CON                     Allocated to registers ;size:1
;@file_WDTWake_slep P7CON                     Allocated to registers ;size:1
;@file_WDTWake_slep P5PH                      Allocated to registers ;size:1
;@file_WDTWake_slep P6PH                      Allocated to registers ;size:1
;@file_WDTWake_slep P7PH                      Allocated to registers ;size:1
;@file_WDTWake_slep P5PD                      Allocated to registers ;size:1
;@file_WDTWake_slep P6PD                      Allocated to registers ;size:1
;@file_WDTWake_slep P7PD                      Allocated to registers ;size:1
;@file_WDTWake_slep P5IWE                     Allocated to registers ;size:1
;@file_WDTWake_slep P6IWE                     Allocated to registers ;size:1
;@file_WDTWake_slep P7IWE                     Allocated to registers ;size:1
;@file_WDTWake_slep P5AE                      Allocated to registers ;size:1
;@file_WDTWake_slep P6AE                      Allocated to registers ;size:1
;@file_WDTWake_slep P7AE                      Allocated to registers ;size:1
;@file_WDTWake_slep ADATH                     Allocated to registers ;size:1
;@file_WDTWake_slep ADATL                     Allocated to registers ;size:1
;@file_WDTWake_slep DACON                     Allocated to registers ;size:1
;@file_WDTWake_slep ADCON0                    Allocated to registers ;size:1
;@file_WDTWake_slep ADCON1                    Allocated to registers ;size:1
;@file_WDTWake_slep VREFCAL                   Allocated to registers ;size:1
;@file_WDTWake_slep TPRE                      Allocated to registers ;size:1
;@file_WDTWake_slep EXINTCON                  Allocated to registers ;size:1
;@file_WDTWake_slep WDTCON                    Allocated to registers ;size:1
;@file_WDTWake_slep TC1CON                    Allocated to registers ;size:1
;@file_WDTWake_slep TC1PRDL                   Allocated to registers ;size:1
;@file_WDTWake_slep PWM1DTL                   Allocated to registers ;size:1
;@file_WDTWake_slep PWM2DTL                   Allocated to registers ;size:1
;@file_WDTWake_slep PWM3DTL                   Allocated to registers ;size:1
;@file_WDTWake_slep TC1PRDTH                  Allocated to registers ;size:1
;@file_WDTWake_slep PWM21DTH                  Allocated to registers ;size:1
;@file_WDTWake_slep PWMCON1                   Allocated to registers ;size:1
;@file_WDTWake_slep TC2CON                    Allocated to registers ;size:1
;@file_WDTWake_slep TC2PRDL                   Allocated to registers ;size:1
;@file_WDTWake_slep PWM4DTL                   Allocated to registers ;size:1
;@file_WDTWake_slep PWM5DTL                   Allocated to registers ;size:1
;@file_WDTWake_slep PWM6DTL                   Allocated to registers ;size:1
;@file_WDTWake_slep TC2PRDTH                  Allocated to registers ;size:1
;@file_WDTWake_slep PWM54DTH                  Allocated to registers ;size:1
;@file_WDTWake_slep PWMCON2                   Allocated to registers ;size:1
;@file_WDTWake_slep TC0CON                    Allocated to registers ;size:1
;@file_WDTWake_slep TC0C                      Allocated to registers ;size:1
;@file_WDTWake_slep PWM7DTL                   Allocated to registers ;size:1
;@file_WDTWake_slep PWM7CON                   Allocated to registers ;size:1
;@file_WDTWake_slep TC3CON                    Allocated to registers ;size:1
;@file_WDTWake_slep TC3CL                     Allocated to registers ;size:1
;@file_WDTWake_slep TC3CH                     Allocated to registers ;size:1
;@file_WDTWake_slep INTE0                     Allocated to registers ;size:1
;@file_WDTWake_slep INTE1                     Allocated to registers ;size:1
;@file_WDTWake_slep INTF0                     Allocated to registers ;size:1
;@file_WDTWake_slep INTF1                     Allocated to registers ;size:1
;@file_WDTWake_slep E2PCON                    Allocated to registers ;size:1
;@file_WDTWake_slep E2PDATL                   Allocated to registers ;size:1
;@file_WDTWake_slep E2PDATH                   Allocated to registers ;size:1
;@file_WDTWake_slep SSICON0                   Allocated to registers ;size:1
;@file_WDTWake_slep SSICON1                   Allocated to registers ;size:1
;@file_WDTWake_slep I2CADDR                   Allocated to registers ;size:1
;@file_WDTWake_slep SSIBUF                    Allocated to registers ;size:1
;@file_WDTWake_slep SSISR0                    Allocated to registers ;size:1
;@file_WDTWake_slep SSISR1                    Allocated to registers ;size:1
;@file_WDTWake_slep CMPCON0                   Allocated to registers ;size:1
;@file_WDTWake_slep CMPCON1                   Allocated to registers ;size:1
;@file_WDTWake_slep LEDRAM0                   Allocated to registers ;size:1
;@file_WDTWake_slep LEDRAM1                   Allocated to registers ;size:1
;@file_WDTWake_slep LEDRAM2                   Allocated to registers ;size:1
;@file_WDTWake_slep LEDRAM3                   Allocated to registers ;size:1
;@file_WDTWake_slep LEDRAM4                   Allocated to registers ;size:1
;@file_WDTWake_slep LEDRAM5                   Allocated to registers ;size:1
;@file_WDTWake_slep LEDRAM6                   Allocated to registers ;size:1
;@file_WDTWake_slep LEDRAM7                   Allocated to registers ;size:1
;@file_WDTWake_slep LEDCON                    Allocated to registers ;size:1
;@file_WDTWake_slep LEDDT                     Allocated to registers ;size:1
;@file_WDTWake_slep IAR                       Allocated to registers ;size:1
;@end Allocation info for local variables in function 'file_WDTWake_slep';

;--------------------------------------------------------
; overlayable items in internal ram 
;--------------------------------------------------------
;	udata_ovr
;--------------------------------------------------------
; code
;--------------------------------------------------------
code_FILE_WDT	code
;***
;  pBlock Stats: dbName = C
;***
;has an exit
;; Starting pCode block
S_FILE_WDT__file_WDTWake_slep	code
_file_WDTWake_slep:	;Function start
; 2 exit points
;	.line	26; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\FILE_WDT.C	CWDT();
	CWDT	
;	.line	27; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\FILE_WDT.C	WDTCON = 0x80;		//bit<6:5>:00:2frequency division 01:4frequency division 10:8frequency division 11:16frequency division
	MOV	A,@0x80
	MOV	_WDTCON,A
;	.line	28; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\FILE_WDT.C	DI();
	di	
;	.line	29; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\FILE_WDT.C	SLEEP();			//wake up translated_text , SLEEP translated_text
	sleep	
;	.line	30; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\FILE_WDT.C	NOP();
	nop	
;	.line	31; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\FILE_WDT.C	NOP();
	nop	
;	.line	32; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\FILE_WDT.C	}
	RET	
; exit point of _file_WDTWake_slep


;	code size estimation:
;	    3+    0 =     3 instructions (    6 byte)

	end
