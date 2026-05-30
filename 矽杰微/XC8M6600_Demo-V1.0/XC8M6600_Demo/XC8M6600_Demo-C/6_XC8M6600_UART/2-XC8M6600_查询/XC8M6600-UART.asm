jmp	0x39                		; 	jmp	_main                          	000000 a039		
;	.line	21; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\6_XC8M6600_UART\2-XC8M6600_查询\XC8M6600_MAIN.C	__asm__("org 0x08");	//中断入口地址
;	.line	23; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\6_XC8M6600_UART\2-XC8M6600_查询\XC8M6600_MAIN.C	if(TC0IF)				//bit0:TC0IF清0
jbts	0x1db, 0           		; 	JBTS	_INTF1bits,0                  	000008 71db		
jmp	0xe                 		; 	JMP	_00106_DS_                     	000009 a00e		
;	.line	25; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\6_XC8M6600_UART\2-XC8M6600_查询\XC8M6600_MAIN.C	INTF1 = 0xfe;
mov	a, @0xfe            		; 	MOV	A,@0xfe                        	00000a c0fe		
mov	0x1db, a            		; 	MOV	_INTF1,A                       	00000b 03db		
;	.line	26; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\6_XC8M6600_UART\2-XC8M6600_查询\XC8M6600_MAIN.C	TC0C += 6;
mov	a, @0x6             		; 	MOV	A,@0x06                        	00000c c006		
add	0x1c1, a            		; 	ADD	_TC0C,A                        	00000d 1fc1		
;	.line	29; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\6_XC8M6600_UART\2-XC8M6600_查询\XC8M6600_MAIN.C	if(TC3IF)				//bit3:TC3IF清0
jbts	0x1db, 0x3         		; 	JBTS	_INTF1bits,3                  	00000e 77db		
jmp	0x12                		; 	JMP	_00108_DS_                     	00000f a012		
;	.line	31; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\6_XC8M6600_UART\2-XC8M6600_查询\XC8M6600_MAIN.C	INTF1 = 0xf7;
mov	a, @0xf7            		; 	MOV	A,@0xf7                        	000010 c0f7		
mov	0x1db, a            		; 	MOV	_INTF1,A                       	000011 03db		
;	.line	34; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\6_XC8M6600_UART\2-XC8M6600_查询\XC8M6600_MAIN.C	if(TX_IICIE)				//bit5:TXIF清0
jbts	0x1d7, 0x5         		; 	JBTS	_INTE1bits,5                  	000012 7bd7		
jmp	0x16                		; 	JMP	_00110_DS_                     	000013 a016		
;	.line	36; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\6_XC8M6600_UART\2-XC8M6600_查询\XC8M6600_MAIN.C	INTF1 = 0xdf;	
mov	a, @0xdf            		; 	MOV	A,@0xdf                        	000014 c0df		
mov	0x1db, a            		; 	MOV	_INTF1,A                       	000015 03db		
;	.line	39; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\6_XC8M6600_UART\2-XC8M6600_查询\XC8M6600_MAIN.C	if(RX_SPIIE)				//bit6:RXIF清0
jbts	0x1d7, 0x6         		; 	JBTS	_INTE1bits,6                  	000016 7dd7		
jmp	0x1a                		; 	JMP	END_OF_INTERRUPT               	000017 a01a		
;	.line	41; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\6_XC8M6600_UART\2-XC8M6600_查询\XC8M6600_MAIN.C	INTF1 = 0xbf;
mov	a, @0xbf            		; 	MOV	A,@0xbf                        	000018 c0bf		
mov	0x1db, a            		; 	MOV	_INTF1,A                       	000019 03db		
;	.line	43; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\6_XC8M6600_UART\2-XC8M6600_查询\XC8M6600_MAIN.C	}
reti                    		; 	RETI	                              	00001a 0083		
;	.line	91; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\6_XC8M6600_UART\2-XC8M6600_查询\XC8M6600_MAIN.C	file_clrRam();			//清RAM
call	0x59               		; 	CALL	_file_clrRam                  	000039 8059		
;	.line	92; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\6_XC8M6600_UART\2-XC8M6600_查询\XC8M6600_MAIN.C	file_init();			//io寄存器初始化
call	0x1b               		; 	CALL	_file_init                    	00003a 801b		
;	.line	93; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\6_XC8M6600_UART\2-XC8M6600_查询\XC8M6600_MAIN.C	file_UART();			//UART初始化
call	0x4c               		; 	CALL	_file_UART                    	00003b 804c		
;	.line	94; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\6_XC8M6600_UART\2-XC8M6600_查询\XC8M6600_MAIN.C	EI();					//打开总中断
ei                      		; 	ei	                                	00003c 0080		
;	.line	97; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\6_XC8M6600_UART\2-XC8M6600_查询\XC8M6600_MAIN.C	CWDT();	
cwdt                    		; 	CWDT	                              	00003d 0004		
;	.line	100; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\6_XC8M6600_UART\2-XC8M6600_查询\XC8M6600_MAIN.C	SSIBUF = reg_Rxdat;	
mov	a, 0                		; 	MOV	A,_reg_Rxdat                   	00003e 2000		
mov	0x1e6, a            		; 	MOV	_SSIBUF,A                      	00003f 03e6		
;	.line	101; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\6_XC8M6600_UART\2-XC8M6600_查询\XC8M6600_MAIN.C	while(!TI);
jbts	0x1e8, 0x5         		; 	JBTS	_SSISR1bits,5                 	000040 7be8		
jmp	0x40                		; 	JMP	_00129_DS_                     	000041 a040		
;	.line	102; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\6_XC8M6600_UART\2-XC8M6600_查询\XC8M6600_MAIN.C	TI = 0;
btc	0x1e8, 0x5          		; 	BTC	_SSISR1bits,5                  	000042 4be8		
;	.line	105; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\6_XC8M6600_UART\2-XC8M6600_查询\XC8M6600_MAIN.C	while(!RI);
jbts	0x1e8, 0x4         		; 	JBTS	_SSISR1bits,4                 	000043 79e8		
jmp	0x43                		; 	JMP	_00132_DS_                     	000044 a043		
;	.line	106; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\6_XC8M6600_UART\2-XC8M6600_查询\XC8M6600_MAIN.C	RI = 0;
btc	0x1e8, 0x4          		; 	BTC	_SSISR1bits,4                  	000045 49e8		
;	.line	107; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\6_XC8M6600_UART\2-XC8M6600_查询\XC8M6600_MAIN.C	reg_Rxdat = SSIBUF;
mov	a, 0x1e6            		; 	MOV	A,_SSIBUF                      	000046 21e6		
mov	0, a                		; 	MOV	_reg_Rxdat,A                   	000047 0200		
;	.line	108; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\6_XC8M6600_UART\2-XC8M6600_查询\XC8M6600_MAIN.C	NOP();
nop                     		; 	nop	                               	000048 0000		
;	.line	109; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\6_XC8M6600_UART\2-XC8M6600_查询\XC8M6600_MAIN.C	NOP();
nop                     		; 	nop	                               	000049 0000		
jmp	0x3d                		; 	JMP	_00136_DS_                     	00004a a03d		
;	.line	111; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\6_XC8M6600_UART\2-XC8M6600_查询\XC8M6600_MAIN.C	}
ret                     		; 	RET	                               	00004b 0082		
;	.line	58; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\6_XC8M6600_UART\2-XC8M6600_查询\XC8M6600_MAIN.C	DI();
di                      		; 	di	                                	00001b 0081		
;	.line	59; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\6_XC8M6600_UART\2-XC8M6600_查询\XC8M6600_MAIN.C	WDTCON = 0;				//close WDT
clr	0x1af               		; 	CLR	_WDTCON                        	00001c 07af		
;	.line	60; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\6_XC8M6600_UART\2-XC8M6600_查询\XC8M6600_MAIN.C	TC0CON = 0x00;			//bit5=0,P62为输出口
clr	0x1c0               		; 	CLR	_TC0CON                        	00001d 07c0		
;	.line	61; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\6_XC8M6600_UART\2-XC8M6600_查询\XC8M6600_MAIN.C	MTP_POWER = 1;
bts	0x186, 0x5          		; 	BTS	_TBRDHbits,5                   	00001e 5b86		
;	.line	62; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\6_XC8M6600_UART\2-XC8M6600_查询\XC8M6600_MAIN.C	VDD_POWER = 1;
bts	0x186, 0x4          		; 	BTS	_TBRDHbits,4                   	00001f 5986		
;	.line	64; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\6_XC8M6600_UART\2-XC8M6600_查询\XC8M6600_MAIN.C	PORT5 = 0x00;			//P5口输出低
clr	0x18a               		; 	CLR	_PORT5                         	000020 078a		
;	.line	65; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\6_XC8M6600_UART\2-XC8M6600_查询\XC8M6600_MAIN.C	PORT6 = 0x00;			//P6
clr	0x18b               		; 	CLR	_PORT6                         	000021 078b		
;	.line	66; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\6_XC8M6600_UART\2-XC8M6600_查询\XC8M6600_MAIN.C	PORT7 = 0x00;			//P7
clr	0x18c               		; 	CLR	_PORT7                         	000022 078c		
;	.line	68; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\6_XC8M6600_UART\2-XC8M6600_查询\XC8M6600_MAIN.C	P5CON = 0x10;			//P5口设为输出 0:out 1:in  
mov	a, @0x10            		; 	MOV	A,@0x10                        	000023 c010		
mov	0x18d, a            		; 	MOV	_P5CON,A                       	000024 038d		
;	.line	69; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\6_XC8M6600_UART\2-XC8M6600_查询\XC8M6600_MAIN.C	P6CON = 0x02;			//P6  61in
mov	a, @0x2             		; 	MOV	A,@0x02                        	000025 c002		
mov	0x18e, a            		; 	MOV	_P6CON,A                       	000026 038e		
;	.line	70; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\6_XC8M6600_UART\2-XC8M6600_查询\XC8M6600_MAIN.C	P7CON = 0x00;			//P7
clr	0x18f               		; 	CLR	_P7CON                         	000027 078f		
;	.line	72; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\6_XC8M6600_UART\2-XC8M6600_查询\XC8M6600_MAIN.C	P5PH = 0xff;			//P5上拉 0:enadle 
mov	a, @0xff            		; 	MOV	A,@0xff                        	000028 c0ff		
mov	0x190, a            		; 	MOV	_P5PH,A                        	000029 0390		
;	.line	73; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\6_XC8M6600_UART\2-XC8M6600_查询\XC8M6600_MAIN.C	P6PH = 0xff;			//P6
mov	a, @0xff            		; 	MOV	A,@0xff                        	00002a c0ff		
mov	0x191, a            		; 	MOV	_P6PH,A                        	00002b 0391		
;	.line	74; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\6_XC8M6600_UART\2-XC8M6600_查询\XC8M6600_MAIN.C	P7PH = 0xff;			//P7
mov	a, @0xff            		; 	MOV	A,@0xff                        	00002c c0ff		
mov	0x192, a            		; 	MOV	_P7PH,A                        	00002d 0392		
;	.line	76; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\6_XC8M6600_UART\2-XC8M6600_查询\XC8M6600_MAIN.C	P5PD = 0xff;			//P5下拉 0:enadle
mov	a, @0xff            		; 	MOV	A,@0xff                        	00002e c0ff		
mov	0x193, a            		; 	MOV	_P5PD,A                        	00002f 0393		
;	.line	77; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\6_XC8M6600_UART\2-XC8M6600_查询\XC8M6600_MAIN.C	P6PD = 0xff;			//P6
mov	a, @0xff            		; 	MOV	A,@0xff                        	000030 c0ff		
mov	0x194, a            		; 	MOV	_P6PD,A                        	000031 0394		
;	.line	78; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\6_XC8M6600_UART\2-XC8M6600_查询\XC8M6600_MAIN.C	P7PD = 0xff;			//P7
mov	a, @0xff            		; 	MOV	A,@0xff                        	000032 c0ff		
mov	0x195, a            		; 	MOV	_P7PD,A                        	000033 0395		
;	.line	80; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\6_XC8M6600_UART\2-XC8M6600_查询\XC8M6600_MAIN.C	INTE1 = 0x00;			//bit6:RX中断，bit5:TX中断，bit3:TC3中断，bit0:TC0中断
clr	0x1d7               		; 	CLR	_INTE1                         	000034 07d7		
;	.line	81; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\6_XC8M6600_UART\2-XC8M6600_查询\XC8M6600_MAIN.C	INTE0 = 0x0;			//
clr	0x1d6               		; 	CLR	_INTE0                         	000035 07d6		
;	.line	82; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\6_XC8M6600_UART\2-XC8M6600_查询\XC8M6600_MAIN.C	INTF1 = 0;
clr	0x1db               		; 	CLR	_INTF1                         	000036 07db		
;	.line	83; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\6_XC8M6600_UART\2-XC8M6600_查询\XC8M6600_MAIN.C	INTF0 = 0;
clr	0x1da               		; 	CLR	_INTF0                         	000037 07da		
;	.line	84; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\6_XC8M6600_UART\2-XC8M6600_查询\XC8M6600_MAIN.C	}
ret                     		; 	RET	                               	000038 0082		
;	.line	49; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\6_XC8M6600_UART\2-XC8M6600_查询\XC8M6600_MAIN.C	for(RSR = 0x00;RSR < 0xFF;RSR++)	//清零 BANK0 RAM 
clr	0x180               		; 	CLR	_RSR                           	000059 0780		
mov	a, @0xff            		; 	MOV	A,@0xff                        	00005a c0ff		
sub	a, 0x180            		; 	SUB	A,_RSR                         	00005b 0980		
jbtc	0x183, 0           		; 	JBTC	STATUS,0                      	00005c 6183		
jmp	0x61                		; 	JMP	_00118_DS_                     	00005d a061		
;	.line	50; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\6_XC8M6600_UART\2-XC8M6600_查询\XC8M6600_MAIN.C	{IAR = 0;}
clr	0x1ff               		; 	CLR	_IAR                           	00005e 07ff		
;	.line	49; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\6_XC8M6600_UART\2-XC8M6600_查询\XC8M6600_MAIN.C	for(RSR = 0x00;RSR < 0xFF;RSR++)	//清零 BANK0 RAM 
inc	0x180               		; 	INC	_RSR                           	00005f 2b80		
jmp	0x5a                		; 	JMP	_00120_DS_                     	000060 a05a		
;	.line	51; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\6_XC8M6600_UART\2-XC8M6600_查询\XC8M6600_MAIN.C	IAR = 0;
clr	0x1ff               		; 	CLR	_IAR                           	000061 07ff		
;	.line	52; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\6_XC8M6600_UART\2-XC8M6600_查询\XC8M6600_MAIN.C	}
ret                     		; 	RET	                               	000062 0082		
;	.line	41; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\6_XC8M6600_UART\2-XC8M6600_查询\FILE_UART.C	void file_UART_TXD(unsigned char reg_uartTXD)
mov	0x1e6, a            		; 	MOV	_SSIBUF,A                      	000001 03e6		
;	.line	44; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\6_XC8M6600_UART\2-XC8M6600_查询\FILE_UART.C	while(!TI);
jbts	0x1e8, 0x5         		; 	JBTS	_SSISR1bits,5                 	000002 7be8		
jmp	0x2                 		; 	JMP	_00109_DS_                     	000003 a002		
;	.line	45; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\6_XC8M6600_UART\2-XC8M6600_查询\FILE_UART.C	TI = 0;
btc	0x1e8, 0x5          		; 	BTC	_SSISR1bits,5                  	000004 4be8		
;	.line	46; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\6_XC8M6600_UART\2-XC8M6600_查询\FILE_UART.C	}
ret                     		; 	RET	                               	000005 0082		
;	.line	13; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\6_XC8M6600_UART\2-XC8M6600_查询\FILE_UART.C	SSICON0 = 0xa0;		//bit7:SSIEN-三合一模块使能	 
mov	a, @0xa0            		; 	MOV	A,@0xa0                        	00004c c0a0		
mov	0x1e3, a            		; 	MOV	_SSICON0,A                     	00004d 03e3		
;	.line	18; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\6_XC8M6600_UART\2-XC8M6600_查询\FILE_UART.C	SSICON1 = 0x0c;		//bit7:RUN-发送开始（UART自动）
mov	a, @0xc             		; 	MOV	A,@0x0c                        	00004e c00c		
mov	0x1e4, a            		; 	MOV	_SSICON1,A                     	00004f 03e4		
;	.line	30; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\6_XC8M6600_UART\2-XC8M6600_查询\FILE_UART.C	SSICON0 |= 0x18;	//bit<4:3>时钟源:11-TC3
mov	a, @0x18            		; 	MOV	A,@0x18                        	000050 c018		
or	0x1e3, a             		; 	OR	_SSICON0,A                      	000051 13e3		
;	.line	31; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\6_XC8M6600_UART\2-XC8M6600_查询\FILE_UART.C	TC3CH = 0xe6;		//8bit:tc3=(256-230)*1/16M*2=3.25us
mov	a, @0xe6            		; 	MOV	A,@0xe6                        	000052 c0e6		
mov	0x1ca, a            		; 	MOV	_TC3CH,A                       	000053 03ca		
;	.line	32; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\6_XC8M6600_UART\2-XC8M6600_查询\FILE_UART.C	TC3CL = 0xe6;		//3.25*32=104us--对应波特率9600
mov	a, @0xe6            		; 	MOV	A,@0xe6                        	000054 c0e6		
mov	0x1c9, a            		; 	MOV	_TC3CL,A                       	000055 03c9		
;	.line	33; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\6_XC8M6600_UART\2-XC8M6600_查询\FILE_UART.C	TC3CON = 0xa8;		//bit7:1:enable  bit6:0:Fosc 1:ILRC
mov	a, @0xa8            		; 	MOV	A,@0xa8                        	000056 c0a8		
mov	0x1c8, a            		; 	MOV	_TC3CON,A                      	000057 03c8		
;	.line	36; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\6_XC8M6600_UART\2-XC8M6600_查询\FILE_UART.C	}
ret                     		; 	RET	                               	000058 0082		
