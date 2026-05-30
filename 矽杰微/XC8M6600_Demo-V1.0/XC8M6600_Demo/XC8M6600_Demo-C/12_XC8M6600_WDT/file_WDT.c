//*******************************************Disclaimer*******************************************//
/* translated_text ( translated_text : translated_text )reserved translated_text 、Function translated_text Description translated_text 。
 translated_text , translated_text , translated_text , translated_text 。
 translated_text Functiondemo, translated_text 。
 translated_text , translated_text , translated_text 。
 translated_text , translated_text 。 translated_text disable translated_text 。
 translated_text , translated_text , translated_text www.xjmcu.com。*/
//===================================================================================//
//Main frequency: 16M/4T
//WDT-DEMOFeature description:
// translated_text option translated_text enablewatchdogenable
//watchdogwake up translated_text
// translated_text : 5.3uA@5V
//watchdogwake up( translated_text ) translated_text = option translated_text * frequency division * translated_text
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
		TC0C += 0x06;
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
	TC0C = 0x06;			//(256-TC0C) * 1/Fcpu * TC0frequency division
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
	INTE0 = 0x00;			//
	INTF1 = 0;
	INTF0 = 0;
}
//================================================
// translated_text
//================================================
void file_WDTTime()
{
	if(++reg_sleep_cnt >= 10) //
	{
		reg_sleep_cnt = 0;
		io_led2Out = 1;
		NOP();
		NOP();
		NOP();
		NOP();		
		io_led2Out = 0;
	}
}
//================================================
// translated_text
//wake up translated_text = option translated_text * frequency division * translated_text
//================================================
void file_WDTWake_slep()
{		
	CWDT();
	WDTCON = 0x80;		//bit<6:5>:00:2frequency division 01:4frequency division 10:8frequency division 11:16frequency division
	DI();
	SLEEP();			//wake up translated_text , SLEEP translated_text
	NOP();
	NOP();
}
//===================================
//MAINMain program
//===================================
void main()
{
	if(T)
	{
		file_clrRam();			//T=1 translated_text , translated_text WDT translated_text
	}
	file_init();				//io translated_text Initialize
	EI();						//enable translated_text interrupt
	while(1)
	{
	//-----------WDT translated_text wake up, translated_text interrupt----------------------
		file_WDTTime();			//WDT translated_text
		file_WDTWake_slep();	//WDTwake up translated_text
		NOP();
		NOP();
	}
}
