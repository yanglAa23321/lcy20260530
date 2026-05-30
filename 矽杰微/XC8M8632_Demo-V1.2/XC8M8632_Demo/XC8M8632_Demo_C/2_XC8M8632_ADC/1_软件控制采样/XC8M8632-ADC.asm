jmp	0xbb                		; 	jmp	_main                          	000000 a0bb		
;	.line	26; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\1_软件控制采样\XC8M8632_MAIN.C	__asm__("org 0x08");	//中断入口地址
;	.line	28; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\1_软件控制采样\XC8M8632_MAIN.C	if(TC0IF)				//bit0:TC0IF清0
jbts	0x1db, 0           		; 	JBTS	_INTF1bits,0                  	000008 71db		
jmp	0x1d                		; 	JMP	_00106_DS_                     	000009 a01d		
;	.line	30; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\1_软件控制采样\XC8M8632_MAIN.C	INTF1 = 0xfe;
mov	a, @0xfe            		; 	MOV	A,@0xfe                        	00000a c0fe		
mov	0x1db, a            		; 	MOV	_INTF1,A                       	00000b 03db		
;	.line	31; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\1_软件控制采样\XC8M8632_MAIN.C	TC0C += data_tc0;
mov	a, @0x9c            		; 	MOV	A,@0x9c                        	00000c c09c		
add	0x185, a            		; 	ADD	_TC0C,A                        	00000d 1f85		
;	.line	32; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\1_软件控制采样\XC8M8632_MAIN.C	bit_time_1ms = 1;
bts	0xf, 0x2            		; 	BTS	_flag_mode,2                   	00000e 540f		
;	.line	33; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\1_软件控制采样\XC8M8632_MAIN.C	PORT5_0 = !PORT5_0;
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
;	.line	36; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\1_软件控制采样\XC8M8632_MAIN.C	if(ADIF)				//bit6:ADIF清0
jbts	0x1da, 0x6         		; 	JBTS	_INTF0bits,6                  	00001d 7dda		
jmp	0x2f                		; 	JMP	END_OF_INTERRUPT               	00001e a02f		
;	.line	38; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\1_软件控制采样\XC8M8632_MAIN.C	INTF0 = 0xbf;
mov	a, @0xbf            		; 	MOV	A,@0xbf                        	00001f c0bf		
mov	0x1da, a            		; 	MOV	_INTF0,A                       	000020 03da		
;	.line	39; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\1_软件控制采样\XC8M8632_MAIN.C	PORT5_1 = !PORT5_1;
clr	0x4                 		; 	CLR	r0x1001                        	000021 0604		
jbtc	0x18a, 0x1         		; 	JBTC	_PORT5bits,1                  	000022 638a		
inc	0x4                 		; 	INC	r0x1001                        	000023 2a04		
mov	a, 0x4              		; 	MOV	A,r0x1001                      	000024 2004		
mov	a, @0               		; 	MOV	A,@0x00                        	000025 c000		
jbtc	0x183, 0x2         		; 	JBTC	STATUS,2                      	000026 6583		
mov	a, @0x1             		; 	MOV	A,@0x01                        	000027 c001		
mov	0x4, a              		; 	MOV	r0x1001,A                      	000028 0204		
mov	0x5, a              		; 	MOV	r0x1002,A                      	000029 0205		
rca	0x4                 		; 	RCA	r0x1001                        	00002a 3004		
jbts	0x183, 0           		; 	JBTS	STATUS,0                      	00002b 7183		
btc	0x18a, 0x1          		; 	BTC	_PORT5bits,1                   	00002c 438a		
jbtc	0x183, 0           		; 	JBTC	STATUS,0                      	00002d 6183		
bts	0x18a, 0x1          		; 	BTS	_PORT5bits,1                   	00002e 538a		
;	.line	41; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\1_软件控制采样\XC8M8632_MAIN.C	}
reti                    		; 	RETI	                              	00002f 0083		
;	.line	84; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\1_软件控制采样\XC8M8632_MAIN.C	file_clrRam();			//清RAM
call	0xc6               		; 	CALL	_file_clrRam                  	0000bb 80c6		
;	.line	85; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\1_软件控制采样\XC8M8632_MAIN.C	file_init();			//io寄存器初始化
call	0xa2               		; 	CALL	_file_init                    	0000bc 80a2		
;	.line	86; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\1_软件控制采样\XC8M8632_MAIN.C	file_adcSet();			//ADC初始化
call	0xd0               		; 	CALL	_file_adcSet                  	0000bd 80d0		
;	.line	87; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\1_软件控制采样\XC8M8632_MAIN.C	EI();					//打开总中断
ei                      		; 	ei	                                	0000be 0080		
;	.line	90; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\1_软件控制采样\XC8M8632_MAIN.C	CWDT();	
cwdt                    		; 	CWDT	                              	0000bf 0004		
;	.line	91; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\1_软件控制采样\XC8M8632_MAIN.C	if(bit_time_1ms)
jbts	0xf, 0x2           		; 	JBTS	_flag_mode,2                  	0000c0 740f		
jmp	0xbf                		; 	JMP	_00128_DS_                     	0000c1 a0bf		
;	.line	93; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\1_软件控制采样\XC8M8632_MAIN.C	bit_time_1ms = 0;
btc	0xf, 0x2            		; 	BTC	_flag_mode,2                   	0000c2 440f		
;	.line	94; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\1_软件控制采样\XC8M8632_MAIN.C	file_adc_start();
call	0x30               		; 	CALL	_file_adc_start               	0000c3 8030		
jmp	0xbf                		; 	JMP	_00128_DS_                     	0000c4 a0bf		
;	.line	97; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\1_软件控制采样\XC8M8632_MAIN.C	}
ret                     		; 	RET	                               	0000c5 0082		
;	.line	56; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\1_软件控制采样\XC8M8632_MAIN.C	DI();
di                      		; 	di	                                	0000a2 0081		
;	.line	57; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\1_软件控制采样\XC8M8632_MAIN.C	WDTCON = 0;				//close WDT
clr	0x1af               		; 	CLR	_WDTCON                        	0000a3 07af		
;	.line	58; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\1_软件控制采样\XC8M8632_MAIN.C	TC0C = data_tc0;		//(256-TC0C) * clocks/Fosc * TC0分频
mov	a, @0x9c            		; 	MOV	A,@0x9c                        	0000a4 c09c		
mov	0x185, a            		; 	MOV	_TC0C,A                        	0000a5 0385		
;	.line	59; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\1_软件控制采样\XC8M8632_MAIN.C	TC0CON = 0x89;			//bit5=0,P62为输出口
mov	a, @0x89            		; 	MOV	A,@0x89                        	0000a6 c089		
mov	0x184, a            		; 	MOV	_TC0CON,A                      	0000a7 0384		
;	.line	61; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\1_软件控制采样\XC8M8632_MAIN.C	PORT5 = 0x00;			//P5口输出低
clr	0x18a               		; 	CLR	_PORT5                         	0000a8 078a		
;	.line	62; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\1_软件控制采样\XC8M8632_MAIN.C	PORT6 = 0x00;			//P6
clr	0x18b               		; 	CLR	_PORT6                         	0000a9 078b		
;	.line	64; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\1_软件控制采样\XC8M8632_MAIN.C	P5CON = 0x00;			//P5口设为输出 0:out 1:in
clr	0x18d               		; 	CLR	_P5CON                         	0000aa 078d		
;	.line	65; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\1_软件控制采样\XC8M8632_MAIN.C	P6CON = 0x00;			//P6 
clr	0x18e               		; 	CLR	_P6CON                         	0000ab 078e		
;	.line	67; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\1_软件控制采样\XC8M8632_MAIN.C	P5PH = 0xff;			//P5上拉 0:enadle 
mov	a, @0xff            		; 	MOV	A,@0xff                        	0000ac c0ff		
mov	0x190, a            		; 	MOV	_P5PH,A                        	0000ad 0390		
;	.line	68; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\1_软件控制采样\XC8M8632_MAIN.C	P6PH = 0xff;			//P6
mov	a, @0xff            		; 	MOV	A,@0xff                        	0000ae c0ff		
mov	0x191, a            		; 	MOV	_P6PH,A                        	0000af 0391		
;	.line	70; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\1_软件控制采样\XC8M8632_MAIN.C	P5PD = 0xff;			//P5下拉 0:enadle
mov	a, @0xff            		; 	MOV	A,@0xff                        	0000b0 c0ff		
mov	0x193, a            		; 	MOV	_P5PD,A                        	0000b1 0393		
;	.line	71; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\1_软件控制采样\XC8M8632_MAIN.C	P6PD = 0xff;			//P6
mov	a, @0xff            		; 	MOV	A,@0xff                        	0000b2 c0ff		
mov	0x194, a            		; 	MOV	_P6PD,A                        	0000b3 0394		
;	.line	73; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\1_软件控制采样\XC8M8632_MAIN.C	INTE0 = 0x40;			//bit6:ADC
mov	a, @0x40            		; 	MOV	A,@0x40                        	0000b4 c040		
mov	0x1d6, a            		; 	MOV	_INTE0,A                       	0000b5 03d6		
;	.line	74; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\1_软件控制采样\XC8M8632_MAIN.C	INTE1 = 0x01;			//TC0
mov	a, @0x1             		; 	MOV	A,@0x01                        	0000b6 c001		
mov	0x1d7, a            		; 	MOV	_INTE1,A                       	0000b7 03d7		
;	.line	75; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\1_软件控制采样\XC8M8632_MAIN.C	INTF0 = 0;
clr	0x1da               		; 	CLR	_INTF0                         	0000b8 07da		
;	.line	76; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\1_软件控制采样\XC8M8632_MAIN.C	INTF1 = 0;
clr	0x1db               		; 	CLR	_INTF1                         	0000b9 07db		
;	.line	77; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\1_软件控制采样\XC8M8632_MAIN.C	}
ret                     		; 	RET	                               	0000ba 0082		
;	.line	47; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\1_软件控制采样\XC8M8632_MAIN.C	for(RSR = 0x00;RSR < 0xAF;RSR++)	//清零RAM 
clr	0x180               		; 	CLR	_RSR                           	0000c6 0780		
mov	a, @0xaf            		; 	MOV	A,@0xaf                        	0000c7 c0af		
sub	a, 0x180            		; 	SUB	A,_RSR                         	0000c8 0980		
jbtc	0x183, 0           		; 	JBTC	STATUS,0                      	0000c9 6183		
jmp	0xce                		; 	JMP	_00114_DS_                     	0000ca a0ce		
;	.line	48; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\1_软件控制采样\XC8M8632_MAIN.C	{IAR = 0;}
clr	0x1ff               		; 	CLR	_IAR                           	0000cb 07ff		
;	.line	47; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\1_软件控制采样\XC8M8632_MAIN.C	for(RSR = 0x00;RSR < 0xAF;RSR++)	//清零RAM 
inc	0x180               		; 	INC	_RSR                           	0000cc 2b80		
jmp	0xc7                		; 	JMP	_00116_DS_                     	0000cd a0c7		
;	.line	49; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\1_软件控制采样\XC8M8632_MAIN.C	IAR = 0;
clr	0x1ff               		; 	CLR	_IAR                           	0000ce 07ff		
;	.line	50; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\1_软件控制采样\XC8M8632_MAIN.C	}
ret                     		; 	RET	                               	0000cf 0082		
;	.line	42; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\1_软件控制采样\FILE_ADC.C	if(!bit_adrun_EN)
jbtc	0xf, 0x1           		; 	JBTC	_flag_mode,1                  	000030 620f		
jmp	0x34                		; 	JMP	_00110_DS_                     	000031 a034		
;	.line	44; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\1_软件控制采样\FILE_ADC.C	ADRUN = 1;			//使能AD转换	
bts	0x1a7, 0x7          		; 	BTS	_ADCON1bits,7                  	000032 5fa7		
;	.line	45; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\1_软件控制采样\FILE_ADC.C	bit_adrun_EN = 1;	//
bts	0xf, 0x1            		; 	BTS	_flag_mode,1                   	000033 520f		
;	.line	47; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\1_软件控制采样\FILE_ADC.C	if(ADRUN)
jbts	0x1a7, 0x7         		; 	JBTS	_ADCON1bits,7                 	000034 7fa7		
jmp	0x46                		; 	JMP	_00116_DS_                     	000035 a046		
;	.line	49; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\1_软件控制采样\FILE_ADC.C	reg_delayT++;		
inc	0xc                 		; 	INC	_reg_delayT                    	000036 2a0c		
jbtc	0x183, 0x2         		; 	JBTC	STATUS,2                      	000037 6583		
inc	0xd                 		; 	INC	(_reg_delayT + 1)              	000038 2a0d		
;	.line	50; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\1_软件控制采样\FILE_ADC.C	if(reg_delayT >= 50)//超时
mov	a, @0               		; 	MOV	A,@0x00                        	000039 c000		
sub	a, 0xd              		; 	SUB	A,(_reg_delayT + 1)            	00003a 080d		
jbts	0x183, 0x2         		; 	JBTS	STATUS,2                      	00003b 7583		
jmp	0x3f                		; 	JMP	_00132_DS_                     	00003c a03f		
mov	a, @0x32            		; 	MOV	A,@0x32                        	00003d c032		
sub	a, 0xc              		; 	SUB	A,_reg_delayT                  	00003e 080c		
jbts	0x183, 0           		; 	JBTS	STATUS,0                      	00003f 7183		
jmp	0x86                		; 	JMP	_00118_DS_                     	000040 a086		
;	.line	52; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\1_软件控制采样\FILE_ADC.C	reg_delayT = 0;					
clr	0xc                 		; 	CLR	_reg_delayT                    	000041 060c		
clr	0xd                 		; 	CLR	(_reg_delayT + 1)              	000042 060d		
;	.line	53; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\1_软件控制采样\FILE_ADC.C	ADEN = 0;
btc	0x1a7, 0x6          		; 	BTC	_ADCON1bits,6                  	000043 4da7		
;	.line	54; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\1_软件控制采样\FILE_ADC.C	ADEN = 1;
bts	0x1a7, 0x6          		; 	BTS	_ADCON1bits,6                  	000044 5da7		
jmp	0x86                		; 	JMP	_00118_DS_                     	000045 a086		
;	.line	60; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\1_软件控制采样\FILE_ADC.C	bit_adrun_EN = 0;
btc	0xf, 0x1            		; 	BTC	_flag_mode,1                   	000046 420f		
;	.line	61; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\1_软件控制采样\FILE_ADC.C	reg_delayT = 0;
clr	0xc                 		; 	CLR	_reg_delayT                    	000047 060c		
clr	0xd                 		; 	CLR	(_reg_delayT + 1)              	000048 060d		
;	.line	62; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\1_软件控制采样\FILE_ADC.C	adcData_buff = ((ADCON0 & 0x0F) << 8) + ADATL;	//存放AD采集结果
mov	a, @0xf             		; 	MOV	A,@0x0f                        	000049 c00f		
and	a, 0x1a6            		; 	AND	A,_ADCON0                      	00004a 15a6		
mov	0x3, a              		; 	MOV	r0x100E,A                      	00004b 0203		
mov	0x1, a              		; 	MOV	r0x100C,A                      	00004c 0201		
mov	0, a                		; 	MOV	r0x100B,A                      	00004d 0200		
clr	0x2                 		; 	CLR	r0x100D                        	00004e 0602		
clr	0                   		; 	CLR	r0x100B                        	00004f 0600		
mov	a, 0x1a4            		; 	MOV	A,_ADATL                       	000050 21a4		
mov	0x1, a              		; 	MOV	r0x100C,A                      	000051 0201		
clr	0x2                 		; 	CLR	r0x100D                        	000052 0602		
mov	a, 0x1              		; 	MOV	A,r0x100C                      	000053 2001		
add	a, 0                		; 	ADD	A,r0x100B                      	000054 1c00		
mov	0x6, a              		; 	MOV	_adcData_buff,A                	000055 0206		
mov	a, 0x3              		; 	MOV	A,r0x100E                      	000056 2003		
mov	0x7, a              		; 	MOV	(_adcData_buff + 1),A          	000057 0207		
mov	a, @0               		; 	MOV	A,@0x00                        	000058 c000		
mov	a, @0               		; 	MOV	A,@0x00                        	000059 c000		
jbtc	0x183, 0           		; 	JBTC	STATUS,0                      	00005a 6183		
ija	0x2                 		; 	IJA	r0x100D                        	00005b 3c02		
add	0x7, a              		; 	ADD	(_adcData_buff + 1),A          	00005c 1e07		
;	.line	63; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\1_软件控制采样\FILE_ADC.C	adcData_sum_temp += adcData_buff;	
mov	a, 0x6              		; 	MOV	A,_adcData_buff                	00005d 2006		
add	0x8, a              		; 	ADD	_adcData_sum_temp,A            	00005e 1e08		
mov	a, 0x7              		; 	MOV	A,(_adcData_buff + 1)          	00005f 2007		
mov	a, 0x7              		; 	MOV	A,(_adcData_buff + 1)          	000060 2007		
jbtc	0x183, 0           		; 	JBTC	STATUS,0                      	000061 6183		
ija	0x7                 		; 	IJA	(_adcData_buff + 1)            	000062 3c07		
add	0x9, a              		; 	ADD	(_adcData_sum_temp + 1),A      	000063 1e09		
;	.line	64; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\1_软件控制采样\FILE_ADC.C	reg_adCont++;
inc	0xe                 		; 	INC	_reg_adCont                    	000064 2a0e		
;	.line	65; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\1_软件控制采样\FILE_ADC.C	if(reg_adCont >= 8)
mov	a, @0x8             		; 	MOV	A,@0x08                        	000065 c008		
sub	a, 0xe              		; 	SUB	A,_reg_adCont                  	000066 080e		
jbts	0x183, 0           		; 	JBTS	STATUS,0                      	000067 7183		
jmp	0x86                		; 	JMP	_00118_DS_                     	000068 a086		
;	.line	67; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\1_软件控制采样\FILE_ADC.C	reg_adCont = 0;
clr	0xe                 		; 	CLR	_reg_adCont                    	000069 060e		
;	.line	68; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\1_软件控制采样\FILE_ADC.C	adcData_sum = adcData_sum_temp / 8;
btc	0x183, 0            		; 	BTC	STATUS,0                       	00006a 4183		
rca	0x9                 		; 	RCA	(_adcData_sum_temp + 1)        	00006b 3009		
mov	0xb, a              		; 	MOV	(_adcData_sum + 1),A           	00006c 020b		
rca	0x8                 		; 	RCA	_adcData_sum_temp              	00006d 3008		
mov	0xa, a              		; 	MOV	_adcData_sum,A                 	00006e 020a		
btc	0x183, 0            		; 	BTC	STATUS,0                       	00006f 4183		
rcr	0xb                 		; 	RCR	(_adcData_sum + 1)             	000070 320b		
rcr	0xa                 		; 	RCR	_adcData_sum                   	000071 320a		
btc	0x183, 0            		; 	BTC	STATUS,0                       	000072 4183		
rcr	0xb                 		; 	RCR	(_adcData_sum + 1)             	000073 320b		
rcr	0xa                 		; 	RCR	_adcData_sum                   	000074 320a		
;	.line	70; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\1_软件控制采样\FILE_ADC.C	R_UART_TX_BUF = 0x11;
mov	a, @0x11            		; 	MOV	A,@0x11                        	000075 c011		
mov	0x11, a             		; 	MOV	_R_UART_TX_BUF,A               	000076 0211		
;	.line	71; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\1_软件控制采样\FILE_ADC.C	File_UART_TX();
call	0x87               		; 	CALL	_File_UART_TX                 	000077 8087		
;	.line	72; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\1_软件控制采样\FILE_ADC.C	R_UART_TX_BUF = adcData_sum >> 8;
mov	a, 0xb              		; 	MOV	A,(_adcData_sum + 1)           	000078 200b		
mov	0, a                		; 	MOV	r0x100B,A                      	000079 0200		
clr	0x1                 		; 	CLR	r0x100C                        	00007a 0601		
mov	a, 0                		; 	MOV	A,r0x100B                      	00007b 2000		
mov	0x11, a             		; 	MOV	_R_UART_TX_BUF,A               	00007c 0211		
;	.line	73; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\1_软件控制采样\FILE_ADC.C	File_UART_TX();
call	0x87               		; 	CALL	_File_UART_TX                 	00007d 8087		
;	.line	74; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\1_软件控制采样\FILE_ADC.C	R_UART_TX_BUF = adcData_sum;
mov	a, 0xa              		; 	MOV	A,_adcData_sum                 	00007e 200a		
mov	0x11, a             		; 	MOV	_R_UART_TX_BUF,A               	00007f 0211		
;	.line	75; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\1_软件控制采样\FILE_ADC.C	File_UART_TX();
call	0x87               		; 	CALL	_File_UART_TX                 	000080 8087		
;	.line	76; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\1_软件控制采样\FILE_ADC.C	R_UART_TX_BUF = 0xAA;
mov	a, @0xaa            		; 	MOV	A,@0xaa                        	000081 c0aa		
mov	0x11, a             		; 	MOV	_R_UART_TX_BUF,A               	000082 0211		
;	.line	77; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\1_软件控制采样\FILE_ADC.C	File_UART_TX();		
call	0x87               		; 	CALL	_File_UART_TX                 	000083 8087		
;	.line	79; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\1_软件控制采样\FILE_ADC.C	adcData_sum_temp = 0;
clr	0x8                 		; 	CLR	_adcData_sum_temp              	000084 0608		
clr	0x9                 		; 	CLR	(_adcData_sum_temp + 1)        	000085 0609		
;	.line	82; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\1_软件控制采样\FILE_ADC.C	}
ret                     		; 	RET	                               	000086 0082		
;	.line	31; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\1_软件控制采样\FILE_ADC.C	ADCON0 = 0xe0;			//bit<7:4>:通道:0.254VDD
mov	a, @0xe0            		; 	MOV	A,@0xe0                        	0000d0 c0e0		
mov	0x1a6, a            		; 	MOV	_ADCON0,A                      	0000d1 03a6		
;	.line	32; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\1_软件控制采样\FILE_ADC.C	ADCON1  = 0x01;			//2V
mov	a, @0x1             		; 	MOV	A,@0x01                        	0000d2 c001		
mov	0x1a7, a            		; 	MOV	_ADCON1,A                      	0000d3 03a7		
;	.line	35; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\1_软件控制采样\FILE_ADC.C	ADEN = 1;				//AD使能
bts	0x1a7, 0x6          		; 	BTS	_ADCON1bits,6                  	0000d4 5da7		
;	.line	36; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\1_软件控制采样\FILE_ADC.C	}
ret                     		; 	RET	                               	0000d5 0082		
;	.line	72; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\1_软件控制采样\FILE_UART.C	__endasm;
mov	a, @0x1a            		; 	mov	a,@26                          	000001 c01a		
mov	0x13, a             		; 	mov	_R_UART_TX_DELAY,a             	000002 0213		
jmp	0x4                 		; 	jmp	Delay_26us_1                   	000003 a004		
dj	0x13                 		; 	dj	_R_UART_TX_DELAY                	000004 2e13		
jmp	0x4                 		; 	jmp	Delay_26us_1                   	000005 a004		
ret                     		; 	ret                                	000006 0082		
;	.line	73; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\1_软件控制采样\FILE_UART.C	}
ret                     		; 	RET	                               	000007 0082		
;	.line	54; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\1_软件控制采样\FILE_UART.C	__endasm;
nop                     		; 	nop                                	000087 0000		
btc	0x18e, 0x7          		; 	btc	P6CON,7                        	000088 4f8e		
mov	0x11, a             		; 	mov	_R_UART_TX_BUF,a               	000089 0211		
mov	a, @0x8             		; 	mov	a,@8                           	00008a c008		
mov	0x12, a             		; 	mov	_R_UART_TX_CNT,a               	00008b 0212		
btc	0x18b, 0x7          		; 	btc	PORT6,7                        	00008c 4f8b		
nop                     		; 	nop                                	00008d 0000		
jmp	0x8f                		; 	jmp	$+1                            	00008e a08f		
jmp	0x90                		; 	jmp	$+1                            	00008f a090		
call	0x1                		; 	call	File_Delay_26us               	000090 8001		
rcr	0x11                		; 	rcr	_R_UART_TX_BUF                 	000091 3211		
jbts	0x183, 0           		; 	jbts	STATUS,0                      	000092 7183		
jmp	0x97                		; 	jmp	Send_0                         	000093 a097		
nop                     		; 	nop                                	000094 0000		
bts	0x18b, 0x7          		; 	bts	PORT6,7                        	000095 5f8b		
jmp	0x99                		; 	jmp	Send_Dly                       	000096 a099		
btc	0x18b, 0x7          		; 	btc	PORT6,7                        	000097 4f8b		
jmp	0x99                		; 	jmp	Send_Dly                       	000098 a099		
call	0x1                		; 	call	File_Delay_26us               	000099 8001		
dj	0x12                 		; 	dj	_R_UART_TX_CNT                  	00009a 2e12		
jmp	0x91                		; 	jmp	Uart_TxData                    	00009b a091		
bts	0x18b, 0x7          		; 	bts	PORT6,7                        	00009c 5f8b		
call	0x1                		; 	call	File_Delay_26us               	00009d 8001		
call	0x1                		; 	call	File_Delay_26us               	00009e 8001		
nop                     		; 	nop                                	00009f 0000		
ret                     		; 	ret                                	0000a0 0082		
;	.line	55; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\2_XC8M8632_ADC\1_软件控制采样\FILE_UART.C	}
ret                     		; 	RET	                               	0000a1 0082		
