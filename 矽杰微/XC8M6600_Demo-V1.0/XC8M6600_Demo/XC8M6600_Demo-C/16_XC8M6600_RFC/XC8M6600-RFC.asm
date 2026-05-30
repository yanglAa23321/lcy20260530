jmp	0x65                		; 	jmp	_main                          	000000 a065		
;	.line	21; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\16_XC8M6600_RFC\XC8M6600_MAIN.C	__asm__("org 0x08");	//中断入口地址
;	.line	23; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\16_XC8M6600_RFC\XC8M6600_MAIN.C	if(TC0IF)				//bit0:TC0IF清0
jbts	0x1db, 0           		; 	JBTS	_INTF1bits,0                  	000008 71db		
jmp	0xc                 		; 	JMP	_00106_DS_                     	000009 a00c		
;	.line	25; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\16_XC8M6600_RFC\XC8M6600_MAIN.C	INTF1 = 0xfe;
mov	a, @0xfe            		; 	MOV	A,@0xfe                        	00000a c0fe		
mov	0x1db, a            		; 	MOV	_INTF1,A                       	00000b 03db		
;	.line	30; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\16_XC8M6600_RFC\XC8M6600_MAIN.C	if(CMPIF)				//bit5:CMPIF清0
jbts	0x1da, 0x5         		; 	JBTS	_INTF0bits,5                  	00000c 7bda		
jmp	0x1a                		; 	JMP	END_OF_INTERRUPT               	00000d a01a		
;	.line	32; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\16_XC8M6600_RFC\XC8M6600_MAIN.C	INTF0 = 0xdf;
mov	a, @0xdf            		; 	MOV	A,@0xdf                        	00000e c0df		
mov	0x1da, a            		; 	MOV	_INTF0,A                       	00000f 03da		
;	.line	34; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\16_XC8M6600_RFC\XC8M6600_MAIN.C	if(CMPOUT == 0)		//是否停止计数	
jbtc	0x1ea, 0x6         		; 	JBTC	_CMPCON0bits,6                	000010 6dea		
jmp	0x1a                		; 	JMP	END_OF_INTERRUPT               	000011 a01a		
;	.line	36; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\16_XC8M6600_RFC\XC8M6600_MAIN.C	reg_CMP_H = TC0C;
mov	a, 0x1c1            		; 	MOV	A,_TC0C                        	000012 21c1		
mov	0x8, a              		; 	MOV	_reg_CMP_H,A                   	000013 0208		
;	.line	37; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\16_XC8M6600_RFC\XC8M6600_MAIN.C	reg_CMP_L = TPRE;		//取值
mov	a, 0x1ad            		; 	MOV	A,_TPRE                        	000014 21ad		
mov	0x7, a              		; 	MOV	_reg_CMP_L,A                   	000015 0207		
;	.line	39; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\16_XC8M6600_RFC\XC8M6600_MAIN.C	TC0PTEN = 0;			//关分频清除计数
btc	0x1c0, 0x3          		; 	BTC	_TC0CONbits,3                  	000016 47c0		
;	.line	40; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\16_XC8M6600_RFC\XC8M6600_MAIN.C	TC0PTEN = 1;
bts	0x1c0, 0x3          		; 	BTS	_TC0CONbits,3                  	000017 57c0		
;	.line	41; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\16_XC8M6600_RFC\XC8M6600_MAIN.C	TC0C = 0;				//退出清零
clr	0x1c1               		; 	CLR	_TC0C                          	000018 07c1		
;	.line	42; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\16_XC8M6600_RFC\XC8M6600_MAIN.C	bit_cmp = 1;
bts	0x5, 0              		; 	BTS	_flag_mode,0                   	000019 5005		
;	.line	45; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\16_XC8M6600_RFC\XC8M6600_MAIN.C	}
reti                    		; 	RETI	                              	00001a 0083		
;	.line	93; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\16_XC8M6600_RFC\XC8M6600_MAIN.C	file_clrRam();			//清RAM
call	0x7d               		; 	CALL	_file_clrRam                  	000065 807d		
;	.line	94; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\16_XC8M6600_RFC\XC8M6600_MAIN.C	file_init();			//IO寄存器初始化
call	0x1b               		; 	CALL	_file_init                    	000066 801b		
;	.line	95; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\16_XC8M6600_RFC\XC8M6600_MAIN.C	file_CMP();				//CMP初始化
call	0x38               		; 	CALL	_file_CMP                     	000067 8038		
;	.line	96; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\16_XC8M6600_RFC\XC8M6600_MAIN.C	EI();					//打开总中断
ei                      		; 	ei	                                	000068 0080		
;	.line	99; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\16_XC8M6600_RFC\XC8M6600_MAIN.C	CWDT();	
cwdt                    		; 	CWDT	                              	000069 0004		
;	.line	100; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\16_XC8M6600_RFC\XC8M6600_MAIN.C	PORT6_5 = 0;
btc	0x18b, 0x5          		; 	BTC	_PORT6bits,5                   	00006a 4b8b		
;	.line	101; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\16_XC8M6600_RFC\XC8M6600_MAIN.C	if(bit_cmp)
jbts	0x5, 0             		; 	JBTS	_flag_mode,0                  	00006b 7005		
jmp	0x69                		; 	JMP	_00130_DS_                     	00006c a069		
;	.line	103; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\16_XC8M6600_RFC\XC8M6600_MAIN.C	bit_cmp = 0;
btc	0x5, 0              		; 	BTC	_flag_mode,0                   	00006d 4005		
;	.line	104; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\16_XC8M6600_RFC\XC8M6600_MAIN.C	_UART_h_l();	//发送计数值
call	0x91               		; 	CALL	__UART_h_l                    	00006e 8091		
;	.line	105; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\16_XC8M6600_RFC\XC8M6600_MAIN.C	file_discharge();	//放电
call	0x72               		; 	CALL	_file_discharge               	00006f 8072		
jmp	0x69                		; 	JMP	_00130_DS_                     	000070 a069		
;	.line	108; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\16_XC8M6600_RFC\XC8M6600_MAIN.C	}
ret                     		; 	RET	                               	000071 0082		
;	.line	60; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\16_XC8M6600_RFC\XC8M6600_MAIN.C	DI();
di                      		; 	di	                                	00001b 0081		
;	.line	61; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\16_XC8M6600_RFC\XC8M6600_MAIN.C	WDTCON = 0;				//close WDT
clr	0x1af               		; 	CLR	_WDTCON                        	00001c 07af		
;	.line	62; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\16_XC8M6600_RFC\XC8M6600_MAIN.C	TC0CON = 0x0;			//bit5=0,P62为GPIO口
clr	0x1c0               		; 	CLR	_TC0CON                        	00001d 07c0		
;	.line	63; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\16_XC8M6600_RFC\XC8M6600_MAIN.C	MTP_POWER = 1;
bts	0x186, 0x5          		; 	BTS	_TBRDHbits,5                   	00001e 5b86		
;	.line	64; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\16_XC8M6600_RFC\XC8M6600_MAIN.C	VDD_POWER = 1;
bts	0x186, 0x4          		; 	BTS	_TBRDHbits,4                   	00001f 5986		
;	.line	66; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\16_XC8M6600_RFC\XC8M6600_MAIN.C	PORT5 = 0x00;			//P5口输出低
clr	0x18a               		; 	CLR	_PORT5                         	000020 078a		
;	.line	67; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\16_XC8M6600_RFC\XC8M6600_MAIN.C	PORT6 = 0x00;			//P6
clr	0x18b               		; 	CLR	_PORT6                         	000021 078b		
;	.line	68; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\16_XC8M6600_RFC\XC8M6600_MAIN.C	PORT7 = 0x00;			//P7
clr	0x18c               		; 	CLR	_PORT7                         	000022 078c		
;	.line	70; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\16_XC8M6600_RFC\XC8M6600_MAIN.C	P5CON = 0x00;			//P5口设为输出 0:out 1:in 
clr	0x18d               		; 	CLR	_P5CON                         	000023 078d		
;	.line	71; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\16_XC8M6600_RFC\XC8M6600_MAIN.C	P6CON = 0x00;			//P6  
clr	0x18e               		; 	CLR	_P6CON                         	000024 078e		
;	.line	72; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\16_XC8M6600_RFC\XC8M6600_MAIN.C	P7CON = 0x00;			//P7
clr	0x18f               		; 	CLR	_P7CON                         	000025 078f		
;	.line	74; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\16_XC8M6600_RFC\XC8M6600_MAIN.C	P5PH = 0xff;			//P5上拉 0:enadle 
mov	a, @0xff            		; 	MOV	A,@0xff                        	000026 c0ff		
mov	0x190, a            		; 	MOV	_P5PH,A                        	000027 0390		
;	.line	75; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\16_XC8M6600_RFC\XC8M6600_MAIN.C	P6PH = 0xff;			//P6
mov	a, @0xff            		; 	MOV	A,@0xff                        	000028 c0ff		
mov	0x191, a            		; 	MOV	_P6PH,A                        	000029 0391		
;	.line	76; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\16_XC8M6600_RFC\XC8M6600_MAIN.C	P7PH = 0xff;			//P7
mov	a, @0xff            		; 	MOV	A,@0xff                        	00002a c0ff		
mov	0x192, a            		; 	MOV	_P7PH,A                        	00002b 0392		
;	.line	78; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\16_XC8M6600_RFC\XC8M6600_MAIN.C	P5PD = 0xff;			//P5下拉 0:enadle
mov	a, @0xff            		; 	MOV	A,@0xff                        	00002c c0ff		
mov	0x193, a            		; 	MOV	_P5PD,A                        	00002d 0393		
;	.line	79; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\16_XC8M6600_RFC\XC8M6600_MAIN.C	P6PD = 0xff;			//P6
mov	a, @0xff            		; 	MOV	A,@0xff                        	00002e c0ff		
mov	0x194, a            		; 	MOV	_P6PD,A                        	00002f 0394		
;	.line	80; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\16_XC8M6600_RFC\XC8M6600_MAIN.C	P7PD = 0xff;			//P7
mov	a, @0xff            		; 	MOV	A,@0xff                        	000030 c0ff		
mov	0x195, a            		; 	MOV	_P7PD,A                        	000031 0395		
;	.line	82; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\16_XC8M6600_RFC\XC8M6600_MAIN.C	INTE1 = 0x00;			//
clr	0x1d7               		; 	CLR	_INTE1                         	000032 07d7		
;	.line	83; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\16_XC8M6600_RFC\XC8M6600_MAIN.C	INTE0 = 0x20;			//CMP
mov	a, @0x20            		; 	MOV	A,@0x20                        	000033 c020		
mov	0x1d6, a            		; 	MOV	_INTE0,A                       	000034 03d6		
;	.line	84; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\16_XC8M6600_RFC\XC8M6600_MAIN.C	INTF1 = 0;
clr	0x1db               		; 	CLR	_INTF1                         	000035 07db		
;	.line	85; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\16_XC8M6600_RFC\XC8M6600_MAIN.C	INTF0 = 0;
clr	0x1da               		; 	CLR	_INTF0                         	000036 07da		
;	.line	86; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\16_XC8M6600_RFC\XC8M6600_MAIN.C	}
ret                     		; 	RET	                               	000037 0082		
;	.line	51; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\16_XC8M6600_RFC\XC8M6600_MAIN.C	for(RSR = 0x00;RSR < 0xFF;RSR++)	//清零 BANK0 RAM 
clr	0x180               		; 	CLR	_RSR                           	00007d 0780		
mov	a, @0xff            		; 	MOV	A,@0xff                        	00007e c0ff		
sub	a, 0x180            		; 	SUB	A,_RSR                         	00007f 0980		
jbtc	0x183, 0           		; 	JBTC	STATUS,0                      	000080 6183		
jmp	0x85                		; 	JMP	_00116_DS_                     	000081 a085		
;	.line	52; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\16_XC8M6600_RFC\XC8M6600_MAIN.C	{IAR = 0;}
clr	0x1ff               		; 	CLR	_IAR                           	000082 07ff		
;	.line	51; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\16_XC8M6600_RFC\XC8M6600_MAIN.C	for(RSR = 0x00;RSR < 0xFF;RSR++)	//清零 BANK0 RAM 
inc	0x180               		; 	INC	_RSR                           	000083 2b80		
jmp	0x7e                		; 	JMP	_00118_DS_                     	000084 a07e		
;	.line	53; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\16_XC8M6600_RFC\XC8M6600_MAIN.C	IAR = 0;
clr	0x1ff               		; 	CLR	_IAR                           	000085 07ff		
;	.line	54; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\16_XC8M6600_RFC\XC8M6600_MAIN.C	}
ret                     		; 	RET	                               	000086 0082		
;	.line	88; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\16_XC8M6600_RFC\FILE_CMP.C	void DelayMs(unsigned char Time)
mov	0x2, a              		; 	MOV	r0x1004,A                      	000054 0202		
;	.line	91; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\16_XC8M6600_RFC\FILE_CMP.C	for(a=0;a<Time;a++)
clr	0x3                 		; 	CLR	r0x1005                        	000055 0603		
mov	a, 0x2              		; 	MOV	A,r0x1004                      	000056 2002		
sub	a, 0x3              		; 	SUB	A,r0x1005                      	000057 0803		
jbtc	0x183, 0           		; 	JBTC	STATUS,0                      	000058 6183		
jmp	0x64                		; 	JMP	_00138_DS_                     	000059 a064		
;	.line	93; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\16_XC8M6600_RFC\FILE_CMP.C	for(b=0;b<5;b++)
clr	0x4                 		; 	CLR	r0x1006                        	00005a 0604		
;	.line	95; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\16_XC8M6600_RFC\FILE_CMP.C	delayUs(48); //快1%
mov	a, @0x30            		; 	MOV	A,@0x30                        	00005b c030		
call	0x87               		; 	CALL	_delayUs                      	00005c 8087		
;	.line	93; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\16_XC8M6600_RFC\FILE_CMP.C	for(b=0;b<5;b++)
inc	0x4                 		; 	INC	r0x1006                        	00005d 2a04		
mov	a, @0x5             		; 	MOV	A,@0x05                        	00005e c005		
sub	a, 0x4              		; 	SUB	A,r0x1006                      	00005f 0804		
jbts	0x183, 0           		; 	JBTS	STATUS,0                      	000060 7183		
jmp	0x5b                		; 	JMP	_00133_DS_                     	000061 a05b		
;	.line	91; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\16_XC8M6600_RFC\FILE_CMP.C	for(a=0;a<Time;a++)
inc	0x3                 		; 	INC	r0x1005                        	000062 2a03		
jmp	0x56                		; 	JMP	_00136_DS_                     	000063 a056		
;	.line	98; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\16_XC8M6600_RFC\FILE_CMP.C	}
ret                     		; 	RET	                               	000064 0082		
;	.line	79; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\16_XC8M6600_RFC\FILE_CMP.C	void delayUs(unsigned char Time)//delayUs(10)=47us
mov	0, a                		; 	MOV	r0x1002,A                      	000087 0200		
;	.line	82; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\16_XC8M6600_RFC\FILE_CMP.C	for(a=0;a<Time;a++)
clr	0x1                 		; 	CLR	r0x1003                        	000088 0601		
mov	a, 0                		; 	MOV	A,r0x1002                      	000089 2000		
sub	a, 0x1              		; 	SUB	A,r0x1003                      	00008a 0801		
jbtc	0x183, 0           		; 	JBTC	STATUS,0                      	00008b 6183		
jmp	0x90                		; 	JMP	_00126_DS_                     	00008c a090		
;	.line	84; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\16_XC8M6600_RFC\FILE_CMP.C	NOP();
nop                     		; 	nop	                               	00008d 0000		
;	.line	82; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\16_XC8M6600_RFC\FILE_CMP.C	for(a=0;a<Time;a++)
inc	0x1                 		; 	INC	r0x1003                        	00008e 2a01		
jmp	0x89                		; 	JMP	_00124_DS_                     	00008f a089		
;	.line	86; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\16_XC8M6600_RFC\FILE_CMP.C	}
ret                     		; 	RET	                               	000090 0082		
;	.line	71; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\16_XC8M6600_RFC\FILE_CMP.C	void file_UART_TXD(unsigned char reg_uartTXD)
mov	0x1e6, a            		; 	MOV	_SSIBUF,A                      	000001 03e6		
;	.line	74; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\16_XC8M6600_RFC\FILE_CMP.C	while(!TI);
jbts	0x1e8, 0x5         		; 	JBTS	_SSISR1bits,5                 	000002 7be8		
jmp	0x2                 		; 	JMP	_00117_DS_                     	000003 a002		
;	.line	75; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\16_XC8M6600_RFC\FILE_CMP.C	TI = 0;
btc	0x1e8, 0x5          		; 	BTC	_SSISR1bits,5                  	000004 4be8		
;	.line	76; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\16_XC8M6600_RFC\FILE_CMP.C	}
ret                     		; 	RET	                               	000005 0082		
;	.line	62; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\16_XC8M6600_RFC\FILE_CMP.C	file_UART_TXD(0x22);
mov	a, @0x22            		; 	MOV	A,@0x22                        	000091 c022		
call	0x1                		; 	CALL	_file_UART_TXD                	000092 8001		
;	.line	63; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\16_XC8M6600_RFC\FILE_CMP.C	file_UART_TXD(reg_CMP_H);	//高位
mov	a, 0x8              		; 	MOV	A,_reg_CMP_H                   	000093 2008		
call	0x1                		; 	CALL	_file_UART_TXD                	000094 8001		
;	.line	64; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\16_XC8M6600_RFC\FILE_CMP.C	file_UART_TXD(reg_CMP_L);	//低位
mov	a, 0x7              		; 	MOV	A,_reg_CMP_L                   	000095 2007		
call	0x1                		; 	CALL	_file_UART_TXD                	000096 8001		
;	.line	65; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\16_XC8M6600_RFC\FILE_CMP.C	file_UART_TXD(0xaa);
mov	a, @0xaa            		; 	MOV	A,@0xaa                        	000097 c0aa		
call	0x1                		; 	CALL	_file_UART_TXD                	000098 8001		
;	.line	66; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\16_XC8M6600_RFC\FILE_CMP.C	}
ret                     		; 	RET	                               	000099 0082		
;	.line	48; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\16_XC8M6600_RFC\FILE_CMP.C	P5CON = 0x00;
clr	0x18d               		; 	CLR	_P5CON                         	000072 078d		
;	.line	49; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\16_XC8M6600_RFC\FILE_CMP.C	PORT6_5 = 1;
bts	0x18b, 0x5          		; 	BTS	_PORT6bits,5                   	000073 5b8b		
;	.line	50; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\16_XC8M6600_RFC\FILE_CMP.C	PORT5_1 = 0;
btc	0x18a, 0x1          		; 	BTC	_PORT5bits,1                   	000074 438a		
;	.line	51; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\16_XC8M6600_RFC\FILE_CMP.C	DelayMs(3);
mov	a, @0x3             		; 	MOV	A,@0x03                        	000075 c003		
call	0x54               		; 	CALL	_DelayMs                      	000076 8054		
;	.line	52; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\16_XC8M6600_RFC\FILE_CMP.C	P5CON = 0x02;		//P51输入	
mov	a, @0x2             		; 	MOV	A,@0x02                        	000077 c002		
mov	0x18d, a            		; 	MOV	_P5CON,A                       	000078 038d		
;	.line	53; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\16_XC8M6600_RFC\FILE_CMP.C	TC0C = 0X00;
clr	0x1c1               		; 	CLR	_TC0C                          	000079 07c1		
;	.line	54; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\16_XC8M6600_RFC\FILE_CMP.C	TC0PTEN = 0;		//关分频清除计数
btc	0x1c0, 0x3          		; 	BTC	_TC0CONbits,3                  	00007a 47c0		
;	.line	55; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\16_XC8M6600_RFC\FILE_CMP.C	TC0PTEN = 1;
bts	0x1c0, 0x3          		; 	BTS	_TC0CONbits,3                  	00007b 57c0		
;	.line	56; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\16_XC8M6600_RFC\FILE_CMP.C	}
ret                     		; 	RET	                               	00007c 0082		
;	.line	17; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\16_XC8M6600_RFC\FILE_CMP.C	SSICON0 = 0xa0;
mov	a, @0xa0            		; 	MOV	A,@0xa0                        	000038 c0a0		
mov	0x1e3, a            		; 	MOV	_SSICON0,A                     	000039 03e3		
;	.line	18; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\16_XC8M6600_RFC\FILE_CMP.C	SSICON1 = 0x08;			//
mov	a, @0x8             		; 	MOV	A,@0x08                        	00003a c008		
mov	0x1e4, a            		; 	MOV	_SSICON1,A                     	00003b 03e4		
;	.line	19; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\16_XC8M6600_RFC\FILE_CMP.C	SSICON0 |= 0x18;
mov	a, @0x18            		; 	MOV	A,@0x18                        	00003c c018		
or	0x1e3, a             		; 	OR	_SSICON0,A                      	00003d 13e3		
;	.line	20; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\16_XC8M6600_RFC\FILE_CMP.C	TC3CH = 0xf3;			//tc3=26*1/16M*2=3.25us
mov	a, @0xf3            		; 	MOV	A,@0xf3                        	00003e c0f3		
mov	0x1ca, a            		; 	MOV	_TC3CH,A                       	00003f 03ca		
;	.line	21; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\16_XC8M6600_RFC\FILE_CMP.C	TC3CL = 0xf3;			//3.25*32=104us--对应波特率9600
mov	a, @0xf3            		; 	MOV	A,@0xf3                        	000040 c0f3		
mov	0x1c9, a            		; 	MOV	_TC3CL,A                       	000041 03c9		
;	.line	22; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\16_XC8M6600_RFC\FILE_CMP.C	TC3CON = 0xa0;
mov	a, @0xa0            		; 	MOV	A,@0xa0                        	000042 c0a0		
mov	0x1c8, a            		; 	MOV	_TC3CON,A                      	000043 03c8		
;	.line	27; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\16_XC8M6600_RFC\FILE_CMP.C	TC0CON = 0x8f;
mov	a, @0x8f            		; 	MOV	A,@0x8f                        	000044 c08f		
mov	0x1c0, a            		; 	MOV	_TC0CON,A                      	000045 03c0		
;	.line	28; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\16_XC8M6600_RFC\FILE_CMP.C	TC0C = 0;
clr	0x1c1               		; 	CLR	_TC0C                          	000046 07c1		
;	.line	29; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\16_XC8M6600_RFC\FILE_CMP.C	PORT5 = 0;
clr	0x18a               		; 	CLR	_PORT5                         	000047 078a		
;	.line	30; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\16_XC8M6600_RFC\FILE_CMP.C	P5CON = 0x02;		//0:out   1:in
mov	a, @0x2             		; 	MOV	A,@0x02                        	000048 c002		
mov	0x18d, a            		; 	MOV	_P5CON,A                       	000049 038d		
;	.line	31; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\16_XC8M6600_RFC\FILE_CMP.C	P5AE = 0x02;		//模拟口	
mov	a, @0x2             		; 	MOV	A,@0x02                        	00004a c002		
mov	0x1a0, a            		; 	MOV	_P5AE,A                        	00004b 03a0		
;	.line	32; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\16_XC8M6600_RFC\FILE_CMP.C	DACON = 0xa0;		//bit7:DAC使能
mov	a, @0xa0            		; 	MOV	A,@0xa0                        	00004c c0a0		
mov	0x1a5, a            		; 	MOV	_DACON,A                       	00004d 03a5		
;	.line	35; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\16_XC8M6600_RFC\FILE_CMP.C	VREFCAL = 0x00;		//调整电压1.2V~4.9V
clr	0x1ac               		; 	CLR	_VREFCAL                       	00004e 07ac		
;	.line	36; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\16_XC8M6600_RFC\FILE_CMP.C	CMPCON0 = 0x80;		//CMP使能与分压设置
mov	a, @0x80            		; 	MOV	A,@0x80                        	00004f c080		
mov	0x1ea, a            		; 	MOV	_CMPCON0,A                     	000050 03ea		
;	.line	37; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\16_XC8M6600_RFC\FILE_CMP.C	CMPCON1 = 0x06;		//bit7:比较结果取反 0:不取反  1:取反
mov	a, @0x6             		; 	MOV	A,@0x06                        	000051 c006		
mov	0x1eb, a            		; 	MOV	_CMPCON1,A                     	000052 03eb		
;	.line	42; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\16_XC8M6600_RFC\FILE_CMP.C	}
ret                     		; 	RET	                               	000053 0082		
