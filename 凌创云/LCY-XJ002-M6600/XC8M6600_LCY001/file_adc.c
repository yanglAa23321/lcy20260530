#include "XC8M6600.h"
#include "XJ_Define.h"
//---------Register definitions-------------------
unsigned char reg_adCont;			//sampling translated_text
unsigned int  adcData_buff;			//sampling translated_text temporary buffer
unsigned int  adcData_sum;			//finalsampling translated_text , average
volatile unsigned int  Read_data;

//===================================
//ADCInitialize translated_text
//===================================
void file_adcSet()
{
//-----------------------
// translated_text
//pin voltage = sampling translated_text / 4096 * translated_text
//-----------------------
	P5CON  = 0x01;			//P50 translated_text input
	P5AE   = 0x01;			//analog pin bit7~0:71 70 57 56 | 55 52 51 50
	P5IWE = 0x00;           //P5-0 translated_text inputlevel changeinterruptdisable
	VCMPS = 1;              //1- translated_text reference voltageVDD, 0- translated_text 1.2Vreference voltage
							//bit2:VCMPS-ADCcompare translated_text 1:VDD	0:VREF
							//bit1:1/4 translated_text -0:VDD	1:P51
							//bit0:AD translated_text
	ADCON1  = 0x20;			//bit<2:0>:reference voltage-000-VBG(1.25V),001-2V,010-3V
							// 011-4V,100-EXVREF,101-VDD

//-----------------------
// translated_text VDD
//VDD = sampling translated_text / 4096 * translated_text * 4
//-----------------------
/*	ADCON0 = 0x90; //bit<7:3>:AD translated_text
 //bit2:VCMPS-ADCcompare translated_text 1:VDD	0:VREF
 //bit1:1/4 translated_text -0:VDD	1:P51
 //bit0:AD translated_text
	ADCON1 = 0x01; //bit<2:0>:reference voltage-000-VBG(1.25V),001-2V,010-3V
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
	ADCON1 = 0x01; //bit<2:0>:reference voltage-000-VBG(1.25V),001-2V,010-3V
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
	ADCON1 = 0x01; //bit<2:0>:reference voltage-000-VBG(1.25V),001-2V,010-3V
 // 011-4V,100-EXVREF,101-VDD
*/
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
		bit_adrun_EN = 0;	//
		adcData_buff = ((DACON & 0x0F) << 8) + ADATL;	// translated_text ADsample translated_text
		if(adcData_buff>4000)
			adcData_buff = 4000;
		adcData_sum += adcData_buff;	
		reg_adCont++;
	    if(reg_adCont >= 8)
	    {
			reg_adCont = 0;
			bit_adrun_OK = 1;
			Read_data = adcData_sum / 8;
			adcData_sum = 0;
	    }
	}
}
