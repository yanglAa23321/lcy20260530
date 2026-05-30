#define EI()  __asm__(" ei ")
#define DI()  __asm__(" di ")
#define NOP() __asm__(" nop ")
#define CWDT() __asm__(" cwdt ")
#define SLEEP() __asm__(" sleep ")

#define PUSH(A_REG,R3_REG)	__asm__("mov "#A_REG",a\n swap "#A_REG"\n swapa STATUS\n mov "#R3_REG",a")	//interrupt translated_text
#define POP(A_REG,R3_REG)	__asm__("swapa "#R3_REG"\n mov STATUS,a\n swapa "#A_REG)

// translated_text
#define uchar	unsigned char
#define uint	unsigned int
#define ushort  unsigned short

//Port definitions
#define I2C_SDA		PORT6_4  
#define I2C_SCL		PORT6_6  

//SDA translated_text pull-up
#define	setSdaOut	(P6CON = 0xef)	//sda translated_text output
#define	setSdaIn 	(P6CON = 0X10)	//sda translated_text input translated_text
#define	setSclOut	(P6CON = 0xaf)	//scl translated_text output

//////////24c translated_text /////////////////////////////////
////////////////// translated_text ////////////////////////////////////////
void 	i2c_start(void);					// translated_text IIC translated_text
void 	i2c_stop(void);						//stopIIC translated_text data translated_text
void	i2c_ack(void);						// translated_text check
void 	file_i2c_write8bit(uchar date_w24);	// translated_text SDA translated_text transmit translated_text data translated_text
uchar	file_i2c_read8bit(unsigned char ack);	// translated_text SDA translated_text read translated_text data translated_text
void	file_delayUs(void);
void	delayUs(unsigned char Time);
void	delayMs(unsigned char Time);
void	file_write24C02();
void	file_read24C02();
//---------------------Bit definitions---------------------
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
}bit88; //bit operations only

//Data definitions
#define	data_tc0 6
#define data_contw 0x8A	 	//;enable translated_text frequency division, 8frequency division
//Register definitions
extern unsigned char reg_temp1;
extern unsigned char reg_temp2;
extern unsigned char reg_temp3;

//UART translated_text P65
#define C_UART_TX       P6CON		// set port direction register
#define P_UART_TX       PORT6		// translated_text data translated_text
#define N_UART_TX		5			// set port index
