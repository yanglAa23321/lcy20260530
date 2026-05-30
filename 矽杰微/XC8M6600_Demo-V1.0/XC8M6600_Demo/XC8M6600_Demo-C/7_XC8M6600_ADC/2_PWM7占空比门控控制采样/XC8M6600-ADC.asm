jmp	0xb7                		; 	jmp	_main                          	000000 a0b7		
;	.line	28; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\2_PWM7占空比门控控制采样\XC8M6600_MAIN.C	__asm__("org 0x08");	//中断入口地址
;	.line	30; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\2_PWM7占空比门控控制采样\XC8M6600_MAIN.C	if(TC0IF)				//bit0:TC0IF清0
jbts	0x1db, 0           		; 	JBTS	_INTF1bits,0                  	000008 71db		
jmp	0x1d                		; 	JMP	_00106_DS_                     	000009 a01d		
;	.line	32; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\2_PWM7占空比门控控制采样\XC8M6600_MAIN.C	INTF1 = 0xfe;
mov	a, @0xfe            		; 	MOV	A,@0xfe                        	00000a c0fe		
mov	0x1db, a            		; 	MOV	_INTF1,A                       	00000b 03db		
;	.line	33; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\2_PWM7占空比门控控制采样\XC8M6600_MAIN.C	TC0C += 0x6;
mov	a, @0x6             		; 	MOV	A,@0x06                        	00000c c006		
add	0x1c1, a            		; 	ADD	_TC0C,A                        	00000d 1fc1		
;	.line	34; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\2_PWM7占空比门控控制采样\XC8M6600_MAIN.C	bit_time_1ms = 1;
bts	0xf, 0x2            		; 	BTS	_flag_mode,2                   	00000e 540f		
;	.line	35; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\2_PWM7占空比门控控制采样\XC8M6600_MAIN.C	PORT7_0 = !PORT7_0;
clr	0x4                 		; 	CLR	r0x1001                        	00000f 0604		
jbtc	0x18c, 0           		; 	JBTC	_PORT7bits,0                  	000010 618c		
inc	0x4                 		; 	INC	r0x1001                        	000011 2a04		
mov	a, 0x4              		; 	MOV	A,r0x1001                      	000012 2004		
mov	a, @0               		; 	MOV	A,@0x00                        	000013 c000		
jbtc	0x183, 0x2         		; 	JBTC	STATUS,2                      	000014 6583		
mov	a, @0x1             		; 	MOV	A,@0x01                        	000015 c001		
mov	0x4, a              		; 	MOV	r0x1001,A                      	000016 0204		
mov	0x5, a              		; 	MOV	r0x1002,A                      	000017 0205		
rca	0x4                 		; 	RCA	r0x1001                        	000018 3004		
jbts	0x183, 0           		; 	JBTS	STATUS,0                      	000019 7183		
btc	0x18c, 0            		; 	BTC	_PORT7bits,0                   	00001a 418c		
jbtc	0x183, 0           		; 	JBTC	STATUS,0                      	00001b 6183		
bts	0x18c, 0            		; 	BTS	_PORT7bits,0                   	00001c 518c		
;	.line	38; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\2_PWM7占空比门控控制采样\XC8M6600_MAIN.C	if(ADIF)				//bit6:ADIF清0
jbts	0x1da, 0x6         		; 	JBTS	_INTF0bits,6                  	00001d 7dda		
jmp	0x30                		; 	JMP	_00108_DS_                     	00001e a030		
;	.line	40; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\2_PWM7占空比门控控制采样\XC8M6600_MAIN.C	INTF0 = 0xbf;
mov	a, @0xbf            		; 	MOV	A,@0xbf                        	00001f c0bf		
mov	0x1da, a            		; 	MOV	_INTF0,A                       	000020 03da		
;	.line	41; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\2_PWM7占空比门控控制采样\XC8M6600_MAIN.C	bit_adrun_EN = 1;
bts	0xf, 0x1            		; 	BTS	_flag_mode,1                   	000021 520f		
;	.line	42; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\2_PWM7占空比门控控制采样\XC8M6600_MAIN.C	PORT7_1 = !PORT7_1;
clr	0x4                 		; 	CLR	r0x1001                        	000022 0604		
jbtc	0x18c, 0x1         		; 	JBTC	_PORT7bits,1                  	000023 638c		
inc	0x4                 		; 	INC	r0x1001                        	000024 2a04		
mov	a, 0x4              		; 	MOV	A,r0x1001                      	000025 2004		
mov	a, @0               		; 	MOV	A,@0x00                        	000026 c000		
jbtc	0x183, 0x2         		; 	JBTC	STATUS,2                      	000027 6583		
mov	a, @0x1             		; 	MOV	A,@0x01                        	000028 c001		
mov	0x4, a              		; 	MOV	r0x1001,A                      	000029 0204		
mov	0x5, a              		; 	MOV	r0x1002,A                      	00002a 0205		
rca	0x4                 		; 	RCA	r0x1001                        	00002b 3004		
jbts	0x183, 0           		; 	JBTS	STATUS,0                      	00002c 7183		
btc	0x18c, 0x1          		; 	BTC	_PORT7bits,1                   	00002d 438c		
jbtc	0x183, 0           		; 	JBTC	STATUS,0                      	00002e 6183		
bts	0x18c, 0x1          		; 	BTS	_PORT7bits,1                   	00002f 538c		
;	.line	45; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\2_PWM7占空比门控控制采样\XC8M6600_MAIN.C	if(PWM7DTIF)			//bit7:PWM7DTIF清0
jbts	0x1da, 0x7         		; 	JBTS	_INTF0bits,7                  	000030 7fda		
jmp	0x34                		; 	JMP	END_OF_INTERRUPT               	000031 a034		
;	.line	47; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\2_PWM7占空比门控控制采样\XC8M6600_MAIN.C	INTF0 = 0x7f;
mov	a, @0x7f            		; 	MOV	A,@0x7f                        	000032 c07f		
mov	0x1da, a            		; 	MOV	_INTF0,A                       	000033 03da		
;	.line	49; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\2_PWM7占空比门控控制采样\XC8M6600_MAIN.C	}
reti                    		; 	RETI	                              	000034 0083		
;	.line	98; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\2_PWM7占空比门控控制采样\XC8M6600_MAIN.C	file_clrRam();			//清RAM
call	0xc1               		; 	CALL	_file_clrRam                  	0000b7 80c1		
;	.line	99; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\2_PWM7占空比门控控制采样\XC8M6600_MAIN.C	file_init();			//io寄存器初始化
call	0x76               		; 	CALL	_file_init                    	0000b8 8076		
;	.line	100; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\2_PWM7占空比门控控制采样\XC8M6600_MAIN.C	file_adcSet();			//ADC初始化
call	0x97               		; 	CALL	_file_adcSet                  	0000b9 8097		
;	.line	101; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\2_PWM7占空比门控控制采样\XC8M6600_MAIN.C	file_PWM();				//PWM初始化
call	0xac               		; 	CALL	_file_PWM                     	0000ba 80ac		
;	.line	102; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\2_PWM7占空比门控控制采样\XC8M6600_MAIN.C	EI();					//打开总中断
ei                      		; 	ei	                                	0000bb 0080		
;	.line	105; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\2_PWM7占空比门控控制采样\XC8M6600_MAIN.C	CWDT();	
cwdt                    		; 	CWDT	                              	0000bc 0004		
;	.line	108; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\2_PWM7占空比门控控制采样\XC8M6600_MAIN.C	bit_time_1ms = 0;
btc	0xf, 0x2            		; 	BTC	_flag_mode,2                   	0000bd 440f		
;	.line	109; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\2_PWM7占空比门控控制采样\XC8M6600_MAIN.C	file_adc_start();
call	0x35               		; 	CALL	_file_adc_start               	0000be 8035		
jmp	0xbc                		; 	JMP	_00128_DS_                     	0000bf a0bc		
;	.line	112; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\2_PWM7占空比门控控制采样\XC8M6600_MAIN.C	}
ret                     		; 	RET	                               	0000c0 0082		
;	.line	64; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\2_PWM7占空比门控控制采样\XC8M6600_MAIN.C	DI();
di                      		; 	di	                                	000076 0081		
;	.line	65; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\2_PWM7占空比门控控制采样\XC8M6600_MAIN.C	WDTCON = 0;				//close WDT
clr	0x1af               		; 	CLR	_WDTCON                        	000077 07af		
;	.line	66; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\2_PWM7占空比门控控制采样\XC8M6600_MAIN.C	MTP_POWER = 1;
bts	0x186, 0x5          		; 	BTS	_TBRDHbits,5                   	000078 5b86		
;	.line	67; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\2_PWM7占空比门控控制采样\XC8M6600_MAIN.C	VDD_POWER = 1;
bts	0x186, 0x4          		; 	BTS	_TBRDHbits,4                   	000079 5986		
;	.line	68; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\2_PWM7占空比门控控制采样\XC8M6600_MAIN.C	TC0C = 0x6;				//(256-TC0C) * 1/Fcpu * TC0分频
mov	a, @0x6             		; 	MOV	A,@0x06                        	00007a c006		
mov	0x1c1, a            		; 	MOV	_TC0C,A                        	00007b 03c1		
;	.line	69; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\2_PWM7占空比门控控制采样\XC8M6600_MAIN.C	TC0CON = 0x8b;			//bit5=0,P62为输出口
mov	a, @0x8b            		; 	MOV	A,@0x8b                        	00007c c08b		
mov	0x1c0, a            		; 	MOV	_TC0CON,A                      	00007d 03c0		
;	.line	71; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\2_PWM7占空比门控控制采样\XC8M6600_MAIN.C	PORT5 = 0x00;			//P5口输出低
clr	0x18a               		; 	CLR	_PORT5                         	00007e 078a		
;	.line	72; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\2_PWM7占空比门控控制采样\XC8M6600_MAIN.C	PORT6 = 0x00;			//P6
clr	0x18b               		; 	CLR	_PORT6                         	00007f 078b		
;	.line	73; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\2_PWM7占空比门控控制采样\XC8M6600_MAIN.C	PORT7 = 0x00;			//P7
clr	0x18c               		; 	CLR	_PORT7                         	000080 078c		
;	.line	75; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\2_PWM7占空比门控控制采样\XC8M6600_MAIN.C	P5CON = 0x00;			//P5口设为输出 0:out 1:in
clr	0x18d               		; 	CLR	_P5CON                         	000081 078d		
;	.line	76; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\2_PWM7占空比门控控制采样\XC8M6600_MAIN.C	P6CON = 0x00;			//P6  
clr	0x18e               		; 	CLR	_P6CON                         	000082 078e		
;	.line	77; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\2_PWM7占空比门控控制采样\XC8M6600_MAIN.C	P7CON = 0x00;			//P7
clr	0x18f               		; 	CLR	_P7CON                         	000083 078f		
;	.line	79; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\2_PWM7占空比门控控制采样\XC8M6600_MAIN.C	P5PH = 0xff;			//P5上拉 0:enadle 
mov	a, @0xff            		; 	MOV	A,@0xff                        	000084 c0ff		
mov	0x190, a            		; 	MOV	_P5PH,A                        	000085 0390		
;	.line	80; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\2_PWM7占空比门控控制采样\XC8M6600_MAIN.C	P6PH = 0xff;			//P6
mov	a, @0xff            		; 	MOV	A,@0xff                        	000086 c0ff		
mov	0x191, a            		; 	MOV	_P6PH,A                        	000087 0391		
;	.line	81; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\2_PWM7占空比门控控制采样\XC8M6600_MAIN.C	P7PH = 0xff;			//P7
mov	a, @0xff            		; 	MOV	A,@0xff                        	000088 c0ff		
mov	0x192, a            		; 	MOV	_P7PH,A                        	000089 0392		
;	.line	83; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\2_PWM7占空比门控控制采样\XC8M6600_MAIN.C	P5PD = 0xff;			//P5下拉 0:enadle
mov	a, @0xff            		; 	MOV	A,@0xff                        	00008a c0ff		
mov	0x193, a            		; 	MOV	_P5PD,A                        	00008b 0393		
;	.line	84; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\2_PWM7占空比门控控制采样\XC8M6600_MAIN.C	P6PD = 0xff;			//P6
mov	a, @0xff            		; 	MOV	A,@0xff                        	00008c c0ff		
mov	0x194, a            		; 	MOV	_P6PD,A                        	00008d 0394		
;	.line	85; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\2_PWM7占空比门控控制采样\XC8M6600_MAIN.C	P7PD = 0xff;			//P7
mov	a, @0xff            		; 	MOV	A,@0xff                        	00008e c0ff		
mov	0x195, a            		; 	MOV	_P7PD,A                        	00008f 0395		
;	.line	87; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\2_PWM7占空比门控控制采样\XC8M6600_MAIN.C	INTE0 = 0x40;			//bit7:PWM2DT  bit6:ADC 
mov	a, @0x40            		; 	MOV	A,@0x40                        	000090 c040		
mov	0x1d6, a            		; 	MOV	_INTE0,A                       	000091 03d6		
;	.line	88; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\2_PWM7占空比门控控制采样\XC8M6600_MAIN.C	INTE1 = 0x01;			//TC0
mov	a, @0x1             		; 	MOV	A,@0x01                        	000092 c001		
mov	0x1d7, a            		; 	MOV	_INTE1,A                       	000093 03d7		
;	.line	89; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\2_PWM7占空比门控控制采样\XC8M6600_MAIN.C	INTF0 = 0;
clr	0x1da               		; 	CLR	_INTF0                         	000094 07da		
;	.line	90; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\2_PWM7占空比门控控制采样\XC8M6600_MAIN.C	INTF1 = 0;
clr	0x1db               		; 	CLR	_INTF1                         	000095 07db		
;	.line	91; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\2_PWM7占空比门控控制采样\XC8M6600_MAIN.C	}
ret                     		; 	RET	                               	000096 0082		
;	.line	55; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\2_PWM7占空比门控控制采样\XC8M6600_MAIN.C	for(RSR = 0x00;RSR < 0xFF;RSR++)	//清零 BANK0 RAM 
clr	0x180               		; 	CLR	_RSR                           	0000c1 0780		
mov	a, @0xff            		; 	MOV	A,@0xff                        	0000c2 c0ff		
sub	a, 0x180            		; 	SUB	A,_RSR                         	0000c3 0980		
jbtc	0x183, 0           		; 	JBTC	STATUS,0                      	0000c4 6183		
jmp	0xc9                		; 	JMP	_00116_DS_                     	0000c5 a0c9		
;	.line	56; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\2_PWM7占空比门控控制采样\XC8M6600_MAIN.C	{IAR = 0;}
clr	0x1ff               		; 	CLR	_IAR                           	0000c6 07ff		
;	.line	55; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\2_PWM7占空比门控控制采样\XC8M6600_MAIN.C	for(RSR = 0x00;RSR < 0xFF;RSR++)	//清零 BANK0 RAM 
inc	0x180               		; 	INC	_RSR                           	0000c7 2b80		
jmp	0xc2                		; 	JMP	_00118_DS_                     	0000c8 a0c2		
;	.line	57; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\2_PWM7占空比门控控制采样\XC8M6600_MAIN.C	IAR = 0;
clr	0x1ff               		; 	CLR	_IAR                           	0000c9 07ff		
;	.line	58; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\2_PWM7占空比门控控制采样\XC8M6600_MAIN.C	}
ret                     		; 	RET	                               	0000ca 0082		
;	.line	128; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\2_PWM7占空比门控控制采样\FILE_ADC.C	void file_UART_TXD(unsigned char reg_uartTXD)
mov	0x1e6, a            		; 	MOV	_SSIBUF,A                      	000001 03e6		
;	.line	131; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\2_PWM7占空比门控控制采样\FILE_ADC.C	while(!TI);
jbts	0x1e8, 0x5         		; 	JBTS	_SSISR1bits,5                 	000002 7be8		
jmp	0x2                 		; 	JMP	_00122_DS_                     	000003 a002		
;	.line	132; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\2_PWM7占空比门控控制采样\FILE_ADC.C	TI = 0;
btc	0x1e8, 0x5          		; 	BTC	_SSISR1bits,5                  	000004 4be8		
;	.line	133; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\2_PWM7占空比门控控制采样\FILE_ADC.C	}
ret                     		; 	RET	                               	000005 0082		
;	.line	105; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\2_PWM7占空比门控控制采样\FILE_ADC.C	if(bit_adrun_EN)
jbts	0xf, 0x1           		; 	JBTS	_flag_mode,1                  	000035 720f		
jmp	0x75                		; 	JMP	_00117_DS_                     	000036 a075		
;	.line	107; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\2_PWM7占空比门控控制采样\FILE_ADC.C	bit_adrun_EN = 0;	//
btc	0xf, 0x1            		; 	BTC	_flag_mode,1                   	000037 420f		
;	.line	108; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\2_PWM7占空比门控控制采样\FILE_ADC.C	adcData_buff = ((DACON & 0x0F) << 8) + ADATL;	//存放AD采集结果
mov	a, @0xf             		; 	MOV	A,@0x0f                        	000038 c00f		
and	a, 0x1a5            		; 	AND	A,_DACON                       	000039 15a5		
mov	0, a                		; 	MOV	r0x1008,A                      	00003a 0200		
mov	a, 0                		; 	MOV	A,r0x1008                      	00003b 2000		
mov	0x3, a              		; 	MOV	r0x100B,A                      	00003c 0203		
mov	0x1, a              		; 	MOV	r0x1009,A                      	00003d 0201		
clr	0x2                 		; 	CLR	r0x100A                        	00003e 0602		
clr	0                   		; 	CLR	r0x1008                        	00003f 0600		
mov	a, 0x1a4            		; 	MOV	A,_ADATL                       	000040 21a4		
mov	0x1, a              		; 	MOV	r0x1009,A                      	000041 0201		
clr	0x2                 		; 	CLR	r0x100A                        	000042 0602		
mov	a, 0x1              		; 	MOV	A,r0x1009                      	000043 2001		
add	a, 0                		; 	ADD	A,r0x1008                      	000044 1c00		
mov	0x6, a              		; 	MOV	_adcData_buff,A                	000045 0206		
mov	a, 0x3              		; 	MOV	A,r0x100B                      	000046 2003		
mov	0x7, a              		; 	MOV	(_adcData_buff + 1),A          	000047 0207		
mov	a, @0               		; 	MOV	A,@0x00                        	000048 c000		
mov	a, @0               		; 	MOV	A,@0x00                        	000049 c000		
jbtc	0x183, 0           		; 	JBTC	STATUS,0                      	00004a 6183		
ija	0x2                 		; 	IJA	r0x100A                        	00004b 3c02		
add	0x7, a              		; 	ADD	(_adcData_buff + 1),A          	00004c 1e07		
;	.line	109; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\2_PWM7占空比门控控制采样\FILE_ADC.C	adcData_sum_temp += adcData_buff;	
mov	a, 0x6              		; 	MOV	A,_adcData_buff                	00004d 2006		
add	0x8, a              		; 	ADD	_adcData_sum_temp,A            	00004e 1e08		
mov	a, 0x7              		; 	MOV	A,(_adcData_buff + 1)          	00004f 2007		
mov	a, 0x7              		; 	MOV	A,(_adcData_buff + 1)          	000050 2007		
jbtc	0x183, 0           		; 	JBTC	STATUS,0                      	000051 6183		
ija	0x7                 		; 	IJA	(_adcData_buff + 1)            	000052 3c07		
add	0x9, a              		; 	ADD	(_adcData_sum_temp + 1),A      	000053 1e09		
;	.line	110; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\2_PWM7占空比门控控制采样\FILE_ADC.C	reg_adCont++;
inc	0xe                 		; 	INC	_reg_adCont                    	000054 2a0e		
;	.line	111; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\2_PWM7占空比门控控制采样\FILE_ADC.C	if(reg_adCont >= 8)
mov	a, @0x8             		; 	MOV	A,@0x08                        	000055 c008		
sub	a, 0xe              		; 	SUB	A,_reg_adCont                  	000056 080e		
jbts	0x183, 0           		; 	JBTS	STATUS,0                      	000057 7183		
jmp	0x75                		; 	JMP	_00117_DS_                     	000058 a075		
;	.line	113; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\2_PWM7占空比门控控制采样\FILE_ADC.C	reg_adCont = 0;
clr	0xe                 		; 	CLR	_reg_adCont                    	000059 060e		
;	.line	114; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\2_PWM7占空比门控控制采样\FILE_ADC.C	adcData_sum = adcData_sum_temp / 8;
btc	0x183, 0            		; 	BTC	STATUS,0                       	00005a 4183		
rca	0x9                 		; 	RCA	(_adcData_sum_temp + 1)        	00005b 3009		
mov	0xb, a              		; 	MOV	(_adcData_sum + 1),A           	00005c 020b		
rca	0x8                 		; 	RCA	_adcData_sum_temp              	00005d 3008		
mov	0xa, a              		; 	MOV	_adcData_sum,A                 	00005e 020a		
btc	0x183, 0            		; 	BTC	STATUS,0                       	00005f 4183		
rcr	0xb                 		; 	RCR	(_adcData_sum + 1)             	000060 320b		
rcr	0xa                 		; 	RCR	_adcData_sum                   	000061 320a		
btc	0x183, 0            		; 	BTC	STATUS,0                       	000062 4183		
rcr	0xb                 		; 	RCR	(_adcData_sum + 1)             	000063 320b		
rcr	0xa                 		; 	RCR	_adcData_sum                   	000064 320a		
;	.line	116; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\2_PWM7占空比门控控制采样\FILE_ADC.C	file_UART_TXD(0x22);
mov	a, @0x22            		; 	MOV	A,@0x22                        	000065 c022		
call	0x1                		; 	CALL	_file_UART_TXD                	000066 8001		
;	.line	117; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\2_PWM7占空比门控控制采样\FILE_ADC.C	file_UART_TXD(adcData_sum >> 8);//高位
mov	a, 0xb              		; 	MOV	A,(_adcData_sum + 1)           	000067 200b		
mov	0x2, a              		; 	MOV	r0x100A,A                      	000068 0202		
mov	0, a                		; 	MOV	r0x1008,A                      	000069 0200		
clr	0x1                 		; 	CLR	r0x1009                        	00006a 0601		
mov	a, 0x2              		; 	MOV	A,r0x100A                      	00006b 2002		
call	0x1                		; 	CALL	_file_UART_TXD                	00006c 8001		
;	.line	118; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\2_PWM7占空比门控控制采样\FILE_ADC.C	file_UART_TXD(adcData_sum);		//低位
mov	a, 0xa              		; 	MOV	A,_adcData_sum                 	00006d 200a		
mov	0, a                		; 	MOV	r0x1008,A                      	00006e 0200		
mov	a, 0                		; 	MOV	A,r0x1008                      	00006f 2000		
call	0x1                		; 	CALL	_file_UART_TXD                	000070 8001		
;	.line	119; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\2_PWM7占空比门控控制采样\FILE_ADC.C	file_UART_TXD(0xaa);
mov	a, @0xaa            		; 	MOV	A,@0xaa                        	000071 c0aa		
call	0x1                		; 	CALL	_file_UART_TXD                	000072 8001		
;	.line	121; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\2_PWM7占空比门控控制采样\FILE_ADC.C	adcData_sum_temp = 0;
clr	0x8                 		; 	CLR	_adcData_sum_temp              	000073 0608		
clr	0x9                 		; 	CLR	(_adcData_sum_temp + 1)        	000074 0609		
;	.line	124; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\2_PWM7占空比门控控制采样\FILE_ADC.C	}
ret                     		; 	RET	                               	000075 0082		
;	.line	35; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\2_PWM7占空比门控控制采样\FILE_ADC.C	SSICON0 = 0xa0;
mov	a, @0xa0            		; 	MOV	A,@0xa0                        	000097 c0a0		
mov	0x1e3, a            		; 	MOV	_SSICON0,A                     	000098 03e3		
;	.line	36; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\2_PWM7占空比门控控制采样\FILE_ADC.C	SSICON1 = 0x08;			//
mov	a, @0x8             		; 	MOV	A,@0x08                        	000099 c008		
mov	0x1e4, a            		; 	MOV	_SSICON1,A                     	00009a 03e4		
;	.line	37; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\2_PWM7占空比门控控制采样\FILE_ADC.C	SSICON0 |= 0x18;
mov	a, @0x18            		; 	MOV	A,@0x18                        	00009b c018		
or	0x1e3, a             		; 	OR	_SSICON0,A                      	00009c 13e3		
;	.line	38; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\2_PWM7占空比门控控制采样\FILE_ADC.C	TC3CH = 0xe6;			//tc3=26*1/16M*2=3.25us
mov	a, @0xe6            		; 	MOV	A,@0xe6                        	00009d c0e6		
mov	0x1ca, a            		; 	MOV	_TC3CH,A                       	00009e 03ca		
;	.line	39; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\2_PWM7占空比门控控制采样\FILE_ADC.C	TC3CL = 0xe6;			//3.25*32=104us--对应波特率9600
mov	a, @0xe6            		; 	MOV	A,@0xe6                        	00009f c0e6		
mov	0x1c9, a            		; 	MOV	_TC3CL,A                       	0000a0 03c9		
;	.line	40; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\2_PWM7占空比门控控制采样\FILE_ADC.C	TC3CON = 0xa8;
mov	a, @0xa8            		; 	MOV	A,@0xa8                        	0000a1 c0a8		
mov	0x1c8, a            		; 	MOV	_TC3CON,A                      	0000a2 03c8		
;	.line	45; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\2_PWM7占空比门控控制采样\FILE_ADC.C	P5CON  = 0x01;			//P50设为输入
mov	a, @0x1             		; 	MOV	A,@0x01                        	0000a3 c001		
mov	0x18d, a            		; 	MOV	_P5CON,A                       	0000a4 038d		
;	.line	46; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\2_PWM7占空比门控控制采样\FILE_ADC.C	P5AE = 0x01;			//模拟口
mov	a, @0x1             		; 	MOV	A,@0x01                        	0000a5 c001		
mov	0x1a0, a            		; 	MOV	_P5AE,A                        	0000a6 03a0		
;	.line	47; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\2_PWM7占空比门控控制采样\FILE_ADC.C	ADCON0 = 0x00;			//bit<7:3>:AD口选择
clr	0x1a6               		; 	CLR	_ADCON0                        	0000a7 07a6		
;	.line	51; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\2_PWM7占空比门控控制采样\FILE_ADC.C	ADCON1  = 0x09;			//bit3:1:PWM7占空比下降沿控制ADC采样
mov	a, @0x9             		; 	MOV	A,@0x09                        	0000a8 c009		
mov	0x1a7, a            		; 	MOV	_ADCON1,A                      	0000a9 03a7		
;	.line	98; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\2_PWM7占空比门控控制采样\FILE_ADC.C	ADEN = 1;
bts	0x1a7, 0x6          		; 	BTS	_ADCON1bits,6                  	0000aa 5da7		
;	.line	99; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\2_PWM7占空比门控控制采样\FILE_ADC.C	}
ret                     		; 	RET	                               	0000ab 0082		
;	.line	21; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\2_PWM7占空比门控控制采样\FILE_ADC.C	TC2PRDL = 0xa0;			//周期低8位 4000=fa0
mov	a, @0xa0            		; 	MOV	A,@0xa0                        	0000ac c0a0		
mov	0x1b9, a            		; 	MOV	_TC2PRDL,A                     	0000ad 03b9		
;	.line	22; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\2_PWM7占空比门控控制采样\FILE_ADC.C	TC2PRDTH = 0xf0;		//周期高四位
mov	a, @0xf0            		; 	MOV	A,@0xf0                        	0000ae c0f0		
mov	0x1bd, a            		; 	MOV	_TC2PRDTH,A                    	0000af 03bd		
;	.line	23; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\2_PWM7占空比门控控制采样\FILE_ADC.C	PWM7DTL = 0xd0;			//占空比低8位 2000=7d0
mov	a, @0xd0            		; 	MOV	A,@0xd0                        	0000b0 c0d0		
mov	0x1c2, a            		; 	MOV	_PWM7DTL,A                     	0000b1 03c2		
;	.line	24; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\2_PWM7占空比门控控制采样\FILE_ADC.C	PWM7CON = 0x07;			//PWM7控制及占空比高4位寄存器
mov	a, @0x7             		; 	MOV	A,@0x07                        	0000b2 c007		
mov	0x1c3, a            		; 	MOV	_PWM7CON,A                     	0000b3 03c3		
;	.line	26; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\2_PWM7占空比门控控制采样\FILE_ADC.C	TC2CON = 0x89;			//bit4:0:Fosc  1:ILRC
mov	a, @0x89            		; 	MOV	A,@0x89                        	0000b4 c089		
mov	0x1b8, a            		; 	MOV	_TC2CON,A                      	0000b5 03b8		
;	.line	28; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\2_PWM7占空比门控控制采样\FILE_ADC.C	}
ret                     		; 	RET	                               	0000b6 0082		
