;--------------------------------------------------------
; File Created by SLCC : free open source ANSI-C Compiler
; Version 3.6.0 #Sep 28 2025 (MSVC)
;--------------------------------------------------------
; SL port for the RISC core
;--------------------------------------------------------
;	.file	"E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C"
	list	p=XC8M6600
	radix dec
	include "XC8M6600.inc"
;--------------------------------------------------------
; external declarations
;--------------------------------------------------------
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
	extern	_EEPROM_WRITE_INT
	extern	_EEPROM_READ_INT
	extern	_file_clr_allseg
	extern	_delayMs
	extern	_Memory_Write
	extern	_Memory_Read
	extern	_AD_Init
	extern	__mulint
	extern	__divuint
	extern	__moduint
	extern	__mullong
	extern	__divulong
	extern	__divslong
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
	extern	_flag_key
	extern	_Time_Hall
	extern	_Read_data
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
	extern	__mulchar
;--------------------------------------------------------
; global declarations
;--------------------------------------------------------
	global	_file_init
	global	_file_clrRam
	global	_Cycle
	global	_ADC_Select
	global	_Read_parameter
	global	_Write_parameter
	global	_Delay_ms
	global	_Delay_us
	global	_BuildDateYYMM
	global	_YYMMToMonthIndex
	global	_IsModifyWindowExpired
	global	_UART_SendByte
	global	_Handshake
	global	_Read_pwm
	global	_Close
	global	_Change
	global	_Adv_Change
	global	_Normal_Change
	global	_Astart
	global	_Adjust
	global	_int_isr
	global	_main
	global	_flag_mode
	global	_flag_mode1
	global	_flag_mode2
	global	_Buffer0
	global	_T1
	global	_T2
	global	_T3
	global	_T5
	global	_T4
	global	_Q2
	global	_Val2
	global	_Pwm
	global	_Duty
	global	_Speed
	global	_Baffer_Up_duty
	global	_Baffer_Down_duty
	global	_P1
	global	_P2
	global	_Speed_Dir
	global	_Num_Pwm_In
	global	_x1
	global	_x2
	global	_n
	global	_n2
	global	_n4
	global	_pi_integral
	global	_Hall_Period
	global	_pwm_cap_ticks
	global	_pwm_capture_edges
	global	_pwm_read_10ms_cnt
	global	_My_flag

	global STK06
	global STK05
	global STK04
	global STK03
	global STK02
	global STK01
	global STK00

sharebank udata_ovr 0x0020
STK06	res 1
STK05	res 1
STK04	res 1
STK03	res 1
STK02	res 1
STK01	res 1
STK00	res 1

;--------------------------------------------------------
; global definitions
;--------------------------------------------------------
UD_XC8M6600_MAIN_0	udata
_flag_mode	res	1

UD_XC8M6600_MAIN_1	udata
_flag_mode1	res	1

UD_XC8M6600_MAIN_2	udata
_flag_mode2	res	1

UD_XC8M6600_MAIN_3	udata
_Buffer0	res	2

UD_XC8M6600_MAIN_4	udata
_T1	res	1

UD_XC8M6600_MAIN_5	udata
_T2	res	1

UD_XC8M6600_MAIN_6	udata
_T3	res	1

UD_XC8M6600_MAIN_7	udata
_T5	res	1

UD_XC8M6600_MAIN_8	udata
_T4	res	2

UD_XC8M6600_MAIN_9	udata
_Q2	res	2

UD_XC8M6600_MAIN_10	udata
_Val2	res	2

UD_XC8M6600_MAIN_11	udata
_Pwm	res	2

UD_XC8M6600_MAIN_12	udata
_Duty	res	2

UD_XC8M6600_MAIN_13	udata
_Speed	res	2

UD_XC8M6600_MAIN_14	udata
_Baffer_Up_duty	res	2

UD_XC8M6600_MAIN_15	udata
_Baffer_Down_duty	res	2

UD_XC8M6600_MAIN_16	udata
_P1	res	1

UD_XC8M6600_MAIN_17	udata
_P2	res	1

UD_XC8M6600_MAIN_18	udata
_Speed_Dir	res	1

UD_XC8M6600_MAIN_19	udata
_Num_Pwm_In	res	2

UD_XC8M6600_MAIN_20	udata
_x1	res	1

UD_XC8M6600_MAIN_21	udata
_x2	res	1

UD_XC8M6600_MAIN_22	udata
_n	res	1

UD_XC8M6600_MAIN_23	udata
_n2	res	1

UD_XC8M6600_MAIN_24	udata
_n4	res	1

UD_XC8M6600_MAIN_25	udata
_My_flag	res	40

;--------------------------------------------------------
; absolute symbol definitions
;--------------------------------------------------------
;--------------------------------------------------------
; compiler-defined variables
;--------------------------------------------------------
UDL_XC8M6600_MAIN_0	udata
r0x1059	res	1
r0x105A	res	1
r0x1077	res	1
r0x105B	res	1
r0x105C	res	1
r0x105D	res	1
r0x105E	res	1
r0x105F	res	1
r0x1060	res	1
r0x1061	res	1
r0x1062	res	1
r0x1063	res	1
r0x1064	res	1
r0x1065	res	1
r0x1066	res	1
r0x1067	res	1
r0x1068	res	1
r0x1069	res	1
r0x106A	res	1
r0x106B	res	1
r0x106C	res	1
r0x106D	res	1
r0x106E	res	1
r0x106F	res	1
r0x1078	res	1
r0x1079	res	1
r0x107B	res	1
r0x107A	res	1
r0x1070	res	1
r0x1071	res	1
r0x1072	res	1
r0x1073	res	1
r0x1074	res	1
r0x1075	res	1
r0x1076	res	1
;--------------------------------------------------------
; initialized data
;--------------------------------------------------------

ID_XC8M6600_MAIN_0	idata
_pi_integral
	add 0x182,a
	db	0x00


ID_XC8M6600_MAIN_1	idata
_Hall_Period
	add 0x182,a
	db	0x00, 0x00


ID_XC8M6600_MAIN_2	idata
_pwm_cap_ticks
	add 0x182,a
	db	0x00, 0x00


ID_XC8M6600_MAIN_3	idata
_pwm_capture_edges
	add 0x182,a
	db	0x00, 0x00


ID_XC8M6600_MAIN_4	idata
_pwm_read_10ms_cnt
	add 0x182,a
	db	0x00


ID_XC8M6600_MAIN_5	code
___str_0
	add 0x182,a
	retl 0x4d ; 'M'
	retl 0x61 ; 'a'
	retl 0x79 ; 'y'
	retl 0x20 ; ' '
	retl 0x33 ; '3'
	retl 0x30 ; '0'
	retl 0x20 ; ' '
	retl 0x32 ; '2'
	retl 0x30 ; '0'
	retl 0x32 ; '2'
	retl 0x36 ; '6'
	retl 0x00 ; '.'

;@Allocation info for local variables in function 'Delay_us'
;@Delay_us file_clrRam               Allocated to registers ;size:2
;@Delay_us file_init                 Allocated to registers ;size:2
;@Delay_us file_project_init         Allocated to registers ;size:2
;@Delay_us file_PWM                  Allocated to registers ;size:2
;@Delay_us file_Timer                Allocated to registers ;size:2
;@Delay_us file_scanKey              Allocated to registers ;size:2
;@Delay_us file_keyDeal              Allocated to registers ;size:2
;@Delay_us file_SLEEP                Allocated to registers ;size:2
;@Delay_us file_CAP_lvbo             Allocated to registers ;size:2
;@Delay_us file_UART                 Allocated to registers ;size:2
;@Delay_us file_UART_DATE            Allocated to registers ;size:2
;@Delay_us file_adcSet               Allocated to registers ;size:2
;@Delay_us file_adc_start            Allocated to registers ;size:2
;@Delay_us file_INT                  Allocated to registers ;size:2
;@Delay_us file_IDLEWake_slep        Allocated to registers ;size:2
;@Delay_us file_CMP                  Allocated to registers ;size:2
;@Delay_us file_LED                  Allocated to registers ;size:2
;@Delay_us file_RTC                  Allocated to registers ;size:2
;@Delay_us file_LCD                  Allocated to registers ;size:2
;@Delay_us file_display              Allocated to registers ;size:2
;@Delay_us file_led_out              Allocated to registers ;size:2
;@Delay_us file_WDTWake_slep         Allocated to registers ;size:2
;@Delay_us EEPROM_WRITE_INT          Allocated to registers ;size:2
;@Delay_us EEPROM_READ_INT           Allocated to registers ;size:2
;@Delay_us file_clr_allseg           Allocated to registers ;size:2
;@Delay_us delayMs                   Allocated to registers ;size:2
;@Delay_us Memory_Write              Allocated to registers ;size:2
;@Delay_us Memory_Read               Allocated to registers ;size:2
;@Delay_us Write_parameter           Allocated to registers ;size:2
;@Delay_us Read_parameter            Allocated to registers ;size:2
;@Delay_us ADC_Select                Allocated to registers ;size:2
;@Delay_us AD_Init                   Allocated to registers ;size:2
;@Delay_us Cycle                     Allocated to registers ;size:2
;@Delay_us Delay_ms                  Allocated to registers ;size:2
;@Delay_us RSRbits                   Allocated to registers ;size:1
;@Delay_us PCHbits                   Allocated to registers ;size:1
;@Delay_us PCLbits                   Allocated to registers ;size:1
;@Delay_us STATUSbits                Allocated to registers ;size:1
;@Delay_us TBRDHbits                 Allocated to registers ;size:1
;@Delay_us TBRDLbits                 Allocated to registers ;size:1
;@Delay_us CPUCONbits                Allocated to registers ;size:1
;@Delay_us IHRCCALbits               Allocated to registers ;size:1
;@Delay_us PORT5bits                 Allocated to registers ;size:1
;@Delay_us PORT6bits                 Allocated to registers ;size:1
;@Delay_us PORT7bits                 Allocated to registers ;size:1
;@Delay_us P5CONbits                 Allocated to registers ;size:1
;@Delay_us P6CONbits                 Allocated to registers ;size:1
;@Delay_us P7CONbits                 Allocated to registers ;size:1
;@Delay_us P5PHbits                  Allocated to registers ;size:1
;@Delay_us P6PHbits                  Allocated to registers ;size:1
;@Delay_us P7PHbits                  Allocated to registers ;size:1
;@Delay_us P5PDbits                  Allocated to registers ;size:1
;@Delay_us P6PDbits                  Allocated to registers ;size:1
;@Delay_us P7PDbits                  Allocated to registers ;size:1
;@Delay_us P5IWEbits                 Allocated to registers ;size:1
;@Delay_us P6IWEbits                 Allocated to registers ;size:1
;@Delay_us P7IWEbits                 Allocated to registers ;size:1
;@Delay_us P5AEbits                  Allocated to registers ;size:1
;@Delay_us P6AEbits                  Allocated to registers ;size:1
;@Delay_us P7AEbits                  Allocated to registers ;size:1
;@Delay_us ADATHbits                 Allocated to registers ;size:1
;@Delay_us ADATLbits                 Allocated to registers ;size:1
;@Delay_us DACONbits                 Allocated to registers ;size:1
;@Delay_us ADCON0bits                Allocated to registers ;size:1
;@Delay_us ADCON1bits                Allocated to registers ;size:1
;@Delay_us VREFCALbits               Allocated to registers ;size:1
;@Delay_us TPREbits                  Allocated to registers ;size:1
;@Delay_us EXINTCONbits              Allocated to registers ;size:1
;@Delay_us WDTCONbits                Allocated to registers ;size:1
;@Delay_us TC1CONbits                Allocated to registers ;size:1
;@Delay_us TC1PRDLbits               Allocated to registers ;size:1
;@Delay_us PWM1DTLbits               Allocated to registers ;size:1
;@Delay_us PWM2DTLbits               Allocated to registers ;size:1
;@Delay_us PWM3DTLbits               Allocated to registers ;size:1
;@Delay_us TC1PRDTHbits              Allocated to registers ;size:1
;@Delay_us PWM21DTHbits              Allocated to registers ;size:1
;@Delay_us PWMCON1bits               Allocated to registers ;size:1
;@Delay_us TC2CONbits                Allocated to registers ;size:1
;@Delay_us TC2PRDLbits               Allocated to registers ;size:1
;@Delay_us PWM4DTLbits               Allocated to registers ;size:1
;@Delay_us PWM5DTLbits               Allocated to registers ;size:1
;@Delay_us PWM6DTLbits               Allocated to registers ;size:1
;@Delay_us TC2PRDTHbits              Allocated to registers ;size:1
;@Delay_us PWM54DTHbits              Allocated to registers ;size:1
;@Delay_us PWMCON2bits               Allocated to registers ;size:1
;@Delay_us TC0CONbits                Allocated to registers ;size:1
;@Delay_us TC0Cbits                  Allocated to registers ;size:1
;@Delay_us PWM7DTLbits               Allocated to registers ;size:1
;@Delay_us PWM7CONbits               Allocated to registers ;size:1
;@Delay_us TC3CONbits                Allocated to registers ;size:1
;@Delay_us TC3CLbits                 Allocated to registers ;size:1
;@Delay_us TC3CHbits                 Allocated to registers ;size:1
;@Delay_us INTE0bits                 Allocated to registers ;size:1
;@Delay_us INTE1bits                 Allocated to registers ;size:1
;@Delay_us INTF0bits                 Allocated to registers ;size:1
;@Delay_us INTF1bits                 Allocated to registers ;size:1
;@Delay_us E2PCONbits                Allocated to registers ;size:1
;@Delay_us E2PDATLbits               Allocated to registers ;size:1
;@Delay_us E2PDATHbits               Allocated to registers ;size:1
;@Delay_us SSICON0bits               Allocated to registers ;size:1
;@Delay_us SSICON1bits               Allocated to registers ;size:1
;@Delay_us I2CADDRbits               Allocated to registers ;size:1
;@Delay_us SSIBUFbits                Allocated to registers ;size:1
;@Delay_us SSISR0bits                Allocated to registers ;size:1
;@Delay_us SSISR1bits                Allocated to registers ;size:1
;@Delay_us CMPCON0bits               Allocated to registers ;size:1
;@Delay_us CMPCON1bits               Allocated to registers ;size:1
;@Delay_us LEDRAM0bits               Allocated to registers ;size:1
;@Delay_us LEDRAM1bits               Allocated to registers ;size:1
;@Delay_us LEDRAM2bits               Allocated to registers ;size:1
;@Delay_us LEDRAM3bits               Allocated to registers ;size:1
;@Delay_us LEDRAM4bits               Allocated to registers ;size:1
;@Delay_us LEDRAM5bits               Allocated to registers ;size:1
;@Delay_us LEDRAM6bits               Allocated to registers ;size:1
;@Delay_us LEDRAM7bits               Allocated to registers ;size:1
;@Delay_us LEDCONbits                Allocated to registers ;size:1
;@Delay_us LEDDTbits                 Allocated to registers ;size:1
;@Delay_us IARbits                   Allocated to registers ;size:1
;@Delay_us E2PDAT_READH              Allocated to registers ;size:1
;@Delay_us E2PDAT_READL              Allocated to registers ;size:1
;@Delay_us reg_DatBuff_L1            Allocated to registers ;size:1
;@Delay_us reg_DatBuff_H1            Allocated to registers ;size:1
;@Delay_us flag_key                  Allocated to registers ;size:1
;@Delay_us flag_mode                 Allocated to registers ;size:1
;@Delay_us flag_mode1                Allocated to registers ;size:1
;@Delay_us flag_mode2                Allocated to registers ;size:1
;@Delay_us Buffer0                   Allocated to registers ;size:2
;@Delay_us T1                        Allocated to registers ;size:1
;@Delay_us T2                        Allocated to registers ;size:1
;@Delay_us T3                        Allocated to registers ;size:1
;@Delay_us T5                        Allocated to registers ;size:1
;@Delay_us T4                        Allocated to registers ;size:2
;@Delay_us Q2                        Allocated to registers ;size:2
;@Delay_us Val2                      Allocated to registers ;size:2
;@Delay_us Pwm                       Allocated to registers ;size:2
;@Delay_us Duty                      Allocated to registers ;size:2
;@Delay_us Speed                     Allocated to registers ;size:2
;@Delay_us Baffer_Up_duty            Allocated to registers ;size:2
;@Delay_us Baffer_Down_duty          Allocated to registers ;size:2
;@Delay_us P1                        Allocated to registers ;size:1
;@Delay_us P2                        Allocated to registers ;size:1
;@Delay_us Speed_Dir                 Allocated to registers ;size:1
;@Delay_us Num_Pwm_In                Allocated to registers ;size:2
;@Delay_us x1                        Allocated to registers ;size:1
;@Delay_us x2                        Allocated to registers ;size:1
;@Delay_us n                         Allocated to registers ;size:1
;@Delay_us n2                        Allocated to registers ;size:1
;@Delay_us n4                        Allocated to registers ;size:1
;@Delay_us Time_Hall                 Allocated to registers ;size:2
;@Delay_us Read_data                 Allocated to registers ;size:2
;@Delay_us pi_integral               Allocated to registers ;size:1
;@Delay_us Hall_Period               Allocated to registers ;size:2
;@Delay_us pwm_cap_ticks             Allocated to registers ;size:2
;@Delay_us pwm_capture_edges         Allocated to registers ;size:2
;@Delay_us pwm_read_10ms_cnt         Allocated to registers ;size:1
;@Delay_us My_flag                   Allocated to registers ;size:40
;@Delay_us Time                      Allocated to registers r0x1059 ;size:1
;@Delay_us a                         Allocated to registers r0x105A ;size:1
;@Delay_us RSR                       Allocated to registers ;size:1
;@Delay_us PCH                       Allocated to registers ;size:1
;@Delay_us PCL                       Allocated to registers ;size:1
;@Delay_us STATUS                    Allocated to registers ;size:1
;@Delay_us TBRDH                     Allocated to registers ;size:1
;@Delay_us TBRDL                     Allocated to registers ;size:1
;@Delay_us CPUCON                    Allocated to registers ;size:1
;@Delay_us IHRCCAL                   Allocated to registers ;size:1
;@Delay_us PORT5                     Allocated to registers ;size:1
;@Delay_us PORT6                     Allocated to registers ;size:1
;@Delay_us PORT7                     Allocated to registers ;size:1
;@Delay_us P5CON                     Allocated to registers ;size:1
;@Delay_us P6CON                     Allocated to registers ;size:1
;@Delay_us P7CON                     Allocated to registers ;size:1
;@Delay_us P5PH                      Allocated to registers ;size:1
;@Delay_us P6PH                      Allocated to registers ;size:1
;@Delay_us P7PH                      Allocated to registers ;size:1
;@Delay_us P5PD                      Allocated to registers ;size:1
;@Delay_us P6PD                      Allocated to registers ;size:1
;@Delay_us P7PD                      Allocated to registers ;size:1
;@Delay_us P5IWE                     Allocated to registers ;size:1
;@Delay_us P6IWE                     Allocated to registers ;size:1
;@Delay_us P7IWE                     Allocated to registers ;size:1
;@Delay_us P5AE                      Allocated to registers ;size:1
;@Delay_us P6AE                      Allocated to registers ;size:1
;@Delay_us P7AE                      Allocated to registers ;size:1
;@Delay_us ADATH                     Allocated to registers ;size:1
;@Delay_us ADATL                     Allocated to registers ;size:1
;@Delay_us DACON                     Allocated to registers ;size:1
;@Delay_us ADCON0                    Allocated to registers ;size:1
;@Delay_us ADCON1                    Allocated to registers ;size:1
;@Delay_us VREFCAL                   Allocated to registers ;size:1
;@Delay_us TPRE                      Allocated to registers ;size:1
;@Delay_us EXINTCON                  Allocated to registers ;size:1
;@Delay_us WDTCON                    Allocated to registers ;size:1
;@Delay_us TC1CON                    Allocated to registers ;size:1
;@Delay_us TC1PRDL                   Allocated to registers ;size:1
;@Delay_us PWM1DTL                   Allocated to registers ;size:1
;@Delay_us PWM2DTL                   Allocated to registers ;size:1
;@Delay_us PWM3DTL                   Allocated to registers ;size:1
;@Delay_us TC1PRDTH                  Allocated to registers ;size:1
;@Delay_us PWM21DTH                  Allocated to registers ;size:1
;@Delay_us PWMCON1                   Allocated to registers ;size:1
;@Delay_us TC2CON                    Allocated to registers ;size:1
;@Delay_us TC2PRDL                   Allocated to registers ;size:1
;@Delay_us PWM4DTL                   Allocated to registers ;size:1
;@Delay_us PWM5DTL                   Allocated to registers ;size:1
;@Delay_us PWM6DTL                   Allocated to registers ;size:1
;@Delay_us TC2PRDTH                  Allocated to registers ;size:1
;@Delay_us PWM54DTH                  Allocated to registers ;size:1
;@Delay_us PWMCON2                   Allocated to registers ;size:1
;@Delay_us TC0CON                    Allocated to registers ;size:1
;@Delay_us TC0C                      Allocated to registers ;size:1
;@Delay_us PWM7DTL                   Allocated to registers ;size:1
;@Delay_us PWM7CON                   Allocated to registers ;size:1
;@Delay_us TC3CON                    Allocated to registers ;size:1
;@Delay_us TC3CL                     Allocated to registers ;size:1
;@Delay_us TC3CH                     Allocated to registers ;size:1
;@Delay_us INTE0                     Allocated to registers ;size:1
;@Delay_us INTE1                     Allocated to registers ;size:1
;@Delay_us INTF0                     Allocated to registers ;size:1
;@Delay_us INTF1                     Allocated to registers ;size:1
;@Delay_us E2PCON                    Allocated to registers ;size:1
;@Delay_us E2PDATL                   Allocated to registers ;size:1
;@Delay_us E2PDATH                   Allocated to registers ;size:1
;@Delay_us SSICON0                   Allocated to registers ;size:1
;@Delay_us SSICON1                   Allocated to registers ;size:1
;@Delay_us I2CADDR                   Allocated to registers ;size:1
;@Delay_us SSIBUF                    Allocated to registers ;size:1
;@Delay_us SSISR0                    Allocated to registers ;size:1
;@Delay_us SSISR1                    Allocated to registers ;size:1
;@Delay_us CMPCON0                   Allocated to registers ;size:1
;@Delay_us CMPCON1                   Allocated to registers ;size:1
;@Delay_us LEDRAM0                   Allocated to registers ;size:1
;@Delay_us LEDRAM1                   Allocated to registers ;size:1
;@Delay_us LEDRAM2                   Allocated to registers ;size:1
;@Delay_us LEDRAM3                   Allocated to registers ;size:1
;@Delay_us LEDRAM4                   Allocated to registers ;size:1
;@Delay_us LEDRAM5                   Allocated to registers ;size:1
;@Delay_us LEDRAM6                   Allocated to registers ;size:1
;@Delay_us LEDRAM7                   Allocated to registers ;size:1
;@Delay_us LEDCON                    Allocated to registers ;size:1
;@Delay_us LEDDT                     Allocated to registers ;size:1
;@Delay_us IAR                       Allocated to registers ;size:1
;@end Allocation info for local variables in function 'Delay_us';
;@Allocation info for local variables in function 'Delay_ms'
;@Delay_ms Time                      Allocated to registers ;size:1
;@end Allocation info for local variables in function 'Delay_ms';
;@Allocation info for local variables in function 'Write_parameter'
;@Write_parameter x                         Allocated to registers r0x1059 ;size:1
;@Write_parameter a                         Allocated to registers r0x105A ;size:1
;@end Allocation info for local variables in function 'Write_parameter';
;@Allocation info for local variables in function 'BuildDateYYMM'
;@BuildDateYYMM m                         Allocated to registers r0x1059 ;size:1
;@end Allocation info for local variables in function 'BuildDateYYMM';
;@Allocation info for local variables in function 'YYMMToMonthIndex'
;@YYMMToMonthIndex yymm                      Allocated to registers r0x105A r0x1059 ;size:2
;@YYMMToMonthIndex yy                        Allocated to registers r0x105C r0x105B ;size:2
;@YYMMToMonthIndex mm                        Allocated to registers r0x105A r0x1059 ;size:2
;@end Allocation info for local variables in function 'YYMMToMonthIndex';
;@Allocation info for local variables in function 'IsModifyWindowExpired'
;@IsModifyWindowExpired factory_yymm              Allocated to registers r0x1060 r0x105F ;size:2
;@IsModifyWindowExpired current_yymm              Allocated to registers r0x105E r0x105D ;size:2
;@IsModifyWindowExpired current_idx_u             Allocated to registers r0x105E r0x105D ;size:2
;@IsModifyWindowExpired factory_idx_u             Allocated to registers r0x1060 r0x105F ;size:2
;@IsModifyWindowExpired diff                      Allocated to registers r0x1060 r0x105F ;size:2
;@end Allocation info for local variables in function 'IsModifyWindowExpired';
;@Allocation info for local variables in function 'UART_SendByte'
;@UART_SendByte dat                       Allocated to registers ;size:1
;@end Allocation info for local variables in function 'UART_SendByte';
;@Allocation info for local variables in function 'Handshake'
;@Handshake d                         Allocated to registers r0x106B ;size:1
;@Handshake s                         Allocated to registers r0x1063 ;size:1
;@Handshake cmd                       Allocated to registers r0x1064 ;size:1
;@Handshake addr                      Allocated to registers r0x1065 ;size:1
;@Handshake index                     Allocated to registers r0x1066 ;size:1
;@Handshake temp                      Allocated to registers r0x1067 r0x1068 ;size:2
;@Handshake t                         Allocated to registers r0x1069 r0x106A ;size:2
;@Handshake factory_date              Allocated to registers r0x106C r0x106D ;size:2
;@Handshake current_date              Allocated to registers r0x106E r0x106F ;size:2
;@Handshake allow_write               Allocated to registers r0x106B ;size:1
;@end Allocation info for local variables in function 'Handshake';
;@Allocation info for local variables in function 'ADC_Select'
;@ADC_Select adldo                     Allocated to registers r0x105A ;size:1
;@ADC_Select adch                      Allocated to registers r0x1059 ;size:1
;@end Allocation info for local variables in function 'ADC_Select';
;@Allocation info for local variables in function 'Cycle'
;@Cycle x                         Allocated to registers r0x105A r0x1059 ;size:2
;@end Allocation info for local variables in function 'Cycle';
;@Allocation info for local variables in function 'Read_pwm'
;@Read_pwm up_ticks                  Allocated to registers r0x1059 r0x105A ;size:2
;@Read_pwm down_ticks                Allocated to registers ;size:2
;@Read_pwm total_ticks               Allocated to registers r0x105D r0x105E ;size:2
;@end Allocation info for local variables in function 'Read_pwm';
;@Allocation info for local variables in function 'int_isr'
;@int_isr cap_ticks                 Allocated to registers r0x1078 r0x1079 ;size:2
;@int_isr total_ticks               Allocated to registers r0x1078 r0x1079 ;size:2
;@end Allocation info for local variables in function 'int_isr';
;@Allocation info for local variables in function 'main'
;@main curve_idx                 Allocated to registers r0x1073 ;size:1
;@main pwm_calc                  Allocated to registers r0x1070 r0x1072 ;size:2
;@main speed_new                 Allocated to registers r0x1075 r0x1076 ;size:2
;@main error                     Allocated to registers r0x1070 r0x1073 ;size:2
;@main p_step                    Allocated to registers r0x1074 ;size:1
;@main ctrl                      Allocated to registers r0x1070 ;size:1
;@end Allocation info for local variables in function 'main';

