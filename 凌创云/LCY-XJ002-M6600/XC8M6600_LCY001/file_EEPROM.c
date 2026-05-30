#include "XC8M6600.h"
#include "XJ_Define.h"
//---------------------------------------------
unsigned char E2PDAT_READH;		//read translated_text datatemporary buffer
unsigned char E2PDAT_READL;		

//========================================
// translated_text EEPROM
//========================================
void EEPROM_WRITE_INT(unsigned int reg_EEPDAT,unsigned char reg_EEPADR)
{
    unsigned char timeout = 0;
	E2PCON = 0x90;				//bit<7:4>:1001 translated_text EEPROM translated_text
								//bit2: translated_text 0: translated_text 1: translated_text
	TBRDL = reg_EEPADR;			// translated_text address
	E2PDATL	= reg_EEPDAT&0xFF;		// translated_text data
	E2PDATH = reg_EEPDAT>>8;
	E2PWREN = 1;				// translated_text enable
	while(E2PWREN)				// translated_text
	{
        if(timeout++ >= 50)
		{
			break;
		}
	}
//	E2PCON = 0x00; // translated_text
}
//========================================
// translated_text EEPROM
//========================================
void EEPROM_READ_INT(unsigned char reg_EEPADR)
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
		TBRD	_E2PDAT_READH	// translated_text 8 translated_text
		MOV		_E2PDAT_READL,a	// translated_text 8 translated_text
	__endasm;
	Read_data = E2PDAT_READH<<8;
	Read_data +=  E2PDAT_READL;
	E2PRDEN = 0;
}

