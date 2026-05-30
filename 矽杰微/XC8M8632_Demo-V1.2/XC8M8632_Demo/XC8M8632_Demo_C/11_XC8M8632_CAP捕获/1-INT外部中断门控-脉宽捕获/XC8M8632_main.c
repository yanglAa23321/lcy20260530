//*******************************************Disclaimer*******************************************//
/* translated_text ( translated_text : translated_text )reserved translated_text 、Function translated_text Description translated_text 。
 translated_text , translated_text , translated_text , translated_text 。
 translated_text Functiondemo, translated_text 。
 translated_text , translated_text , translated_text 。
 translated_text , translated_text 。 translated_text disable translated_text 。
 translated_text , translated_text , translated_text www.xjmcu.com。*/
//===================================================================================//
//Main frequency: 16M/4T
//CAP-DEMOFeature description:
// translated_text interrupt0:P60,interruptP52 translated_text
// translated_text interrupt1:P50,interruptP53 translated_text

// translated_text interrupt0/1 translated_text TC0capture translated_text
//1.falling edge:capture translated_text level translated_text
//2.rising edge:capture translated_text level translated_text

// translated_text : translated_text =TC0 translated_text * 1/Fcpu (Fcpu: translated_text period, Fcpu=clocks/Fosc)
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
		PORT5_1 = !PORT5_1;		
	}
	//------INT0interrupt---------
	if(INT0IF)					//bit3:INT0IF translated_text 0
	{
		INTF0 = 0xf7;
		PORT5_2 = !PORT5_2;
		reg_DatBuff_L1 = TPRE;	//TC0 translated_text 8 translated_text
		reg_DatBuff_H1 = TC0C;	//TC0 translated_text 8 translated_text

		bit_capture1 = 1;		//captureflag bit

		TC0PTEN = 0;			// translated_text frequency divisionclear translated_text
		TC0PTEN = 1;
		TC0C = 0;				// translated_text clear
	}
	//------INT1interrupt---------
	if(INT1IF)					//bit4:INT1IF translated_text 0
	{
		INTF0 = 0xef;
		PORT5_3 = !PORT5_3;
		reg_DatBuff_L2 = TPRE;	//TC0 translated_text 8 translated_text
		reg_DatBuff_H2 = TC0C;	//TC0 translated_text 8 translated_text

		bit_capture2 = 1;		//captureflag bit

		TC0PTEN = 0;			// translated_text frequency divisionclear translated_text
		TC0PTEN = 1;
		TC0C = 0;				// translated_text clear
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
//	INTE1 = 0x00; //bit0:TC0interrupt
//	INTE0 = 0x18; //bit4:INT1 bit3:INT0
//	INTF1 = 0;
//	INTF0 = 0;
}

//===================================
//MAINMain program
//===================================
void main()
{
	file_clrRam();			// translated_text RAM
	file_init();			//io translated_text Initialize
	file_CAP();				//CAPInitialize
	EI();					//enable translated_text interrupt
	while(1)
	{
		CWDT();	
		file_CAP_lvbo();
	}
}
