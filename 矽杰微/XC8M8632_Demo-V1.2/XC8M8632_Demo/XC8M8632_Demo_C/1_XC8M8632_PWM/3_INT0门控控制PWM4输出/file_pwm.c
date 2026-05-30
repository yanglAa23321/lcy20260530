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
//PWM4:P62/51,period250us,duty cycle187.5us
// translated_text interrupt0interrupt,P53 translated_text
//INT0 translated_text PWM4output:
//	P60 = 1 translated_text , PWM4output
//	P60 = 0 translated_text , PWM4output
//===================================
#include "XC8M8632.h"
#include "XJ_Define.h"
//===================================
//Interrupt service routine
//===================================
void int_isr(void) __interrupt
{   
	__asm__("org 0x08");	//interrupt translated_text address
	//------TC0interrupt---------
/*	if(TC0IF) //bit0:TC0IF translated_text 0
	{
 INTF1 = 0xfe;
 TC0C += data_tc0;
 bit_time_1ms = 1;
 PORT5_0 = !PORT5_0;
	}
	//------TC1interrupt---------
	if(TC1IF) //bit1:TC1IF translated_text 0
	{
 INTF1 = 0xfd;
 PORT5_1 = !PORT5_1;
	}
	//------TC2interrupt---------
	if(TC2IF) //bit2:TC2IF translated_text 0
	{
 INTF1 = 0xfb;
 PORT5_2 = !PORT5_2;
	}*/
	//------ translated_text interrupt0interrupt--
	if(INT0IF)				//bit3:INT0IF translated_text 0
	{
		INTF0 = 0xf7;
		PORT5_3 = !PORT5_3;
	}
}	
//===================================
//Initialize RAM:00H~AFH
//===================================
void file_clrRam()
{
	for(RSR = 0x00;RSR < 0xAF;RSR++)	//clearRAM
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
	TC0CON = 0x00;			//bit5=0,P62 translated_text output translated_text
//---------------------
	PORT5 = 0x00;			//P5 translated_text output translated_text
	PORT6 = 0x00;			//P6

	P5CON = 0x01;			//P5 translated_text output 0:out 1:in 50in
	P6CON = 0x00;			//P6

    P5PH = 0xff;			//P5pull-up 0:enadle
	P6PH = 0xff;			//P6

	P5PD = 0xff;			//P5pull-down 0:enadle
	P6PD = 0xff;			//P6
//---------------------
	INTE1 = 0x00;			//bit2:TC2interrupt bit1:TC1interrupt
	INTE0 = 0x08;			//bit4:INT1 bit3:INT0
	INTF1 = 0;
	INTF0 = 0;
}
//===================================
//PWM1:P60/66,PWM2:P61/67,PWM3:P65/55
//PWM4:P62/51,PWM5:P63/52,PWM6:P64/50
// translated_text : period translated_text = PRD * frequency division translated_text * clocks / Fosc
// duty cycle = DT * frequency division translated_text * clocks / Fosc
//duty cycleinterrupt:duty cycle translated_text level translated_text level translated_text interrupt, translated_text periodduty cycle translated_text level translated_text
//===================================
void file_PWM()
{
//-----PWM123Initialize--------
/*	TC1PRDL = 0xa0; //PWM1/2/3period translated_text 8 translated_text 4000=fa0
	TC1PRDTH = 0xf3; //PWM1/2/3period translated_text ,PWM3duty cycle translated_text 4 translated_text
	PWM1DTL = 0xb8; //PWM1duty cycle translated_text 8 translated_text 3000=bb8
	PWM2DTL = 0xd0; //PWM2duty cycle translated_text 8 translated_text 2000=7d0
	PWM3DTL = 0xe8; //PWM3duty cycle translated_text 8 translated_text 1000=3e8
	PWM21DTH = 0x7b; //PWM2/1duty cycle translated_text 4 translated_text
	PWMCON1 = 0x07; //bit<6:4>=0/1:pwm3-P63/51,pwm2-P61/52,pwm1-P60/53
 //bit<2:0>:PWM3/2/1outputenable
	TC1CON = 0x80; //bit4:0:Fcpu 1:Fosc( translated_text clocksfrequency division)
*/							// translated_text =4000*4/16M*1=1ms
//-----PWM456Initialize--------
	TC2PRDL = 0xa0;			//PWM4/5/6period translated_text 8 translated_text period=4000*1/16M*1=250us
	TC2PRDTH = 0xf3;		//PWM4/5/6period translated_text ,PWM6duty cycle translated_text 4 translated_text 4000=fa0
	PWM4DTL = 0xb8;			//PWM4duty cycle translated_text 8 translated_text 3000=bb8
	PWM5DTL = 0xd0;			//PWM5duty cycle translated_text 8 translated_text 2000=7d0
	PWM6DTL = 0xe8;			//PWM6duty cycle translated_text 8 translated_text 1000=3e8
	PWM54DTH = 0x7b;		//PWM5/4duty cycle translated_text 4 translated_text
	PWMCON2 = 0x01;			//bit<6:4>=0/1:pwm6-P64/66,pwm5-P65/67,pwm4-P62/50
							//bit<2:0>:PWM6/5/4outputenable
	TC2CON = 0xd0;			//bit4:0:Fcpu 1:Fosc( translated_text clocksfrequency division)
							//bit6:1:INT0 translated_text (P60)
//----INT0 translated_text -------------
	EXINTCON = 0x20;		//bit<7:6>:INT1mode 00:disable 01:rising edge 10:falling edge 11:level translated_text
							//bit<5:4>:INT0mode 00:disable 01:rising edge 10:falling edge 11:level translated_text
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
