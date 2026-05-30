jmp	0x55                		; 	jmp	_main                          	000000 a055		
;	.line	20; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\6_XC8M8632_LED级联\XC8M8632_MAIN.C	__asm__("org 0x08");	//中断入口地址
;	.line	22; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\6_XC8M8632_LED级联\XC8M8632_MAIN.C	if(TC0IF)				//bit0:TC0IF清0
jbts	0x1db, 0           		; 	JBTS	_INTF1bits,0                  	000008 71db		
jmp	0x1c                		; 	JMP	END_OF_INTERRUPT               	000009 a01c		
;	.line	24; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\6_XC8M8632_LED级联\XC8M8632_MAIN.C	INTF1 = 0xfe;
mov	a, @0xfe            		; 	MOV	A,@0xfe                        	00000a c0fe		
mov	0x1db, a            		; 	MOV	_INTF1,A                       	00000b 03db		
;	.line	25; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\6_XC8M8632_LED级联\XC8M8632_MAIN.C	TC0C += data_tc0;	
mov	a, @0x6             		; 	MOV	A,@0x06                        	00000c c006		
add	0x185, a            		; 	ADD	_TC0C,A                        	00000d 1f85		
;	.line	26; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\6_XC8M8632_LED级联\XC8M8632_MAIN.C	bit_time_1ms = 1;
bts	0x1, 0x2            		; 	BTS	_flag_mode,2                   	00000e 5401		
;	.line	27; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\6_XC8M8632_LED级联\XC8M8632_MAIN.C	PORT5_1 = !PORT5_1;
clr	0                   		; 	CLR	r0x1001                        	00000f 0600		
jbtc	0x18a, 0x1         		; 	JBTC	_PORT5bits,1                  	000010 638a		
inc	0                   		; 	INC	r0x1001                        	000011 2a00		
mov	a, 0                		; 	MOV	A,r0x1001                      	000012 2000		
mov	a, @0               		; 	MOV	A,@0x00                        	000013 c000		
jbtc	0x183, 0x2         		; 	JBTC	STATUS,2                      	000014 6583		
mov	a, @0x1             		; 	MOV	A,@0x01                        	000015 c001		
mov	0, a                		; 	MOV	r0x1001,A                      	000016 0200		
rca	0                   		; 	RCA	r0x1001                        	000017 3000		
jbts	0x183, 0           		; 	JBTS	STATUS,0                      	000018 7183		
btc	0x18a, 0x1          		; 	BTC	_PORT5bits,1                   	000019 438a		
jbtc	0x183, 0           		; 	JBTC	STATUS,0                      	00001a 6183		
bts	0x18a, 0x1          		; 	BTS	_PORT5bits,1                   	00001b 538a		
;	.line	29; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\6_XC8M8632_LED级联\XC8M8632_MAIN.C	}
reti                    		; 	RETI	                              	00001c 0083		
;	.line	71; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\6_XC8M8632_LED级联\XC8M8632_MAIN.C	file_clrRam();			//清RAM
call	0x62               		; 	CALL	_file_clrRam                  	000055 8062		
;	.line	72; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\6_XC8M8632_LED级联\XC8M8632_MAIN.C	file_init();			//io寄存器初始化
call	0x1d               		; 	CALL	_file_init                    	000056 801d		
;	.line	73; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\6_XC8M8632_LED级联\XC8M8632_MAIN.C	file_LED();
call	0x32               		; 	CALL	_file_LED                     	000057 8032		
;	.line	74; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\6_XC8M8632_LED级联\XC8M8632_MAIN.C	EI();					//打开总中断
ei                      		; 	ei	                                	000058 0080		
;	.line	77; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\6_XC8M8632_LED级联\XC8M8632_MAIN.C	CWDT();
cwdt                    		; 	CWDT	                              	000059 0004		
;	.line	78; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\6_XC8M8632_LED级联\XC8M8632_MAIN.C	if(bit_time_1ms)	//4ms
jbts	0x1, 0x2           		; 	JBTS	_flag_mode,2                  	00005a 7401		
jmp	0x5e                		; 	JMP	_00124_DS_                     	00005b a05e		
;	.line	80; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\6_XC8M8632_LED级联\XC8M8632_MAIN.C	bit_time_1ms = 0;
btc	0x1, 0x2            		; 	BTC	_flag_mode,2                   	00005c 4401		
;	.line	81; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\6_XC8M8632_LED级联\XC8M8632_MAIN.C	file_led_out();	
call	0x45               		; 	CALL	_file_led_out                 	00005d 8045		
;	.line	83; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\6_XC8M8632_LED级联\XC8M8632_MAIN.C	NOP();
nop                     		; 	nop	                               	00005e 0000		
;	.line	84; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\6_XC8M8632_LED级联\XC8M8632_MAIN.C	NOP();
nop                     		; 	nop	                               	00005f 0000		
jmp	0x59                		; 	JMP	_00126_DS_                     	000060 a059		
;	.line	86; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\6_XC8M8632_LED级联\XC8M8632_MAIN.C	}
ret                     		; 	RET	                               	000061 0082		
;	.line	44; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\6_XC8M8632_LED级联\XC8M8632_MAIN.C	DI();
di                      		; 	di	                                	00001d 0081		
;	.line	45; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\6_XC8M8632_LED级联\XC8M8632_MAIN.C	WDTCON = 0;				//close WDT
clr	0x1af               		; 	CLR	_WDTCON                        	00001e 07af		
;	.line	46; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\6_XC8M8632_LED级联\XC8M8632_MAIN.C	TC0CON = 0x00;			//bit5=0,P62为输出口
clr	0x184               		; 	CLR	_TC0CON                        	00001f 0784		
;	.line	48; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\6_XC8M8632_LED级联\XC8M8632_MAIN.C	PORT5 = 0x00;			//P5口输出低
clr	0x18a               		; 	CLR	_PORT5                         	000020 078a		
;	.line	49; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\6_XC8M8632_LED级联\XC8M8632_MAIN.C	PORT6 = 0x00;			//P6
clr	0x18b               		; 	CLR	_PORT6                         	000021 078b		
;	.line	51; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\6_XC8M8632_LED级联\XC8M8632_MAIN.C	P5CON = 0x00;			//P5口设为输出 0:out 1:in 
clr	0x18d               		; 	CLR	_P5CON                         	000022 078d		
;	.line	52; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\6_XC8M8632_LED级联\XC8M8632_MAIN.C	P6CON = 0x00;			//P6  
clr	0x18e               		; 	CLR	_P6CON                         	000023 078e		
;	.line	54; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\6_XC8M8632_LED级联\XC8M8632_MAIN.C	P5PH = 0xff;			//P5上拉 0:enadle 
mov	a, @0xff            		; 	MOV	A,@0xff                        	000024 c0ff		
mov	0x190, a            		; 	MOV	_P5PH,A                        	000025 0390		
;	.line	55; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\6_XC8M8632_LED级联\XC8M8632_MAIN.C	P6PH = 0xff;			//P6
mov	a, @0xff            		; 	MOV	A,@0xff                        	000026 c0ff		
mov	0x191, a            		; 	MOV	_P6PH,A                        	000027 0391		
;	.line	57; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\6_XC8M8632_LED级联\XC8M8632_MAIN.C	P5PD = 0xff;			//P5下拉 0:enadle
mov	a, @0xff            		; 	MOV	A,@0xff                        	000028 c0ff		
mov	0x193, a            		; 	MOV	_P5PD,A                        	000029 0393		
;	.line	58; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\6_XC8M8632_LED级联\XC8M8632_MAIN.C	P6PD = 0xff;			//P6
mov	a, @0xff            		; 	MOV	A,@0xff                        	00002a c0ff		
mov	0x194, a            		; 	MOV	_P6PD,A                        	00002b 0394		
;	.line	60; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\6_XC8M8632_LED级联\XC8M8632_MAIN.C	INTE1 = 0x01;			//TC0
mov	a, @0x1             		; 	MOV	A,@0x01                        	00002c c001		
mov	0x1d7, a            		; 	MOV	_INTE1,A                       	00002d 03d7		
;	.line	61; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\6_XC8M8632_LED级联\XC8M8632_MAIN.C	INTE0 = 0x0;			//
clr	0x1d6               		; 	CLR	_INTE0                         	00002e 07d6		
;	.line	62; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\6_XC8M8632_LED级联\XC8M8632_MAIN.C	INTF1 = 0;
clr	0x1db               		; 	CLR	_INTF1                         	00002f 07db		
;	.line	63; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\6_XC8M8632_LED级联\XC8M8632_MAIN.C	INTF0 = 0;
clr	0x1da               		; 	CLR	_INTF0                         	000030 07da		
;	.line	64; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\6_XC8M8632_LED级联\XC8M8632_MAIN.C	}
ret                     		; 	RET	                               	000031 0082		
;	.line	35; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\6_XC8M8632_LED级联\XC8M8632_MAIN.C	for(RSR = 0x00;RSR < 0xAF;RSR++)	//清零 BANK0 RAM 
clr	0x180               		; 	CLR	_RSR                           	000062 0780		
mov	a, @0xaf            		; 	MOV	A,@0xaf                        	000063 c0af		
sub	a, 0x180            		; 	SUB	A,_RSR                         	000064 0980		
jbtc	0x183, 0           		; 	JBTC	STATUS,0                      	000065 6183		
jmp	0x6a                		; 	JMP	_00112_DS_                     	000066 a06a		
;	.line	36; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\6_XC8M8632_LED级联\XC8M8632_MAIN.C	{IAR = 0;}
clr	0x1ff               		; 	CLR	_IAR                           	000067 07ff		
;	.line	35; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\6_XC8M8632_LED级联\XC8M8632_MAIN.C	for(RSR = 0x00;RSR < 0xAF;RSR++)	//清零 BANK0 RAM 
inc	0x180               		; 	INC	_RSR                           	000068 2b80		
jmp	0x63                		; 	JMP	_00114_DS_                     	000069 a063		
;	.line	37; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\6_XC8M8632_LED级联\XC8M8632_MAIN.C	IAR = 0;
clr	0x1ff               		; 	CLR	_IAR                           	00006a 07ff		
;	.line	38; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\6_XC8M8632_LED级联\XC8M8632_MAIN.C	}
ret                     		; 	RET	                               	00006b 0082		
;	.line	69; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\6_XC8M8632_LED级联\FILE_LED.C	temp_0 = 0;
clr	0x3                 		; 	CLR	_temp_0                        	000045 0603		
;	.line	70; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\6_XC8M8632_LED级联\FILE_LED.C	while(temp_0 < 20)
mov	a, @0x14            		; 	MOV	A,@0x14                        	000046 c014		
sub	a, 0x3              		; 	SUB	A,_temp_0                      	000047 0803		
jbtc	0x183, 0           		; 	JBTC	STATUS,0                      	000048 6183		
jmp	0x54                		; 	JMP	_00117_DS_                     	000049 a054		
;	.line	72; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\6_XC8M8632_LED级联\FILE_LED.C	reg_data = 0xff;			//数据
mov	a, @0xff            		; 	MOV	A,@0xff                        	00004a c0ff		
mov	0x2, a              		; 	MOV	_reg_data,A                    	00004b 0202		
;	.line	73; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\6_XC8M8632_LED级联\FILE_LED.C	file_FA_2811();				// G  发一个字节
call	0x1                		; 	CALL	_file_FA_2811                 	00004c 8001		
;	.line	75; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\6_XC8M8632_LED级联\FILE_LED.C	reg_data = 0xff;
mov	a, @0xff            		; 	MOV	A,@0xff                        	00004d c0ff		
mov	0x2, a              		; 	MOV	_reg_data,A                    	00004e 0202		
;	.line	76; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\6_XC8M8632_LED级联\FILE_LED.C	file_FA_2811();				// R  发一个字节
call	0x1                		; 	CALL	_file_FA_2811                 	00004f 8001		
;	.line	78; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\6_XC8M8632_LED级联\FILE_LED.C	reg_data = 0x00;
clr	0x2                 		; 	CLR	_reg_data                      	000050 0602		
;	.line	79; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\6_XC8M8632_LED级联\FILE_LED.C	file_FA_2811();				// B  发一个字节
call	0x1                		; 	CALL	_file_FA_2811                 	000051 8001		
;	.line	80; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\6_XC8M8632_LED级联\FILE_LED.C	temp_0++;
inc	0x3                 		; 	INC	_temp_0                        	000052 2a03		
jmp	0x46                		; 	JMP	_00114_DS_                     	000053 a046		
;	.line	82; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\6_XC8M8632_LED级联\FILE_LED.C	}
ret                     		; 	RET	                               	000054 0082		
;	.line	59; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\6_XC8M8632_LED级联\FILE_LED.C	while(TC2EN);					//TC2EN为0时代表pwm发送数据空闲,才允许改变数据PWM6DTL的值
jbtc	0x1b8, 0x7         		; 	JBTC	_TC2CONbits,7                 	000001 6fb8		
jmp	0x1                 		; 	JMP	_00109_DS_                     	000002 a001		
;	.line	60; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\6_XC8M8632_LED级联\FILE_LED.C	PWM6DTL = reg_data;				//发送数据
mov	a, 0x2              		; 	MOV	A,_reg_data                    	000003 2002		
mov	0x1bc, a            		; 	MOV	_PWM6DTL,A                     	000004 03bc		
;	.line	61; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\6_XC8M8632_LED级联\FILE_LED.C	TC2EN = 1;						//TC2EN=1  使能发送,发送结束自动清零
bts	0x1b8, 0x7          		; 	BTS	_TC2CONbits,7                  	000005 5fb8		
;	.line	63; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\6_XC8M8632_LED级联\FILE_LED.C	}
ret                     		; 	RET	                               	000006 0082		
;	.line	15; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\6_XC8M8632_LED级联\FILE_LED.C	TC0C = data_tc0;		//(256-6)*4/16M*64=4000us
mov	a, @0x6             		; 	MOV	A,@0x06                        	000032 c006		
mov	0x185, a            		; 	MOV	_TC0C,A                        	000033 0385		
;	.line	16; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\6_XC8M8632_LED级联\FILE_LED.C	TC0CON = 0x8d;			//bit<5:4>:01-ILRC时钟源
mov	a, @0x8d            		; 	MOV	A,@0x8d                        	000034 c08d		
mov	0x184, a            		; 	MOV	_TC0CON,A                      	000035 0384		
;	.line	37; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\6_XC8M8632_LED级联\FILE_LED.C	CPUCON = 0x80;		//bit7:PWM4_LED级联
mov	a, @0x80            		; 	MOV	A,@0x80                        	000036 c080		
mov	0x188, a            		; 	MOV	_CPUCON,A                      	000037 0388		
;	.line	39; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\6_XC8M8632_LED级联\FILE_LED.C	TC2PRDL = 15;		//PWM1/2/3周期低8位
mov	a, @0xf             		; 	MOV	A,@0x0f                        	000038 c00f		
mov	0x1b9, a            		; 	MOV	_TC2PRDL,A                     	000039 03b9		
;	.line	40; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\6_XC8M8632_LED级联\FILE_LED.C	PWM4DTL = 5;		//设置0码高电平长度
mov	a, @0x5             		; 	MOV	A,@0x05                        	00003a c005		
mov	0x1ba, a            		; 	MOV	_PWM4DTL,A                     	00003b 03ba		
;	.line	41; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\6_XC8M8632_LED级联\FILE_LED.C	PWM5DTL = 10;		//设置1码高电平长度
mov	a, @0xa             		; 	MOV	A,@0x0a                        	00003c c00a		
mov	0x1bb, a            		; 	MOV	_PWM5DTL,A                     	00003d 03bb		
;	.line	42; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\6_XC8M8632_LED级联\FILE_LED.C	PWM6DTL = 0xf;		//数据寄存器
mov	a, @0xf             		; 	MOV	A,@0x0f                        	00003e c00f		
mov	0x1bc, a            		; 	MOV	_PWM6DTL,A                     	00003f 03bc		
;	.line	43; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\6_XC8M8632_LED级联\FILE_LED.C	PWMCON2 = 0x01;		//bit<6:4>=0/1:pwm6-P64/66,pwm5-P65/67,pwm4-P62/50
mov	a, @0x1             		; 	MOV	A,@0x01                        	000040 c001		
mov	0x1bf, a            		; 	MOV	_PWMCON2,A                     	000041 03bf		
;	.line	45; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\6_XC8M8632_LED级联\FILE_LED.C	TC2CON = 0x90;		//bit4:0:Fcpu  1:Fosc	
mov	a, @0x90            		; 	MOV	A,@0x90                        	000042 c090		
mov	0x1b8, a            		; 	MOV	_TC2CON,A                      	000043 03b8		
;	.line	47; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\6_XC8M8632_LED级联\FILE_LED.C	}
ret                     		; 	RET	                               	000044 0082		
