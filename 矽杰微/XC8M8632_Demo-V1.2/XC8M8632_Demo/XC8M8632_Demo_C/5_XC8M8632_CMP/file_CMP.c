#include "XC8M8632.h"
#include "XJ_Define.h"
//------------------------
unsigned char reg_delayT;
//------------------------
void file_CMP()
{
//==============================================================================
//comparatorConfiguration1
// translated_text : translated_text compare translated_text
//comparatorpositive--P51
//comparatornegative--P66
//==============================================================================
/*
	P5CON = 0x02; //0:out 1:in
	P6CON = 0x40; //0:out 1:in
	P6AE = 0x40; //
	P5AE = 0x02; //
	ADCON1 = 0x00; //bit<2:0>:000-VDD,001-2V,010-3V,011-4V,111-P62input
	CMPCON0 = 0x80; //CMPenable translated_text
	CMPCON1 = 0x88; //67output translated_text toggle
 //bit<4:3>:00- translated_text ,01-P51,10-P53,11-1/2VREF
 //bit<2:0>:000-P66,001-P67,010-P50,011-P65,
 // 100-P64,101-P62,110- translated_text ,111-1/2VREF
*/
//==============================================================================
//comparatorConfiguration2
// translated_text : translated_text detectVDD translated_text
//comparatorpositive-- translated_text (VDD translated_text )
//comparatornegative--1/2VREF(2V)
// translated_text : VDD = 1/2VREF/ translated_text
// translated_text : detectVDD translated_text 4V = 1/(1/4)
// translated_text : VDD > VREF
//==============================================================================

	P5CON = 0x00;		//0:out 1:in
	P6AE = 0x00;		//
	P5AE = 0x00;		//analog pin
	ADCON1 = 0x01;		//bit<2:0>:000-VDD,001-2V,010-3V,011-4V,111-P62input
	CMPCON0 = 0x95;		//CMPenable translated_text
	CMPCON1 = 0x87;		//67output translated_text toggle
						//bit<4:3>:00- translated_text ,01-P51,10-P53,11-1/2VREF
						//bit<2:0>:000-P66,001-P67,010-P50,011-P65,
						// 100-P64,101-P62,110- translated_text ,111-1/2VREF

//==============================================================================
//comparatorConfiguration3
// translated_text : translated_text detectP61 translated_text
//comparatorpositive-- translated_text (P61)
//comparatornegative--1/2VREF
// translated_text : P61 translated_text = 1/2VREF/ translated_text
// translated_text : detectP61 translated_text 4V
//==============================================================================
/*
	P6CON = 0x02; //0:out 1:in
	P6AE = 0x02; //
	P5AE = 0x0; //analog pin
	ADCON1 = 0x03; //bit<2:0>:000-VDD,001-2V,010-3V,011-4V,111-P62input
	CMPCON0 = 0x87; //CMPenable translated_text
	CMPCON1 = 0xa7; //67output translated_text toggle
 //bit<4:3>:00- translated_text ,01-P51,10-P53,11-1/2VREF
 //bit<2:0>:000-P66,001-P67,010-P50,011-P65,
 // 100-P64,101-P62,110- translated_text ,111-1/2VREF

*/
//==============================================================================
//comparatorConfiguration4
// translated_text : VDD translated_text
//comparatorpositive--P51
//comparatornegative-- translated_text (VDD)
// translated_text : compare translated_text = translated_text *VDD
// translated_text : 3V translated_text , compare translated_text 1.5V; 5V translated_text , compare translated_text 2.5V
//==============================================================================
/*
	P5CON = 0x02; //0:out 1:in
	P6AE = 0x00; //
	P5AE = 0x02; //analog pin
	ADCON1 = 0x00; //bit<2:0>:000-VDD,001-2V,010-3V,011-4V,111-P62input
	CMPCON0 = 0x87; //CMPenable translated_text
	CMPCON1 = 0x8e; //67output translated_text toggle
 //bit<4:3>:00- translated_text ,01-P51,10-P53,11-1/2VREF
 //bit<2:0>:000-P66,001-P67,010-P50,011-P65,
 // 100-P64,101-P62,110- translated_text ,111-1/2VREF
*/
//==============================================================================
//comparatorConfiguration5
// translated_text : translated_text output
//comparatorpositive--P51
//comparatornegative--1/2VREF
//==============================================================================
/*
	P5CON = 0x02; //0:out 1:in
	P6AE = 0x00; //
	P5AE = 0x02; //analog pin
	ADCON1 = 0x03; //bit<2:0>:000-VDD,001-2V,010-3V,011-4V,111-P62input
	CMPCON0 = 0x80; //CMPenable translated_text
	CMPCON1 = 0x8f; //67output translated_text toggle
 //bit<4:3>:00- translated_text ,01-P51,10-P53,11-1/2VREF
 //bit<2:0>:000-P66,001-P67,010-P50,011-P65,
 // 100-P64,101-P62,110- translated_text ,111-1/2VREF
*/		
}
