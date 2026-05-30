;--------------------------------------------------------
; File Created by SLCC : free open source ANSI-C Compiler
; Version 3.6.0 #Sep 28 2025 (MSVC)
;--------------------------------------------------------
; SL port for the RISC core
;--------------------------------------------------------
;	.file	"D:\Îù½ÜÎ¢\XC8M6600_DEMO-V1.0\XC8M6600_DEMO\XC8M6600_DEMO-C\4_XC8M6600_EEPROM\XC8M6600_MAIN.C"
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
	extern	_EEPROM_WRITE_BYTE
	extern	_EEPROM_READ_BYTE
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
	extern	_E2PDAT_READH
	extern	_E2PDAT_READL
	extern	_flag_mode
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
;--------------------------------------------------------
; global declarations
;--------------------------------------------------------
	global	_file_init
	global	_file_clrRam
	global	_int_isr
	global	_main
	global	_E2PDAT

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
_E2PDAT	res	2

;--------------------------------------------------------
; absolute symbol definitions
;--------------------------------------------------------
;--------------------------------------------------------
; compiler-defined variables
;--------------------------------------------------------
UDL_XC8M6600_MAIN_0	udata
r0x1009	res	1
r0x1005	res	1
r0x1006	res	1
r0x1008	res	1
;--------------------------------------------------------
; initialized data
;--------------------------------------------------------

