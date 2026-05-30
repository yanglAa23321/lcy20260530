//*******************************************Disclaimer*******************************************//
/* translated_text ( translated_text : translated_text )reserved translated_text 、Function translated_text Description translated_text 。
 translated_text , translated_text , translated_text , translated_text 。
 translated_text Functiondemo, translated_text 。
 translated_text , translated_text , translated_text 。
 translated_text , translated_text 。 translated_text disable translated_text 。
 translated_text , translated_text , translated_text www.xjmcu.com。*/
//===================================================================================//
//Main frequency: 16M/4T
//EXINT-DEMOFeature description:
//TC0interrupt100us,P70 translated_text toggle
// translated_text interrupt0:P50/P54,interruptP71 translated_text
// translated_text interrupt1:P60/P65,interruptP52 translated_text
//=======================================
#include "XC8M6600.h" 
#include "XJ_Define.h"
//=======================================

//===================================
// translated_text Initialize
//===================================
void file_INT()
{
	//------ translated_text interrupt--------
	EXINTCON = 0xf4;		//bit<7:6>:EXINT1mode 00:disable 01:rising edge 10:falling edge 11:level translated_text
							//bit<5:4>:EXINT0mode 00:disable 01:rising edge 10:falling edge 11:level translated_text
							//bit3:EX1 translated_text 0:P60 1:P65
							//bit2:EX0 translated_text 0:P50 1:P54
	//------interruptenable--------
	INTE1 = 0x0C;			//bit0:TC0interrupt
	INTE0 = 0x40;			//
	INTF1 = 0;
	INTF0 = 0;
	DI();
}
