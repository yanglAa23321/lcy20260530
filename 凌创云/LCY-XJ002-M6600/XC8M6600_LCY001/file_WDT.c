//*******************************************Disclaimer*******************************************//
/* translated_text ( translated_text : translated_text )reserved translated_text 、Function translated_text Description translated_text 。
 translated_text , translated_text , translated_text , translated_text 。
 translated_text Functiondemo, translated_text 。
 translated_text , translated_text , translated_text 。
 translated_text , translated_text 。 translated_text disable translated_text 。
 translated_text , translated_text , translated_text www.xjmcu.com。*/
//===================================================================================//
//Main frequency: 16M/4T
//WDT-DEMOFeature description:
// translated_text option translated_text enablewatchdogenable
//watchdogwake up translated_text
// translated_text : 5.3uA@5V
//watchdogwake up( translated_text ) translated_text = option translated_text * frequency division * translated_text
//===================================
#include "XC8M6600.h"
#include "XJ_Define.h"
//===================================

//================================================
// translated_text
//wake up translated_text = option translated_text * frequency division * translated_text
//================================================
void file_WDTWake_slep()
{		
	CWDT();
	WDTCON = 0x80;		//bit<6:5>:00:2frequency division 01:4frequency division 10:8frequency division 11:16frequency division
	DI();
	SLEEP();			//wake up translated_text , SLEEP translated_text
	NOP();
	NOP();
}
