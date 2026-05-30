//*******************************************Disclaimer*******************************************//
/* translated_text ( translated_text : translated_text )reserved translated_text 、Function translated_text Description translated_text 。
 translated_text , translated_text , translated_text , translated_text 。
 translated_text Functiondemo, translated_text 。
 translated_text , translated_text , translated_text 。
 translated_text , translated_text 。 translated_text disable translated_text 。
 translated_text , translated_text , translated_text www.xjmcu.com。*/
//===================================================================================//
//Main frequency: 16M/4T
//ADC-DEMOFeature description:
//1.ADsampling translated_text :P50
//2.sampling1/4VDD translated_text
//3.ADsampling translated_text :P51(1/4 translated_text )
//4.samplingDACVREF translated_text

// translated_text :2V
//AD translated_text :Fosc/16
//UARToutputsampling translated_text :P60
// translated_text : translated_text <= VDD
//===================================
#include "XC8M6600.h"
#include "XJ_Define.h"	
//===================================
//Interrupt service routine
//===================================
void int_isr(void) __interrupt
{   
	__asm__("org 0x08");	//interrupt translated_text address
	//------TC0interrupt---------
	if(TC0IF)				//bit0:TC0IF translated_text 0
	{
		INTF1 = 0xfe;
		TC0C += 0x6;
		bit_time_1ms = 1;
		PORT7_0 = !PORT7_0;
	}	
	//------ADCinterrupt---------
	if(ADIF)				//bit6:ADIF translated_text 0
	{
		INTF0 = 0xbf;
		bit_adrun_EN = 1;
		PORT7_1 = !PORT7_1;
	}
	//------PWM7duty cycleinterrupt--
	if(PWM7DTIF)			//bit7:PWM7DTIF translated_text 0
	{
		INTF0 = 0x7f;
	}
}	
//===================================
//Initialize RAM:00H~FFH
//===================================
void file_clrRam()
{
	for(RSR = 0x00;RSR < 0xFF;RSR++)	//clear BANK0 RAM
	{IAR = 0;}
	 IAR = 0;
}
//===================================
//Port initialization
//===================================
void file_init(void)
{	
	DI();
	WDTCON = 0;				//close WDT
	MTP_POWER = 1;
	VDD_POWER = 1;
	TC0C = 0x6;				//(256-TC0C) * 1/Fcpu * TC0frequency division
	TC0CON = 0x8b;			//bit5=0,P62 translated_text output translated_text
//---------------------
	PORT5 = 0x00;			//P5 translated_text output translated_text
	PORT6 = 0x00;			//P6
	PORT7 = 0x00;			//P7

	P5CON = 0x00;			//P5 translated_text output 0:out 1:in
	P6CON = 0x00;			//P6
	P7CON = 0x00;			//P7

    P5PH = 0xff;			//P5pull-up 0:enadle
	P6PH = 0xff;			//P6
	P7PH = 0xff;			//P7

	P5PD = 0xff;			//P5pull-down 0:enadle
	P6PD = 0xff;			//P6
	P7PD = 0xff;			//P7
//---------------------
	INTE0 = 0x40;			//bit7:PWM2DT bit6:ADC
	INTE1 = 0x01;			//TC0
	INTF0 = 0;
	INTF1 = 0;
}

//===================================
//MAINMain program
//===================================
void main()
{
	file_clrRam();			// translated_text RAM
	file_init();			//io translated_text Initialize
	file_adcSet();			//ADCInitialize
	file_PWM();				//PWMInitialize
	EI();					//enable translated_text interrupt
	while(1)
	{
		CWDT();	
	//	if(bit_time_1ms)
		{
			bit_time_1ms = 0;
			file_adc_start();
		}
	}
}
