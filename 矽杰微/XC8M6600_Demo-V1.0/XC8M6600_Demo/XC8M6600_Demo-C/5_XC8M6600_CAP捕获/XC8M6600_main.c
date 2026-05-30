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
// translated_text interrupt0:P50/54,interruptP70 translated_text
// translated_text interrupt1:P60/65,interruptP71 translated_text

// translated_text interrupt0/1 translated_text TC0capture translated_text
//1.falling edge:capture translated_text level translated_text
//2.rising edge:capture translated_text level translated_text

// translated_text : translated_text =TC0 translated_text * 1/Fcpu (Fcpu: translated_text period, Fcpu=clocks/Fosc)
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
		PORT5_1 = !PORT5_1;		
	}
	//------INT0interrupt---------
	if(EX0IF)					//bit3:EX0IF translated_text 0
	{
		INTF0 = 0xf7;
		PORT7_0 = !PORT7_0;
		reg_DatBuff_L1 = TPRE;	//TC0 translated_text 8 translated_text
		reg_DatBuff_H1 = TC0C;	//TC0 translated_text 8 translated_text

		bit_capture1 = 1;		//captureflag bit

		TC0PTEN = 0;			// translated_text frequency divisionclear translated_text
		TC0PTEN = 1;
		TC0C = 0;				// translated_text clear
	}
	//------INT1interrupt---------
	if(EX1IF)					//bit4:EX1IF translated_text 0
	{
		INTF0 = 0xef;
		PORT7_1 = !PORT7_1;
		reg_DatBuff_L2 = TPRE;	//TC0 translated_text 8 translated_text
		reg_DatBuff_H2 = TC0C;	//TC0 translated_text 8 translated_text

		bit_capture2 = 1;		//captureflag bit

		TC0PTEN = 0;			// translated_text frequency divisionclear translated_text
		TC0PTEN = 1;
		TC0C = 0;				// translated_text clear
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
	TC0CON = 0x00;			//bit5=0,P62 translated_text output translated_text
	MTP_POWER = 1;
	VDD_POWER = 1;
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
//	INTE1 = 0x00; //bit0:TC0interrupt
//	INTE0 = 0x18; //bit4:EX1 bit3:EX0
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
		EI();
		CWDT();	
		file_CAP_lvbo();
	}
}
