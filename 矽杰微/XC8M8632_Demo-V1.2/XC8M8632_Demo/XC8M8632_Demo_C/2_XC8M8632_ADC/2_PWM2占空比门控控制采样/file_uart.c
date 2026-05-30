#include "XC8M8632.h"
#include "XJ_Define.h"
//================================================
char R_UART_TX_BUF;
char R_UART_TX_CNT;
char R_UART_TX_DELAY;

#define C_UART_TX       P6CON		// set port direction register
#define P_UART_TX       PORT6		// translated_text data translated_text
#define N_UART_TX		7			// set port index
//====================================================================
//Program name:File_UART_TX
// translated_text translated_text : translated_text UART translated_text
//16M/4T	baud rate38400 translated_text 8 translated_text data
//====================================================================
void File_UART_TX(void)
{
	__asm;
			nop
				
			btc		C_UART_TX,N_UART_TX			// translated_text output

			mov		_R_UART_TX_BUF,a
			mov		a,@8
			mov		_R_UART_TX_CNT,a
Start:
			btc		P_UART_TX,N_UART_TX			// translated_text
			nop									// translated_text
			jmp		$+1							// translated_text
			jmp		$+1							// translated_text
			call	File_Delay_26us

Uart_TxData:	
			rcr		_R_UART_TX_BUF				// translated_text data translated_text 1 translated_text 0
			jbts	STATUS,0
			jmp		Send_0
Send_1:
			nop									// translated_text
			bts		P_UART_TX,N_UART_TX			//1
			jmp		Send_Dly
Send_0:	
			btc		P_UART_TX,N_UART_TX			//0
			jmp		Send_Dly
Send_Dly:
			call	File_Delay_26us	
			dj		_R_UART_TX_CNT
			jmp		Uart_TxData
Stop:
			bts		P_UART_TX,N_UART_TX			//Stop translated_text
			call	File_Delay_26us
			call	File_Delay_26us
			//EI
			nop
			ret
	__endasm;
}

//====================================================================
//Program name:File_Delay_26us
// translated_text translated_text : translated_text UARTcommunication translated_text delay
//====================================================================
void delay(void)
{
__asm;
File_Delay_26us:
			mov		a,@26
			mov		_R_UART_TX_DELAY,a
			jmp		Delay_26us_1
Delay_26us_1:
			dj		_R_UART_TX_DELAY
			jmp		Delay_26us_1
			ret
__endasm;
}


