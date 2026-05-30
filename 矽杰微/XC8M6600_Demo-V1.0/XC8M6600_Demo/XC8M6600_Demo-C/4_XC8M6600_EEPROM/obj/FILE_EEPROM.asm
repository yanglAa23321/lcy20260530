;--------------------------------------------------------
; File Created by SLCC : free open source ANSI-C Compiler
; Version 3.6.0 #Sep 28 2025 (MSVC)
;--------------------------------------------------------
; SL port for the RISC core
;--------------------------------------------------------
;	.file	"D:\Îù½ÜÎ¢\XC8M6600_DEMO-V1.0\XC8M6600_DEMO\XC8M6600_DEMO-C\4_XC8M6600_EEPROM\FILE_EEPROM.C"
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
	extern	_file_CAP
	extern	_file_CAP_lvbo
	extern	_file_UART
	extern	_file_UART_DATE
	extern	_file_UART_TXD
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
	extern	_file_clr_allseg
	extern	_delayMs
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
	global	_EEPROM_READ_BYTE
	global	_EEPROM_WRITE_BYTE
	global	_E2PDAT_READH
	global	_E2PDAT_READL
	global	_reg_EEPDATH
	global	_reg_EEPDATL
	global	_reg_EEPADR
	global	_reg_delay_count
	global	_flag_mode
	global	_flag_key

;--------------------------------------------------------
; global definitions
;--------------------------------------------------------
UD_FILE_EEPROM_0	udata
_E2PDAT_READH	res	1

UD_FILE_EEPROM_1	udata
_E2PDAT_READL	res	1

UD_FILE_EEPROM_2	udata
_reg_EEPDATH	res	1

UD_FILE_EEPROM_3	udata
_reg_EEPDATL	res	1

UD_FILE_EEPROM_4	udata
_reg_EEPADR	res	1

UD_FILE_EEPROM_5	udata
_reg_delay_count	res	1

UD_FILE_EEPROM_6	udata
_flag_mode	res	1

UD_FILE_EEPROM_7	udata
_flag_key	res	1

;--------------------------------------------------------
; absolute symbol definitions
;--------------------------------------------------------
;--------------------------------------------------------
; compiler-defined variables
;--------------------------------------------------------
UDL_FILE_EEPROM_0	udata
r0x1001	res	1
r0x1002	res	1
r0x1003	res	1
;--------------------------------------------------------
; initialized data
;--------------------------------------------------------

