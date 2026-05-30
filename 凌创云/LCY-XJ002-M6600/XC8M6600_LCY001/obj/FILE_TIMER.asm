;--------------------------------------------------------
; File Created by SLCC : free open source ANSI-C Compiler
; Version 3.6.0 #Sep 28 2025 (MSVC)
;--------------------------------------------------------
; SL port for the RISC core
;--------------------------------------------------------
;	.file	"E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\FILE_TIMER.C"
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
	global	_file_Timer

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

;@Allocation info for local variables in function 'file_Timer'
;@file_Timer file_clrRam               Allocated to registers ;size:2
;@file_Timer file_init                 Allocated to registers ;size:2
;@file_Timer file_project_init         Allocated to registers ;size:2
;@file_Timer file_PWM                  Allocated to registers ;size:2
;@file_Timer file_scanKey              Allocated to registers ;size:2
;@file_Timer file_keyDeal              Allocated to registers ;size:2
;@file_Timer file_SLEEP                Allocated to registers ;size:2
;@file_Timer file_CAP_lvbo             Allocated to registers ;size:2
;@file_Timer file_UART                 Allocated to registers ;size:2
;@file_Timer file_UART_DATE            Allocated to registers ;size:2
;@file_Timer file_adcSet               Allocated to registers ;size:2
;@file_Timer file_adc_start            Allocated to registers ;size:2
;@file_Timer file_INT                  Allocated to registers ;size:2
;@file_Timer file_IDLEWake_slep        Allocated to registers ;size:2
;@file_Timer file_CMP                  Allocated to registers ;size:2
;@file_Timer file_LED                  Allocated to registers ;size:2
;@file_Timer file_RTC                  Allocated to registers ;size:2
;@file_Timer file_LCD                  Allocated to registers ;size:2
;@file_Timer file_display              Allocated to registers ;size:2
;@file_Timer file_led_out              Allocated to registers ;size:2
;@file_Timer file_WDTWake_slep         Allocated to registers ;size:2
;@file_Timer EEPROM_WRITE_INT          Allocated to registers ;size:2
;@file_Timer EEPROM_READ_INT           Allocated to registers ;size:2
;@file_Timer file_clr_allseg           Allocated to registers ;size:2
;@file_Timer delayMs                   Allocated to registers ;size:2
;@file_Timer Memory_Write              Allocated to registers ;size:2
;@file_Timer Memory_Read               Allocated to registers ;size:2
;@file_Timer Write_parameter           Allocated to registers ;size:2
;@file_Timer Read_parameter            Allocated to registers ;size:2
;@file_Timer ADC_Select                Allocated to registers ;size:2
;@file_Timer AD_Init                   Allocated to registers ;size:2
;@file_Timer Cycle                     Allocated to registers ;size:2
;@file_Timer Delay_ms                  Allocated to registers ;size:2
;@file_Timer Delay_us                  Allocated to registers ;size:2
;@file_Timer RSRbits                   Allocated to registers ;size:1
;@file_Timer PCHbits                   Allocated to registers ;size:1
;@file_Timer PCLbits                   Allocated to registers ;size:1
;@file_Timer STATUSbits                Allocated to registers ;size:1
;@file_Timer TBRDHbits                 Allocated to registers ;size:1
;@file_Timer TBRDLbits                 Allocated to registers ;size:1
;@file_Timer CPUCONbits                Allocated to registers ;size:1
;@file_Timer IHRCCALbits               Allocated to registers ;size:1
;@file_Timer PORT5bits                 Allocated to registers ;size:1
;@file_Timer PORT6bits                 Allocated to registers ;size:1
;@file_Timer PORT7bits                 Allocated to registers ;size:1
;@file_Timer P5CONbits                 Allocated to registers ;size:1
;@file_Timer P6CONbits                 Allocated to registers ;size:1
;@file_Timer P7CONbits                 Allocated to registers ;size:1
;@file_Timer P5PHbits                  Allocated to registers ;size:1
;@file_Timer P6PHbits                  Allocated to registers ;size:1
;@file_Timer P7PHbits                  Allocated to registers ;size:1
;@file_Timer P5PDbits                  Allocated to registers ;size:1
;@file_Timer P6PDbits                  Allocated to registers ;size:1
;@file_Timer P7PDbits                  Allocated to registers ;size:1
;@file_Timer P5IWEbits                 Allocated to registers ;size:1
;@file_Timer P6IWEbits                 Allocated to registers ;size:1
;@file_Timer P7IWEbits                 Allocated to registers ;size:1
;@file_Timer P5AEbits                  Allocated to registers ;size:1
;@file_Timer P6AEbits                  Allocated to registers ;size:1
;@file_Timer P7AEbits                  Allocated to registers ;size:1
;@file_Timer ADATHbits                 Allocated to registers ;size:1
;@file_Timer ADATLbits                 Allocated to registers ;size:1
;@file_Timer DACONbits                 Allocated to registers ;size:1
;@file_Timer ADCON0bits                Allocated to registers ;size:1
;@file_Timer ADCON1bits                Allocated to registers ;size:1
;@file_Timer VREFCALbits               Allocated to registers ;size:1
;@file_Timer TPREbits                  Allocated to registers ;size:1
;@file_Timer EXINTCONbits              Allocated to registers ;size:1
;@file_Timer WDTCONbits                Allocated to registers ;size:1
;@file_Timer TC1CONbits                Allocated to registers ;size:1
;@file_Timer TC1PRDLbits               Allocated to registers ;size:1
;@file_Timer PWM1DTLbits               Allocated to registers ;size:1
;@file_Timer PWM2DTLbits               Allocated to registers ;size:1
;@file_Timer PWM3DTLbits               Allocated to registers ;size:1
;@file_Timer TC1PRDTHbits              Allocated to registers ;size:1
;@file_Timer PWM21DTHbits              Allocated to registers ;size:1
;@file_Timer PWMCON1bits               Allocated to registers ;size:1
;@file_Timer TC2CONbits                Allocated to registers ;size:1
;@file_Timer TC2PRDLbits               Allocated to registers ;size:1
;@file_Timer PWM4DTLbits               Allocated to registers ;size:1
;@file_Timer PWM5DTLbits               Allocated to registers ;size:1
;@file_Timer PWM6DTLbits               Allocated to registers ;size:1
;@file_Timer TC2PRDTHbits              Allocated to registers ;size:1
;@file_Timer PWM54DTHbits              Allocated to registers ;size:1
;@file_Timer PWMCON2bits               Allocated to registers ;size:1
;@file_Timer TC0CONbits                Allocated to registers ;size:1
;@file_Timer TC0Cbits                  Allocated to registers ;size:1
;@file_Timer PWM7DTLbits               Allocated to registers ;size:1
;@file_Timer PWM7CONbits               Allocated to registers ;size:1
;@file_Timer TC3CONbits                Allocated to registers ;size:1
;@file_Timer TC3CLbits                 Allocated to registers ;size:1
;@file_Timer TC3CHbits                 Allocated to registers ;size:1
;@file_Timer INTE0bits                 Allocated to registers ;size:1
;@file_Timer INTE1bits                 Allocated to registers ;size:1
;@file_Timer INTF0bits                 Allocated to registers ;size:1
;@file_Timer INTF1bits                 Allocated to registers ;size:1
;@file_Timer E2PCONbits                Allocated to registers ;size:1
;@file_Timer E2PDATLbits               Allocated to registers ;size:1
;@file_Timer E2PDATHbits               Allocated to registers ;size:1
;@file_Timer SSICON0bits               Allocated to registers ;size:1
;@file_Timer SSICON1bits               Allocated to registers ;size:1
;@file_Timer I2CADDRbits               Allocated to registers ;size:1
;@file_Timer SSIBUFbits                Allocated to registers ;size:1
;@file_Timer SSISR0bits                Allocated to registers ;size:1
;@file_Timer SSISR1bits                Allocated to registers ;size:1
;@file_Timer CMPCON0bits               Allocated to registers ;size:1
;@file_Timer CMPCON1bits               Allocated to registers ;size:1
;@file_Timer LEDRAM0bits               Allocated to registers ;size:1
;@file_Timer LEDRAM1bits               Allocated to registers ;size:1
;@file_Timer LEDRAM2bits               Allocated to registers ;size:1
;@file_Timer LEDRAM3bits               Allocated to registers ;size:1
;@file_Timer LEDRAM4bits               Allocated to registers ;size:1
;@file_Timer LEDRAM5bits               Allocated to registers ;size:1
;@file_Timer LEDRAM6bits               Allocated to registers ;size:1
;@file_Timer LEDRAM7bits               Allocated to registers ;size:1
;@file_Timer LEDCONbits                Allocated to registers ;size:1
;@file_Timer LEDDTbits                 Allocated to registers ;size:1
;@file_Timer IARbits                   Allocated to registers ;size:1
;@file_Timer E2PDAT_READH              Allocated to registers ;size:1
;@file_Timer E2PDAT_READL              Allocated to registers ;size:1
;@file_Timer reg_DatBuff_L1            Allocated to registers ;size:1
;@file_Timer reg_DatBuff_H1            Allocated to registers ;size:1
;@file_Timer Pwm                       Allocated to registers ;size:2
;@file_Timer Duty                      Allocated to registers ;size:2
;@file_Timer Speed                     Allocated to registers ;size:2
;@file_Timer Time_Hall                 Allocated to registers ;size:2
;@file_Timer Read_data                 Allocated to registers ;size:2
;@file_Timer My_flag                   Allocated to registers ;size:40
;@file_Timer Q2                        Allocated to registers ;size:2
;@file_Timer flag_mode                 Allocated to registers ;size:1
;@file_Timer flag_mode1                Allocated to registers ;size:1
;@file_Timer flag_mode2                Allocated to registers ;size:1
;@file_Timer flag_key                  Allocated to registers ;size:1
;@file_Timer RSR                       Allocated to registers ;size:1
;@file_Timer PCH                       Allocated to registers ;size:1
;@file_Timer PCL                       Allocated to registers ;size:1
;@file_Timer STATUS                    Allocated to registers ;size:1
;@file_Timer TBRDH                     Allocated to registers ;size:1
;@file_Timer TBRDL                     Allocated to registers ;size:1
;@file_Timer CPUCON                    Allocated to registers ;size:1
;@file_Timer IHRCCAL                   Allocated to registers ;size:1
;@file_Timer PORT5                     Allocated to registers ;size:1
;@file_Timer PORT6                     Allocated to registers ;size:1
;@file_Timer PORT7                     Allocated to registers ;size:1
;@file_Timer P5CON                     Allocated to registers ;size:1
;@file_Timer P6CON                     Allocated to registers ;size:1
;@file_Timer P7CON                     Allocated to registers ;size:1
;@file_Timer P5PH                      Allocated to registers ;size:1
;@file_Timer P6PH                      Allocated to registers ;size:1
;@file_Timer P7PH                      Allocated to registers ;size:1
;@file_Timer P5PD                      Allocated to registers ;size:1
;@file_Timer P6PD                      Allocated to registers ;size:1
;@file_Timer P7PD                      Allocated to registers ;size:1
;@file_Timer P5IWE                     Allocated to registers ;size:1
;@file_Timer P6IWE                     Allocated to registers ;size:1
;@file_Timer P7IWE                     Allocated to registers ;size:1
;@file_Timer P5AE                      Allocated to registers ;size:1
;@file_Timer P6AE                      Allocated to registers ;size:1
;@file_Timer P7AE                      Allocated to registers ;size:1
;@file_Timer ADATH                     Allocated to registers ;size:1
;@file_Timer ADATL                     Allocated to registers ;size:1
;@file_Timer DACON                     Allocated to registers ;size:1
;@file_Timer ADCON0                    Allocated to registers ;size:1
;@file_Timer ADCON1                    Allocated to registers ;size:1
;@file_Timer VREFCAL                   Allocated to registers ;size:1
;@file_Timer TPRE                      Allocated to registers ;size:1
;@file_Timer EXINTCON                  Allocated to registers ;size:1
;@file_Timer WDTCON                    Allocated to registers ;size:1
;@file_Timer TC1CON                    Allocated to registers ;size:1
;@file_Timer TC1PRDL                   Allocated to registers ;size:1
;@file_Timer PWM1DTL                   Allocated to registers ;size:1
;@file_Timer PWM2DTL                   Allocated to registers ;size:1
;@file_Timer PWM3DTL                   Allocated to registers ;size:1
;@file_Timer TC1PRDTH                  Allocated to registers ;size:1
;@file_Timer PWM21DTH                  Allocated to registers ;size:1
;@file_Timer PWMCON1                   Allocated to registers ;size:1
;@file_Timer TC2CON                    Allocated to registers ;size:1
;@file_Timer TC2PRDL                   Allocated to registers ;size:1
;@file_Timer PWM4DTL                   Allocated to registers ;size:1
;@file_Timer PWM5DTL                   Allocated to registers ;size:1
;@file_Timer PWM6DTL                   Allocated to registers ;size:1
;@file_Timer TC2PRDTH                  Allocated to registers ;size:1
;@file_Timer PWM54DTH                  Allocated to registers ;size:1
;@file_Timer PWMCON2                   Allocated to registers ;size:1
;@file_Timer TC0CON                    Allocated to registers ;size:1
;@file_Timer TC0C                      Allocated to registers ;size:1
;@file_Timer PWM7DTL                   Allocated to registers ;size:1
;@file_Timer PWM7CON                   Allocated to registers ;size:1
;@file_Timer TC3CON                    Allocated to registers ;size:1
;@file_Timer TC3CL                     Allocated to registers ;size:1
;@file_Timer TC3CH                     Allocated to registers ;size:1
;@file_Timer INTE0                     Allocated to registers ;size:1
;@file_Timer INTE1                     Allocated to registers ;size:1
;@file_Timer INTF0                     Allocated to registers ;size:1
;@file_Timer INTF1                     Allocated to registers ;size:1
;@file_Timer E2PCON                    Allocated to registers ;size:1
;@file_Timer E2PDATL                   Allocated to registers ;size:1
;@file_Timer E2PDATH                   Allocated to registers ;size:1
;@file_Timer SSICON0                   Allocated to registers ;size:1
;@file_Timer SSICON1                   Allocated to registers ;size:1
;@file_Timer I2CADDR                   Allocated to registers ;size:1
;@file_Timer SSIBUF                    Allocated to registers ;size:1
;@file_Timer SSISR0                    Allocated to registers ;size:1
;@file_Timer SSISR1                    Allocated to registers ;size:1
;@file_Timer CMPCON0                   Allocated to registers ;size:1
;@file_Timer CMPCON1                   Allocated to registers ;size:1
;@file_Timer LEDRAM0                   Allocated to registers ;size:1
;@file_Timer LEDRAM1                   Allocated to registers ;size:1
;@file_Timer LEDRAM2                   Allocated to registers ;size:1
;@file_Timer LEDRAM3                   Allocated to registers ;size:1
;@file_Timer LEDRAM4                   Allocated to registers ;size:1
;@file_Timer LEDRAM5                   Allocated to registers ;size:1
;@file_Timer LEDRAM6                   Allocated to registers ;size:1
;@file_Timer LEDRAM7                   Allocated to registers ;size:1
;@file_Timer LEDCON                    Allocated to registers ;size:1
;@file_Timer LEDDT                     Allocated to registers ;size:1
;@file_Timer IAR                       Allocated to registers ;size:1
;@end Allocation info for local variables in function 'file_Timer';

