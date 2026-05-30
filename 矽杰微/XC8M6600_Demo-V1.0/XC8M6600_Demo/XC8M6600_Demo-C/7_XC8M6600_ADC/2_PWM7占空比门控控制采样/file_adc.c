#include "XC8M6600.h"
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
//PWM7:P57/54
// translated_text : period translated_text = PRD * frequency division translated_text * clocks / Fosc
// duty cycle = DT * frequency division translated_text * clocks / Fosc
//duty cycleinterrupt:duty cycle translated_text level translated_text level translated_text interrupt, translated_text periodduty cycle translated_text level translated_text
//=============================================================
void file_PWM()
{
//-----PWM7Initialize--------
	TC2PRDL = 0xa0;			//period translated_text 8 translated_text 4000=fa0
	TC2PRDTH = 0xf0;		//period translated_text
	PWM7DTL = 0xd0;			//duty cycle translated_text 8 translated_text 2000=7d0
	PWM7CON = 0x07;			//PWM7 translated_text duty cycle translated_text 4 translated_text
							//bit5=0/1:pwm7-P57/54 bit4:1-outputPWM7
	TC2CON = 0x89;			//bit4:0:Fosc 1:ILRC
							//period=4000*4/16M*1=1ms
}
//===================================
//ADCInitialize translated_text
//===================================
void file_adcSet()
{
//-------UART translated_text ----------
	SSICON0 = 0xa0;
	SSICON1 = 0x08;			//
	SSICON0 |= 0x18;
	TC3CH = 0xe6;			//tc3=26*1/16M*2=3.25us
	TC3CL = 0xe6;			//3.25*32=104us-- translated_text baud rate9600
	TC3CON = 0xa8;
//-----------------------
// translated_text
//pin voltage = sampling translated_text / 4096 * translated_text
//-----------------------
	P5CON  = 0x01;			//P50 translated_text input
	P5AE = 0x01;			//analog pin
	ADCON0 = 0x00;			//bit<7:3>:AD translated_text
							//bit2:VCMPS-ADCcompare translated_text 1:VDD	0:VREF
							//bit1:1/4 translated_text -0:VDD	1:P51
							//bit0:AD translated_text
	ADCON1  = 0x09;			//bit3:1:PWM7duty cyclefalling edge translated_text ADCsampling
							//bit<2:0>:reference voltage-000-VBG(1.25V),001-2V,010-3V
							// 011-4V,100-EXVREF,101-VDD

//-----------------------
// translated_text VDD
//VDD = sampling translated_text / 4096 * translated_text * 4
//-----------------------
/*	ADCON0 = 0x90; //bit<7:3>:AD translated_text
 //bit2:VCMPS-ADCcompare translated_text 1:VDD	0:VREF
 //bit1:1/4 translated_text -0:VDD	1:P51
 //bit0:AD translated_text
	ADCON1 = 0x09; //bit3:1:PWM7duty cyclefalling edge translated_text ADCsampling
 //bit<2:0>:reference voltage-000-VBG(1.25V),001-2V,010-3V
*/							//		   011-4V,100-EXVREF,101-VDD
//-----------------------
//P51detect translated_text 1/4 translated_text Configuration
//P51pin voltage = sampling translated_text / 4096 * translated_text * 4
//-----------------------
/*	P5CON = 0x02; //P51 translated_text input
	P5AE = 0x02; //analog pin
	ADCON0 = 0x92; //bit<7:3>:AD translated_text
 //bit2:VCMPS-ADCcompare translated_text 1:VDD	0:VREF
 //bit1:1/4 translated_text -0:VDD	1:P51
 //bit0:AD translated_text
	ADCON1 = 0x09; //bit3:1:PWM7duty cyclefalling edge translated_text ADCsampling
 //bit<2:0>:reference voltage-000-VBG(1.25V),001-2V,010-3V
 // 011-4V,100-EXVREF,101-VDD
*/
//-----------------------
//ADCdetectDACVREFConfiguration
//pin voltage = sampling translated_text / 4096 * translated_text
//-----------------------
/*	DACON = 0xc0; //bit7:DACenable
 //bit6:DACOUT-1:outputenable(P57) 0:outputdisable
 //bit5:CMPOE-comparatoroutput translated_text (P61)
 //bit<3:0>:AD translated_text 4 translated_text
	VREFCAL = 0x00; // translated_text 1.2V~4.9V
	ADCON0 = 0x98; //bit<7:3>:AD translated_text
 //bit2:VCMPS-ADCcompare translated_text 1:VDD	0:VREF
 //bit1:1/4 translated_text -0:VDD	1:P51
 //bit0:AD translated_text
	ADCON1 = 0x09; //bit3:1:PWM7duty cyclefalling edge translated_text ADCsampling
 //bit<2:0>:reference voltage-000-VBG(1.25V),001-2V,010-3V
 // 011-4V,100-EXVREF,101-VDD
*/
//-----------------------
	ADEN = 1;
}
//===================================
//ADCsamplestart
//===================================
void file_adc_start()
{
	if(bit_adrun_EN)
	{	
		bit_adrun_EN = 0;	//
		adcData_buff = ((DACON & 0x0F) << 8) + ADATL;	// translated_text ADsample translated_text
		adcData_sum_temp += adcData_buff;	
		reg_adCont++;
	    if(reg_adCont >= 8)
	    {
			reg_adCont = 0;
			adcData_sum = adcData_sum_temp / 8;
			//-----UARToutput------(4ms)
			file_UART_TXD(0x22);
			file_UART_TXD(adcData_sum >> 8);// translated_text
			file_UART_TXD(adcData_sum);		// translated_text
			file_UART_TXD(0xaa);
			//-------------------
			adcData_sum_temp = 0;
	    }
	}
}
//===================================
//transmitdata
//===================================
void file_UART_TXD(unsigned char reg_uartTXD)
{
	SSIBUF = reg_uartTXD;
	while(!TI);
	TI = 0;
}
