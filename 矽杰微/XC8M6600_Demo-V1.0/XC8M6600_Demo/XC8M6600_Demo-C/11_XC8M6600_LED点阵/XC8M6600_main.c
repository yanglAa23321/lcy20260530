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
//
//===================================
#include "XC8M6600.h"
#include "XJ_Define.h"	
//===================================
//Interrupt service routine
//===================================
void int_isr(void) __interrupt
{   
	__asm__("org 0x08");	//interrupt translated_text address
	//------TC0interrupt---------
	if(TC0IF)				//bit0:TC0IF translated_text 0
	{
		INTF1 = 0xfe;
	//	TC0C += 6;
		PORT7_0 = !PORT7_0;
	}	
}	
//===================================
//Initialize RAM:00H~FFH
//===================================
void file_clrRam()
{
	for(RSR = 0x00;RSR < 0xFF;RSR++)	//clear BANK0 RAM
	{IAR = 0;}
	 IAR = 0;
}
//===================================
//Port initialization
//===================================
void file_init(void)
{	
	DI();
	WDTCON = 0;				//close WDT
	TC0CON = 0x00;			//bit5=0,P62 translated_text output translated_text
	MTP_POWER = 1;
	VDD_POWER = 1;
//---------------------
	PORT5 = 0x00;			//P5 translated_text output translated_text
	PORT6 = 0x00;			//P6
	PORT7 = 0x00;			//P7

	P5CON = 0x00;			//P5 translated_text output 0:out 1:in
	P6CON = 0x00;			//P6
	P7CON = 0x00;			//P7

    P5PH = 0xff;			//P5pull-up 0:enadle
	P6PH = 0xff;			//P6
	P7PH = 0xff;			//P7

	P5PD = 0xff;			//P5pull-down 0:enadle
	P6PD = 0xff;			//P6
	P7PD = 0xff;			//P7
//---------------------
	INTE1 = 0x00;			//TC0
	INTE0 = 0x0;			//
	INTF1 = 0;
	INTF0 = 0;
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
//LED translated_text
//===================================
//-----------------------------
// G3 | F3 | D3 | B3 | A3
// E2 | D2 | B2 | A2 | C3
// F2 | C2 | B1 | C1 | E3
// G2 | | | |
//-----------------------------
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
//===================================
//MAINMain program
//===================================
void main()
{
	file_clrRam();			// translated_text RAM
	file_init();			//io translated_text Initialize
	led_BD_init();
	EI();					//enable translated_text interrupt
	while(1)
	{
		CWDT();	
		file_SMG_display();
		file_led_scan();	
		led_num++;
		if(led_num == 10) led_num = 0;
		NOP();
		NOP();
	}
}