;--------------------------------------------------------
; overlayable items in internal ram 
;--------------------------------------------------------
;	udata_ovr
;--------------------------------------------------------
; reset vector 
;--------------------------------------------------------
STARTUP	code 0x0000
	jmp	_main
;--------------------------------------------------------
; interrupt and initialization code
;--------------------------------------------------------
c_interrupt	code	0x0003
__sdcc_interrupt:
;***
;  pBlock Stats: dbName = I
;***
;functions called:
;   __mulint
;   __divuint
;   __mulint
;   __divuint
;7 compiler assigned registers:
;   r0x1078
;   r0x1079
;   r0x107A
;   r0x107B
;   STK02
;   STK01
;   STK00
;; Starting pCode block
_int_isr:	;Function start
; 0 exit points
;	.line	632; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	__asm__("org 0x08");
	org	0x08
;	.line	635; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	if(TC0IF) INTF1 = 0xfe;
	JBTS	_INTF1bits,0
	JMP	_00508_DS_
	MOV	A,@0xfe
	MOV	_INTF1,A
_00508_DS_:
;	.line	638; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	if(TC1IF) INTF1 = 0xfd;
	JBTS	_INTF1bits,1
	JMP	_00510_DS_
	MOV	A,@0xfd
	MOV	_INTF1,A
_00510_DS_:
;	.line	641; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	if(TC2IF)
	JBTS	_INTF1bits,2
	JMP	_00520_DS_
;	.line	643; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	INTF1 = 0xfb;
	MOV	A,@0xfb
	MOV	_INTF1,A
;	.line	644; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	T5++;
	INC	_T5
;	.line	645; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	if(pwm_cap_ticks < 0xFFFE) pwm_cap_ticks++;
	MOV	A,@0xff
	SUB	A,(_pwm_cap_ticks + 1)
	JBTS	STATUS,2
	JMP	_00614_DS_
	MOV	A,@0xfe
	SUB	A,_pwm_cap_ticks
_00614_DS_:
	JBTC	STATUS,0
	JMP	_00512_DS_
	INC	_pwm_cap_ticks
	JBTC	STATUS,2
	INC	(_pwm_cap_ticks + 1)
_00512_DS_:
;	.line	647; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	if(++T1 >= 2)
	INC	_T1
	MOV	A,@0x02
	SUB	A,_T1
	JBTS	STATUS,0
	JMP	_00520_DS_
;	.line	649; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	T1 = 0;
	CLR	_T1
;	.line	650; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	bit_time_100us = 1;
	BTS	_flag_mode2,0
;	.line	651; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	if(++T2 >= 10)
	INC	_T2
	MOV	A,@0x0a
	SUB	A,_T2
	JBTS	STATUS,0
	JMP	_00520_DS_
;	.line	653; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	T2 = 0;
	CLR	_T2
;	.line	654; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	bit_time_1ms = 1;
	BTS	_flag_mode2,1
;	.line	655; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	T4++;
	INC	_T4
	JBTC	STATUS,2
	INC	(_T4 + 1)
;	.line	656; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	if(++T3 >= 10) { T3 = 0; bit_time_10ms = 1; }
	INC	_T3
	MOV	A,@0x0a
	SUB	A,_T3
	JBTS	STATUS,0
	JMP	_00520_DS_
	CLR	_T3
	BTS	_flag_mode2,2
_00520_DS_:
;	.line	662; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	if(TC3IF) { INTF1 = 0xf7; bit_Adva_phase = 1; }
	JBTS	_INTF1bits,3
	JMP	_00522_DS_
	MOV	A,@0xf7
	MOV	_INTF1,A
	BTS	_flag_mode1,5
_00522_DS_:
;	.line	665; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	if(EX0IF)
	JBTS	_INTF0bits,3
	JMP	_00531_DS_
;	.line	667; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	INTF0 = 0xf7;
	MOV	A,@0xf7
	MOV	_INTF0,A
;	.line	668; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	reg_DatBuff_L1 = TPRE;
	MOV	A,_TPRE
	MOV	_reg_DatBuff_L1,A
;	.line	669; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	reg_DatBuff_H1 = TC0C;
	MOV	A,_TC0C
	MOV	_reg_DatBuff_H1,A
;	.line	672; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	Hall_Period = (TC0C << 8) | TPRE;
	MOV	A,_TC0C
	MOV	r0x107A,A
	MOV	r0x1078,A
	CLR	r0x1079
;;130	MOV	A,r0x1078
;;148	CLR	r0x107B
	MOV	A,_TPRE
	MOV	_Hall_Period,A
	MOV	r0x1078,A
	CLR	r0x1079
;;155	MOV	A,r0x1078
;;149	OR	A,r0x107B
	MOV	A,@0x00
	OR	A,r0x107A
	MOV	(_Hall_Period + 1),A
;;swapping arguments (AOP_TYPEs 1/3)
;	.line	675; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	if(Hall_Period > 2000)
	MOV	A,@0x07
	SUB	A,(_Hall_Period + 1)
	JBTS	STATUS,2
	JMP	_00618_DS_
	MOV	A,@0xd1
	SUB	A,_Hall_Period
_00618_DS_:
	JBTS	STATUS,0
	JMP	_00528_DS_
;	.line	677; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	Q2 = (Hall_Period * My_flag[Adva_phase]) / 360;
	MOV	A,(_My_flag + 14)
	MOV	r0x1078,A
	MOV	A,(_My_flag + 15)
	MOV	r0x1079,A
	MOV	A,r0x1078
	MOV	STK02,A
	MOV	A,r0x1079
	MOV	STK01,A
	MOV	A,_Hall_Period
	MOV	STK00,A
	MOV	A,(_Hall_Period + 1)
	CALL	__mulint
	MOV	r0x1079,A
	MOV	A,STK00
	MOV	r0x1078,A
	MOV	A,@0x68
	MOV	STK02,A
	MOV	A,@0x01
	MOV	STK01,A
	MOV	A,r0x1078
	MOV	STK00,A
	MOV	A,r0x1079
	CALL	__divuint
	MOV	(_Q2 + 1),A
	MOV	A,STK00
	MOV	_Q2,A
;	.line	679; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	if(Q2 > Hall_Period / 4) Q2 = Hall_Period / 4;
	BTC	STATUS,0
	RCA	(_Hall_Period + 1)
	MOV	r0x1079,A
	RCA	_Hall_Period
	MOV	r0x1078,A
	BTC	STATUS,0
	RCR	r0x1079
	RCR	r0x1078
	MOV	A,(_Q2 + 1)
	SUB	A,r0x1079
	JBTS	STATUS,2
	JMP	_00619_DS_
	MOV	A,_Q2
	SUB	A,r0x1078
_00619_DS_:
	JBTC	STATUS,0
	JMP	_00524_DS_
	BTC	STATUS,0
	RCA	(_Hall_Period + 1)
	MOV	(_Q2 + 1),A
	RCA	_Hall_Period
	MOV	_Q2,A
	BTC	STATUS,0
	RCR	(_Q2 + 1)
	RCR	_Q2
_00524_DS_:
;	.line	681; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	if(Q2 < Hall_Period / 16) Q2 = Hall_Period / 16;
	SWAPA	_Hall_Period
	AND	A,@0x0f
	MOV	r0x1078,A
	SWAPA	(_Hall_Period + 1)
	MOV	r0x1079,A
	AND	A,@0xf0
	OR	r0x1078,A
	XOR	r0x1079,A
	MOV	A,r0x1079
	SUB	A,(_Q2 + 1)
	JBTS	STATUS,2
	JMP	_00620_DS_
	MOV	A,r0x1078
	SUB	A,_Q2
_00620_DS_:
	JBTC	STATUS,0
	JMP	_00526_DS_
	SWAPA	_Hall_Period
	AND	A,@0x0f
	MOV	_Q2,A
	SWAPA	(_Hall_Period + 1)
	MOV	(_Q2 + 1),A
	AND	A,@0xf0
	OR	_Q2,A
	XOR	(_Q2 + 1),A
_00526_DS_:
;	.line	684; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	TC3CH = (0xFFFF - Q2 + 1) >> 8;
	INVA	_Q2
	MOV	r0x1078,A
	INVA	(_Q2 + 1)
	MOV	r0x1079,A
	INC	r0x1078
	JBTC	STATUS,2
	INC	r0x1079
;;132	MOV	A,r0x1079
	CLR	r0x107A
;;131	MOV	A,r0x107B
	MOV	A,r0x1079
	MOV	r0x107B,A
	MOV	_TC3CH,A
;	.line	685; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	TC3CL = (0xFFFF - Q2 + 1) & 0xFF;
	MOV	A,_Q2
	MOV	r0x107B,A
	INVA	r0x107B
	MOV	_TC3CL,A
	INC	_TC3CL
;	.line	686; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	TC3EN = 1;  // enable translated_text
	BTS	_TC3CONbits,7
	JMP	_00529_DS_
_00528_DS_:
;	.line	690; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	Q2 = 0;
	CLR	_Q2
	CLR	(_Q2 + 1)
;	.line	691; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	TC3EN = 0;  // disable translated_text , translated_text invalidinterrupt
	BTC	_TC3CONbits,7
_00529_DS_:
;	.line	693; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	bit_capture1 = 1;
	BTS	_flag_mode1,0
;	.line	694; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	bit_Hall_phase = 1;
	BTS	_flag_mode1,6
;	.line	695; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	TC0PTEN = 0; TC0PTEN = 1;
	BTC	_TC0CONbits,3
	BTS	_TC0CONbits,3
;	.line	696; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	TC0C = 0; T4 = 0;
	CLR	_TC0C
	CLR	_T4
	CLR	(_T4 + 1)
_00531_DS_:
;	.line	700; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	if(EX1IF) INTF0 = 0xef;
	JBTS	_INTF0bits,4
	JMP	_00533_DS_
	MOV	A,@0xef
	MOV	_INTF0,A
_00533_DS_:
;	.line	703; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	if(P6ICIF)
	JBTS	_INTF0bits,1
	JMP	_00544_DS_
;	.line	708; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	INTF0 = 0xFE;
	MOV	A,@0xfe
	MOV	_INTF0,A
;	.line	710; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	cap_ticks = pwm_cap_ticks;
	MOV	A,_pwm_cap_ticks
	MOV	r0x1078,A
	MOV	A,(_pwm_cap_ticks + 1)
	MOV	r0x1079,A
;	.line	711; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	pwm_cap_ticks = 0;
	CLR	_pwm_cap_ticks
	CLR	(_pwm_cap_ticks + 1)
;	.line	714; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	if(Pwm_In)
	JBTS	_PORT6bits,1
	JMP	_00535_DS_
;	.line	715; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	Baffer_Down_duty += cap_ticks;
	MOV	A,r0x1078
	ADD	_Baffer_Down_duty,A
	MOV	A,r0x1079
	MOV	A,r0x1079
	JBTC	STATUS,0
	IJA	r0x1079
	ADD	(_Baffer_Down_duty + 1),A
	JMP	_00536_DS_
_00535_DS_:
;	.line	717; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	Baffer_Up_duty += cap_ticks;
	MOV	A,r0x1078
	ADD	_Baffer_Up_duty,A
	MOV	A,r0x1079
	MOV	A,r0x1079
	JBTC	STATUS,0
	IJA	r0x1079
	ADD	(_Baffer_Up_duty + 1),A
_00536_DS_:
;	.line	719; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	++Num_Pwm_In;
	INC	_Num_Pwm_In
	JBTC	STATUS,2
	INC	(_Num_Pwm_In + 1)
;	.line	720; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	total_ticks = Baffer_Up_duty + Baffer_Down_duty;
	MOV	A,_Baffer_Down_duty
	ADD	A,_Baffer_Up_duty
	MOV	r0x1078,A
	MOV	A,(_Baffer_Up_duty + 1)
	MOV	r0x1079,A
	MOV	A,(_Baffer_Down_duty + 1)
	MOV	A,(_Baffer_Down_duty + 1)
	JBTC	STATUS,0
	IJA	(_Baffer_Down_duty + 1)
	ADD	r0x1079,A
;	.line	721; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	if((Num_Pwm_In >= PWM_CAPTURE_MIN_EDGES) &&
	MOV	A,@0x00
	SUB	A,(_Num_Pwm_In + 1)
	JBTS	STATUS,2
	JMP	_00621_DS_
	MOV	A,@0x04
	SUB	A,_Num_Pwm_In
_00621_DS_:
	JBTS	STATUS,0
	JMP	_00544_DS_
;	.line	722; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	((total_ticks >= PWM_CAPTURE_TARGET_TICKS) || (Num_Pwm_In >= PWM_CAPTURE_MAX_EDGES) || (total_ticks >= PWM_CAPTURE_MAX_TICKS)) &&
	MOV	A,@0x07
	SUB	A,r0x1079
	JBTS	STATUS,2
	JMP	_00622_DS_
	MOV	A,@0xd0
	SUB	A,r0x1078
_00622_DS_:
	CLR	r0x107B
	JBTS	STATUS,0
	BTS	r0x107B,0
	MOV	A,@0x00
	OR	A,r0x107B
	JBTC	STATUS,2
	JMP	_00542_DS_
	MOV	A,@0x17
	SUB	A,(_Num_Pwm_In + 1)
	JBTS	STATUS,2
	JMP	_00623_DS_
	MOV	A,@0x70
	SUB	A,_Num_Pwm_In
_00623_DS_:
	JBTC	STATUS,0
	JMP	_00542_DS_
	MOV	A,@0x00
	OR	A,r0x107B
	JBTS	STATUS,2
	JMP	_00544_DS_
_00542_DS_:
;	.line	723; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	((Num_Pwm_In & 0x01) == 0))
	JBTC	_Num_Pwm_In,0
	JMP	_00544_DS_
;	.line	725; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	bit_cap1_OK = 1;
	BTS	_flag_mode1,3
;	.line	726; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	pwm_capture_edges = Num_Pwm_In;
	MOV	A,_Num_Pwm_In
	MOV	_pwm_capture_edges,A
	MOV	A,(_Num_Pwm_In + 1)
	MOV	(_pwm_capture_edges + 1),A
;	.line	727; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	Num_Pwm_In = 0;
	CLR	_Num_Pwm_In
	CLR	(_Num_Pwm_In + 1)
;	.line	728; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	P6ICIE = 0;
	BTC	_INTE0bits,1
_00544_DS_:
;	.line	733; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	if(RX_SPIIE)
	JBTS	_INTE1bits,6
	JMP	_00546_DS_
;	.line	735; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	INTF1 = 0xbf;           // clearRXinterruptflag
	MOV	A,@0xbf
	MOV	_INTF1,A
;	.line	736; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	RI = 0;                 // clearreceiveflag
	BTC	_SSISR1bits,4
;	.line	737; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	bit_RX_read = 1;        // translated_text receiveflag
	BTS	_flag_mode1,4
_00546_DS_:
;	.line	741; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	if(ADIF)
	JBTS	_INTF0bits,6
	JMP	END_OF_INTERRUPT
;	.line	743; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	INTF0 = 0xbf;           // clearADCinterruptflag
	MOV	A,@0xbf
	MOV	_INTF0,A
;	.line	744; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	bit_adrun_EN = 1;       // translated_text ADC translated_text flag
	BTS	_flag_mode1,2
;	.line	746; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	}
END_OF_INTERRUPT:
	RETI	

