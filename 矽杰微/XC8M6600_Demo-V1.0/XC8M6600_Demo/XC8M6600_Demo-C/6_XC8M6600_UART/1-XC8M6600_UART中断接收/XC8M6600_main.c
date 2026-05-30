//*******************************************Disclaimer*******************************************//
/* translated_text ( translated_text : translated_text )reserved translated_text 、Function translated_text Description translated_text 。
 translated_text , translated_text , translated_text , translated_text 。
 translated_text Functiondemo, translated_text 。
 translated_text , translated_text , translated_text 。
 translated_text , translated_text 。 translated_text disable translated_text 。
 translated_text , translated_text , translated_text www.xjmcu.com。*/
//===================================================================================//
//Main frequency: 16M/4T
//UART-DEMOFeature description:
//RX0-P61 / RX1-P54 receiveinterrupt
//TX0-P60 / TX1-P53 transmitinterrupt
// translated_text receiveinterruptreaddata, translated_text transmit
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
		TC0C += 6;
	}	
	//------TC3interrupt---------
	if(TC3IF)				//bit3:TC3IF translated_text 0
	{
		INTF1 = 0xf7;
	}
	//------TXinterrupt----------
	if(TX_IICIE)				//bit5:TXIF translated_text 0
	{
		INTF1 = 0xdf;	
	}
	//------RXinterrupt----------
	if(RX_SPIIE)				//bit6:RXIF translated_text 0
	{
		INTF1 = 0xbf;
		RI = 0;
		bit_RX_read = 1;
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

	P5CON = 0x10;			//P5 translated_text output 0:out 1:in
	P6CON = 0x02;			//P6 61in
	P7CON = 0x00;			//P7

    P5PH = 0xff;			//P5pull-up 0:enadle
	P6PH = 0xff;			//P6
	P7PH = 0xff;			//P7

	P5PD = 0xff;			//P5pull-down 0:enadle
	P6PD = 0xff;			//P6
	P7PD = 0xff;			//P7
//---------------------
	INTE1 = 0x40;			//bit6:RXinterrupt, bit5:TXinterrupt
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
	file_UART();			//UARTInitialize
	EI();					//enable translated_text interrupt
	while(1)
	{
		CWDT();	
	//	file_UART_TXD(0xaa);
		if(bit_RX_read)	
		{
			bit_RX_read = 0;
			reg_Rxdat = SSIBUF;
			file_UART_TXD(reg_Rxdat);//receive translated_text data translated_text transmit
		}
	}
}
