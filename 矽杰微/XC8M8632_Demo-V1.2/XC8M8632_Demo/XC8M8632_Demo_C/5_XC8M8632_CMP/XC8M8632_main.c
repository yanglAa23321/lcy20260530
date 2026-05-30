//*******************************************Disclaimer*******************************************//
/* translated_text ( translated_text : translated_text )reserved translated_text 、Function translated_text Description translated_text 。
 translated_text , translated_text , translated_text , translated_text 。
 translated_text Functiondemo, translated_text 。
 translated_text , translated_text , translated_text 。
 translated_text , translated_text 。 translated_text disable translated_text 。
 translated_text , translated_text , translated_text www.xjmcu.com。*/
//===================================================================================//
//Main frequency: 16M/4T
//CMP-DEMOFeature description:
//6 translated_text optional translated_text Function,67 translated_text outputcompare translated_text
//comparator translated_text interrupt,P52 translated_text toggle
// translated_text enableOPTION translated_text , delay translated_text output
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
		PORT5_0 = !PORT5_0;
	}	
	//------CMPinterrupt---------
	if(CMPIF)				//bit5:CMPIF translated_text 0
	{
		INTF0 = 0xdf;
		PORT5_2 = !PORT5_2;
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
	TC0CON = 0x00;			//bit5=0,P62 translated_text output translated_text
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
	INTE1 = 0x00;			//
	INTE0 = 0x20;			//CMP
	INTF1 = 0;
	INTF0 = 0;
}

//===================================
//MAINMain program
//===================================
void main()
{
	file_clrRam();			// translated_text RAM
	file_init();			//io translated_text Initialize
	file_CMP();				//CMPInitialize
	EI();					//enable translated_text interrupt
	while(1)
	{
		CWDT();	
		if(CMPOUT)
		{
			reg_delayT++;
			if(reg_delayT >= 20)
			{
				reg_delayT = 0;
				PORT6_0 = 1;
			}
		}
		else PORT6_0 = 0;
		NOP();
		NOP();
	}
}
