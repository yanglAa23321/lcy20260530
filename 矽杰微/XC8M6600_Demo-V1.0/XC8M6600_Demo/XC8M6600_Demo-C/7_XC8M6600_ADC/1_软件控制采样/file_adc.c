//===================================================================================
// file_adc.c - ADC translated_text
// Function: translated_text XC8M6600 translated_text ADCsamplingFunction, translated_text Initialize、sampling translated_text 、data translated_text UARToutput
// sampling translated_text : 12 translated_text ( translated_text 4 translated_text DACON<3:0>, translated_text 8 translated_text ADATL)
// samplingmode: translated_text sampling
// data translated_text : 8 translated_text sampling translated_text , translated_text sampling translated_text
//===================================================================================

#include "XC8M6600.h"    // translated_text XC8M6600 translated_text Register definitions translated_text
#include "XJ_Define.h"   // translated_text custom translated_text

//--------------------- translated_text variable translated_text ---------------------//
unsigned char reg_adCont;         // ADCsampling translated_text counter (0~7)
unsigned int  adcData_buff;       // translated_text ADCsampling translated_text temporary buffer (12 translated_text )
unsigned int  adcData_sum_temp;   // translated_text sampling translated_text ( translated_text average)
unsigned int  adcData_sum;        // finalsamplingaverage (12 translated_text )
unsigned int  reg_delayT;         // ADC translated_text counter

bit8 flag_mode;   // translated_text variable, translated_text flag
reg8 flag_key;    // translated_text / translated_text variable

//===================================================================================
// ADCInitialize translated_text
// Function: ConfigurationADC translated_text , translated_text sampling translated_text 、 translated_text 、UART translated_text
// parameters: translated_text
// translated_text : translated_text
// ConfigurationDescription:
// - UARTConfiguration: 9600baud rate, translated_text outputsampling translated_text
// - ADCConfiguration: 12 translated_text , samplingDACVREF translated_text reference voltage
// - translated_text : 2V ( translated_text LDO)
//===================================================================================
void file_adcSet()
{
    //--------------------- UARTConfiguration ( translated_text outputsampling translated_text ) ---------------------//
    SSICON0 = 0xa0;      // UART translated_text 0
    // bit7: SSIEN=1 - enableUART
    // bit6: TXEN=0 - transmitenable ( translated_text )
    // bit<5:3>: translated_text
    // bit<1:0>: translated_text / translated_text mode
    
    SSICON1 = 0x08;      // UART translated_text 1
    // bit<7:4>: baud rate translated_text
    // bit<3:0>: translated_text Configuration
    
    SSICON0 |= 0x18;     // translated_text UART translated_text mode ( translated_text mode)
    
    // baud rateConfiguration: 9600bps @ 16MHz
    // translated_text : baud rate = Fosc / (32 * (256 - TC3CH))
    // TC3CH = 256 - Fosc / (32 * baud rate)
    // TC3CH = 256 - 16M / (32 * 9600) 「 256 - 52 = 204 = 0xcc
    // translated_text 0xe6, translated_text 9600bps
    TC3CH = 0xe6;        // TC3counter translated_text ( translated_text baud rate translated_text )
    TC3CL = 0xe6;        // TC3counter translated_text
    TC3CON = 0xa8;       // TC3 translated_text
    // bit7: TC3EN=1 - enableTC3
    // bit5: translated_text mode
    // bit4: clock source translated_text
    
    //-------------------------------------------------------------------------//
    // translated_text ADCsamplingConfiguration translated_text ( translated_text , translated_text )
    //-------------------------------------------------------------------------//
    
    //--------------------- Configuration1: samplingP50pin voltage ---------------------//
    // translated_text : pin voltage = sampling translated_text / 4096 * translated_text
    /*
 P5CON = 0x01; // P50 translated_text inputmode
 P5AE = 0x01; // P50 translated_text input ( translated_text )
 // P5AE translated_text : bit7:71, bit6:70, bit5:57, bit4:56
 // bit3:55, bit2:52, bit1:51, bit0:50

 ADCON0 = 0x00; // ADC translated_text 0
 // bit<7:3>: AD translated_text (0x00=P50)
 // bit2: VCMPS=0 - compare translated_text VREF
 // bit1: 0 - 1/4 translated_text VDD
 // bit0: 0 - disableADC translated_text

 ADCON1 = 0x01; // ADC translated_text 1
 // bit<2:0>: reference voltage translated_text
 // 000: VBG(1.25V) 001: 2V 010: 3V 011: 4V
 // 100: EXVREF( translated_text ) 101: VDD
*/
    
    //--------------------- Configuration2: sampling1/4 VDD translated_text ---------------------//
    // translated_text : VDD = sampling translated_text / 4096 * translated_text * 4
    /*
 ADCON0 = 0x90; // bit<7:3>=0x18: translated_text 1/4 VDD translated_text
 ADCON1 = 0x01; // translated_text 2V
*/
    
    //--------------------- Configuration3: samplingP51 translated_text (1/4 translated_text ) ---------------------//
    // translated_text : P51pin voltage = sampling translated_text / 4096 * translated_text * 4
    /*
 P5CON = 0x02; // P51 translated_text inputmode
 P5AE = 0x02; // P51 translated_text input
 ADCON0 = 0x92; // bit<7:3>=0x19: translated_text P51 1/4 translated_text
 ADCON1 = 0x01; // translated_text 2V
*/
    
    //--------------------- Configuration4: samplingDACVREF translated_text reference voltage ( translated_text ) ---------------------//
    // translated_text : pin voltage = sampling translated_text / 4096 * translated_text
    DACON  = 0xc0;         // DAC translated_text
    // bit7: DACEN=1 - enableDAC
    // bit6: DACOUT=0 - DACoutputdisable (P57)
    // bit5: CMPOE=0 - comparatoroutputdisable (P61)
    // bit<3:0>: AD translated_text 4 translated_text (ADC translated_text 4 translated_text )
    
    VREFCAL = 0x00;        // reference voltage translated_text ( translated_text 1.2V~4.9V)
    
    ADCON0 = 0x98;         // ADC translated_text 0
    // bit<7:3>=0x19: translated_text DACVREF translated_text
    // bit2: VCMPS=1 - compare translated_text VDD
    // bit1: 0 - 1/4 translated_text VDD
    // bit0: 0 - disableADC translated_text
    
    ADCON1  = 0x01;        // ADC translated_text 1
    // bit<2:0>=001: reference voltage translated_text 2V
    
    //--------------------- enableADC translated_text ---------------------//
    ADEN = 1;              // enableADC translated_text (ADEN=1)
}

