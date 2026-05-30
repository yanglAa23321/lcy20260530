/**********************************************************************/
/********************** translated_text : translated_text ****************************/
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

//========================================
//Data definitions
//========================================
#define	data_tc0	0x6	
#define On       1
#define Off      0
#define Start_duty       0
#define Stop_duty        1             //stop rotationduty cycle
#define Low_speed        2
#define Slow_start       3
#define Re_speed         4 
#define Retime           5
#define Lim_current      6
#define Adva_phase       7
#define Single_frequency 8
#define Single           9
#define Dir              10
#define Restr            11
#define Open_close       12
#define FR_single        13
#define Over_current     14
#define Cw_ccw           15
#define Pwm_adj          16
#define Curve_table      17            // translated_text PWMcurve translated_text eerpomread translated_text
#define Check            18
	
//========================================
//Register definitions
//========================================
//========================================
extern unsigned char E2PDAT_READH;		//read translated_text datatemporary buffer
extern unsigned char E2PDAT_READL;	
//extern unsigned int E2PDAT_READ; //read translated_text data
extern volatile unsigned char reg_DatBuff_L1;//captured value translated_text
extern volatile unsigned char reg_DatBuff_H1;
extern volatile unsigned int  Pwm,Duty,Speed;     //PWMduty cycleoutput
extern volatile unsigned int  Time_Hall,Read_data;              //hallperiod translated_text
extern volatile unsigned int  My_flag[20];
extern volatile unsigned int  Q2;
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
extern bit8	flag_mode;
#define			Q3		flag_mode.b0
#define			Q4		flag_mode.b1
#define			P3		flag_mode.b2
#define			P4	    flag_mode.b3
#define			P5  	flag_mode.b4
#define			P6	    flag_mode.b5
#define			Vhall  	flag_mode.b6

extern bit8	flag_mode1;
#define			bit_capture1			flag_mode1.b0
#define			bit_cap_OK		   	    flag_mode1.b1
#define			bit_adrun_EN		    flag_mode1.b2
#define			bit_cap1_OK             flag_mode1.b3
#define         bit_RX_read			    flag_mode1.b4
#define         bit_Adva_phase          flag_mode1.b5    // translated_text interrupt translated_text
#define         bit_Hall_phase          flag_mode1.b6    //Hall translated_text interrupt translated_text
#define         bit_adrun_OK            flag_mode1.b7

extern bit8	flag_mode2;
#define			bit_time_100us			flag_mode2.b0
#define			bit_time_1ms		   	flag_mode2.b1
#define			bit_time_10ms		    flag_mode2.b2
#define         bit_Read_pwm_OK			flag_mode2.b3
#define         bit_RX_read_OK          flag_mode2.b4
#define         bit_Fan_lock            flag_mode2.b5
#define         bit_Adc_lock            flag_mode2.b6

extern reg8	flag_key;	
//#define bit_keyPress flag_key.oneBit.b0
//#define bit_keyPress_deal	flag_key.oneBit.b1
//#define bit_modeOpen flag_key.oneBit.b2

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
void file_CAP_lvbo();
void file_UART();
void file_UART_DATE();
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
void file_WDTWake_slep();
void EEPROM_WRITE_INT(unsigned int reg_EEPDAT,unsigned char reg_EEPADR);
void EEPROM_READ_INT(unsigned char reg_EEPADR);
void file_clr_allseg();
void delayMs(unsigned char Time);
void Memory_Write(unsigned char Addr,unsigned int Value);
void Memory_Read(unsigned char Addr);
void Write_parameter(unsigned char n);
void Read_parameter();
void ADC_Select(unsigned char adch, unsigned char adldo); 
void AD_Init(void);
void Cycle(unsigned int x);
void Delay_ms(unsigned char Time);
void Delay_us(unsigned char Time);

#endif
