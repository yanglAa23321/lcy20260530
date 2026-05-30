;--------------------------------------------------------
; File Created by SLCC : free open source ANSI-C Compiler
; Version 3.6.0 #Sep 28 2025 (MSVC)
;--------------------------------------------------------
; SL port for the RISC core
;--------------------------------------------------------
;	.file	"E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\FILE_UART.C"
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
	global	_file_UART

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

;@Allocation info for local variables in function 'file_UART'
;@file_UART file_clrRam               Allocated to registers ;size:2
;@file_UART file_init                 Allocated to registers ;size:2
;@file_UART file_project_init         Allocated to registers ;size:2
;@file_UART file_PWM                  Allocated to registers ;size:2
;@file_UART file_Timer                Allocated to registers ;size:2
;@file_UART file_scanKey              Allocated to registers ;size:2
;@file_UART file_keyDeal              Allocated to registers ;size:2
;@file_UART file_SLEEP                Allocated to registers ;size:2
;@file_UART file_CAP_lvbo             Allocated to registers ;size:2
;@file_UART file_UART_DATE            Allocated to registers ;size:2
;@file_UART file_adcSet               Allocated to registers ;size:2
;@file_UART file_adc_start            Allocated to registers ;size:2
;@file_UART file_INT                  Allocated to registers ;size:2
;@file_UART file_IDLEWake_slep        Allocated to registers ;size:2
;@file_UART file_CMP                  Allocated to registers ;size:2
;@file_UART file_LED                  Allocated to registers ;size:2
;@file_UART file_RTC                  Allocated to registers ;size:2
;@file_UART file_LCD                  Allocated to registers ;size:2
;@file_UART file_display              Allocated to registers ;size:2
;@file_UART file_led_out              Allocated to registers ;size:2
;@file_UART file_WDTWake_slep         Allocated to registers ;size:2
;@file_UART EEPROM_WRITE_INT          Allocated to registers ;size:2
;@file_UART EEPROM_READ_INT           Allocated to registers ;size:2
;@file_UART file_clr_allseg           Allocated to registers ;size:2
;@file_UART delayMs                   Allocated to registers ;size:2
;@file_UART Memory_Write              Allocated to registers ;size:2
;@file_UART Memory_Read               Allocated to registers ;size:2
;@file_UART Write_parameter           Allocated to registers ;size:2
;@file_UART Read_parameter            Allocated to registers ;size:2
;@file_UART ADC_Select                Allocated to registers ;size:2
;@file_UART AD_Init                   Allocated to registers ;size:2
;@file_UART Cycle                     Allocated to registers ;size:2
;@file_UART Delay_ms                  Allocated to registers ;size:2
;@file_UART Delay_us                  Allocated to registers ;size:2
;@file_UART RSRbits                   Allocated to registers ;size:1
;@file_UART PCHbits                   Allocated to registers ;size:1
;@file_UART PCLbits                   Allocated to registers ;size:1
;@file_UART STATUSbits                Allocated to registers ;size:1
;@file_UART TBRDHbits                 Allocated to registers ;size:1
;@file_UART TBRDLbits                 Allocated to registers ;size:1
;@file_UART CPUCONbits                Allocated to registers ;size:1
;@file_UART IHRCCALbits               Allocated to registers ;size:1
;@file_UART PORT5bits                 Allocated to registers ;size:1
;@file_UART PORT6bits                 Allocated to registers ;size:1
;@file_UART PORT7bits                 Allocated to registers ;size:1
;@file_UART P5CONbits                 Allocated to registers ;size:1
;@file_UART P6CONbits                 Allocated to registers ;size:1
;@file_UART P7CONbits                 Allocated to registers ;size:1
;@file_UART P5PHbits                  Allocated to registers ;size:1
;@file_UART P6PHbits                  Allocated to registers ;size:1
;@file_UART P7PHbits                  Allocated to registers ;size:1
;@file_UART P5PDbits                  Allocated to registers ;size:1
;@file_UART P6PDbits                  Allocated to registers ;size:1
;@file_UART P7PDbits                  Allocated to registers ;size:1
;@file_UART P5IWEbits                 Allocated to registers ;size:1
;@file_UART P6IWEbits                 Allocated to registers ;size:1
;@file_UART P7IWEbits                 Allocated to registers ;size:1
;@file_UART P5AEbits                  Allocated to registers ;size:1
;@file_UART P6AEbits                  Allocated to registers ;size:1
;@file_UART P7AEbits                  Allocated to registers ;size:1
;@file_UART ADATHbits                 Allocated to registers ;size:1
;@file_UART ADATLbits                 Allocated to registers ;size:1
;@file_UART DACONbits                 Allocated to registers ;size:1
;@file_UART ADCON0bits                Allocated to registers ;size:1
;@file_UART ADCON1bits                Allocated to registers ;size:1
;@file_UART VREFCALbits               Allocated to registers ;size:1
;@file_UART TPREbits                  Allocated to registers ;size:1
;@file_UART EXINTCONbits              Allocated to registers ;size:1
;@file_UART WDTCONbits                Allocated to registers ;size:1
;@file_UART TC1CONbits                Allocated to registers ;size:1
;@file_UART TC1PRDLbits               Allocated to registers ;size:1
;@file_UART PWM1DTLbits               Allocated to registers ;size:1
;@file_UART PWM2DTLbits               Allocated to registers ;size:1
;@file_UART PWM3DTLbits               Allocated to registers ;size:1
;@file_UART TC1PRDTHbits              Allocated to registers ;size:1
;@file_UART PWM21DTHbits              Allocated to registers ;size:1
;@file_UART PWMCON1bits               Allocated to registers ;size:1
;@file_UART TC2CONbits                Allocated to registers ;size:1
;@file_UART TC2PRDLbits               Allocated to registers ;size:1
;@file_UART PWM4DTLbits               Allocated to registers ;size:1
;@file_UART PWM5DTLbits               Allocated to registers ;size:1
;@file_UART PWM6DTLbits               Allocated to registers ;size:1
;@file_UART TC2PRDTHbits              Allocated to registers ;size:1
;@file_UART PWM54DTHbits              Allocated to registers ;size:1
;@file_UART PWMCON2bits               Allocated to registers ;size:1
;@file_UART TC0CONbits                Allocated to registers ;size:1
;@file_UART TC0Cbits                  Allocated to registers ;size:1
;@file_UART PWM7DTLbits               Allocated to registers ;size:1
;@file_UART PWM7CONbits               Allocated to registers ;size:1
;@file_UART TC3CONbits                Allocated to registers ;size:1
;@file_UART TC3CLbits                 Allocated to registers ;size:1
;@file_UART TC3CHbits                 Allocated to registers ;size:1
;@file_UART INTE0bits                 Allocated to registers ;size:1
;@file_UART INTE1bits                 Allocated to registers ;size:1
;@file_UART INTF0bits                 Allocated to registers ;size:1
;@file_UART INTF1bits                 Allocated to registers ;size:1
;@file_UART E2PCONbits                Allocated to registers ;size:1
;@file_UART E2PDATLbits               Allocated to registers ;size:1
;@file_UART E2PDATHbits               Allocated to registers ;size:1
;@file_UART SSICON0bits               Allocated to registers ;size:1
;@file_UART SSICON1bits               Allocated to registers ;size:1
;@file_UART I2CADDRbits               Allocated to registers ;size:1
;@file_UART SSIBUFbits                Allocated to registers ;size:1
;@file_UART SSISR0bits                Allocated to registers ;size:1
;@file_UART SSISR1bits                Allocated to registers ;size:1
;@file_UART CMPCON0bits               Allocated to registers ;size:1
;@file_UART CMPCON1bits               Allocated to registers ;size:1
;@file_UART LEDRAM0bits               Allocated to registers ;size:1
;@file_UART LEDRAM1bits               Allocated to registers ;size:1
;@file_UART LEDRAM2bits               Allocated to registers ;size:1
;@file_UART LEDRAM3bits               Allocated to registers ;size:1
;@file_UART LEDRAM4bits               Allocated to registers ;size:1
;@file_UART LEDRAM5bits               Allocated to registers ;size:1
;@file_UART LEDRAM6bits               Allocated to registers ;size:1
;@file_UART LEDRAM7bits               Allocated to registers ;size:1
;@file_UART LEDCONbits                Allocated to registers ;size:1
;@file_UART LEDDTbits                 Allocated to registers ;size:1
;@file_UART IARbits                   Allocated to registers ;size:1
;@file_UART E2PDAT_READH              Allocated to registers ;size:1
;@file_UART E2PDAT_READL              Allocated to registers ;size:1
;@file_UART reg_DatBuff_L1            Allocated to registers ;size:1
;@file_UART reg_DatBuff_H1            Allocated to registers ;size:1
;@file_UART Pwm                       Allocated to registers ;size:2
;@file_UART Duty                      Allocated to registers ;size:2
;@file_UART Speed                     Allocated to registers ;size:2
;@file_UART Time_Hall                 Allocated to registers ;size:2
;@file_UART Read_data                 Allocated to registers ;size:2
;@file_UART My_flag                   Allocated to registers ;size:40
;@file_UART Q2                        Allocated to registers ;size:2
;@file_UART flag_mode                 Allocated to registers ;size:1
;@file_UART flag_mode1                Allocated to registers ;size:1
;@file_UART flag_mode2                Allocated to registers ;size:1
;@file_UART flag_key                  Allocated to registers ;size:1
;@file_UART RSR                       Allocated to registers ;size:1
;@file_UART PCH                       Allocated to registers ;size:1
;@file_UART PCL                       Allocated to registers ;size:1
;@file_UART STATUS                    Allocated to registers ;size:1
;@file_UART TBRDH                     Allocated to registers ;size:1
;@file_UART TBRDL                     Allocated to registers ;size:1
;@file_UART CPUCON                    Allocated to registers ;size:1
;@file_UART IHRCCAL                   Allocated to registers ;size:1
;@file_UART PORT5                     Allocated to registers ;size:1
;@file_UART PORT6                     Allocated to registers ;size:1
;@file_UART PORT7                     Allocated to registers ;size:1
;@file_UART P5CON                     Allocated to registers ;size:1
;@file_UART P6CON                     Allocated to registers ;size:1
;@file_UART P7CON                     Allocated to registers ;size:1
;@file_UART P5PH                      Allocated to registers ;size:1
;@file_UART P6PH                      Allocated to registers ;size:1
;@file_UART P7PH                      Allocated to registers ;size:1
;@file_UART P5PD                      Allocated to registers ;size:1
;@file_UART P6PD                      Allocated to registers ;size:1
;@file_UART P7PD                      Allocated to registers ;size:1
;@file_UART P5IWE                     Allocated to registers ;size:1
;@file_UART P6IWE                     Allocated to registers ;size:1
;@file_UART P7IWE                     Allocated to registers ;size:1
;@file_UART P5AE                      Allocated to registers ;size:1
;@file_UART P6AE                      Allocated to registers ;size:1
;@file_UART P7AE                      Allocated to registers ;size:1
;@file_UART ADATH                     Allocated to registers ;size:1
;@file_UART ADATL                     Allocated to registers ;size:1
;@file_UART DACON                     Allocated to registers ;size:1
;@file_UART ADCON0                    Allocated to registers ;size:1
;@file_UART ADCON1                    Allocated to registers ;size:1
;@file_UART VREFCAL                   Allocated to registers ;size:1
;@file_UART TPRE                      Allocated to registers ;size:1
;@file_UART EXINTCON                  Allocated to registers ;size:1
;@file_UART WDTCON                    Allocated to registers ;size:1
;@file_UART TC1CON                    Allocated to registers ;size:1
;@file_UART TC1PRDL                   Allocated to registers ;size:1
;@file_UART PWM1DTL                   Allocated to registers ;size:1
;@file_UART PWM2DTL                   Allocated to registers ;size:1
;@file_UART PWM3DTL                   Allocated to registers ;size:1
;@file_UART TC1PRDTH                  Allocated to registers ;size:1
;@file_UART PWM21DTH                  Allocated to registers ;size:1
;@file_UART PWMCON1                   Allocated to registers ;size:1
;@file_UART TC2CON                    Allocated to registers ;size:1
;@file_UART TC2PRDL                   Allocated to registers ;size:1
;@file_UART PWM4DTL                   Allocated to registers ;size:1
;@file_UART PWM5DTL                   Allocated to registers ;size:1
;@file_UART PWM6DTL                   Allocated to registers ;size:1
;@file_UART TC2PRDTH                  Allocated to registers ;size:1
;@file_UART PWM54DTH                  Allocated to registers ;size:1
;@file_UART PWMCON2                   Allocated to registers ;size:1
;@file_UART TC0CON                    Allocated to registers ;size:1
;@file_UART TC0C                      Allocated to registers ;size:1
;@file_UART PWM7DTL                   Allocated to registers ;size:1
;@file_UART PWM7CON                   Allocated to registers ;size:1
;@file_UART TC3CON                    Allocated to registers ;size:1
;@file_UART TC3CL                     Allocated to registers ;size:1
;@file_UART TC3CH                     Allocated to registers ;size:1
;@file_UART INTE0                     Allocated to registers ;size:1
;@file_UART INTE1                     Allocated to registers ;size:1
;@file_UART INTF0                     Allocated to registers ;size:1
;@file_UART INTF1                     Allocated to registers ;size:1
;@file_UART E2PCON                    Allocated to registers ;size:1
;@file_UART E2PDATL                   Allocated to registers ;size:1
;@file_UART E2PDATH                   Allocated to registers ;size:1
;@file_UART SSICON0                   Allocated to registers ;size:1
;@file_UART SSICON1                   Allocated to registers ;size:1
;@file_UART I2CADDR                   Allocated to registers ;size:1
;@file_UART SSIBUF                    Allocated to registers ;size:1
;@file_UART SSISR0                    Allocated to registers ;size:1
;@file_UART SSISR1                    Allocated to registers ;size:1
;@file_UART CMPCON0                   Allocated to registers ;size:1
;@file_UART CMPCON1                   Allocated to registers ;size:1
;@file_UART LEDRAM0                   Allocated to registers ;size:1
;@file_UART LEDRAM1                   Allocated to registers ;size:1
;@file_UART LEDRAM2                   Allocated to registers ;size:1
;@file_UART LEDRAM3                   Allocated to registers ;size:1
;@file_UART LEDRAM4                   Allocated to registers ;size:1
;@file_UART LEDRAM5                   Allocated to registers ;size:1
;@file_UART LEDRAM6                   Allocated to registers ;size:1
;@file_UART LEDRAM7                   Allocated to registers ;size:1
;@file_UART LEDCON                    Allocated to registers ;size:1
;@file_UART LEDDT                     Allocated to registers ;size:1
;@file_UART IAR                       Allocated to registers ;size:1
;@end Allocation info for local variables in function 'file_UART';

