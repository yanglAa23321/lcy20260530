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
//	TC1PRDL = 100; //PWM1/2/3period translated_text 8 translated_text
//	TC1PRDTH = 0x0; //PWM1/2/3period translated_text ,PWM3duty cycle translated_text 4 translated_text
//	PWM1DTL = 20; //PWM1duty cycle translated_text 8 translated_text
//	PWM2DTL = 40; //PWM2duty cycle translated_text 8 translated_text
//	PWM3DTL = 60; //PWM3duty cycle translated_text 8 translated_text
//	PWM21DTH = 0; //PWM2/1duty cycle translated_text 4 translated_text
//	PWMCON1 = 0x07; //bit<6:4>=0/1:pwm3-P65/55,pwm2-P61/67,pwm1-P60/66
							//bit<2:0>:PWM3/2/1outputenable
//	TC1CON = 0x8b; //bit4:0:Fosc 1:ILRC
//-----PWM4567Initialize-20KHZ-------
	TC2PRDL = 0x20;			//PWM4/5/6period translated_text 8 translated_text 4000=fa0
	TC2PRDTH = 0x33;		//PWM4/5/6period translated_text ,PWM6duty cycle translated_text 4 translated_text
	PWM4DTL = 0x00;			//PWM4duty cycle translated_text 8 translated_text 3000=bb8
	PWM5DTL = 0x00;			//PWM5duty cycle translated_text 8 translated_text 2000=7d0
	PWM6DTL = 0x00;			//PWM6duty cycle translated_text 8 translated_text 1000=3e8
	PWM54DTH = 0x00;		//PWM5/4duty cycle translated_text 4 translated_text
	PWMCON2 = 0x30;			//bit<6:4>=0/1:pwm6-P64/50,pwm5-P63/52,pwm4-P62/51
							//bit<2:0>:PWM6/5/4outputenable
	PWM5EN = Off;
	PWM4EN = Off;
	TC2CON = 0x90;			//bit4:0:Fosc 1:ILRC
//------IPWM translated_text --------
	IPWM1EN = 0;			//IPWM1=PWM2^PWM3, IPWM1 translated_text PWM1 translated_text , translated_text PWM2EN translated_text PWM3EN translated_text output
							// translated_text outputduty cycle translated_text
	IPWM4EN = 0;			//IPWM4=PWM5^PWM6
//	PWM_PULSE_EN = 1; //PWM7duty cycle translated_text
}