;--------------------------------------------------------
; overlayable items in internal ram 
;--------------------------------------------------------
;	udata_ovr
;--------------------------------------------------------
; code
;--------------------------------------------------------
code_FILE_TIMER	code
;***
;  pBlock Stats: dbName = C
;***
;has an exit
;; Starting pCode block
S_FILE_TIMER__file_Timer	code
_file_Timer:	;Function start
; 2 exit points
;	.line	27; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\FILE_TIMER.C	TC0C = 0;				//(256-156)*4/16M*4=100us
	CLR	_TC0C
;	.line	28; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\FILE_TIMER.C	TC0CON = 0xCC;			// translated_text TC0period translated_text 131,072mS, translated_text 100RPM, interrupt translated_text
	MOV	A,@0xcc
	MOV	_TC0CON,A
;	.line	32; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\FILE_TIMER.C	TC1PRDL = 0xa0;			//PRD translated_text 8 translated_text fa0=4000
	MOV	A,@0xa0
	MOV	_TC1PRDL,A
;	.line	33; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\FILE_TIMER.C	TC1PRDTH = 0xf0;		//PRD translated_text 4 translated_text 4000*4*1/16M=1ms
	MOV	A,@0xf0
	MOV	_TC1PRDTH,A
;	.line	34; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\FILE_TIMER.C	TC1CON = 0x80;			//bit4:0:Fosc 1:ILRC 32M-125uS
	MOV	A,@0x80
	MOV	_TC1CON,A
;	.line	44; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\FILE_TIMER.C	TC3CH = 0x0;			// translated_text 8 translated_text
	CLR	_TC3CH
;	.line	45; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\FILE_TIMER.C	TC3CL = 0x0;			// translated_text 8 translated_text
	CLR	_TC3CL
;	.line	46; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\FILE_TIMER.C	TC3CON = 0x9C;			//16 translated_text mode, 1:16frequency division, Fosc translated_text ( translated_text TC0consistent)
	MOV	A,@0x9c
	MOV	_TC3CON,A
;	.line	47; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\FILE_TIMER.C	}
	RET	
; exit point of _file_Timer


;	code size estimation:
;	   14+    0 =    14 instructions (   28 byte)

	end
