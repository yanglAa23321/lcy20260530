//*******************************************Disclaimer*******************************************//
/* translated_text ( translated_text : translated_text )reserved translated_text 、Function translated_text Description translated_text 。
 translated_text , translated_text , translated_text , translated_text 。
 translated_text Functiondemo, translated_text 。
 translated_text , translated_text , translated_text 。
 translated_text , translated_text 。 translated_text disable translated_text 。
 translated_text , translated_text , translated_text www.xjmcu.com。*/
//===================================================================================//
//Main frequency: 16M/4T
//EXINT-DEMOFeature description:
//TC0interrupt100us,P70 translated_text toggle
// translated_text interrupt0:P50/P54,interruptP71 translated_text
// translated_text interrupt1:P60/P65,interruptP52 translated_text
//=======================================
#include "XC8M6600.h" 
#include "XJ_Define.h"
//=======================================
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
		TC0C += 156;
		PORT7_0 = !PORT7_0;
	}
	//------EX0interrupt---------
	if(EX0IF)				//bit3:EX0IF translated_text 0
	{
		INTF0 = 0xf7;
		PORT7_1 = !PORT7_1;
	}
	//------EX1interrupt---------
	if(EX1IF)				//bit4:EX1IF translated_text 0
	{
		INTF0 = 0xef;
		PORT5_2 = !PORT5_2;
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
	TC0CON = 0x0;			//bit5=0,P62 translated_text output translated_text
	MTP_POWER = 1;
	VDD_POWER = 1;
//---------------------
	PORT5 = 0x00;			//P5 translated_text output translated_text
	PORT6 = 0x00;			//P6
	PORT7 = 0x00;			//P7

	P5CON = 0x11;			//P5 translated_text output 0:out 1:in 50/54in
	P6CON = 0x21;			//P6 60/65in
	P7CON = 0x00;			//P7

    P5PH = 0xff;			//P5pull-up 0:enadle
	P6PH = 0xff;			//P6
	P7PH = 0xff;			//P7

	P5PD = 0xff;			//P5pull-down 0:enadle
	P6PD = 0xff;			//P6
	P7PD = 0xff;			//P7
//---------------------
	INTE1 = 0x00;			//
	INTE0 = 0x0;			//
	INTF1 = 0;
	INTF0 = 0;
}
//===================================
// translated_text Initialize
//===================================
void file_INT()
{
	//------TC0Initialize-------
	//TC0 translated_text =(256- translated_text )* translated_text frequency division * 1/Fcpu
	TC0C = 156;				//(256-156)*4/16M*4=100us
	TC0CON = 0x89;			//bit<5:4>:01-ILRCclock source
	//------ translated_text interrupt--------
	EXINTCON = 0xf0;		//bit<7:6>:EXINT1mode 00:disable 01:rising edge 10:falling edge 11:level translated_text
							//bit<5:4>:EXINT0mode 00:disable 01:rising edge 10:falling edge 11:level translated_text
							//bit3:EX1 translated_text 0:P60 1:P65
							//bit2:EX0 translated_text 0:P50 1:P54
	//------interruptenable--------
	INTE1 = 0x01;			//bit0:TC0
	INTE0 = 0x18;			//bit4:EX1 bit3:EX0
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
	file_INT();				//interrupt translated_text
	EI();					//enable translated_text interrupt
	while(1)
	{
		CWDT();
		NOP();
		NOP();
	}
}
