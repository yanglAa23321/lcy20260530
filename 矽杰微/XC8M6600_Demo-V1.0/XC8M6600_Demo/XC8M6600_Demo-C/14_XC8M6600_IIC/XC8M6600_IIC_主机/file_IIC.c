#include "XC8M6600.h"
#include "XJ_Define.h"
//---------------------------
unsigned char RX_DAT1;
unsigned char RX_DAT2;
unsigned char RX_DAT3;
//---------------------------
//==============================================================================
//IICInitialize
//==============================================================================
void I2C_Init(void)
{		
	SSICON0 = 0xce;  		//bit7:SSIEN- translated_text enable
							//bit<6:5>mode:00-reserved,01-UART(32frequency division),10-IIC(2frequency division),11-SPI(2frequency division)
							//bit<4:3>clock source:00-SYSCK(IIC/SPIdisable translated_text ),01-frequency division translated_text ,10-TC0( translated_text ),11-TC3( translated_text )
							//bit<2:0>frequency division:2~256
	SSICON1 = 0x1c;  		//bit7:RUN-transmitstart(UARTauto)
							//bit6:START-IICtransmitSTART
							//bit5:STOP-IICtransmitSTOPenable
							//bit4:MSTR-0:slavemode 1:mastermode
							//bit3:TEN-transmitenable(UART/SPI)
							//bit2:REN-receiveenable(UART/SPI)
							//bit1:AA-IIC translated_text
							//bit0:SSIOS- translated_text
							// 0:IIC-SDA(P60)/SCL(P61)
							// 1:IIC-SDA(P53)/SCL(P54)

	SSISR0 = 0x00;			//
	SSISR1 = 0x00;			//
}
//==============================================================================
//IICmaster translated_text data
//==============================================================================
void I2C_Write(unsigned char reg_add,unsigned char reg_dat1,unsigned char reg_dat2,unsigned char reg_dat3)
{
	SSIBUF = 0;					// translated_text data
	I2CADDR = 0xA0;  			//slaveaddress+ translated_text (0)
	NOP();
	NOP();
	NOP(); 
	SSICON1 |= 0xc0;			//bit7:RUN_ENstarttransmit
								//bit6:START_EN translated_text ( translated_text RUN translated_text transmit)
	PORT7_0 = 1;
//	DelayMs(10);
	while(RUN_EN);
	PORT7_0 = 0;	
	START_EN = 0;				//manualclear translated_text

	SSIBUF = reg_add;  			// translated_text
	RUN_EN = 1;
	PORT7_0 = 1;
//	DelayMs(10);
	while(RUN_EN);
	PORT7_0 = 0;

	SSIBUF = reg_dat1;  		// translated_text data
	RUN_EN = 1;
	PORT7_0 = 1;
//	DelayMs(10);
	while(RUN_EN);
	PORT7_0 = 0;

	SSIBUF = reg_dat2;  		// translated_text data
	RUN_EN = 1;
	PORT7_0 = 1;
//	DelayMs(10);
	while(RUN_EN);
	PORT7_0 = 0;
	
	SSIBUF = reg_dat3;  		// translated_text data
	SSICON1 |= 0xa0;			//bit7:RUN_ENstarttransmit
								//bit5:STOP_ENstop translated_text ( translated_text RUN translated_text transmit)
	PORT7_0 = 1;
//	DelayMs(10);
	while(RUN_EN);
	PORT7_0 = 0;

	STOP_EN = 0;				//manual translated_text stop translated_text
}

//==============================================================================
//IICmaster translated_text data
//==============================================================================
void IIC_Read(unsigned char reg_add)
{	 
	SSIBUF = 0;					// translated_text data
	I2CADDR = 0xA0;  			//slaveaddress+ translated_text (0)
	NOP();
	NOP();
	NOP(); 
	SSICON1 |= 0xc0;			//bit7:RUN_ENstarttransmit
								//bit6:START_EN translated_text ( translated_text RUN translated_text transmit)
	PORT7_0 = 1;
	while(RUN_EN);
	PORT7_0 = 0;	
	START_EN = 0;				//manualclear translated_text

	SSIBUF = reg_add;  			// translated_text
	RUN_EN = 1;
	PORT7_0 = 1;
	while(RUN_EN);
	PORT7_0 = 0;
//------------------------
	SSIBUF = 0x1;				//bit0=1enable translated_text , translated_text 1
	I2CADDR = 0xA1;				//Configurationslaveaddress, translated_text 1( translated_text )
	NOP();
	NOP();
	NOP();
	SSICON1 |= 0xc0;			//bit7:RUN_ENstarttransmit
								//bit6:START_EN translated_text ( translated_text RUN translated_text transmit)
	PORT7_0 = 1;	
	while(RUN_EN);
	PORT7_0 = 0;
	START_EN = 0;				//manualclear translated_text

	AA = 1;						//ACK- translated_text RUN translated_text
	RUN_EN = 1;	
	PORT7_0 = 1;
	while(RUN_EN);
	PORT7_0 = 0;
	RX_DAT1 = SSIBUF;
		
	AA = 1;						//ACK- translated_text RUN translated_text
	RUN_EN = 1;	
	PORT7_0 = 1;
	while(RUN_EN);
	PORT7_0 = 0;
	RX_DAT2 = SSIBUF;
	SSIBUF = 0;

	AA = 0;						//NACK- translated_text RUN translated_text
	SSICON1 |= 0xa0;			//bit7:RUN_ENstarttransmit
								//bit5:STOP_ENstop translated_text ( translated_text RUN translated_text transmit)
	PORT7_0 = 1;
	while(RUN_EN);
	PORT7_0 = 0;
	RX_DAT3 = SSIBUF;
//------------------------
	STOP_EN = 0;				//manual translated_text stop translated_text
	SSIBUF = 0;
}

//=======================================
//delay
//=======================================
void delayUs(unsigned char Time)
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
		for(b=0;b<10;b++)
		{
		 	delayUs(50); 
		}
	}
}
