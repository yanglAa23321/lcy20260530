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
//TC0interrupt100us,P50 translated_text toggle
//TC1interrupt1ms,P51 translated_text toggle
//TC2interrupt250us,P52 translated_text toggle
//PWM2duty cycleinterrupt1ms,P53 translated_text toggle

//PWM1:P60/53,period1ms,duty cycle750us
//PWM2:P61/52,period1ms,duty cycle500us
//PWM3:P63/51,period1ms,duty cycle250us

//PWM4:P62/50,period250us,duty cycle187.5us
//PWM5:P65/67,period250us,duty cycle125us
//PWM6:P64/66,period250us,duty cycle62.5us

//IPWM1/IPWM4 translated_text enable
//===================================
#include "XC8M8632.h"
#include "XJ_Define.h"
//===================================
//
volatile unsigned char    n=0,n1=0; 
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
		TC0C += data_tc0;
// PORT5_0 = !PORT5_0;
	}
	//------TC1interrupt---------
	if(TC1IF)				//bit1:TC1IF translated_text 0
	{
		INTF1 = 0xfd;		
		n++;
		if(n>20)
		{
			n = 0;		
			PORT6_2 = !PORT6_2;
		}
	}
	//------TC2interrupt---------
	if(TC2IF)				//bit2:TC2IF translated_text 0
	{
		INTF1 = 0xfb;
// PORT5_2 = !PORT5_2;
	}
	//------PWM2duty cycleinterrupt--
	if(PWM2DTIF)			//bit7:PWM2DTIF translated_text 0
	{
		INTF0 = 0x7f;
// PORT5_3 = !PORT5_3;
	}
}	
//===================================
//Initialize RAM:00H~AFH
//===================================
void file_clrRam()
{
	for(RSR = 0x00;RSR < 0xAF;RSR++)	//clear BANK0 RAM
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
	TC0C = data_tc0;		//(256-TC0C) * clocks/Fosc * TC0frequency division
	TC0CON = 0x89;			//bit5=0,P62 translated_text output translated_text
//---------------------
	PORT5 = 0x00;			//P5 translated_text output translated_text
	PORT6 = 0x00;			//P6

	P5CON = 0x00;			//P5 translated_text output 0:out 1:in
	P6CON = 0x00;			//P6

    P5PH = 0xff;			//P5pull-up 0:enadle
	P6PH = 0xff;			//P6

	P5PD = 0xff;			//P5pull-down 0:enadle
	P6PD = 0xff;			//P6
//---------------------
	INTE1 = 0x07;			//bit2:TC2interrupt bit1:TC1interrupt bit0:TC0interrupt
	INTE0 = 0x80;			//bit7:PWM2duty cycleinterrupt
	INTF1 = 0;
	INTF0 = 0;
}
//============================================================
// translated_text : period translated_text = TCxPRD * frequency division translated_text * clocks / Fosc
// duty cycle = PWMxDT * frequency division translated_text * clocks / Fosc
//duty cycleinterrupt:duty cycle translated_text level translated_text level translated_text interrupt, translated_text periodduty cycle translated_text level translated_text
//=============================================================
void file_PWM()
{
//-----PWM123Initialize--------
	TC1PRDL = 0x20;			//PWM1/2/3period translated_text 8 translated_text 4000=fa0
	TC1PRDTH = 0x33;		//PWM1/2/3period translated_text ,PWM3duty cycle translated_text 4 translated_text
	PWM1DTL = 0x64;			//PWM1duty cycle translated_text 8 translated_text 3000=bb8
	PWM2DTL = 0x64;			//PWM2duty cycle translated_text 8 translated_text 2000=7d0
	PWM3DTL = 0x64;			//PWM3duty cycle translated_text 8 translated_text 1000=3e8
	PWM21DTH = 0x11;		//PWM2/1duty cycle translated_text 4 translated_text
	PWMCON1 = 0x07;			//bit<6:4>=0/1:pwm3-P63/51,pwm2-P61/52,pwm1-P60/53
							//bit<2:0>:PWM3/2/1outputenable
	TC1CON = 0x90;			//bit4:0:Fcpu 1:Fosc( translated_text clocksfrequency division)
							//period=4000*4/16M*1=1ms
//	PWM2_PULSEEN = 1; //PWM2duty cycle translated_text enable,output translated_text duty cycle translated_text , translated_text PWM2EN translated_text 0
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
