//*******************************************Disclaimer*******************************************//
/* translated_text ( translated_text : translated_text )reserved translated_text 、Function translated_text Description translated_text 。
 translated_text , translated_text , translated_text , translated_text 。
 translated_text Functiondemo, translated_text 。
 translated_text , translated_text , translated_text 。
 translated_text , translated_text 。 translated_text disable translated_text 。
 translated_text , translated_text , translated_text www.xjmcu.com。*/
//===================================================================================//
//Main frequency: 16M/4T
//Timer-DEMOFeature description:
//TC0interrupt100us,P70 translated_text toggle
//TC1interrupt1ms,P71 translated_text toggle
//TC2interrupt1ms,P52 translated_text toggle
//TC3interrupt8bit-250s,16bit-1ms,P53 translated_text toggle
//=======================================
#include "XC8M6600.h" 
#include "XJ_Define.h"
//=======================================

//===================================
// translated_text Initialize
//===================================
void file_Timer()
{
	//------TC0Initialize-----
	//TC0 translated_text =(256- translated_text )* translated_text frequency division * 1/Fcpu 1 translated_text period2uS
	TC0C = 0;				//(256-156)*4/16M*4=100us
	TC0CON = 0xCC;			// translated_text TC0period translated_text 131,072mS, translated_text 100RPM, interrupt translated_text

	//-----TC1Initialize-----
	//TC1/TC2 translated_text = PRD * translated_text frequency division * 1/Fosc
	TC1PRDL = 0xa0;			//PRD translated_text 8 translated_text fa0=4000
	TC1PRDTH = 0xf0;		//PRD translated_text 4 translated_text 4000*4*1/16M=1ms
	TC1CON = 0x80;			//bit4:0:Fosc 1:ILRC 32M-125uS

	//-----TC2Initialize-- translated_text PWM---
//	TC2PRDL = 0xa0; //PRD translated_text 8 translated_text
//	TC2PRDTH = 0xf0; //PRD translated_text 4 translated_text 4000*4*1/16M=1ms
//	TC2CON = 0x89; //bit4:0:Fosc 1:ILRC

	//-----TC3Initialize-----
	//16bit:TC3 = (65536-TC3C) * 1/Fosc * frequency division
	// translated_text TC0 translated_text Configuration: 16 translated_text mode, 1:16frequency division, 1MHz translated_text
	TC3CH = 0x0;			// translated_text 8 translated_text
	TC3CL = 0x0;			// translated_text 8 translated_text
	TC3CON = 0x9C;			//16 translated_text mode, 1:16frequency division, Fosc translated_text ( translated_text TC0consistent)
}
