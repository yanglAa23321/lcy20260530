//*******************************************Disclaimer*******************************************//
/* translated_text ( translated_text : translated_text )reserved translated_text 、Function translated_text Description translated_text 。
 translated_text , translated_text , translated_text , translated_text 。
 translated_text Functiondemo, translated_text 。
 translated_text , translated_text , translated_text 。
 translated_text , translated_text 。 translated_text disable translated_text 。
 translated_text , translated_text , translated_text www.xjmcu.com。*/
//===================================================================================//
//Main frequency: 16M/4T
//RFC-DEMOFeature description:
//CMPOUT translated_text capture translated_text ,CMPOUT=1 translated_text TC0start translated_text ,61 translated_text outputcompare translated_text
//CMPinterruptread translated_text , translated_text reg_CMP_L、reg_CMP_H translated_text UARTtransmit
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
	//	TC0C += 0x00;
	//	PORT7_0 = !PORT7_0;
	}	
	//------CMPinterrupt---------
	if(CMPIF)				//bit5:CMPIF translated_text 0
	{
		INTF0 = 0xdf;
	//	PORT7_1 = !PORT7_1;
		if(CMPOUT == 0)		// translated_text stop translated_text
		{					//stop translated_text
			reg_CMP_H = TC0C;
			reg_CMP_L = TPRE;		// translated_text
		
			TC0PTEN = 0;			// translated_text frequency divisionclear translated_text
			TC0PTEN = 1;
			TC0C = 0;				// translated_text clear
			bit_cmp = 1;
		}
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
	TC0CON = 0x0;			//bit5=0,P62 translated_text GPIO translated_text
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
	file_init();			//IO translated_text Initialize
	file_CMP();				//CMPInitialize
	EI();					//enable translated_text interrupt
	while(1)
	{
		CWDT();	
		PORT6_5 = 0;
		if(bit_cmp)
		{
			bit_cmp = 0;
			_UART_h_l();	//transmit translated_text
			file_discharge();	// translated_text
		}
	}
}
