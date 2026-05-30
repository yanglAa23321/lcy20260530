//*******************************************Disclaimer*******************************************//
/* translated_text ( translated_text : translated_text )reserved translated_text 、Function translated_text Description translated_text 。
 translated_text , translated_text , translated_text , translated_text 。
 translated_text Functiondemo, translated_text 。
 translated_text , translated_text , translated_text 。
 translated_text , translated_text 。 translated_text disable translated_text 。
 translated_text , translated_text , translated_text www.xjmcu.com。*/
//===================================================================================//
//Main frequency: 8M/4T
//CAP-DEMOFeature description:
//CMPOUT translated_text capture translated_text ,CMPOUT=1 translated_text TC0start translated_text ,67 translated_text outputcompare translated_text
//CMPinterruptread translated_text , translated_text reg_CMP_L、reg_CMP_H translated_text UARTtransmit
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
	//	PORT5_0 = !PORT5_0;
	}
	//------CMPinterrupt---------
	if(CMPIF)				//bit5:CMPIF translated_text 0
	{
		INTF0 = 0xdf;
	//	PORT5_0 = !PORT5_0;
		if(CMPOUT == 0)		// translated_text stop translated_text
		{					//stop translated_text
			reg_CMP_L = TPRE;
			reg_CMP_H = TC0C;		// translated_text

			bit_cmp = 1;

			EXINTCON = 0x0;			// translated_text disable
			INTE0 = 0x00;

			TC0PTEN = 0;			// translated_text frequency divisionclear translated_text
			TC0PTEN = 1;
			TC0C = 0;			
		}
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
	INTE1 = 0x00;			//bit0:TC0interrupt
	INTE0 = 0x20;			//bit5:CMP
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
	file_CAP();				//CAPInitialize
	EI();					//enable translated_text interrupt
	while(1)
	{
		CWDT();	
		PORT6_5 = 0;
		if(bit_cmp)
		{
			bit_cmp = 0;
			//------UARToutput--------
			R_UART_TX_BUF = 0x11;
			File_UART_TX();
			R_UART_TX_BUF = reg_CMP_H;//capture translated_text 8 translated_text
			File_UART_TX();
			R_UART_TX_BUF = reg_CMP_L;//capture translated_text 8 translated_text
			File_UART_TX();
			R_UART_TX_BUF = 0xaa;
			File_UART_TX();

			file_discharge();	// translated_text

			TC0C = 0;
			TC0PTEN = 0;		// translated_text frequency divisionclear translated_text
			TC0PTEN = 1;

			EXINTCON = 0x02;	// translated_text enable
			INTE0 = 0x20;	
		}
	}
}
