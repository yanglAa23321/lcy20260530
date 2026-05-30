jmp	0xbd                		; 	jmp	_main                          	000000 a0bd		
;	.line	28; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\1_软件控制采样\XC8M6600_MAIN.C	__asm__("org 0x08");	//中断入口地址
;	.line	30; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\1_软件控制采样\XC8M6600_MAIN.C	if(TC0IF)				//bit0:TC0IF清0
jbts	0x1db, 0           		; 	JBTS	_INTF1bits,0                  	000008 71db		
jmp	0x1d                		; 	JMP	_00106_DS_                     	000009 a01d		
;	.line	32; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\1_软件控制采样\XC8M6600_MAIN.C	INTF1 = 0xfe;
mov	a, @0xfe            		; 	MOV	A,@0xfe                        	00000a c0fe		
mov	0x1db, a            		; 	MOV	_INTF1,A                       	00000b 03db		
;	.line	33; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\1_软件控制采样\XC8M6600_MAIN.C	TC0C += 6;
mov	a, @0x6             		; 	MOV	A,@0x06                        	00000c c006		
add	0x1c1, a            		; 	ADD	_TC0C,A                        	00000d 1fc1		
;	.line	34; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\1_软件控制采样\XC8M6600_MAIN.C	bit_time_1ms = 1;
bts	0xf, 0x2            		; 	BTS	_flag_mode,2                   	00000e 540f		
;	.line	35; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\1_软件控制采样\XC8M6600_MAIN.C	PORT7_0 = !PORT7_0;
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
;	.line	38; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\1_软件控制采样\XC8M6600_MAIN.C	if(ADIF)				//bit6:ADIF清0
jbts	0x1da, 0x6         		; 	JBTS	_INTF0bits,6                  	00001d 7dda		
jmp	0x2f                		; 	JMP	END_OF_INTERRUPT               	00001e a02f		
;	.line	40; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\1_软件控制采样\XC8M6600_MAIN.C	INTF0 = 0xbf;
mov	a, @0xbf            		; 	MOV	A,@0xbf                        	00001f c0bf		
mov	0x1da, a            		; 	MOV	_INTF0,A                       	000020 03da		
;	.line	41; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\1_软件控制采样\XC8M6600_MAIN.C	PORT7_1 = !PORT7_1;
clr	0x4                 		; 	CLR	r0x1001                        	000021 0604		
jbtc	0x18c, 0x1         		; 	JBTC	_PORT7bits,1                  	000022 638c		
inc	0x4                 		; 	INC	r0x1001                        	000023 2a04		
mov	a, 0x4              		; 	MOV	A,r0x1001                      	000024 2004		
mov	a, @0               		; 	MOV	A,@0x00                        	000025 c000		
jbtc	0x183, 0x2         		; 	JBTC	STATUS,2                      	000026 6583		
mov	a, @0x1             		; 	MOV	A,@0x01                        	000027 c001		
mov	0x4, a              		; 	MOV	r0x1001,A                      	000028 0204		
mov	0x5, a              		; 	MOV	r0x1002,A                      	000029 0205		
rca	0x4                 		; 	RCA	r0x1001                        	00002a 3004		
jbts	0x183, 0           		; 	JBTS	STATUS,0                      	00002b 7183		
btc	0x18c, 0x1          		; 	BTC	_PORT7bits,1                   	00002c 438c		
jbtc	0x183, 0           		; 	JBTC	STATUS,0                      	00002d 6183		
bts	0x18c, 0x1          		; 	BTS	_PORT7bits,1                   	00002e 538c		
;	.line	43; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\1_软件控制采样\XC8M6600_MAIN.C	}
reti                    		; 	RETI	                              	00002f 0083		
;	.line	92; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\1_软件控制采样\XC8M6600_MAIN.C	file_clrRam();			//清RAM
call	0xc8               		; 	CALL	_file_clrRam                  	0000bd 80c8		
;	.line	93; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\1_软件控制采样\XC8M6600_MAIN.C	file_init();			//io寄存器初始化
call	0x87               		; 	CALL	_file_init                    	0000be 8087		
;	.line	94; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\1_软件控制采样\XC8M6600_MAIN.C	file_adcSet();			//ADC初始化
call	0xa8               		; 	CALL	_file_adcSet                  	0000bf 80a8		
;	.line	95; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\1_软件控制采样\XC8M6600_MAIN.C	EI();					//打开总中断
ei                      		; 	ei	                                	0000c0 0080		
;	.line	98; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\1_软件控制采样\XC8M6600_MAIN.C	CWDT();	
cwdt                    		; 	CWDT	                              	0000c1 0004		
;	.line	99; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\1_软件控制采样\XC8M6600_MAIN.C	if(bit_time_1ms)
jbts	0xf, 0x2           		; 	JBTS	_flag_mode,2                  	0000c2 740f		
jmp	0xc1                		; 	JMP	_00128_DS_                     	0000c3 a0c1		
;	.line	101; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\1_软件控制采样\XC8M6600_MAIN.C	bit_time_1ms = 0;
btc	0xf, 0x2            		; 	BTC	_flag_mode,2                   	0000c4 440f		
;	.line	102; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\1_软件控制采样\XC8M6600_MAIN.C	file_adc_start();
call	0x30               		; 	CALL	_file_adc_start               	0000c5 8030		
jmp	0xc1                		; 	JMP	_00128_DS_                     	0000c6 a0c1		
;	.line	105; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\1_软件控制采样\XC8M6600_MAIN.C	}
ret                     		; 	RET	                               	0000c7 0082		
;	.line	58; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\1_软件控制采样\XC8M6600_MAIN.C	DI();
di                      		; 	di	                                	000087 0081		
;	.line	59; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\1_软件控制采样\XC8M6600_MAIN.C	WDTCON = 0;				//close WDT
clr	0x1af               		; 	CLR	_WDTCON                        	000088 07af		
;	.line	60; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\1_软件控制采样\XC8M6600_MAIN.C	MTP_POWER = 1;
bts	0x186, 0x5          		; 	BTS	_TBRDHbits,5                   	000089 5b86		
;	.line	61; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\1_软件控制采样\XC8M6600_MAIN.C	VDD_POWER = 1;
bts	0x186, 0x4          		; 	BTS	_TBRDHbits,4                   	00008a 5986		
;	.line	62; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\1_软件控制采样\XC8M6600_MAIN.C	TC0C = 0x6;				//(256-TC0C) * 1/Fcpu * TC0分频
mov	a, @0x6             		; 	MOV	A,@0x06                        	00008b c006		
mov	0x1c1, a            		; 	MOV	_TC0C,A                        	00008c 03c1		
;	.line	63; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\1_软件控制采样\XC8M6600_MAIN.C	TC0CON = 0x8b;			//bit5=0,P62为输出口
mov	a, @0x8b            		; 	MOV	A,@0x8b                        	00008d c08b		
mov	0x1c0, a            		; 	MOV	_TC0CON,A                      	00008e 03c0		
;	.line	65; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\1_软件控制采样\XC8M6600_MAIN.C	PORT5 = 0x00;			//P5口输出低
clr	0x18a               		; 	CLR	_PORT5                         	00008f 078a		
;	.line	66; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\1_软件控制采样\XC8M6600_MAIN.C	PORT6 = 0x00;			//P6
clr	0x18b               		; 	CLR	_PORT6                         	000090 078b		
;	.line	67; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\1_软件控制采样\XC8M6600_MAIN.C	PORT7 = 0x00;			//P7
clr	0x18c               		; 	CLR	_PORT7                         	000091 078c		
;	.line	69; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\1_软件控制采样\XC8M6600_MAIN.C	P5CON = 0x00;			//P5口设为输出 0:out 1:in
clr	0x18d               		; 	CLR	_P5CON                         	000092 078d		
;	.line	70; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\1_软件控制采样\XC8M6600_MAIN.C	P6CON = 0x00;			//P6  
clr	0x18e               		; 	CLR	_P6CON                         	000093 078e		
;	.line	71; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\1_软件控制采样\XC8M6600_MAIN.C	P7CON = 0x00;			//P7
clr	0x18f               		; 	CLR	_P7CON                         	000094 078f		
;	.line	73; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\1_软件控制采样\XC8M6600_MAIN.C	P5PH = 0xff;			//P5上拉 0:enadle 
mov	a, @0xff            		; 	MOV	A,@0xff                        	000095 c0ff		
mov	0x190, a            		; 	MOV	_P5PH,A                        	000096 0390		
;	.line	74; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\1_软件控制采样\XC8M6600_MAIN.C	P6PH = 0xff;			//P6
mov	a, @0xff            		; 	MOV	A,@0xff                        	000097 c0ff		
mov	0x191, a            		; 	MOV	_P6PH,A                        	000098 0391		
;	.line	75; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\1_软件控制采样\XC8M6600_MAIN.C	P7PH = 0xff;			//P7
mov	a, @0xff            		; 	MOV	A,@0xff                        	000099 c0ff		
mov	0x192, a            		; 	MOV	_P7PH,A                        	00009a 0392		
;	.line	77; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\1_软件控制采样\XC8M6600_MAIN.C	P5PD = 0xff;			//P5下拉 0:enadle
mov	a, @0xff            		; 	MOV	A,@0xff                        	00009b c0ff		
mov	0x193, a            		; 	MOV	_P5PD,A                        	00009c 0393		
;	.line	78; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\1_软件控制采样\XC8M6600_MAIN.C	P6PD = 0xff;			//P6
mov	a, @0xff            		; 	MOV	A,@0xff                        	00009d c0ff		
mov	0x194, a            		; 	MOV	_P6PD,A                        	00009e 0394		
;	.line	79; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\1_软件控制采样\XC8M6600_MAIN.C	P7PD = 0xff;			//P7
mov	a, @0xff            		; 	MOV	A,@0xff                        	00009f c0ff		
mov	0x195, a            		; 	MOV	_P7PD,A                        	0000a0 0395		
;	.line	81; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\1_软件控制采样\XC8M6600_MAIN.C	INTE0 = 0x40;			//bit6:ADC
mov	a, @0x40            		; 	MOV	A,@0x40                        	0000a1 c040		
mov	0x1d6, a            		; 	MOV	_INTE0,A                       	0000a2 03d6		
;	.line	82; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\1_软件控制采样\XC8M6600_MAIN.C	INTE1 = 0x01;			//TC0
mov	a, @0x1             		; 	MOV	A,@0x01                        	0000a3 c001		
mov	0x1d7, a            		; 	MOV	_INTE1,A                       	0000a4 03d7		
;	.line	83; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\1_软件控制采样\XC8M6600_MAIN.C	INTF0 = 0;
clr	0x1da               		; 	CLR	_INTF0                         	0000a5 07da		
;	.line	84; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\1_软件控制采样\XC8M6600_MAIN.C	INTF1 = 0;
clr	0x1db               		; 	CLR	_INTF1                         	0000a6 07db		
;	.line	85; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\1_软件控制采样\XC8M6600_MAIN.C	}
ret                     		; 	RET	                               	0000a7 0082		
;	.line	49; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\1_软件控制采样\XC8M6600_MAIN.C	for(RSR = 0x00;RSR < 0xFF;RSR++)	//清零 BANK0 RAM 
clr	0x180               		; 	CLR	_RSR                           	0000c8 0780		
mov	a, @0xff            		; 	MOV	A,@0xff                        	0000c9 c0ff		
sub	a, 0x180            		; 	SUB	A,_RSR                         	0000ca 0980		
jbtc	0x183, 0           		; 	JBTC	STATUS,0                      	0000cb 6183		
jmp	0xd0                		; 	JMP	_00114_DS_                     	0000cc a0d0		
;	.line	50; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\1_软件控制采样\XC8M6600_MAIN.C	{IAR = 0;}
clr	0x1ff               		; 	CLR	_IAR                           	0000cd 07ff		
;	.line	49; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\1_软件控制采样\XC8M6600_MAIN.C	for(RSR = 0x00;RSR < 0xFF;RSR++)	//清零 BANK0 RAM 
inc	0x180               		; 	INC	_RSR                           	0000ce 2b80		
jmp	0xc9                		; 	JMP	_00116_DS_                     	0000cf a0c9		
;	.line	51; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\1_软件控制采样\XC8M6600_MAIN.C	IAR = 0;
clr	0x1ff               		; 	CLR	_IAR                           	0000d0 07ff		
;	.line	52; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\1_软件控制采样\XC8M6600_MAIN.C	}
ret                     		; 	RET	                               	0000d1 0082		
;	.line	124; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\1_软件控制采样\FILE_ADC.C	void file_UART_TXD(unsigned char reg_uartTXD)
mov	0x1e6, a            		; 	MOV	_SSIBUF,A                      	000001 03e6		
;	.line	127; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\1_软件控制采样\FILE_ADC.C	while(!TI);
jbts	0x1e8, 0x5         		; 	JBTS	_SSISR1bits,5                 	000002 7be8		
jmp	0x2                 		; 	JMP	_00137_DS_                     	000003 a002		
;	.line	128; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\1_软件控制采样\FILE_ADC.C	TI = 0;
btc	0x1e8, 0x5          		; 	BTC	_SSISR1bits,5                  	000004 4be8		
;	.line	129; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\1_软件控制采样\FILE_ADC.C	}
ret                     		; 	RET	                               	000005 0082		
;	.line	84; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\1_软件控制采样\FILE_ADC.C	if(!bit_adrun_EN)
jbtc	0xf, 0x1           		; 	JBTC	_flag_mode,1                  	000030 620f		
jmp	0x34                		; 	JMP	_00110_DS_                     	000031 a034		
;	.line	86; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\1_软件控制采样\FILE_ADC.C	ADRUN = 1;			//使能AD转换	
bts	0x1a7, 0x7          		; 	BTS	_ADCON1bits,7                  	000032 5fa7		
;	.line	87; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\1_软件控制采样\FILE_ADC.C	bit_adrun_EN = 1;	//
bts	0xf, 0x1            		; 	BTS	_flag_mode,1                   	000033 520f		
;	.line	89; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\1_软件控制采样\FILE_ADC.C	if(ADRUN)
jbts	0x1a7, 0x7         		; 	JBTS	_ADCON1bits,7                 	000034 7fa7		
jmp	0x46                		; 	JMP	_00116_DS_                     	000035 a046		
;	.line	91; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\1_软件控制采样\FILE_ADC.C	reg_delayT++;		
inc	0xc                 		; 	INC	_reg_delayT                    	000036 2a0c		
jbtc	0x183, 0x2         		; 	JBTC	STATUS,2                      	000037 6583		
inc	0xd                 		; 	INC	(_reg_delayT + 1)              	000038 2a0d		
;	.line	92; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\1_软件控制采样\FILE_ADC.C	if(reg_delayT >= 50)//超时
mov	a, @0               		; 	MOV	A,@0x00                        	000039 c000		
sub	a, 0xd              		; 	SUB	A,(_reg_delayT + 1)            	00003a 080d		
jbts	0x183, 0x2         		; 	JBTS	STATUS,2                      	00003b 7583		
jmp	0x3f                		; 	JMP	_00132_DS_                     	00003c a03f		
mov	a, @0x32            		; 	MOV	A,@0x32                        	00003d c032		
sub	a, 0xc              		; 	SUB	A,_reg_delayT                  	00003e 080c		
jbts	0x183, 0           		; 	JBTS	STATUS,0                      	00003f 7183		
jmp	0x86                		; 	JMP	_00118_DS_                     	000040 a086		
;	.line	94; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\1_软件控制采样\FILE_ADC.C	reg_delayT = 0;					
clr	0xc                 		; 	CLR	_reg_delayT                    	000041 060c		
clr	0xd                 		; 	CLR	(_reg_delayT + 1)              	000042 060d		
;	.line	95; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\1_软件控制采样\FILE_ADC.C	ADEN = 0;
btc	0x1a7, 0x6          		; 	BTC	_ADCON1bits,6                  	000043 4da7		
;	.line	96; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\1_软件控制采样\FILE_ADC.C	ADEN = 1;
bts	0x1a7, 0x6          		; 	BTS	_ADCON1bits,6                  	000044 5da7		
jmp	0x86                		; 	JMP	_00118_DS_                     	000045 a086		
;	.line	102; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\1_软件控制采样\FILE_ADC.C	bit_adrun_EN = 0;
btc	0xf, 0x1            		; 	BTC	_flag_mode,1                   	000046 420f		
;	.line	103; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\1_软件控制采样\FILE_ADC.C	reg_delayT = 0;
clr	0xc                 		; 	CLR	_reg_delayT                    	000047 060c		
clr	0xd                 		; 	CLR	(_reg_delayT + 1)              	000048 060d		
;	.line	104; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\1_软件控制采样\FILE_ADC.C	adcData_buff = ((DACON & 0x0F) << 8) + ADATL;	//存放AD采集结果
mov	a, @0xf             		; 	MOV	A,@0x0f                        	000049 c00f		
and	a, 0x1a5            		; 	AND	A,_DACON                       	00004a 15a5		
mov	0, a                		; 	MOV	r0x100A,A                      	00004b 0200		
mov	a, 0                		; 	MOV	A,r0x100A                      	00004c 2000		
mov	0x3, a              		; 	MOV	r0x100D,A                      	00004d 0203		
mov	0x1, a              		; 	MOV	r0x100B,A                      	00004e 0201		
clr	0x2                 		; 	CLR	r0x100C                        	00004f 0602		
clr	0                   		; 	CLR	r0x100A                        	000050 0600		
mov	a, 0x1a4            		; 	MOV	A,_ADATL                       	000051 21a4		
mov	0x1, a              		; 	MOV	r0x100B,A                      	000052 0201		
clr	0x2                 		; 	CLR	r0x100C                        	000053 0602		
mov	a, 0x1              		; 	MOV	A,r0x100B                      	000054 2001		
add	a, 0                		; 	ADD	A,r0x100A                      	000055 1c00		
mov	0x6, a              		; 	MOV	_adcData_buff,A                	000056 0206		
mov	a, 0x3              		; 	MOV	A,r0x100D                      	000057 2003		
mov	0x7, a              		; 	MOV	(_adcData_buff + 1),A          	000058 0207		
mov	a, @0               		; 	MOV	A,@0x00                        	000059 c000		
mov	a, @0               		; 	MOV	A,@0x00                        	00005a c000		
jbtc	0x183, 0           		; 	JBTC	STATUS,0                      	00005b 6183		
ija	0x2                 		; 	IJA	r0x100C                        	00005c 3c02		
add	0x7, a              		; 	ADD	(_adcData_buff + 1),A          	00005d 1e07		
;	.line	105; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\1_软件控制采样\FILE_ADC.C	adcData_sum_temp += adcData_buff;	
mov	a, 0x6              		; 	MOV	A,_adcData_buff                	00005e 2006		
add	0x8, a              		; 	ADD	_adcData_sum_temp,A            	00005f 1e08		
mov	a, 0x7              		; 	MOV	A,(_adcData_buff + 1)          	000060 2007		
mov	a, 0x7              		; 	MOV	A,(_adcData_buff + 1)          	000061 2007		
jbtc	0x183, 0           		; 	JBTC	STATUS,0                      	000062 6183		
ija	0x7                 		; 	IJA	(_adcData_buff + 1)            	000063 3c07		
add	0x9, a              		; 	ADD	(_adcData_sum_temp + 1),A      	000064 1e09		
;	.line	106; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\1_软件控制采样\FILE_ADC.C	reg_adCont++;
inc	0xe                 		; 	INC	_reg_adCont                    	000065 2a0e		
;	.line	107; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\1_软件控制采样\FILE_ADC.C	if(reg_adCont >= 8)
mov	a, @0x8             		; 	MOV	A,@0x08                        	000066 c008		
sub	a, 0xe              		; 	SUB	A,_reg_adCont                  	000067 080e		
jbts	0x183, 0           		; 	JBTS	STATUS,0                      	000068 7183		
jmp	0x86                		; 	JMP	_00118_DS_                     	000069 a086		
;	.line	109; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\1_软件控制采样\FILE_ADC.C	reg_adCont = 0;
clr	0xe                 		; 	CLR	_reg_adCont                    	00006a 060e		
;	.line	110; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\1_软件控制采样\FILE_ADC.C	adcData_sum = adcData_sum_temp / 8;
btc	0x183, 0            		; 	BTC	STATUS,0                       	00006b 4183		
rca	0x9                 		; 	RCA	(_adcData_sum_temp + 1)        	00006c 3009		
mov	0xb, a              		; 	MOV	(_adcData_sum + 1),A           	00006d 020b		
rca	0x8                 		; 	RCA	_adcData_sum_temp              	00006e 3008		
mov	0xa, a              		; 	MOV	_adcData_sum,A                 	00006f 020a		
btc	0x183, 0            		; 	BTC	STATUS,0                       	000070 4183		
rcr	0xb                 		; 	RCR	(_adcData_sum + 1)             	000071 320b		
rcr	0xa                 		; 	RCR	_adcData_sum                   	000072 320a		
btc	0x183, 0            		; 	BTC	STATUS,0                       	000073 4183		
rcr	0xb                 		; 	RCR	(_adcData_sum + 1)             	000074 320b		
rcr	0xa                 		; 	RCR	_adcData_sum                   	000075 320a		
;	.line	112; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\1_软件控制采样\FILE_ADC.C	file_UART_TXD(0x22);
mov	a, @0x22            		; 	MOV	A,@0x22                        	000076 c022		
call	0x1                		; 	CALL	_file_UART_TXD                	000077 8001		
;	.line	113; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\1_软件控制采样\FILE_ADC.C	file_UART_TXD(adcData_sum >> 8);//高位
mov	a, 0xb              		; 	MOV	A,(_adcData_sum + 1)           	000078 200b		
mov	0x2, a              		; 	MOV	r0x100C,A                      	000079 0202		
mov	0, a                		; 	MOV	r0x100A,A                      	00007a 0200		
clr	0x1                 		; 	CLR	r0x100B                        	00007b 0601		
mov	a, 0x2              		; 	MOV	A,r0x100C                      	00007c 2002		
call	0x1                		; 	CALL	_file_UART_TXD                	00007d 8001		
;	.line	114; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\1_软件控制采样\FILE_ADC.C	file_UART_TXD(adcData_sum);		//低位
mov	a, 0xa              		; 	MOV	A,_adcData_sum                 	00007e 200a		
mov	0, a                		; 	MOV	r0x100A,A                      	00007f 0200		
mov	a, 0                		; 	MOV	A,r0x100A                      	000080 2000		
call	0x1                		; 	CALL	_file_UART_TXD                	000081 8001		
;	.line	115; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\1_软件控制采样\FILE_ADC.C	file_UART_TXD(0xaa);
mov	a, @0xaa            		; 	MOV	A,@0xaa                        	000082 c0aa		
call	0x1                		; 	CALL	_file_UART_TXD                	000083 8001		
;	.line	117; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\1_软件控制采样\FILE_ADC.C	adcData_sum_temp = 0;
clr	0x8                 		; 	CLR	_adcData_sum_temp              	000084 0608		
clr	0x9                 		; 	CLR	(_adcData_sum_temp + 1)        	000085 0609		
;	.line	120; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\1_软件控制采样\FILE_ADC.C	}
ret                     		; 	RET	                               	000086 0082		
;	.line	18; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\1_软件控制采样\FILE_ADC.C	SSICON0 = 0xa0;
mov	a, @0xa0            		; 	MOV	A,@0xa0                        	0000a8 c0a0		
mov	0x1e3, a            		; 	MOV	_SSICON0,A                     	0000a9 03e3		
;	.line	19; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\1_软件控制采样\FILE_ADC.C	SSICON1 = 0x08;			//
mov	a, @0x8             		; 	MOV	A,@0x08                        	0000aa c008		
mov	0x1e4, a            		; 	MOV	_SSICON1,A                     	0000ab 03e4		
;	.line	20; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\1_软件控制采样\FILE_ADC.C	SSICON0 |= 0x18;
mov	a, @0x18            		; 	MOV	A,@0x18                        	0000ac c018		
or	0x1e3, a             		; 	OR	_SSICON0,A                      	0000ad 13e3		
;	.line	21; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\1_软件控制采样\FILE_ADC.C	TC3CH = 0xe6;			//tc3=26*1/16M*2=3.25us
mov	a, @0xe6            		; 	MOV	A,@0xe6                        	0000ae c0e6		
mov	0x1ca, a            		; 	MOV	_TC3CH,A                       	0000af 03ca		
;	.line	22; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\1_软件控制采样\FILE_ADC.C	TC3CL = 0xe6;			//3.25*32=104us--对应波特率9600
mov	a, @0xe6            		; 	MOV	A,@0xe6                        	0000b0 c0e6		
mov	0x1c9, a            		; 	MOV	_TC3CL,A                       	0000b1 03c9		
;	.line	23; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\1_软件控制采样\FILE_ADC.C	TC3CON = 0xa8;
mov	a, @0xa8            		; 	MOV	A,@0xa8                        	0000b2 c0a8		
mov	0x1c8, a            		; 	MOV	_TC3CON,A                      	0000b3 03c8		
;	.line	64; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\1_软件控制采样\FILE_ADC.C	DACON  = 0xc0;			//bit7:DAC使能	
mov	a, @0xc0            		; 	MOV	A,@0xc0                        	0000b4 c0c0		
mov	0x1a5, a            		; 	MOV	_DACON,A                       	0000b5 03a5		
;	.line	68; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\1_软件控制采样\FILE_ADC.C	VREFCAL = 0x00;			//调整电压1.2V~4.9V	
clr	0x1ac               		; 	CLR	_VREFCAL                       	0000b6 07ac		
;	.line	69; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\1_软件控制采样\FILE_ADC.C	ADCON0 = 0x98;			//bit<7:3>:AD口选择
mov	a, @0x98            		; 	MOV	A,@0x98                        	0000b7 c098		
mov	0x1a6, a            		; 	MOV	_ADCON0,A                      	0000b8 03a6		
;	.line	73; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\1_软件控制采样\FILE_ADC.C	ADCON1  = 0x01;			//bit<2:0>:参考电压-000-VBG(1.25V),001-2V,010-3V	
mov	a, @0x1             		; 	MOV	A,@0x01                        	0000b9 c001		
mov	0x1a7, a            		; 	MOV	_ADCON1,A                      	0000ba 03a7		
;	.line	77; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\1_软件控制采样\FILE_ADC.C	ADEN = 1;				//AD使能
bts	0x1a7, 0x6          		; 	BTS	_ADCON1bits,6                  	0000bb 5da7		
;	.line	78; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\7_XC8M6600_ADC\1_软件控制采样\FILE_ADC.C	}
ret                     		; 	RET	                               	0000bc 0082		