;--------------------------------------------------------
; code
;--------------------------------------------------------
code_XC8M6600_MAIN	code
;***
;  pBlock Stats: dbName = M
;***
;has an exit
;functions called:
;   _Handshake
;   _file_clrRam
;   _file_init
;   _file_PWM
;   _file_Timer
;   _file_INT
;   _Read_parameter
;   _BuildDateYYMM
;   _Write_parameter
;   _Cycle
;   _ADC_Select
;   _ADC_Select
;   _Read_pwm
;   _Change
;   _Normal_Change
;   _Astart
;   _Adv_Change
;   _ADC_Select
;   _Read_pwm
;   _EEPROM_READ_INT
;   __mulint
;   __divuint
;   __divslong
;   __mulint
;   _Adjust
;   _Astart
;   _ADC_Select
;   _file_adc_start
;   _Cycle
;   _Handshake
;   _file_clrRam
;   _file_init
;   _file_PWM
;   _file_Timer
;   _file_INT
;   _Read_parameter
;   _BuildDateYYMM
;   _Write_parameter
;   _Cycle
;   _ADC_Select
;   _ADC_Select
;   _Read_pwm
;   _Change
;   _Normal_Change
;   _Astart
;   _Adv_Change
;   _ADC_Select
;   _Read_pwm
;   _EEPROM_READ_INT
;   __mulint
;   __divuint
;   __divslong
;   __mulint
;   _Adjust
;   _Astart
;   _ADC_Select
;   _file_adc_start
;   _Cycle
;14 compiler assigned registers:
;   r0x1070
;   r0x1071
;   STK00
;   r0x1072
;   r0x1073
;   STK02
;   STK01
;   r0x1074
;   r0x1075
;   r0x1076
;   STK06
;   STK05
;   STK04
;   STK03
;; Starting pCode block
S_XC8M6600_MAIN__main	code
_main:	;Function start
; 2 exit points
;	.line	803; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	Handshake();      // translated_text Configuration translated_text : translated_text
	CALL	_Handshake
;	.line	806; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	file_clrRam();     // clearRAM
	CALL	_file_clrRam
;	.line	807; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	file_init();       // Port initialization
	CALL	_file_init
;	.line	808; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	file_PWM();        // PWMConfiguration
	CALL	_file_PWM
;	.line	809; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	file_Timer();      // translated_text Configuration
	CALL	_file_Timer
;	.line	810; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	file_INT();        // interruptConfiguration
	CALL	_file_INT
_00639_DS_:
;	.line	814; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	Read_parameter();  // translated_text EEPROMreadConfigurationparameters
	CALL	_Read_parameter
;	.line	817; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	if(My_flag[Check] != 0x0B81)  // 0x0B81 = 2945
	MOV	A,(_My_flag + 36)
	MOV	r0x1070,A
	MOV	A,(_My_flag + 37)
	MOV	r0x1071,A
	MOV	A,r0x1070
	XOR	A,@0x81
	JBTS	STATUS,2
	JMP	_01071_DS_
	MOV	A,r0x1071
	XOR	A,@0x0b
	JBTS	STATUS,2
	JMP	_01071_DS_
	JMP	_00641_DS_
;;gen.c:6919: size=1, offset=0, AOP_TYPE(res)=8
_01071_DS_:
;	.line	820; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	My_flag[Start_duty] = 240;    // translated_text duty cycle 30%
	MOV	A,@0xf0
	MOV	(_My_flag + 0),A
;;gen.c:6919: size=0, offset=1, AOP_TYPE(res)=8
	CLR	(_My_flag + 1)
;;gen.c:6919: size=1, offset=0, AOP_TYPE(res)=8
;	.line	821; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	My_flag[Stop_duty] = 48;      // stop rotationduty cycle 6%
	MOV	A,@0x30
	MOV	(_My_flag + 2),A
;;gen.c:6919: size=0, offset=1, AOP_TYPE(res)=8
	CLR	(_My_flag + 3)
;;gen.c:6919: size=1, offset=0, AOP_TYPE(res)=8
;	.line	822; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	My_flag[Low_speed] = 160;     // translated_text 20%
	MOV	A,@0xa0
	MOV	(_My_flag + 4),A
;;gen.c:6919: size=0, offset=1, AOP_TYPE(res)=8
	CLR	(_My_flag + 5)
;;gen.c:6919: size=1, offset=0, AOP_TYPE(res)=8
;	.line	823; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	My_flag[Slow_start] = 171;    // soft start translated_text
	MOV	A,@0xab
	MOV	(_My_flag + 6),A
;;gen.c:6919: size=0, offset=1, AOP_TYPE(res)=8
	CLR	(_My_flag + 7)
;;gen.c:6919: size=1, offset=0, AOP_TYPE(res)=8
;	.line	824; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	My_flag[Re_speed] = 0;        // translated_text (0= translated_text )
	CLR	(_My_flag + 8)
;;gen.c:6919: size=0, offset=1, AOP_TYPE(res)=8
	CLR	(_My_flag + 9)
;;gen.c:6919: size=1, offset=0, AOP_TYPE(res)=8
;	.line	825; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	My_flag[Retime] = 200;        // translated_text 5 translated_text
	MOV	A,@0xc8
	MOV	(_My_flag + 10),A
;;gen.c:6919: size=0, offset=1, AOP_TYPE(res)=8
	CLR	(_My_flag + 11)
;;gen.c:6919: size=1, offset=0, AOP_TYPE(res)=8
;	.line	826; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	My_flag[Lim_current] = 481;   // translated_text
	MOV	A,@0xe1
	MOV	(_My_flag + 12),A
;;gen.c:6919: size=0, offset=1, AOP_TYPE(res)=8
	MOV	A,@0x01
	MOV	(_My_flag + 13),A
;;gen.c:6919: size=1, offset=0, AOP_TYPE(res)=8
;	.line	827; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	My_flag[Adva_phase] = 15;     // advance phase angle 15 translated_text
	MOV	A,@0x0f
	MOV	(_My_flag + 14),A
;;gen.c:6919: size=0, offset=1, AOP_TYPE(res)=8
	CLR	(_My_flag + 15)
;;gen.c:6919: size=1, offset=0, AOP_TYPE(res)=8
;	.line	828; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	My_flag[Single_frequency] = 1; // frequency division translated_text
	MOV	A,@0x01
	MOV	(_My_flag + 16),A
;;gen.c:6919: size=0, offset=1, AOP_TYPE(res)=8
	CLR	(_My_flag + 17)
;;gen.c:6919: size=1, offset=0, AOP_TYPE(res)=8
;	.line	829; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	My_flag[Single] = 0;          // coast/stop rotationmode
	CLR	(_My_flag + 18)
;;gen.c:6919: size=0, offset=1, AOP_TYPE(res)=8
	CLR	(_My_flag + 19)
;;gen.c:6919: size=1, offset=0, AOP_TYPE(res)=8
;	.line	830; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	My_flag[Dir] = 1;             // translated_text
	MOV	A,@0x01
	MOV	(_My_flag + 20),A
;;gen.c:6919: size=0, offset=1, AOP_TYPE(res)=8
	CLR	(_My_flag + 21)
;;gen.c:6919: size=1, offset=0, AOP_TYPE(res)=8
;	.line	831; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	My_flag[Restr] = 0;           // translated_text speed limit
	CLR	(_My_flag + 22)
;;gen.c:6919: size=0, offset=1, AOP_TYPE(res)=8
	CLR	(_My_flag + 23)
;;gen.c:6919: size=1, offset=0, AOP_TYPE(res)=8
;	.line	832; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	My_flag[Open_close] = 0;      // open-loop
	CLR	(_My_flag + 24)
;;gen.c:6919: size=0, offset=1, AOP_TYPE(res)=8
	CLR	(_My_flag + 25)
;;gen.c:6919: size=1, offset=0, AOP_TYPE(res)=8
;	.line	833; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	My_flag[FR_single] = 0;       // RDoutput
	CLR	(_My_flag + 26)
;;gen.c:6919: size=0, offset=1, AOP_TYPE(res)=8
	CLR	(_My_flag + 27)
;;gen.c:6919: size=1, offset=0, AOP_TYPE(res)=8
;	.line	834; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	My_flag[Over_current] = 0;    // translated_text over-current protection
	CLR	(_My_flag + 28)
;;gen.c:6919: size=0, offset=1, AOP_TYPE(res)=8
	CLR	(_My_flag + 29)
;;gen.c:6919: size=1, offset=0, AOP_TYPE(res)=8
;	.line	835; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	My_flag[Cw_ccw] = 0;          // translated_text forward/reverse
	CLR	(_My_flag + 30)
;;gen.c:6919: size=0, offset=1, AOP_TYPE(res)=8
	CLR	(_My_flag + 31)
;;gen.c:6919: size=1, offset=0, AOP_TYPE(res)=8
;	.line	836; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	My_flag[Pwm_adj] = 0;         // PWM translated_text
	CLR	(_My_flag + 32)
;;gen.c:6919: size=0, offset=1, AOP_TYPE(res)=8
	CLR	(_My_flag + 33)
;;gen.c:6919: size=1, offset=0, AOP_TYPE(res)=8
;	.line	837; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	My_flag[Curve_table] = 0;     // translated_text curve
	CLR	(_My_flag + 34)
;;gen.c:6919: size=0, offset=1, AOP_TYPE(res)=8
	CLR	(_My_flag + 35)
;	.line	838; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	My_flag[Y_date] = BuildDateYYMM(); // factory date YYMM
	CALL	_BuildDateYYMM
	MOV	r0x1071,A
	MOV	A,STK00
	MOV	(_My_flag + 38),A
	MOV	r0x1070,A
;;gen.c:6919: size=1, offset=0, AOP_TYPE(res)=8
;;156	MOV	A,r0x1070
;;gen.c:6919: size=0, offset=1, AOP_TYPE(res)=8
	MOV	A,r0x1071
	MOV	(_My_flag + 39),A
;;gen.c:6919: size=1, offset=0, AOP_TYPE(res)=8
;	.line	839; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	My_flag[Check] = 2945;        // checksum
	MOV	A,@0x81
	MOV	(_My_flag + 36),A
;;gen.c:6919: size=0, offset=1, AOP_TYPE(res)=8
	MOV	A,@0x0b
	MOV	(_My_flag + 37),A
;;gen.c:6919: size=1, offset=0, AOP_TYPE(res)=8
;	.line	840; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	My_flag[Y_date] = 2506;    // default factory date
	MOV	A,@0xca
	MOV	(_My_flag + 38),A
;;gen.c:6919: size=0, offset=1, AOP_TYPE(res)=8
	MOV	A,@0x09
	MOV	(_My_flag + 39),A
;	.line	841; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	Write_parameter(0);           // writeEEPROM
	MOV	A,@0x00
	CALL	_Write_parameter
;	.line	842; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	goto Labe1;                   // translated_text read
	JMP	_00639_DS_
_00641_DS_:
;	.line	846; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	CWDT();
	CWDT	
;	.line	847; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	Val2 = (My_flag[Open_close] > 0) ? My_flag[Re_speed] : 800;  // closed-loop translated_text , open-loop translated_text 800
	MOV	A,(_My_flag + 24)
	MOV	r0x1070,A
	MOV	A,(_My_flag + 25)
	MOV	r0x1071,A
	MOV	A,r0x1070
	OR	A,r0x1071
	JBTC	STATUS,2
	JMP	_00810_DS_
	MOV	A,(_My_flag + 8)
	MOV	r0x1070,A
	MOV	A,(_My_flag + 9)
	MOV	r0x1071,A
	JMP	_00811_DS_
_00810_DS_:
	MOV	A,@0x20
	MOV	r0x1070,A
	MOV	A,@0x03
	MOV	r0x1071,A
_00811_DS_:
	MOV	A,r0x1070
	MOV	_Val2,A
	MOV	A,r0x1071
	MOV	(_Val2 + 1),A
;	.line	848; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	Duty = My_flag[Start_duty];        // translated_text duty cycle
	MOV	A,(_My_flag + 0)
	MOV	_Duty,A
	MOV	A,(_My_flag + 1)
	MOV	(_Duty + 1),A
;	.line	849; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	Cycle(Duty);                       // translated_text PWMoutput
	MOV	A,_Duty
	MOV	STK00,A
	MOV	A,(_Duty + 1)
	CALL	_Cycle
;	.line	852; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	Speed_Dir = (My_flag[Pwm_adj] > 1) ? 1 : 0;
	MOV	A,(_My_flag + 32)
	MOV	r0x1070,A
	MOV	A,(_My_flag + 33)
	MOV	r0x1071,A
;;swapping arguments (AOP_TYPEs 1/2)
	MOV	A,@0x00
	SUB	A,r0x1071
	JBTS	STATUS,2
	JMP	_01072_DS_
	MOV	A,@0x02
	SUB	A,r0x1070
_01072_DS_:
	JBTS	STATUS,0
	JMP	_00812_DS_
	MOV	A,@0x01
	MOV	r0x1070,A
	JMP	_00813_DS_
_00812_DS_:
	CLR	r0x1070
_00813_DS_:
	MOV	A,r0x1070
	MOV	_Speed_Dir,A
;	.line	853; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	if(My_flag[Pwm_adj] > 1)
	MOV	A,(_My_flag + 32)
	MOV	r0x1070,A
	MOV	A,(_My_flag + 33)
	MOV	r0x1071,A
;;swapping arguments (AOP_TYPEs 1/2)
	MOV	A,@0x00
	SUB	A,r0x1071
	JBTS	STATUS,2
	JMP	_01073_DS_
	MOV	A,@0x02
	SUB	A,r0x1070
_01073_DS_:
	JBTS	STATUS,0
	JMP	_00643_DS_
;	.line	854; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	My_flag[Pwm_adj] -= 2;
	MOV	A,(_My_flag + 32)
	MOV	r0x1070,A
	MOV	A,(_My_flag + 33)
	MOV	r0x1071,A
	MOV	A,@0xfe
	ADD	r0x1070,A
	JBTS	STATUS,0
	DEC	r0x1071
;;gen.c:6919: size=1, offset=0, AOP_TYPE(res)=8
	MOV	A,r0x1070
	MOV	(_My_flag + 32),A
;;gen.c:6919: size=0, offset=1, AOP_TYPE(res)=8
	MOV	A,r0x1071
	MOV	(_My_flag + 33),A
_00643_DS_:
;	.line	857; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	if(My_flag[Pwm_adj] > 0)  // translated_text mode
	MOV	A,(_My_flag + 32)
	MOV	r0x1070,A
	MOV	A,(_My_flag + 33)
	MOV	r0x1071,A
	MOV	A,r0x1070
	OR	A,r0x1071
	JBTC	STATUS,2
	JMP	_00645_DS_
;	.line	859; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	P6CON |= 0x02;       // P61 translated_text input
	BTS	_P6CON,1
;	.line	860; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	P6PH &= 0xFD;        // disablepull-up
	BTC	_P6PH,1
;	.line	861; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	P6PD &= 0xFD;        // disablepull-down
	BTC	_P6PD,1
;	.line	862; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	P6AE |= 0x02;        // translated_text input
	BTS	_P6AE,1
;	.line	863; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	ADC_Select(9, 0);    // translated_text 9, VDD translated_text
	MOV	A,@0x00
	MOV	STK00,A
	MOV	A,@0x09
	CALL	_ADC_Select
	JMP	_00646_DS_
_00645_DS_:
;	.line	867; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	P6CON |= 0x02;       // P61 translated_text input
	BTS	_P6CON,1
;	.line	868; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	P6PH |= 0x02;        // enablepull-up
	BTS	_P6PH,1
;	.line	869; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	P6PD &= 0xFD;        // disablepull-down
	BTC	_P6PD,1
;	.line	870; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	P6AE &= 0xFD;        // translated_text input
	BTC	_P6AE,1
;	.line	871; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	P6IWE = 0x02;        // enableP61level changeinterrupt
	MOV	A,@0x02
	MOV	_P6IWE,A
_00646_DS_:
;	.line	875; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	if(My_flag[Over_current] > 0)  // over-current protection
	MOV	A,(_My_flag + 28)
	MOV	r0x1070,A
	MOV	A,(_My_flag + 29)
	MOV	r0x1071,A
	MOV	A,r0x1070
	OR	A,r0x1071
	JBTC	STATUS,2
	JMP	_00651_DS_
;	.line	877; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	P5CON |= 0x01;       // P50 translated_text input
	BTS	_P5CON,0
;	.line	878; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	P5PH &= 0xFE;        // disablepull-up
	BTC	_P5PH,0
;	.line	879; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	P5PD &= 0xFE;        // disablepull-down
	BTC	_P5PD,0
;	.line	880; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	P5AE |= 0x01;        // translated_text input
	BTS	_P5AE,0
;	.line	881; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	ADC_Select(0, 2);    // translated_text 0, 2V translated_text
	MOV	A,@0x02
	MOV	STK00,A
	MOV	A,@0x00
	CALL	_ADC_Select
	JMP	_00652_DS_
_00651_DS_:
;	.line	883; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	else if(My_flag[Cw_ccw] > 0)  // forward/reverse translated_text
	MOV	A,(_My_flag + 30)
	MOV	r0x1070,A
	MOV	A,(_My_flag + 31)
	MOV	r0x1071,A
	MOV	A,r0x1070
	OR	A,r0x1071
	JBTC	STATUS,2
	JMP	_00648_DS_
;	.line	885; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	P5CON |= 0x01;       // P50 translated_text input
	BTS	_P5CON,0
;	.line	886; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	P5PH |= 0x01;        // enablepull-up
	BTS	_P5PH,0
;	.line	887; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	P5PD &= 0xFE;        // disablepull-down
	BTC	_P5PD,0
;	.line	888; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	P5AE &= 0xFE;        // translated_text input
	BTC	_P5AE,0
	JMP	_00652_DS_
_00648_DS_:
;	.line	892; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	P5CON &= 0xFE;       // P50 translated_text output
	BTC	_P5CON,0
;	.line	893; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	P5PH &= 0xFE;        // disablepull-up
	BTC	_P5PH,0
;	.line	894; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	P5PD |= 0x01;        // enablepull-down
	BTS	_P5PD,0
;	.line	895; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	P5AE &= 0xFE;        // translated_text output
	BTC	_P5AE,0
;	.line	896; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	Rdout = (My_flag[FR_single] <= 1) ? 0 : 1;  // translated_text
	MOV	A,(_My_flag + 26)
	MOV	r0x1070,A
	MOV	A,(_My_flag + 27)
	MOV	r0x1071,A
;;swapping arguments (AOP_TYPEs 1/2)
	MOV	A,@0x00
	SUB	A,r0x1071
	JBTS	STATUS,2
	JMP	_01074_DS_
	MOV	A,@0x02
	SUB	A,r0x1070
_01074_DS_:
	CLR	r0x1072
	LCR	r0x1072
	MOV	A,r0x1072
	MOV	r0x1070,A
	RCA	r0x1070
	JBTS	STATUS,0
	BTC	_PORT5bits,0
	JBTC	STATUS,0
	BTS	_PORT5bits,0
_00652_DS_:
;	.line	900; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	EI();                    // translated_text interrupt
	ei	
;	.line	903; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	bit_Read_pwm_OK = 0;
	BTC	_flag_mode2,3
;	.line	904; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	bit_time_10ms = 0;
	BTC	_flag_mode2,2
;	.line	905; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	Baffer_Up_duty = 0;
	CLR	_Baffer_Up_duty
	CLR	(_Baffer_Up_duty + 1)
;	.line	906; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	Baffer_Down_duty = 0;
	CLR	_Baffer_Down_duty
	CLR	(_Baffer_Down_duty + 1)
;	.line	907; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	pwm_cap_ticks = 0;
	CLR	_pwm_cap_ticks
	CLR	(_pwm_cap_ticks + 1)
;	.line	908; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	pwm_capture_edges = 0;
	CLR	_pwm_capture_edges
	CLR	(_pwm_capture_edges + 1)
;	.line	909; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	pwm_read_10ms_cnt = 0;
	CLR	_pwm_read_10ms_cnt
;	.line	910; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	bit_cap1_OK = 0;
	BTC	_flag_mode1,3
_00657_DS_:
;	.line	913; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	while(bit_Read_pwm_OK == 0)
	JBTC	_flag_mode2,3
	JMP	_00659_DS_
;	.line	915; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	Read_pwm();
	CALL	_Read_pwm
;	.line	916; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	if(bit_time_10ms)
	JBTS	_flag_mode2,2
	JMP	_00657_DS_
;	.line	918; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	x1++;
	INC	_x1
;;swapping arguments (AOP_TYPEs 1/3)
;	.line	919; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	if(x1 > 20)  // 200ms translated_text
	MOV	A,@0x15
	SUB	A,_x1
	JBTS	STATUS,0
	JMP	_00657_DS_
;	.line	921; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	Pwm = Pwm_In ? 800 : 0;  // translated_text readlevel translated_text
	JBTS	_PORT6bits,1
	JMP	_00814_DS_
	MOV	A,@0x20
	MOV	r0x1070,A
	MOV	A,@0x03
	MOV	r0x1072,A
	JMP	_00815_DS_
_00814_DS_:
	CLR	r0x1070
	CLR	r0x1072
_00815_DS_:
	MOV	A,r0x1070
	MOV	_Pwm,A
	MOV	A,r0x1072
	MOV	(_Pwm + 1),A
;	.line	922; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	bit_Read_pwm_OK = 1;
	BTS	_flag_mode2,3
;	.line	923; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	P6ICIE = 0;
	BTC	_INTE0bits,1
	JMP	_00657_DS_
_00659_DS_:
;	.line	929; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	if(Speed_Dir)
	MOV	A,@0x00
	OR	A,_Speed_Dir
	JBTC	STATUS,2
	JMP	_00661_DS_
;	.line	930; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	Pwm = 800 - Pwm;
	MOV	A,_Pwm
	SUB	A,@0x20
	MOV	_Pwm,A
	MOV	A,(_Pwm + 1)
	JBTS	STATUS,0
	INCA	(_Pwm + 1)
	SUB	A,@0x03
	MOV	(_Pwm + 1),A