;@Allocation info for local variables in function 'int_isr'
;@int_isr file_clrRam               Allocated to registers ;size:2
;@int_isr file_init                 Allocated to registers ;size:2
;@int_isr file_project_init         Allocated to registers ;size:2
;@int_isr file_PWM                  Allocated to registers ;size:2
;@int_isr file_Timer                Allocated to registers ;size:2
;@int_isr file_scanKey              Allocated to registers ;size:2
;@int_isr file_keyDeal              Allocated to registers ;size:2
;@int_isr file_SLEEP                Allocated to registers ;size:2
;@int_isr file_CAP                  Allocated to registers ;size:2
;@int_isr file_CAP_lvbo             Allocated to registers ;size:2
;@int_isr file_UART                 Allocated to registers ;size:2
;@int_isr file_UART_DATE            Allocated to registers ;size:2
;@int_isr file_UART_TXD             Allocated to registers ;size:2
;@int_isr file_adcSet               Allocated to registers ;size:2
;@int_isr file_adc_start            Allocated to registers ;size:2
;@int_isr file_INT                  Allocated to registers ;size:2
;@int_isr file_IDLEWake_slep        Allocated to registers ;size:2
;@int_isr file_CMP                  Allocated to registers ;size:2
;@int_isr file_LED                  Allocated to registers ;size:2
;@int_isr file_RTC                  Allocated to registers ;size:2
;@int_isr file_LCD                  Allocated to registers ;size:2
;@int_isr file_display              Allocated to registers ;size:2
;@int_isr file_led_out              Allocated to registers ;size:2
;@int_isr EEPROM_WRITE_BYTE         Allocated to registers ;size:2
;@int_isr EEPROM_READ_BYTE          Allocated to registers ;size:2
;@int_isr file_clr_allseg           Allocated to registers ;size:2
;@int_isr delayMs                   Allocated to registers ;size:2
;@int_isr int_isr                   Allocated to registers ;size:2
;@int_isr RSRbits                   Allocated to registers ;size:1
;@int_isr PCHbits                   Allocated to registers ;size:1
;@int_isr PCLbits                   Allocated to registers ;size:1
;@int_isr STATUSbits                Allocated to registers ;size:1
;@int_isr TBRDHbits                 Allocated to registers ;size:1
;@int_isr TBRDLbits                 Allocated to registers ;size:1
;@int_isr CPUCONbits                Allocated to registers ;size:1
;@int_isr IHRCCALbits               Allocated to registers ;size:1
;@int_isr PORT5bits                 Allocated to registers ;size:1
;@int_isr PORT6bits                 Allocated to registers ;size:1
;@int_isr PORT7bits                 Allocated to registers ;size:1
;@int_isr P5CONbits                 Allocated to registers ;size:1
;@int_isr P6CONbits                 Allocated to registers ;size:1
;@int_isr P7CONbits                 Allocated to registers ;size:1
;@int_isr P5PHbits                  Allocated to registers ;size:1
;@int_isr P6PHbits                  Allocated to registers ;size:1
;@int_isr P7PHbits                  Allocated to registers ;size:1
;@int_isr P5PDbits                  Allocated to registers ;size:1
;@int_isr P6PDbits                  Allocated to registers ;size:1
;@int_isr P7PDbits                  Allocated to registers ;size:1
;@int_isr P5IWEbits                 Allocated to registers ;size:1
;@int_isr P6IWEbits                 Allocated to registers ;size:1
;@int_isr P7IWEbits                 Allocated to registers ;size:1
;@int_isr P5AEbits                  Allocated to registers ;size:1
;@int_isr P6AEbits                  Allocated to registers ;size:1
;@int_isr P7AEbits                  Allocated to registers ;size:1
;@int_isr ADATHbits                 Allocated to registers ;size:1
;@int_isr ADATLbits                 Allocated to registers ;size:1
;@int_isr DACONbits                 Allocated to registers ;size:1
;@int_isr ADCON0bits                Allocated to registers ;size:1
;@int_isr ADCON1bits                Allocated to registers ;size:1
;@int_isr VREFCALbits               Allocated to registers ;size:1
;@int_isr TPREbits                  Allocated to registers ;size:1
;@int_isr EXINTCONbits              Allocated to registers ;size:1
;@int_isr WDTCONbits                Allocated to registers ;size:1
;@int_isr TC1CONbits                Allocated to registers ;size:1
;@int_isr TC1PRDLbits               Allocated to registers ;size:1
;@int_isr PWM1DTLbits               Allocated to registers ;size:1
;@int_isr PWM2DTLbits               Allocated to registers ;size:1
;@int_isr PWM3DTLbits               Allocated to registers ;size:1
;@int_isr TC1PRDTHbits              Allocated to registers ;size:1
;@int_isr PWM21DTHbits              Allocated to registers ;size:1
;@int_isr PWMCON1bits               Allocated to registers ;size:1
;@int_isr TC2CONbits                Allocated to registers ;size:1
;@int_isr TC2PRDLbits               Allocated to registers ;size:1
;@int_isr PWM4DTLbits               Allocated to registers ;size:1
;@int_isr PWM5DTLbits               Allocated to registers ;size:1
;@int_isr PWM6DTLbits               Allocated to registers ;size:1
;@int_isr TC2PRDTHbits              Allocated to registers ;size:1
;@int_isr PWM54DTHbits              Allocated to registers ;size:1
;@int_isr PWMCON2bits               Allocated to registers ;size:1
;@int_isr TC0CONbits                Allocated to registers ;size:1
;@int_isr TC0Cbits                  Allocated to registers ;size:1
;@int_isr PWM7DTLbits               Allocated to registers ;size:1
;@int_isr PWM7CONbits               Allocated to registers ;size:1
;@int_isr TC3CONbits                Allocated to registers ;size:1
;@int_isr TC3CLbits                 Allocated to registers ;size:1
;@int_isr TC3CHbits                 Allocated to registers ;size:1
;@int_isr INTE0bits                 Allocated to registers ;size:1
;@int_isr INTE1bits                 Allocated to registers ;size:1
;@int_isr INTF0bits                 Allocated to registers ;size:1
;@int_isr INTF1bits                 Allocated to registers ;size:1
;@int_isr E2PCONbits                Allocated to registers ;size:1
;@int_isr E2PDATLbits               Allocated to registers ;size:1
;@int_isr E2PDATHbits               Allocated to registers ;size:1
;@int_isr SSICON0bits               Allocated to registers ;size:1
;@int_isr SSICON1bits               Allocated to registers ;size:1
;@int_isr I2CADDRbits               Allocated to registers ;size:1
;@int_isr SSIBUFbits                Allocated to registers ;size:1
;@int_isr SSISR0bits                Allocated to registers ;size:1
;@int_isr SSISR1bits                Allocated to registers ;size:1
;@int_isr CMPCON0bits               Allocated to registers ;size:1
;@int_isr CMPCON1bits               Allocated to registers ;size:1
;@int_isr LEDRAM0bits               Allocated to registers ;size:1
;@int_isr LEDRAM1bits               Allocated to registers ;size:1
;@int_isr LEDRAM2bits               Allocated to registers ;size:1
;@int_isr LEDRAM3bits               Allocated to registers ;size:1
;@int_isr LEDRAM4bits               Allocated to registers ;size:1
;@int_isr LEDRAM5bits               Allocated to registers ;size:1
;@int_isr LEDRAM6bits               Allocated to registers ;size:1
;@int_isr LEDRAM7bits               Allocated to registers ;size:1
;@int_isr LEDCONbits                Allocated to registers ;size:1
;@int_isr LEDDTbits                 Allocated to registers ;size:1
;@int_isr IARbits                   Allocated to registers ;size:1
;@int_isr E2PDAT_READH              Allocated to registers ;size:1
;@int_isr E2PDAT_READL              Allocated to registers ;size:1
;@int_isr flag_mode                 Allocated to registers ;size:1
;@int_isr flag_key                  Allocated to registers ;size:1
;@int_isr E2PDAT                    Allocated to registers ;size:2
;@int_isr RSR                       Allocated to registers ;size:1
;@int_isr PCH                       Allocated to registers ;size:1
;@int_isr PCL                       Allocated to registers ;size:1
;@int_isr STATUS                    Allocated to registers ;size:1
;@int_isr TBRDH                     Allocated to registers ;size:1
;@int_isr TBRDL                     Allocated to registers ;size:1
;@int_isr CPUCON                    Allocated to registers ;size:1
;@int_isr IHRCCAL                   Allocated to registers ;size:1
;@int_isr PORT5                     Allocated to registers ;size:1
;@int_isr PORT6                     Allocated to registers ;size:1
;@int_isr PORT7                     Allocated to registers ;size:1
;@int_isr P5CON                     Allocated to registers ;size:1
;@int_isr P6CON                     Allocated to registers ;size:1
;@int_isr P7CON                     Allocated to registers ;size:1
;@int_isr P5PH                      Allocated to registers ;size:1
;@int_isr P6PH                      Allocated to registers ;size:1
;@int_isr P7PH                      Allocated to registers ;size:1
;@int_isr P5PD                      Allocated to registers ;size:1
;@int_isr P6PD                      Allocated to registers ;size:1
;@int_isr P7PD                      Allocated to registers ;size:1
;@int_isr P5IWE                     Allocated to registers ;size:1
;@int_isr P6IWE                     Allocated to registers ;size:1
;@int_isr P7IWE                     Allocated to registers ;size:1
;@int_isr P5AE                      Allocated to registers ;size:1
;@int_isr P6AE                      Allocated to registers ;size:1
;@int_isr P7AE                      Allocated to registers ;size:1
;@int_isr ADATH                     Allocated to registers ;size:1
;@int_isr ADATL                     Allocated to registers ;size:1
;@int_isr DACON                     Allocated to registers ;size:1
;@int_isr ADCON0                    Allocated to registers ;size:1
;@int_isr ADCON1                    Allocated to registers ;size:1
;@int_isr VREFCAL                   Allocated to registers ;size:1
;@int_isr TPRE                      Allocated to registers ;size:1
;@int_isr EXINTCON                  Allocated to registers ;size:1
;@int_isr WDTCON                    Allocated to registers ;size:1
;@int_isr TC1CON                    Allocated to registers ;size:1
;@int_isr TC1PRDL                   Allocated to registers ;size:1
;@int_isr PWM1DTL                   Allocated to registers ;size:1
;@int_isr PWM2DTL                   Allocated to registers ;size:1
;@int_isr PWM3DTL                   Allocated to registers ;size:1
;@int_isr TC1PRDTH                  Allocated to registers ;size:1
;@int_isr PWM21DTH                  Allocated to registers ;size:1
;@int_isr PWMCON1                   Allocated to registers ;size:1
;@int_isr TC2CON                    Allocated to registers ;size:1
;@int_isr TC2PRDL                   Allocated to registers ;size:1
;@int_isr PWM4DTL                   Allocated to registers ;size:1
;@int_isr PWM5DTL                   Allocated to registers ;size:1
;@int_isr PWM6DTL                   Allocated to registers ;size:1
;@int_isr TC2PRDTH                  Allocated to registers ;size:1
;@int_isr PWM54DTH                  Allocated to registers ;size:1
;@int_isr PWMCON2                   Allocated to registers ;size:1
;@int_isr TC0CON                    Allocated to registers ;size:1
;@int_isr TC0C                      Allocated to registers ;size:1
;@int_isr PWM7DTL                   Allocated to registers ;size:1
;@int_isr PWM7CON                   Allocated to registers ;size:1
;@int_isr TC3CON                    Allocated to registers ;size:1
;@int_isr TC3CL                     Allocated to registers ;size:1
;@int_isr TC3CH                     Allocated to registers ;size:1
;@int_isr INTE0                     Allocated to registers ;size:1
;@int_isr INTE1                     Allocated to registers ;size:1
;@int_isr INTF0                     Allocated to registers ;size:1
;@int_isr INTF1                     Allocated to registers ;size:1
;@int_isr E2PCON                    Allocated to registers ;size:1
;@int_isr E2PDATL                   Allocated to registers ;size:1
;@int_isr E2PDATH                   Allocated to registers ;size:1
;@int_isr SSICON0                   Allocated to registers ;size:1
;@int_isr SSICON1                   Allocated to registers ;size:1
;@int_isr I2CADDR                   Allocated to registers ;size:1
;@int_isr SSIBUF                    Allocated to registers ;size:1
;@int_isr SSISR0                    Allocated to registers ;size:1
;@int_isr SSISR1                    Allocated to registers ;size:1
;@int_isr CMPCON0                   Allocated to registers ;size:1
;@int_isr CMPCON1                   Allocated to registers ;size:1
;@int_isr LEDRAM0                   Allocated to registers ;size:1
;@int_isr LEDRAM1                   Allocated to registers ;size:1
;@int_isr LEDRAM2                   Allocated to registers ;size:1
;@int_isr LEDRAM3                   Allocated to registers ;size:1
;@int_isr LEDRAM4                   Allocated to registers ;size:1
;@int_isr LEDRAM5                   Allocated to registers ;size:1
;@int_isr LEDRAM6                   Allocated to registers ;size:1
;@int_isr LEDRAM7                   Allocated to registers ;size:1
;@int_isr LEDCON                    Allocated to registers ;size:1
;@int_isr LEDDT                     Allocated to registers ;size:1
;@int_isr IAR                       Allocated to registers ;size:1
;@end Allocation info for local variables in function 'int_isr';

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
;2 compiler assigned registers:
;   r0x1009
;   r0x100A
;; Starting pCode block
_int_isr:	;Function start
; 0 exit points
;	.line	27; D:\Îù½ÜÎ¢\XC8M6600_DEMO-V1.0\XC8M6600_DEMO\XC8M6600_DEMO-C\4_XC8M6600_EEPROM\XC8M6600_MAIN.C	__asm__("org 0x08");	//ÖÐ¶ÏÈë¿ÚµØÖ·
	org	0x08
