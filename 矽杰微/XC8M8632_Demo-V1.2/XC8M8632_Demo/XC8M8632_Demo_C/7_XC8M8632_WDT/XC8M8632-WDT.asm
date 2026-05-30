jmp	0x42                		; 	jmp	_main                          	000000 a042		
;	.line	23; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\7_XC8M8632_WDT\FILE_WDT.C	__asm__("org 0x08");	//中断入口地址
;	.line	25; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\7_XC8M8632_WDT\FILE_WDT.C	if(TC0IF)				//bit0:TC0IF清0
jbts	0x1db, 0           		; 	JBTS	_INTF1bits,0                  	000008 71db		
jmp	0x1c                		; 	JMP	END_OF_INTERRUPT               	000009 a01c		
;	.line	27; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\7_XC8M8632_WDT\FILE_WDT.C	INTF1 = 0xfe;
mov	a, @0xfe            		; 	MOV	A,@0xfe                        	00000a c0fe		
mov	0x1db, a            		; 	MOV	_INTF1,A                       	00000b 03db		
;	.line	28; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\7_XC8M8632_WDT\FILE_WDT.C	TC0C += data_tc0;
mov	a, @0x9c            		; 	MOV	A,@0x9c                        	00000c c09c		
add	0x185, a            		; 	ADD	_TC0C,A                        	00000d 1f85		
;	.line	29; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\7_XC8M8632_WDT\FILE_WDT.C	bit_time_1ms = 1;
bts	0x1, 0x2            		; 	BTS	_flag_mode,2                   	00000e 5401		
;	.line	30; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\7_XC8M8632_WDT\FILE_WDT.C	PORT5_0 = !PORT5_0;
clr	0x3                 		; 	CLR	r0x1002                        	00000f 0603		
jbtc	0x18a, 0           		; 	JBTC	_PORT5bits,0                  	000010 618a		
inc	0x3                 		; 	INC	r0x1002                        	000011 2a03		
mov	a, 0x3              		; 	MOV	A,r0x1002                      	000012 2003		
mov	a, @0               		; 	MOV	A,@0x00                        	000013 c000		
jbtc	0x183, 0x2         		; 	JBTC	STATUS,2                      	000014 6583		
mov	a, @0x1             		; 	MOV	A,@0x01                        	000015 c001		
mov	0x3, a              		; 	MOV	r0x1002,A                      	000016 0203		
rca	0x3                 		; 	RCA	r0x1002                        	000017 3003		
jbts	0x183, 0           		; 	JBTS	STATUS,0                      	000018 7183		
btc	0x18a, 0            		; 	BTC	_PORT5bits,0                   	000019 418a		
jbtc	0x183, 0           		; 	JBTC	STATUS,0                      	00001a 6183		
bts	0x18a, 0            		; 	BTS	_PORT5bits,0                   	00001b 518a		
;	.line	33; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\7_XC8M8632_WDT\FILE_WDT.C	}
reti                    		; 	RETI	                              	00001c 0083		
;	.line	104; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\7_XC8M8632_WDT\FILE_WDT.C	if(T)
jbts	0x183, 0x4         		; 	JBTS	_STATUSbits,4                 	000042 7983		
jmp	0x45                		; 	JMP	_00135_DS_                     	000043 a045		
;	.line	106; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\7_XC8M8632_WDT\FILE_WDT.C	file_clrRam();			//T=1上电复位，反之WDT复位
call	0x4d               		; 	CALL	_file_clrRam                  	000044 804d		
;	.line	108; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\7_XC8M8632_WDT\FILE_WDT.C	file_init();				//io寄存器初始化
call	0x1d               		; 	CALL	_file_init                    	000045 801d		
;	.line	109; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\7_XC8M8632_WDT\FILE_WDT.C	EI();						//打开总中断
ei                      		; 	ei	                                	000046 0080		
;	.line	113; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\7_XC8M8632_WDT\FILE_WDT.C	file_WDTTime();			//WDT定时
call	0x35               		; 	CALL	_file_WDTTime                 	000047 8035		
;	.line	114; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\7_XC8M8632_WDT\FILE_WDT.C	file_WDTWake_slep();	//WDT唤醒睡眠
call	0x57               		; 	CALL	_file_WDTWake_slep            	000048 8057		
;	.line	115; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\7_XC8M8632_WDT\FILE_WDT.C	NOP();
nop                     		; 	nop	                               	000049 0000		
;	.line	116; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\7_XC8M8632_WDT\FILE_WDT.C	NOP();
nop                     		; 	nop	                               	00004a 0000		
jmp	0x47                		; 	JMP	_00137_DS_                     	00004b a047		
;	.line	118; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\7_XC8M8632_WDT\FILE_WDT.C	}
ret                     		; 	RET	                               	00004c 0082		
;	.line	92; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\7_XC8M8632_WDT\FILE_WDT.C	CWDT();
cwdt                    		; 	CWDT	                              	000057 0004		
;	.line	93; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\7_XC8M8632_WDT\FILE_WDT.C	WDTCON = 0x80;		//bit<6:5>:00:2分频 01:4分频 10:8分频 11:16分频
mov	a, @0x80            		; 	MOV	A,@0x80                        	000058 c080		
mov	0x1af, a            		; 	MOV	_WDTCON,A                      	000059 03af		
;	.line	94; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\7_XC8M8632_WDT\FILE_WDT.C	DI();
di                      		; 	di	                                	00005a 0081		
;	.line	95; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\7_XC8M8632_WDT\FILE_WDT.C	SLEEP();
sleep                   		; 	sleep	                             	00005b 0003		
;	.line	96; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\7_XC8M8632_WDT\FILE_WDT.C	NOP();
nop                     		; 	nop	                               	00005c 0000		
;	.line	97; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\7_XC8M8632_WDT\FILE_WDT.C	NOP();
nop                     		; 	nop	                               	00005d 0000		
;	.line	98; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\7_XC8M8632_WDT\FILE_WDT.C	}
ret                     		; 	RET	                               	00005e 0082		
;	.line	75; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\7_XC8M8632_WDT\FILE_WDT.C	if(++reg_sleep_cnt >= 10) // 
inc	0                   		; 	INC	_reg_sleep_cnt                 	000035 2a00		
mov	a, @0xa             		; 	MOV	A,@0x0a                        	000036 c00a		
sub	a, 0                		; 	SUB	A,_reg_sleep_cnt               	000037 0800		
jbts	0x183, 0           		; 	JBTS	STATUS,0                      	000038 7183		
jmp	0x41                		; 	JMP	_00125_DS_                     	000039 a041		
;	.line	77; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\7_XC8M8632_WDT\FILE_WDT.C	reg_sleep_cnt = 0;
clr	0                   		; 	CLR	_reg_sleep_cnt                 	00003a 0600		
;	.line	78; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\7_XC8M8632_WDT\FILE_WDT.C	io_ledOut = 1;
bts	0x18a, 0x1          		; 	BTS	_PORT5bits,1                   	00003b 538a		
;	.line	79; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\7_XC8M8632_WDT\FILE_WDT.C	NOP();
nop                     		; 	nop	                               	00003c 0000		
;	.line	80; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\7_XC8M8632_WDT\FILE_WDT.C	NOP();
nop                     		; 	nop	                               	00003d 0000		
;	.line	81; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\7_XC8M8632_WDT\FILE_WDT.C	NOP();
nop                     		; 	nop	                               	00003e 0000		
;	.line	82; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\7_XC8M8632_WDT\FILE_WDT.C	NOP();		
nop                     		; 	nop	                               	00003f 0000		
;	.line	83; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\7_XC8M8632_WDT\FILE_WDT.C	io_ledOut = 0;
btc	0x18a, 0x1          		; 	BTC	_PORT5bits,1                   	000040 438a		
;	.line	85; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\7_XC8M8632_WDT\FILE_WDT.C	}
ret                     		; 	RET	                               	000041 0082		
;	.line	48; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\7_XC8M8632_WDT\FILE_WDT.C	DI();
di                      		; 	di	                                	00001d 0081		
;	.line	49; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\7_XC8M8632_WDT\FILE_WDT.C	WDTCON = 0;				//close WDT
clr	0x1af               		; 	CLR	_WDTCON                        	00001e 07af		
;	.line	50; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\7_XC8M8632_WDT\FILE_WDT.C	TC0C = data_tc0;		//(256-TC0C) * clocks/Fosc * TC0分频
mov	a, @0x9c            		; 	MOV	A,@0x9c                        	00001f c09c		
mov	0x185, a            		; 	MOV	_TC0C,A                        	000020 0385		
;	.line	51; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\7_XC8M8632_WDT\FILE_WDT.C	TC0CON = 0x89;			//bit5=0,P62为输出口
mov	a, @0x89            		; 	MOV	A,@0x89                        	000021 c089		
mov	0x184, a            		; 	MOV	_TC0CON,A                      	000022 0384		
;	.line	53; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\7_XC8M8632_WDT\FILE_WDT.C	PORT5 = 0x00;			//P5口输出低
clr	0x18a               		; 	CLR	_PORT5                         	000023 078a		
;	.line	54; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\7_XC8M8632_WDT\FILE_WDT.C	PORT6 = 0x00;			//P6
clr	0x18b               		; 	CLR	_PORT6                         	000024 078b		
;	.line	56; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\7_XC8M8632_WDT\FILE_WDT.C	P5CON = 0x00;			//P5口设为输出 0:out 1:in
clr	0x18d               		; 	CLR	_P5CON                         	000025 078d		
;	.line	57; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\7_XC8M8632_WDT\FILE_WDT.C	P6CON = 0x00;			//P6
clr	0x18e               		; 	CLR	_P6CON                         	000026 078e		
;	.line	59; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\7_XC8M8632_WDT\FILE_WDT.C	P5PH = 0xff;			//P5上拉 0:enadle 
mov	a, @0xff            		; 	MOV	A,@0xff                        	000027 c0ff		
mov	0x190, a            		; 	MOV	_P5PH,A                        	000028 0390		
;	.line	60; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\7_XC8M8632_WDT\FILE_WDT.C	P6PH = 0xff;			//P6
mov	a, @0xff            		; 	MOV	A,@0xff                        	000029 c0ff		
mov	0x191, a            		; 	MOV	_P6PH,A                        	00002a 0391		
;	.line	62; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\7_XC8M8632_WDT\FILE_WDT.C	P5PD = 0xff;			//P5下拉 0:enadle
mov	a, @0xff            		; 	MOV	A,@0xff                        	00002b c0ff		
mov	0x193, a            		; 	MOV	_P5PD,A                        	00002c 0393		
;	.line	63; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\7_XC8M8632_WDT\FILE_WDT.C	P6PD = 0xff;			//P6
mov	a, @0xff            		; 	MOV	A,@0xff                        	00002d c0ff		
mov	0x194, a            		; 	MOV	_P6PD,A                        	00002e 0394		
;	.line	65; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\7_XC8M8632_WDT\FILE_WDT.C	INTE1 = 0x01;			//bit2:TC2中断  bit1:TC1中断
mov	a, @0x1             		; 	MOV	A,@0x01                        	00002f c001		
mov	0x1d7, a            		; 	MOV	_INTE1,A                       	000030 03d7		
;	.line	66; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\7_XC8M8632_WDT\FILE_WDT.C	INTE0 = 0x00;			//bit7:PWM2占空比中断
clr	0x1d6               		; 	CLR	_INTE0                         	000031 07d6		
;	.line	67; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\7_XC8M8632_WDT\FILE_WDT.C	INTF1 = 0;
clr	0x1db               		; 	CLR	_INTF1                         	000032 07db		
;	.line	68; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\7_XC8M8632_WDT\FILE_WDT.C	INTF0 = 0;
clr	0x1da               		; 	CLR	_INTF0                         	000033 07da		
;	.line	69; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\7_XC8M8632_WDT\FILE_WDT.C	}
ret                     		; 	RET	                               	000034 0082		
;	.line	39; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\7_XC8M8632_WDT\FILE_WDT.C	for(RSR = 0x00;RSR < 0xAF;RSR++)	//清零 BANK0 RAM 
clr	0x180               		; 	CLR	_RSR                           	00004d 0780		
mov	a, @0xaf            		; 	MOV	A,@0xaf                        	00004e c0af		
sub	a, 0x180            		; 	SUB	A,_RSR                         	00004f 0980		
jbtc	0x183, 0           		; 	JBTC	STATUS,0                      	000050 6183		
jmp	0x55                		; 	JMP	_00112_DS_                     	000051 a055		
;	.line	40; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\7_XC8M8632_WDT\FILE_WDT.C	{IAR = 0;}
clr	0x1ff               		; 	CLR	_IAR                           	000052 07ff		
;	.line	39; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\7_XC8M8632_WDT\FILE_WDT.C	for(RSR = 0x00;RSR < 0xAF;RSR++)	//清零 BANK0 RAM 
inc	0x180               		; 	INC	_RSR                           	000053 2b80		
jmp	0x4e                		; 	JMP	_00114_DS_                     	000054 a04e		
;	.line	41; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\7_XC8M8632_WDT\FILE_WDT.C	IAR = 0;
clr	0x1ff               		; 	CLR	_IAR                           	000055 07ff		
;	.line	42; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\7_XC8M8632_WDT\FILE_WDT.C	}
ret                     		; 	RET	                               	000056 0082		
