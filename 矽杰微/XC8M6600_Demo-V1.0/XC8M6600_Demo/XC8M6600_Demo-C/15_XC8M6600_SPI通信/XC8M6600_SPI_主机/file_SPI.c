#include "XC8M6600.h"
#include "XJ_Define.h"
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
	
	SSICON1 = 0x1C; //mode0 //bit7:RUN_EN-transmitstart
//	SSICON1 = 0x3C;	//mode1( translated_text )//bit6:CPOL
//	SSICON1 = 0x5C;	//mode2 //bit5:CPHA
//	SSICON1 = 0x7C;	//mode3 //bit4:MSTR-0:slavemode 1:mastermode
								//bit3:TEN-transmitenable
								//bit2:REN-receiveenable
								//bit1:AA-SPImode translated_text transmitdatatoggle
								//bit0:SSIOS- translated_text
								// 0:SPI-MOSI(P60)/SCK(P61)/CS(P62)/MISO(P63)
								// 1:SPI-MOSI(P53)/SCK(P54)/CS(P62)/MISO(P63)
}

//==============================================================================
//SPImaster translated_text data
//==============================================================================
void Read_DeviceID(void)
{
	PORT6_2= 0;					//CS translated_text
	SSIBUF = 0xAB;				//transmit translated_text AB
	RUN_EN = 1;
	PORT7_0 = 1;
//	DelayMs(10);
	while(RUN_EN);
	PORT7_0 = 0;
	
	SSIBUF = 0x00;
	RUN_EN = 1;
	PORT7_0 = 1;	
//	DelayMs(10);
	while(RUN_EN);
	PORT7_0 = 0;
	
	SSIBUF = 0x00;
	RUN_EN = 1;
	PORT7_0 = 1;
//	DelayMs(10);
	while(RUN_EN);
	PORT7_0 = 0; 
	
	SSIBUF = 0x00;				//transmit24byteaddress
	RUN_EN = 1;
	PORT7_0 = 1;
//	DelayMs(10);
	while(RUN_EN);
	PORT7_0 = 0;
	
	SSIBUF = 0x00;				//transmit translated_text
	RUN_EN = 1;	
	PORT7_0 = 1;		
//	DelayMs(10);
	while(RUN_EN);
	PORT7_0 = 0;
	PORT6_2 = 1;				//CS translated_text
	DelayMs(2); 
	 
	if(SSIBUF == 0x4)			// translated_text slavereceivedata
	{
		PORT7_1 = !PORT7_1;
	}	
}
//==============================================================================
//delay
//==============================================================================
void delayUs(unsigned char Time)//
{
	unsigned char a;
	for(a=0;a<Time;a++)
	{
		NOP();
	}
}             

void DelayMs(unsigned char Time)
{
	unsigned char a,b;
	for(a=0;a<Time;a++)
	{
		for(b=0;b<5;b++)
		{
		 	delayUs(48); // translated_text 1%
		}
	}
}