;	.line	29; D:\Îù½ÜÎ¢\XC8M6600_DEMO-V1.0\XC8M6600_DEMO\XC8M6600_DEMO-C\4_XC8M6600_EEPROM\XC8M6600_MAIN.C	if(TC0IF)				//bit0:TC0IFÇå0
	JBTS	_INTF1bits,0
	JMP	END_OF_INTERRUPT
;	.line	31; D:\Îù½ÜÎ¢\XC8M6600_DEMO-V1.0\XC8M6600_DEMO\XC8M6600_DEMO-C\4_XC8M6600_EEPROM\XC8M6600_MAIN.C	INTF1 = 0xfe;
	MOV	A,@0xfe
	MOV	_INTF1,A
;	.line	32; D:\Îù½ÜÎ¢\XC8M6600_DEMO-V1.0\XC8M6600_DEMO\XC8M6600_DEMO-C\4_XC8M6600_EEPROM\XC8M6600_MAIN.C	TC0C += 6;
	MOV	A,@0x06
	ADD	_TC0C,A
;	.line	33; D:\Îù½ÜÎ¢\XC8M6600_DEMO-V1.0\XC8M6600_DEMO\XC8M6600_DEMO-C\4_XC8M6600_EEPROM\XC8M6600_MAIN.C	bit_time_1ms = 1;
	BTS	_flag_mode,2
