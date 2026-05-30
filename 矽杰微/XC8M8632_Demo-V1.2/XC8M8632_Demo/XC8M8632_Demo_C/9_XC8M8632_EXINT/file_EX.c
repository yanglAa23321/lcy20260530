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
//TC0interrupt100us,P51 translated_text toggle
// translated_text interrupt0:P60,interruptP52 translated_text
// translated_text interrupt1:P50,interruptP53 translated_text
//=======================================
#include "XC8M8632.h" 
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
		TC0C += data_tc0;
		PORT5_1 = !PORT5_1;
	}
	//------INT0interrupt---------
	if(INT0IF)				//bit3:INT0IF translated_text 0
	{
		INTF0 = 0xf7;
		PORT5_2 = !PORT5_2;
	}
	//------INT1interrupt---------
	if(INT1IF)				//bit4:INT1IF translated_text 0
	{
		INTF0 = 0xef;
		PORT5_3 = !PORT5_3;
	}
}	
//===================================
//Initialize RAM:00H~AFH
//===================================
void file_clrRam()
{
	for(RSR = 0x00;RSR < 0xAF;RSR++)	//clear BANK0 RAM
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
//---------------------
	PORT5 = 0x00;			//P5 translated_text output translated_text
	PORT6 = 0x00;			//P6

	P5CON = 0x01;			//P5 translated_text output 0:out 1:in 50in
	P6CON = 0x01;			//P6 60in

    P5PH = 0xff;			//P5pull-up 0:enadle
	P6PH = 0xff;			//P6

	P5PD = 0xff;			//P5pull-down 0:enadle
	P6PD = 0xff;			//P6
//---------------------
	INTE1 = 0x00;			//
	INTE0 = 0x0;			//
	INTF1 = 0;
	INTF0 = 0;
}
//===================================
// translated_text interruptInitialize
//===================================
void file_INT()
{
	//------TC0Initialize-------
	//TC0 translated_text =(256- translated_text )* translated_text frequency division * clocks/Fosc
	TC0C = data_tc0;		//(256-156)*4/16M*4=100us
	TC0CON = 0x89;			//bit<5:4>:01-ILRCclock source
	//------ translated_text interrupt--------
	EXINTCON = 0xf0;		//bit<7:6>:EXINT1mode 00:disable 01:rising edge 10:falling edge 11:level translated_text
							//bit<5:4>:EXINT0mode 00:disable 01:rising edge 10:falling edge 11:level translated_text
	//------interruptenable--------
	INTE1 = 0x01;			//bit0:TC0
	INTE0 = 0x18;			//bit4:INT1 bit3:INT0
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
