#include "XC8P8610.h"
#include "XJ_Define.h"

unsigned char reg_AckCnt;
unsigned char i2c_dataTemp,i2c_cnt,r_add,w24_data,data24;//i2c_dataTemp- translated_text data
//flag bit
bit88	flag_mode8;
#define	bit_writeDataEn	flag_mode8.b0 // translated_text dataflag bit
#define	bit_end10ms		flag_mode8.b1 // translated_text datadelay translated_text flag bit
/***************************************
* translated_text : void file_delayUs()
*Function translated_text : delay translated_text us, translated_text
*input:
*output: translated_text
* translated_text variable: I2C_SCL, I2C_SDA
* translated_text : translated_text
****************************************/ 
void file_delayUs()//8M4CLK 8us
{
	NOP();
 	NOP();
 	NOP();
 	NOP();
 	NOP();
 	NOP();
 	NOP();
 	NOP();
 	NOP();
 	NOP();
}
/*---------------------------------------------------------------
* translated_text :void DelayUs(unsigned char Time)
* translated_text translated_text : translated_text delay translated_text --8M-2T
* inputparameters:Time
* translated_text parameters: translated_text
*--------------------------------------------------------------*/
void delayUs(unsigned char Time)//delayUs(10)=47us
{
	unsigned char a;
	for(a=0;a<Time;a++)
	{
		NOP();
	}
} /**/            
/*---------------------------------------------------------------
* translated_text :void DelayMs(unsigned char Time)
* translated_text translated_text : translated_text delay translated_text 1ms/8M4CLK
* inputparameters:Time
* translated_text parameters: translated_text
*--------------------------------------------------------------*/
void delayMs(unsigned char Time)
{
	unsigned char a,b;
	for(a=0;a<Time;a++)
	{
		for(b=0;b<5;b++)
		{
		 	delayUs(48); // translated_text 1%
		}
	}
}

