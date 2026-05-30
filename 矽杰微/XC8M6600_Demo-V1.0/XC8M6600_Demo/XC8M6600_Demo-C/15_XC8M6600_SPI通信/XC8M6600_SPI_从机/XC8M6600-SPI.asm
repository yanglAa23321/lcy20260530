jmp	0x55                		; 	jmp	_main                          	000000 a055		
;	.line	23; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\15_XC8M6600_SPI通信\XC8M6600_SPI_从机\XC8M6600_MAIN.C	__asm__("org 0x08");	//中断入口地址
;	.line	25; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\15_XC8M6600_SPI通信\XC8M6600_SPI_从机\XC8M6600_MAIN.C	if(TC0IF)				//bit0:TC0IF清0
jbts	0x1db, 0           		; 	JBTS	_INTF1bits,0                  	000008 71db		
jmp	0xe                 		; 	JMP	_00106_DS_                     	000009 a00e		
;	.line	27; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\15_XC8M6600_SPI通信\XC8M6600_SPI_从机\XC8M6600_MAIN.C	INTF1 = 0xfe;
mov	a, @0xfe            		; 	MOV	A,@0xfe                        	00000a c0fe		
mov	0x1db, a            		; 	MOV	_INTF1,A                       	00000b 03db		
;	.line	28; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\15_XC8M6600_SPI通信\XC8M6600_SPI_从机\XC8M6600_MAIN.C	TC0C += 6;
mov	a, @0x6             		; 	MOV	A,@0x06                        	00000c c006		
add	0x1c1, a            		; 	ADD	_TC0C,A                        	00000d 1fc1		
;	.line	32; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\15_XC8M6600_SPI通信\XC8M6600_SPI_从机\XC8M6600_MAIN.C	if(RX_SPIIE)			//bit6:RX_SPIIE清0
jbts	0x1d7, 0x6         		; 	JBTS	_INTE1bits,6                  	00000e 7dd7		
jmp	0x2c                		; 	JMP	END_OF_INTERRUPT               	00000f a02c		
;	.line	34; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\15_XC8M6600_SPI通信\XC8M6600_SPI_从机\XC8M6600_MAIN.C	INTF1 = 0xbf;
mov	a, @0xbf            		; 	MOV	A,@0xbf                        	000010 c0bf		
mov	0x1db, a            		; 	MOV	_INTF1,A                       	000011 03db		
;	.line	35; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\15_XC8M6600_SPI通信\XC8M6600_SPI_从机\XC8M6600_MAIN.C	if(SSIBUF == 0xab)//接收判断
mov	a, 0x1e6            		; 	MOV	A,_SSIBUF                      	000012 21e6		
xor	a, @0xab            		; 	XOR	A,@0xab                        	000013 d8ab		
jbts	0x183, 0x2         		; 	JBTS	STATUS,2                      	000014 7583		
jmp	0x1f                		; 	JMP	_00110_DS_                     	000015 a01f		
;	.line	37; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\15_XC8M6600_SPI通信\XC8M6600_SPI_从机\XC8M6600_MAIN.C	count++;	
inc	0                   		; 	INC	_count                         	000016 2a00		
;	.line	38; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\15_XC8M6600_SPI通信\XC8M6600_SPI_从机\XC8M6600_MAIN.C	if(count == 5)
mov	a, 0                		; 	MOV	A,_count                       	000017 2000		
xor	a, @0x5             		; 	XOR	A,@0x05                        	000018 d805		
jbts	0x183, 0x2         		; 	JBTS	STATUS,2                      	000019 7583		
jmp	0x1c                		; 	JMP	_00108_DS_                     	00001a a01c		
;	.line	40; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\15_XC8M6600_SPI通信\XC8M6600_SPI_从机\XC8M6600_MAIN.C	count = 0;
clr	0                   		; 	CLR	_count                         	00001b 0600		
;	.line	42; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\15_XC8M6600_SPI通信\XC8M6600_SPI_从机\XC8M6600_MAIN.C	SSIBUF = count;
mov	a, 0                		; 	MOV	A,_count                       	00001c 2000		
mov	0x1e6, a            		; 	MOV	_SSIBUF,A                      	00001d 03e6		
;	.line	43; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\15_XC8M6600_SPI通信\XC8M6600_SPI_从机\XC8M6600_MAIN.C	RUN_EN = 1;
bts	0x1e4, 0x7          		; 	BTS	_SSICON1bits,7                 	00001e 5fe4		
;	.line	45; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\15_XC8M6600_SPI通信\XC8M6600_SPI_从机\XC8M6600_MAIN.C	PORT7_1 = !PORT7_1;
clr	0x1                 		; 	CLR	r0x1001                        	00001f 0601		
jbtc	0x18c, 0x1         		; 	JBTC	_PORT7bits,1                  	000020 638c		
inc	0x1                 		; 	INC	r0x1001                        	000021 2a01		
mov	a, 0x1              		; 	MOV	A,r0x1001                      	000022 2001		
mov	a, @0               		; 	MOV	A,@0x00                        	000023 c000		
jbtc	0x183, 0x2         		; 	JBTC	STATUS,2                      	000024 6583		
mov	a, @0x1             		; 	MOV	A,@0x01                        	000025 c001		
mov	0x1, a              		; 	MOV	r0x1001,A                      	000026 0201		
rca	0x1                 		; 	RCA	r0x1001                        	000027 3001		
jbts	0x183, 0           		; 	JBTS	STATUS,0                      	000028 7183		
btc	0x18c, 0x1          		; 	BTC	_PORT7bits,1                   	000029 438c		
jbtc	0x183, 0           		; 	JBTC	STATUS,0                      	00002a 6183		
bts	0x18c, 0x1          		; 	BTS	_PORT7bits,1                   	00002b 538c		
;	.line	47; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\15_XC8M6600_SPI通信\XC8M6600_SPI_从机\XC8M6600_MAIN.C	}
reti                    		; 	RETI	                              	00002c 0083		
;	.line	124; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\15_XC8M6600_SPI通信\XC8M6600_SPI_从机\XC8M6600_MAIN.C	file_clrRam();			//清RAM
call	0x4b               		; 	CALL	_file_clrRam                  	000055 804b		
;	.line	125; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\15_XC8M6600_SPI通信\XC8M6600_SPI_从机\XC8M6600_MAIN.C	file_init();			//io寄存器初始化
call	0x2d               		; 	CALL	_file_init                    	000056 802d		
;	.line	126; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\15_XC8M6600_SPI通信\XC8M6600_SPI_从机\XC8M6600_MAIN.C	SPI_Init();
call	0x1                		; 	CALL	_SPI_Init                     	000057 8001		
;	.line	127; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\15_XC8M6600_SPI通信\XC8M6600_SPI_从机\XC8M6600_MAIN.C	EI();					//打开总中断
ei                      		; 	ei	                                	000058 0080		
;	.line	130; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\15_XC8M6600_SPI通信\XC8M6600_SPI_从机\XC8M6600_MAIN.C	CWDT();	
cwdt                    		; 	CWDT	                              	000059 0004		
;	.line	132; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\15_XC8M6600_SPI通信\XC8M6600_SPI_从机\XC8M6600_MAIN.C	NOP();
nop                     		; 	nop	                               	00005a 0000		
;	.line	133; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\15_XC8M6600_SPI通信\XC8M6600_SPI_从机\XC8M6600_MAIN.C	NOP();
nop                     		; 	nop	                               	00005b 0000		
jmp	0x59                		; 	JMP	_00134_DS_                     	00005c a059		
;	.line	135; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\15_XC8M6600_SPI通信\XC8M6600_SPI_从机\XC8M6600_MAIN.C	}
ret                     		; 	RET	                               	00005d 0082		
;	.line	103; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\15_XC8M6600_SPI通信\XC8M6600_SPI_从机\XC8M6600_MAIN.C	SSICON0 = 0xec;  			//bit7:SSIEN-三合一模块使能	
mov	a, @0xec            		; 	MOV	A,@0xec                        	000001 c0ec		
mov	0x1e3, a            		; 	MOV	_SSICON0,A                     	000002 03e3		
;	.line	108; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\15_XC8M6600_SPI通信\XC8M6600_SPI_从机\XC8M6600_MAIN.C	SSICON1 = 0x0C; //模式0	  //bit7:RUN_EN-发送开始	
mov	a, @0xc             		; 	MOV	A,@0x0c                        	000003 c00c		
mov	0x1e4, a            		; 	MOV	_SSICON1,A                     	000004 03e4		
;	.line	118; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\15_XC8M6600_SPI通信\XC8M6600_SPI_从机\XC8M6600_MAIN.C	}
ret                     		; 	RET	                               	000005 0082		
;	.line	62; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\15_XC8M6600_SPI通信\XC8M6600_SPI_从机\XC8M6600_MAIN.C	DI();
di                      		; 	di	                                	00002d 0081		
;	.line	63; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\15_XC8M6600_SPI通信\XC8M6600_SPI_从机\XC8M6600_MAIN.C	WDTCON = 0;				//close WDT
clr	0x1af               		; 	CLR	_WDTCON                        	00002e 07af		
;	.line	64; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\15_XC8M6600_SPI通信\XC8M6600_SPI_从机\XC8M6600_MAIN.C	TC0CON = 0x00;			//bit5=0,P62为输出口
clr	0x1c0               		; 	CLR	_TC0CON                        	00002f 07c0		
;	.line	65; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\15_XC8M6600_SPI通信\XC8M6600_SPI_从机\XC8M6600_MAIN.C	MTP_POWER = 1;
bts	0x186, 0x5          		; 	BTS	_TBRDHbits,5                   	000030 5b86		
;	.line	66; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\15_XC8M6600_SPI通信\XC8M6600_SPI_从机\XC8M6600_MAIN.C	VDD_POWER = 1;
bts	0x186, 0x4          		; 	BTS	_TBRDHbits,4                   	000031 5986		
;	.line	68; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\15_XC8M6600_SPI通信\XC8M6600_SPI_从机\XC8M6600_MAIN.C	PORT5 = 0x00;			//P5口输出低
clr	0x18a               		; 	CLR	_PORT5                         	000032 078a		
;	.line	69; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\15_XC8M6600_SPI通信\XC8M6600_SPI_从机\XC8M6600_MAIN.C	PORT6 = 0x00;			//P6
clr	0x18b               		; 	CLR	_PORT6                         	000033 078b		
;	.line	70; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\15_XC8M6600_SPI通信\XC8M6600_SPI_从机\XC8M6600_MAIN.C	PORT7 = 0x00;			//P7
clr	0x18c               		; 	CLR	_PORT7                         	000034 078c		
;	.line	72; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\15_XC8M6600_SPI通信\XC8M6600_SPI_从机\XC8M6600_MAIN.C	P5CON = 0x00;			//P5口设为输出 0:out 1:in 
clr	0x18d               		; 	CLR	_P5CON                         	000035 078d		
;	.line	73; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\15_XC8M6600_SPI通信\XC8M6600_SPI_从机\XC8M6600_MAIN.C	P6CON = 0x01;			//P6  P60-MOSI
mov	a, @0x1             		; 	MOV	A,@0x01                        	000036 c001		
mov	0x18e, a            		; 	MOV	_P6CON,A                       	000037 038e		
;	.line	74; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\15_XC8M6600_SPI通信\XC8M6600_SPI_从机\XC8M6600_MAIN.C	P7CON = 0x00;			//P7
clr	0x18f               		; 	CLR	_P7CON                         	000038 078f		
;	.line	76; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\15_XC8M6600_SPI通信\XC8M6600_SPI_从机\XC8M6600_MAIN.C	P5PH = 0xff;			//P5上拉 0:enadle 
mov	a, @0xff            		; 	MOV	A,@0xff                        	000039 c0ff		
mov	0x190, a            		; 	MOV	_P5PH,A                        	00003a 0390		
;	.line	77; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\15_XC8M6600_SPI通信\XC8M6600_SPI_从机\XC8M6600_MAIN.C	P6PH = 0xff;			//P6
mov	a, @0xff            		; 	MOV	A,@0xff                        	00003b c0ff		
mov	0x191, a            		; 	MOV	_P6PH,A                        	00003c 0391		
;	.line	78; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\15_XC8M6600_SPI通信\XC8M6600_SPI_从机\XC8M6600_MAIN.C	P7PH = 0xff;			//P7
mov	a, @0xff            		; 	MOV	A,@0xff                        	00003d c0ff		
mov	0x192, a            		; 	MOV	_P7PH,A                        	00003e 0392		
;	.line	80; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\15_XC8M6600_SPI通信\XC8M6600_SPI_从机\XC8M6600_MAIN.C	P5PD = 0xff;			//P5下拉 0:enadle
mov	a, @0xff            		; 	MOV	A,@0xff                        	00003f c0ff		
mov	0x193, a            		; 	MOV	_P5PD,A                        	000040 0393		
;	.line	81; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\15_XC8M6600_SPI通信\XC8M6600_SPI_从机\XC8M6600_MAIN.C	P6PD = 0xff;			//P6
mov	a, @0xff            		; 	MOV	A,@0xff                        	000041 c0ff		
mov	0x194, a            		; 	MOV	_P6PD,A                        	000042 0394		
;	.line	82; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\15_XC8M6600_SPI通信\XC8M6600_SPI_从机\XC8M6600_MAIN.C	P7PD = 0xff;			//P7
mov	a, @0xff            		; 	MOV	A,@0xff                        	000043 c0ff		
mov	0x195, a            		; 	MOV	_P7PD,A                        	000044 0395		
;	.line	84; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\15_XC8M6600_SPI通信\XC8M6600_SPI_从机\XC8M6600_MAIN.C	INTE1 = 0x40;			//bit6:RX_SPIIE
mov	a, @0x40            		; 	MOV	A,@0x40                        	000045 c040		
mov	0x1d7, a            		; 	MOV	_INTE1,A                       	000046 03d7		
;	.line	85; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\15_XC8M6600_SPI通信\XC8M6600_SPI_从机\XC8M6600_MAIN.C	INTE0 = 0x00;			//
clr	0x1d6               		; 	CLR	_INTE0                         	000047 07d6		
;	.line	86; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\15_XC8M6600_SPI通信\XC8M6600_SPI_从机\XC8M6600_MAIN.C	INTF1 = 0;
clr	0x1db               		; 	CLR	_INTF1                         	000048 07db		
;	.line	87; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\15_XC8M6600_SPI通信\XC8M6600_SPI_从机\XC8M6600_MAIN.C	INTF0 = 0;
clr	0x1da               		; 	CLR	_INTF0                         	000049 07da		
;	.line	88; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\15_XC8M6600_SPI通信\XC8M6600_SPI_从机\XC8M6600_MAIN.C	}
ret                     		; 	RET	                               	00004a 0082		
;	.line	53; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\15_XC8M6600_SPI通信\XC8M6600_SPI_从机\XC8M6600_MAIN.C	for(RSR = 0x00;RSR < 0xFF;RSR++)	//清零 BANK0 RAM 
clr	0x180               		; 	CLR	_RSR                           	00004b 0780		
mov	a, @0xff            		; 	MOV	A,@0xff                        	00004c c0ff		
sub	a, 0x180            		; 	SUB	A,_RSR                         	00004d 0980		
jbtc	0x183, 0           		; 	JBTC	STATUS,0                      	00004e 6183		
jmp	0x53                		; 	JMP	_00118_DS_                     	00004f a053		
;	.line	54; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\15_XC8M6600_SPI通信\XC8M6600_SPI_从机\XC8M6600_MAIN.C	{IAR = 0;}
clr	0x1ff               		; 	CLR	_IAR                           	000050 07ff		
;	.line	53; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\15_XC8M6600_SPI通信\XC8M6600_SPI_从机\XC8M6600_MAIN.C	for(RSR = 0x00;RSR < 0xFF;RSR++)	//清零 BANK0 RAM 
inc	0x180               		; 	INC	_RSR                           	000051 2b80		
jmp	0x4c                		; 	JMP	_00120_DS_                     	000052 a04c		
;	.line	55; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\15_XC8M6600_SPI通信\XC8M6600_SPI_从机\XC8M6600_MAIN.C	IAR = 0;
clr	0x1ff               		; 	CLR	_IAR                           	000053 07ff		
;	.line	56; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\15_XC8M6600_SPI通信\XC8M6600_SPI_从机\XC8M6600_MAIN.C	}
ret                     		; 	RET	                               	000054 0082		
