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
//TC0interrupt,1ms,P61 translated_text toggle
//LED translated_text 1234
//==========================================
#include <XC8M8632.h>
#include "XJ_Define.h"
//==========================================
const unsigned char SCAN_NUM_TAB[10] = {0x3f,0x06,0x5b,0x4f,0x66,0x6d,0x7d,0x07,0x7f,0x6f};//,0x77,0x7c,0x39,0x5e,0x79,0x71};//0~F
//-----------------------------
// | K8 | D3 | D1 | C1 | G1 | F1 | A1
// |K11 |K12 | C2 | G2 | F2 | A2 | B1
// | K1 | E3 | G3 | F3 | | B2 | E1
// | | D4 | A3 | C3 | B3 | E2 | K10
// | K9 | F4 | C4 | E4 | K3 | D2 | K4
// | A4 | B4 | G4 | K7 | K2 | K6 | K5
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
//LED translated_text Initialize
//===================================
void led_BD_init()
{
	LEDCON = 0xe0;				 	//bit7:1enable bit<6:5>:00-4*4,01-5*5,10-6*6,11-6*7¢‘
									//bit3:1-Fcpu 0-Fosc
									//bit<2:0>frequency division:000-8,001-16,010-32,011-64,100-128,101-256
								
	LEDDT = 0x3f;					//bit<6:0>: translated_text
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
	Reg_SMG_Qian.allBit = SCAN_NUM_TAB[1];
	Reg_SMG_Bai.allBit	= SCAN_NUM_TAB[2];
	Reg_SMG_Shi.allBit	= SCAN_NUM_TAB[3];
	Reg_SMG_Ge.allBit	= SCAN_NUM_TAB[4];

	Reg_SMG_Bz1.allBit	= 0;
	Reg_SMG_Bz2.allBit	= 0;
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
		if(bit_time_1ms)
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
	if(bit_A4) Reg_SMGBuff |= 0x01;
	if(bit_F1) Reg_SMGBuff |= 0x02;
	if(bit_G1) Reg_SMGBuff |= 0x04;
	if(bit_C1) Reg_SMGBuff |= 0x08;
	if(bit_D1) Reg_SMGBuff |= 0x10;
	if(bit_D3) Reg_SMGBuff |= 0x20;
	if(bit_K8) Reg_SMGBuff |= 0x40;
	LEDRAM0 = Reg_SMGBuff;

	Reg_SMGBuff = 0;
	if(bit_B1) Reg_SMGBuff  |= 0x01;
	if(bit_A2) Reg_SMGBuff  |= 0x02;
	if(bit_F2) Reg_SMGBuff  |= 0x04;
	if(bit_G2) Reg_SMGBuff  |= 0x08;
	if(bit_C2) Reg_SMGBuff  |= 0x10;
	if(bit_K12) Reg_SMGBuff |= 0x20;
	if(bit_K11) Reg_SMGBuff |= 0x40;
	LEDRAM1 = Reg_SMGBuff;

	Reg_SMGBuff = 0;
	if(bit_E1) Reg_SMGBuff |= 0x01;
	if(bit_B2) Reg_SMGBuff |= 0x02;
	if(bit_F3) Reg_SMGBuff |= 0x08;
	if(bit_G3) Reg_SMGBuff |= 0x10;
	if(bit_E3) Reg_SMGBuff |= 0x20;
	if(bit_K1) Reg_SMGBuff |= 0x40;
	LEDRAM2 = Reg_SMGBuff;

	Reg_SMGBuff = 0;
	if(bit_K10) Reg_SMGBuff |= 0x01;
	if(bit_E2) Reg_SMGBuff  |= 0x02;
	if(bit_B3) Reg_SMGBuff  |= 0x04;
	if(bit_C3) Reg_SMGBuff  |= 0x08;
	if(bit_A3) Reg_SMGBuff  |= 0x10;
	if(bit_D4) Reg_SMGBuff  |= 0x20;
	LEDRAM3 = Reg_SMGBuff;

	Reg_SMGBuff = 0;
	if(bit_K4) Reg_SMGBuff |= 0x01;
	if(bit_D2) Reg_SMGBuff |= 0x02;
	if(bit_K3) Reg_SMGBuff |= 0x04;
	if(bit_E4) Reg_SMGBuff |= 0x08;
	if(bit_C4) Reg_SMGBuff |= 0x10;
	if(bit_F4) Reg_SMGBuff |= 0x20;
	if(bit_K9) Reg_SMGBuff |= 0x40;
	LEDRAM4 = Reg_SMGBuff;

	Reg_SMGBuff = 0;
	if(bit_K5) Reg_SMGBuff |= 0x01;
	if(bit_K6) Reg_SMGBuff |= 0x02;
	if(bit_K2) Reg_SMGBuff |= 0x04;
	if(bit_K7) Reg_SMGBuff |= 0x08;
	if(bit_G4) Reg_SMGBuff |= 0x10;
	if(bit_B4) Reg_SMGBuff |= 0x20;
	if(bit_A4) Reg_SMGBuff |= 0x40;
	LEDRAM5 = Reg_SMGBuff;
}	