;	.line	34; D:\Îù½ÜÎ¢\XC8M6600_DEMO-V1.0\XC8M6600_DEMO\XC8M6600_DEMO-C\4_XC8M6600_EEPROM\XC8M6600_MAIN.C	PORT7_0 = !PORT7_0;
	CLR	r0x1009
	JBTC	_PORT7bits,0
	INC	r0x1009
	MOV	A,r0x1009
	MOV	A,@0x00
	JBTC	STATUS,2
	MOV	A,@0x01
	MOV	r0x1009,A
;;1	MOV	r0x100A,A
;;99	MOV	A,r0x100A
	RCA	r0x1009
	JBTS	STATUS,0
	BTC	_PORT7bits,0
	JBTC	STATUS,0
	BTS	_PORT7bits,0
;	.line	36; D:\Îù½ÜÎ¢\XC8M6600_DEMO-V1.0\XC8M6600_DEMO\XC8M6600_DEMO-C\4_XC8M6600_EEPROM\XC8M6600_MAIN.C	}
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
;   _file_clrRam
;   _file_init
;   _EEPROM_WRITE_BYTE
;   _EEPROM_READ_BYTE
;   _file_clrRam
;   _file_init
;   _EEPROM_WRITE_BYTE
;   _EEPROM_READ_BYTE
;6 compiler assigned registers:
;   STK01
;   STK00
;   r0x1005
;   r0x1006
;   r0x1007
;   r0x1008
;; Starting pCode block
S_XC8M6600_MAIN__main	code
_main:	;Function start
; 2 exit points
;	.line	84; D:\Îù½ÜÎ¢\XC8M6600_DEMO-V1.0\XC8M6600_DEMO\XC8M6600_DEMO-C\4_XC8M6600_EEPROM\XC8M6600_MAIN.C	file_clrRam();			//ÇåRAM
	CALL	_file_clrRam
