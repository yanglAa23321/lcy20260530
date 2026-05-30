//*******************************************Disclaimer*******************************************//
/* translated_text ( translated_text : translated_text )reserved translated_text ¡¢Function translated_text Description translated_text ¡£
 translated_text , translated_text , translated_text , translated_text ¡£
 translated_text Functiondemo, translated_text ¡£
 translated_text , translated_text , translated_text ¡£
 translated_text , translated_text ¡£ translated_text disable translated_text ¡£
 translated_text , translated_text , translated_text www.xjmcu.com¡£*/
//===================================================================================//
//Main frequency: 16M/4T
//LED-DEMOFeature description:
//TC0interrupt1ms,P61 translated_text toggle
//LED translated_text 0~9
//==========================================
#include <XC8M8632.h>
#include "XJ_Define.h"
//==========================================
// 0 1 2 3 4 5 6 7 8 9
const unsigned char LEDRAM0_NUM[10] = {0x1c,0x08,0x1c,0x3e,0x06,0x3c,0x1c,0x3e,0x1c,0x1c};//0~9
const unsigned char LEDRAM1_NUM[10] = {0x32,0x18,0x22,0x04,0x0a,0x20,0x22,0x22,0x22,0x22};//0~9
const unsigned char LEDRAM2_NUM[10] = {0x2a,0x28,0x02,0x0c,0x12,0x38,0x3c,0x04,0x1c,0x22};//0~9
const unsigned char LEDRAM3_NUM[10] = {0x26,0x08,0x0c,0x02,0x3e,0x04,0x22,0x04,0x22,0x1e};//0~9
const unsigned char LEDRAM4_NUM[10] = {0x22,0x08,0x10,0x20,0x02,0x04,0x22,0x04,0x22,0x22};//0~9
const unsigned char LEDRAM5_NUM[10] = {0x1c,0x3e,0x3e,0x1c,0x02,0x38,0x1c,0x04,0x1c,0x1c};//0~9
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
		TC0C += 0x06;				//1/2 * 8 * (256-6) = 1000us
		bit_time_1ms = 1;
		io_ledOut = !io_ledOut;		//P61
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
	TC0C = 6;				//4/16 * 8 * (256-6) = 500us
	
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
//LEDInitialize
//===================================
void led_BD_init()
{
	LEDCON = 0xa0;			//bit7:enable bit<6:5>:00-4*4,01-5*5,10-6*6,11-7*7¢‘
							//bit3:1-Fcpu 0-Fosc
							//bit<2:0>frequency division:000-8,001-16,010-32,011-64,100-128,101-256
							
	LEDDT = 0x7f;			//bit<6:0>: translated_text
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
void main(void)
{
	file_clrRam();			//
	file_init();			//
	led_BD_init();
	while(1)
	{
		EI();
		CWDT();
		if(bit_time_1ms)
		{
			bit_time_1ms = 0;	
			LEDRAM0 = LEDRAM0_NUM[led_num];
			LEDRAM1 = LEDRAM1_NUM[led_num];
			LEDRAM2 = LEDRAM2_NUM[led_num];
			LEDRAM3 = LEDRAM3_NUM[led_num];
			LEDRAM4 = LEDRAM4_NUM[led_num];
			LEDRAM5 = LEDRAM5_NUM[led_num];
			led_num++;
			if(led_num == 10) led_num = 0;
		}	
	}
}	
