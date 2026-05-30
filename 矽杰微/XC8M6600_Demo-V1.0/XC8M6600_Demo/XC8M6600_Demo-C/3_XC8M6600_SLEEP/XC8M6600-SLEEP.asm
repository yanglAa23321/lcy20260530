jmp	0x89                		; 	jmp	_main                          	000000 a089		
;	.line	28; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\3_XC8M6600_SLEEP\FILE_SLEEP.C	__asm__("org 0x08");	//中断入口地址
;	.line	30; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\3_XC8M6600_SLEEP\FILE_SLEEP.C	if(TC0IF)				//bit0:TC0IF清0
jbts	0x1db, 0           		; 	JBTS	_INTF1bits,0                  	000008 71db		
jmp	0x1b                		; 	JMP	END_OF_INTERRUPT               	000009 a01b		
;	.line	32; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\3_XC8M6600_SLEEP\FILE_SLEEP.C	INTF1 = 0xfe;
mov	a, @0xfe            		; 	MOV	A,@0xfe                        	00000a c0fe		
mov	0x1db, a            		; 	MOV	_INTF1,A                       	00000b 03db		
;	.line	33; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\3_XC8M6600_SLEEP\FILE_SLEEP.C	TC0C += 6;
mov	a, @0x6             		; 	MOV	A,@0x06                        	00000c c006		
add	0x1c1, a            		; 	ADD	_TC0C,A                        	00000d 1fc1		
;	.line	34; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\3_XC8M6600_SLEEP\FILE_SLEEP.C	PORT7_0 = !PORT7_0;
clr	0x4                 		; 	CLR	r0x1003                        	00000e 0604		
jbtc	0x18c, 0           		; 	JBTC	_PORT7bits,0                  	00000f 618c		
inc	0x4                 		; 	INC	r0x1003                        	000010 2a04		
mov	a, 0x4              		; 	MOV	A,r0x1003                      	000011 2004		
mov	a, @0               		; 	MOV	A,@0x00                        	000012 c000		
jbtc	0x183, 0x2         		; 	JBTC	STATUS,2                      	000013 6583		
mov	a, @0x1             		; 	MOV	A,@0x01                        	000014 c001		
mov	0x4, a              		; 	MOV	r0x1003,A                      	000015 0204		
rca	0x4                 		; 	RCA	r0x1003                        	000016 3004		
jbts	0x183, 0           		; 	JBTS	STATUS,0                      	000017 7183		
btc	0x18c, 0            		; 	BTC	_PORT7bits,0                   	000018 418c		
jbtc	0x183, 0           		; 	JBTC	STATUS,0                      	000019 6183		
bts	0x18c, 0            		; 	BTS	_PORT7bits,0                   	00001a 518c		
;	.line	36; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\3_XC8M6600_SLEEP\FILE_SLEEP.C	}
reti                    		; 	RETI	                              	00001b 0083		
;	.line	165; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\3_XC8M6600_SLEEP\FILE_SLEEP.C	file_clrRam();			//清RAM
call	0x7f               		; 	CALL	_file_clrRam                  	000089 807f		
;	.line	166; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\3_XC8M6600_SLEEP\FILE_SLEEP.C	file_init();			//io寄存器初始化
call	0x1c               		; 	CALL	_file_init                    	00008a 801c		
;	.line	167; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\3_XC8M6600_SLEEP\FILE_SLEEP.C	EI();					//打开总中断
ei                      		; 	ei	                                	00008b 0080		
;	.line	170; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\3_XC8M6600_SLEEP\FILE_SLEEP.C	CWDT();
cwdt                    		; 	CWDT	                              	00008c 0004		
;	.line	171; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\3_XC8M6600_SLEEP\FILE_SLEEP.C	file_scanKey();
call	0x5b               		; 	CALL	_file_scanKey                 	00008d 805b		
;	.line	172; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\3_XC8M6600_SLEEP\FILE_SLEEP.C	file_keyDeal();
call	0x70               		; 	CALL	_file_keyDeal                 	00008e 8070		
;	.line	173; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\3_XC8M6600_SLEEP\FILE_SLEEP.C	file_SLEEP();
call	0x3d               		; 	CALL	_file_SLEEP                   	00008f 803d		
jmp	0x8c                		; 	JMP	_00164_DS_                     	000090 a08c		
;	.line	175; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\3_XC8M6600_SLEEP\FILE_SLEEP.C	}
ret                     		; 	RET	                               	000091 0082		
;	.line	132; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\3_XC8M6600_SLEEP\FILE_SLEEP.C	if((io_key)&&(!bit_keyPress)&&(!bit_modeOpen))
jbts	0x18a, 0           		; 	JBTS	_PORT5bits,0                  	00003d 718a		
jmp	0x59                		; 	JMP	_00154_DS_                     	00003e a059		
jbtc	0x3, 0             		; 	JBTC	_flag_key,0                   	00003f 6003		
jmp	0x59                		; 	JMP	_00154_DS_                     	000040 a059		
jbtc	0x3, 0x2           		; 	JBTC	_flag_key,2                   	000041 6403		
jmp	0x59                		; 	JMP	_00154_DS_                     	000042 a059		
;	.line	134; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\3_XC8M6600_SLEEP\FILE_SLEEP.C	reg_sleep_cnt++;
inc	0                   		; 	INC	_reg_sleep_cnt                 	000043 2a00		
;	.line	135; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\3_XC8M6600_SLEEP\FILE_SLEEP.C	if(reg_sleep_cnt >= 50) //
mov	a, @0x32            		; 	MOV	A,@0x32                        	000044 c032		
sub	a, 0                		; 	SUB	A,_reg_sleep_cnt               	000045 0800		
jbts	0x183, 0           		; 	JBTS	STATUS,0                      	000046 7183		
jmp	0x5a                		; 	JMP	_00158_DS_                     	000047 a05a		
;	.line	137; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\3_XC8M6600_SLEEP\FILE_SLEEP.C	reg_sleep_cnt = 0; 
clr	0                   		; 	CLR	_reg_sleep_cnt                 	000048 0600		
;	.line	139; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\3_XC8M6600_SLEEP\FILE_SLEEP.C	P5IWE = 0x01;		//P50端口独立唤醒
mov	a, @0x1             		; 	MOV	A,@0x01                        	000049 c001		
mov	0x19c, a            		; 	MOV	_P5IWE,A                       	00004a 039c		
;	.line	142; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\3_XC8M6600_SLEEP\FILE_SLEEP.C	WDTCON = 0x00; 
clr	0x1af               		; 	CLR	_WDTCON                        	00004b 07af		
;	.line	143; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\3_XC8M6600_SLEEP\FILE_SLEEP.C	INTF0 = 0;
clr	0x1da               		; 	CLR	_INTF0                         	00004c 07da		
;	.line	144; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\3_XC8M6600_SLEEP\FILE_SLEEP.C	INTF1 = 0;
clr	0x1db               		; 	CLR	_INTF1                         	00004d 07db		
;	.line	145; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\3_XC8M6600_SLEEP\FILE_SLEEP.C	DI();				//禁止唤醒进入中断
di                      		; 	di	                                	00004e 0081		
;	.line	146; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\3_XC8M6600_SLEEP\FILE_SLEEP.C	SLEEP();
sleep                   		; 	sleep	                             	00004f 0003		
;	.line	147; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\3_XC8M6600_SLEEP\FILE_SLEEP.C	NOP(); 
nop                     		; 	nop	                               	000050 0000		
;	.line	148; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\3_XC8M6600_SLEEP\FILE_SLEEP.C	NOP();
nop                     		; 	nop	                               	000051 0000		
;	.line	149; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\3_XC8M6600_SLEEP\FILE_SLEEP.C	NOP();
nop                     		; 	nop	                               	000052 0000		
;	.line	150; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\3_XC8M6600_SLEEP\FILE_SLEEP.C	NOP();
nop                     		; 	nop	                               	000053 0000		
;	.line	151; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\3_XC8M6600_SLEEP\FILE_SLEEP.C	CWDT();
cwdt                    		; 	CWDT	                              	000054 0004		
;	.line	153; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\3_XC8M6600_SLEEP\FILE_SLEEP.C	INTF0 = 0;			//如睡眠之前有其它设置，需要还原设置
clr	0x1da               		; 	CLR	_INTF0                         	000055 07da		
;	.line	154; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\3_XC8M6600_SLEEP\FILE_SLEEP.C	INTF1 = 0;
clr	0x1db               		; 	CLR	_INTF1                         	000056 07db		
;	.line	155; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\3_XC8M6600_SLEEP\FILE_SLEEP.C	EI();
ei                      		; 	ei	                                	000057 0080		
jmp	0x5a                		; 	JMP	_00158_DS_                     	000058 a05a		
;	.line	158; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\3_XC8M6600_SLEEP\FILE_SLEEP.C	else	reg_sleep_cnt = 0;
clr	0                   		; 	CLR	_reg_sleep_cnt                 	000059 0600		
;	.line	159; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\3_XC8M6600_SLEEP\FILE_SLEEP.C	}
ret                     		; 	RET	                               	00005a 0082		
;	.line	105; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\3_XC8M6600_SLEEP\FILE_SLEEP.C	if(bit_keyPress)
jbts	0x3, 0             		; 	JBTS	_flag_key,0                   	000070 7003		
jmp	0x7d                		; 	JMP	_00144_DS_                     	000071 a07d		
;	.line	107; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\3_XC8M6600_SLEEP\FILE_SLEEP.C	if(!bit_keyPress_deal) //按键未处理
jbtc	0x3, 0x1           		; 	JBTC	_flag_key,1                   	000072 6203		
jmp	0x7e                		; 	JMP	_00146_DS_                     	000073 a07e		
;	.line	109; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\3_XC8M6600_SLEEP\FILE_SLEEP.C	bit_keyPress_deal = 1;
bts	0x3, 0x1            		; 	BTS	_flag_key,1                    	000074 5203		
;	.line	110; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\3_XC8M6600_SLEEP\FILE_SLEEP.C	if(bit_modeOpen)
jbts	0x3, 0x2           		; 	JBTS	_flag_key,2                   	000075 7403		
jmp	0x7a                		; 	JMP	_00139_DS_                     	000076 a07a		
;	.line	112; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\3_XC8M6600_SLEEP\FILE_SLEEP.C	bit_modeOpen = 0;
btc	0x3, 0x2            		; 	BTC	_flag_key,2                    	000077 4403		
;	.line	113; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\3_XC8M6600_SLEEP\FILE_SLEEP.C	io_led2Out = 0;
btc	0x18b, 0x7          		; 	BTC	_PORT6bits,7                   	000078 4f8b		
jmp	0x7e                		; 	JMP	_00146_DS_                     	000079 a07e		
;	.line	117; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\3_XC8M6600_SLEEP\FILE_SLEEP.C	bit_modeOpen = 1;
bts	0x3, 0x2            		; 	BTS	_flag_key,2                    	00007a 5403		
;	.line	118; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\3_XC8M6600_SLEEP\FILE_SLEEP.C	io_led2Out = 1;			
bts	0x18b, 0x7          		; 	BTS	_PORT6bits,7                   	00007b 5f8b		
jmp	0x7e                		; 	JMP	_00146_DS_                     	00007c a07e		
;	.line	124; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\3_XC8M6600_SLEEP\FILE_SLEEP.C	bit_keyPress_deal = 0;
btc	0x3, 0x1            		; 	BTC	_flag_key,1                    	00007d 4203		
;	.line	126; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\3_XC8M6600_SLEEP\FILE_SLEEP.C	}
ret                     		; 	RET	                               	00007e 0082		
;	.line	84; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\3_XC8M6600_SLEEP\FILE_SLEEP.C	if(((io_key)&&(!bit_keyPress))||((!io_key)&&(bit_keyPress)))
jbts	0x18a, 0           		; 	JBTS	_PORT5bits,0                  	00005b 718a		
jmp	0x5f                		; 	JMP	_00127_DS_                     	00005c a05f		
jbts	0x3, 0             		; 	JBTS	_flag_key,0                   	00005d 7003		
jmp	0x63                		; 	JMP	_00123_DS_                     	00005e a063		
jbtc	0x18a, 0           		; 	JBTC	_PORT5bits,0                  	00005f 618a		
jmp	0x64                		; 	JMP	_00124_DS_                     	000060 a064		
jbts	0x3, 0             		; 	JBTS	_flag_key,0                   	000061 7003		
jmp	0x64                		; 	JMP	_00124_DS_                     	000062 a064		
;	.line	86; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\3_XC8M6600_SLEEP\FILE_SLEEP.C	reg_keyCont = 0;
clr	0x1                 		; 	CLR	_reg_keyCont                   	000063 0601		
;	.line	88; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\3_XC8M6600_SLEEP\FILE_SLEEP.C	if(++reg_keyCont >= 10)
inc	0x1                 		; 	INC	_reg_keyCont                   	000064 2a01		
mov	a, @0xa             		; 	MOV	A,@0x0a                        	000065 c00a		
sub	a, 0x1              		; 	SUB	A,_reg_keyCont                 	000066 0801		
jbts	0x183, 0           		; 	JBTS	STATUS,0                      	000067 7183		
jmp	0x6f                		; 	JMP	_00133_DS_                     	000068 a06f		
;	.line	90; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\3_XC8M6600_SLEEP\FILE_SLEEP.C	reg_keyCont = 0;			//;滤波结束
clr	0x1                 		; 	CLR	_reg_keyCont                   	000069 0601		
;	.line	91; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\3_XC8M6600_SLEEP\FILE_SLEEP.C	if(!io_key)
jbtc	0x18a, 0           		; 	JBTC	_PORT5bits,0                  	00006a 618a		
jmp	0x6e                		; 	JMP	_00129_DS_                     	00006b a06e		
;	.line	93; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\3_XC8M6600_SLEEP\FILE_SLEEP.C	bit_keyPress = 1;		//;置按键按下标志位
bts	0x3, 0              		; 	BTS	_flag_key,0                    	00006c 5003		
jmp	0x6f                		; 	JMP	_00133_DS_                     	00006d a06f		
;	.line	96; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\3_XC8M6600_SLEEP\FILE_SLEEP.C	bit_keyPress = 0;		//;清按键按下标志位	    
btc	0x3, 0              		; 	BTC	_flag_key,0                    	00006e 4003		
;	.line	98; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\3_XC8M6600_SLEEP\FILE_SLEEP.C	}
ret                     		; 	RET	                               	00006f 0082		
;	.line	51; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\3_XC8M6600_SLEEP\FILE_SLEEP.C	DI();
di                      		; 	di	                                	00001c 0081		
;	.line	52; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\3_XC8M6600_SLEEP\FILE_SLEEP.C	WDTCON = 0;				//close WDT
clr	0x1af               		; 	CLR	_WDTCON                        	00001d 07af		
;	.line	53; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\3_XC8M6600_SLEEP\FILE_SLEEP.C	MTP_POWER = 1;
bts	0x186, 0x5          		; 	BTS	_TBRDHbits,5                   	00001e 5b86		
;	.line	54; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\3_XC8M6600_SLEEP\FILE_SLEEP.C	VDD_POWER = 1;
bts	0x186, 0x4          		; 	BTS	_TBRDHbits,4                   	00001f 5986		
;	.line	55; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\3_XC8M6600_SLEEP\FILE_SLEEP.C	TC0C = 6;				//(256-TC0C) * 1/Fcpu * TC0分频
mov	a, @0x6             		; 	MOV	A,@0x06                        	000020 c006		
mov	0x1c1, a            		; 	MOV	_TC0C,A                        	000021 03c1		
;	.line	56; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\3_XC8M6600_SLEEP\FILE_SLEEP.C	TC0CON = 0x8b;			//
mov	a, @0x8b            		; 	MOV	A,@0x8b                        	000022 c08b		
mov	0x1c0, a            		; 	MOV	_TC0CON,A                      	000023 03c0		
;	.line	58; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\3_XC8M6600_SLEEP\FILE_SLEEP.C	PORT5 = 0x00;			//P5口输出低
clr	0x18a               		; 	CLR	_PORT5                         	000024 078a		
;	.line	59; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\3_XC8M6600_SLEEP\FILE_SLEEP.C	PORT6 = 0x00;			//P6
clr	0x18b               		; 	CLR	_PORT6                         	000025 078b		
;	.line	60; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\3_XC8M6600_SLEEP\FILE_SLEEP.C	PORT7 = 0x00;			//P7
clr	0x18c               		; 	CLR	_PORT7                         	000026 078c		
;	.line	62; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\3_XC8M6600_SLEEP\FILE_SLEEP.C	P5CON = 0x01;			//P5口设为输出 0:out 1:in 
mov	a, @0x1             		; 	MOV	A,@0x01                        	000027 c001		
mov	0x18d, a            		; 	MOV	_P5CON,A                       	000028 038d		
;	.line	63; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\3_XC8M6600_SLEEP\FILE_SLEEP.C	P6CON = 0x00;			//P6
clr	0x18e               		; 	CLR	_P6CON                         	000029 078e		
;	.line	64; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\3_XC8M6600_SLEEP\FILE_SLEEP.C	P7CON = 0x00;			//P7
clr	0x18f               		; 	CLR	_P7CON                         	00002a 078f		
;	.line	66; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\3_XC8M6600_SLEEP\FILE_SLEEP.C	P5PH = 0xfe;			//P5上拉 0:enadle  
mov	a, @0xfe            		; 	MOV	A,@0xfe                        	00002b c0fe		
mov	0x190, a            		; 	MOV	_P5PH,A                        	00002c 0390		
;	.line	67; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\3_XC8M6600_SLEEP\FILE_SLEEP.C	P6PH = 0xff;			//P6
mov	a, @0xff            		; 	MOV	A,@0xff                        	00002d c0ff		
mov	0x191, a            		; 	MOV	_P6PH,A                        	00002e 0391		
;	.line	68; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\3_XC8M6600_SLEEP\FILE_SLEEP.C	P7PH = 0xff;			//P7
mov	a, @0xff            		; 	MOV	A,@0xff                        	00002f c0ff		
mov	0x192, a            		; 	MOV	_P7PH,A                        	000030 0392		
;	.line	70; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\3_XC8M6600_SLEEP\FILE_SLEEP.C	P5PD = 0xff;			//P5下拉 0:enadle
mov	a, @0xff            		; 	MOV	A,@0xff                        	000031 c0ff		
mov	0x193, a            		; 	MOV	_P5PD,A                        	000032 0393		
;	.line	71; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\3_XC8M6600_SLEEP\FILE_SLEEP.C	P6PD = 0xff;			//P6
mov	a, @0xff            		; 	MOV	A,@0xff                        	000033 c0ff		
mov	0x194, a            		; 	MOV	_P6PD,A                        	000034 0394		
;	.line	72; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\3_XC8M6600_SLEEP\FILE_SLEEP.C	P7PD = 0xff;			//P7
mov	a, @0xff            		; 	MOV	A,@0xff                        	000035 c0ff		
mov	0x195, a            		; 	MOV	_P7PD,A                        	000036 0395		
;	.line	74; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\3_XC8M6600_SLEEP\FILE_SLEEP.C	INTE1 = 0x01;			//bit0:TC0中断
mov	a, @0x1             		; 	MOV	A,@0x01                        	000037 c001		
mov	0x1d7, a            		; 	MOV	_INTE1,A                       	000038 03d7		
;	.line	75; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\3_XC8M6600_SLEEP\FILE_SLEEP.C	INTE0 = 0x00;			//
clr	0x1d6               		; 	CLR	_INTE0                         	000039 07d6		
;	.line	76; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\3_XC8M6600_SLEEP\FILE_SLEEP.C	INTF1 = 0;
clr	0x1db               		; 	CLR	_INTF1                         	00003a 07db		
;	.line	77; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\3_XC8M6600_SLEEP\FILE_SLEEP.C	INTF0 = 0;
clr	0x1da               		; 	CLR	_INTF0                         	00003b 07da		
;	.line	78; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\3_XC8M6600_SLEEP\FILE_SLEEP.C	}
ret                     		; 	RET	                               	00003c 0082		
;	.line	42; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\3_XC8M6600_SLEEP\FILE_SLEEP.C	for(RSR = 0x00;RSR < 0xFF;RSR++)	//清零 BANK0 RAM 
clr	0x180               		; 	CLR	_RSR                           	00007f 0780		
mov	a, @0xff            		; 	MOV	A,@0xff                        	000080 c0ff		
sub	a, 0x180            		; 	SUB	A,_RSR                         	000081 0980		
jbtc	0x183, 0           		; 	JBTC	STATUS,0                      	000082 6183		
jmp	0x87                		; 	JMP	_00112_DS_                     	000083 a087		
;	.line	43; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\3_XC8M6600_SLEEP\FILE_SLEEP.C	{IAR = 0;}
clr	0x1ff               		; 	CLR	_IAR                           	000084 07ff		
;	.line	42; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\3_XC8M6600_SLEEP\FILE_SLEEP.C	for(RSR = 0x00;RSR < 0xFF;RSR++)	//清零 BANK0 RAM 
inc	0x180               		; 	INC	_RSR                           	000085 2b80		
jmp	0x80                		; 	JMP	_00114_DS_                     	000086 a080		
;	.line	44; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\3_XC8M6600_SLEEP\FILE_SLEEP.C	IAR = 0;
clr	0x1ff               		; 	CLR	_IAR                           	000087 07ff		
;	.line	45; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\3_XC8M6600_SLEEP\FILE_SLEEP.C	}
ret                     		; 	RET	                               	000088 0082		
