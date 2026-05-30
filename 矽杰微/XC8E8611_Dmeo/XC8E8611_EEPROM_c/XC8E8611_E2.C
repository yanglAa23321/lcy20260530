//*******************************************Disclaimer*******************************************//
/* translated_text ( translated_text : translated_text )reserved translated_text 、Function translated_text Description translated_text 。
 translated_text , translated_text , translated_text , translated_text 。
 translated_text Functiondemo, translated_text 。
 translated_text , translated_text , translated_text 。
 translated_text , translated_text 。 translated_text disable translated_text 。
 translated_text , translated_text , translated_text www.xjmcu.com。*/
//===================================================================================//
//Main frequency: 8M/4T
//E2-DEMOFeature description:
//SDA-p64,SCL-P66,UART-P65
// translated_text write translated_text data, translated_text , translated_text consistent translated_text P60 translated_text
//======================================
//=============== translated_text =================
//======================================
#include "XC8P8610.h"
#include "XJ_Define.h"

// translated_text
unsigned char reg_temp1;
unsigned char reg_temp2;
unsigned char reg_temp3;

unsigned char R_UART_TX_BUF;
unsigned char R_UART_TX_CNT;
unsigned char R_UART_TX_DELAY;

volatile __at(0x00) unsigned char A_BUFF;		//interruptACC translated_text RAM
volatile __at(0x01) unsigned char R3_BUFF;		//interruptSTATUS translated_text RAM
//===================================//
//Interrupt service routine
//===================================//
void int_isr(void)					//Interrupt service routine translated_text
{    	
	__asm__("org 0x08");			//interrupt translated_text address
	PUSH(_A_BUFF,_R3_BUFF);			//interrupt translated_text
//	DI();
//=========Tc0interrupt translated_text ===============//
	if(TC0IF)						// translated_text TC0IF translated_text 1
	{
		TC0C = data_tc0;			//1/2 * 8 * (256-6) = 1000us translated_text : 1/IRC translated_text * translated_text frequency division * (256- translated_text )
		INTF  = 0xfe;				// translated_text TC0interruptflag bit
	//	PORT6_4 = !PORT6_4; //P64 translated_text
	}
	POP(_A_BUFF,_R3_BUFF);			//interrupt translated_text
	EI();							// translated_text 2 translated_text interrupt, translated_text
//	INTF = 0x01; // translated_text flag bit, translated_text 1invalid
}

//======================================
//=============== translated_text RAM translated_text ==============
//======================================
void file_ClrRam()
{
	for(RSR = 0x80;RSR < 0xff;RSR++)//RAMclear translated_text 1
	{IAR = 0;}
	IAR = 0;		
}

//======================================
//==============Initialize translated_text ==============
//======================================
void file_init()
{
	WDTCON = 0x00;					//bit6:5, P63Function translated_text ,00: translated_text IO translated_text , bit7, watchdogenable translated_text , 1enable
	TC0C = data_tc0;				//1/2 * 8 * (256-6) = 1000us translated_text : 1/IRC translated_text * translated_text frequency division *(256- translated_text )
	TC0CON = data_contw;
	PORT6 = 0;						//P6 translated_text output translated_text
	P6CON = 0x00;					//P6 translated_text output,1input
	P6HSWD = 0x00;					// translated_text disable
// Bit<7:6>: P60HS<1:0>-P60 translated_text (VoL=GND+0.6V)
// 00: 20mA 01: 40mA 10: 80mA 11: 120mA
// Bit<5:0>: translated_text P67、P66、P65、P64、P62、P61P67 translated_text enable translated_text
// 0: disable 1: enable
//=============================================================================
	P6PD = 0xff;					//pull-down translated_text , 0enable, bit0~bit7 translated_text P60~P67
	P6PH = 0xef;					//pull-up translated_text , 0enable, bit0~bit7 translated_text P60~P67 SDA-P64pull-up
	INTE = 0x03;					//bit0 translated_text TCCinterrupt, bit1 translated_text tc1/pwminterrupt
	INTF = 0x00;					//interruptflag translated_text
}
//======================================
//==============UART translated_text ================
//======================================
void File_UART_TX(void)
{
	__asm;
		nop
			
		btc		C_UART_TX,N_UART_TX			// translated_text output

		mov		_R_UART_TX_BUF,a
		mov		a,@8
		mov		_R_UART_TX_CNT,a
Start:
		btc		P_UART_TX,N_UART_TX			// translated_text
		nop									// translated_text
		jmp		$+1							// translated_text
		jmp		$+1							// translated_text
		call	File_Delay_26us

Uart_TxData:	
		rcr		_R_UART_TX_BUF				// translated_text data translated_text 1 translated_text 0
		jbts	STATUS,0
		jmp		Send_0
Send_1:
		nop									// translated_text
		bts		P_UART_TX,N_UART_TX			//1
		jmp		Send_Dly
Send_0:	
		btc		P_UART_TX,N_UART_TX			//0
		jmp		Send_Dly
Send_Dly:
		call	File_Delay_26us	
		dj		_R_UART_TX_CNT
		jmp		Uart_TxData
Stop:
		bts		P_UART_TX,N_UART_TX			//Stop translated_text
		call	File_Delay_26us
		call	File_Delay_26us
		//EI
		nop
		ret
__endasm;
}
//========================================
//Program name:File_Delay_26us
// translated_text translated_text : translated_text UARTcommunication translated_text delay
//========================================
void delay(void)
{
__asm;
File_Delay_26us:
		mov		a,@12
		mov		_R_UART_TX_DELAY,a
		jmp		Delay_26us_1
Delay_26us_1:
		dj		_R_UART_TX_DELAY
		jmp		Delay_26us_1
		ret
__endasm;
}
//======================================
//=============Main program===================
//======================================
void main()
{
//	DI();
	file_ClrRam();			// translated_text
	file_init();			//Initialize
//	EI();
	while(1)
	{
		CWDT();				// translated_text watchdog
		DI();				//24c02 translated_text
		file_read24C02();	// translated_text 24c02
		NOP();
		NOP();
		NOP();
		file_write24C02();	// translated_text 24c02
		NOP();
		NOP();
		NOP();
		file_read24C02();	// translated_text 24c02
		NOP();
		NOP();
		NOP();
		PORT6_1 = 1;

		R_UART_TX_BUF = 0x11;
		File_UART_TX();
		R_UART_TX_BUF = reg_temp1;
		File_UART_TX();	
		R_UART_TX_BUF = reg_temp2;
		File_UART_TX();	
		R_UART_TX_BUF = reg_temp3;
		File_UART_TX();	
		R_UART_TX_BUF = 0x55;
		File_UART_TX();	

		if((reg_temp1 == 0xab)&&(reg_temp2 == 0xcd)&&(reg_temp3 == 0xef))
		{
			PORT6_0 = 1;	//P60 translated_text
			reg_temp1 = 0;
			reg_temp2 = 0;
			reg_temp3 = 0;
		}
		else PORT6_0 = 0;
	}
}

