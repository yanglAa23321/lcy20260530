#include "XC8M8632.h" 
#include "XJ_Define.h"
//==============================================================================
unsigned char reg_count1,reg_count2;
volatile unsigned char reg_CMP_L;
volatile unsigned char reg_CMP_H;			//CMP-TC0capturedatatemporary buffer16 translated_text

bit8	flag_mode;
reg8	flag_key;
//==============================================================================
//CAPInitialize
//capturemode: capture translated_text
//optional2 translated_text trigger method: rising edge¡¢falling edge
// translated_text : capture translated_text = captured value * 1/Fosc
//==============================================================================
void file_CAP()
{
	TC0C = 0;
	TC0CON = 0x8f;		//bit5=0,P62 translated_text output translated_text
//---------------------------
//comparatorpositive--P51
//comparatornegative--1/2VREF
//---------------------------
	PORT5 = 0x00;
	P5CON = 0x02;		//in
	P5AE = 0x02;		//analog pin
	ADCON1 = 0x02;		//bit<2:0>:000-VDD,001-2V,010-3V,011-4V,111-P62input
	CMPCON0 = 0x80;		//CMPenable translated_text
	CMPCON1 = 0x8f;		//67output translated_text toggle
						//bit<4:3>+:00- translated_text ,01-P51,10-P53,11-1/2VREF
						//bit<2:0>-:000-P66,001-P67,010-P50,011-P65,
						// 100-P64,101-P62,110- translated_text ,111-1/2VREF
	EXINTCON = 0x02;	//bit<7:6>:EXINT1mode 00:disable 01:rising edge 10:falling edge 11:level translated_text
						//bit<5:4>:EXINT0mode 00:disable 01:rising edge 10:falling edge 11:level translated_text
						//bit3:PWM2duty cycleinterrupt translated_text
						//bit2:TC0capture translated_text 0:INT0(P60) 1:INT1(P50)
						//bit1:1:CMPOUT translated_text capture translated_text 0:disable
						//bit0:1:INT0/1 translated_text capture translated_text 0:disable
}
//==============================================================================
// translated_text
//==============================================================================
void file_discharge (void)
{
	P5CON = 0x00;	
	PORT6_5 = 1;
	PORT5_1 = 0;
	delay();
	delay();
	delay();
	delay();
	delay();
	delay();
	delay();
	delay();
	delay();
	delay();
	delay();
	delay();
	P5CON = 0x02;		//P51input
	TC0C = 0X00;
	TC0PTEN = 0;		// translated_text frequency divisionclear translated_text
	TC0PTEN = 1;
}