_00661_DS_:
;	.line	933; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	EX0IF = 0;
	BTC	_INTF0bits,3
;	.line	934; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	EX0IE = 1;
	BTS	_INTE0bits,3
;	.line	937; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	if(My_flag[Single] == 0 && Pwm < My_flag[Stop_duty])
	MOV	A,(_My_flag + 18)
	MOV	r0x1070,A
	MOV	A,(_My_flag + 19)
	MOV	r0x1072,A
	MOV	A,r0x1070
	OR	A,r0x1072
	JBTS	STATUS,2
	JMP	_00663_DS_
	MOV	A,(_My_flag + 2)
	MOV	r0x1070,A
	MOV	A,(_My_flag + 3)
	MOV	r0x1072,A
	MOV	A,r0x1072
	SUB	A,(_Pwm + 1)
	JBTS	STATUS,2
	JMP	_01076_DS_
	MOV	A,r0x1070
	SUB	A,_Pwm
_01076_DS_:
	JBTS	STATUS,0
	JMP	_00639_DS_
_00663_DS_:
;	.line	939; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	if(My_flag[Single] != 0)
	MOV	A,(_My_flag + 18)
	MOV	r0x1070,A
	MOV	A,(_My_flag + 19)
	MOV	r0x1072,A
	MOV	A,r0x1070
	OR	A,r0x1072
	JBTC	STATUS,2
	JMP	_00666_DS_
;	.line	940; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	Pwm = Duty;  // coastmode
	MOV	A,_Duty
	MOV	_Pwm,A
	MOV	A,(_Duty + 1)
	MOV	(_Pwm + 1),A
_00666_DS_:
;	.line	942; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	P2 = P1;  // translated_text
	MOV	A,_P1
	MOV	_P2,A
;	.line	945; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	if(My_flag[Dir] > 1)
	MOV	A,(_My_flag + 20)
	MOV	r0x1070,A
	MOV	A,(_My_flag + 21)
	MOV	r0x1072,A
;;swapping arguments (AOP_TYPEs 1/2)
	MOV	A,@0x00
	SUB	A,r0x1072
	JBTS	STATUS,2
	JMP	_01077_DS_
	MOV	A,@0x02
	SUB	A,r0x1070
_01077_DS_:
	JBTS	STATUS,0
	JMP	_00668_DS_
;	.line	947; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	My_flag[Dir] -= 2;
	MOV	A,(_My_flag + 20)
	MOV	r0x1070,A
	MOV	A,(_My_flag + 21)
	MOV	r0x1072,A
	MOV	A,@0xfe
	ADD	r0x1070,A
	JBTS	STATUS,0
	DEC	r0x1072
;;gen.c:6919: size=1, offset=0, AOP_TYPE(res)=8
	MOV	A,r0x1070
	MOV	(_My_flag + 20),A
;;gen.c:6919: size=0, offset=1, AOP_TYPE(res)=8
	MOV	A,r0x1072
	MOV	(_My_flag + 21),A
;	.line	948; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	P4 = 1;  // translated_text
	BTS	_flag_mode,3
	JMP	_00669_DS_
_00668_DS_:
;	.line	951; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	P4 = 0;  // translated_text
	BTC	_flag_mode,3
_00669_DS_:
;	.line	953; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	Change();  // translated_text
	CALL	_Change
;	.line	956; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	if(My_flag[Cw_ccw] > 0)
	MOV	A,(_My_flag + 30)
	MOV	r0x1070,A
	MOV	A,(_My_flag + 31)
	MOV	r0x1072,A
	MOV	A,r0x1070
	OR	A,r0x1072
	JBTC	STATUS,2
	JMP	_00671_DS_
;	.line	958; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	Q3 = Rdout ? 1 : 0;
	CLR	r0x1070
	JBTC	_PORT5bits,0
	INC	r0x1070
	RCA	r0x1070
	JBTS	STATUS,0
	BTC	_flag_mode,0
	JBTC	STATUS,0
	BTS	_flag_mode,0
;	.line	959; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	Q4 = Q3;
	CLR	r0x1070
	JBTC	_flag_mode,0
	INC	r0x1070
	MOV	A,r0x1070
	MOV	r0x1072,A
	RCA	r0x1072
	JBTS	STATUS,0
	BTC	_flag_mode,1
	JBTC	STATUS,0
	BTS	_flag_mode,1
_00671_DS_:
;	.line	963; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	T2 = T3 = P3 = P4 = n = n2 = x1 = 0;
	CLR	_x1
	CLR	_n2
	CLR	_n
	BTC	_flag_mode,3
	CLR	r0x1070
	JBTC	_flag_mode,3
	INC	r0x1070
	MOV	A,r0x1070
	MOV	r0x1072,A
	RCA	r0x1072
	JBTS	STATUS,0
	BTC	_flag_mode,2
	JBTC	STATUS,0
	BTS	_flag_mode,2
	CLR	r0x1070
	JBTC	_flag_mode,2
	INC	r0x1070
	MOV	A,r0x1070
	MOV	_T3,A
	MOV	A,r0x1070
	MOV	_T2,A
_00806_DS_:
;	.line	968; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	CWDT();  // translated_text watchdog
	CWDT	
;	.line	971; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	if(bit_Hall_phase)
	JBTS	_flag_mode1,6
	JMP	_00675_DS_
;	.line	973; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	bit_Hall_phase = 0;
	BTC	_flag_mode1,6
;	.line	974; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	T3 = 0;
	CLR	_T3
;	.line	975; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	P1 ^= P1;              // Hall translated_text
	CLR	_P1
;	.line	976; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	Normal_Change();       // translated_text
	CALL	_Normal_Change
;	.line	977; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	n++;                   // translated_text
	INC	_n
;;swapping arguments (AOP_TYPEs 1/3)
;	.line	980; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	if(n > 40)
	MOV	A,@0x29
	SUB	A,_n
	JBTS	STATUS,0
	JMP	_00673_DS_
;	.line	982; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	n2++;
	INC	_n2
;	.line	983; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	n = 40;  // translated_text
	MOV	A,@0x28
	MOV	_n,A
_00673_DS_:
;	.line	986; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	P3 = (P3 == 0) ? 1 : 0;  // translated_text flag translated_text
	CLR	r0x1070
	JBTC	_flag_mode,2
	INC	r0x1070
	MOV	A,r0x1070
	MOV	A,@0x00
	JBTC	STATUS,2
	MOV	A,@0x01
	MOV	r0x1070,A
	MOV	r0x1072,A
;;157	MOV	A,r0x1072
	RCA	r0x1070
	JBTS	STATUS,0
	BTC	_flag_mode,2
	JBTC	STATUS,0
	BTS	_flag_mode,2
;	.line	987; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	P5 = 1;                  // translated_text
	BTS	_flag_mode,4
;	.line	988; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	n4++;                    // frequency division translated_text
	INC	_n4
_00675_DS_:
;	.line	992; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	if((My_flag[Cw_ccw] > 0) && (n > 2))
	MOV	A,(_My_flag + 30)
	MOV	r0x1070,A
	MOV	A,(_My_flag + 31)
	MOV	r0x1072,A
	MOV	A,r0x1070
	OR	A,r0x1072
	JBTC	STATUS,2
	JMP	_00679_DS_
;;swapping arguments (AOP_TYPEs 1/3)
	MOV	A,@0x03
	SUB	A,_n
	JBTS	STATUS,0
	JMP	_00679_DS_
;	.line	994; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	Q3 = Rdout ? 1 : 0;
	CLR	r0x1070
	JBTC	_PORT5bits,0
	INC	r0x1070
	RCA	r0x1070
	JBTS	STATUS,0
	BTC	_flag_mode,0
	JBTC	STATUS,0
	BTS	_flag_mode,0
;	.line	995; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	My_flag[Dir] = Q3;
	CLR	r0x1070
	JBTC	_flag_mode,0
	INC	r0x1070
	MOV	A,r0x1070
	MOV	(_My_flag + 20),A
	MOV	r0x1072,A
	CLR	r0x1073
;;gen.c:6919: size=1, offset=0, AOP_TYPE(res)=8
;;151	MOV	A,r0x1072
;;gen.c:6919: size=0, offset=1, AOP_TYPE(res)=8
	MOV	A,@0x00
	MOV	(_My_flag + 21),A
;	.line	996; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	if(Q4 != Q3)  // direction translated_text
	CLR	r0x1070
	JBTC	_flag_mode,1
	INC	r0x1070
	CLR	r0x1072
	JBTC	_flag_mode,0
	INC	r0x1072
;;161	MOV	A,r0x1072
;;160	MOV	A,r0x1073
	MOV	A,r0x1072
	MOV	r0x1073,A
	XOR	A,r0x1070
	JBTS	STATUS,2
	JMP	_01080_DS_
	JMP	_00677_DS_
_01080_DS_:
;	.line	998; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	Astart();   // stall protection
	CALL	_Astart
;	.line	999; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	goto Labe1; // translated_text
	JMP	_00639_DS_
_00677_DS_:
;	.line	1001; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	Q4 = Q3;
	CLR	r0x1070
	JBTC	_flag_mode,0
	INC	r0x1070
	MOV	A,r0x1070
	MOV	r0x1072,A
	RCA	r0x1072
	JBTS	STATUS,0
	BTC	_flag_mode,1
	JBTC	STATUS,0
	BTS	_flag_mode,1
_00679_DS_:
;	.line	1005; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	Adv_Change();
	CALL	_Adv_Change
;	.line	1008; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	if(bit_time_10ms)
	JBTS	_flag_mode2,2
	JMP	_00690_DS_
;	.line	1010; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	bit_time_10ms = 0;
	BTC	_flag_mode2,2
;	.line	1011; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	if(++pwm_read_10ms_cnt >= 10)  // 100ms cadence
	INC	_pwm_read_10ms_cnt
	MOV	A,@0x0a
	SUB	A,_pwm_read_10ms_cnt
	JBTS	STATUS,0
	JMP	_00690_DS_
;	.line	1013; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	pwm_read_10ms_cnt = 0;
	CLR	_pwm_read_10ms_cnt
;	.line	1014; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	if(My_flag[Pwm_adj] > 0)
	MOV	A,(_My_flag + 32)
	MOV	r0x1070,A
	MOV	A,(_My_flag + 33)
	MOV	r0x1072,A
	MOV	A,r0x1070
	OR	A,r0x1072
	JBTC	STATUS,2
	JMP	_00682_DS_
;	.line	1015; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	ADC_Select(9, 0);  // translated_text
	MOV	A,@0x00
	MOV	STK00,A
	MOV	A,@0x09
	CALL	_ADC_Select
	JMP	_00683_DS_
_00682_DS_:
;	.line	1017; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	P6ICIE = 1;        // PWM translated_text
	BTS	_INTE0bits,1
_00683_DS_:
;	.line	1018; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	Read_pwm();
	CALL	_Read_pwm
;	.line	1019; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	bit_Adc_lock = 1;      // ADC translated_text
	BTS	_flag_mode2,6
;	.line	1020; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	x1++;
	INC	_x1
;;swapping arguments (AOP_TYPEs 1/3)
;	.line	1021; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	if((x1 > 1) && !bit_Read_pwm_OK)  // 200ms fallback
	MOV	A,@0x02
	SUB	A,_x1
	JBTS	STATUS,0
	JMP	_00690_DS_
	JBTC	_flag_mode2,3
	JMP	_00690_DS_
;	.line	1023; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	x1 = 0;
	CLR	_x1
;	.line	1024; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	Pwm = Pwm_In ? 800 : 0;
	JBTS	_PORT6bits,1
	JMP	_00816_DS_
	MOV	A,@0x20
	MOV	r0x1070,A
	MOV	A,@0x03
	MOV	r0x1072,A
	JMP	_00817_DS_
_00816_DS_:
	CLR	r0x1070
	CLR	r0x1072
_00817_DS_:
	MOV	A,r0x1070
	MOV	_Pwm,A
	MOV	A,r0x1072
	MOV	(_Pwm + 1),A
;	.line	1025; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	bit_Read_pwm_OK = 1;
	BTS	_flag_mode2,3
_00690_DS_:
;	.line	1031; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	if(bit_Read_pwm_OK)
	JBTS	_flag_mode2,3
	JMP	_00720_DS_
;	.line	1033; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	P6ICIE = 0;
	BTC	_INTE0bits,1
;	.line	1034; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	bit_Read_pwm_OK = 0;
	BTC	_flag_mode2,3
;	.line	1035; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	bit_Adc_lock = 0;
	BTC	_flag_mode2,6
;	.line	1037; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	if(Speed_Dir)
	MOV	A,@0x00
	OR	A,_Speed_Dir
	JBTC	STATUS,2
	JMP	_00692_DS_
;	.line	1038; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	Pwm = 800 - Pwm;
	MOV	A,_Pwm
	SUB	A,@0x20
	MOV	_Pwm,A
	MOV	A,(_Pwm + 1)
	JBTS	STATUS,0
	INCA	(_Pwm + 1)
	SUB	A,@0x03
	MOV	(_Pwm + 1),A
_00692_DS_:
;	.line	1041; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	if(My_flag[Curve_table])
	MOV	A,(_My_flag + 34)
	MOV	r0x1070,A
	MOV	A,(_My_flag + 35)
	MOV	r0x1072,A
	MOV	A,r0x1070
	OR	A,r0x1072
	JBTC	STATUS,2
	JMP	_00717_DS_
;	.line	1043; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	unsigned char curve_idx = (unsigned char)(Pwm / 8);
	BTC	STATUS,0
	RCA	(_Pwm + 1)
	MOV	r0x1072,A
	RCA	_Pwm
	MOV	r0x1070,A
	BTC	STATUS,0
	RCR	r0x1072
	RCR	r0x1070
	BTC	STATUS,0
	RCR	r0x1072
	RCR	r0x1070
	MOV	A,r0x1070
	MOV	r0x1073,A
;;swapping arguments (AOP_TYPEs 1/2)
;	.line	1044; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	if(curve_idx > 99) curve_idx = 99;   // translated_text 1%-100% translated_text
	MOV	A,@0x64
	SUB	A,r0x1073
	JBTS	STATUS,0
	JMP	_00694_DS_
	MOV	A,@0x63
	MOV	r0x1073,A
_00694_DS_:
;	.line	1045; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	EEPROM_READ_INT((unsigned char)(curve_idx + 20));
	MOV	A,@0x14
	ADD	r0x1073,A
	MOV	A,r0x1073
	CALL	_EEPROM_READ_INT
;	.line	1047; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	if(My_flag[Open_close])
	MOV	A,(_My_flag + 24)
	MOV	r0x1070,A
	MOV	A,(_My_flag + 25)
	MOV	r0x1072,A
	MOV	A,r0x1070
	OR	A,r0x1072
	JBTC	STATUS,2
	JMP	_00704_DS_
;	.line	1050; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	Speed = Read_data;
	MOV	A,_Read_data
	MOV	_Speed,A
	MOV	A,(_Read_data + 1)
	MOV	(_Speed + 1),A
	JMP	_00720_DS_
_00704_DS_:
;	.line	1055; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	Pwm = Read_data;
	MOV	A,_Read_data
	MOV	_Pwm,A
	MOV	A,(_Read_data + 1)
	MOV	(_Pwm + 1),A
;	.line	1058; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	if(My_flag[Single] == 0 && Pwm < My_flag[Stop_duty])
	MOV	A,(_My_flag + 18)
	MOV	r0x1070,A
	MOV	A,(_My_flag + 19)
	MOV	r0x1072,A
	MOV	A,r0x1070
	OR	A,r0x1072
	JBTS	STATUS,2
	JMP	_00700_DS_
	MOV	A,(_My_flag + 2)
	MOV	r0x1070,A
	MOV	A,(_My_flag + 3)
	MOV	r0x1072,A
	MOV	A,r0x1072
	SUB	A,(_Pwm + 1)
	JBTS	STATUS,2
	JMP	_01084_DS_
	MOV	A,r0x1070
	SUB	A,_Pwm
_01084_DS_:
	JBTC	STATUS,0
	JMP	_00700_DS_
;	.line	1060; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	Pwm = 0;
	CLR	_Pwm
	CLR	(_Pwm + 1)
	JMP	_00720_DS_
_00700_DS_:
;	.line	1065; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	if(Pwm < My_flag[Low_speed])
	MOV	A,(_My_flag + 4)
	MOV	r0x1070,A
	MOV	A,(_My_flag + 5)
	MOV	r0x1072,A
	MOV	A,r0x1072
	SUB	A,(_Pwm + 1)
	JBTS	STATUS,2
	JMP	_01085_DS_
	MOV	A,r0x1070
	SUB	A,_Pwm
_01085_DS_:
	JBTC	STATUS,0
	JMP	_00696_DS_
;	.line	1066; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	Pwm = My_flag[Low_speed];
	MOV	A,(_My_flag + 4)
	MOV	_Pwm,A
	MOV	A,(_My_flag + 5)
	MOV	(_Pwm + 1),A
_00696_DS_:
;	.line	1068; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	if(Pwm > (Val2 - 40))
	MOV	A,@0xd8
	ADD	A,_Val2
	MOV	r0x1070,A
	MOV	A,(_Val2 + 1)
	JBTC	STATUS,0
	IJA	(_Val2 + 1)
	ADD	A,@0xff
	MOV	r0x1072,A
	MOV	A,(_Pwm + 1)
	SUB	A,r0x1072
	JBTS	STATUS,2
	JMP	_01086_DS_
	MOV	A,_Pwm
	SUB	A,r0x1070
_01086_DS_:
	JBTC	STATUS,0
	JMP	_00720_DS_
;	.line	1069; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	Pwm = Val2;
	MOV	A,_Val2
	MOV	_Pwm,A
	MOV	A,(_Val2 + 1)
	MOV	(_Pwm + 1),A
	JMP	_00720_DS_
_00717_DS_:
;	.line	1076; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	if(My_flag[Open_close])
	MOV	A,(_My_flag + 24)
	MOV	r0x1070,A
	MOV	A,(_My_flag + 25)
	MOV	r0x1072,A
	MOV	A,r0x1070
	OR	A,r0x1072
	JBTC	STATUS,2
	JMP	_00707_DS_
;	.line	1077; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	Pwm = Val2 * Pwm / 800;
	MOV	A,_Pwm
	MOV	STK02,A
	MOV	A,(_Pwm + 1)
	MOV	STK01,A
	MOV	A,_Val2
	MOV	STK00,A
	MOV	A,(_Val2 + 1)
	CALL	__mulint
	MOV	r0x1072,A
	MOV	A,STK00
	MOV	r0x1070,A
	MOV	A,@0x20
	MOV	STK02,A
	MOV	A,@0x03
	MOV	STK01,A
	MOV	A,r0x1070
	MOV	STK00,A
	MOV	A,r0x1072
	CALL	__divuint
	MOV	(_Pwm + 1),A
	MOV	A,STK00
	MOV	_Pwm,A
_00707_DS_:
;	.line	1079; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	if(My_flag[Single] == 0 && Pwm < My_flag[Stop_duty])
	MOV	A,(_My_flag + 18)
	MOV	r0x1070,A
	MOV	A,(_My_flag + 19)
	MOV	r0x1072,A
	MOV	A,r0x1070
	OR	A,r0x1072
	JBTS	STATUS,2
	JMP	_00713_DS_
	MOV	A,(_My_flag + 2)
	MOV	r0x1070,A
	MOV	A,(_My_flag + 3)
	MOV	r0x1072,A
	MOV	A,r0x1072
	SUB	A,(_Pwm + 1)
	JBTS	STATUS,2
	JMP	_01087_DS_
	MOV	A,r0x1070
	SUB	A,_Pwm
_01087_DS_:
	JBTC	STATUS,0
	JMP	_00713_DS_
;	.line	1081; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	Pwm = 0;
	CLR	_Pwm
	CLR	(_Pwm + 1)
	JMP	_00720_DS_
_00713_DS_:
;	.line	1086; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	if(Pwm < My_flag[Low_speed])
	MOV	A,(_My_flag + 4)
	MOV	r0x1070,A
	MOV	A,(_My_flag + 5)
	MOV	r0x1072,A
	MOV	A,r0x1072
	SUB	A,(_Pwm + 1)
	JBTS	STATUS,2
	JMP	_01088_DS_
	MOV	A,r0x1070
	SUB	A,_Pwm
_01088_DS_:
	JBTC	STATUS,0
	JMP	_00709_DS_
;	.line	1087; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	Pwm = My_flag[Low_speed];
	MOV	A,(_My_flag + 4)
	MOV	_Pwm,A
	MOV	A,(_My_flag + 5)
	MOV	(_Pwm + 1),A
_00709_DS_:
;	.line	1089; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	if(Pwm > (Val2 - 40))
	MOV	A,@0xd8
	ADD	A,_Val2
	MOV	r0x1070,A
	MOV	A,(_Val2 + 1)
	JBTC	STATUS,0
	IJA	(_Val2 + 1)
	ADD	A,@0xff
	MOV	r0x1072,A
	MOV	A,(_Pwm + 1)
	SUB	A,r0x1072
	JBTS	STATUS,2
	JMP	_01089_DS_
	MOV	A,_Pwm
	SUB	A,r0x1070
_01089_DS_:
	JBTC	STATUS,0
	JMP	_00720_DS_
;	.line	1090; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	Pwm = Val2;
	MOV	A,_Val2
	MOV	_Pwm,A
	MOV	A,(_Val2 + 1)
	MOV	(_Pwm + 1),A
