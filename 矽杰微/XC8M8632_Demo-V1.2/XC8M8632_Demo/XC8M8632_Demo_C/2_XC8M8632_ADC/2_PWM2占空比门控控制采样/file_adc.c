#include "XC8M8632.h"
#include "XJ_Define.h"
//---------Register definitions-------------------
unsigned char reg_adCont;			//sampling translated_text
unsigned int  adcData_buff;			//sampling translated_text temporary buffer
unsigned int  adcData_sum_temp;	    //finalsampling translated_text temporary buffer, average
unsigned int  adcData_sum;			//finalsampling translated_text , average
unsigned int  reg_delayT;

bit8	flag_mode;
reg8	flag_key;
//============================================================
// translated_text : period translated_text = TCxPRD * frequency division translated_text * clocks / Fosc
// duty cycle = PWMxDT * frequency division translated_text * clocks / Fosc
//duty cycleinterrupt:duty cycle translated_text level translated_text level translated_text interrupt, translated_text periodduty cycle translated_text level translated_text
//=============================================================
void file_PWM()
{
//-----PWM123Initialize--------
	TC1PRDL = 0xa0;			//PWM1/2/3period translated_text 8 translated_text 4000=fa0
	TC1PRDTH = 0xf0;		//PWM1/2/3period translated_text ,PWM3duty cycle translated_text 4 translated_text
	PWM2DTL = 0xd0;			//PWM2duty cycle translated_text 8 translated_text 2000=7d0
	PWM21DTH = 0x70;		//PWM2/1duty cycle translated_text 4 translated_text
	PWMCON1 = 0x02;			//bit<6:4>=0/1:pwm3-P63/51,pwm2-P61/52,pwm1-P60/53
							//bit<2:0>:PWM3/2/1outputenable
	TC1CON = 0x80;			//bit4:0:Fcpu 1:Fosc( translated_text clocksfrequency division)
							//period=4000*4/16M*1=1ms
							//period=4000*1/16M*1=250us
}
//===================================
//ADCInitialize translated_text
//===================================
void file_adcSet()
{
//-----------------------
// translated_text
//pin voltage = sampling translated_text / 4096 * translated_text
//-----------------------
	P6CON  = 0x01;			//P60 translated_text input
	P6AE = 0x01;			//analog pin
	ADCON0 = 0x60;			//bit<7:4>:AD6-P60
	ADCON1  = 0x09;			//Fosc/16 bit3:0: translated_text 1:PWM2duty cyclefalling edge translated_text ADsamplingenable
							//bit<2:0>reference voltage:000-VDD,001-2V,010-3V,011-4V,111-VREFS(P62)
//-----------------------
// translated_text VDD
//VDD = sampling translated_text * 4 / 4096 * translated_text
//-----------------------
/*	ADCON0 = 0xe0; //bit<7:4>: translated_text :1/4VDD
	ADCON1 = 0x09; //2V
*/							//bit<2:0> translated_text :000-VDD,001-2V,010-3V,011-4V,111-VREFS(P62)
//-----------------------
	ADEN = 1;				//ADenable
}
//===================================
//ADCsamplestart
//===================================
void file_adc_start()
{
	if(bit_adrun_EN)
	{
		bit_adrun_EN = 0;
		adcData_buff = ((ADCON0 & 0x0F) << 8) + ADATL;	// translated_text ADsample translated_text
		adcData_sum_temp += adcData_buff;	
		reg_adCont++;
	   if(reg_adCont >= 8)
	   {
			reg_adCont = 0;
			adcData_sum = adcData_sum_temp / 8;
			//-----UARToutput------
			R_UART_TX_BUF = 0x11;
		    File_UART_TX();
		    R_UART_TX_BUF = adcData_sum >> 8;
		    File_UART_TX();
		    R_UART_TX_BUF = adcData_sum;
		    File_UART_TX();
		    R_UART_TX_BUF = 0xAA;
		    File_UART_TX();		
			//-------------------
			adcData_sum_temp = 0;
	    }
	}
}

