jmp	0xb7                		; 	jmp	_main                          	000000 a0b7		
;	.line	26; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\2_PWM2占空比门控控制采样\XC8M8632_MAIN.C	__asm__("org 0x08");	//中断入口地址
;	.line	28; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\2_PWM2占空比门控控制采样\XC8M8632_MAIN.C	if(TC0IF)				//bit0:TC0IF清0
jbts	0x1db, 0           		; 	JBTS	_INTF1bits,0                  	000008 71db		
jmp	0x1d                		; 	JMP	_00106_DS_                     	000009 a01d		
;	.line	30; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\2_PWM2占空比门控控制采样\XC8M8632_MAIN.C	INTF1 = 0xfe;
mov	a, @0xfe            		; 	MOV	A,@0xfe                        	00000a c0fe		
mov	0x1db, a            		; 	MOV	_INTF1,A                       	00000b 03db		
;	.line	31; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\2_PWM2占空比门控控制采样\XC8M8632_MAIN.C	TC0C += data_tc0;
mov	a, @0x9c            		; 	MOV	A,@0x9c                        	00000c c09c		
add	0x185, a            		; 	ADD	_TC0C,A                        	00000d 1f85		
;	.line	32; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\2_PWM2占空比门控控制采样\XC8M8632_MAIN.C	bit_time_1ms = 1;
bts	0xf, 0x2            		; 	BTS	_flag_mode,2                   	00000e 540f		
;	.line	33; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\2_PWM2占空比门控控制采样\XC8M8632_MAIN.C	PORT5_0 = !PORT5_0;
clr	0x4                 		; 	CLR	r0x1001                        	00000f 0604		
jbtc	0x18a, 0           		; 	JBTC	_PORT5bits,0                  	000010 618a		
inc	0x4                 		; 	INC	r0x1001                        	000011 2a04		
mov	a, 0x4              		; 	MOV	A,r0x1001                      	000012 2004		
mov	a, @0               		; 	MOV	A,@0x00                        	000013 c000		
jbtc	0x183, 0x2         		; 	JBTC	STATUS,2                      	000014 6583		
mov	a, @0x1             		; 	MOV	A,@0x01                        	000015 c001		
mov	0x4, a              		; 	MOV	r0x1001,A                      	000016 0204		
mov	0x5, a              		; 	MOV	r0x1002,A                      	000017 0205		
rca	0x4                 		; 	RCA	r0x1001                        	000018 3004		
jbts	0x183, 0           		; 	JBTS	STATUS,0                      	000019 7183		
btc	0x18a, 0            		; 	BTC	_PORT5bits,0                   	00001a 418a		
jbtc	0x183, 0           		; 	JBTC	STATUS,0                      	00001b 6183		
bts	0x18a, 0            		; 	BTS	_PORT5bits,0                   	00001c 518a		
;	.line	36; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\2_PWM2占空比门控控制采样\XC8M8632_MAIN.C	if(ADIF)				//bit6:ADIF清0
jbts	0x1da, 0x6         		; 	JBTS	_INTF0bits,6                  	00001d 7dda		
jmp	0x30                		; 	JMP	_00108_DS_                     	00001e a030		
;	.line	38; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\2_PWM2占空比门控控制采样\XC8M8632_MAIN.C	INTF0 = 0xbf;
mov	a, @0xbf            		; 	MOV	A,@0xbf                        	00001f c0bf		
mov	0x1da, a            		; 	MOV	_INTF0,A                       	000020 03da		
;	.line	39; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\2_PWM2占空比门控控制采样\XC8M8632_MAIN.C	bit_adrun_EN = 1;
bts	0xf, 0x1            		; 	BTS	_flag_mode,1                   	000021 520f		
;	.line	40; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\2_PWM2占空比门控控制采样\XC8M8632_MAIN.C	PORT5_1 = !PORT5_1;
clr	0x4                 		; 	CLR	r0x1001                        	000022 0604		
jbtc	0x18a, 0x1         		; 	JBTC	_PORT5bits,1                  	000023 638a		
inc	0x4                 		; 	INC	r0x1001                        	000024 2a04		
mov	a, 0x4              		; 	MOV	A,r0x1001                      	000025 2004		
mov	a, @0               		; 	MOV	A,@0x00                        	000026 c000		
jbtc	0x183, 0x2         		; 	JBTC	STATUS,2                      	000027 6583		
mov	a, @0x1             		; 	MOV	A,@0x01                        	000028 c001		
mov	0x4, a              		; 	MOV	r0x1001,A                      	000029 0204		
mov	0x5, a              		; 	MOV	r0x1002,A                      	00002a 0205		
rca	0x4                 		; 	RCA	r0x1001                        	00002b 3004		
jbts	0x183, 0           		; 	JBTS	STATUS,0                      	00002c 7183		
btc	0x18a, 0x1          		; 	BTC	_PORT5bits,1                   	00002d 438a		
jbtc	0x183, 0           		; 	JBTC	STATUS,0                      	00002e 6183		
bts	0x18a, 0x1          		; 	BTS	_PORT5bits,1                   	00002f 538a		
;	.line	43; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\2_PWM2占空比门控控制采样\XC8M8632_MAIN.C	if(PWM2DTIF)			//bit7:PWM2DTIF清0
jbts	0x1da, 0x7         		; 	JBTS	_INTF0bits,7                  	000030 7fda		
jmp	0x34                		; 	JMP	END_OF_INTERRUPT               	000031 a034		
;	.line	45; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\2_PWM2占空比门控控制采样\XC8M8632_MAIN.C	INTF0 = 0x7f;
mov	a, @0x7f            		; 	MOV	A,@0x7f                        	000032 c07f		
mov	0x1da, a            		; 	MOV	_INTF0,A                       	000033 03da		
;	.line	48; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\2_PWM2占空比门控控制采样\XC8M8632_MAIN.C	}
reti                    		; 	RETI	                              	000034 0083		
;	.line	91; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\2_PWM2占空比门控控制采样\XC8M8632_MAIN.C	file_clrRam();			//清RAM
call	0xc1               		; 	CALL	_file_clrRam                  	0000b7 80c1		
;	.line	92; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\2_PWM2占空比门控控制采样\XC8M8632_MAIN.C	file_init();			//io寄存器初始化
call	0x91               		; 	CALL	_file_init                    	0000b8 8091		
;	.line	93; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\2_PWM2占空比门控控制采样\XC8M8632_MAIN.C	file_adcSet();			//ADC初始化
call	0xcb               		; 	CALL	_file_adcSet                  	0000b9 80cb		
;	.line	94; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\2_PWM2占空比门控控制采样\XC8M8632_MAIN.C	file_PWM();				//PWM初始化
call	0xaa               		; 	CALL	_file_PWM                     	0000ba 80aa		
;	.line	95; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\2_PWM2占空比门控控制采样\XC8M8632_MAIN.C	EI();					//打开总中断
ei                      		; 	ei	                                	0000bb 0080		
;	.line	98; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\2_PWM2占空比门控控制采样\XC8M8632_MAIN.C	CWDT();	
cwdt                    		; 	CWDT	                              	0000bc 0004		
;	.line	101; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\2_PWM2占空比门控控制采样\XC8M8632_MAIN.C	bit_time_1ms = 0;
btc	0xf, 0x2            		; 	BTC	_flag_mode,2                   	0000bd 440f		
;	.line	102; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\2_PWM2占空比门控控制采样\XC8M8632_MAIN.C	file_adc_start();
call	0x35               		; 	CALL	_file_adc_start               	0000be 8035		
jmp	0xbc                		; 	JMP	_00128_DS_                     	0000bf a0bc		
;	.line	105; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\2_PWM2占空比门控控制采样\XC8M8632_MAIN.C	}
ret                     		; 	RET	                               	0000c0 0082		
;	.line	63; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\2_PWM2占空比门控控制采样\XC8M8632_MAIN.C	DI();
di                      		; 	di	                                	000091 0081		
;	.line	64; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\2_PWM2占空比门控控制采样\XC8M8632_MAIN.C	WDTCON = 0;				//close WDT
clr	0x1af               		; 	CLR	_WDTCON                        	000092 07af		
;	.line	65; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\2_PWM2占空比门控控制采样\XC8M8632_MAIN.C	TC0C = data_tc0;		//(256-TC0C) * clocks/Fosc * TC0分频
mov	a, @0x9c            		; 	MOV	A,@0x9c                        	000093 c09c		
mov	0x185, a            		; 	MOV	_TC0C,A                        	000094 0385		
;	.line	66; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\2_PWM2占空比门控控制采样\XC8M8632_MAIN.C	TC0CON = 0x89;			//bit5=0,P62为输出口
mov	a, @0x89            		; 	MOV	A,@0x89                        	000095 c089		
mov	0x184, a            		; 	MOV	_TC0CON,A                      	000096 0384		
;	.line	68; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\2_PWM2占空比门控控制采样\XC8M8632_MAIN.C	PORT5 = 0x00;			//P5口输出低
clr	0x18a               		; 	CLR	_PORT5                         	000097 078a		
;	.line	69; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\2_PWM2占空比门控控制采样\XC8M8632_MAIN.C	PORT6 = 0x00;			//P6
clr	0x18b               		; 	CLR	_PORT6                         	000098 078b		
;	.line	71; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\2_PWM2占空比门控控制采样\XC8M8632_MAIN.C	P5CON = 0x00;			//P5口设为输出 0:out 1:in
clr	0x18d               		; 	CLR	_P5CON                         	000099 078d		
;	.line	72; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\2_PWM2占空比门控控制采样\XC8M8632_MAIN.C	P6CON = 0x00;			//P6 
clr	0x18e               		; 	CLR	_P6CON                         	00009a 078e		
;	.line	74; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\2_PWM2占空比门控控制采样\XC8M8632_MAIN.C	P5PH = 0xff;			//P5上拉 0:enadle 
mov	a, @0xff            		; 	MOV	A,@0xff                        	00009b c0ff		
mov	0x190, a            		; 	MOV	_P5PH,A                        	00009c 0390		
;	.line	75; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\2_PWM2占空比门控控制采样\XC8M8632_MAIN.C	P6PH = 0xff;			//P6
mov	a, @0xff            		; 	MOV	A,@0xff                        	00009d c0ff		
mov	0x191, a            		; 	MOV	_P6PH,A                        	00009e 0391		
;	.line	77; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\2_PWM2占空比门控控制采样\XC8M8632_MAIN.C	P5PD = 0xff;			//P5下拉 0:enadle
mov	a, @0xff            		; 	MOV	A,@0xff                        	00009f c0ff		
mov	0x193, a            		; 	MOV	_P5PD,A                        	0000a0 0393		
;	.line	78; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\2_PWM2占空比门控控制采样\XC8M8632_MAIN.C	P6PD = 0xff;			//P6
mov	a, @0xff            		; 	MOV	A,@0xff                        	0000a1 c0ff		
mov	0x194, a            		; 	MOV	_P6PD,A                        	0000a2 0394		
;	.line	80; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\2_PWM2占空比门控控制采样\XC8M8632_MAIN.C	INTE0 = 0x40;			//bit6:ADC
mov	a, @0x40            		; 	MOV	A,@0x40                        	0000a3 c040		
mov	0x1d6, a            		; 	MOV	_INTE0,A                       	0000a4 03d6		
;	.line	81; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\2_PWM2占空比门控控制采样\XC8M8632_MAIN.C	INTE1 = 0x01;			//TC0
mov	a, @0x1             		; 	MOV	A,@0x01                        	0000a5 c001		
mov	0x1d7, a            		; 	MOV	_INTE1,A                       	0000a6 03d7		
;	.line	82; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\2_PWM2占空比门控控制采样\XC8M8632_MAIN.C	INTF0 = 0;
clr	0x1da               		; 	CLR	_INTF0                         	0000a7 07da		
;	.line	83; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\2_PWM2占空比门控控制采样\XC8M8632_MAIN.C	INTF1 = 0;
clr	0x1db               		; 	CLR	_INTF1                         	0000a8 07db		
;	.line	84; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\2_PWM2占空比门控控制采样\XC8M8632_MAIN.C	}
ret                     		; 	RET	                               	0000a9 0082		
;	.line	54; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\2_PWM2占空比门控控制采样\XC8M8632_MAIN.C	for(RSR = 0x00;RSR < 0xAF;RSR++)	//清零RAM 
clr	0x180               		; 	CLR	_RSR                           	0000c1 0780		
mov	a, @0xaf            		; 	MOV	A,@0xaf                        	0000c2 c0af		
sub	a, 0x180            		; 	SUB	A,_RSR                         	0000c3 0980		
jbtc	0x183, 0           		; 	JBTC	STATUS,0                      	0000c4 6183		
jmp	0xc9                		; 	JMP	_00116_DS_                     	0000c5 a0c9		
;	.line	55; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\2_PWM2占空比门控控制采样\XC8M8632_MAIN.C	{IAR = 0;}
clr	0x1ff               		; 	CLR	_IAR                           	0000c6 07ff		
;	.line	54; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\2_PWM2占空比门控控制采样\XC8M8632_MAIN.C	for(RSR = 0x00;RSR < 0xAF;RSR++)	//清零RAM 
inc	0x180               		; 	INC	_RSR                           	0000c7 2b80		
jmp	0xc2                		; 	JMP	_00118_DS_                     	0000c8 a0c2		
;	.line	56; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\2_PWM2占空比门控控制采样\XC8M8632_MAIN.C	IAR = 0;
clr	0x1ff               		; 	CLR	_IAR                           	0000c9 07ff		
;	.line	57; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\2_PWM2占空比门控控制采样\XC8M8632_MAIN.C	}
ret                     		; 	RET	                               	0000ca 0082		
;	.line	59; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\2_PWM2占空比门控控制采样\FILE_ADC.C	if(bit_adrun_EN)
jbts	0xf, 0x1           		; 	JBTS	_flag_mode,1                  	000035 720f		
jmp	0x75                		; 	JMP	_00117_DS_                     	000036 a075		
;	.line	61; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\2_PWM2占空比门控控制采样\FILE_ADC.C	bit_adrun_EN = 0;
btc	0xf, 0x1            		; 	BTC	_flag_mode,1                   	000037 420f		
;	.line	62; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\2_PWM2占空比门控控制采样\FILE_ADC.C	adcData_buff = ((ADCON0 & 0x0F) << 8) + ADATL;	//存放AD采集结果
mov	a, @0xf             		; 	MOV	A,@0x0f                        	000038 c00f		
and	a, 0x1a6            		; 	AND	A,_ADCON0                      	000039 15a6		
mov	0x3, a              		; 	MOV	r0x100C,A                      	00003a 0203		
mov	0x1, a              		; 	MOV	r0x100A,A                      	00003b 0201		
mov	0, a                		; 	MOV	r0x1009,A                      	00003c 0200		
clr	0x2                 		; 	CLR	r0x100B                        	00003d 0602		
clr	0                   		; 	CLR	r0x1009                        	00003e 0600		
mov	a, 0x1a4            		; 	MOV	A,_ADATL                       	00003f 21a4		
mov	0x1, a              		; 	MOV	r0x100A,A                      	000040 0201		
clr	0x2                 		; 	CLR	r0x100B                        	000041 0602		
mov	a, 0x1              		; 	MOV	A,r0x100A                      	000042 2001		
add	a, 0                		; 	ADD	A,r0x1009                      	000043 1c00		
mov	0x6, a              		; 	MOV	_adcData_buff,A                	000044 0206		
mov	a, 0x3              		; 	MOV	A,r0x100C                      	000045 2003		
mov	0x7, a              		; 	MOV	(_adcData_buff + 1),A          	000046 0207		
mov	a, @0               		; 	MOV	A,@0x00                        	000047 c000		
mov	a, @0               		; 	MOV	A,@0x00                        	000048 c000		
jbtc	0x183, 0           		; 	JBTC	STATUS,0                      	000049 6183		
ija	0x2                 		; 	IJA	r0x100B                        	00004a 3c02		
add	0x7, a              		; 	ADD	(_adcData_buff + 1),A          	00004b 1e07		
;	.line	63; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\2_PWM2占空比门控控制采样\FILE_ADC.C	adcData_sum_temp += adcData_buff;	
mov	a, 0x6              		; 	MOV	A,_adcData_buff                	00004c 2006		
add	0x8, a              		; 	ADD	_adcData_sum_temp,A            	00004d 1e08		
mov	a, 0x7              		; 	MOV	A,(_adcData_buff + 1)          	00004e 2007		
mov	a, 0x7              		; 	MOV	A,(_adcData_buff + 1)          	00004f 2007		
jbtc	0x183, 0           		; 	JBTC	STATUS,0                      	000050 6183		
ija	0x7                 		; 	IJA	(_adcData_buff + 1)            	000051 3c07		
add	0x9, a              		; 	ADD	(_adcData_sum_temp + 1),A      	000052 1e09		
;	.line	64; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\2_PWM2占空比门控控制采样\FILE_ADC.C	reg_adCont++;
inc	0xe                 		; 	INC	_reg_adCont                    	000053 2a0e		
;	.line	65; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\2_PWM2占空比门控控制采样\FILE_ADC.C	if(reg_adCont >= 8)
mov	a, @0x8             		; 	MOV	A,@0x08                        	000054 c008		
sub	a, 0xe              		; 	SUB	A,_reg_adCont                  	000055 080e		
jbts	0x183, 0           		; 	JBTS	STATUS,0                      	000056 7183		
jmp	0x75                		; 	JMP	_00117_DS_                     	000057 a075		
;	.line	67; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\2_PWM2占空比门控控制采样\FILE_ADC.C	reg_adCont = 0;
clr	0xe                 		; 	CLR	_reg_adCont                    	000058 060e		
;	.line	68; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\2_PWM2占空比门控控制采样\FILE_ADC.C	adcData_sum = adcData_sum_temp / 8;
btc	0x183, 0            		; 	BTC	STATUS,0                       	000059 4183		
rca	0x9                 		; 	RCA	(_adcData_sum_temp + 1)        	00005a 3009		
mov	0xb, a              		; 	MOV	(_adcData_sum + 1),A           	00005b 020b		
rca	0x8                 		; 	RCA	_adcData_sum_temp              	00005c 3008		
mov	0xa, a              		; 	MOV	_adcData_sum,A                 	00005d 020a		
btc	0x183, 0            		; 	BTC	STATUS,0                       	00005e 4183		
rcr	0xb                 		; 	RCR	(_adcData_sum + 1)             	00005f 320b		
rcr	0xa                 		; 	RCR	_adcData_sum                   	000060 320a		
btc	0x183, 0            		; 	BTC	STATUS,0                       	000061 4183		
rcr	0xb                 		; 	RCR	(_adcData_sum + 1)             	000062 320b		
rcr	0xa                 		; 	RCR	_adcData_sum                   	000063 320a		
;	.line	70; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\2_PWM2占空比门控控制采样\FILE_ADC.C	R_UART_TX_BUF = 0x11;
mov	a, @0x11            		; 	MOV	A,@0x11                        	000064 c011		
mov	0x11, a             		; 	MOV	_R_UART_TX_BUF,A               	000065 0211		
;	.line	71; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\2_PWM2占空比门控控制采样\FILE_ADC.C	File_UART_TX();
call	0x76               		; 	CALL	_File_UART_TX                 	000066 8076		
;	.line	72; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\2_PWM2占空比门控控制采样\FILE_ADC.C	R_UART_TX_BUF = adcData_sum >> 8;
mov	a, 0xb              		; 	MOV	A,(_adcData_sum + 1)           	000067 200b		
mov	0, a                		; 	MOV	r0x1009,A                      	000068 0200		
clr	0x1                 		; 	CLR	r0x100A                        	000069 0601		
mov	a, 0                		; 	MOV	A,r0x1009                      	00006a 2000		
mov	0x11, a             		; 	MOV	_R_UART_TX_BUF,A               	00006b 0211		
;	.line	73; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\2_PWM2占空比门控控制采样\FILE_ADC.C	File_UART_TX();
call	0x76               		; 	CALL	_File_UART_TX                 	00006c 8076		
;	.line	74; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\2_PWM2占空比门控控制采样\FILE_ADC.C	R_UART_TX_BUF = adcData_sum;
mov	a, 0xa              		; 	MOV	A,_adcData_sum                 	00006d 200a		
mov	0x11, a             		; 	MOV	_R_UART_TX_BUF,A               	00006e 0211		
;	.line	75; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\2_PWM2占空比门控控制采样\FILE_ADC.C	File_UART_TX();
call	0x76               		; 	CALL	_File_UART_TX                 	00006f 8076		
;	.line	76; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\2_PWM2占空比门控控制采样\FILE_ADC.C	R_UART_TX_BUF = 0xAA;
mov	a, @0xaa            		; 	MOV	A,@0xaa                        	000070 c0aa		
mov	0x11, a             		; 	MOV	_R_UART_TX_BUF,A               	000071 0211		
;	.line	77; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\2_PWM2占空比门控控制采样\FILE_ADC.C	File_UART_TX();		
call	0x76               		; 	CALL	_File_UART_TX                 	000072 8076		
;	.line	79; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\2_PWM2占空比门控控制采样\FILE_ADC.C	adcData_sum_temp = 0;
clr	0x8                 		; 	CLR	_adcData_sum_temp              	000073 0608		
clr	0x9                 		; 	CLR	(_adcData_sum_temp + 1)        	000074 0609		
;	.line	82; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\2_PWM2占空比门控控制采样\FILE_ADC.C	}
ret                     		; 	RET	                               	000075 0082		
;	.line	39; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\2_PWM2占空比门控控制采样\FILE_ADC.C	P6CON  = 0x01;			//P60设为输入
mov	a, @0x1             		; 	MOV	A,@0x01                        	0000cb c001		
mov	0x18e, a            		; 	MOV	_P6CON,A                       	0000cc 038e		
;	.line	40; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\2_PWM2占空比门控控制采样\FILE_ADC.C	P6AE = 0x01;			//模拟口 
mov	a, @0x1             		; 	MOV	A,@0x01                        	0000cd c001		
mov	0x1a1, a            		; 	MOV	_P6AE,A                        	0000ce 03a1		
;	.line	41; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\2_PWM2占空比门控控制采样\FILE_ADC.C	ADCON0 = 0x60;			//bit<7:4>:AD6-P60
mov	a, @0x60            		; 	MOV	A,@0x60                        	0000cf c060		
mov	0x1a6, a            		; 	MOV	_ADCON0,A                      	0000d0 03a6		
;	.line	42; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\2_PWM2占空比门控控制采样\FILE_ADC.C	ADCON1  = 0x09;			//Fosc/16 bit3:0:软件控制	1:PWM2占空比下降沿触发AD采样使能
mov	a, @0x9             		; 	MOV	A,@0x09                        	0000d1 c009		
mov	0x1a7, a            		; 	MOV	_ADCON1,A                      	0000d2 03a7		
;	.line	52; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\2_PWM2占空比门控控制采样\FILE_ADC.C	ADEN = 1;				//AD使能
bts	0x1a7, 0x6          		; 	BTS	_ADCON1bits,6                  	0000d3 5da7		
;	.line	53; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\2_PWM2占空比门控控制采样\FILE_ADC.C	}
ret                     		; 	RET	                               	0000d4 0082		
;	.line	20; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\2_PWM2占空比门控控制采样\FILE_ADC.C	TC1PRDL = 0xa0;			//PWM1/2/3周期低8位 4000=fa0
mov	a, @0xa0            		; 	MOV	A,@0xa0                        	0000aa c0a0		
mov	0x1b1, a            		; 	MOV	_TC1PRDL,A                     	0000ab 03b1		
;	.line	21; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\2_PWM2占空比门控控制采样\FILE_ADC.C	TC1PRDTH = 0xf0;		//PWM1/2/3周期高四位,PWM3占空比高4位
mov	a, @0xf0            		; 	MOV	A,@0xf0                        	0000ac c0f0		
mov	0x1b5, a            		; 	MOV	_TC1PRDTH,A                    	0000ad 03b5		
;	.line	22; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\2_PWM2占空比门控控制采样\FILE_ADC.C	PWM2DTL = 0xd0;			//PWM2占空比低8位 2000=7d0
mov	a, @0xd0            		; 	MOV	A,@0xd0                        	0000ae c0d0		
mov	0x1b3, a            		; 	MOV	_PWM2DTL,A                     	0000af 03b3		
;	.line	23; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\2_PWM2占空比门控控制采样\FILE_ADC.C	PWM21DTH = 0x70;		//PWM2/1占空比高4位
mov	a, @0x70            		; 	MOV	A,@0x70                        	0000b0 c070		
mov	0x1b6, a            		; 	MOV	_PWM21DTH,A                    	0000b1 03b6		
;	.line	24; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\2_PWM2占空比门控控制采样\FILE_ADC.C	PWMCON1 = 0x02;			//bit<6:4>=0/1:pwm3-P63/51,pwm2-P61/52,pwm1-P60/53
mov	a, @0x2             		; 	MOV	A,@0x02                        	0000b2 c002		
mov	0x1b7, a            		; 	MOV	_PWMCON1,A                     	0000b3 03b7		
;	.line	26; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\2_PWM2占空比门控控制采样\FILE_ADC.C	TC1CON = 0x80;			//bit4:0:Fcpu  1:Fosc(不算clocks分频)
mov	a, @0x80            		; 	MOV	A,@0x80                        	0000b4 c080		
mov	0x1b0, a            		; 	MOV	_TC1CON,A                      	0000b5 03b0		
;	.line	29; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\2_PWM2占空比门控控制采样\FILE_ADC.C	}
ret                     		; 	RET	                               	0000b6 0082		
;	.line	73; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\2_PWM2占空比门控控制采样\FILE_UART.C	__endasm;
mov	a, @0x1a            		; 	mov	a,@26                          	000001 c01a		
mov	0x13, a             		; 	mov	_R_UART_TX_DELAY,a             	000002 0213		
jmp	0x4                 		; 	jmp	Delay_26us_1                   	000003 a004		
dj	0x13                 		; 	dj	_R_UART_TX_DELAY                	000004 2e13		
jmp	0x4                 		; 	jmp	Delay_26us_1                   	000005 a004		
ret                     		; 	ret                                	000006 0082		
;	.line	74; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\2_PWM2占空比门控控制采样\FILE_UART.C	}
ret                     		; 	RET	                               	000007 0082		
;	.line	55; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\2_PWM2占空比门控控制采样\FILE_UART.C	__endasm;
nop                     		; 	nop                                	000076 0000		
btc	0x18e, 0x7          		; 	btc	P6CON,7                        	000077 4f8e		
mov	0x11, a             		; 	mov	_R_UART_TX_BUF,a               	000078 0211		
mov	a, @0x8             		; 	mov	a,@8                           	000079 c008		
mov	0x12, a             		; 	mov	_R_UART_TX_CNT,a               	00007a 0212		
btc	0x18b, 0x7          		; 	btc	PORT6,7                        	00007b 4f8b		
nop                     		; 	nop                                	00007c 0000		
jmp	0x7e                		; 	jmp	$+1                            	00007d a07e		
jmp	0x7f                		; 	jmp	$+1                            	00007e a07f		
call	0x1                		; 	call	File_Delay_26us               	00007f 8001		
rcr	0x11                		; 	rcr	_R_UART_TX_BUF                 	000080 3211		
jbts	0x183, 0           		; 	jbts	STATUS,0                      	000081 7183		
jmp	0x86                		; 	jmp	Send_0                         	000082 a086		
nop                     		; 	nop                                	000083 0000		
bts	0x18b, 0x7          		; 	bts	PORT6,7                        	000084 5f8b		
jmp	0x88                		; 	jmp	Send_Dly                       	000085 a088		
btc	0x18b, 0x7          		; 	btc	PORT6,7                        	000086 4f8b		
jmp	0x88                		; 	jmp	Send_Dly                       	000087 a088		
call	0x1                		; 	call	File_Delay_26us               	000088 8001		
dj	0x12                 		; 	dj	_R_UART_TX_CNT                  	000089 2e12		
jmp	0x80                		; 	jmp	Uart_TxData                    	00008a a080		
bts	0x18b, 0x7          		; 	bts	PORT6,7                        	00008b 5f8b		
call	0x1                		; 	call	File_Delay_26us               	00008c 8001		
call	0x1                		; 	call	File_Delay_26us               	00008d 8001		
nop                     		; 	nop                                	00008e 0000		
ret                     		; 	ret                                	00008f 0082		
;	.line	56; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\2_PWM2占空比门控控制采样\FILE_UART.C	}
ret                     		; 	RET	                               	000090 0082		