_00720_DS_:
;	.line	1096; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	if((T5 > My_flag[Slow_start]) && (n == 40))
	MOV	A,(_My_flag + 6)
	MOV	r0x1070,A
	MOV	A,(_My_flag + 7)
	MOV	r0x1072,A
	MOV	A,_T5
	MOV	r0x1073,A
	CLR	r0x1074
	MOV	A,@0x00
	SUB	A,r0x1072
	JBTS	STATUS,2
	JMP	_01090_DS_
	MOV	A,r0x1073
	SUB	A,r0x1070
_01090_DS_:
	JBTC	STATUS,0
	JMP	_00737_DS_
	MOV	A,_n
	XOR	A,@0x28
	JBTS	STATUS,2
	JMP	_00737_DS_
;	.line	1098; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	T5 = 0;
	CLR	_T5
;	.line	1099; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	if(My_flag[Restr] > 0)  // speed limitmode
	MOV	A,(_My_flag + 22)
	MOV	r0x1070,A
	MOV	A,(_My_flag + 23)
	MOV	r0x1072,A
	MOV	A,r0x1070
	OR	A,r0x1072
	JBTC	STATUS,2
	JMP	_00734_DS_
;	.line	1101; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	if(My_flag[Open_close])
	MOV	A,(_My_flag + 24)
	MOV	r0x1070,A
	MOV	A,(_My_flag + 25)
	MOV	r0x1072,A
	MOV	A,r0x1070
	OR	A,r0x1072
	JBTC	STATUS,2
	JMP	_00731_DS_
;	.line	1103; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	if(!(My_flag[Curve_table]))
	MOV	A,(_My_flag + 34)
	MOV	r0x1070,A
	MOV	A,(_My_flag + 35)
	MOV	r0x1072,A
	MOV	A,r0x1070
	OR	A,r0x1072
	JBTS	STATUS,2
	JMP	_00737_DS_
;	.line	1105; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	unsigned int pwm_calc = Pwm;
	MOV	A,_Pwm
	MOV	r0x1070,A
	MOV	A,(_Pwm + 1)
	MOV	r0x1072,A
;	.line	1107; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	if(pwm_calc < 8) pwm_calc = 8;                // translated_text
	MOV	A,@0x00
	SUB	A,r0x1072
	JBTS	STATUS,2
	JMP	_01091_DS_
	MOV	A,@0x08
	SUB	A,r0x1070
_01091_DS_:
	JBTC	STATUS,0
	JMP	_00722_DS_
	MOV	A,@0x08
	MOV	r0x1070,A
	CLR	r0x1072
_00722_DS_:
;	.line	1108; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	if(pwm_calc < My_flag[Low_speed]) pwm_calc = My_flag[Low_speed];
	MOV	A,(_My_flag + 4)
	MOV	r0x1073,A
	MOV	A,(_My_flag + 5)
	MOV	r0x1074,A
	MOV	A,r0x1074
	SUB	A,r0x1072
	JBTS	STATUS,2
	JMP	_01092_DS_
	MOV	A,r0x1073
	SUB	A,r0x1070
_01092_DS_:
	JBTC	STATUS,0
	JMP	_00724_DS_
	MOV	A,(_My_flag + 4)
	MOV	r0x1070,A
	MOV	A,(_My_flag + 5)
	MOV	r0x1072,A
;;159	MOV	A,r0x1070
;;139	MOV	A,r0x1072
_00724_DS_:
;	.line	1110; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	speed_new = Max / pwm_calc;
	CLR	r0x1075
	CLR	r0x1076
;;158	MOV	A,r0x1073
	MOV	A,r0x1070
	MOV	r0x1073,A
	MOV	STK06,A
;;138	MOV	A,r0x1074
	MOV	A,r0x1072
	MOV	r0x1074,A
	MOV	STK05,A
	MOV	A,@0x00
	MOV	STK04,A
	MOV	A,@0x00
	MOV	STK03,A
	MOV	A,@0xc0
	MOV	STK02,A
	MOV	A,@0xe1
	MOV	STK01,A
	MOV	A,@0xe4
	MOV	STK00,A
	MOV	A,@0x00
	CALL	__divslong
	MOV	r0x1074,A
	MOV	A,STK00
	MOV	r0x1073,A
	MOV	A,STK01
	MOV	r0x1076,A
	MOV	r0x1072,A
	MOV	A,STK02
	MOV	r0x1075,A
	MOV	r0x1070,A
;;150	MOV	A,r0x1070
;;135	MOV	A,r0x1072
;	.line	1111; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	if(Speed == 0)
	MOV	A,_Speed
	OR	A,(_Speed + 1)
	JBTS	STATUS,2
	JMP	_00726_DS_
;	.line	1112; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	Speed = speed_new;
	MOV	A,r0x1075
	MOV	_Speed,A
	MOV	A,r0x1076
	MOV	(_Speed + 1),A
	JMP	_00737_DS_
_00726_DS_:
;	.line	1114; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	Speed = (Speed * 3 + speed_new) >> 2;      // translated_text
	MOV	A,_Speed
	MOV	STK02,A
	MOV	A,(_Speed + 1)
	MOV	STK01,A
	MOV	A,@0x03
	MOV	STK00,A
	MOV	A,@0x00
	CALL	__mulint
	MOV	r0x1072,A
	MOV	A,STK00
	MOV	r0x1070,A
	MOV	A,r0x1075
	ADD	A,r0x1070
	MOV	r0x1075,A
	MOV	A,r0x1072
	JBTC	STATUS,0
	IJA	r0x1072
	ADD	r0x1076,A
	BTC	STATUS,0
	RCA	r0x1076
	MOV	(_Speed + 1),A
	RCA	r0x1075
	MOV	_Speed,A
	BTC	STATUS,0
	RCR	(_Speed + 1)
	RCR	_Speed
	JMP	_00737_DS_
_00731_DS_:
;	.line	1120; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	Speed = My_flag[Re_speed];
	MOV	A,(_My_flag + 8)
	MOV	_Speed,A
	MOV	A,(_My_flag + 9)
	MOV	(_Speed + 1),A
	JMP	_00737_DS_
_00734_DS_:
;	.line	1125; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	Adjust();  // translated_text
	CALL	_Adjust
_00737_DS_:
;	.line	1130; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	if((T4 > (1000 - Duty)) && (n == 40))
	MOV	A,_Duty
	SUB	A,@0xe8
	MOV	r0x1070,A
	MOV	A,(_Duty + 1)
	JBTS	STATUS,0
	INCA	(_Duty + 1)
	SUB	A,@0x03
	MOV	r0x1072,A
	MOV	A,(_T4 + 1)
	SUB	A,r0x1072
	JBTS	STATUS,2
	JMP	_01093_DS_
	MOV	A,_T4
	SUB	A,r0x1070
_01093_DS_:
	JBTC	STATUS,0
	JMP	_00740_DS_
	MOV	A,_n
	XOR	A,@0x28
	JBTS	STATUS,2
	JMP	_00740_DS_
;	.line	1132; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	bit_Fan_lock = 1;
	BTS	_flag_mode2,5
_00740_DS_:
;	.line	1136; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	if(((P1 == P2) && (T4 >= 600)) || bit_Fan_lock)
	MOV	A,_P2
	XOR	A,_P1
	JBTS	STATUS,2
	JMP	_00745_DS_
	MOV	A,@0x02
	SUB	A,(_T4 + 1)
	JBTS	STATUS,2
	JMP	_01094_DS_
	MOV	A,@0x58
	SUB	A,_T4
_01094_DS_:
	JBTC	STATUS,0
	JMP	_00742_DS_
_00745_DS_:
	JBTS	_flag_mode2,5
	JMP	_00743_DS_
_00742_DS_:
;	.line	1138; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	bit_Fan_lock = 0;
	BTC	_flag_mode2,5
;	.line	1139; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	Astart();
	CALL	_Astart
;	.line	1140; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	goto Labe1;  // translated_text
	JMP	_00639_DS_
_00743_DS_:
;	.line	1144; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	if(My_flag[FR_single] > 0)
	MOV	A,(_My_flag + 26)
	MOV	r0x1070,A
	MOV	A,(_My_flag + 27)
	MOV	r0x1072,A
	MOV	A,r0x1070
	OR	A,r0x1072
	JBTC	STATUS,2
	JMP	_00749_DS_
;	.line	1146; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	Rdout = (My_flag[FR_single] == 1) ? 1 : 0;
	MOV	A,(_My_flag + 26)
	MOV	r0x1070,A
	MOV	A,(_My_flag + 27)
	MOV	r0x1072,A
	CLR	r0x1073
	MOV	A,r0x1070
	XOR	A,@0x01
	JBTS	STATUS,2
	JMP	_01095_DS_
	MOV	A,r0x1072
	XOR	A,@0x00
	JBTS	STATUS,2
	JMP	_01095_DS_
	INC	r0x1073
_01095_DS_:
	MOV	A,r0x1073
	MOV	r0x1070,A
	RCA	r0x1070
	JBTS	STATUS,0
	BTC	_PORT5bits,0
	JBTC	STATUS,0
	BTS	_PORT5bits,0
	JMP	_00750_DS_
_00749_DS_:
;	.line	1150; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	if(n4 >= My_flag[Single_frequency])
	MOV	A,(_My_flag + 16)
	MOV	r0x1070,A
	MOV	A,(_My_flag + 17)
	MOV	r0x1073,A
	MOV	A,_n4
	MOV	r0x1074,A
	CLR	r0x1075
	MOV	A,r0x1073
	SUB	A,r0x1075
	JBTS	STATUS,2
	JMP	_01096_DS_
	MOV	A,r0x1070
	SUB	A,r0x1074
_01096_DS_:
	JBTS	STATUS,0
	JMP	_00750_DS_
;	.line	1152; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	n4 = 0;
	CLR	_n4
;	.line	1153; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	Rdout = !Rdout;  // translated_text output
	CLR	r0x1070
	JBTC	_PORT5bits,0
	INC	r0x1070
	MOV	A,r0x1070
	MOV	A,@0x00
	JBTC	STATUS,2
	MOV	A,@0x01
	MOV	r0x1070,A
	MOV	r0x1073,A
;;152	MOV	A,r0x1073
	RCA	r0x1070
	JBTS	STATUS,0
	BTC	_PORT5bits,0
	JBTC	STATUS,0
	BTS	_PORT5bits,0
_00750_DS_:
;	.line	1158; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	if((n2 >= 5) && (n == 40))
	MOV	A,@0x05
	SUB	A,_n2
	JBTS	STATUS,0
	JMP	_00794_DS_
	MOV	A,_n
	XOR	A,@0x28
	JBTS	STATUS,2
	JMP	_00794_DS_
;	.line	1160; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	n2 = 0;
	CLR	_n2
;	.line	1161; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	if(My_flag[Restr] > 0)
	MOV	A,(_My_flag + 22)
	MOV	r0x1070,A
	MOV	A,(_My_flag + 23)
	MOV	r0x1073,A
	MOV	A,r0x1070
	OR	A,r0x1073
	JBTC	STATUS,2
	JMP	_00794_DS_
;	.line	1164; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	signed int error = (signed int)Speed - (signed int)Time_Hall;
	MOV	A,_Speed
	MOV	r0x1070,A
	MOV	A,(_Speed + 1)
	MOV	r0x1073,A
	MOV	A,_Time_Hall
	MOV	r0x1074,A
	MOV	A,(_Time_Hall + 1)
	MOV	r0x1075,A
	MOV	A,r0x1074
	SUB	r0x1070,A
	MOV	A,r0x1075
	MOV	A,r0x1075
	JBTS	STATUS,0
	IJA	r0x1075
	SUB	r0x1073,A
;	.line	1165; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	signed char p_step = 0;
	CLR	r0x1074
;;swapping arguments (AOP_TYPEs 1/2)
;	.line	1169; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	if(error > 60) p_step = 2;
	MOV	A,r0x1073
	ADD	A,@0x80
	ADD	A,@0x80
	JBTS	STATUS,2
	JMP	_01098_DS_
	MOV	A,@0x3d
	SUB	A,r0x1070
_01098_DS_:
	JBTS	STATUS,0
	JMP	_00760_DS_
	MOV	A,@0x02
	MOV	r0x1074,A
	JMP	_00761_DS_
;;swapping arguments (AOP_TYPEs 1/2)
_00760_DS_:
;	.line	1170; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	else if(error > 8) p_step = 1;
	MOV	A,r0x1073
	ADD	A,@0x80
	ADD	A,@0x80
	JBTS	STATUS,2
	JMP	_01099_DS_
	MOV	A,@0x09
	SUB	A,r0x1070
_01099_DS_:
	JBTS	STATUS,0
	JMP	_00757_DS_
	MOV	A,@0x01
	MOV	r0x1074,A
	JMP	_00761_DS_
_00757_DS_:
;	.line	1171; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	else if(error < -60) p_step = -2;
	MOV	A,r0x1073
	ADD	A,@0x80
	ADD	A,@0x81
	JBTS	STATUS,2
	JMP	_01100_DS_
	MOV	A,@0xc4
	SUB	A,r0x1070
_01100_DS_:
	JBTC	STATUS,0
	JMP	_00754_DS_
	MOV	A,@0xfe
	MOV	r0x1074,A
	JMP	_00761_DS_
_00754_DS_:
;	.line	1172; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	else if(error < -8) p_step = -1;
	MOV	A,r0x1073
	ADD	A,@0x80
	ADD	A,@0x81
	JBTS	STATUS,2
	JMP	_01101_DS_
	MOV	A,@0xf8
	SUB	A,r0x1070
_01101_DS_:
	JBTC	STATUS,0
	JMP	_00761_DS_
	MOV	A,@0xff
	MOV	r0x1074,A
;;swapping arguments (AOP_TYPEs 1/2)
_00761_DS_:
;	.line	1175; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	if(p_step > 0)
	MOV	A,r0x1074
	ADD	A,@0x80
	ADD	A,@0x7f
	JBTS	STATUS,0
	JMP	_00775_DS_
;	.line	1177; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	if(pi_integral < 20) pi_integral++;
	MOV	A,_pi_integral
	ADD	A,@0x80
	ADD	A,@0x6c
	JBTC	STATUS,0
	JMP	_00776_DS_
	INC	_pi_integral
	JMP	_00776_DS_
_00775_DS_:
;	.line	1179; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	else if(p_step < 0)
	BTS	STATUS,0
	JBTS	r0x1074,7
	BTC	STATUS,0
	JBTS	STATUS,0
	JMP	_00772_DS_
;;swapping arguments (AOP_TYPEs 1/3)
;	.line	1181; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	if(pi_integral > -20) pi_integral--;
	MOV	A,_pi_integral
	ADD	A,@0x80
	ADD	A,@0x93
	JBTS	STATUS,0
	JMP	_00776_DS_
	DEC	_pi_integral
	JMP	_00776_DS_
;;swapping arguments (AOP_TYPEs 1/3)
_00772_DS_:
;	.line	1185; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	if(pi_integral > 0) pi_integral--;
	MOV	A,_pi_integral
	ADD	A,@0x80
	ADD	A,@0x7f
	JBTS	STATUS,0
	JMP	_00769_DS_
	DEC	_pi_integral
	JMP	_00776_DS_
_00769_DS_:
;	.line	1186; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	else if(pi_integral < 0) pi_integral++;
	BTS	STATUS,0
	JBTS	_pi_integral,7
	BTC	STATUS,0
	JBTS	STATUS,0
	JMP	_00776_DS_
	INC	_pi_integral
_00776_DS_:
;	.line	1189; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	ctrl = p_step;
	MOV	A,r0x1074
	MOV	r0x1070,A
;;swapping arguments (AOP_TYPEs 1/3)
;	.line	1190; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	if(pi_integral > 6) ctrl++;
	MOV	A,_pi_integral
	ADD	A,@0x80
	ADD	A,@0x79
	JBTS	STATUS,0
	JMP	_00780_DS_
	INCA	r0x1074
	MOV	r0x1070,A
	JMP	_00781_DS_
_00780_DS_:
;	.line	1191; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	else if(pi_integral < -6) ctrl--;
	MOV	A,_pi_integral
	ADD	A,@0x80
	ADD	A,@0x86
	JBTC	STATUS,0
	JMP	_00781_DS_
	DECA	r0x1074
	MOV	r0x1070,A
;;swapping arguments (AOP_TYPEs 1/2)
_00781_DS_:
;	.line	1194; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	if(ctrl > 0)
	MOV	A,r0x1070
	ADD	A,@0x80
	ADD	A,@0x7f
	JBTS	STATUS,0
	JMP	_00789_DS_
;	.line	1196; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	if(Duty < 799) Duty += (ctrl > 1) ? 2 : 1;
	MOV	A,@0x03
	SUB	A,(_Duty + 1)
	JBTS	STATUS,2
	JMP	_01109_DS_
	MOV	A,@0x1f
	SUB	A,_Duty
_01109_DS_:
	JBTC	STATUS,0
	JMP	_00794_DS_
;;swapping arguments (AOP_TYPEs 1/2)
	MOV	A,r0x1070
	ADD	A,@0x80
	ADD	A,@0x7e
	JBTS	STATUS,0
	JMP	_00818_DS_
	MOV	A,@0x02
	MOV	r0x1073,A
	JMP	_00819_DS_
_00818_DS_:
	MOV	A,@0x01
	MOV	r0x1073,A
;;165	MOV	A,r0x1073
_00819_DS_:
	CLR	r0x1075
;;137	MOV	A,r0x1074
	MOV	A,@0x00
	MOV	r0x1076,A
;;136	MOV	A,r0x1073
;;164	MOV	A,r0x1074
	MOV	A,r0x1073
	MOV	r0x1074,A
	MOV	r0x1073,A
	ADD	_Duty,A
	MOV	A,r0x1076
	MOV	A,r0x1076
	JBTC	STATUS,0
	IJA	r0x1076
	ADD	(_Duty + 1),A
	JMP	_00794_DS_
_00789_DS_:
;	.line	1198; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	else if(ctrl < 0)
	BTS	STATUS,0
	JBTS	r0x1070,7
	BTC	STATUS,0
	JBTS	STATUS,0
	JMP	_00794_DS_
;;swapping arguments (AOP_TYPEs 1/3)
;	.line	1200; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	if(Duty > 82) Duty -= (ctrl < -1) ? 2 : 1;
	MOV	A,@0x00
	SUB	A,(_Duty + 1)
	JBTS	STATUS,2
	JMP	_01111_DS_
	MOV	A,@0x53
	SUB	A,_Duty
_01111_DS_:
	JBTS	STATUS,0
	JMP	_00794_DS_
	MOV	A,r0x1070
	ADD	A,@0x80
	ADD	A,@0x81
	JBTC	STATUS,0
	JMP	_00820_DS_
	MOV	A,@0x02
	MOV	r0x1070,A
	JMP	_00821_DS_
_00820_DS_:
	MOV	A,@0x01
	MOV	r0x1070,A
;;163	MOV	A,r0x1070
_00821_DS_:
	CLR	r0x1074
;;134	MOV	A,r0x1073
	MOV	A,@0x00
	MOV	r0x1075,A
;;133	MOV	A,r0x1070
;;162	MOV	A,r0x1073
	MOV	A,r0x1070
	MOV	r0x1073,A
	MOV	r0x1070,A
	SUB	_Duty,A
	MOV	A,r0x1075
	MOV	A,r0x1075
	JBTS	STATUS,0
	IJA	r0x1075
	SUB	(_Duty + 1),A
_00794_DS_:
;	.line	1206; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	if((My_flag[Over_current] > 0) && (bit_Adc_lock == 0))
	MOV	A,(_My_flag + 28)
	MOV	r0x1070,A
	MOV	A,(_My_flag + 29)
	MOV	r0x1073,A
	MOV	A,r0x1070
	OR	A,r0x1073
	JBTC	STATUS,2
	JMP	_00803_DS_
	JBTC	_flag_mode2,6
	JMP	_00803_DS_
;	.line	1208; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	ADC_Select(0, 2);
	MOV	A,@0x02
	MOV	STK00,A
	MOV	A,@0x00
	CALL	_ADC_Select
;	.line	1209; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	file_adc_start();
	CALL	_file_adc_start
;	.line	1210; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	if(bit_adrun_OK)
	JBTS	_flag_mode1,7
	JMP	_00803_DS_
;	.line	1212; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	bit_adrun_OK = 0;
	BTC	_flag_mode1,7
;	.line	1213; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	if(Read_data > My_flag[Lim_current])
	MOV	A,(_My_flag + 12)
	MOV	r0x1070,A
	MOV	A,(_My_flag + 13)
	MOV	r0x1074,A
	MOV	A,(_Read_data + 1)
	SUB	A,r0x1074
	JBTS	STATUS,2
	JMP	_01113_DS_
	MOV	A,_Read_data
	SUB	A,r0x1070
_01113_DS_:
	JBTC	STATUS,0
	JMP	_00803_DS_
;	.line	1215; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	if(Duty > 0)
	MOV	A,_Duty
	OR	A,(_Duty + 1)
	JBTC	STATUS,2
	JMP	_00803_DS_
;	.line	1216; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	Duty--;  // translated_text duty cycle
	MOV	A,@0xff
	ADD	_Duty,A
	JBTS	STATUS,0
	DEC	(_Duty + 1)
_00803_DS_:
;	.line	1222; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	Cycle(Duty);
	MOV	A,_Duty
	MOV	STK00,A
	MOV	A,(_Duty + 1)
	CALL	_Cycle
;	.line	1223; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	P2 = P1;  // translated_text
	MOV	A,_P1
	MOV	_P2,A
	JMP	_00806_DS_
;	.line	1225; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	}
	RET	
; exit point of _main

