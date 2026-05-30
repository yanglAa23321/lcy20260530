#include "XC8M6600.h"
#include "XJ_Define.h"
//------------------------
unsigned char count;
//------------------------
void file_CMP()
{
//==============================================================================
//comparatorConfiguration1
// translated_text : translated_text compare translated_text
//comparatorpositive--P51
//comparatornegative--P52
//==============================================================================
/*
	P5CON = 0x06; //0:out 1:in
	P6AE = 0x00; //analog pin
	P5AE = 0x06; //
	DACON = 0x20; //bit7:DACenable
 //bit6:DACOUT-1:outputenable(P57) 0:outputdisable
 //bit5:CMPOE-comparatoroutput translated_text (P61)
	CMPCON0 = 0x80; //CMPenable translated_text
	CMPCON1 = 0x00; //bit7:compare translated_text toggle 0: translated_text toggle 1:toggle
 //bit<4:3>:00-P51,01-P63,10- translated_text ,11-DACVREF
 //bit<2:0>:000-P52,001-P65,010-P55,011-P56,
 // 100-P66,101-P67,110- translated_text ,111-DACVREF
*/
//==============================================================================
//comparatorConfiguration2
// translated_text : translated_text detectVDD translated_text
//comparatorpositive-- translated_text (VDD)
//comparatornegative--DACVREF
// translated_text : VDD = DACVREF/ translated_text
// translated_text : detectVDD translated_text 2.6V
//==============================================================================
/*
	P5CON = 0x00; //0:out 1:in
	P6AE = 0x00; //analog pin
	P5AE = 0x00; //
	DACON = 0xe0; //bit7:DACenable
 //bit6:DACOUT-1:outputenable(P57) 0:outputdisable
 //bit5:CMPOE-comparatoroutput translated_text (P61)
	VREFCAL = 0x00; // translated_text 1.2V~4.9V
	CMPCON0 = 0x87; //CMPenable translated_text
	CMPCON1 = 0x17; //bit7:compare translated_text toggle 0: translated_text toggle 1:toggle
 //bit<4:3>:00-P51,01-P63,10- translated_text ,11-DACVREF
 //bit<2:0>:000-P52,001-P65,010-P55,011-P56,
 // 100-P66,101-P67,110- translated_text ,111-DACVREF
*/
//==============================================================================
//comparatorConfiguration3
// translated_text : translated_text detectP61 translated_text
//comparatorpositive-- translated_text (P61)
//comparatornegative--DACVREF
// translated_text : P61 = DACVREF/ translated_text
// translated_text : detectP61 translated_text 2.6V
//==============================================================================
/*
	P6CON = 0x02; //0:out 1:in
	P6AE = 0x02; //analog pin

	DACON = 0xc0; //bit7:DACenable
 //bit6:DACOUT-1:outputenable(P57) 0:outputdisable
 //bit5:CMPOE-comparatoroutput translated_text (P61)
	VREFCAL = 0x00; // translated_text 1.2V~4.9V
	CMPCON0 = 0x87; //CMPenable translated_text
	CMPCON1 = 0x37; //bit7:compare translated_text toggle 0: translated_text toggle 1:toggle
 //bit<4:3>:00-P51,01-P63,10- translated_text ,11-DACVREF
 //bit<2:0>:000-P52,001-P65,010-P55,011-P56,
 // 100-P66,101-P67,110- translated_text ,111-DACVREF
*/
//==============================================================================
//comparatorConfiguration4
// translated_text : detectpin voltage(VDD translated_text , translated_text VDD > DACVREF translated_text )
//comparatorpositive-- translated_text (DACVREF)
//comparatornegative--P52
// translated_text : P52 translated_text = DACVREF * translated_text
// translated_text : detectP52pin voltage translated_text 0.6V
//==============================================================================

	P5CON = 0x04;		//0:out 1:in
	P5AE = 0x04;		//analog pin
	DACON = 0xe0;		//bit7:DACenable
						//bit6:DACOUT-1:outputenable(P57) 0:outputdisable
						//bit5:CMPOE-comparatoroutput translated_text (P61)
	VREFCAL = 0x00;		// translated_text 1.2V~4.9V
	CMPCON0 = 0x87;		//CMPenable translated_text
	CMPCON1 = 0x50;		//bit7:compare translated_text toggle 0: translated_text toggle 1:toggle
						//bit<4:3>:00-P51,01-P63,10- translated_text ,11-DACVREF
						//bit<2:0>:000-P52,001-P65,010-P55,011-P56,
						// 100-P66,101-P67,110- translated_text ,111-DACVREF

//==============================================================================
//comparatorConfiguration5
// translated_text : VDD translated_text
//comparatorpositive--P51
//comparatornegative-- translated_text (VDD)
// translated_text : compare translated_text = translated_text *VDD
// translated_text : 3V translated_text , compare translated_text 1.5V; 5V translated_text , compare translated_text 2.5V
//==============================================================================
/*
	P5CON = 0x02; //0:out 1:in
	P5AE = 0x02; //analog pin
	DACON = 0x20; //bit7:DACenable
 //bit6:DACOUT-1:outputenable(P57) 0:outputdisable
 //bit5:CMPOE-comparatoroutput translated_text (P61)
	VREFCAL = 0x00; // translated_text 1.2V~4.9V
	CMPCON0 = 0x87; //CMPenable translated_text
	CMPCON1 = 0x06; //bit7:compare translated_text toggle 0: translated_text toggle 1:toggle
 //bit<4:3>:00-P51,01-P63,10- translated_text ,11-DACVREF
 //bit<2:0>:000-P52,001-P65,010-P55,011-P56,
 // 100-P66,101-P67,110- translated_text ,111-DACVREF
*/
//==============================================================================
//comparatorConfiguration6
// translated_text : translated_text output
//comparatorpositive--P51
//comparatornegative--DACVREF
//==============================================================================
/*
	P5CON = 0x02; //0:out 1:in
	P5AE = 0x02; //analog pin
	DACON = 0xe0; //bit7:DACenable
 //bit6:DACOUT-1:outputenable(P57) 0:outputdisable
 //bit5:CMPOE-comparatoroutput translated_text (P61)
	VREFCAL = 0x00; // translated_text 1.2V~4.9V
	CMPCON0 = 0x80; //CMPenable translated_text
	CMPCON1 = 0x07; //bit7:compare translated_text toggle 0: translated_text toggle 1:toggle
 //bit<4:3>:00-P51,01-P63,10- translated_text ,11-DACVREF
 //bit<2:0>:000-P52,001-P65,010-P55,011-P56,
 // 100-P66,101-P67,110- translated_text ,111-DACVREF
*/	
}
