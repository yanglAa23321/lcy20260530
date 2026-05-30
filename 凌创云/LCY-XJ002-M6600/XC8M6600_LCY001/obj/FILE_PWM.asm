;--------------------------------------------------------
; File Created by SLCC : free open source ANSI-C Compiler
; Version 3.6.0 #Sep 28 2025 (MSVC)
;--------------------------------------------------------
; SL port for the RISC core
;--------------------------------------------------------
;	.file	"E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\FILE_PWM.C"
	list	p=XC8M6600
	radix dec
	include "XC8M6600.inc"
;--------------------------------------------------------
; external declarations
;--------------------------------------------------------
	extern	_file_clrRam
	extern	_file_init
	extern	_file_project_init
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
	global	_file_PWM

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

;@Allocation info for local variables in function 'file_PWM'
;@file_PWM file_clrRam               Allocated to registers ;size:2
;@file_PWM file_init                 Allocated to registers ;size:2
;@file_PWM file_project_init         Allocated to registers ;size:2
;@file_PWM file_Timer                Allocated to registers ;size:2
;@file_PWM file_scanKey              Allocated to registers ;size:2
;@file_PWM file_keyDeal              Allocated to registers ;size:2
;@file_PWM file_SLEEP                Allocated to registers ;size:2
;@file_PWM file_CAP_lvbo             Allocated to registers ;size:2
;@file_PWM file_UART                 Allocated to registers ;size:2
;@file_PWM file_UART_DATE            Allocated to registers ;size:2
;@file_PWM file_adcSet               Allocated to registers ;size:2
;@file_PWM file_adc_start            Allocated to registers ;size:2
;@file_PWM file_INT                  Allocated to registers ;size:2
;@file_PWM file_IDLEWake_slep        Allocated to registers ;size:2
;@file_PWM file_CMP                  Allocated to registers ;size:2
;@file_PWM file_LED                  Allocated to registers ;size:2
;@file_PWM file_RTC                  Allocated to registers ;size:2
;@file_PWM file_LCD                  Allocated to registers ;size:2
;@file_PWM file_display              Allocated to registers ;size:2
;@file_PWM file_led_out              Allocated to registers ;size:2
;@file_PWM file_WDTWake_slep         Allocated to registers ;size:2
;@file_PWM EEPROM_WRITE_INT          Allocated to registers ;size:2
;@file_PWM EEPROM_READ_INT           Allocated to registers ;size:2
;@file_PWM file_clr_allseg           Allocated to registers ;size:2
;@file_PWM delayMs                   Allocated to registers ;size:2
;@file_PWM Memory_Write              Allocated to registers ;size:2
;@file_PWM Memory_Read               Allocated to registers ;size:2
;@file_PWM Write_parameter           Allocated to registers ;size:2
;@file_PWM Read_parameter            Allocated to registers ;size:2
;@file_PWM ADC_Select                Allocated to registers ;size:2
;@file_PWM AD_Init                   Allocated to registers ;size:2
;@file_PWM Cycle                     Allocated to registers ;size:2
;@file_PWM Delay_ms                  Allocated to registers ;size:2
;@file_PWM Delay_us                  Allocated to registers ;size:2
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
;@file_PWM E2PDAT_READH              Allocated to registers ;size:1
;@file_PWM E2PDAT_READL              Allocated to registers ;size:1
;@file_PWM reg_DatBuff_L1            Allocated to registers ;size:1
;@file_PWM reg_DatBuff_H1            Allocated to registers ;size:1
;@file_PWM Pwm                       Allocated to registers ;size:2
;@file_PWM Duty                      Allocated to registers ;size:2
;@file_PWM Speed                     Allocated to registers ;size:2
;@file_PWM Time_Hall                 Allocated to registers ;size:2
;@file_PWM Read_data                 Allocated to registers ;size:2
;@file_PWM My_flag                   Allocated to registers ;size:40
;@file_PWM Q2                        Allocated to registers ;size:2
;@file_PWM flag_mode                 Allocated to registers ;size:1
;@file_PWM flag_mode1                Allocated to registers ;size:1
;@file_PWM flag_mode2                Allocated to registers ;size:1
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

;--------------------------------------------------------
; overlayable items in internal ram 
;--------------------------------------------------------
;	udata_ovr
;--------------------------------------------------------
; code
;--------------------------------------------------------
code_FILE_PWM	code
;***
;  pBlock Stats: dbName = C
;***
;has an exit
;; Starting pCode block
S_FILE_PWM__file_PWM	code
_file_PWM:	;Function start
; 2 exit points
;	.line	51; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\FILE_PWM.C	TC2PRDL = 0x20;			//PWM4/5/6period translated_text 8 translated_text 4000=fa0
	MOV	A,@0x20
	MOV	_TC2PRDL,A
;	.line	52; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\FILE_PWM.C	TC2PRDTH = 0x33;		//PWM4/5/6period translated_text ,PWM6duty cycle translated_text 4 translated_text
	MOV	A,@0x33
	MOV	_TC2PRDTH,A
;	.line	53; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\FILE_PWM.C	PWM4DTL = 0x00;			//PWM4duty cycle translated_text 8 translated_text 3000=bb8
	CLR	_PWM4DTL
;	.line	54; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\FILE_PWM.C	PWM5DTL = 0x00;			//PWM5duty cycle translated_text 8 translated_text 2000=7d0
	CLR	_PWM5DTL
;	.line	55; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\FILE_PWM.C	PWM6DTL = 0x00;			//PWM6duty cycle translated_text 8 translated_text 1000=3e8
	CLR	_PWM6DTL
;	.line	56; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\FILE_PWM.C	PWM54DTH = 0x00;		//PWM5/4duty cycle translated_text 4 translated_text
	CLR	_PWM54DTH
;	.line	57; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\FILE_PWM.C	PWMCON2 = 0x30;			//bit<6:4>=0/1:pwm6-P64/50,pwm5-P63/52,pwm4-P62/51
	MOV	A,@0x30
	MOV	_PWMCON2,A
;	.line	59; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\FILE_PWM.C	PWM5EN = Off;
	BTC	_PWMCON2bits,1
;	.line	60; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\FILE_PWM.C	PWM4EN = Off;
	BTC	_PWMCON2bits,0
;	.line	61; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\FILE_PWM.C	TC2CON = 0x90;			//bit4:0:Fosc 1:ILRC
	MOV	A,@0x90
	MOV	_TC2CON,A
;	.line	63; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\FILE_PWM.C	IPWM1EN = 0;			//IPWM1=PWM2^PWM3, IPWM1 translated_text PWM1 translated_text , translated_text PWM2EN translated_text PWM3EN translated_text output
	BTC	_PWMCON1bits,3
;	.line	65; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\FILE_PWM.C	IPWM4EN = 0;			//IPWM4=PWM5^PWM6
	BTC	_PWMCON2bits,3
;	.line	67; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\FILE_PWM.C	}
	RET	
; exit point of _file_PWM


;	code size estimation:
;	   17+    0 =    17 instructions (   34 byte)

	end