;***
;  pBlock Stats: dbName = C
;***
;has an exit
;; Starting pCode block
S_XC8M6600_MAIN__file_init	code
_file_init:	;Function start
; 2 exit points
;	.line	771; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	DI();           // translated_text interrupt
	di	
;	.line	773; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	WDTCON = 0;     // disablewatchdog
	CLR	_WDTCON
;	.line	774; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	MTP_POWER = 1;  // enableMTP translated_text
	BTS	_TBRDHbits,5
;	.line	775; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	VDD_POWER = 1;  // enableVDD translated_text
	BTS	_TBRDHbits,4
;	.line	778; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	PORT5 = 0x00;   // P5 translated_text output translated_text level
	CLR	_PORT5
;	.line	779; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	PORT6 = 0x00;   // P6 translated_text output translated_text level
	CLR	_PORT6
;	.line	782; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	P5CON = 0x10;   // P5 translated_text (bit4=1: P54input, translated_text output)
	MOV	A,@0x10
	MOV	_P5CON,A
;	.line	783; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	P6CON = 0x02;   // P6 translated_text (bit1=1: P61input, translated_text output)
	MOV	A,@0x02
	MOV	_P6CON,A
;	.line	786; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	P5PH = 0x11;    // P5 translated_text pull-up (P50/P54disablepull-up)
	MOV	A,@0x11
	MOV	_P5PH,A
;	.line	787; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	P6PH = 0x02;    // P6 translated_text pull-up (P61disablepull-up)
	MOV	A,@0x02
	MOV	_P6PH,A
;	.line	790; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	P5PD = 0x00;    // P5 translated_text pull-down ( translated_text enable)
	CLR	_P5PD
;	.line	791; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	P6PD = 0x00;    // P6 translated_text pull-down ( translated_text enable)
	CLR	_P6PD
;	.line	794; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	SSIEN = 0;      // disableUART
	BTC	_SSICON0bits,7
;	.line	795; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	}
	RET	
; exit point of _file_init

;***
;  pBlock Stats: dbName = C
;***
;has an exit
;; Starting pCode block
S_XC8M6600_MAIN__file_clrRam	code
_file_clrRam:	;Function start
; 2 exit points
;	.line	756; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	for(RSR = 0x00; RSR < 0xAF; RSR++)
	CLR	_RSR
_00630_DS_:
	MOV	A,@0xaf
	SUB	A,_RSR
	JBTC	STATUS,0
	JMP	_00628_DS_
;	.line	758; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	IAR = 0;  // translated_text write0
	CLR	_IAR
;	.line	756; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	for(RSR = 0x00; RSR < 0xAF; RSR++)
	INC	_RSR
	JMP	_00630_DS_
_00628_DS_:
;	.line	760; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	IAR = 0;      // clear translated_text address
	CLR	_IAR
;	.line	761; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	}
	RET	
; exit point of _file_clrRam

;***
;  pBlock Stats: dbName = C
;***
;has an exit
;; Starting pCode block
S_XC8M6600_MAIN__Adjust	code
_Adjust:	;Function start
; 2 exit points
;	.line	613; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	if(Duty < Pwm)   // translated_text
	MOV	A,(_Pwm + 1)
	SUB	A,(_Duty + 1)
	JBTS	STATUS,2
	JMP	_00501_DS_
	MOV	A,_Pwm
	SUB	A,_Duty
_00501_DS_:
	JBTC	STATUS,0
	JMP	_00488_DS_
;	.line	615; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	if(Duty < 800)
	MOV	A,@0x03
	SUB	A,(_Duty + 1)
	JBTS	STATUS,2
	JMP	_00502_DS_
	MOV	A,@0x20
	SUB	A,_Duty
_00502_DS_:
	JBTC	STATUS,0
	JMP	_00490_DS_
;	.line	616; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	Duty++;  // translated_text duty cycle
	INC	_Duty
	JBTC	STATUS,2
	INC	(_Duty + 1)
	JMP	_00490_DS_
_00488_DS_:
;	.line	620; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	if(Duty > 0)
	MOV	A,_Duty
	OR	A,(_Duty + 1)
	JBTC	STATUS,2
	JMP	_00490_DS_
;	.line	621; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	Duty--;  // translated_text duty cycle
	MOV	A,@0xff
	ADD	_Duty,A
	JBTS	STATUS,0
	DEC	(_Duty + 1)
;	.line	623; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	}
_00490_DS_:
	RET	
; exit point of _Adjust

;***
;  pBlock Stats: dbName = C
;***
;has an exit
;functions called:
;   _Close
;   _Close
;4 compiler assigned registers:
;   r0x1059
;   r0x105A
;   r0x105B
;   r0x105C
;; Starting pCode block
S_XC8M6600_MAIN__Astart	code
_Astart:	;Function start
; 2 exit points
;	.line	576; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	EX0IE = 0;       // disableHall translated_text interrupt
	BTC	_INTE0bits,3
;	.line	577; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	EX0IF = 0;       // clearinterruptflag
	BTC	_INTF0bits,3
;	.line	578; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	Close();         // disable translated_text
	CALL	_Close
;	.line	579; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	P1 = 0;          // translated_text clear
	CLR	_P1
;	.line	582; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	if(My_flag[FR_single] <= 1)
	MOV	A,(_My_flag + 26)
	MOV	r0x1059,A
	MOV	A,(_My_flag + 27)
	MOV	r0x105A,A
;;swapping arguments (AOP_TYPEs 1/2)
	MOV	A,@0x00
	SUB	A,r0x105A
	JBTS	STATUS,2
	JMP	_00477_DS_
	MOV	A,@0x02
	SUB	A,r0x1059
_00477_DS_:
	JBTC	STATUS,0
	JMP	_00454_DS_
;	.line	583; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	Rdout = 0;   // translated_text RDoutput
	BTC	_PORT5bits,0
	JMP	_00455_DS_
_00454_DS_:
;	.line	585; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	Rdout = 1;   // translated_text RDoutput
	BTS	_PORT5bits,0
_00455_DS_:
;	.line	587; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	x1 = 0;
	CLR	_x1
_00460_DS_:
;	.line	589; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	while(x1 < My_flag[Retime])
	MOV	A,(_My_flag + 10)
	MOV	r0x1059,A
	MOV	A,(_My_flag + 11)
	MOV	r0x105A,A
	MOV	A,_x1
	MOV	r0x105B,A
	CLR	r0x105C
	MOV	A,r0x105A
	SUB	A,r0x105C
	JBTS	STATUS,2
	JMP	_00478_DS_
	MOV	A,r0x1059
	SUB	A,r0x105B
_00478_DS_:
	JBTC	STATUS,0
	JMP	_00463_DS_
;	.line	591; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	if(bit_time_10ms)
	JBTS	_flag_mode2,2
	JMP	_00457_DS_
;	.line	593; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	T5++;
	INC	_T5
;	.line	594; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	bit_time_10ms = 0;
	BTC	_flag_mode2,2
_00457_DS_:
;	.line	596; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	CWDT();
	CWDT	
;	.line	597; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	if(Pwm == 0)  // PWM translated_text 0 translated_text ( translated_text )
	MOV	A,_Pwm
	OR	A,(_Pwm + 1)
	JBTS	STATUS,2
	JMP	_00460_DS_
;	.line	600; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	}
_00463_DS_:
;	.line	598; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	break;
	RET	
; exit point of _Astart

;***
;  pBlock Stats: dbName = C
;***
;has an exit
;functions called:
;   _Cycle
;   _Change
;   _Cycle
;   _Change
;1 compiler assigned register :
;   STK00
;; Starting pCode block
S_XC8M6600_MAIN__Normal_Change	code
_Normal_Change:	;Function start
; 2 exit points
;	.line	550; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	if(P5)  // translated_text flag
	JBTS	_flag_mode,4
	JMP	_00448_DS_
;	.line	552; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	Cycle(Duty);        // translated_text PWMduty cycle
	MOV	A,_Duty
	MOV	STK00,A
	MOV	A,(_Duty + 1)
	CALL	_Cycle
;	.line	553; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	if(P3)              // P3=1 translated_text
	JBTS	_flag_mode,2
	JMP	_00448_DS_
;	.line	555; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	P4 = 0;         // clear translated_text flag
	BTC	_flag_mode,3
;	.line	556; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	Change();       // translated_text
	CALL	_Change
;	.line	557; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	P3 = 0;         // clear translated_text flag
	BTC	_flag_mode,2
;	.line	558; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	P5 = 0;         // clear translated_text
	BTC	_flag_mode,4
;	.line	561; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	}
_00448_DS_:
	RET	
; exit point of _Normal_Change

;***
;  pBlock Stats: dbName = C
;***
;has an exit
;functions called:
;   _Cycle
;   _Change
;   _Cycle
;   _Change
;3 compiler assigned registers:
;   r0x1060
;   r0x1061
;   STK00
;; Starting pCode block
S_XC8M6600_MAIN__Adv_Change	code
_Adv_Change:	;Function start
; 2 exit points
;	.line	530; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	if(bit_Adva_phase && (n >= 8) && (P3 == 0) && (Q2 > 0))
	JBTS	_flag_mode1,5
	JMP	_00439_DS_
	MOV	A,@0x08
	SUB	A,_n
	JBTS	STATUS,0
	JMP	_00439_DS_
	JBTC	_flag_mode,2
	JMP	_00439_DS_
	MOV	A,_Q2
	OR	A,(_Q2 + 1)
	JBTC	STATUS,2
	JMP	_00439_DS_
;	.line	532; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	bit_Adva_phase = 0;
	BTC	_flag_mode1,5
;	.line	533; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	P4 = 1;
	BTS	_flag_mode,3
;	.line	534; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	Cycle(Duty >> 1);  // translated_text duty cycle translated_text
	BTC	STATUS,0
	RCA	(_Duty + 1)
	MOV	r0x1060,A
	RCA	_Duty
	MOV	r0x1061,A
	MOV	A,r0x1061
	MOV	STK00,A
	MOV	A,r0x1060
	CALL	_Cycle
;	.line	535; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	Change();
	CALL	_Change
;	.line	536; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	P5 = 0;
	BTC	_flag_mode,4
;	.line	537; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	n = 0;
	CLR	_n
;	.line	539; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	}
_00439_DS_:
	RET	
; exit point of _Adv_Change

;***
;  pBlock Stats: dbName = C
;***
;has an exit
;functions called:
;   _Close
;   _Delay_us
;   _Close
;   _Delay_us
;   _Close
;   _Delay_us
;   _Close
;   _Delay_us
;5 compiler assigned registers:
;   r0x105B
;   r0x105C
;   r0x105D
;   r0x105E
;   r0x105F
;; Starting pCode block
S_XC8M6600_MAIN__Change	code
_Change:	;Function start
; 2 exit points
;	.line	500; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	if(P4 == My_flag[Dir])  // translated_text mode (P4 translated_text )
	CLR	r0x105B
	JBTC	_flag_mode,3
	INC	r0x105B
	MOV	A,(_My_flag + 20)
	MOV	r0x105C,A
	MOV	A,(_My_flag + 21)
	MOV	r0x105D,A
	MOV	A,r0x105B
	MOV	r0x105E,A
	CLR	r0x105F
	MOV	A,r0x105C
	XOR	A,r0x105E
	JBTS	STATUS,2
	JMP	_00424_DS_
	MOV	A,r0x105D
	XOR	A,r0x105F
	JBTS	STATUS,2
	JMP	_00424_DS_
;	.line	502; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	Vhall = Hall ? 0 : 1;  // Hall translated_text
	CLR	r0x105B
	JBTC	_PORT5bits,4
	INC	r0x105B
	MOV	A,r0x105B
	MOV	A,@0x00
	JBTC	STATUS,2
	MOV	A,@0x01
	MOV	r0x105B,A
	MOV	r0x105C,A
;;129	MOV	A,r0x105C
	RCA	r0x105B
	JBTS	STATUS,0
	BTC	_flag_mode,6
	JBTC	STATUS,0
	BTS	_flag_mode,6
	JMP	_00425_DS_
_00424_DS_:
;	.line	506; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	Vhall = Hall ? 1 : 0;  // Hall translated_text
	CLR	r0x105B
	JBTC	_PORT5bits,4
	INC	r0x105B
	MOV	A,r0x105B
	MOV	r0x105C,A
	RCA	r0x105C
	JBTS	STATUS,0
	BTC	_flag_mode,6
	JBTC	STATUS,0
	BTS	_flag_mode,6
_00425_DS_:
;	.line	510; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	if(Vhall)
	JBTS	_flag_mode,6
	JMP	_00427_DS_
;	.line	512; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	Close();           // translated_text disable translated_text
	CALL	_Close
;	.line	513; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	PORT6_0 = 1;       // translated_text 2
	BTS	_PORT6bits,0
;	.line	514; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	Delay_us(Toff);    // translated_text delay
	MOV	A,@0x19
	CALL	_Delay_us
;	.line	515; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	PWM5EN = On;       // enablePWM5 ( translated_text 2)
	BTS	_PWMCON2bits,1
	JMP	_00429_DS_
_00427_DS_:
;	.line	519; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	Close();           // translated_text disable translated_text
	CALL	_Close
;	.line	520; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	PORT5_1 = 1;       // translated_text 1
	BTS	_PORT5bits,1
;	.line	521; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	Delay_us(Toff);    // translated_text delay
	MOV	A,@0x19
	CALL	_Delay_us
;	.line	522; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	PWM5EN = On;       // enablePWM5 ( translated_text 1)
	BTS	_PWMCON2bits,1
;	.line	524; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	}
_00429_DS_:
	RET	
; exit point of _Change

;***
;  pBlock Stats: dbName = C
;***
;has an exit
;functions called:
;   _Delay_us
;   _Delay_us
;; Starting pCode block
S_XC8M6600_MAIN__Close	code
_Close:	;Function start
; 2 exit points
;	.line	481; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	PORT5_1 = 0;           // disable translated_text 1
	BTC	_PORT5bits,1
;	.line	482; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	PORT6_0 = 0;           // disable translated_text 2
	BTC	_PORT6bits,0
;	.line	484; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	PWM5EN = Off;          // disablePWM5
	BTC	_PWMCON2bits,1
;	.line	485; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	Delay_us(Toff);        // translated_text
	MOV	A,@0x19
	CALL	_Delay_us
;	.line	486; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	}
	RET	
; exit point of _Close

;***
;  pBlock Stats: dbName = C
;***
;has an exit
;functions called:
;   _file_adc_start
;   __divuint
;   __mullong
;   __divulong
;   _file_adc_start
;   __divuint
;   __mullong
;   __divulong
;17 compiler assigned registers:
;   r0x1059
;   r0x105A
;   STK02
;   STK01
;   STK00
;   r0x105B
;   r0x105C
;   r0x105D
;   r0x105E
;   r0x105F
;   r0x1060
;   STK06
;   STK05
;   STK04
;   STK03
;   r0x1061
;   r0x1062
;; Starting pCode block
S_XC8M6600_MAIN__Read_pwm	code
_Read_pwm:	;Function start
; 2 exit points
;	.line	423; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	if(My_flag[Pwm_adj])  // translated_text
	MOV	A,(_My_flag + 32)
	MOV	r0x1059,A
	MOV	A,(_My_flag + 33)
	MOV	r0x105A,A
	MOV	A,r0x1059
	OR	A,r0x105A
	JBTC	STATUS,2
	JMP	_00386_DS_
;	.line	425; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	CWDT();
	CWDT	
;	.line	426; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	P6ICIE = 0;
	BTC	_INTE0bits,1
;	.line	427; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	pwm_cap_ticks = 0;
	CLR	_pwm_cap_ticks
	CLR	(_pwm_cap_ticks + 1)
;	.line	428; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	pwm_capture_edges = 0;
	CLR	_pwm_capture_edges
	CLR	(_pwm_capture_edges + 1)
;	.line	429; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	file_adc_start();
	CALL	_file_adc_start
;	.line	430; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	if(bit_adrun_OK)
	JBTS	_flag_mode1,7
	JMP	_00388_DS_
;	.line	432; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	bit_adrun_OK = 0;
	BTC	_flag_mode1,7
;	.line	433; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	Buffer0 += Read_data;
	MOV	A,_Read_data
	ADD	_Buffer0,A
	MOV	A,(_Read_data + 1)
	MOV	A,(_Read_data + 1)
	JBTC	STATUS,0
	IJA	(_Read_data + 1)
	ADD	(_Buffer0 + 1),A
;	.line	434; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	if(++x2 >= 4)
	INC	_x2
	MOV	A,@0x04
	SUB	A,_x2
	JBTS	STATUS,0
	JMP	_00388_DS_
;	.line	436; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	x2 = 0;
	CLR	_x2
;	.line	437; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	Pwm = (unsigned char)(Buffer0 / 20);
	MOV	A,@0x14
	MOV	STK02,A
	MOV	A,@0x00
	MOV	STK01,A
	MOV	A,_Buffer0
	MOV	STK00,A
	MOV	A,(_Buffer0 + 1)
	CALL	__divuint
	MOV	r0x105A,A
	MOV	A,STK00
	MOV	_Pwm,A
	MOV	r0x105B,A
	MOV	r0x1059,A
;;146	MOV	A,r0x1059
;;147	MOV	A,r0x105B
	CLR	(_Pwm + 1)
;	.line	438; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	bit_Read_pwm_OK = 1;
	BTS	_flag_mode2,3
	JMP	_00388_DS_
_00386_DS_:
;	.line	444; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	P6ICIE = 1;
	BTS	_INTE0bits,1
;;swapping arguments (AOP_TYPEs 1/3)
;	.line	445; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	if(pwm_cap_ticks > 20000) pwm_cap_ticks = 0;
	MOV	A,@0x4e
	SUB	A,(_pwm_cap_ticks + 1)
	JBTS	STATUS,2
	JMP	_00414_DS_
	MOV	A,@0x21
	SUB	A,_pwm_cap_ticks
_00414_DS_:
	JBTS	STATUS,0
	JMP	_00379_DS_
	CLR	_pwm_cap_ticks
	CLR	(_pwm_cap_ticks + 1)
_00379_DS_:
;	.line	446; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	CWDT();
	CWDT	
;	.line	447; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	if(bit_cap1_OK)
	JBTS	_flag_mode1,3
	JMP	_00388_DS_
;	.line	450; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	P6ICIE = 0;
	BTC	_INTE0bits,1
;	.line	451; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	bit_cap1_OK = 0;
	BTC	_flag_mode1,3
;	.line	452; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	bit_Read_pwm_OK = 1;
	BTS	_flag_mode2,3
;	.line	454; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	up_ticks = Baffer_Up_duty;
	MOV	A,_Baffer_Up_duty
	MOV	r0x1059,A
	MOV	A,(_Baffer_Up_duty + 1)
	MOV	r0x105C,A
	MOV	r0x105A,A
;	.line	456; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	total_ticks = up_ticks + down_ticks;
	MOV	A,_Baffer_Down_duty
	ADD	A,r0x1059
	MOV	r0x105B,A
;;119	MOV	A,r0x105A
	MOV	A,(_Baffer_Down_duty + 1)
	MOV	A,(_Baffer_Down_duty + 1)
	JBTC	STATUS,0
	IJA	(_Baffer_Down_duty + 1)
	ADD	r0x105C,A
	MOV	A,r0x105B
	MOV	r0x105D,A
	MOV	A,r0x105C
	MOV	r0x105E,A
;	.line	459; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	if(total_ticks)
	MOV	A,r0x105B
	OR	A,r0x105C
	JBTC	STATUS,2
	JMP	_00381_DS_
;;121	MOV	A,r0x1059
;;123	MOV	A,r0x105A
;	.line	460; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	Pwm = (unsigned char)(((unsigned long)up_ticks * 800UL) / total_ticks);
	CLR	r0x105F
	CLR	r0x1060
;;120	MOV	A,r0x105B
	MOV	A,r0x1059
	MOV	r0x105B,A
	MOV	STK06,A
;;122	MOV	A,r0x105C
	MOV	A,r0x105A
	MOV	r0x105C,A
	MOV	STK05,A
	MOV	A,@0x00
	MOV	STK04,A
	MOV	A,@0x00
	MOV	STK03,A
	MOV	A,@0x20
	MOV	STK02,A
	MOV	A,@0x03
	MOV	STK01,A
	MOV	A,@0x00
	MOV	STK00,A
	MOV	A,@0x00
	CALL	__mullong
	MOV	r0x105C,A
	MOV	A,STK00
	MOV	r0x105B,A
	MOV	A,STK01
	MOV	r0x105A,A
	MOV	A,STK02
	MOV	r0x1059,A
;;126	MOV	A,r0x105D
;;128	MOV	A,r0x105E
;;1	CLR	r0x1061
;;1	CLR	r0x1062
;;125	MOV	A,r0x105F
	MOV	A,r0x105D
	MOV	r0x105F,A
	MOV	STK06,A
;;127	MOV	A,r0x1060
	MOV	A,r0x105E
	MOV	r0x1060,A
	MOV	STK05,A
	MOV	A,@0x00
	MOV	STK04,A
	MOV	A,@0x00
	MOV	STK03,A
	MOV	A,r0x1059
	MOV	STK02,A
	MOV	A,r0x105A
	MOV	STK01,A
	MOV	A,r0x105B
	MOV	STK00,A
	MOV	A,r0x105C
	CALL	__divulong
	MOV	r0x105C,A
	MOV	A,STK00
	MOV	r0x105B,A
	MOV	A,STK01
	MOV	r0x105A,A
	MOV	A,STK02
	MOV	_Pwm,A
	MOV	r0x105D,A
	MOV	r0x1059,A
