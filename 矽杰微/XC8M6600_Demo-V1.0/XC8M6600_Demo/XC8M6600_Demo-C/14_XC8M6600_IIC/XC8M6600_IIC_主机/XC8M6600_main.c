//*******************************************Disclaimer*******************************************//
/* translated_text ( translated_text : translated_text )reserved translated_text 、Function translated_text Description translated_text 。
 translated_text , translated_text , translated_text , translated_text 。
 translated_text Functiondemo, translated_text 。
 translated_text , translated_text , translated_text 。
 translated_text , translated_text 。 translated_text disable translated_text 。
 translated_text , translated_text , translated_text www.xjmcu.com。*/
//===================================================================================//
//Main frequency: 32M/4T
//IIC-DEMOFeature description:
//SDA-P60/P53
//SCL-P61/P54
//6600 translated_text master translated_text 24C02communication, write3 translated_text data translated_text data, translated_text consistentP50 translated_text
// translated_text : 125kHz(MAX:1MHz)
// translated_text : 1) translated_text data translated_text delay5ms translated_text write
// 2) translated_text pull-up translated_text 4.7K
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
	P6CON = 0x00;			//P6
	P7CON = 0x00;			//P7

    P5PH = 0xff;			//P5pull-up 0:enadle
	P6PH = 0xff;			//P6
	P7PH = 0xff;			//P7

	P5PD = 0xff;			//P5pull-down 0:enadle
	P6PD = 0xff;			//P6
	P7PD = 0xff;			//P7
//---------------------
	INTE1 = 0x00;			//TC0
	INTE0 = 0x0;			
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
	I2C_Init();				//IICInitialize
	EI();					//enable translated_text interrupt
	while(1)
	{
		CWDT();
		I2C_Write(0x00,0xaa,0x55,0xa5);	//address data1 data2 data3
		DelayMs(10);			//delay5ms
		IIC_Read(0x00);			//address
	}
}
