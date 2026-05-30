#include "XC8M8632.h"
#include "XJ_Define.h"
//---------Register definitions-------------------
unsigned char reg_adCont;			//sampling translated_text
unsigned int  adcData_buff;			//sampling translated_text temporary buffer
unsigned int  adcData_sum_temp;	    //finalsampling translated_text temporary buffer, average
unsigned int  adcData_sum;			//finalsampling translated_text , average
unsigned int  reg_delayT;
//--------------------------------------
bit8	flag_mode;
reg8	flag_key;
//===================================
//ADCInitialize translated_text
//===================================
void file_adcSet()
{
//-----------------------
// translated_text
//pin voltage = sampling translated_text / 4096 * translated_text
//-----------------------
/*	P6CON = 0x01; //P60 translated_text input
	P6AE = 0x01; //analog pin
	ADCON0 = 0x60; //bit<7:4>:AD6-P60
	ADCON1 = 0x01; //Fosc/16 bit3:0: translated_text 1:PWM2duty cyclefalling edge translated_text ADsamplingenable
 //bit<2:0>reference voltage:000-VDD,001-2V,010-3V,011-4V,111-VREFS(P62)
*/
//-----------------------
// translated_text VDD
//VDD = sampling translated_text / 4096 / 0.254 * translated_text
//-----------------------
	ADCON0 = 0xe0;			//bit<7:4>: translated_text :0.254VDD
	ADCON1  = 0x01;			//2V
							//bit<2:0>reference voltage:000-VDD,001-2V,010-3V,011-4V,111-VREFS(P62)
//-----------------------
	ADEN = 1;				//ADenable
}
//===================================
//ADCsamplestart
//===================================
void file_adc_start()
{
	if(!bit_adrun_EN)
	{
		ADRUN = 1;			//enableAD translated_text
		bit_adrun_EN = 1;	//
	}
	if(ADRUN)
	{
		reg_delayT++;		
		if(reg_delayT >= 50)// translated_text
		{
			reg_delayT = 0;					
			ADEN = 0;
			ADEN = 1;
		//	PORT6_1 = !PORT6_1;
		}
	}
	else
	{
		bit_adrun_EN = 0;
		reg_delayT = 0;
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