;;118	MOV	A,r0x1059
;;124	MOV	A,r0x105D
	CLR	(_Pwm + 1)
	JMP	_00382_DS_
_00381_DS_:
;	.line	462; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	Pwm = Pwm_In ? 800 : 0;
	JBTS	_PORT6bits,1
	JMP	_00390_DS_
	MOV	A,@0x20
	MOV	r0x1059,A
	MOV	A,@0x03
	MOV	r0x105A,A
	JMP	_00391_DS_
_00390_DS_:
	CLR	r0x1059
	CLR	r0x105A
_00391_DS_:
	MOV	A,r0x1059
	MOV	_Pwm,A
	MOV	A,r0x105A
	MOV	(_Pwm + 1),A
_00382_DS_:
;	.line	465; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	Baffer_Up_duty = Baffer_Down_duty = 0;  // clear
	CLR	_Baffer_Down_duty
	CLR	(_Baffer_Down_duty + 1)
	CLR	_Baffer_Up_duty
	CLR	(_Baffer_Up_duty + 1)
;	.line	466; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	pwm_capture_edges = 0;
	CLR	_pwm_capture_edges
	CLR	(_pwm_capture_edges + 1)
;	.line	467; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	pwm_cap_ticks = 0;
	CLR	_pwm_cap_ticks
	CLR	(_pwm_cap_ticks + 1)
;	.line	470; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	}
_00388_DS_:
	RET	
; exit point of _Read_pwm

;***
;  pBlock Stats: dbName = C
;***
;has an exit
;8 compiler assigned registers:
;   r0x1059
;   STK00
;   r0x105A
;   r0x105B
;   r0x105C
;   r0x105D
;   r0x105E
;   r0x105F
;; Starting pCode block
S_XC8M6600_MAIN__Cycle	code
_Cycle:	;Function start
; 2 exit points
;	.line	413; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	void Cycle(unsigned int x)
	MOV	r0x1059,A
	MOV	A,STK00
	MOV	r0x105A,A
;;swapping arguments (AOP_TYPEs 1/2)
;	.line	415; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	if(x > 800) x = 800;  // duty cycle translated_text
	MOV	A,@0x03
	SUB	A,r0x1059
	JBTS	STATUS,2
	JMP	_00369_DS_
	MOV	A,@0x21
	SUB	A,r0x105A
_00369_DS_:
	JBTS	STATUS,0
	JMP	_00363_DS_
	MOV	A,@0x20
	MOV	r0x105A,A
	MOV	A,@0x03
	MOV	r0x1059,A
_00363_DS_:
;	.line	416; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	TC2PRDTH = ((x & 0x300) >> 4) + ((x & 0x300) >> 8);
	CLR	r0x105B
	MOV	A,@0x03
	AND	A,r0x1059
	MOV	r0x105C,A
	SWAPA	r0x105B
	AND	A,@0x0f
	MOV	r0x105D,A
	SWAPA	r0x105C
	MOV	r0x105E,A
	AND	A,@0xf0
	OR	r0x105D,A
	XOR	r0x105E,A
	MOV	A,r0x105D
	MOV	r0x105F,A
;;154	MOV	A,r0x105C
	MOV	r0x105D,A
	CLR	r0x105E
;;117	MOV	A,r0x105D
;;153	MOV	A,r0x105B
	MOV	A,r0x105C
	MOV	r0x105B,A
	ADD	A,r0x105F
	MOV	_TC2PRDTH,A
;	.line	417; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	PWM4DTL = x & 0xff;
	CLR	r0x1059
;;116	MOV	A,r0x105A
;;115	MOV	A,r0x105B
;;145	MOV	A,r0x105A
	MOV	_PWM4DTL,A
;;144	MOV	A,r0x105B
;	.line	418; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	PWM5DTL = x & 0xff;
	MOV	A,r0x105A
	MOV	r0x105B,A
	MOV	_PWM5DTL,A
;	.line	419; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	}
	RET	
; exit point of _Cycle

;***
;  pBlock Stats: dbName = C
;***
;has an exit
;4 compiler assigned registers:
;   r0x1059
;   STK00
;   r0x105A
;   r0x105B
;; Starting pCode block
S_XC8M6600_MAIN__ADC_Select	code
_ADC_Select:	;Function start
; 2 exit points
;	.line	388; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	void ADC_Select(unsigned char adch, unsigned char adldo)
	MOV	r0x1059,A
	MOV	A,STK00
	MOV	r0x105A,A
;	.line	390; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	ADCON0 &= 0x07;               // clear translated_text
	MOV	A,@0x07
	AND	_ADCON0,A
;	.line	391; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	ADCON0 += (adch << 3);        // translated_text sampling translated_text (bit<7:3>)
	BTC	STATUS,0
	LCA	r0x1059
	MOV	r0x105B,A
	BTC	STATUS,0
	LCR	r0x105B
	BTC	STATUS,0
	LCR	r0x105B
	MOV	A,r0x105B
	ADD	_ADCON0,A
;	.line	393; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	if(adldo > 0)                 // translated_text LDO translated_text
	MOV	A,@0x00
	OR	A,r0x105A
	JBTC	STATUS,2
	JMP	_00355_DS_
;	.line	395; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	ADCGATE = 1;              // enable translated_text LDO
	BTS	_ADCON1bits,3
;	.line	396; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	ADCON1 &= 0xF8;           // clearreference voltage translated_text
	MOV	A,@0xf8
	AND	_ADCON1,A
;	.line	397; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	ADCON1 += (adldo - 1);    // translated_text reference voltage (000=1.2V, 001=2V, 010=3V, 011=4V)
	DEC	r0x105A
	MOV	A,r0x105A
	ADD	_ADCON1,A
	JMP	_00357_DS_
_00355_DS_:
;	.line	401; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	ADCGATE = 0;              // disable translated_text LDO
	BTC	_ADCON1bits,3
;	.line	403; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	}
_00357_DS_:
	RET	
; exit point of _ADC_Select

;***
;  pBlock Stats: dbName = C
;***
;has an exit
;functions called:
;   _file_Timer
;   _file_PWM
;   _file_init
;   _file_UART
;   _file_INT
;   __mulchar
;   _EEPROM_READ_INT
;   _BuildDateYYMM
;   _IsModifyWindowExpired
;   _Write_parameter
;   _UART_SendByte
;   _UART_SendByte
;   _UART_SendByte
;   _UART_SendByte
;   _UART_SendByte
;   _UART_SendByte
;   __mulchar
;   _EEPROM_READ_INT
;   _UART_SendByte
;   _UART_SendByte
;   _UART_SendByte
;   _file_Timer
;   _file_PWM
;   _file_init
;   _file_UART
;   _file_INT
;   __mulchar
;   _EEPROM_READ_INT
;   _BuildDateYYMM
;   _IsModifyWindowExpired
;   _Write_parameter
;   _UART_SendByte
;   _UART_SendByte
;   _UART_SendByte
;   _UART_SendByte
;   _UART_SendByte
;   _UART_SendByte
;   __mulchar
;   _EEPROM_READ_INT
;   _UART_SendByte
;   _UART_SendByte
;   _UART_SendByte
;16 compiler assigned registers:
;   r0x1063
;   r0x1064
;   r0x1065
;   r0x1066
;   r0x1067
;   r0x1068
;   r0x1069
;   r0x106A
;   r0x106B
;   r0x106C
;   r0x106D
;   r0x106E
;   r0x106F
;   STK00
;   STK02
;   STK01
;; Starting pCode block
S_XC8M6600_MAIN__Handshake	code
_Handshake:	;Function start
; 2 exit points
;	.line	250; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	unsigned char  d = 0, s = 0, cmd = 0, addr = 0, index = 0;
	CLR	r0x1063
	CLR	r0x1064
	CLR	r0x1065
	CLR	r0x1066
;	.line	251; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	unsigned int   temp = 0;
	CLR	r0x1067
	CLR	r0x1068
;	.line	252; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	unsigned int   t = 35;
	MOV	A,@0x23
	MOV	r0x1069,A
	CLR	r0x106A
;	.line	257; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	file_Timer();
	CALL	_file_Timer
;	.line	258; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	file_PWM();
	CALL	_file_PWM
;	.line	259; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	file_init();
	CALL	_file_init
;	.line	260; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	file_UART();
	CALL	_file_UART
;	.line	261; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	file_INT();
	CALL	_file_INT
;	.line	262; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	TC3IE = 0;
	BTC	_INTE1bits,3
;	.line	263; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	RX_SPIIE = 1;
	BTS	_INTE1bits,6
;	.line	264; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	EI();
	ei	
_00268_DS_:
;	.line	266; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	while(t)
	MOV	A,r0x1069
	OR	A,r0x106A
	JBTC	STATUS,2
	JMP	_00273_DS_
;	.line	268; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	CWDT();
	CWDT	
;	.line	269; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	if(bit_RX_read)
	JBTS	_flag_mode1,4
	JMP	_00263_DS_
;	.line	271; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	bit_RX_read = 0;
	BTC	_flag_mode1,4
;	.line	272; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	d = SSIBUF;
	MOV	A,_SSIBUF
	MOV	r0x106B,A
;	.line	273; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	t = 35;
	MOV	A,@0x23
	MOV	r0x1069,A
	CLR	r0x106A
;	.line	275; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	if(s == 0)
	MOV	A,@0x00
	OR	A,r0x1063
	JBTS	STATUS,2
	JMP	_00260_DS_
;	.line	277; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	if(d == FRAME_HEAD)
	MOV	A,r0x106B
	XOR	A,@0xaa
	JBTS	STATUS,2
	JMP	_00263_DS_
;	.line	279; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	s = 1;
	MOV	A,@0x01
	MOV	r0x1063,A
;	.line	280; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	index = 0;
	CLR	r0x1066
;	.line	281; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	temp = 0;
	CLR	r0x1067
	CLR	r0x1068
	JMP	_00263_DS_
_00260_DS_:
;	.line	284; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	else if(s == 1)
	MOV	A,r0x1063
	XOR	A,@0x01
	JBTS	STATUS,2
	JMP	_00257_DS_
;	.line	286; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	if(d == CMD_READ || d == CMD_WRITE)
	MOV	A,r0x106B
	XOR	A,@0x01
	JBTS	STATUS,2
	JMP	_00349_DS_
	JMP	_00223_DS_
_00349_DS_:
	MOV	A,r0x106B
	XOR	A,@0x02
	JBTS	STATUS,2
	JMP	_00224_DS_
_00223_DS_:
;	.line	288; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	cmd = d;
	MOV	A,r0x106B
	MOV	r0x1064,A
;	.line	289; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	s = 2;
	MOV	A,@0x02
	MOV	r0x1063,A
	JMP	_00263_DS_
_00224_DS_:
;	.line	293; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	s = 0;
	CLR	r0x1063
	JMP	_00263_DS_
_00257_DS_:
;	.line	296; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	else if(s == 2)
	MOV	A,r0x1063
	XOR	A,@0x02
	JBTS	STATUS,2
	JMP	_00254_DS_
;	.line	298; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	if(d < 6)
	MOV	A,@0x06
	SUB	A,r0x106B
	JBTC	STATUS,0
	JMP	_00228_DS_
;	.line	300; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	addr = d;
	MOV	A,r0x106B
	MOV	r0x1065,A
;	.line	301; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	s = (cmd == CMD_READ) ? 5 : 3;
	MOV	A,r0x1064
	XOR	A,@0x01
	JBTS	STATUS,2
	JMP	_00275_DS_
	MOV	A,@0x05
	MOV	r0x106C,A
	JMP	_00276_DS_
_00275_DS_:
	MOV	A,@0x03
	MOV	r0x106C,A
_00276_DS_:
	MOV	A,r0x106C
	MOV	r0x1063,A
	JMP	_00263_DS_
_00228_DS_:
;	.line	305; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	s = 0;
	CLR	r0x1063
	JMP	_00263_DS_
_00254_DS_:
;	.line	308; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	else if(s == 3)
	MOV	A,r0x1063
	XOR	A,@0x03
	JBTS	STATUS,2
	JMP	_00251_DS_
;	.line	310; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	temp = ((unsigned int)d) << 8;
	MOV	A,r0x106B
	MOV	r0x1068,A
	MOV	r0x106C,A
	CLR	r0x106D
;;143	MOV	A,r0x106C
	CLR	r0x1067
;	.line	311; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	s = 4;
	MOV	A,@0x04
	MOV	r0x1063,A
	JMP	_00263_DS_
_00251_DS_:
;	.line	313; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	else if(s == 4)
	MOV	A,r0x1063
	XOR	A,@0x04
	JBTS	STATUS,2
	JMP	_00248_DS_
;;112	MOV	A,r0x106B
;	.line	315; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	temp += d;
	MOV	r0x106C,A
	CLR	r0x106D
;;109	MOV	A,r0x106C
	MOV	A,@0x00
	MOV	r0x106F,A
;;111	MOV	A,r0x106E
	MOV	A,r0x106B
	MOV	r0x106E,A
	ADD	r0x1067,A
	MOV	A,r0x106F
	MOV	A,r0x106F
	JBTC	STATUS,0
	IJA	r0x106F
	ADD	r0x1068,A
;	.line	316; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	My_flag[index++] = temp;
	MOV	A,r0x1066
	MOV	r0x106C,A
	INC	r0x1066
	MOV	A,@0x02
	MOV	STK00,A
	MOV	A,r0x106C
	CALL	__mulchar
	MOV	r0x106D,A
	CLR	r0x106E
	MOV	A,r0x106D
	ADD	A,@(_My_flag + 0)
	MOV	r0x106C,A
	MOV	A,@(high (_My_flag + 0))
	MOV	r0x106F,A
	MOV	A,@0x00
	MOV	A,@0x00
	JBTC	STATUS,0
	IJA	r0x106E
	ADD	r0x106F,A
	MOV	A,r0x106C
	MOV	RSR,A
	MOV	A,r0x1067
	MOV	IAR,A
	INC	RSR
	MOV	A,r0x1068
	MOV	IAR,A
;	.line	317; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	s = (index >= 20) ? 5 : 3;
	MOV	A,@0x14
	SUB	A,r0x1066
	JBTS	STATUS,0
	JMP	_00277_DS_
	MOV	A,@0x05
	MOV	r0x106C,A
	JMP	_00278_DS_
_00277_DS_:
	MOV	A,@0x03
	MOV	r0x106C,A
_00278_DS_:
	MOV	A,r0x106C
	MOV	r0x1063,A
	JMP	_00263_DS_
_00248_DS_:
;	.line	319; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	else if(s == 5)
	MOV	A,r0x1063
	XOR	A,@0x05
	JBTS	STATUS,2
	JMP	_00263_DS_
;	.line	321; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	if(d == FRAME_TAIL)
	MOV	A,r0x106B
	XOR	A,@0x55
	JBTS	STATUS,2
	JMP	_00244_DS_
;	.line	323; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	if(cmd == CMD_WRITE)
	MOV	A,r0x1064
	XOR	A,@0x02
	JBTS	STATUS,2
	JMP	_00241_DS_
;	.line	325; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	allow_write = 1;
	MOV	A,@0x01
	MOV	r0x106B,A
;	.line	327; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	if(addr == 0)
	MOV	A,@0x00
	OR	A,r0x1065
	JBTS	STATUS,2
	JMP	_00236_DS_
;	.line	329; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	EEPROM_READ_INT(Y_date);
	MOV	A,@0x13
	CALL	_EEPROM_READ_INT
;	.line	330; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	factory_date = Read_data;
	MOV	A,_Read_data
	MOV	r0x106C,A
	MOV	A,(_Read_data + 1)
	MOV	r0x106D,A
;	.line	331; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	if(factory_date == 0 || factory_date == 0xFFFF)
	MOV	A,r0x106C
	OR	A,r0x106D
	JBTC	STATUS,2
	JMP	_00230_DS_
	MOV	A,r0x106C
	XOR	A,@0xff
	JBTS	STATUS,2
	JMP	_00231_DS_
	MOV	A,r0x106D
	XOR	A,@0xff
	JBTS	STATUS,2
	JMP	_00231_DS_
_00230_DS_:
;	.line	332; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	factory_date = BuildDateYYMM();
	CALL	_BuildDateYYMM
	MOV	r0x106D,A
	MOV	A,STK00
	MOV	r0x106C,A
_00231_DS_:
;	.line	334; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	current_date = My_flag[Y_date];
	MOV	A,(_My_flag + 38)
	MOV	r0x106E,A
	MOV	A,(_My_flag + 39)
	MOV	r0x106F,A
;	.line	335; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	if(IsModifyWindowExpired(current_date, factory_date))
	MOV	A,r0x106C
	MOV	STK02,A
	MOV	A,r0x106D
	MOV	STK01,A
	MOV	A,r0x106E
	MOV	STK00,A
	MOV	A,r0x106F
	CALL	_IsModifyWindowExpired
	MOV	r0x106C,A
	MOV	A,@0x00
	OR	A,r0x106C
	JBTC	STATUS,2
	JMP	_00236_DS_
;	.line	336; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	allow_write = 0;
	CLR	r0x106B
_00236_DS_:
;	.line	339; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	if(allow_write)
	MOV	A,@0x00
	OR	A,r0x106B
	JBTC	STATUS,2
	JMP	_00238_DS_
;	.line	341; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	DI();
	di	
;	.line	342; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	Write_parameter(addr);
	MOV	A,r0x1065
	CALL	_Write_parameter
;	.line	343; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	EI();
	ei	
_00238_DS_:
;	.line	346; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	UART_SendByte(RSP_HEAD);
	MOV	A,@0xbb
	CALL	_UART_SendByte
;	.line	347; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	UART_SendByte(cmd);
	MOV	A,r0x1064
	CALL	_UART_SendByte
;	.line	348; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	UART_SendByte(addr);
	MOV	A,r0x1065
	CALL	_UART_SendByte
	JMP	_00242_DS_
_00241_DS_:
;	.line	352; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	UART_SendByte(RSP_HEAD);
	MOV	A,@0xbb
	CALL	_UART_SendByte
;	.line	353; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	UART_SendByte(cmd);
	MOV	A,r0x1064
	CALL	_UART_SendByte
;	.line	354; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	UART_SendByte(addr);
	MOV	A,r0x1065
	CALL	_UART_SendByte
;	.line	356; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	for(index = 0; index < 20; index++)
	MOV	A,@0x14
	MOV	STK00,A
	MOV	A,r0x1065
	CALL	__mulchar
	MOV	r0x106B,A
	CLR	r0x106C
_00271_DS_:
;	.line	358; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	EEPROM_READ_INT((addr * 20) + index);
	MOV	A,r0x106C
	ADD	A,r0x106B
	MOV	r0x106D,A
	MOV	A,r0x106D
	CALL	_EEPROM_READ_INT
;	.line	359; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	UART_SendByte(Read_data >> 8);
	MOV	A,(_Read_data + 1)
	MOV	r0x106D,A
	CLR	r0x106E
;;114	MOV	A,r0x106D
;;113	MOV	A,r0x106F
	MOV	A,r0x106D
	MOV	r0x106F,A
	CALL	_UART_SendByte
;	.line	360; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	UART_SendByte(Read_data & 0xff);
	MOV	A,_Read_data
	MOV	r0x106F,A
	MOV	r0x106D,A
	CLR	r0x106E
;;110	MOV	A,r0x106D
	MOV	A,r0x106F
	CALL	_UART_SendByte
;	.line	356; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	for(index = 0; index < 20; index++)
	INC	r0x106C
	MOV	A,@0x14
	SUB	A,r0x106C
	JBTS	STATUS,0
	JMP	_00271_DS_
_00242_DS_:
;	.line	364; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	UART_SendByte(FRAME_TAIL);
	MOV	A,@0x55
	CALL	_UART_SendByte
;	.line	365; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	return;
	JMP	_00273_DS_
_00244_DS_:
;	.line	367; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	s = 0;
	CLR	r0x1063
_00263_DS_:
;	.line	371; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	if(bit_time_10ms)
	JBTS	_flag_mode2,2
	JMP	_00268_DS_
;	.line	373; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	bit_time_10ms = 0;
	BTC	_flag_mode2,2
;	.line	374; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	if(--t == 0) return;
	MOV	A,@0xff
	ADD	r0x1069,A
	JBTS	STATUS,0
	DEC	r0x106A
	MOV	A,r0x1069
	OR	A,r0x106A
	JBTS	STATUS,2
	JMP	_00268_DS_
;	.line	377; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	}
_00273_DS_:
	RET	
; exit point of _Handshake

;***
;  pBlock Stats: dbName = C
;***
;has an exit
;; Starting pCode block
S_XC8M6600_MAIN__UART_SendByte	code
_UART_SendByte:	;Function start
; 2 exit points
;	.line	225; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	void UART_SendByte(unsigned char dat)
	MOV	_SSIBUF,A
_00214_DS_:
;	.line	228; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	while(!TI)
	JBTC	_SSISR1bits,5
	JMP	_00216_DS_
;	.line	230; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	CWDT();
	CWDT	
	JMP	_00214_DS_
_00216_DS_:
;	.line	232; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	TI = 0;
	BTC	_SSISR1bits,5
;	.line	233; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	}
	RET	
; exit point of _UART_SendByte

;***
;  pBlock Stats: dbName = C
;***
;has an exit
;functions called:
;   _YYMMToMonthIndex
;   _YYMMToMonthIndex
;   _YYMMToMonthIndex
;   _YYMMToMonthIndex
;9 compiler assigned registers:
;   r0x105D
;   STK00
;   r0x105E
;   STK01
;   r0x105F
;   STK02
;   r0x1060
;   r0x1061
;   r0x1062
;; Starting pCode block
S_XC8M6600_MAIN__IsModifyWindowExpired	code
_IsModifyWindowExpired:	;Function start
; 2 exit points
;	.line	209; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	unsigned char IsModifyWindowExpired(unsigned int current_yymm, unsigned int factory_yymm)
	MOV	r0x105D,A
	MOV	A,STK00
	MOV	r0x105E,A
	MOV	A,STK01
	MOV	r0x105F,A
	MOV	A,STK02
	MOV	r0x1060,A