;@Allocation info for local variables in function 'EEPROM_WRITE_BYTE'
;@EEPROM_WRITE_BYTE file_clrRam               Allocated to registers ;size:2
;@EEPROM_WRITE_BYTE file_init                 Allocated to registers ;size:2
;@EEPROM_WRITE_BYTE file_project_init         Allocated to registers ;size:2
;@EEPROM_WRITE_BYTE file_PWM                  Allocated to registers ;size:2
;@EEPROM_WRITE_BYTE file_Timer                Allocated to registers ;size:2
;@EEPROM_WRITE_BYTE file_scanKey              Allocated to registers ;size:2
;@EEPROM_WRITE_BYTE file_keyDeal              Allocated to registers ;size:2
;@EEPROM_WRITE_BYTE file_SLEEP                Allocated to registers ;size:2
;@EEPROM_WRITE_BYTE file_CAP                  Allocated to registers ;size:2
;@EEPROM_WRITE_BYTE file_CAP_lvbo             Allocated to registers ;size:2
;@EEPROM_WRITE_BYTE file_UART                 Allocated to registers ;size:2
;@EEPROM_WRITE_BYTE file_UART_DATE            Allocated to registers ;size:2
;@EEPROM_WRITE_BYTE file_UART_TXD             Allocated to registers ;size:2
;@EEPROM_WRITE_BYTE file_adcSet               Allocated to registers ;size:2
;@EEPROM_WRITE_BYTE file_adc_start            Allocated to registers ;size:2
;@EEPROM_WRITE_BYTE file_INT                  Allocated to registers ;size:2
;@EEPROM_WRITE_BYTE file_IDLEWake_slep        Allocated to registers ;size:2
;@EEPROM_WRITE_BYTE file_CMP                  Allocated to registers ;size:2
;@EEPROM_WRITE_BYTE file_LED                  Allocated to registers ;size:2
;@EEPROM_WRITE_BYTE file_RTC                  Allocated to registers ;size:2
;@EEPROM_WRITE_BYTE file_LCD                  Allocated to registers ;size:2
;@EEPROM_WRITE_BYTE file_display              Allocated to registers ;size:2
;@EEPROM_WRITE_BYTE file_led_out              Allocated to registers ;size:2
;@EEPROM_WRITE_BYTE EEPROM_READ_BYTE          Allocated to registers ;size:2
;@EEPROM_WRITE_BYTE file_clr_allseg           Allocated to registers ;size:2
;@EEPROM_WRITE_BYTE delayMs                   Allocated to registers ;size:2
;@EEPROM_WRITE_BYTE RSRbits                   Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE PCHbits                   Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE PCLbits                   Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE STATUSbits                Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE TBRDHbits                 Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE TBRDLbits                 Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE CPUCONbits                Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE IHRCCALbits               Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE PORT5bits                 Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE PORT6bits                 Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE PORT7bits                 Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE P5CONbits                 Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE P6CONbits                 Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE P7CONbits                 Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE P5PHbits                  Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE P6PHbits                  Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE P7PHbits                  Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE P5PDbits                  Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE P6PDbits                  Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE P7PDbits                  Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE P5IWEbits                 Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE P6IWEbits                 Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE P7IWEbits                 Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE P5AEbits                  Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE P6AEbits                  Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE P7AEbits                  Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE ADATHbits                 Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE ADATLbits                 Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE DACONbits                 Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE ADCON0bits                Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE ADCON1bits                Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE VREFCALbits               Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE TPREbits                  Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE EXINTCONbits              Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE WDTCONbits                Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE TC1CONbits                Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE TC1PRDLbits               Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE PWM1DTLbits               Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE PWM2DTLbits               Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE PWM3DTLbits               Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE TC1PRDTHbits              Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE PWM21DTHbits              Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE PWMCON1bits               Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE TC2CONbits                Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE TC2PRDLbits               Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE PWM4DTLbits               Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE PWM5DTLbits               Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE PWM6DTLbits               Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE TC2PRDTHbits              Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE PWM54DTHbits              Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE PWMCON2bits               Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE TC0CONbits                Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE TC0Cbits                  Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE PWM7DTLbits               Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE PWM7CONbits               Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE TC3CONbits                Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE TC3CLbits                 Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE TC3CHbits                 Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE INTE0bits                 Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE INTE1bits                 Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE INTF0bits                 Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE INTF1bits                 Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE E2PCONbits                Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE E2PDATLbits               Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE E2PDATHbits               Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE SSICON0bits               Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE SSICON1bits               Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE I2CADDRbits               Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE SSIBUFbits                Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE SSISR0bits                Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE SSISR1bits                Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE CMPCON0bits               Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE CMPCON1bits               Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE LEDRAM0bits               Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE LEDRAM1bits               Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE LEDRAM2bits               Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE LEDRAM3bits               Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE LEDRAM4bits               Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE LEDRAM5bits               Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE LEDRAM6bits               Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE LEDRAM7bits               Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE LEDCONbits                Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE LEDDTbits                 Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE IARbits                   Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE E2PDAT_READH              Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE E2PDAT_READL              Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE reg_EEPDATH               Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE reg_EEPDATL               Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE reg_EEPADR                Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE reg_delay_count           Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE flag_mode                 Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE flag_key                  Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE reg_EEPADR                Allocated to registers r0x1003 ;size:1
;@EEPROM_WRITE_BYTE reg_EEPDATL               Allocated to registers r0x1002 ;size:1
;@EEPROM_WRITE_BYTE reg_EEPDATH               Allocated to registers r0x1001 ;size:1
;@EEPROM_WRITE_BYTE RSR                       Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE PCH                       Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE PCL                       Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE STATUS                    Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE TBRDH                     Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE TBRDL                     Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE CPUCON                    Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE IHRCCAL                   Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE PORT5                     Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE PORT6                     Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE PORT7                     Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE P5CON                     Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE P6CON                     Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE P7CON                     Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE P5PH                      Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE P6PH                      Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE P7PH                      Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE P5PD                      Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE P6PD                      Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE P7PD                      Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE P5IWE                     Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE P6IWE                     Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE P7IWE                     Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE P5AE                      Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE P6AE                      Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE P7AE                      Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE ADATH                     Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE ADATL                     Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE DACON                     Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE ADCON0                    Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE ADCON1                    Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE VREFCAL                   Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE TPRE                      Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE EXINTCON                  Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE WDTCON                    Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE TC1CON                    Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE TC1PRDL                   Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE PWM1DTL                   Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE PWM2DTL                   Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE PWM3DTL                   Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE TC1PRDTH                  Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE PWM21DTH                  Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE PWMCON1                   Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE TC2CON                    Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE TC2PRDL                   Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE PWM4DTL                   Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE PWM5DTL                   Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE PWM6DTL                   Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE TC2PRDTH                  Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE PWM54DTH                  Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE PWMCON2                   Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE TC0CON                    Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE TC0C                      Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE PWM7DTL                   Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE PWM7CON                   Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE TC3CON                    Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE TC3CL                     Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE TC3CH                     Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE INTE0                     Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE INTE1                     Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE INTF0                     Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE INTF1                     Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE E2PCON                    Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE E2PDATL                   Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE E2PDATH                   Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE SSICON0                   Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE SSICON1                   Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE I2CADDR                   Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE SSIBUF                    Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE SSISR0                    Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE SSISR1                    Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE CMPCON0                   Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE CMPCON1                   Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE LEDRAM0                   Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE LEDRAM1                   Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE LEDRAM2                   Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE LEDRAM3                   Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE LEDRAM4                   Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE LEDRAM5                   Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE LEDRAM6                   Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE LEDRAM7                   Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE LEDCON                    Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE LEDDT                     Allocated to registers ;size:1
;@EEPROM_WRITE_BYTE IAR                       Allocated to registers ;size:1
;@end Allocation info for local variables in function 'EEPROM_WRITE_BYTE';
;@Allocation info for local variables in function 'EEPROM_READ_BYTE'
;@EEPROM_READ_BYTE reg_EEPADR                Allocated to registers ;size:1
;@end Allocation info for local variables in function 'EEPROM_READ_BYTE';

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
;; Starting pCode block
S_FILE_EEPROM__EEPROM_READ_BYTE	code
_EEPROM_READ_BYTE:	;Function start
; 2 exit points
;	.line	39; D:\Îù½ÜÎ¢\XC8M6600_DEMO-V1.0\XC8M6600_DEMO\XC8M6600_DEMO-C\4_XC8M6600_EEPROM\FILE_EEPROM.C	void EEPROM_READ_BYTE(unsigned char reg_EEPADR)
	MOV	_TBRDL,A