;--------------------------------------------------------
; overlayable items in internal ram 
;--------------------------------------------------------
;	udata_ovr
;--------------------------------------------------------
; code
;--------------------------------------------------------
code_FILE_UART	code
;***
;  pBlock Stats: dbName = C
;***
;has an exit
;; Starting pCode block
S_FILE_UART__file_UART	code
_file_UART:	;Function start
; 2 exit points
;	.line	11; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\FILE_UART.C	P6CON = 0x02;
	MOV	A,@0x02
	MOV	_P6CON,A
;	.line	12; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\FILE_UART.C	SSICON0 = 0xa0;		//bit7:SSIEN- translated_text enable
	MOV	A,@0xa0
	MOV	_SSICON0,A
;	.line	17; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\FILE_UART.C	SSICON1 = 0x0c;		//bit7:RUN-transmitstart(UARTauto)
	MOV	A,@0x0c
	MOV	_SSICON1,A
;	.line	29; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\FILE_UART.C	SSICON0 |= 0x18;	//bit<4:3>clock source:11-TC3
	MOV	A,@0x18
	OR	_SSICON0,A
;	.line	30; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\FILE_UART.C	TC3CH = 0xe6;		//8bit:tc3=(256-230)*1/16M*2=3.25us
	MOV	A,@0xe6
	MOV	_TC3CH,A
;	.line	31; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\FILE_UART.C	TC3CL = 0xe6;		//3.25*32=104us-- translated_text baud rate9600
	MOV	A,@0xe6
	MOV	_TC3CL,A
;	.line	32; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\FILE_UART.C	TC3CON = 0xa8;		//bit7:1:enable bit6:0:Fosc 1:ILRC
	MOV	A,@0xa8
	MOV	_TC3CON,A
;	.line	35; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\FILE_UART.C	}
	RET	
; exit point of _file_UART


;	code size estimation:
;	   15+    0 =    15 instructions (   30 byte)

	end