;	.line	85; D:\Îù½ÜÎ¢\XC8M6600_DEMO-V1.0\XC8M6600_DEMO\XC8M6600_DEMO-C\4_XC8M6600_EEPROM\XC8M6600_MAIN.C	file_init();			//io¼Ä´æÆ÷³õÊ¼»¯
	CALL	_file_init
;	.line	86; D:\Îù½ÜÎ¢\XC8M6600_DEMO-V1.0\XC8M6600_DEMO\XC8M6600_DEMO-C\4_XC8M6600_EEPROM\XC8M6600_MAIN.C	EI();					//´ò¿ª×ÜÖÐ¶Ï
	ei	
_00126_DS_:
;	.line	89; D:\Îù½ÜÎ¢\XC8M6600_DEMO-V1.0\XC8M6600_DEMO\XC8M6600_DEMO-C\4_XC8M6600_EEPROM\XC8M6600_MAIN.C	CWDT();	
	CWDT	
;	.line	90; D:\Îù½ÜÎ¢\XC8M6600_DEMO-V1.0\XC8M6600_DEMO\XC8M6600_DEMO-C\4_XC8M6600_EEPROM\XC8M6600_MAIN.C	if(!bit_W_en)		//Ð´Ò»´Î
	JBTC	_flag_mode,0
	JMP	_00124_DS_
;	.line	92; D:\Îù½ÜÎ¢\XC8M6600_DEMO-V1.0\XC8M6600_DEMO\XC8M6600_DEMO-C\4_XC8M6600_EEPROM\XC8M6600_MAIN.C	EEPROM_WRITE_BYTE(0xa5,0x5a,0x00);//0x00µØÖ·Ð´Èë0xa55a
	MOV	A,@0x00
	MOV	STK01,A
	MOV	A,@0x5a
	MOV	STK00,A
	MOV	A,@0xa5
	CALL	_EEPROM_WRITE_BYTE
;	.line	93; D:\Îù½ÜÎ¢\XC8M6600_DEMO-V1.0\XC8M6600_DEMO\XC8M6600_DEMO-C\4_XC8M6600_EEPROM\XC8M6600_MAIN.C	NOP();
	nop	
;	.line	94; D:\Îù½ÜÎ¢\XC8M6600_DEMO-V1.0\XC8M6600_DEMO\XC8M6600_DEMO-C\4_XC8M6600_EEPROM\XC8M6600_MAIN.C	NOP();
	nop	