;	.line	215; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	current_idx_u = YYMMToMonthIndex(current_yymm);
	MOV	A,r0x105E
	MOV	STK00,A
	MOV	A,r0x105D
	CALL	_YYMMToMonthIndex
	MOV	r0x105D,A
	MOV	A,STK00
	MOV	r0x105E,A
;	.line	216; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	factory_idx_u = YYMMToMonthIndex(factory_yymm);
	MOV	A,r0x1060
	MOV	STK00,A
	MOV	A,r0x105F
	CALL	_YYMMToMonthIndex
	MOV	r0x105F,A
	MOV	A,STK00
	MOV	r0x1060,A
;	.line	218; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	if(current_idx_u == 0xFFFF || factory_idx_u == 0xFFFF)
	MOV	A,r0x105E
	XOR	A,@0xff
	JBTS	STATUS,2
	JMP	_00208_DS_
	MOV	A,r0x105D
	XOR	A,@0xff
	JBTS	STATUS,2
	JMP	_00208_DS_
	JMP	_00195_DS_
_00208_DS_:
	MOV	A,r0x1060
	XOR	A,@0xff
	JBTS	STATUS,2
	JMP	_00196_DS_
	MOV	A,r0x105F
	XOR	A,@0xff
	JBTS	STATUS,2
	JMP	_00196_DS_
_00195_DS_:
;	.line	219; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	return 0;
	MOV	A,@0x00
	JMP	_00198_DS_
_00196_DS_:
;	.line	221; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	diff = (signed int)current_idx_u - (signed int)factory_idx_u;
	MOV	A,r0x105E
	MOV	r0x1061,A
	MOV	A,r0x105D
	MOV	r0x1062,A
;;106	MOV	A,r0x1060
;;108	MOV	A,r0x105F
;;105	MOV	A,r0x105E
	MOV	A,r0x1060
	MOV	r0x105E,A
	SUB	A,r0x1061
	MOV	r0x1060,A
;;107	MOV	A,r0x105D
	MOV	A,r0x105F
	MOV	r0x105D,A
	JBTS	STATUS,0
	INCA	r0x105D
	SUB	A,r0x1062
	MOV	r0x105F,A
;;swapping arguments (AOP_TYPEs 1/2)
;	.line	223; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	return (diff > 3) ? 1 : 0;
	MOV	A,r0x105F
	ADD	A,@0x80
	ADD	A,@0x80
	JBTS	STATUS,2
	JMP	_00209_DS_
	MOV	A,@0x04
	SUB	A,r0x1060
_00209_DS_:
	JBTS	STATUS,0
	JMP	_00200_DS_
	MOV	A,@0x01
	MOV	r0x105E,A
	JMP	_00201_DS_
_00200_DS_:
	CLR	r0x105E
_00201_DS_:
	MOV	A,r0x105E
;	.line	224; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	}
_00198_DS_:
	RET	
; exit point of _IsModifyWindowExpired

;***
;  pBlock Stats: dbName = C
;***
;has an exit
;functions called:
;   __divuint
;   __moduint
;   __moduint
;   __mulint
;   __divuint
;   __moduint
;   __moduint
;   __mulint
;7 compiler assigned registers:
;   r0x1059
;   STK00
;   r0x105A
;   STK02
;   STK01
;   r0x105B
;   r0x105C
;; Starting pCode block
S_XC8M6600_MAIN__YYMMToMonthIndex	code
_YYMMToMonthIndex:	;Function start
; 2 exit points
;	.line	198; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	unsigned int YYMMToMonthIndex(unsigned int yymm)
	MOV	r0x1059,A
	MOV	A,STK00
	MOV	r0x105A,A
;	.line	200; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	unsigned int yy = (yymm / 100) % 100;
	MOV	A,@0x64
	MOV	STK02,A
	MOV	A,@0x00
	MOV	STK01,A
	MOV	A,r0x105A
	MOV	STK00,A
	MOV	A,r0x1059
	CALL	__divuint
	MOV	r0x105B,A
	MOV	A,STK00
	MOV	r0x105C,A
	MOV	A,@0x64
	MOV	STK02,A
	MOV	A,@0x00
	MOV	STK01,A
	MOV	A,r0x105C
	MOV	STK00,A
	MOV	A,r0x105B
	CALL	__moduint
	MOV	r0x105B,A
	MOV	A,STK00
	MOV	r0x105C,A
;	.line	201; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	unsigned int mm = yymm % 100;
	MOV	A,@0x64
	MOV	STK02,A
	MOV	A,@0x00
	MOV	STK01,A
	MOV	A,r0x105A
	MOV	STK00,A
	MOV	A,r0x1059
	CALL	__moduint
	MOV	r0x1059,A
	MOV	A,STK00
	MOV	r0x105A,A
;	.line	203; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	if(mm < 1 || mm > 12)
	MOV	A,@0x00
	SUB	A,r0x1059
	JBTS	STATUS,2
	JMP	_00189_DS_
	MOV	A,@0x01
	SUB	A,r0x105A
_00189_DS_:
	JBTS	STATUS,0
	JMP	_00181_DS_
;;swapping arguments (AOP_TYPEs 1/2)
	MOV	A,@0x00
	SUB	A,r0x1059
	JBTS	STATUS,2
	JMP	_00190_DS_
	MOV	A,@0x0d
	SUB	A,r0x105A
_00190_DS_:
	JBTS	STATUS,0
	JMP	_00182_DS_
_00181_DS_:
;	.line	204; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	return 0xFFFF;
	MOV	A,@0xff
	MOV	STK00,A
	MOV	A,@0xff
	JMP	_00184_DS_
_00182_DS_:
;	.line	206; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	return (unsigned int)(yy * 12 + (mm - 1));
	MOV	A,r0x105C
	MOV	STK02,A
	MOV	A,r0x105B
	MOV	STK01,A
	MOV	A,@0x0c
	MOV	STK00,A
	MOV	A,@0x00
	CALL	__mulint
	MOV	r0x105B,A
	MOV	A,STK00
	MOV	r0x105C,A
	MOV	A,@0xff
	ADD	r0x105A,A
	JBTS	STATUS,0
	DEC	r0x1059
	MOV	A,r0x105A
	ADD	r0x105C,A
	MOV	A,r0x1059
	MOV	A,r0x1059
	JBTC	STATUS,0
	IJA	r0x1059
	ADD	r0x105B,A
	MOV	A,r0x105C
	MOV	STK00,A
	MOV	A,r0x105B
;	.line	207; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	}
_00184_DS_:
	RET	
; exit point of _YYMMToMonthIndex

;***
;  pBlock Stats: dbName = C
;***
;has an exit
;functions called:
;   (___str_0 + 1)
;   (___str_0 + 2)
;   (___str_0 + 3)
;   (___str_0 + 3)
;   (___str_0 + 2)
;   (___str_0 + 10)
;   __mulint
;   (___str_0 + 11)
;   __mulint
;   (___str_0 + 1)
;   (___str_0 + 2)
;   (___str_0 + 3)
;   (___str_0 + 3)
;   (___str_0 + 2)
;   (___str_0 + 10)
;   __mulint
;   (___str_0 + 11)
;   __mulint
;10 compiler assigned registers:
;   r0x1059
;   r0x105A
;   r0x105B
;   r0x105C
;   r0x105D
;   STK02
;   STK01
;   STK00
;   r0x105E
;   r0x105F
;; Starting pCode block
S_XC8M6600_MAIN__BuildDateYYMM	code
_BuildDateYYMM:	;Function start
; 2 exit points
;	.line	171; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	unsigned char m = 1;
	MOV	A,@0x01
	MOV	r0x1059,A
;	.line	173; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	if(__DATE__[0] == 'J')
	CALL	(___str_0 + 1)
	MOV	r0x105A,A
	MOV	A,r0x105A
	XOR	A,@0x4a
	JBTS	STATUS,2
	JMP	_00175_DS_
;	.line	175; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	if(__DATE__[1] == 'a') m = 1;      // Jan
	CALL	(___str_0 + 2)
	MOV	r0x105B,A
	MOV	A,r0x105B
	XOR	A,@0x61
	JBTS	STATUS,2
	JMP	_00146_DS_
	MOV	A,@0x01
	MOV	r0x1059,A
	JMP	_00176_DS_
_00146_DS_:
;	.line	176; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	else if(__DATE__[2] == 'n') m = 6; // Jun
	CALL	(___str_0 + 3)
	MOV	r0x105B,A
	MOV	A,r0x105B
	XOR	A,@0x6e
	JBTS	STATUS,2
	JMP	_00143_DS_
	MOV	A,@0x06
	MOV	r0x1059,A
	JMP	_00176_DS_
_00143_DS_:
;	.line	177; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	else m = 7;                        // Jul
	MOV	A,@0x07
	MOV	r0x1059,A
	JMP	_00176_DS_
_00175_DS_:
;	.line	179; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	else if(__DATE__[0] == 'F') m = 2;
	MOV	A,r0x105A
	XOR	A,@0x46
	JBTS	STATUS,2
	JMP	_00172_DS_
	MOV	A,@0x02
	MOV	r0x1059,A
	JMP	_00176_DS_
_00172_DS_:
;	.line	180; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	else if(__DATE__[0] == 'M')
	MOV	A,r0x105A
	XOR	A,@0x4d
	JBTS	STATUS,2
	JMP	_00169_DS_
;	.line	182; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	if(__DATE__[2] == 'r') m = 3;      // Mar
	CALL	(___str_0 + 3)
	MOV	r0x105B,A
	MOV	A,r0x105B
	XOR	A,@0x72
	JBTS	STATUS,2
	JMP	_00149_DS_
	MOV	A,@0x03
	MOV	r0x1059,A
	JMP	_00176_DS_
_00149_DS_:
;	.line	183; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	else m = 5;                        // May
	MOV	A,@0x05
	MOV	r0x1059,A
	JMP	_00176_DS_
_00169_DS_:
;	.line	185; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	else if(__DATE__[0] == 'A')
	MOV	A,r0x105A
	XOR	A,@0x41
	JBTS	STATUS,2
	JMP	_00166_DS_
;	.line	187; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	if(__DATE__[1] == 'p') m = 4;      // Apr
	CALL	(___str_0 + 2)
	MOV	r0x105B,A
	MOV	A,r0x105B
	XOR	A,@0x70
	JBTS	STATUS,2
	JMP	_00152_DS_
	MOV	A,@0x04
	MOV	r0x1059,A
	JMP	_00176_DS_
_00152_DS_:
;	.line	188; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	else m = 8;                        // Aug
	MOV	A,@0x08
	MOV	r0x1059,A
	JMP	_00176_DS_
_00166_DS_:
;	.line	190; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	else if(__DATE__[0] == 'S') m = 9;
	MOV	A,r0x105A
	XOR	A,@0x53
	JBTS	STATUS,2
	JMP	_00163_DS_
	MOV	A,@0x09
	MOV	r0x1059,A
	JMP	_00176_DS_
_00163_DS_:
;	.line	191; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	else if(__DATE__[0] == 'O') m = 10;
	MOV	A,r0x105A
	XOR	A,@0x4f
	JBTS	STATUS,2
	JMP	_00160_DS_
	MOV	A,@0x0a
	MOV	r0x1059,A
	JMP	_00176_DS_
_00160_DS_:
;	.line	192; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	else if(__DATE__[0] == 'N') m = 11;
	MOV	A,r0x105A
	XOR	A,@0x4e
	JBTS	STATUS,2
	JMP	_00157_DS_
	MOV	A,@0x0b
	MOV	r0x1059,A
	JMP	_00176_DS_
_00157_DS_:
;	.line	193; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	else if(__DATE__[0] == 'D') m = 12;
	MOV	A,r0x105A
	XOR	A,@0x44
	JBTS	STATUS,2
	JMP	_00176_DS_
	MOV	A,@0x0c
	MOV	r0x1059,A
_00176_DS_:
;	.line	195; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	return (unsigned int)(((__DATE__[9] - '0') * 10 + (__DATE__[10] - '0')) * 100 + m);
	CALL	(___str_0 + 10)
	MOV	r0x105B,A
	MOV	r0x105A,A
;;140	MOV	A,r0x105A
	CLR	r0x105C
	JBTC	r0x105B,7
	DEC	r0x105C
	MOV	A,@0xd0
	ADD	A,r0x105B
	MOV	r0x105A,A
	MOV	A,r0x105C
	JBTC	STATUS,0
	IJA	r0x105C
	ADD	A,@0xff
	MOV	r0x105D,A
	MOV	A,r0x105A
	MOV	STK02,A
	MOV	A,r0x105D
	MOV	STK01,A
	MOV	A,@0x0a
	MOV	STK00,A
	MOV	A,@0x00
	CALL	__mulint
	MOV	r0x105B,A
	MOV	A,STK00
	MOV	r0x105A,A
	CALL	(___str_0 + 11)
	MOV	r0x105D,A
	MOV	r0x105C,A
;;142	MOV	A,r0x105C
	CLR	r0x105E
	JBTC	r0x105D,7
	DEC	r0x105E
	MOV	A,@0xd0
	ADD	A,r0x105D
	MOV	r0x105C,A
	MOV	A,r0x105E
	JBTC	STATUS,0
	IJA	r0x105E
	ADD	A,@0xff
	MOV	r0x105F,A
	MOV	A,r0x105C
	ADD	r0x105A,A
	MOV	A,r0x105F
	MOV	A,r0x105F
	JBTC	STATUS,0
	IJA	r0x105F
	ADD	r0x105B,A
	MOV	A,r0x105A
	MOV	STK02,A
	MOV	A,r0x105B
	MOV	STK01,A
	MOV	A,@0x64
	MOV	STK00,A
	MOV	A,@0x00
	CALL	__mulint
	MOV	r0x105E,A
	MOV	r0x105B,A
	MOV	A,STK00
	MOV	r0x105A,A
;;104	MOV	A,r0x1059
	CLR	r0x105D
;;103	MOV	A,r0x105C
	MOV	A,r0x1059
	MOV	r0x105C,A
	ADD	A,r0x105A
	MOV	r0x1059,A
;;141	MOV	A,r0x105B
	MOV	A,@0x00
	MOV	A,@0x00
	JBTC	STATUS,0
	IJA	r0x105D
	ADD	r0x105E,A
;;100	MOV	A,r0x1059
;;102	MOV	A,r0x105E
;;99	MOV	A,r0x105A
	MOV	A,r0x1059
	MOV	r0x105A,A
	MOV	STK00,A
;;101	MOV	A,r0x105B
	MOV	A,r0x105E
	MOV	r0x105B,A
;	.line	196; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	}
	RET	
; exit point of _BuildDateYYMM

;***
;  pBlock Stats: dbName = C
;***
;has an exit
;functions called:
;   _EEPROM_READ_INT
;   __mulchar
;   _EEPROM_READ_INT
;   __mulchar
;3 compiler assigned registers:
;   STK00
;   r0x1059
;   r0x105A
;; Starting pCode block
S_XC8M6600_MAIN__Read_parameter	code
_Read_parameter:	;Function start
; 2 exit points
;	.line	161; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	for(n = 0; n < 20; n++)  // translated_text read20 translated_text parameters
	CLR	_n
_00135_DS_:
	MOV	A,@0x14
	SUB	A,_n
	JBTC	STATUS,0
	JMP	_00137_DS_
;	.line	163; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	EEPROM_READ_INT(n);      // translated_text EEPROMread16 translated_text data
	MOV	A,_n
	CALL	_EEPROM_READ_INT
;	.line	164; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	My_flag[n] = Read_data;  // translated_text My_flagarray
	MOV	A,@0x02
	MOV	STK00,A
	MOV	A,_n
	CALL	__mulchar
	MOV	r0x1059,A
	CLR	r0x105A
	MOV	A,r0x1059
	ADD	A,@(_My_flag + 0)
	MOV	r0x1059,A
	MOV	A,@0x00
	JBTC	STATUS,0
	IJA	r0x105A
	ADD	A,@(high (_My_flag + 0))
	MOV	r0x105A,A
	MOV	A,r0x1059
	MOV	RSR,A
	MOV	A,_Read_data
	MOV	IAR,A
	INC	RSR
	MOV	A,(_Read_data + 1)
	MOV	IAR,A
;	.line	161; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	for(n = 0; n < 20; n++)  // translated_text read20 translated_text parameters
	INC	_n
	JMP	_00135_DS_
;	.line	166; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	}
_00137_DS_:
	RET	
; exit point of _Read_parameter

;***
;  pBlock Stats: dbName = C
;***
;has an exit
;functions called:
;   __mulchar
;   __mulchar
;   _EEPROM_WRITE_INT
;   __mulchar
;   __mulchar
;   _EEPROM_WRITE_INT
;7 compiler assigned registers:
;   r0x1059
;   STK00
;   r0x105A
;   r0x105B
;   r0x105C
;   r0x105D
;   STK01
;; Starting pCode block
S_XC8M6600_MAIN__Write_parameter	code
_Write_parameter:	;Function start
; 2 exit points
;	.line	142; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	void Write_parameter(unsigned char x)
	MOV	r0x1059,A
;	.line	145; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	a = x * 20;              // translated_text EEPROM translated_text address translated_text
	MOV	A,@0x14
	MOV	STK00,A
	MOV	A,r0x1059
	CALL	__mulchar
	MOV	r0x105A,A
;	.line	146; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	for(n = 0; n < 20; n++)  // translated_text write20 translated_text parameters
	CLR	_n
_00126_DS_:
	MOV	A,@0x14
	SUB	A,_n
	JBTC	STATUS,0
	JMP	_00128_DS_
;	.line	148; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	EEPROM_WRITE_INT(My_flag[n], (a + n));  // write translated_text 16 translated_text data
	MOV	A,@0x02
	MOV	STK00,A
	MOV	A,_n
	CALL	__mulchar
	MOV	r0x1059,A
	CLR	r0x105B
	MOV	A,r0x1059
	ADD	A,@(_My_flag + 0)
	MOV	r0x1059,A
	MOV	A,@0x00
	JBTC	STATUS,0
	IJA	r0x105B
	ADD	A,@(high (_My_flag + 0))
	MOV	r0x105B,A
	MOV	A,r0x1059
	MOV	RSR,A
	MOV	A,IAR
	MOV	r0x105C,A
	INC	RSR
	MOV	A,IAR
	MOV	r0x105D,A
	MOV	A,_n
	ADD	A,r0x105A
	MOV	r0x1059,A
	MOV	A,r0x1059
	MOV	STK01,A
	MOV	A,r0x105C
	MOV	STK00,A
	MOV	A,r0x105D
	CALL	_EEPROM_WRITE_INT
;	.line	146; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	for(n = 0; n < 20; n++)  // translated_text write20 translated_text parameters
	INC	_n
	JMP	_00126_DS_
;	.line	150; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	}
_00128_DS_:
	RET	
; exit point of _Write_parameter

;***
;  pBlock Stats: dbName = C
;***
;has an exit
;1 compiler assigned register :
;   r0x1077
;; Starting pCode block
S_XC8M6600_MAIN__Delay_ms	code
_Delay_ms:	;Function start
; 2 exit points
;	.line	122; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	void Delay_ms(unsigned char Time)
	MOV	r0x1077,A
_00116_DS_:
;	.line	124; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	while(Time)
	MOV	A,@0x00
	OR	A,r0x1077
	JBTC	STATUS,2
	JMP	_00119_DS_
;	.line	126; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	if(bit_time_1ms)    // detect1ms translated_text flag
	JBTS	_flag_mode2,1
	JMP	_00116_DS_
;	.line	128; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	CWDT();         // translated_text watchdog
	CWDT	
;	.line	129; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	bit_time_1ms = 0; // clearflag
	BTC	_flag_mode2,1
;	.line	130; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	Time--;         // delay translated_text
	DEC	r0x1077
	JMP	_00116_DS_
;	.line	133; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	}
_00119_DS_:
	RET	
; exit point of _Delay_ms

;***
;  pBlock Stats: dbName = C
;***
;has an exit
;2 compiler assigned registers:
;   r0x1059
;   r0x105A
;; Starting pCode block
S_XC8M6600_MAIN__Delay_us	code
_Delay_us:	;Function start
; 2 exit points
;	.line	105; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	void Delay_us(unsigned char Time)
	MOV	r0x1059,A
;	.line	108; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	for(a = 0; a < Time; a++)
	CLR	r0x105A
_00107_DS_:
	MOV	A,r0x1059
	SUB	A,r0x105A
	JBTC	STATUS,0
	JMP	_00109_DS_
;	.line	110; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	NOP(); NOP(); NOP(); NOP(); NOP();
	nop	
	nop	
	nop	
	nop	
	nop	
;	.line	111; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	NOP(); NOP(); NOP(); NOP(); NOP();
	nop	
	nop	
	nop	
	nop	
	nop	
;	.line	108; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	for(a = 0; a < Time; a++)
	INC	r0x105A
	JMP	_00107_DS_
;	.line	113; E:\CODEX_AI\AI\Œ˘Ω‹Œ¢\¡Ë¥¥‘∆\LCY-XJ002-M6600\XC8M6600_LCY001\XC8M6600_MAIN.C	}
_00109_DS_:
	RET	
; exit point of _Delay_us


;	code size estimation:
;	 2639+    0 =  2639 instructions ( 5278 byte)

	end
