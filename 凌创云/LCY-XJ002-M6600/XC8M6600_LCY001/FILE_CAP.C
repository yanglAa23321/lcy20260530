#include "XC8M6600.h" 
#include "XJ_Define.h"
//==============================================================================
volatile unsigned char reg_DatBuff_L1;
volatile unsigned char reg_DatBuff_H1;			//INT0-TC0capturedatatemporary buffer16 translated_text
volatile unsigned int	Time_Hall;//captured value

unsigned char	reg_count1;
unsigned int	reg_DatBuff_sum1;
//==============================================================================
//captured value translated_text
//rising edgeenable translated_text level translated_text , falling edgeenable translated_text level translated_text
// translated_text : capture translated_text = captured value * 1/Fcpu
//==============================================================================
void file_CAP_lvbo()
{
    unsigned int reg_DatBuff_temp1;
	if(bit_capture1)//EX0-P50
	{
		bit_capture1 = 0;
		reg_DatBuff_temp1 = reg_DatBuff_H1 << 8;
		reg_DatBuff_temp1 += reg_DatBuff_L1;
        reg_DatBuff_sum1 += (reg_DatBuff_temp1 >> 2);
		reg_count1++;
		if(reg_count1 >= 4)
		{
			reg_count1 = 0;
			bit_cap_OK = 1;
            Time_Hall = reg_DatBuff_sum1;    //4 translated_text captured value translated_text
			reg_DatBuff_sum1 = 0;
			Q2 = Time_Hall-My_flag[Adva_phase];
		}			
	}
//---------------------------------------------------
}
