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
#define io_key       PORT5_0	//
#define io_ledOut	 PORT6_6  
#define io_led2Out   PORT6_7 
//========================================
//Data definitions
//========================================
#define	data_tc0	0x6		//6
//========================================
//Register definitions
//========================================
extern unsigned char RX_DAT1;			//receivedata
extern unsigned char RX_DAT2;
extern unsigned char RX_DAT3;
extern unsigned char reg_RW_Add;		// translated_text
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
extern bit8	flag_mode;
//#define bit_capture flag_mode.b0
//#define bit_adrun_EN flag_mode.b1
//#define bit_time_1s flag_mode.b2
//#define bit_adcDeal_start	flag_mode.b3
//#define bit_adcLvBo flag_mode.b4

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
}reg8; //supports both bit and byte operations

//========================================
//Function declarations
//========================================
void file_clrRam();
void file_init();
void I2C_Init(void);
void IIC_Slave_readword(void);
void IIC_Slave_writeword(unsigned char Tx_Dat1,unsigned char Tx_Dat2,unsigned char Tx_Dat3);
void delayUs(unsigned char Time);
void DelayMs(unsigned char Time);
#endif