;	.line	42; D:\Îù½ÜÎ¢\XC8M6600_DEMO-V1.0\XC8M6600_DEMO\XC8M6600_DEMO-C\4_XC8M6600_EEPROM\FILE_EEPROM.C	E2PRDEN = 1;				//¶ÁÊ¹ÄÜ
	BTS	_E2PCONbits,1
;	.line	43; D:\Îù½ÜÎ¢\XC8M6600_DEMO-V1.0\XC8M6600_DEMO\XC8M6600_DEMO-C\4_XC8M6600_EEPROM\FILE_EEPROM.C	NOP();
	nop	
;	.line	44; D:\Îù½ÜÎ¢\XC8M6600_DEMO-V1.0\XC8M6600_DEMO\XC8M6600_DEMO-C\4_XC8M6600_EEPROM\FILE_EEPROM.C	NOP();
	nop	
;	.line	45; D:\Îù½ÜÎ¢\XC8M6600_DEMO-V1.0\XC8M6600_DEMO\XC8M6600_DEMO-C\4_XC8M6600_EEPROM\FILE_EEPROM.C	NOP();
	nop	
;	.line	46; D:\Îù½ÜÎ¢\XC8M6600_DEMO-V1.0\XC8M6600_DEMO\XC8M6600_DEMO-C\4_XC8M6600_EEPROM\FILE_EEPROM.C	NOP();
	nop	
;	.line	47; D:\Îù½ÜÎ¢\XC8M6600_DEMO-V1.0\XC8M6600_DEMO\XC8M6600_DEMO-C\4_XC8M6600_EEPROM\FILE_EEPROM.C	NOP();
	nop	
;	.line	48; D:\Îù½ÜÎ¢\XC8M6600_DEMO-V1.0\XC8M6600_DEMO\XC8M6600_DEMO-C\4_XC8M6600_EEPROM\FILE_EEPROM.C	NOP();
	nop	
;	.line	52; D:\Îù½ÜÎ¢\XC8M6600_DEMO-V1.0\XC8M6600_DEMO\XC8M6600_DEMO-C\4_XC8M6600_EEPROM\FILE_EEPROM.C	__endasm;
	TBRD	_E2PDAT_READH
	MOV	_E2PDAT_READL,a
	
;	.line	53; D:\Îù½ÜÎ¢\XC8M6600_DEMO-V1.0\XC8M6600_DEMO\XC8M6600_DEMO-C\4_XC8M6600_EEPROM\FILE_EEPROM.C	E2PRDEN = 0;
	BTC	_E2PCONbits,1
;	.line	54; D:\Îù½ÜÎ¢\XC8M6600_DEMO-V1.0\XC8M6600_DEMO\XC8M6600_DEMO-C\4_XC8M6600_EEPROM\FILE_EEPROM.C	}
	RET	
; exit point of _EEPROM_READ_BYTE

