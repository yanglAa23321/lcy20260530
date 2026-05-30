/**********************************************************************/
/********************** translated_text : translated_text ****************************/
/********************** translated_text : Aria ****************************/
/********************** translated_text : 2024.11.11 ****************************/
/**********************************************************************/             
#ifndef __XJ_Define_H__
#define __XJ_Define_H__
//========================================
//Macro definitions
//========================================
#define EI()  __asm__(" ei ")
#define DI()  __asm__(" di ")
#define NOP() __asm__(" nop ")
#define CWDT() __asm__(" CWDT ")
#define SLEEP() __asm__(" sleep ")

//========================================
//Port definitions
//========================================
#define io_key       PORT5_0	//
#define io_ledOut	 PORT6_6  
#define io_led2Out   PORT6_7 
//========================================
//Data definitions
//========================================
#define	data_tc0	156		//
//========================================
//Register definitions
//========================================

//========================================
//Bit definitions
//========================================
extern typedef union{
struct {    
        unsigned  b0         : 1; 
        unsigned  b1         : 1; 
        unsigned  b2         : 1; 
        unsigned  b3         : 1;
        unsigned  b4         : 1; 
        unsigned  b5         : 1;
        unsigned  b6         : 1; 
        unsigned  b7         : 1;
        }; 
        
}bit8; //bit operations only ob8 flag;	define flag0 flag.b0
//========================================
extern typedef union{
struct {    
        unsigned  b0         : 1; 
        unsigned  b1         : 1; 
        unsigned  b2         : 1; 
        unsigned  b3         : 1;
        unsigned  b4         : 1; 
        unsigned  b5         : 1;
        unsigned  b6         : 1; 
        unsigned  b7         : 1;
        }oneBit;   
       unsigned char allBit;    
}reg8; //supports both bit and byte operations reg8 flag_key; flag_key.allBit = 0; translated_text clear
//========================================
bit8	flag_mode;
#define			bit_capture			flag_mode.b0
#define			bit_adrun_EN		flag_mode.b1
#define			bit_time_1ms		flag_mode.b2
//#define bit_adcDeal_start	flag_mode.b3
//#define bit_adcLvBo flag_mode.b4

reg8	flag_key;	
#define			bit_keyPress		flag_key.oneBit.b0 	
#define			bit_keyPress_deal	flag_key.oneBit.b1 
#define			bit_modeOpen		flag_key.oneBit.b2

//========================================
//Function declarations
//========================================
void file_clrRam();
void file_init();
void file_project_init();
void file_PWM();
void file_Timer();
void file_scanKey();
void file_keyDeal();
void file_SLEEP();
void file_CAP();
void file_CAP_lvbo();
void file_UART();
void file_UART_DATE();
void file_UART_TXD(unsigned char reg_uartTXD);
void file_adcSet();
void file_adc_start();
void file_INT();
void file_IDLEWake_slep();
void file_CMP();
void file_LED();
void file_RTC();
void file_LCD();
void file_display();
void file_led_out();
void EEPROM_WRITE_BYTE(unsigned char reg_EEPDATH,unsigned char reg_EEPDATL,unsigned char reg_EEPADR);
void EEPROM_READ_BYTE(unsigned char reg_EEPADR);
void file_clr_allseg();
void delayMs(unsigned char Time);

#endif
