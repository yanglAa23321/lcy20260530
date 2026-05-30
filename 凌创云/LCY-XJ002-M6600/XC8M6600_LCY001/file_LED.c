#include "XC8M6600.h"
#include "XJ_Define.h"
//===================================
#define		LED_SET		1  //0:PWM1 1:PWM4
//===================================
bit8	flag_mode;
unsigned char reg_data;
unsigned char temp_0;	
//==============================================================================
//PWM1 translated_text PWM4 translated_text
//==============================================================================
void file_LED()
{
	//----- translated_text -----
	TC0C = 0x6;				//(256-6)*4/32M*128=4ms
	TC0CON = 0x8e;			//bit<5:4>:01-ILRCclock source
//==========================================
//LED translated_text Initialize translated_text
//output translated_text : PWM1--P60/P66 , PWM4--P62/P51
// translated_text period: 906.25ns
//1 translated_text : translated_text level312.5ns
//0 translated_text : translated_text level593.75ns
// translated_text : period = 1/Fosc * frequency division * PRD = 1/32M*1*29 = 906.25ns
//=========================================
#if(LED_SET == 0)//PWM1
	TBRDH = 0x40;		//bit7:PWM4_LED translated_text
						//bit6:PWM1_LED translated_text
	TC1PRDL = 29;		//PWM1/2/3period translated_text 8 translated_text
	PWM1DTL = 10;		// translated_text 0 translated_text level translated_text
	PWM2DTL = 19;		// translated_text 1 translated_text level translated_text
	PWM3DTL = 0xf;		//data translated_text
	PWMCON1 = 0x01;		//bit<6:4>=0/1:pwm3-P65/55,pwm2-P61/67,pwm1-P60/66
						//bit<2:0>:PWM3/2/1outputenable
	TC1CON = 0x80;		//bit4:0:Fcpu 1:Fosc

#else//PWM4
	TBRDH = 0x80;		//bit7:PWM4_LED translated_text
						//bit6:PWM1_LED translated_text
	TC2PRDL = 29;		//PWM1/2/3period translated_text 8 translated_text
	PWM4DTL = 10;		// translated_text 0 translated_text level translated_text
	PWM5DTL = 19;		// translated_text 1 translated_text level translated_text
	PWM6DTL = 0xf;		//data translated_text
	PWMCON2 = 0x01;		//bit<6:4>=0/1:pwm6-P64/50,pwm5-P63/52,pwm4-P62/51
						//bit<2:0>:PWM6/5/4outputenable
	TC2CON = 0x80;		//bit4:0:Fcpu 1:Fosc
#endif
}

//==============================================================================
// translated_text
//==============================================================================
void file_FA_2811()
{
#if(LED_SET == 0)//PWM1
	while(TC1EN);					//TC1EN translated_text 0 translated_text pwmtransmitdata translated_text , translated_text dataPWM3DTL translated_text
	PWM3DTL = reg_data;				//transmitdata
	TC1EN = 1;						//TC1EN=1 enabletransmit,transmit translated_text autoclear
#else //PWM4
	while(TC2EN);					//TC2EN translated_text 0 translated_text pwmtransmitdata translated_text , translated_text dataPWM6DTL translated_text
	PWM6DTL = reg_data;				//transmitdata
	TC2EN = 1;						//TC2EN=1 enabletransmit,transmit translated_text autoclear
#endif
}
//==============================================================================
//output translated_text --transmit20 translated_text translated_text
//==============================================================================
void file_led_out()
{
	temp_0 = 0;
	while(temp_0 < 20)
	{
		reg_data = 0xff;			//data
		file_FA_2811();				// G translated_text
	
		reg_data = 0xff;
		file_FA_2811();				// R translated_text
	
		reg_data = 0x00;
		file_FA_2811();				// B translated_text
		temp_0++;
	}
}