//===================================================================================
// ADCsample translated_text
// Function: translated_text ADC translated_text , translated_text , translated_text average translated_text UARToutput
// parameters: translated_text
// translated_text : translated_text
// translated_text :
// 1. check translated_text , translated_text , translated_text
// 2. translated_text (ADRUN translated_text 1 translated_text 0)
// 3. read translated_text (12 translated_text )
// 4. translated_text sampling translated_text , translated_text 8 translated_text average
// 5. UARToutputaverage ( translated_text : 0x22 + translated_text + translated_text + 0xAA)
//===================================================================================
void file_adc_start()
{
    // translated_text 1: check translated_text , translated_text , translated_text ADC translated_text
    if(!bit_adrun_EN)
    {
        ADRUN = 1;           // translated_text ADC translated_text (ADRUN=1)
        bit_adrun_EN = 1;    // translated_text flag
    }
    
    // translated_text 2: translated_text
    if(ADRUN)    // checkADRUN translated_text (1= translated_text , 0= translated_text )
    {
        reg_delayT++;        // translated_text counter translated_text
        
        // translated_text : translated_text ADC translated_text
        if(reg_delayT >= 50)
        {
            reg_delayT = 0;           // clear translated_text counter
            ADEN = 0;                 // disableADC
            ADEN = 1;                 // translated_text enableADC ( translated_text ADC translated_text )
            // PORT6_1 = !PORT6_1; // translated_text
        }
    }
    else    // translated_text (ADRUN=0)
    {
        // translated_text 3: clear translated_text flag, read translated_text
        bit_adrun_EN = 0;    // clear translated_text flag
        reg_delayT = 0;      // clear translated_text counter
        
        // read12 translated_text ADCsampling translated_text
        // DACON<3:0>: translated_text 4 translated_text
        // ADATL: translated_text 8 translated_text
        adcData_buff = ((DACON & 0x0F) << 8) + ADATL;
        
        // translated_text 4: translated_text sampling translated_text , translated_text average
        adcData_sum_temp += adcData_buff;   // translated_text sampling translated_text
        reg_adCont++;                        // sampling translated_text
        
        // translated_text 8 translated_text sampling translated_text average
        if(reg_adCont >= 8)
        {
            reg_adCont = 0;                       // clearsampling translated_text counter
            adcData_sum = adcData_sum_temp / 8;   // translated_text 8 translated_text samplingaverage
            
            // translated_text 5: UARToutputsampling translated_text
            // output translated_text : 0x22 + translated_text + translated_text + 0xAA
            file_UART_TXD(0x22);                  // output translated_text (0x22)
            file_UART_TXD(adcData_sum >> 8);      // output translated_text
            file_UART_TXD(adcData_sum & 0xFF);    // output translated_text
            file_UART_TXD(0xAA);                  // output translated_text (0xAA)
            
            adcData_sum_temp = 0;                 // clear translated_text , translated_text sampling
        }
    }
}

//===================================================================================
// UARTtransmitdata
// Function: translated_text UARTtransmit translated_text data
// parameters: reg_uartTXD - translated_text transmit translated_text data translated_text
// translated_text : translated_text
// Description: translated_text transmit, translated_text transmit translated_text
//===================================================================================
void file_UART_TXD(unsigned char reg_uartTXD)
{
    SSIBUF = reg_uartTXD;    // translated_text datawriteUARTtransmit translated_text
    while(!TI);              // translated_text transmit translated_text (TI=1 translated_text transmit translated_text )
    TI = 0;                  // cleartransmit translated_text flag
}
