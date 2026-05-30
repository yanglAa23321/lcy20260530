#include "XC8M6600.h"
#include "XJ_Define.h"
//------------------------
bit8	flag_mode;
reg8	flag_key;

unsigned char reg_CMP_L;		//captured value
unsigned char reg_CMP_H;		//captured value

unsigned char R_UART_TX_DELAY;
//==============================================================================
//comparatorInitialize
//==============================================================================
void file_CMP()
{
//-------UART translated_text ----------
	SSICON0 = 0xa0;
	SSICON1 = 0x08;			//
	SSICON0 |= 0x18;
	TC3CH = 0xf3;			//tc3=26*1/16M*2=3.25us
	TC3CL = 0xf3;			//3.25*32=104us-- translated_text baud rate9600
	TC3CON = 0xa0;
//---------------------------
//comparatorpositive--P51
//comparatornegative--DACVREF
//---------------------------
	TC0CON = 0x8f;
	TC0C = 0;
	PORT5 = 0;
	P5CON = 0x02;		//0:out 1:in
	P5AE = 0x02;		//analog pin
	DACON = 0xa0;		//bit7:DACenable
						//bit6:DACOUT-1:outputenable(P57) 0:outputdisable
						//bit5:CMPOE-comparatoroutput translated_text (P61)
	VREFCAL = 0x00;		// translated_text 1.2V~4.9V
	CMPCON0 = 0x80;		//CMPenable translated_text
	CMPCON1 = 0x06;		//bit7:compare translated_text toggle 0: translated_text toggle 1:toggle
						//bit<4:3>:00-P51,01-P63,10- translated_text ,11-DACVREF
						//bit<2:0>:000-P52,001-P65,010-P55,011-P56,
						// 100-P66,101-P67,110- translated_text ,111-DACVREF
	
}
//==============================================================================
// translated_text
//==============================================================================
void file_discharge (void)
{
	P5CON = 0x00;
	PORT6_5 = 1;
	PORT5_1 = 0;
	DelayMs(3);
	P5CON = 0x02;		//P51input
	TC0C = 0X00;
	TC0PTEN = 0;		// translated_text frequency divisionclear translated_text
	TC0PTEN = 1;
}
//==============================================================================
//UARToutput 16M/4T 38400
//==============================================================================
void _UART_h_l (void)
{
	file_UART_TXD(0x22);
	file_UART_TXD(reg_CMP_H);	// translated_text
	file_UART_TXD(reg_CMP_L);	// translated_text
	file_UART_TXD(0xaa);
}

//====================================================================
//16M/4T baud rate38400 translated_text 8 translated_text data
//====================================================================
void file_UART_TXD(unsigned char reg_uartTXD)
{
	SSIBUF = reg_uartTXD;
	while(!TI);
	TI = 0;
}


void delayUs(unsigned char Time)//delayUs(10)=47us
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
