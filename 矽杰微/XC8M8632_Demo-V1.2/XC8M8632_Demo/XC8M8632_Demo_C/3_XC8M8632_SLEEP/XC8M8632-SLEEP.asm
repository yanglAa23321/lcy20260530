jmp	0x81                		; 	jmp	_main                          	000000 a081		
;	.line	28; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\3_XC8M8632_SLEEP\FILE_SLEEP.C	__asm__("org 0x08");	//中断入口地址
;	.line	30; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\3_XC8M8632_SLEEP\FILE_SLEEP.C	if(TC0IF)				//bit0:TC0IF清0
jbts	0x1db, 0           		; 	JBTS	_INTF1bits,0                  	000008 71db		
jmp	0x1b                		; 	JMP	END_OF_INTERRUPT               	000009 a01b		
;	.line	32; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\3_XC8M8632_SLEEP\FILE_SLEEP.C	INTF1 = 0xfe;
mov	a, @0xfe            		; 	MOV	A,@0xfe                        	00000a c0fe		
mov	0x1db, a            		; 	MOV	_INTF1,A                       	00000b 03db		
;	.line	33; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\3_XC8M8632_SLEEP\FILE_SLEEP.C	TC0C += data_tc0;
mov	a, @0x9c            		; 	MOV	A,@0x9c                        	00000c c09c		
add	0x185, a            		; 	ADD	_TC0C,A                        	00000d 1f85		
;	.line	34; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\3_XC8M8632_SLEEP\FILE_SLEEP.C	PORT5_1 = !PORT5_1;
clr	0x4                 		; 	CLR	r0x1003                        	00000e 0604		
jbtc	0x18a, 0x1         		; 	JBTC	_PORT5bits,1                  	00000f 638a		
inc	0x4                 		; 	INC	r0x1003                        	000010 2a04		
mov	a, 0x4              		; 	MOV	A,r0x1003                      	000011 2004		
mov	a, @0               		; 	MOV	A,@0x00                        	000012 c000		
jbtc	0x183, 0x2         		; 	JBTC	STATUS,2                      	000013 6583		
mov	a, @0x1             		; 	MOV	A,@0x01                        	000014 c001		
mov	0x4, a              		; 	MOV	r0x1003,A                      	000015 0204		
rca	0x4                 		; 	RCA	r0x1003                        	000016 3004		
jbts	0x183, 0           		; 	JBTS	STATUS,0                      	000017 7183		
btc	0x18a, 0x1          		; 	BTC	_PORT5bits,1                   	000018 438a		
jbtc	0x183, 0           		; 	JBTC	STATUS,0                      	000019 6183		
bts	0x18a, 0x1          		; 	BTS	_PORT5bits,1                   	00001a 538a		
;	.line	36; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\3_XC8M8632_SLEEP\FILE_SLEEP.C	}
reti                    		; 	RETI	                              	00001b 0083		
;	.line	157; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\3_XC8M8632_SLEEP\FILE_SLEEP.C	file_clrRam();			//清RAM
call	0x77               		; 	CALL	_file_clrRam                  	000081 8077		
;	.line	158; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\3_XC8M8632_SLEEP\FILE_SLEEP.C	file_init();			//io寄存器初始化
call	0x3a               		; 	CALL	_file_init                    	000082 803a		
;	.line	159; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\3_XC8M8632_SLEEP\FILE_SLEEP.C	EI();					//打开总中断
ei                      		; 	ei	                                	000083 0080		
;	.line	162; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\3_XC8M8632_SLEEP\FILE_SLEEP.C	CWDT();
cwdt                    		; 	CWDT	                              	000084 0004		
;	.line	163; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\3_XC8M8632_SLEEP\FILE_SLEEP.C	file_scanKey();
call	0x53               		; 	CALL	_file_scanKey                 	000085 8053		
;	.line	164; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\3_XC8M8632_SLEEP\FILE_SLEEP.C	file_keyDeal();
call	0x68               		; 	CALL	_file_keyDeal                 	000086 8068		
;	.line	165; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\3_XC8M8632_SLEEP\FILE_SLEEP.C	file_SLEEP();
call	0x1c               		; 	CALL	_file_SLEEP                   	000087 801c		
jmp	0x84                		; 	JMP	_00164_DS_                     	000088 a084		
;	.line	167; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\3_XC8M8632_SLEEP\FILE_SLEEP.C	}
ret                     		; 	RET	                               	000089 0082		
;	.line	126; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\3_XC8M8632_SLEEP\FILE_SLEEP.C	if((io_key)&&(!bit_keyPress)&&(!bit_modeOpen))
jbts	0x18a, 0           		; 	JBTS	_PORT5bits,0                  	00001c 718a		
jmp	0x38                		; 	JMP	_00154_DS_                     	00001d a038		
jbtc	0x3, 0             		; 	JBTC	_flag_key,0                   	00001e 6003		
jmp	0x38                		; 	JMP	_00154_DS_                     	00001f a038		
jbtc	0x3, 0x2           		; 	JBTC	_flag_key,2                   	000020 6403		
jmp	0x38                		; 	JMP	_00154_DS_                     	000021 a038		
;	.line	128; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\3_XC8M8632_SLEEP\FILE_SLEEP.C	reg_sleep_cnt++;
inc	0                   		; 	INC	_reg_sleep_cnt                 	000022 2a00		
;	.line	129; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\3_XC8M8632_SLEEP\FILE_SLEEP.C	if(reg_sleep_cnt >= 50) //
mov	a, @0x32            		; 	MOV	A,@0x32                        	000023 c032		
sub	a, 0                		; 	SUB	A,_reg_sleep_cnt               	000024 0800		
jbts	0x183, 0           		; 	JBTS	STATUS,0                      	000025 7183		
jmp	0x39                		; 	JMP	_00158_DS_                     	000026 a039		
;	.line	131; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\3_XC8M8632_SLEEP\FILE_SLEEP.C	reg_sleep_cnt = 0; 
clr	0                   		; 	CLR	_reg_sleep_cnt                 	000027 0600		
;	.line	133; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\3_XC8M8632_SLEEP\FILE_SLEEP.C	P5IWE = 0x01;		//P50端口独立唤醒
mov	a, @0x1             		; 	MOV	A,@0x01                        	000028 c001		
mov	0x19c, a            		; 	MOV	_P5IWE,A                       	000029 039c		
;	.line	134; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\3_XC8M8632_SLEEP\FILE_SLEEP.C	WDTCON = 0x00; 
clr	0x1af               		; 	CLR	_WDTCON                        	00002a 07af		
;	.line	135; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\3_XC8M8632_SLEEP\FILE_SLEEP.C	INTF0 = 0;
clr	0x1da               		; 	CLR	_INTF0                         	00002b 07da		
;	.line	136; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\3_XC8M8632_SLEEP\FILE_SLEEP.C	INTF1 = 0;
clr	0x1db               		; 	CLR	_INTF1                         	00002c 07db		
;	.line	137; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\3_XC8M8632_SLEEP\FILE_SLEEP.C	DI();				//禁止唤醒进入中断
di                      		; 	di	                                	00002d 0081		
;	.line	138; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\3_XC8M8632_SLEEP\FILE_SLEEP.C	SLEEP();
sleep                   		; 	sleep	                             	00002e 0003		
;	.line	139; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\3_XC8M8632_SLEEP\FILE_SLEEP.C	NOP(); 
nop                     		; 	nop	                               	00002f 0000		
;	.line	140; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\3_XC8M8632_SLEEP\FILE_SLEEP.C	NOP();
nop                     		; 	nop	                               	000030 0000		
;	.line	141; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\3_XC8M8632_SLEEP\FILE_SLEEP.C	NOP();
nop                     		; 	nop	                               	000031 0000		
;	.line	142; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\3_XC8M8632_SLEEP\FILE_SLEEP.C	NOP();
nop                     		; 	nop	                               	000032 0000		
;	.line	143; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\3_XC8M8632_SLEEP\FILE_SLEEP.C	CWDT();
cwdt                    		; 	CWDT	                              	000033 0004		
;	.line	145; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\3_XC8M8632_SLEEP\FILE_SLEEP.C	INTF0 = 0;			//如睡眠之前有其它设置，需要还原设置
clr	0x1da               		; 	CLR	_INTF0                         	000034 07da		
;	.line	146; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\3_XC8M8632_SLEEP\FILE_SLEEP.C	INTF1 = 0;
clr	0x1db               		; 	CLR	_INTF1                         	000035 07db		
;	.line	147; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\3_XC8M8632_SLEEP\FILE_SLEEP.C	EI();
ei                      		; 	ei	                                	000036 0080		
jmp	0x39                		; 	JMP	_00158_DS_                     	000037 a039		
;	.line	150; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\3_XC8M8632_SLEEP\FILE_SLEEP.C	else	reg_sleep_cnt = 0;
clr	0                   		; 	CLR	_reg_sleep_cnt                 	000038 0600		
;	.line	151; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\3_XC8M8632_SLEEP\FILE_SLEEP.C	}
ret                     		; 	RET	                               	000039 0082		
;	.line	99; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\3_XC8M8632_SLEEP\FILE_SLEEP.C	if(bit_keyPress)
jbts	0x3, 0             		; 	JBTS	_flag_key,0                   	000068 7003		
jmp	0x75                		; 	JMP	_00144_DS_                     	000069 a075		
;	.line	101; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\3_XC8M8632_SLEEP\FILE_SLEEP.C	if(!bit_keyPress_deal) //按键未处理
jbtc	0x3, 0x1           		; 	JBTC	_flag_key,1                   	00006a 6203		
jmp	0x76                		; 	JMP	_00146_DS_                     	00006b a076		
;	.line	103; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\3_XC8M8632_SLEEP\FILE_SLEEP.C	bit_keyPress_deal = 1;
bts	0x3, 0x1            		; 	BTS	_flag_key,1                    	00006c 5203		
;	.line	104; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\3_XC8M8632_SLEEP\FILE_SLEEP.C	if(bit_modeOpen)
jbts	0x3, 0x2           		; 	JBTS	_flag_key,2                   	00006d 7403		
jmp	0x72                		; 	JMP	_00139_DS_                     	00006e a072		
;	.line	106; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\3_XC8M8632_SLEEP\FILE_SLEEP.C	bit_modeOpen = 0;
btc	0x3, 0x2            		; 	BTC	_flag_key,2                    	00006f 4403		
;	.line	107; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\3_XC8M8632_SLEEP\FILE_SLEEP.C	io_led2Out = 0;
btc	0x18b, 0x7          		; 	BTC	_PORT6bits,7                   	000070 4f8b		
jmp	0x76                		; 	JMP	_00146_DS_                     	000071 a076		
;	.line	111; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\3_XC8M8632_SLEEP\FILE_SLEEP.C	bit_modeOpen = 1;
bts	0x3, 0x2            		; 	BTS	_flag_key,2                    	000072 5403		
;	.line	112; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\3_XC8M8632_SLEEP\FILE_SLEEP.C	io_led2Out = 1;			
bts	0x18b, 0x7          		; 	BTS	_PORT6bits,7                   	000073 5f8b		
jmp	0x76                		; 	JMP	_00146_DS_                     	000074 a076		
;	.line	118; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\3_XC8M8632_SLEEP\FILE_SLEEP.C	bit_keyPress_deal = 0;
btc	0x3, 0x1            		; 	BTC	_flag_key,1                    	000075 4203		
;	.line	120; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\3_XC8M8632_SLEEP\FILE_SLEEP.C	}
ret                     		; 	RET	                               	000076 0082		
;	.line	78; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\3_XC8M8632_SLEEP\FILE_SLEEP.C	if(((io_key)&&(!bit_keyPress))||((!io_key)&&(bit_keyPress)))
jbts	0x18a, 0           		; 	JBTS	_PORT5bits,0                  	000053 718a		
jmp	0x57                		; 	JMP	_00127_DS_                     	000054 a057		
jbts	0x3, 0             		; 	JBTS	_flag_key,0                   	000055 7003		
jmp	0x5b                		; 	JMP	_00123_DS_                     	000056 a05b		
jbtc	0x18a, 0           		; 	JBTC	_PORT5bits,0                  	000057 618a		
jmp	0x5c                		; 	JMP	_00124_DS_                     	000058 a05c		
jbts	0x3, 0             		; 	JBTS	_flag_key,0                   	000059 7003		
jmp	0x5c                		; 	JMP	_00124_DS_                     	00005a a05c		
;	.line	80; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\3_XC8M8632_SLEEP\FILE_SLEEP.C	reg_keyCont = 0;
clr	0x1                 		; 	CLR	_reg_keyCont                   	00005b 0601		
;	.line	82; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\3_XC8M8632_SLEEP\FILE_SLEEP.C	if(++reg_keyCont >= 10)
inc	0x1                 		; 	INC	_reg_keyCont                   	00005c 2a01		
mov	a, @0xa             		; 	MOV	A,@0x0a                        	00005d c00a		
sub	a, 0x1              		; 	SUB	A,_reg_keyCont                 	00005e 0801		
jbts	0x183, 0           		; 	JBTS	STATUS,0                      	00005f 7183		
jmp	0x67                		; 	JMP	_00133_DS_                     	000060 a067		
;	.line	84; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\3_XC8M8632_SLEEP\FILE_SLEEP.C	reg_keyCont = 0;			//滤波结束
clr	0x1                 		; 	CLR	_reg_keyCont                   	000061 0601		
;	.line	85; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\3_XC8M8632_SLEEP\FILE_SLEEP.C	if(!io_key)
jbtc	0x18a, 0           		; 	JBTC	_PORT5bits,0                  	000062 618a		
jmp	0x66                		; 	JMP	_00129_DS_                     	000063 a066		
;	.line	87; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\3_XC8M8632_SLEEP\FILE_SLEEP.C	bit_keyPress = 1;		//置按键按下标志位
bts	0x3, 0              		; 	BTS	_flag_key,0                    	000064 5003		
jmp	0x67                		; 	JMP	_00133_DS_                     	000065 a067		
;	.line	90; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\3_XC8M8632_SLEEP\FILE_SLEEP.C	bit_keyPress = 0;		//清按键按下标志位	    
btc	0x3, 0              		; 	BTC	_flag_key,0                    	000066 4003		
;	.line	92; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\3_XC8M8632_SLEEP\FILE_SLEEP.C	}
ret                     		; 	RET	                               	000067 0082		
;	.line	51; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\3_XC8M8632_SLEEP\FILE_SLEEP.C	DI();
di                      		; 	di	                                	00003a 0081		
;	.line	52; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\3_XC8M8632_SLEEP\FILE_SLEEP.C	WDTCON = 0;				//close WDT
clr	0x1af               		; 	CLR	_WDTCON                        	00003b 07af		
;	.line	53; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\3_XC8M8632_SLEEP\FILE_SLEEP.C	TC0C = data_tc0;		//(256-TC0C) * clocks/Fosc * TC0分频
mov	a, @0x9c            		; 	MOV	A,@0x9c                        	00003c c09c		
mov	0x185, a            		; 	MOV	_TC0C,A                        	00003d 0385		
;	.line	54; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\3_XC8M8632_SLEEP\FILE_SLEEP.C	TC0CON = 0x89;			//bit5=0,P62为输出口
mov	a, @0x89            		; 	MOV	A,@0x89                        	00003e c089		
mov	0x184, a            		; 	MOV	_TC0CON,A                      	00003f 0384		
;	.line	56; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\3_XC8M8632_SLEEP\FILE_SLEEP.C	PORT5 = 0x00;			//P5口输出低
clr	0x18a               		; 	CLR	_PORT5                         	000040 078a		
;	.line	57; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\3_XC8M8632_SLEEP\FILE_SLEEP.C	PORT6 = 0x00;			//P6
clr	0x18b               		; 	CLR	_PORT6                         	000041 078b		
;	.line	59; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\3_XC8M8632_SLEEP\FILE_SLEEP.C	P5CON = 0x01;			//P5口设为输出 0:out 1:in 
mov	a, @0x1             		; 	MOV	A,@0x01                        	000042 c001		
mov	0x18d, a            		; 	MOV	_P5CON,A                       	000043 038d		
;	.line	60; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\3_XC8M8632_SLEEP\FILE_SLEEP.C	P6CON = 0x00;			//P6
clr	0x18e               		; 	CLR	_P6CON                         	000044 078e		
;	.line	62; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\3_XC8M8632_SLEEP\FILE_SLEEP.C	P5PH = 0xfe;			//P5上拉 0:enadle  
mov	a, @0xfe            		; 	MOV	A,@0xfe                        	000045 c0fe		
mov	0x190, a            		; 	MOV	_P5PH,A                        	000046 0390		
;	.line	63; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\3_XC8M8632_SLEEP\FILE_SLEEP.C	P6PH = 0xff;			//P6
mov	a, @0xff            		; 	MOV	A,@0xff                        	000047 c0ff		
mov	0x191, a            		; 	MOV	_P6PH,A                        	000048 0391		
;	.line	65; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\3_XC8M8632_SLEEP\FILE_SLEEP.C	P5PD = 0xff;			//P5下拉 0:enadle
mov	a, @0xff            		; 	MOV	A,@0xff                        	000049 c0ff		
mov	0x193, a            		; 	MOV	_P5PD,A                        	00004a 0393		
;	.line	66; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\3_XC8M8632_SLEEP\FILE_SLEEP.C	P6PD = 0xff;			//P6
mov	a, @0xff            		; 	MOV	A,@0xff                        	00004b c0ff		
mov	0x194, a            		; 	MOV	_P6PD,A                        	00004c 0394		
;	.line	68; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\3_XC8M8632_SLEEP\FILE_SLEEP.C	INTE1 = 0x01;			//bit0:TC0中断
mov	a, @0x1             		; 	MOV	A,@0x01                        	00004d c001		
mov	0x1d7, a            		; 	MOV	_INTE1,A                       	00004e 03d7		
;	.line	69; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\3_XC8M8632_SLEEP\FILE_SLEEP.C	INTE0 = 0x00;			//
clr	0x1d6               		; 	CLR	_INTE0                         	00004f 07d6		
;	.line	70; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\3_XC8M8632_SLEEP\FILE_SLEEP.C	INTF1 = 0;
clr	0x1db               		; 	CLR	_INTF1                         	000050 07db		
;	.line	71; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\3_XC8M8632_SLEEP\FILE_SLEEP.C	INTF0 = 0;
clr	0x1da               		; 	CLR	_INTF0                         	000051 07da		
;	.line	72; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\3_XC8M8632_SLEEP\FILE_SLEEP.C	}
ret                     		; 	RET	                               	000052 0082		
;	.line	42; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\3_XC8M8632_SLEEP\FILE_SLEEP.C	for(RSR = 0x00;RSR < 0xAF;RSR++)	//清零RAM 
clr	0x180               		; 	CLR	_RSR                           	000077 0780		
mov	a, @0xaf            		; 	MOV	A,@0xaf                        	000078 c0af		
sub	a, 0x180            		; 	SUB	A,_RSR                         	000079 0980		
jbtc	0x183, 0           		; 	JBTC	STATUS,0                      	00007a 6183		
jmp	0x7f                		; 	JMP	_00112_DS_                     	00007b a07f		
;	.line	43; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\3_XC8M8632_SLEEP\FILE_SLEEP.C	{IAR = 0;}
clr	0x1ff               		; 	CLR	_IAR                           	00007c 07ff		
;	.line	42; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\3_XC8M8632_SLEEP\FILE_SLEEP.C	for(RSR = 0x00;RSR < 0xAF;RSR++)	//清零RAM 
inc	0x180               		; 	INC	_RSR                           	00007d 2b80		
jmp	0x78                		; 	JMP	_00114_DS_                     	00007e a078		
;	.line	44; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\3_XC8M8632_SLEEP\FILE_SLEEP.C	IAR = 0;
clr	0x1ff               		; 	CLR	_IAR                           	00007f 07ff		
;	.line	45; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\3_XC8M8632_SLEEP\FILE_SLEEP.C	}
ret                     		; 	RET	                               	000080 0082		