;	.line	95; D:\Îù½ÜÎ¢\XC8M6600_DEMO-V1.0\XC8M6600_DEMO\XC8M6600_DEMO-C\4_XC8M6600_EEPROM\XC8M6600_MAIN.C	NOP();
	nop	
;	.line	96; D:\Îù½ÜÎ¢\XC8M6600_DEMO-V1.0\XC8M6600_DEMO\XC8M6600_DEMO-C\4_XC8M6600_EEPROM\XC8M6600_MAIN.C	EEPROM_READ_BYTE(0x00);//¶Á0x00µØÖ·Êý¾Ý£¬´æÈëE2PDAT_READH/L
	MOV	A,@0x00
	CALL	_EEPROM_READ_BYTE
;	.line	97; D:\Îù½ÜÎ¢\XC8M6600_DEMO-V1.0\XC8M6600_DEMO\XC8M6600_DEMO-C\4_XC8M6600_EEPROM\XC8M6600_MAIN.C	E2PDAT = E2PDAT_READH<<8;
	MOV	A,_E2PDAT_READH
	MOV	(_E2PDAT + 1),A
	MOV	r0x1005,A
	CLR	r0x1006
;;103	MOV	A,r0x1005
	CLR	_E2PDAT
;	.line	98; D:\Îù½ÜÎ¢\XC8M6600_DEMO-V1.0\XC8M6600_DEMO\XC8M6600_DEMO-C\4_XC8M6600_EEPROM\XC8M6600_MAIN.C	E2PDAT += E2PDAT_READL;
	MOV	A,_E2PDAT_READL
	MOV	r0x1005,A
	CLR	r0x1006
;;102	MOV	A,r0x1005
;;100	MOV	r0x1007,A
	MOV	A,@0x00
	MOV	r0x1008,A
;;101	MOV	A,r0x1007
	MOV	A,r0x1005
	ADD	_E2PDAT,A
	MOV	A,r0x1008
	MOV	A,r0x1008
	JBTC	STATUS,0
	IJA	r0x1008
	ADD	(_E2PDAT + 1),A
;	.line	99; D:\Îù½ÜÎ¢\XC8M6600_DEMO-V1.0\XC8M6600_DEMO\XC8M6600_DEMO-C\4_XC8M6600_EEPROM\XC8M6600_MAIN.C	bit_W_en = 1;
	BTS	_flag_mode,0
_00124_DS_:
;	.line	101; D:\Îù½ÜÎ¢\XC8M6600_DEMO-V1.0\XC8M6600_DEMO\XC8M6600_DEMO-C\4_XC8M6600_EEPROM\XC8M6600_MAIN.C	NOP();
	nop	
;	.line	102; D:\Îù½ÜÎ¢\XC8M6600_DEMO-V1.0\XC8M6600_DEMO\XC8M6600_DEMO-C\4_XC8M6600_EEPROM\XC8M6600_MAIN.C	NOP();
	nop	
	JMP	_00126_DS_
;	.line	104; D:\Îù½ÜÎ¢\XC8M6600_DEMO-V1.0\XC8M6600_DEMO\XC8M6600_DEMO-C\4_XC8M6600_EEPROM\XC8M6600_MAIN.C	}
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
;	.line	51; D:\Îù½ÜÎ¢\XC8M6600_DEMO-V1.0\XC8M6600_DEMO\XC8M6600_DEMO-C\4_XC8M6600_EEPROM\XC8M6600_MAIN.C	DI();
	di	
;	.line	52; D:\Îù½ÜÎ¢\XC8M6600_DEMO-V1.0\XC8M6600_DEMO\XC8M6600_DEMO-C\4_XC8M6600_EEPROM\XC8M6600_MAIN.C	WDTCON = 0;				//close WDT
	CLR	_WDTCON
;	.line	53; D:\Îù½ÜÎ¢\XC8M6600_DEMO-V1.0\XC8M6600_DEMO\XC8M6600_DEMO-C\4_XC8M6600_EEPROM\XC8M6600_MAIN.C	MTP_POWER = 1;
	BTS	_TBRDHbits,5
