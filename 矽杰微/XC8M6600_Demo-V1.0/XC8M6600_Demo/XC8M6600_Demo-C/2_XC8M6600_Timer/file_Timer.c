//*******************************************Disclaimer*******************************************//
/* translated_text ( translated_text : translated_text )reserved translated_text 、Function translated_text Description translated_text 。
 translated_text , translated_text , translated_text , translated_text 。
 translated_text Functiondemo, translated_text 。
 translated_text , translated_text , translated_text 。
 translated_text , translated_text 。 translated_text disable translated_text 。
 translated_text , translated_text , translated_text www.xjmcu.com。*/
//===================================================================================//
//Main frequency: 16M/4T
//Timer-DEMOFeature description:
//TC0interrupt100us,P70 translated_text toggle
//TC1interrupt1ms,P71 translated_text toggle
//TC2interrupt1ms,P52 translated_text toggle
//TC3interrupt8bit-250s,16bit-1ms,P53 translated_text toggle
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
	//------TC1interrupt---------
	if(TC1IF)				//bit1:TC1IF translated_text 0
	{
		INTF1 = 0xfd;
		PORT7_1 = !PORT7_1;
	}
	//------TC2interrupt---------
	if(TC2IF)				//bit2:TC2IF translated_text 0
	{
		INTF1 = 0xfb;
		PORT5_2 = !PORT5_2;
	}
	//------TC3interrupt----------
	if(TC3IF)				//bit3:TC3IF translated_text 0
	{
		INTF1 = 0xf7;
	//	TC3CH = 0xfc; //16bit:(65536-64536)*1/16M*16=1ms
	//	TC3CL = 0x18; //16 translated_text , translated_text interrupt translated_text ,8 translated_text
		PORT5_3 = !PORT5_3;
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
	INTE1 = 0x0f;			//TC3/2/1/0
	INTE0 = 0x0;			//
	INTF1 = 0;
	INTF0 = 0;
}
//===================================
// translated_text Initialize
//===================================
void file_Timer()
{
	//------TC0Initialize-----
	//TC0 translated_text =(256- translated_text )* translated_text frequency division * 1/Fcpu
	TC0C = 156;				//(256-156)*4/16M*4=100us
	TC0CON = 0x89;			//

	//-----TC1Initialize-----
	//TC1/TC2 translated_text = PRD * translated_text frequency division * 1/Fosc
	TC1PRDL = 0xa0;			//PRD translated_text 8 translated_text fa0=4000
	TC1PRDTH = 0xf0;		//PRD translated_text 4 translated_text 4000*4*1/16M=1ms
	TC1CON = 0x89;			//bit4:0:Fosc 1:ILRC

	//-----TC2Initialize-----
	TC2PRDL = 0xa0;			//PRD translated_text 8 translated_text
	TC2PRDTH = 0xf0;		//PRD translated_text 4 translated_text 4000*4*1/16M=1ms
	TC2CON = 0x89;			//bit4:0:Fosc 1:ILRC

	//-----TC3Initialize-----
	//16bit:TC3 = (65536-TC3C) * 1/Fosc * frequency division
	//8bit:TC3 = (256-TC3CH) * 1/Fosc * frequency division
//	TC3CH = 0xfc; //16bit:(65536-64536)*1/16M*16=1ms
	TC3CH = 0x6;			//8bit:(256-6)*1/16M*16=250us
	TC3CL = 0x18;			// translated_text 8 translated_text 64536=fc18
	TC3CON = 0xab;			//bit7:1:enable bit6:0:Fosc 1:ILRC
							//bit5:0:8/16 translated_text 1:8 translated_text , translated_text TC3CH
							//bit4:0:8bit 1:16bit
}
//===================================
//MAINMain program
//===================================
void main()
{
	file_clrRam();			// translated_text RAM
	file_init();			//io translated_text Initialize
	file_Timer();			//PWM translated_text
	EI();					//enable translated_text interrupt
	while(1)
	{
		CWDT();
		NOP();
		NOP();
	}
}
