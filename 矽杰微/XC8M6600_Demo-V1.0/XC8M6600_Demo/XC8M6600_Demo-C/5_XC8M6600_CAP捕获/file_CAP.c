#include "XC8M6600.h" 
#include "XJ_Define.h"
//==============================================================================
volatile unsigned char reg_DatBuff_L1;
volatile unsigned char reg_DatBuff_H1;			//INT0-TC0capturedatatemporary buffer16 translated_text
volatile unsigned char reg_DatBuff_L2;
volatile unsigned char reg_DatBuff_H2;			//INT1-TC0capturedatatemporary buffer16 translated_text

unsigned char	reg_count1,reg_count2;
unsigned int	reg_DatBuff_temp1;
unsigned long	reg_DatBuff_sum1;
unsigned int	reg_Time_now1,reg_Time_set1;//captured value

unsigned int	reg_DatBuff_temp2;
unsigned long	reg_DatBuff_sum2;
unsigned int	reg_Time_now2,reg_Time_set2;//captured value

bit8	flag_mode;
reg8	flag_key;
//==============================================================================
//capturemode: capture translated_text
//optional2 translated_text trigger method: rising edge¡¢falling edge
// translated_text : capture translated_text = captured value * 1/Fcpu
//==============================================================================
void file_CAP()
{
//-------UART translated_text ----------
	SSICON0 = 0xa0;
	SSICON1 = 0x09;			//53
	SSICON0 |= 0x18;
	TC3CH = 0xe6;			//tc3=26*1/16M*2=3.25us
	TC3CL = 0xe6;			//3.25*32=104us-- translated_text baud rate9600
	TC3CON = 0xa8;
//--------TC0 translated_text ---------
	PORT5 = 0x00;
	P5CON = 0x01;			//in
	PORT6 = 0x00;
	P6CON = 0x01;			//in
	TC0C = 0;
	TC0CON = 0x8f;			//256frequency division
//------ translated_text interrupt----------
	EXINTCON = 0x11;		//bit<7:6>:EXINT1mode 00:disable 01:rising edge 10:falling edge 11:level translated_text
							//bit<5:4>:EXINT0mode 00:disable 01:rising edge 10:falling edge 11:level translated_text
							//bit3:PWM2duty cycleinterrupt translated_text
							//bit2:TC0capture translated_text 0:INT0(P50) 1:INT1(P60)
							//bit1:CMPOUT translated_text capture translated_text
							//bit0:1:INT0/1 translated_text capture translated_text 0:disable
							//INT0rising edge-capture translated_text level
//	EXINTCON = 0x21; //INT0falling edge-capture translated_text level
//	EXINTCON = 0x43; //INT1rising edge-capture translated_text level
//	EXINTCON = 0x83; //INT1falling edge-capture translated_text level
//----------------------
	INTE1 = 0x00;			//bit0:TC0interrupt
	INTE0 = 0x08;			//bit4:INT1 bit3:INT0
	INTF1 = 0;
	INTF0 = 0;
}

//==============================================================================
//captured value translated_text
//rising edgeenable translated_text level translated_text , falling edgeenable translated_text level translated_text
// translated_text : capture translated_text = captured value * 1/Fcpu
//==============================================================================
void file_CAP_lvbo()
{
	if(bit_capture1)//EX0-P50
	{
		bit_capture1 = 0;
		reg_DatBuff_temp1 = reg_DatBuff_H1 << 8;
		reg_DatBuff_temp1 += reg_DatBuff_L1;
		reg_DatBuff_sum1 += reg_DatBuff_temp1;
		reg_count1++;
		if(reg_count1 >= 8)
		{
			reg_count1 = 0;
			reg_Time_now1 = reg_DatBuff_sum1 / 8;	//8 translated_text captured value translated_text
			//-----UARToutput------(4ms)
			file_UART_TXD(0x11);
			file_UART_TXD(reg_Time_now1 >> 8);// translated_text
			file_UART_TXD(reg_Time_now1);	// translated_text
			file_UART_TXD(0x55);
			reg_DatBuff_sum1 = 0;
		}			
	}
//---------------------------------------------------
	if(bit_capture2)//EX1-P60
	{
		bit_capture2 = 0;
		reg_DatBuff_temp2 = reg_DatBuff_H2 << 8;
		reg_DatBuff_temp2 += reg_DatBuff_L2;
		reg_DatBuff_sum2 += reg_DatBuff_temp2;
		reg_count2++;
		if(reg_count2 >= 8)
		{
			reg_count2 = 0;
			reg_Time_now2 = reg_DatBuff_sum2 / 8;	//8 translated_text captured value translated_text
			//-----UARToutput------(4ms)
			file_UART_TXD(0x22);
			file_UART_TXD(reg_Time_now2 >> 8);// translated_text
			file_UART_TXD(reg_Time_now2);	// translated_text
			file_UART_TXD(0xaa);
			reg_DatBuff_sum2 = 0;
		}			
	}
}
//===================================
//UARTtransmitdata
//===================================
void file_UART_TXD(unsigned char reg_uartTXD)
{
	SSIBUF = reg_uartTXD;
	while(!TI);
	TI = 0;
}
