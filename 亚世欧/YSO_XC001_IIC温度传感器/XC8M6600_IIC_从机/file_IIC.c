#include "XC8M6600.h"
#include "XJ_Define.h"
//---------------------------
unsigned char RX_DAT1;
unsigned char RX_DAT2;
unsigned char RX_DAT3;
unsigned char reg_RW_Add;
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
	SSICON1 = 0x0c;  		//bit7:RUN-transmitstart(UARTauto)
							//bit6:START-IICtransmitSTART
							//bit5:STOP-IICtransmitSTOPenable
							//bit4:MSTR-0:slavemode 1:mastermode
							//bit3:TEN-transmitenable(UART/SPI)
							//bit2:REN-receiveenable(UART/SPI)
							//bit1:AA-IIC translated_text
							//bit0:SSIOS- translated_text
							// 0:IIC-SDA(P60)/SCL(P61)
							// 1:IIC-SDA(P53)/SCL(P54)
	I2CADDR = 0xa0;         //Configurationslaveaddress
	SSISR0 = 0x00;			//
	SSISR1 = 0x00;			//
}
//==============================================================================
//IICslave translated_text data
//==============================================================================
void IIC_Slave_readword(void)
{ 	
	PORT7_0 = 1;
	while(!RREQ);			//A0 translated_text transmit translated_text
	RREQ = 0;
	AA = 1;
	PORT7_0 = 0;

	PORT7_0 = 1;
	while(!RREQ);			// translated_text address(data)
	RREQ = 0;
	AA = 1;
	reg_RW_Add = SSIBUF;
	PORT7_0 = 0;

	PORT7_0 = 1;
	while(!RREQ);			// translated_text data
	RREQ = 0;
	AA = 1;
	RX_DAT1 = SSIBUF;
	PORT7_0 = 0;

	PORT7_0 = 1;
	while(!RREQ);			// translated_text data
	RREQ = 0;
	AA = 1;
	RX_DAT2 = SSIBUF;
	PORT7_0 = 0;

	PORT7_0 = 1;
	while(!RREQ);			// translated_text data
	RREQ = 0;
	AA = 1;
	RX_DAT3 = SSIBUF;
	PORT7_0 = 0;

	SSIBUF = 0;
	SSISR1 = 0;	
}

//==============================================================================
//IICslave translated_text data
//==============================================================================
void IIC_Slave_writeword(unsigned char Tx_Dat1,unsigned char Tx_Dat2,unsigned char Tx_Dat3)
{ 
	AA = 1;
	PORT7_0 = 1;
	while(!TREQ);			//ACK translated_text
	PORT7_0 = 0;
	delayUs(2);				//delay translated_text masterACK translated_text , translated_text period

	SSIBUF = Tx_Dat1;		// translated_text data
	PORT7_0 = 1;		
	while(!TREQ);			//slave translated_text , translated_text masterACK translated_text , translated_text SSIBUFclear
	PORT7_0 = 0;
	delayUs(2);				//delay translated_text masterACK translated_text , translated_text period
		
	SSIBUF = Tx_Dat2;		// translated_text data
	PORT7_0 = 1;		
	while(!TREQ);			//
	PORT7_0 = 0;	
	delayUs(2);	

	SSIBUF = Tx_Dat3;		// translated_text data
	PORT7_0 = 1;		
	while(!TREQ);			//
	PORT7_0 = 0;
	delayUs(2);

	SSIBUF = 0;
	SSISR1 = 0;	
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
		for(b=0;b<100;b++)
		{
		 	delayUs(50); 
		}
	}
}
