#include "XC8M6600.h"
#include "XJ_Define.h"
//============================
unsigned char reg_Rxdat;
bit8	flag_mode;
reg8	flag_key;
//==============================================================================
//UARTInitialize
//Description: baud rate translated_text ¡¢TC0 translated_text TC3 translated_text , translated_text mode
//==============================================================================
void file_UART()
{
	SSICON0 = 0xa0;		//bit7:SSIEN- translated_text enable
						//bit<6:5>mode:00-reserved,01-UART(32frequency division),10-IIC(2frequency division),11-SPI(2frequency division)
						//bit<4:3>clock source:00-SYSCK(IIC/SPIdisable translated_text ),01-frequency division translated_text ,10-TC0,11-TC3
						//bit<2:0>frequency division:2~256

	SSICON1 = 0x0c;		//bit7:RUN-transmitstart(UARTauto)
						//bit6:START-IICtransmitSTART / SPImode translated_text CPOL
						//bit5:STOP-9 translated_text UARTmodeenable(transmitAA)
						//bit4:MSTR-0:slavemode 1:mastermode
						//bit3:TEN-transmitenable(UART/SPI)
						//bit2:REN-receiveenable(UART/SPI)
						//bit1:AA-UART-bit9 translated_text transmitdata
						//bit0:SSIOS- translated_text
						// 0:UART-TX(P60)/RX(P61)
						// 1:UART-TX(P53)/RX(P54)

	//--baud rate translated_text tc3 translated_text 1/32--
	SSICON0 |= 0x18;	//bit<4:3>clock source:11-TC3
	TC3CH = 0xe6;		//8bit:tc3=(256-230)*1/16M*2=3.25us
	TC3CL = 0xe6;		//3.25*32=104us-- translated_text baud rate9600
	TC3CON = 0xa8;		//bit7:1:enable bit6:0:Fosc 1:ILRC
						//bit5:0:8/16 translated_text 1:8 translated_text , translated_text TC3CH
						//bit4:0:8bit 1:16bit
}

//============================================================================
//transmitdata
//============================================================================
void file_UART_TXD(unsigned char reg_uartTXD)
{
	SSIBUF = reg_uartTXD;
	while(!TI);
	TI = 0;
}
