//*******************************************Disclaimer*******************************************//
/* translated_text ( translated_text : translated_text )reserved translated_text 、Function translated_text Description translated_text 。
 translated_text , translated_text , translated_text , translated_text 。
 translated_text Functiondemo, translated_text 。
 translated_text , translated_text , translated_text 。
 translated_text , translated_text 。 translated_text disable translated_text 。
 translated_text , translated_text , translated_text www.xjmcu.com。*/
//===================================================================================//
//Main frequency: 16M/4T
//SLEEP-DEMOFeature description:
//TC0interrupt1ms,P70 translated_text toggle
//P50 translated_text inputpull-up, translated_text wake up, translated_text , translated_text
// translated_text 0.6uA@5V
// translated_text :1) translated_text , translated_text ;
// 2) translated_text (input translated_text pull-up translated_text pull-down, outputdisable translated_text pull-down);
// 3) translated_text ;
// 4) translated_text manualdisableFunction translated_text , translated_text CMP、PWM、ADC translated_text ;
// 5) translated_text PxICIE=1 translated_text wake up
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
		PORT7_0 = !PORT7_0;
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
	TC0C = 6;				//(256-TC0C) * 1/Fcpu * TC0frequency division
	TC0CON = 0x8b;			//
//---------------------
	PORT5 = 0x00;			//P5 translated_text output translated_text
	PORT6 = 0x00;			//P6
	PORT7 = 0x00;			//P7

	P5CON = 0x01;			//P5 translated_text output 0:out 1:in
	P6CON = 0x00;			//P6
	P7CON = 0x00;			//P7

    P5PH = 0xfe;			//P5pull-up 0:enadle
	P6PH = 0xff;			//P6
	P7PH = 0xff;			//P7

	P5PD = 0xff;			//P5pull-down 0:enadle
	P6PD = 0xff;			//P6
	P7PD = 0xff;			//P7
//---------------------
	INTE1 = 0x01;			//bit0:TC0interrupt
	INTE0 = 0x00;			//
	INTF1 = 0;
	INTF0 = 0;
}	
//===================================
// translated_text detect translated_text
//===================================
void file_scanKey()
{
  	if(((io_key)&&(!bit_keyPress))||((!io_key)&&(bit_keyPress)))
  	{
  		reg_keyCont = 0;
  	}
	if(++reg_keyCont >= 10)
  	{
    	reg_keyCont = 0;			//; translated_text
    	if(!io_key)
    	{
			bit_keyPress = 1;		//; translated_text flag bit
		}
		else
			bit_keyPress = 0;		//; translated_text flag bit
  	}
} 
//===================================
// translated_text
// translated_text , led translated_text , translated_text led translated_text
//===================================
void file_keyDeal()
{
	if(bit_keyPress)
	{
		if(!bit_keyPress_deal) // translated_text
		{
			bit_keyPress_deal = 1;
			if(bit_modeOpen)
			{
				bit_modeOpen = 0;
				io_led2Out = 0;
			}
			else
			{
				bit_modeOpen = 1;
				io_led2Out = 1;			
			}	
		}
	}
	else	//bit_keyPress=0
	{
		bit_keyPress_deal = 0;
	}
} 	 
//===================================
// translated_text
//===================================
void file_SLEEP()
{
	if((io_key)&&(!bit_keyPress)&&(!bit_modeOpen))
	{
		reg_sleep_cnt++;
		if(reg_sleep_cnt >= 50) //
		{
			reg_sleep_cnt = 0; 
//---------------------------------
			P5IWE = 0x01;		//P50 translated_text wake up
		//	P6IWE = 0X08; //P63 translated_text wake up
		//	P7IWE = 0X02; //P71 translated_text wake up
			WDTCON = 0x00; 
			INTF0 = 0;
			INTF1 = 0;
			DI();				//disablewake up translated_text interrupt
			SLEEP();
			NOP(); 
			NOP();
			NOP();
			NOP();
			CWDT();
//------------ translated_text wake up-------------
			INTF0 = 0;			// translated_text , translated_text
			INTF1 = 0;
			EI();
		}
	}
	else	reg_sleep_cnt = 0;
}
//===================================
//MAINMain program
//===================================
void main()
{
	file_clrRam();			// translated_text RAM
	file_init();			//io translated_text Initialize
	EI();					//enable translated_text interrupt
	while(1)
	{
		CWDT();
		file_scanKey();
		file_keyDeal();
		file_SLEEP();
	}
}