;***
;  pBlock Stats: dbName = C
;***
;has an exit
;5 compiler assigned registers:
;   r0x1001
;   STK00
;   r0x1002
;   STK01
;   r0x1003
;; Starting pCode block
S_FILE_EEPROM__EEPROM_WRITE_BYTE	code
_EEPROM_WRITE_BYTE:	;Function start
; 2 exit points
;	.line	16; D:\Îù½ÜÎ¢\XC8M6600_DEMO-V1.0\XC8M6600_DEMO\XC8M6600_DEMO-C\4_XC8M6600_EEPROM\FILE_EEPROM.C	void EEPROM_WRITE_BYTE(unsigned char reg_EEPDATH,unsigned char reg_EEPDATL,unsigned char reg_EEPADR)
	MOV	r0x1001,A
	MOV	A,STK00
	MOV	r0x1002,A
	MOV	A,STK01
	MOV	r0x1003,A
;	.line	18; D:\Îù½ÜÎ¢\XC8M6600_DEMO-V1.0\XC8M6600_DEMO\XC8M6600_DEMO-C\4_XC8M6600_EEPROM\FILE_EEPROM.C	E2PCON = 0x90;				//bit<7:4>:1001½âËøEEPROMÐ´²Ù×÷
	MOV	A,@0x90
	MOV	_E2PCON,A
;	.line	20; D:\Îù½ÜÎ¢\XC8M6600_DEMO-V1.0\XC8M6600_DEMO\XC8M6600_DEMO-C\4_XC8M6600_EEPROM\FILE_EEPROM.C	TBRDL = reg_EEPADR;			//Ð´µØÖ·
	MOV	A,r0x1003
	MOV	_TBRDL,A
;	.line	21; D:\Îù½ÜÎ¢\XC8M6600_DEMO-V1.0\XC8M6600_DEMO\XC8M6600_DEMO-C\4_XC8M6600_EEPROM\FILE_EEPROM.C	E2PDATL	= reg_EEPDATL;		//Ð´Êý¾Ý
	MOV	A,r0x1002
	MOV	_E2PDATL,A
;	.line	22; D:\Îù½ÜÎ¢\XC8M6600_DEMO-V1.0\XC8M6600_DEMO\XC8M6600_DEMO-C\4_XC8M6600_EEPROM\FILE_EEPROM.C	E2PDATH = reg_EEPDATH;
	MOV	A,r0x1001
	MOV	_E2PDATH,A
;	.line	23; D:\Îù½ÜÎ¢\XC8M6600_DEMO-V1.0\XC8M6600_DEMO\XC8M6600_DEMO-C\4_XC8M6600_EEPROM\FILE_EEPROM.C	E2PWREN = 1;				//Ð´Ê¹ÄÜ
	BTS	_E2PCONbits,0
_00107_DS_:
;	.line	24; D:\Îù½ÜÎ¢\XC8M6600_DEMO-V1.0\XC8M6600_DEMO\XC8M6600_DEMO-C\4_XC8M6600_EEPROM\FILE_EEPROM.C	while(E2PWREN)				//·ÀÖ¹Ð´³¬Ê±
	JBTS	_E2PCONbits,0
	JMP	_00109_DS_
;	.line	26; D:\Îù½ÜÎ¢\XC8M6600_DEMO-V1.0\XC8M6600_DEMO\XC8M6600_DEMO-C\4_XC8M6600_EEPROM\FILE_EEPROM.C	if(reg_delay_count++ >= 50) 
	MOV	A,_reg_delay_count
	MOV	r0x1001,A
	INC	_reg_delay_count
	MOV	A,@0x32
	SUB	A,r0x1001
	JBTS	STATUS,0
	JMP	_00107_DS_
;	.line	28; D:\Îù½ÜÎ¢\XC8M6600_DEMO-V1.0\XC8M6600_DEMO\XC8M6600_DEMO-C\4_XC8M6600_EEPROM\FILE_EEPROM.C	reg_delay_count = 0;
	CLR	_reg_delay_count
;	.line	29; D:\Îù½ÜÎ¢\XC8M6600_DEMO-V1.0\XC8M6600_DEMO\XC8M6600_DEMO-C\4_XC8M6600_EEPROM\FILE_EEPROM.C	PORT7_1 = 1;
	BTS	_PORT7bits,1
_00109_DS_:
;	.line	33; D:\Îù½ÜÎ¢\XC8M6600_DEMO-V1.0\XC8M6600_DEMO\XC8M6600_DEMO-C\4_XC8M6600_EEPROM\FILE_EEPROM.C	reg_delay_count = 0;
	CLR	_reg_delay_count
;	.line	35; D:\Îù½ÜÎ¢\XC8M6600_DEMO-V1.0\XC8M6600_DEMO\XC8M6600_DEMO-C\4_XC8M6600_EEPROM\FILE_EEPROM.C	}
	RET	
; exit point of _EEPROM_WRITE_BYTE


;	code size estimation:
;	   31+    0 =    31 instructions (   62 byte)

	end