/*==========================================
* translated_text : void i2c_start(void)
*Function translated_text : translated_text start
*input: translated_text
*output: translated_text
* translated_text variable: I2C_SCL, I2C_SDA
* translated_text : translated_text
//==========================================*/
void i2c_start(void)// translated_text IIC translated_text
{ 
	setSdaOut;		//sda translated_text output
	setSclOut;		//scl translated_text output

 	I2C_SDA=1;		// translated_text data translated_text
 	NOP();
 	I2C_SCL=1;		// translated_text
 	file_delayUs();
 	I2C_SDA=0;		// translated_text
 	file_delayUs();
 	I2C_SCL=0;		// translated_text I2C translated_text , translated_text transmit translated_text data
 	file_delayUs();
} 
/***************************************
* translated_text : void i2c_stop(void)
*Function translated_text : translated_text
*input: translated_text
*output: translated_text
* translated_text variable: I2C_SCL, I2C_SDA
* translated_text : translated_text
****************************************/
void i2c_stop(void)
{
	setSdaOut;		//;sda translated_text output
	setSclOut;		//;scl translated_text output
	
	I2C_SCL = 0;
    I2C_SDA = 0;	// translated_text data translated_text
    file_delayUs();
    I2C_SCL = 1;	// translated_text
    file_delayUs();
    I2C_SDA = 1;	// translated_text
    file_delayUs();       
}
// translated_text
// translated_text : 1, receive translated_text
// 0, receive translated_text
unsigned char i2c_Wait_ack(void)
{
	setSdaIn;		//sda translated_text input
	I2C_SDA	=1;
	file_delayUs(); 
	I2C_SCL	=1;
	file_delayUs();

    reg_AckCnt=0;
    while(I2C_SDA) 	// translated_text 0detect translated_text , translated_text ; translated_text 1, translated_text , translated_text
    {		
        if(++reg_AckCnt>250)
    	{	
			i2c_stop();
    		return 1;
    	}
    }
	I2C_SCL	=0;
	NOP();
 	return 0;
}
/***************************************
* translated_text : void i2c_ack()
*Function translated_text : translated_text ACK translated_text
*input:
*output: translated_text
* translated_text variable: I2C_SCL, I2C_SDA
* translated_text : translated_text
****************************************/
void i2c_ack(void)// translated_text check
{
	I2C_SCL=0;
	setSdaOut;
	I2C_SDA=0;
	file_delayUs();
	I2C_SCL=1;
	file_delayUs();
	I2C_SCL=0;
}
/***************************************
* translated_text : void mnack()
*Function translated_text : translated_text ACK translated_text
*input:
*output: translated_text
* translated_text variable: I2C_SCL, I2C_SDA
* translated_text : translated_text
****************************************/
void mnack(void)// translated_text ACK translated_text
{
    I2C_SCL = 0;
	setSdaOut;
	I2C_SDA = 1;
    file_delayUs();
    I2C_SCL = 1;
    file_delayUs();
    I2C_SCL = 0;
}
/***************************************
* translated_text : void file_i2c_write8bit(uchar date_w24)
*Function translated_text : translated_text I2C
*input: translated_text data, translated_text
*output: translated_text
* translated_text variable: I2C_SCL, I2C_SDA
* translated_text slave translated_text , 1, translated_text , 0, translated_text
****************************************/ 
void file_i2c_write8bit(uchar date_w24)	// translated_text SDA translated_text transmit translated_text data translated_text
{ 
	setSdaOut;		//;sda translated_text output
	setSclOut;		//;scl translated_text output
	I2C_SCL=0;
 	 
	for(i2c_cnt=0;i2c_cnt<8;i2c_cnt++)
	{
		if((date_w24&0x80)>>7)
		{
		   	I2C_SDA=1; 
		}
		else
		{
		   	I2C_SDA=0; 
		} 
		date_w24<<=1; 	  
		file_delayUs();   // translated_text TEA5767 translated_text delay translated_text
		I2C_SCL=1;
		file_delayUs();
		I2C_SCL=0;	
		file_delayUs();
	 } 
}
/***************************************
* translated_text : uchar file_i2c_read8bit(void)
*Function translated_text : translated_text I2C
*input: translated_text
*output: translated_text data, translated_text
* translated_text variable: I2C_SCL, I2C_SDA
* translated_text : translated_text
*/// translated_text 1 translated_text £¬ack=1 translated_text £¬ translated_text ACK£¬ack=0£¬ translated_text nACK 
/****************************************/ 
uchar file_i2c_read8bit(unsigned char ack)// translated_text SDA translated_text read translated_text data translated_text
{	
	setSdaIn;			//sda translated_text input

 	i2c_dataTemp=0x00;
 	for(i2c_cnt=0;i2c_cnt<8;i2c_cnt++)
 	{
	  	I2C_SCL=0;
	  	file_delayUs(); 
		I2C_SCL=1;
	  	file_delayUs(); 
		
		i2c_dataTemp<<=1;
		if(I2C_SDA)  i2c_dataTemp++;
		file_delayUs();
	}
	if (!ack)
        mnack();	//transmitnACK
    else
        i2c_ack(); //transmitACK
	return i2c_dataTemp;
}
/***************************************
* translated_text : file_i2c_writeByte(uchar w_add,uchar w24_data)
*Function translated_text : translated_text data
*input: datastartaddress, translated_text data translated_text ,data translated_text
*output: translated_text
* translated_text variable: translated_text
* translated_text : i2c_start(),file_i2c_write8bit(),i2c_stop(),TestAck()
* translated_text : translated_text , translated_text array, translated_text transmit translated_text data
****************************************/ 
void   file_i2c_writeByte()/////	///// translated_text 24 translated_text W_ADDaddress translated_text
{ 
	i2c_start();
	file_i2c_write8bit(0xa0);		// translated_text 24C02
	i2c_Wait_ack();
	file_i2c_write8bit(r_add);		//address
	i2c_Wait_ack();
	file_i2c_write8bit(w24_data);	// translated_text data
	i2c_Wait_ack();
	i2c_stop(); 
} 
/***************************************
* translated_text : file_i2c_readByte(uchar r_add)
*Function translated_text : translated_text data
*input: datastartaddress,readdata translated_text ,data translated_text
*output: translated_text
* translated_text variable: translated_text
* translated_text : i2c_start(),file_i2c_write8bit(),file_i2c_read8bit(),Ack(),NoAck(),i2c_stop(),TestAck()
****************************************/ 
void file_i2c_readByte() // translated_text 24 translated_text R_ADDaddress translated_text ////dataREAD24_DATA////
{  
	i2c_start();					// translated_text IIC translated_text
	file_i2c_write8bit(0xa0);		// translated_text SDA translated_text transmit translated_text data translated_text
	i2c_Wait_ack();
	file_i2c_write8bit(r_add);		//address
	i2c_Wait_ack();
	i2c_start();
	file_i2c_write8bit(0xa1);		// translated_text 24C02
	i2c_Wait_ack();
	data24=file_i2c_read8bit(0);	// translated_text temp_1 translated_text , translated_text SDA translated_text read translated_text data translated_text
	//mnack(); //transmit translated_text
	i2c_stop(); 
}
//**********************************************************************/
//name :file_write24C02()
//in : translated_text
//out :
//function	: translated_text data translated_text 24C02 translated_text
//**********************************************************************/
void	file_write24C02()
{
	r_add = 0x20;
	w24_data=0xab;
	file_i2c_writeByte();
	delayMs(10);

	r_add = 0x21;
	w24_data=0xcd;
	file_i2c_writeByte();
	delayMs(10);

	r_add = 0x22; 
	w24_data=0xef;
	file_i2c_writeByte();
	delayMs(10);
} 
//**********************************************************************/
//name :file_read24C02()
//in : translated_text
//out :
//function	: translated_text 24C02 translated_text data translated_text
//**********************************************************************/
void	file_read24C02()
{
	r_add = 0x20;
	file_i2c_readByte();
	reg_temp1=data24;
	r_add = 0x21;
	file_i2c_readByte();
	reg_temp2=data24;
	r_add = 0x22;
	file_i2c_readByte();
	reg_temp3=data24;
}
