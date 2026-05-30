//*******************************************Disclaimer*******************************************//
/* translated_text ( translated_text : translated_text )reserved translated_text 、Function translated_text Description translated_text 。
 translated_text , translated_text , translated_text , translated_text 。
 translated_text Functiondemo, translated_text 。
 translated_text , translated_text , translated_text 。
 translated_text , translated_text 。 translated_text disable translated_text 。
 translated_text , translated_text , translated_text www.xjmcu.com。*/
//===================================================================================//
//Main frequency: 32M/4T
//SPI-DEMOFeature description:
//SPIslave translated_text , translated_text mastertransmitdata0xAB, transmit0x0~0x04
//communication translated_text = Fosc/SSI translated_text frequency division/2
//===================================
#include "XC8M6600.h"
#include "XJ_Define.h"	
//===================================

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
	//	PORT7_0 = !PORT7_0;
	}
	//------SPItransmit/receiveinterrupt---------
	if(RX_SPIIE)			//bit6:RX_SPIIE translated_text 0
	{
		INTF1 = 0xbf;
		if(SSIBUF == 0xab)//receive translated_text
		{
			count++;	
			if(count == 5)
			{
				count = 0;
			}
			SSIBUF = count;
			RUN_EN = 1;
		}
		PORT7_1 = !PORT7_1;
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
	P6CON = 0x01;			//P6 P60-MOSI
	P7CON = 0x00;			//P7

    P5PH = 0xff;			//P5pull-up 0:enadle
	P6PH = 0xff;			//P6
	P7PH = 0xff;			//P7

	P5PD = 0xff;			//P5pull-down 0:enadle
	P6PD = 0xff;			//P6
	P7PD = 0xff;			//P7
//---------------------
	INTE1 = 0x40;			//bit6:RX_SPIIE
	INTE0 = 0x00;			//
	INTF1 = 0;
	INTF0 = 0;
}
//==============================================================================
//SPIInitialize
//Description: translated_text frequency division translated_text , translated_text Configuration translated_text master translated_text slavemode
// translated_text (CPOL):CPOL=0, translated_text SCK=0; CPOL=1, translated_text SCK=1
// translated_text (CPHA):CPHA=1, translated_text SCK translated_text ,master translated_text MISO translated_text levelsampling;master translated_text datatransmit translated_text
// CPHA=0, translated_text SCK translated_text ,master translated_text MISO translated_text levelsampling;master translated_text datatransmit translated_text
// CPOL	CPHA
//mode0: 0 0 translated_text 0, translated_text sampling, translated_text transmitdata
//mode1: 0 1 translated_text 0, translated_text sampling, translated_text transmitdata( translated_text )
//mode2: 1 0 translated_text 1, translated_text sampling, translated_text transmitdata
//mode3: 1 1 translated_text 1, translated_text sampling, translated_text transmitdata
//==============================================================================
void SPI_Init(void)
{
	SSICON0 = 0xec;  			//bit7:SSIEN- translated_text enable
								//bit<6:5>mode:00-reserved,01-UART(32frequency division),10-IIC(2frequency division),11-SPI(2frequency division)
								//bit<4:3>clock source:00-SYSCK(disable translated_text ),01-frequency division translated_text ,10-TC0( translated_text ),11-TC3( translated_text )
								//bit<2:0>frequency division:2~256
	
	SSICON1 = 0x0C; //mode0 //bit7:RUN_EN-transmitstart
//	SSICON1 = 0x2C;	//mode1( translated_text )//bit6:CPOL
//	SSICON1 = 0x4C;	//mode2 //bit5:CPHA
//	SSICON1 = 0x6C;	//mode3 //bit4:MSTR-0:slavemode 1:mastermode
								//bit3:TEN-transmitenable
								//bit2:REN-receiveenable
								//bit1:AA-SPImode translated_text transmitdatatoggle
								//bit0:SSIOS- translated_text
								// 0:SPI-MOSI(P60)/SCK(P61)/CS(P62)/MISO(P63)
								// 1:SPI-MOSI(P53)/SCK(P54)/CS(P62)/MISO(P63)
}
//===================================
//MAINMain program
//===================================
void main()
{
	file_clrRam();			// translated_text RAM
	file_init();			//io translated_text Initialize
	SPI_Init();
	EI();					//enable translated_text interrupt
	while(1)
	{
		CWDT();	
		
		NOP();
		NOP();
	}
}
