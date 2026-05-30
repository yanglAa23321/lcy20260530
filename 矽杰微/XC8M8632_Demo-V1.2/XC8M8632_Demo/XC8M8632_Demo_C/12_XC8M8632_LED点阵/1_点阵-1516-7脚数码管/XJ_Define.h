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
#define io_key      PORT5_0	//
#define io_ledOut	PORT6_1  
#define io_led2Out  PORT6_7 

#define IO_SMG6		PORT5_3  
#define IO_SMG5		PORT5_2 
#define IO_SMG4		PORT5_1  
#define IO_SMG3		PORT5_0 
#define IO_SMG2		PORT6_7  
#define IO_SMG1		PORT6_6 
//========================================
//Data definitions
//========================================
#define	data_tc0	6		//
//========================================
//Register definitions
//========================================
unsigned char led_num;
unsigned char Reg_SMGBuff;
//========================================
//Bit definitions
//========================================
typedef union{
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
}bit8; //bit operations only
bit8	flag_mode;
//#define bit_capture flag_mode.b0
//#define bit_adrun_EN flag_mode.b1
#define				bit_time_1ms		flag_mode.b2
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
reg8		Reg_SMG_Ge;	
#define			bit_A4		Reg_SMG_Ge.oneBit.b0 	
#define			bit_B4		Reg_SMG_Ge.oneBit.b1 
#define			bit_C4		Reg_SMG_Ge.oneBit.b2
#define			bit_D4		Reg_SMG_Ge.oneBit.b3
#define			bit_E4		Reg_SMG_Ge.oneBit.b4
#define			bit_F4		Reg_SMG_Ge.oneBit.b5
#define			bit_G4		Reg_SMG_Ge.oneBit.b6

reg8		Reg_SMG_Shi;	
#define			bit_A3		Reg_SMG_Shi.oneBit.b0 	
#define			bit_B3		Reg_SMG_Shi.oneBit.b1 
#define			bit_C3		Reg_SMG_Shi.oneBit.b2
#define			bit_D3		Reg_SMG_Shi.oneBit.b3
#define			bit_E3		Reg_SMG_Shi.oneBit.b4
#define			bit_F3		Reg_SMG_Shi.oneBit.b5
#define			bit_G3		Reg_SMG_Shi.oneBit.b6

reg8		Reg_SMG_Bai;	
#define			bit_A2		Reg_SMG_Bai.oneBit.b0 	
#define			bit_B2		Reg_SMG_Bai.oneBit.b1 
#define			bit_C2		Reg_SMG_Bai.oneBit.b2
#define			bit_D2		Reg_SMG_Bai.oneBit.b3
#define			bit_E2		Reg_SMG_Bai.oneBit.b4
#define			bit_F2		Reg_SMG_Bai.oneBit.b5
#define			bit_G2		Reg_SMG_Bai.oneBit.b6

reg8		Reg_SMG_Qian;	
#define			bit_A1		Reg_SMG_Qian.oneBit.b0 	
#define			bit_B1		Reg_SMG_Qian.oneBit.b1 
#define			bit_C1		Reg_SMG_Qian.oneBit.b2
#define			bit_D1		Reg_SMG_Qian.oneBit.b3
#define			bit_E1		Reg_SMG_Qian.oneBit.b4
#define			bit_F1		Reg_SMG_Qian.oneBit.b5
#define			bit_G1		Reg_SMG_Qian.oneBit.b6

reg8		Reg_SMG_Bz1;	
#define			bit_K1		Reg_SMG_Bz1.oneBit.b0 	
#define			bit_K2		Reg_SMG_Bz1.oneBit.b1 
#define			bit_K3		Reg_SMG_Bz1.oneBit.b2
#define			bit_K4		Reg_SMG_Bz1.oneBit.b3
#define			bit_K5		Reg_SMG_Bz1.oneBit.b4
#define			bit_K6		Reg_SMG_Bz1.oneBit.b5
#define			bit_K7		Reg_SMG_Bz1.oneBit.b6

reg8		Reg_SMG_Bz2;	
#define			bit_K8		Reg_SMG_Bz2.oneBit.b0 	
#define			bit_K9		Reg_SMG_Bz2.oneBit.b1 
#define			bit_K10		Reg_SMG_Bz2.oneBit.b2
#define			bit_K11		Reg_SMG_Bz2.oneBit.b3
#define			bit_K12		Reg_SMG_Bz2.oneBit.b4

//========================================
//Function declarations
//========================================
void file_clrRam();
void file_init();
void led_BD_init();
void file_led_scan(void);
void file_SMG_display();
#endif