;	.line	54; D:\Îù½ÜÎ¢\XC8M6600_DEMO-V1.0\XC8M6600_DEMO\XC8M6600_DEMO-C\4_XC8M6600_EEPROM\XC8M6600_MAIN.C	VDD_POWER = 1;
	BTS	_TBRDHbits,4
;	.line	55; D:\Îù½ÜÎ¢\XC8M6600_DEMO-V1.0\XC8M6600_DEMO\XC8M6600_DEMO-C\4_XC8M6600_EEPROM\XC8M6600_MAIN.C	TC0C = 6;				//(256-TC0C) * 1/Fcpu * TC0·ÖÆµ
	MOV	A,@0x06
	MOV	_TC0C,A
;	.line	56; D:\Îù½ÜÎ¢\XC8M6600_DEMO-V1.0\XC8M6600_DEMO\XC8M6600_DEMO-C\4_XC8M6600_EEPROM\XC8M6600_MAIN.C	TC0CON = 0x8b;			//bit5=0,P62ÎªÊä³ö¿Ú
	MOV	A,@0x8b
	MOV	_TC0CON,A
;	.line	58; D:\Îù½ÜÎ¢\XC8M6600_DEMO-V1.0\XC8M6600_DEMO\XC8M6600_DEMO-C\4_XC8M6600_EEPROM\XC8M6600_MAIN.C	PORT5 = 0x00;			//P5¿ÚÊä³öµÍ
	CLR	_PORT5
;	.line	59; D:\Îù½ÜÎ¢\XC8M6600_DEMO-V1.0\XC8M6600_DEMO\XC8M6600_DEMO-C\4_XC8M6600_EEPROM\XC8M6600_MAIN.C	PORT6 = 0x00;			//P6
	CLR	_PORT6
;	.line	60; D:\Îù½ÜÎ¢\XC8M6600_DEMO-V1.0\XC8M6600_DEMO\XC8M6600_DEMO-C\4_XC8M6600_EEPROM\XC8M6600_MAIN.C	PORT7 = 0x00;			//P7
	CLR	_PORT7
;	.line	62; D:\Îù½ÜÎ¢\XC8M6600_DEMO-V1.0\XC8M6600_DEMO\XC8M6600_DEMO-C\4_XC8M6600_EEPROM\XC8M6600_MAIN.C	P5CON = 0x00;			//P5¿ÚÉèÎªÊä³ö 0:out 1:in
	CLR	_P5CON
;	.line	63; D:\Îù½ÜÎ¢\XC8M6600_DEMO-V1.0\XC8M6600_DEMO\XC8M6600_DEMO-C\4_XC8M6600_EEPROM\XC8M6600_MAIN.C	P6CON = 0x00;			//P6
	CLR	_P6CON
;	.line	64; D:\Îù½ÜÎ¢\XC8M6600_DEMO-V1.0\XC8M6600_DEMO\XC8M6600_DEMO-C\4_XC8M6600_EEPROM\XC8M6600_MAIN.C	P7CON = 0x00;			//P7
	CLR	_P7CON
;	.line	66; D:\Îù½ÜÎ¢\XC8M6600_DEMO-V1.0\XC8M6600_DEMO\XC8M6600_DEMO-C\4_XC8M6600_EEPROM\XC8M6600_MAIN.C	P5PH = 0xff;			//P5ÉÏÀ­ 0:enadle 
	MOV	A,@0xff
	MOV	_P5PH,A
;	.line	67; D:\Îù½ÜÎ¢\XC8M6600_DEMO-V1.0\XC8M6600_DEMO\XC8M6600_DEMO-C\4_XC8M6600_EEPROM\XC8M6600_MAIN.C	P6PH = 0xff;			//P6
	MOV	A,@0xff
	MOV	_P6PH,A
;	.line	68; D:\Îù½ÜÎ¢\XC8M6600_DEMO-V1.0\XC8M6600_DEMO\XC8M6600_DEMO-C\4_XC8M6600_EEPROM\XC8M6600_MAIN.C	P7PH = 0xff;			//P7
	MOV	A,@0xff
	MOV	_P7PH,A
;	.line	70; D:\Îù½ÜÎ¢\XC8M6600_DEMO-V1.0\XC8M6600_DEMO\XC8M6600_DEMO-C\4_XC8M6600_EEPROM\XC8M6600_MAIN.C	P5PD = 0xff;			//P5ÏÂÀ­ 0:enadle
	MOV	A,@0xff
	MOV	_P5PD,A
