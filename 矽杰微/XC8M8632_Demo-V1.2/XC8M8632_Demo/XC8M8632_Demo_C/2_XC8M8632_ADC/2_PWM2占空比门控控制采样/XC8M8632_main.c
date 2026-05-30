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
//--------------------------
//ADsampling translated_text :P60 translated_text 1/4VDD
// translated_text : translated_text 2V
//AD translated_text :Fosc/16
//UARToutputsampling translated_text :P67
//---------------------------
// translated_text : sampling translated_text <= translated_text ( translated_text 1)
//===================================
#include "XC8M8632.h"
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
		TC0C += data_tc0;
		bit_time_1ms = 1;
		PORT5_0 = !PORT5_0;
	}	
	//------ADCinterrupt---------
	if(ADIF)				//bit6:ADIF translated_text 0
	{
		INTF0 = 0xbf;
		bit_adrun_EN = 1;
		PORT5_1 = !PORT5_1;
	}
	//------PWM2duty cycleinterrupt--
	if(PWM2DTIF)			//bit7:PWM2DTIF translated_text 0
	{
		INTF0 = 0x7f;
	//	PORT5_2 = !PORT5_2;
	}
}	
//===================================
//Initialize RAM:00H~AFH
//===================================
void file_clrRam()
{
	for(RSR = 0x00;RSR < 0xAF;RSR++)	//clearRAM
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
	TC0C = data_tc0;		//(256-TC0C) * clocks/Fosc * TC0frequency division
	TC0CON = 0x89;			//bit5=0,P62 translated_text output translated_text
//---------------------
	PORT5 = 0x00;			//P5 translated_text output translated_text
	PORT6 = 0x00;			//P6

	P5CON = 0x00;			//P5 translated_text output 0:out 1:in
	P6CON = 0x00;			//P6

    P5PH = 0xff;			//P5pull-up 0:enadle
	P6PH = 0xff;			//P6

	P5PD = 0xff;			//P5pull-down 0:enadle
	P6PD = 0xff;			//P6
//---------------------
	INTE0 = 0x40;			//bit6:ADC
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
