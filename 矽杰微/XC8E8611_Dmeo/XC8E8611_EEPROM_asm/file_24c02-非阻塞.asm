;================宏定义========================
sda					==	port6.4			;SDA口需要开上拉
scl					==	port6.6  

port_scl			==	p6con
port_sda			==	p6con 

data_set_sclOut		==	0B10111111		;scl设为输出
data_set_sdaOut		==	0B11101111		;sda设为输出
data_set_SdaIn		==	0B00010000		;sda设为输入口	

READ24C02           ==	0xa1
WRITE24C02          == 	0xa0
;----sad 24c02---------------
set_sda   macro
          bts        port6,4 
endm
;============================
clr_sda   macro
          btc        port6,4 
endm
;----sclk 24c02--------------
set_scl   macro
          bts        port6,6			;p6,6; 
endm
;============================
clr_scl   macro
          btc        port6,6		;p6,6;
endm
;---SDA设为输出---------
set_sdaOut	macro
	mov		a,port_sda
	and		a,@data_set_sdaOut		;sda设为输出 
	mov		port_sda,a  
endm
;---SDA设为输入---------
set_SdaIn	macro
	mov		a,port_sda
	or		a,@data_set_SdaIn	 
	mov		port_sda,a
endm
;---Scl设为输出---------
set_sclOut	macro    	
	mov		a,port_scl
	and		a,@data_set_sclOut		;scl设为输出 
  	mov		port_scl,a
endm
;--------------寄存器定义-----------------------
bit_24C02Err			==	0x10.0
bit_noAck				==	0x10.1
read_24c02_temp2		==	0X29 
read_24c02_temp1		==	0X2a 
i2c_add					==	0x2b
i2c_dat					==	0x2c

i2c_buff              	==	0x2d 	;写缓冲数据
i2c_cnt              	==  0x2e   	;移动数据  
;=============================
;=======letter delay==========
;=============================  
nop_8:
		jmp		$+1
		jmp  	$+1
nop_6:
		jmp 	$+1
		cwdt
nop_2:
		jmp		$+1
		jmp 	$+1
		ret 
;-------------------------------
;function   :   start_24c02
;in         :   none
;out        :   none
;description:   start iic bus
; I2C总线起始位 
;-------------------------------
i2c_start: 
		set_sdaOut		;sda设为输出  
		set_sclOut		;scl设为输出  
     	    
		set_sda
		set_scl
		call 	nop_8	;8.19us >4.7us
		clr_sda
		call	nop_8	;>4us
		clr_scl
		call 	nop_6	;>4.7us
		ret  
;-------------------------------
;function   :   stop_24c02
;in         :   none
;out        :   none
;description:   stop iic bus
; I2C总线结束位 
;-------------------------------
i2c_stop:
		set_sdaOut		;sda设为输出  
		set_sclOut		;scl设为输出  
     
		clr_scl
		clr_sda
		call 	nop_8
		set_scl
		call 	nop_8               ;>4us
		set_sda
		call 	nop_8               ;>4.7us 
		ret  
;-------------------------------
;function   :   i2c_ack
;in         :   none
;out        :   none
;description:   检测应答信号
;-------------------------------
i2c_ack:
		btc  	bit_24C02Err 
           
		set_SdaIn	  
     	  
		set_scl
		call 	nop_8
		jbtc	sda
		bts		bit_24C02Err 
          	 
		set_sdaOut		;sda设为输出  
		set_sclOut		;scl设为输出  
          
		clr_scl
		ret 
;-----------两次无应答，退出---------------
noAckRet:
		btc		bit_noAck
		clr		i2c_buff			;2次无应答，退出，并清除i2c_buff 
		mov  	a,i2c_buff 
		ret          	
;===============================
;===============================
sendAck:
		clr_sda
		call 	nop_8
		set_scl
		call	nop_8
		clr_scl
		call	nop_6
		ret 
;-------------------------------
;function   :   i2c_write_8bit
;in         :   i2c_buff
;out        :   none
;description:   write 8 bit to 24c02
;-------------------------------
i2c_write_8bit:
		mov  	i2c_buff,a
		mov  	a,@8
		mov 	i2c_cnt,a 
write_8bit:  
		clr_scl
		call	nop_2
		lcr 	i2c_buff 
		jbts	c
		jmp  	send_zero
		set_sda
		jmp 	w_deal
send_zero:
		clr_sda
w_deal:
		call 	nop_8
		set_scl
		call  	nop_8
          
		dj	 	i2c_cnt 
		jmp  	write_8bit
          
		clr_scl
		call	nop_2
		ret 
;-------------------------------
;function   :   i2c_read_8bit
;in         :   none
;out        :   r_from_24c02
;description:   read 8 bit from 24c02
;-------------------------------
i2c_read_8bit: 
		set_SdaIn		;sda设为输入口	  

		mov 	a,@8
		mov 	i2c_cnt,a
		clr		i2c_buff 
