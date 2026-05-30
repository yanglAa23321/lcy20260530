// 1) translated_text mode translated_text ,TC0wake upIDLE,145ms 8.9uA@5V
// 2) translated_text mode translated_text ,TC1wake upIDLE,118ms 10uA@5V
// 3) translated_text mode translated_text ,TC2wake upIDLE,118ms 10uA@5V
// 4) translated_text mode translated_text ,TC3wake upIDLE,145ms 9uA@5V
//===================================
#include "XC8M6600.h" 
#include "XJ_Define.h"
//===================================
//===================================
unsigned char reg_sleep_cnt1;
//===================================
// translated_text mode translated_text ,TC0wake upIDLE
//TC0 translated_text wake up translated_text =(65536-TC0C)*TC0frequency division*(1/ translated_text RC translated_text )=255*2*(1/ translated_text )
//===================================
void file_tc0_wakeIDLE_set()
{
	TC0C = 0;	
	TC0CON = 0xc8;			//2frequency division
	NOP();
	NOP();
	INTF1 = 0x00;
	INTF0 = 0x00;				
	IDLE = 1;				//1: translated_text SLEEP translated_text mode, translated_text
	TC0WE = 1;				//1:TC0wake upenable, translated_text wake up translated_text mode
	CLKMD = 1;				//1:ILRC 0:IHRC
	STPHX = 1;				//1:IHRCdisable 0:IHRCenable
}
void file_tc0_exitIDLE_set()//; translated_text IDLE translated_text
{ 			
	IDLE = 0;				//0: translated_text SLEEP translated_text mode
	TC0WE = 0;				//0:TC0 wake updisable
	STPHX = 0;				//0:IHRCenable
	CLKMD = 0;				//0: translated_text IHRC
}
//===================================
// translated_text mode translated_text ,TC1wake upIDLE
//TC1 translated_text wake up translated_text =PRD*(1/ translated_text )=255*(1/ translated_text )
//===================================
void file_tc1_wakeIDLE_set()
{
	TC1PRDL = 255;			//period translated_text
	TC1CON = 0x88;
	NOP();
	NOP();		
	INTF1 = 0x00;
	IDLE = 1;				//1: translated_text SLEEP translated_text mode, translated_text
	TC1WE = 1;				//1:TC1wake upenable, translated_text wake up translated_text mode

	CLKMD = 1;				//1:ILRC 0:IHRC
	STPHX = 1;				//1:IHRCdisable 0:IHRCenable
}

void file_tc1_exitIDLE_set()// translated_text IDLE translated_text
{
	IDLE = 0;				// translated_text SLEEP translated_text mode

	TC1WE = 0;				//0:PWMwake updisable
	STPHX = 0;				//0:IHRCenable
	CLKMD = 0;				//0: translated_text IHRC
}
//===================================
// translated_text mode translated_text ,TC2wake upIDLE
//TC2 translated_text wake up translated_text =PRD*(1/ translated_text )=255*(1/ translated_text )
//===================================
void file_tc2_wakeIDLE_set()
{
	TC2PRDL = 255;			//period translated_text
	TC2CON = 0x88;
	NOP();
	NOP();		
	INTF1 = 0x00;
	IDLE = 1;				//1: translated_text SLEEP translated_text mode, translated_text
	TC2WE = 1;				//1:TC2wake upenable, translated_text wake up translated_text mode

	CLKMD = 1;				//1:ILRC 0:IHRC
	STPHX = 1;				//1:IHRCdisable 0:IHRCenable
}

void file_tc2_exitIDLE_set()// translated_text IDLE translated_text
{
	IDLE = 0;				// translated_text SLEEP translated_text mode

	TC2WE = 0;				//0:PWMwake updisable
	STPHX = 0;				//0:IHRCenable
	CLKMD = 0;				//0: translated_text IHRC
}

//===================================
// translated_text mode translated_text ,TC3wake upIDLE
//TC3 translated_text wake up translated_text =(256-TC3CH)*(1/ translated_text )*frequency division=256*(1/ translated_text )*2
//===================================
void file_tc3_wakeIDLE_set()
{
	TC3CL = 0;				//
	TC3CH = 0;				//
	TC3CON = 0xa8;
	NOP();
	NOP();		
	INTF1 = 0x00;
	IDLE = 1;				//1: translated_text SLEEP translated_text mode, translated_text
	TC3WE = 1;				//1:TC3wake upenable, translated_text wake up translated_text mode
	TC3CKS = 1;				//1:ILRC 0:Fosc
	CLKMD = 1;				//1:ILRC 0:IHRC
	STPHX = 1;				//1:IHRCdisable 0:IHRCenable
}

void file_tc3_exitIDLE_set()// translated_text IDLE translated_text
{
	IDLE = 0;				// translated_text SLEEP translated_text mode
	TC3CKS = 0;				//1:ILRC 0:Fosc
	TC3WE = 0;				//0:wake updisable
	STPHX = 0;				//0:IHRCenable
	CLKMD = 0;				//0: translated_text IHRC
}

//===================================
// translated_text
//===================================
void file_IDLEWake_slep()
{
	for(reg_sleep_cnt1 = 0;reg_sleep_cnt1 < 10;reg_sleep_cnt1++)
	{
		DI();
		CWDT();
	//----------------------------------------------------------
		file_tc0_wakeIDLE_set();	// translated_text mode translated_text ,TC0wake upIDLE
	//	file_tc1_wakeIDLE_set();	// translated_text mode translated_text ,TC1wake upIDLE
	//	file_tc2_wakeIDLE_set();	// translated_text mode translated_text ,TC2wake upIDLE
	//	file_tc3_wakeIDLE_set();	// translated_text mode translated_text ,TC3wake upIDLE
	//----------------------------------------------------------
	//Slep_Star:
		SLEEP();
		NOP();
		NOP();
	//----------------------------------------------------------
		file_tc0_exitIDLE_set();	// translated_text mode translated_text ,TC0wake upIDLE
	//	file_tc1_exitIDLE_set();	// translated_text mode translated_text ,TC1wake upIDLE
	//	file_tc2_exitIDLE_set();	// translated_text mode translated_text ,TC2wake upIDLE
	//	file_tc3_exitIDLE_set();	// translated_text mode translated_text ,TC3wake upIDLE
	//----------------------------------------------------------
	}
	reg_sleep_cnt1 = 0;
	io_ledOut = 1;	
	NOP();
	NOP();
	io_ledOut = 0; 
}
