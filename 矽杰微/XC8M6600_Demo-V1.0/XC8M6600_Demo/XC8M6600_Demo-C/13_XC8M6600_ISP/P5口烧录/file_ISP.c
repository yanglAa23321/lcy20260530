//*******************************************Disclaimer*******************************************//
/* translated_text ( translated_text : translated_text )reserved translated_text ¡¢Function translated_text Description translated_text ¡£
 translated_text , translated_text , translated_text , translated_text ¡£
 translated_text Functiondemo, translated_text ¡£
 translated_text , translated_text , translated_text ¡£
 translated_text , translated_text ¡£ translated_text disable translated_text ¡£
 translated_text , translated_text , translated_text www.xjmcu.com¡£*/
//===================================================================================//
//Main frequency: 16M/4T
//ISP-DEMOFeature description:
//TC0interrupt1ms,P70 translated_text toggle
// translated_text , translated_text interrupt0wake up
//P54: receive translated_text , translated_text input, translated_text interruptrising edge translated_text
//P53: translated_text receivedata translated_text 0x4321
//data translated_text enableISPmode, translated_text , P53/54 translated_text Configuration translated_text ;
//data translated_text disableISPmode, translated_text , translated_text P53/54 translated_text ;

// translated_text : 1) translated_text optionConfiguration translated_text ¡¾ translated_text ¡¿mode, translated_text ¡¾P53/P54 translated_text ¡¿,
// translated_text Configuration, translated_text ¡¾ translated_text ¡¿ translated_text Configuration translated_text ¡¾ translated_text ¡¿ translated_text ¡£
// 2) translated_text P53¡¢P54¡¢GND translated_text 3 translated_text , translated_text VDD(3V~5V), translated_text VDD, translated_text ¡£
// 3) translated_text ¡£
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
		TC0C += 0x6;
		PORT7_0 = !PORT7_0;
	}
	//------EX0interrupt---------
	if(EX0IF)				//bit3:EX0IF translated_text 0
	{
		INTF0 = 0xf7;
		PORT7_1 = !PORT7_1;

		reg_ISP_Dat <<= 1;
		if(IO_ISP_DAT)	reg_ISP_Dat = reg_ISP_Dat + 1;	//1
		else reg_ISP_Dat = reg_ISP_Dat + 0;				//0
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
	MTP_POWER = 1;
	VDD_POWER = 1;
	TC0C = 0x6;				//(256-TC0C) * 1/Fcpu * TC0frequency division
	TC0CON = 0x8b;			//bit5=0,P62 translated_text output translated_text
//---------------------
	PORT5 = 0x00;			//P5 translated_text output translated_text
	PORT6 = 0x00;			//P6
	PORT7 = 0x00;			//P7

	P5CON = 0x18;			//P5 translated_text output 0:out 1:in
	P6CON = 0x00;			//P6
	P7CON = 0x00;			//P7

    P5PH = 0xff;			//P5pull-up 0:enadle
	P6PH = 0xff;			//P6
	P7PH = 0xff;			//P7

	P5PD = 0xff;			//P5pull-down 0:enadle
	P6PD = 0xff;			//P6
	P7PD = 0xff;			//P7
//---------------------
	EXINTCON = 0x14;		//EX0rising edge, P54
//---------------------
	INTE1 = 0x01;			//bit0:TC0interrupt
	INTE0 = 0x08;			//bit3:EX0interrupt
	INTF1 = 0;
	INTF0 = 0;
}	
 	 
//===================================
//ISP translated_text
//===================================
void file_ISP()
{
	if(reg_ISP_Dat == 0x4321)
	{	
		E2PCON = 0x60;		// translated_text ISPmode
		E2PDATH = 0xC5;
		E2PDATL = 0x3A;	
		PORT5_1 = 1;
		NOP();
		NOP();
		PORT5_1 = 0;
		delayMs(200);		// translated_text 1s
		delayMs(200);
	}
	else
	{
		E2PCON = 0x00;		//disableISPmode
		E2PDATH = 0x0;
		E2PDATL = 0x0;
	}
}
//===================================
// translated_text
//===================================
void file_SLEEP()
{
	if(!bit_modeOpen)			//
	{
		reg_sleep_cnt++;
		if(reg_sleep_cnt >= 50) //
		{
			reg_sleep_cnt = 0; 
	//---------------------------------
			DI();				//disablewake up translated_text interrupt
			INTF0 = 0;
			INTF1 = 0;
		//--------------------
			WDTCON = 0x01;		//bit0:EX0wake up
		//--------------------
		//	PORT6_4 = 1;
			SLEEP();
			NOP(); 
			NOP();
			NOP();
			NOP();
		//	PORT6_4 = 0;
			CWDT();
	//------------ translated_text wake up-------------
			bit_modeOpen = 1;
			INTF0 = 0;			// translated_text , translated_text
			INTF1 = 0;
			EI();	
		}
	}
	else reg_sleep_cnt = 0; 	
}
//===================================
//MAINMain program
//===================================
void main()
{
	file_clrRam();				// translated_text RAM
	file_init();				//io translated_text Initialize
	EI();						//enable translated_text interrupt
	while(1)
	{
		CWDT();
		file_SLEEP();
		file_ISP();
	}
}

//===================================
//delaydelay
//===================================
void delayUs(unsigned char Time)
{
	unsigned char a;
	for(a = 0;a < Time;a++)
	{
		NOP();
		NOP();
		NOP();
		NOP();
		NOP();
		NOP();
		NOP();
		NOP();
		NOP();
		NOP();
	}
}             
void delayMs(unsigned char Time)
{
	unsigned char a,b;
	for(a = 0;a < Time;a++)
	{
		for(b = 0;b < 5;b++)
		{
		 	delayUs(99); 
		}
	}
}
