//*******************************************Disclaimer*******************************************//
/* translated_text ( translated_text : translated_text )reserved translated_text 、Function translated_text Description translated_text 。
 translated_text , translated_text , translated_text , translated_text 。
 translated_text Functiondemo, translated_text 。
 translated_text , translated_text , translated_text 。
 translated_text , translated_text 。 translated_text disable translated_text 。
 translated_text , translated_text , translated_text www.xjmcu.com。*/
//===================================================================================//
//Main frequency: 16M/4T
//PWM-DEMOFeature description:
//TC0interrupt1ms,P70 translated_text toggle
//TC1interrupt500us,P71 translated_text toggle
//TC2interrupt100us,P50 translated_text toggle
//PWM7duty cycleinterrupt500us,P51 translated_text toggle(PWM7 translated_text outputPWM, translated_text input)

//PWM1:P60/66,period100us,duty cycle20us
//PWM2:P61/67,period100us,duty cycle40us
//PWM3:P65/55,period100us,duty cycle60us

//PWM4:P62/51,period500us,duty cycle375us
//PWM5:P63/52,period500us,duty cycle250us
//PWM6:P64/50,period500us,duty cycle125us
//PWM7:P57/54,period500us,duty cycle100us

//IPWM1/IPWM4 translated_text enable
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
		bit_time_1ms = 1;
		TC0C += 0x6;
		PORT7_0 = !PORT7_0;
	}
	//------TC1interrupt---------
	if(TC1IF)				//bit1:TC1IF translated_text 0
	{
		INTF1 = 0xfd;
		PORT7_1 = !PORT7_1;
	}
	//------TC2interrupt---------
	if(TC2IF)				//bit2:TC2IF translated_text 0
	{
		INTF1 = 0xfb;
		PORT5_0 = !PORT5_0;
	}
	//------PWM7duty cycleinterrupt--
	if(PWM7DTIF)			//bit7:PWM7DTIF translated_text 0
	{
		INTF0 = 0x7f;
		PORT5_1 = !PORT5_1;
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
	MTP_POWER = 1;
	VDD_POWER = 1;
	TC0C = 0x6;				//(256-TC0C) * 1/Fcpu * TC0frequency division
							//(256-6)*4/16M*16=1ms
	TC0CON = 0x8b;			//bit5=0,P62 translated_text output translated_text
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
	INTE1 = 0x07;			//bit2:TC2interrupt bit1:TC1interrupt bit0:TC0interrupt
	INTE0 = 0x80;			//bit7:PWM7duty cycleinterrupt
	INTF1 = 0;
	INTF0 = 0;
}
//============================================================
//PWM1:P60/66,PWM2:P61/67,PWM3:P65/55
//PWM4:P62/51,PWM5:P63/52,PWM6:P64/50
// translated_text : period translated_text = PRD * frequency division translated_text * 1 / Fosc
// duty cycle = DT * frequency division translated_text * 1 / Fosc
//duty cycleinterrupt:duty cycle translated_text level translated_text level translated_text interrupt, translated_text periodduty cycle translated_text level translated_text
//=============================================================
void file_PWM()
{
//-----PWM123Initialize--------
	TC1PRDL = 100;			//PWM1/2/3period translated_text 8 translated_text
	TC1PRDTH = 0x0;			//PWM1/2/3period translated_text ,PWM3duty cycle translated_text 4 translated_text
	PWM1DTL = 20;			//PWM1duty cycle translated_text 8 translated_text
	PWM2DTL = 40;			//PWM2duty cycle translated_text 8 translated_text
	PWM3DTL = 60;			//PWM3duty cycle translated_text 8 translated_text
	PWM21DTH = 0;			//PWM2/1duty cycle translated_text 4 translated_text
	PWMCON1 = 0x07;			//bit<6:4>=0/1:pwm3-P65/55,pwm2-P61/67,pwm1-P60/66
							//bit<2:0>:PWM3/2/1outputenable
	TC1CON = 0x8b;			//bit4:0:Fosc 1:ILRC
//-----PWM4567Initialize--------
	TC2PRDL = 0xa0;			//PWM4/5/6period translated_text 8 translated_text 4000=fa0
	TC2PRDTH = 0xf3;		//PWM4/5/6period translated_text ,PWM6duty cycle translated_text 4 translated_text
	PWM4DTL = 0xb8;			//PWM4duty cycle translated_text 8 translated_text 3000=bb8
	PWM5DTL = 0xd0;			//PWM5duty cycle translated_text 8 translated_text 2000=7d0
	PWM6DTL = 0xe8;			//PWM6duty cycle translated_text 8 translated_text 1000=3e8
	PWM7DTL = 0x20;			//PWM7duty cycle translated_text 8 translated_text 800=320
	PWM7CON = 0x13;			//PWM7 translated_text duty cycle translated_text 4 translated_text
							//bit5=0/1:pwm7-P57/54 bit4:1-outputPWM7
	PWM54DTH = 0x7b;		//PWM5/4duty cycle translated_text 4 translated_text
	PWMCON2 = 0x07;			//bit<6:4>=0/1:pwm6-P64/50,pwm5-P63/52,pwm4-P62/51
							//bit<2:0>:PWM6/5/4outputenable
	TC2CON = 0x88;			//bit4:0:Fosc 1:ILRC
//------IPWM translated_text --------
	IPWM1EN = 1;			//IPWM1=PWM2^PWM3, IPWM1 translated_text PWM1 translated_text , translated_text PWM2EN translated_text PWM3EN translated_text output
							// translated_text outputduty cycle translated_text
	IPWM4EN = 1;			//IPWM4=PWM5^PWM6
//	PWM_PULSE_EN = 1; //PWM7duty cycle translated_text
}
//===================================
//MAINMain program
//===================================
void main()
{
	file_clrRam();			// translated_text RAM
	file_init();			//io translated_text Initialize
	file_PWM();				//PWM translated_text
	EI();					//enable translated_text interrupt
	while(1)
	{
		CWDT();
		NOP();
		NOP();
	}
}