read_8bit:
		clr_scl
		call 	nop_8
		call 	nop_8
		;call	delay15us
		set_scl
		call 	nop_8
          	
		btc  	c
		jbtc 	sda
		bts  	c 
		lcr 	i2c_buff
          	
		dj		i2c_cnt
		jmp 	read_8bit
           
		set_sdaOut		;sda设为输出  
		set_sclOut		;scl设为输出  
          
		clr_scl
		call 	nop_6 
		ret 
;---------------------------------
;function   :   i2c_read_byte
;in         :   none
;out        :   none
;description:   从24C02中读出8位数据
;---------------------------------
i2c_read_byte:
		di   
		call	i2c_start              	;START
		mov 	a,@WRITE24C02        	;SLAVE ADDRESS
		call	i2c_write_8bit
		call 	i2c_ack
		
		jbts	bit_24C02Err
		jmp		read_address
		jbtc	bit_noAck
		jmp		noAckRet
		bts		bit_noAck			
		jmp		i2c_read_byte 
read_address:          
		mov  	a,i2c_add				;起始读地址 @0x50 			;学习寄存地址  BYTE ADDRESS     
		call 	i2c_write_8bit
		call 	i2c_ack

		jbts  	bit_24C02Err 
		jmp 	set_read
        jbtc	bit_noAck
		jmp		noAckRet
		bts		bit_noAck
		jmp		set_read
set_read:           
		call 	i2c_start              	;START 
		mov 	a,@READ24C02
		call	i2c_write_8bit          ;SLAVE ADDRESS
		call	i2c_ack
		
		jbts	bit_24C02Err
		jmp		read_data  
        jbtc	bit_noAck
		jmp		noAckRet
		bts		bit_noAck
		jmp		set_read		 
;------------读一个数据----------------------          	
read_data:
		call 	i2c_read_8bit          ;STOP  
		call  	i2c_stop   
		mov  	a,i2c_buff   
		ret 
;---------------------------------
;function   :   i2c_write_byte
;in         :   none
;out        :   none
;description:   写入1位数据
;---------------------------------
i2c_write_byte: 
		di  
		call  	i2c_start        	;START
		mov  	a,@WRITE24C02
		call 	i2c_write_8bit           ;SLAVE ADDRESS
		call 	i2c_ack
		
		jbts	bit_24C02Err
        jmp		write_address
		jbtc	bit_noAck
		jmp		noAckRet
		bts		bit_noAck
		jmp		i2c_write_byte			;第一次无应答则重新写
write_address:          
		mov		a,i2c_add         	;
		call   	i2c_write_8bit           	;BYTE ADDRESS
		call   	i2c_ack
	
		jbts 	bit_24C02Err
        jmp		write_data
		jbts	bit_noAck
		jmp		noAckRet
		bts		bit_noAck
		jmp		write_address
write_data:	 
		mov    	a,i2c_dat       	;写的数据
		call   	i2c_write_8bit           	;DATA N
		call   	i2c_ack

		jbts	bit_24C02Err
		jmp		write_stop
		jbtc	bit_noAck
		jmp		noAckRet
		bts		bit_noAck
		jmp		write_data
write_stop:
		call   	i2c_stop
		ret 
;----------------24c02读写测试------------------
file_24c02Test: 
		mov		a,@0x22
		mov  	i2c_add,a 
		mov		a,@0x99
		mov		i2c_dat,a
		call	i2c_write_byte
		  
		call	delay_10ms
;--------------读出无线地址--------------------
		mov		a,@0x22			
		mov		i2c_add,a  
;--------------读3位无线地址 ------------------   
		call 	i2c_read_byte 				 
		mov		read_24c02_temp1,a 
		mov		a,read_24c02_temp1
		mov		BH_HIGH_BUFF1,a		//读1位 
;--------------读出无线地址--------------------
	;	mov		a,@0x01			
	;	mov		i2c_add,a  
;--------------读3位无线地址 ------------------   
	;	call 	i2c_read_byte 				 
	;	mov		read_24c02_temp2,a 
	;	mov		a,read_24c02_temp2
	;	mov		BH_HIGH_BUFF2,a		//读2位 
		ret
;============延时100ms============
delay_100ms:
    	mov		a,@10       ;改此处可改变延时时间
    	mov		delay_a,a
    	jmp		cc
;===========延时10ms============
delay_10ms:
    	mov		a,@1       ;改此处可改变延时时间
    	mov		delay_a,a
    	jmp		cc
cc:
    	mov		a,@33
    	mov		delay_b,a
bb:
    	mov		a,@196
		mov		delay_c,a
aa:
		dj 		delay_c
		jmp		aa     
		dj	 	delay_b
		jmp 	bb
		dj 		delay_a
		jmp		cc
	    ret 