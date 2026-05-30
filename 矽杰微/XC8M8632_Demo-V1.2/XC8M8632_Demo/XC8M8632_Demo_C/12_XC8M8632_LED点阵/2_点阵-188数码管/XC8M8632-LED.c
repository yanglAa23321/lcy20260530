//*******************************************Disclaimer*******************************************//
/* translated_text ( translated_text : translated_text )reserved translated_text ¡¢Function translated_text Description translated_text ¡£
 translated_text , translated_text , translated_text , translated_text ¡£
 translated_text Functiondemo, translated_text ¡£
 translated_text , translated_text , translated_text ¡£
 translated_text , translated_text ¡£ translated_text disable translated_text ¡£
 translated_text , translated_text , translated_text www.xjmcu.com¡£*/
//===================================================================================//
//Main frequency: 16M/32T
//LED-DEMOFeature description:
//TC0interrupt128ms,P61 translated_text toggle
//LED translated_text 188 translated_text 123
//====================================
#include <XC8M8632.h>
#include "XJ_Define.h"
//====================================
const unsigned char SCAN_NUM_TAB[10] = {0x3f,0x06,0x5b,0x4f,0x66,0x6d,0x7d,0x07,0x7f,0x6f};
//-----------------------------
// G3 | F3 | D3 | B3 | A3
// E2 | D2 | B2 | A2 | C3
// F2 | C2 | B1 | C1 | E3
// G2 | | | |
//-----------------------------

//===================================
//interrupt
//===================================
void int_isr(void) __interrupt 
{    	
	__asm__("org 0x08");			//
//=========TC0interrupt===============
	if(TC0IF)						//
	{
		INTF1 = 0xfe;				//
		TC0C += 0x06;				//32/16 * 256 * (256-6) = 128000us
		bit_time_1ms = 1;
		PORT6_1 = !PORT6_1;		//P61
	}	 
}
//===================================
// translated_text RAM:00H~AFH
//===================================
void file_clrRam()
{
	for(RSR=0x00;RSR<0xAF;RSR++)	//
	{IAR = 0;}
	 IAR = 0;
}
//===================================
//Initialize
//===================================
void file_init(void)
{	
	WDTCON = 0x00;			//WDT
	TC0CON = 0x8f;			//TC0C ¢‘
	TC0C = 6;				//32/16 * 256 * (256-6) = 128ms
	
	PORT5 = 0;				//P5
	PORT6 = 0;				//P6
	P5CON = 0x00;			//P5
	P6CON = 0x00;			//P6

	P5PH = 0xff;			//P55-P50
	P5PD = 0xff;			//P55-P50
	P6PH = 0xff;			//P67-P60
	P6PD = 0xff;			//P67-P60
	
	INTE1 = 0x01;			//
	INTF1 = 0x0;			//
}

//===================================
//LED translated_text Initialize
//===================================
void led_BD_init()
{
	LEDCON = 0xa0;			//bit7:enable bit<6:5>:00-4*4,01-5*5,10-6*6,11-6*7¢‘
							//bit3:1-Fcpu 0-Fosc
							//bit<2:0>frequency division:000-8,001-16,010-32,011-64,100-128,101-256
							
	LEDDT = 0x3f;			//bit<6:0>: translated_text
	LEDRAM0 = 0;
	LEDRAM1 = 0;
	LEDRAM2 = 0;
	LEDRAM3 = 0;
	LEDRAM4 = 0;
	LEDRAM5 = 0;

}
//===================================
// translated_text
//===================================
void file_SMG_display()
{
	Reg_SMG_Bai.allBit	= SCAN_NUM_TAB[1];
	Reg_SMG_Shi.allBit	= SCAN_NUM_TAB[2];
	Reg_SMG_Ge.allBit	= SCAN_NUM_TAB[3];
}
//===================================
// translated_text
//===================================
void main (void)
{
	file_clrRam();					//
	file_init();					//
	led_BD_init();
	while(1)
	{
		EI();
		CWDT();
	//	if(bit_time_1ms)
		{
			bit_time_1ms = 0;
			file_led_scan();	
			file_SMG_display();
			led_num++;
			if(led_num == 10) led_num = 0;
		}	
	}
}

//===================================
//LED translated_text
//===================================
void file_led_scan(void)
{
	Reg_SMGBuff = 0;
	if(bit_A3) Reg_SMGBuff |= 0x01;
	if(bit_B3) Reg_SMGBuff |= 0x02;
	if(bit_D3) Reg_SMGBuff |= 0x04;
	if(bit_F3) Reg_SMGBuff |= 0x08;
	if(bit_G3) Reg_SMGBuff |= 0x10;
	LEDRAM0 = Reg_SMGBuff;

	Reg_SMGBuff = 0;
	if(bit_C3) Reg_SMGBuff |= 0x01;
	if(bit_A2) Reg_SMGBuff |= 0x02;
	if(bit_B2) Reg_SMGBuff |= 0x04;
	if(bit_D2) Reg_SMGBuff |= 0x08;
	if(bit_E2) Reg_SMGBuff |= 0x10;
	LEDRAM1 = Reg_SMGBuff;

	Reg_SMGBuff = 0;
	if(bit_E3) Reg_SMGBuff |= 0x01;
	if(bit_C1) Reg_SMGBuff |= 0x02;
	if(bit_B1) Reg_SMGBuff |= 0x04;
	if(bit_C2) Reg_SMGBuff |= 0x08;
	if(bit_F2) Reg_SMGBuff |= 0x10;
	LEDRAM2 = Reg_SMGBuff;

	Reg_SMGBuff = 0;
	if(bit_G2) Reg_SMGBuff  |= 0x10;
	LEDRAM3 = Reg_SMGBuff;

}		
