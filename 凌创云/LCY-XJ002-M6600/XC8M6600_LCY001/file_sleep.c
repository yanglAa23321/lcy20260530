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
// translated_text
//===================================
void file_SLEEP()
{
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
