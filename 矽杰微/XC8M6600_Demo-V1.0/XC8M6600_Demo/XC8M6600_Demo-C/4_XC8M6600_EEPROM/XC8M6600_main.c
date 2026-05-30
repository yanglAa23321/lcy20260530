//*******************************************Disclaimer*******************************************//
/* translated_text ( translated_text : translated_text )reserved translated_text 、Function translated_text Description translated_text 。
 translated_text , translated_text , translated_text , translated_text 。
 translated_text Functiondemo, translated_text 。
 translated_text , translated_text , translated_text 。
 translated_text , translated_text 。 translated_text disable translated_text 。
 translated_text , translated_text , translated_text www.xjmcu.com。*/
//===================================================================================//
//Main frequency: 16M/4T
//EEPROM-DEMOFeature description:
//TC0interrupt1ms,P70 translated_text toggle
// translated_text data translated_text , translated_text P71 translated_text
// translated_text :1) EEPROM translated_text , translated_text read, read translated_text EEPROM;
// 2) translated_text E2 translated_text VDD translated_text 2.5V translated_text , translated_text ;
// 3) translated_text E2, translated_text demo;
// 4) E2 translated_text 0xffff
// 5) translated_text - translated_text :5.56ms, translated_text :9.26ms
//===================================
#include <XC8M6600.h>
#include "XJ_Define.h"	
unsigned int E2PDAT;	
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
		TC0C += 6;
		bit_time_1ms = 1;
		PORT7_0 = !PORT7_0;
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
	TC0C = 6;				//(256-TC0C) * 1/Fcpu * TC0frequency division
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
	INTE1 = 0x01;			//bit0:TC0interrupt
	INTE0 = 0x0;			//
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
	EI();					//enable translated_text interrupt
	while(1)
	{
		CWDT();	
		if(!bit_W_en)		// translated_text
		{
			EEPROM_WRITE_BYTE(0xa5,0x5a,0x00);//0x00addresswrite0xa55a
			NOP();
			NOP();
			NOP();
			EEPROM_READ_BYTE(0x00);// translated_text 0x00addressdata, translated_text E2PDAT_READH/L
			E2PDAT = E2PDAT_READH<<8;
			E2PDAT += E2PDAT_READL;
			bit_W_en = 1;
		}
		NOP();
		NOP();
	}
}