;	.line	71; D:\Îù½ÜÎ¢\XC8M6600_DEMO-V1.0\XC8M6600_DEMO\XC8M6600_DEMO-C\4_XC8M6600_EEPROM\XC8M6600_MAIN.C	P6PD = 0xff;			//P6
	MOV	A,@0xff
	MOV	_P6PD,A
;	.line	72; D:\Îù½ÜÎ¢\XC8M6600_DEMO-V1.0\XC8M6600_DEMO\XC8M6600_DEMO-C\4_XC8M6600_EEPROM\XC8M6600_MAIN.C	P7PD = 0xff;			//P7
	MOV	A,@0xff
	MOV	_P7PD,A
;	.line	74; D:\Îù½ÜÎ¢\XC8M6600_DEMO-V1.0\XC8M6600_DEMO\XC8M6600_DEMO-C\4_XC8M6600_EEPROM\XC8M6600_MAIN.C	INTE1 = 0x01;			//bit0:TC0ÖÐ¶Ï
	MOV	A,@0x01
	MOV	_INTE1,A
;	.line	75; D:\Îù½ÜÎ¢\XC8M6600_DEMO-V1.0\XC8M6600_DEMO\XC8M6600_DEMO-C\4_XC8M6600_EEPROM\XC8M6600_MAIN.C	INTE0 = 0x0;			//
	CLR	_INTE0
;	.line	76; D:\Îù½ÜÎ¢\XC8M6600_DEMO-V1.0\XC8M6600_DEMO\XC8M6600_DEMO-C\4_XC8M6600_EEPROM\XC8M6600_MAIN.C	INTF1 = 0;
	CLR	_INTF1
;	.line	77; D:\Îù½ÜÎ¢\XC8M6600_DEMO-V1.0\XC8M6600_DEMO\XC8M6600_DEMO-C\4_XC8M6600_EEPROM\XC8M6600_MAIN.C	INTF0 = 0;
	CLR	_INTF0
;	.line	78; D:\Îù½ÜÎ¢\XC8M6600_DEMO-V1.0\XC8M6600_DEMO\XC8M6600_DEMO-C\4_XC8M6600_EEPROM\XC8M6600_MAIN.C	}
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
;	.line	42; D:\Îù½ÜÎ¢\XC8M6600_DEMO-V1.0\XC8M6600_DEMO\XC8M6600_DEMO-C\4_XC8M6600_EEPROM\XC8M6600_MAIN.C	for(RSR = 0x00;RSR < 0xFF;RSR++)	//ÇåÁã BANK0 RAM 
	CLR	_RSR
_00114_DS_:
	MOV	A,@0xff
	SUB	A,_RSR
	JBTC	STATUS,0
	JMP	_00112_DS_
;	.line	43; D:\Îù½ÜÎ¢\XC8M6600_DEMO-V1.0\XC8M6600_DEMO\XC8M6600_DEMO-C\4_XC8M6600_EEPROM\XC8M6600_MAIN.C	{IAR = 0;}
	CLR	_IAR
;	.line	42; D:\Îù½ÜÎ¢\XC8M6600_DEMO-V1.0\XC8M6600_DEMO\XC8M6600_DEMO-C\4_XC8M6600_EEPROM\XC8M6600_MAIN.C	for(RSR = 0x00;RSR < 0xFF;RSR++)	//ÇåÁã BANK0 RAM 
	INC	_RSR
	JMP	_00114_DS_
_00112_DS_:
;	.line	44; D:\Îù½ÜÎ¢\XC8M6600_DEMO-V1.0\XC8M6600_DEMO\XC8M6600_DEMO-C\4_XC8M6600_EEPROM\XC8M6600_MAIN.C	IAR = 0;
	CLR	_IAR
;	.line	45; D:\Îù½ÜÎ¢\XC8M6600_DEMO-V1.0\XC8M6600_DEMO\XC8M6600_DEMO-C\4_XC8M6600_EEPROM\XC8M6600_MAIN.C	}
	RET	
; exit point of _file_clrRam


;	code size estimation:
;	   94+    0 =    94 instructions (  188 byte)

	end
