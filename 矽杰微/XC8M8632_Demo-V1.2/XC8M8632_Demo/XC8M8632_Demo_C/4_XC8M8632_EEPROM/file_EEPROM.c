#include "XC8M8632.h"
#include "XJ_Define.h"
//---------------------------------------------
unsigned char E2PDAT_READH;		//read translated_text datatemporary buffer
unsigned char E2PDAT_READL;		
unsigned char reg_EEPDATH;		// translated_text 8 translated_text data
unsigned char reg_EEPDATL;		// translated_text 8 translated_text data
unsigned char reg_EEPADR;		// translated_text address
unsigned char reg_delay_count;	//write-timeout counter
unsigned int E2PDAT_READ;		// translated_text E216 translated_text data
bit8	flag_mode;
reg8	flag_key;
//========================================
// translated_text EEPROM
//========================================
void EEPROM_WRITE_BYTE(unsigned char reg_EEPDATH,unsigned char reg_EEPDATL,unsigned char reg_EEPADR)
{
	E2PCON = 0x90;				//bit<7:4>:1001 translated_text EEPROM translated_text
								//bit2: translated_text 0: translated_text 1: translated_text
	TBRDL = reg_EEPADR;			// translated_text address
	E2PDATL	= reg_EEPDATL;		// translated_text data
	E2PDATH = reg_EEPDATH;
	E2PWREN = 1;				// translated_text enable
	while(E2PWREN)				// translated_text
	{
		if(reg_delay_count++ >= 50) 
		{
			reg_delay_count = 0;
			io_e2_err = 1;
			break;
		}
	}
	reg_delay_count = 0;
//	E2PCON = 0x00; // translated_text
}
//========================================
// translated_text EEPROM
//========================================
void EEPROM_READ_BYTE(unsigned char reg_EEPADR)
{
	TBRDL = reg_EEPADR;			// translated_text address
	E2PRDEN = 1;				// translated_text enable
	NOP();
	NOP();
	NOP();
	NOP();
	NOP();
	NOP();
	__asm
		TBRD	_E2PDAT_READH		
		MOV		_E2PDAT_READL,a		
	__endasm;
	E2PRDEN = 0;
}

