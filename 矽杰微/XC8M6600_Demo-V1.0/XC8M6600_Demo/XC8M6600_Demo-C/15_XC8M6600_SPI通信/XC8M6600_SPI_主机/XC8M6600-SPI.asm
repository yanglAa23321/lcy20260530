jmp	0x73                		; 	jmp	_main                          	000000 a073		
;	.line	23; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\15_XC8M6600_SPI通信\XC8M6600_SPI_主机\XC8M6600_MAIN.C	__asm__("org 0x08");	//中断入口地址
;	.line	25; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\15_XC8M6600_SPI通信\XC8M6600_SPI_主机\XC8M6600_MAIN.C	if(TC0IF)				//bit0:TC0IF清0
jbts	0x1db, 0           		; 	JBTS	_INTF1bits,0                  	000008 71db		
jmp	0xe                 		; 	JMP	END_OF_INTERRUPT               	000009 a00e		
;	.line	27; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\15_XC8M6600_SPI通信\XC8M6600_SPI_主机\XC8M6600_MAIN.C	INTF1 = 0xfe;
mov	a, @0xfe            		; 	MOV	A,@0xfe                        	00000a c0fe		
mov	0x1db, a            		; 	MOV	_INTF1,A                       	00000b 03db		
;	.line	28; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\15_XC8M6600_SPI通信\XC8M6600_SPI_主机\XC8M6600_MAIN.C	TC0C += 6;
mov	a, @0x6             		; 	MOV	A,@0x06                        	00000c c006		
add	0x1c1, a            		; 	ADD	_TC0C,A                        	00000d 1fc1		
;	.line	30; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\15_XC8M6600_SPI通信\XC8M6600_SPI_主机\XC8M6600_MAIN.C	}
reti                    		; 	RETI	                              	00000e 0083		
;	.line	78; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\15_XC8M6600_SPI通信\XC8M6600_SPI_主机\XC8M6600_MAIN.C	file_clrRam();			//清RAM
call	0x7d               		; 	CALL	_file_clrRam                  	000073 807d		
;	.line	79; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\15_XC8M6600_SPI通信\XC8M6600_SPI_主机\XC8M6600_MAIN.C	file_init();			//io寄存器初始化
call	0x44               		; 	CALL	_file_init                    	000074 8044		
;	.line	80; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\15_XC8M6600_SPI通信\XC8M6600_SPI_主机\XC8M6600_MAIN.C	SPI_Init();
call	0x1                		; 	CALL	_SPI_Init                     	000075 8001		
;	.line	81; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\15_XC8M6600_SPI通信\XC8M6600_SPI_主机\XC8M6600_MAIN.C	EI();					//打开总中断
ei                      		; 	ei	                                	000076 0080		
;	.line	84; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\15_XC8M6600_SPI通信\XC8M6600_SPI_主机\XC8M6600_MAIN.C	CWDT();	
cwdt                    		; 	CWDT	                              	000077 0004		
;	.line	85; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\15_XC8M6600_SPI通信\XC8M6600_SPI_主机\XC8M6600_MAIN.C	Read_DeviceID();
call	0xf                		; 	CALL	_Read_DeviceID                	000078 800f		
;	.line	86; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\15_XC8M6600_SPI通信\XC8M6600_SPI_主机\XC8M6600_MAIN.C	NOP();
nop                     		; 	nop	                               	000079 0000		
;	.line	87; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\15_XC8M6600_SPI通信\XC8M6600_SPI_主机\XC8M6600_MAIN.C	NOP();
nop                     		; 	nop	                               	00007a 0000		
jmp	0x77                		; 	JMP	_00124_DS_                     	00007b a077		
;	.line	89; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\15_XC8M6600_SPI通信\XC8M6600_SPI_主机\XC8M6600_MAIN.C	}
ret                     		; 	RET	                               	00007c 0082		
;	.line	45; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\15_XC8M6600_SPI通信\XC8M6600_SPI_主机\XC8M6600_MAIN.C	DI();
di                      		; 	di	                                	000044 0081		
;	.line	46; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\15_XC8M6600_SPI通信\XC8M6600_SPI_主机\XC8M6600_MAIN.C	WDTCON = 0;				//close WDT
clr	0x1af               		; 	CLR	_WDTCON                        	000045 07af		
;	.line	47; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\15_XC8M6600_SPI通信\XC8M6600_SPI_主机\XC8M6600_MAIN.C	TC0CON = 0x00;			//bit5=0,P62为输出口
clr	0x1c0               		; 	CLR	_TC0CON                        	000046 07c0		
;	.line	48; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\15_XC8M6600_SPI通信\XC8M6600_SPI_主机\XC8M6600_MAIN.C	MTP_POWER = 1;
bts	0x186, 0x5          		; 	BTS	_TBRDHbits,5                   	000047 5b86		
;	.line	49; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\15_XC8M6600_SPI通信\XC8M6600_SPI_主机\XC8M6600_MAIN.C	VDD_POWER = 1;
bts	0x186, 0x4          		; 	BTS	_TBRDHbits,4                   	000048 5986		
;	.line	51; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\15_XC8M6600_SPI通信\XC8M6600_SPI_主机\XC8M6600_MAIN.C	PORT5 = 0x00;			//P5口输出低
clr	0x18a               		; 	CLR	_PORT5                         	000049 078a		
;	.line	52; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\15_XC8M6600_SPI通信\XC8M6600_SPI_主机\XC8M6600_MAIN.C	PORT6 = 0x04;			//P6 P62-CS
mov	a, @0x4             		; 	MOV	A,@0x04                        	00004a c004		
mov	0x18b, a            		; 	MOV	_PORT6,A                       	00004b 038b		
;	.line	53; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\15_XC8M6600_SPI通信\XC8M6600_SPI_主机\XC8M6600_MAIN.C	PORT7 = 0x00;			//P7
clr	0x18c               		; 	CLR	_PORT7                         	00004c 078c		
;	.line	55; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\15_XC8M6600_SPI通信\XC8M6600_SPI_主机\XC8M6600_MAIN.C	P5CON = 0x00;			//P5口设为输出 0:out 1:in 
clr	0x18d               		; 	CLR	_P5CON                         	00004d 078d		
;	.line	56; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\15_XC8M6600_SPI通信\XC8M6600_SPI_主机\XC8M6600_MAIN.C	P6CON = 0x08;			//P6 P63-MISO
mov	a, @0x8             		; 	MOV	A,@0x08                        	00004e c008		
mov	0x18e, a            		; 	MOV	_P6CON,A                       	00004f 038e		
;	.line	57; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\15_XC8M6600_SPI通信\XC8M6600_SPI_主机\XC8M6600_MAIN.C	P7CON = 0x00;			//P7
clr	0x18f               		; 	CLR	_P7CON                         	000050 078f		
;	.line	59; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\15_XC8M6600_SPI通信\XC8M6600_SPI_主机\XC8M6600_MAIN.C	P5PH = 0xff;			//P5上拉 0:enadle 
mov	a, @0xff            		; 	MOV	A,@0xff                        	000051 c0ff		
mov	0x190, a            		; 	MOV	_P5PH,A                        	000052 0390		
;	.line	60; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\15_XC8M6600_SPI通信\XC8M6600_SPI_主机\XC8M6600_MAIN.C	P6PH = 0xff;			//P6
mov	a, @0xff            		; 	MOV	A,@0xff                        	000053 c0ff		
mov	0x191, a            		; 	MOV	_P6PH,A                        	000054 0391		
;	.line	61; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\15_XC8M6600_SPI通信\XC8M6600_SPI_主机\XC8M6600_MAIN.C	P7PH = 0xff;			//P7
mov	a, @0xff            		; 	MOV	A,@0xff                        	000055 c0ff		
mov	0x192, a            		; 	MOV	_P7PH,A                        	000056 0392		
;	.line	63; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\15_XC8M6600_SPI通信\XC8M6600_SPI_主机\XC8M6600_MAIN.C	P5PD = 0xff;			//P5下拉 0:enadle
mov	a, @0xff            		; 	MOV	A,@0xff                        	000057 c0ff		
mov	0x193, a            		; 	MOV	_P5PD,A                        	000058 0393		
;	.line	64; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\15_XC8M6600_SPI通信\XC8M6600_SPI_主机\XC8M6600_MAIN.C	P6PD = 0xff;			//P6
mov	a, @0xff            		; 	MOV	A,@0xff                        	000059 c0ff		
mov	0x194, a            		; 	MOV	_P6PD,A                        	00005a 0394		
;	.line	65; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\15_XC8M6600_SPI通信\XC8M6600_SPI_主机\XC8M6600_MAIN.C	P7PD = 0xff;			//P7
mov	a, @0xff            		; 	MOV	A,@0xff                        	00005b c0ff		
mov	0x195, a            		; 	MOV	_P7PD,A                        	00005c 0395		
;	.line	67; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\15_XC8M6600_SPI通信\XC8M6600_SPI_主机\XC8M6600_MAIN.C	INTE1 = 0x00;			//bit6:RX_SPIIE
clr	0x1d7               		; 	CLR	_INTE1                         	00005d 07d7		
;	.line	68; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\15_XC8M6600_SPI通信\XC8M6600_SPI_主机\XC8M6600_MAIN.C	INTE0 = 0x00;			//
clr	0x1d6               		; 	CLR	_INTE0                         	00005e 07d6		
;	.line	69; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\15_XC8M6600_SPI通信\XC8M6600_SPI_主机\XC8M6600_MAIN.C	INTF1 = 0;
clr	0x1db               		; 	CLR	_INTF1                         	00005f 07db		
;	.line	70; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\15_XC8M6600_SPI通信\XC8M6600_SPI_主机\XC8M6600_MAIN.C	INTF0 = 0;
clr	0x1da               		; 	CLR	_INTF0                         	000060 07da		
;	.line	71; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\15_XC8M6600_SPI通信\XC8M6600_SPI_主机\XC8M6600_MAIN.C	}
ret                     		; 	RET	                               	000061 0082		
;	.line	36; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\15_XC8M6600_SPI通信\XC8M6600_SPI_主机\XC8M6600_MAIN.C	for(RSR = 0x00;RSR < 0xFF;RSR++)	//清零 BANK0 RAM 
clr	0x180               		; 	CLR	_RSR                           	00007d 0780		
mov	a, @0xff            		; 	MOV	A,@0xff                        	00007e c0ff		
sub	a, 0x180            		; 	SUB	A,_RSR                         	00007f 0980		
jbtc	0x183, 0           		; 	JBTC	STATUS,0                      	000080 6183		
jmp	0x85                		; 	JMP	_00112_DS_                     	000081 a085		
;	.line	37; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\15_XC8M6600_SPI通信\XC8M6600_SPI_主机\XC8M6600_MAIN.C	{IAR = 0;}
clr	0x1ff               		; 	CLR	_IAR                           	000082 07ff		
;	.line	36; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\15_XC8M6600_SPI通信\XC8M6600_SPI_主机\XC8M6600_MAIN.C	for(RSR = 0x00;RSR < 0xFF;RSR++)	//清零 BANK0 RAM 
inc	0x180               		; 	INC	_RSR                           	000083 2b80		
jmp	0x7e                		; 	JMP	_00114_DS_                     	000084 a07e		
;	.line	38; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\15_XC8M6600_SPI通信\XC8M6600_SPI_主机\XC8M6600_MAIN.C	IAR = 0;
clr	0x1ff               		; 	CLR	_IAR                           	000085 07ff		
;	.line	39; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\15_XC8M6600_SPI通信\XC8M6600_SPI_主机\XC8M6600_MAIN.C	}
ret                     		; 	RET	                               	000086 0082		
;	.line	94; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\15_XC8M6600_SPI通信\XC8M6600_SPI_主机\FILE_SPI.C	void DelayMs(unsigned char Time)
mov	0x3, a              		; 	MOV	r0x1002,A                      	000062 0203		
;	.line	97; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\15_XC8M6600_SPI通信\XC8M6600_SPI_主机\FILE_SPI.C	for(a=0;a<Time;a++)
clr	0x4                 		; 	CLR	r0x1003                        	000063 0604		
mov	a, 0x3              		; 	MOV	A,r0x1002                      	000064 2003		
sub	a, 0x4              		; 	SUB	A,r0x1003                      	000065 0804		
jbtc	0x183, 0           		; 	JBTC	STATUS,0                      	000066 6183		
jmp	0x72                		; 	JMP	_00147_DS_                     	000067 a072		
;	.line	99; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\15_XC8M6600_SPI通信\XC8M6600_SPI_主机\FILE_SPI.C	for(b=0;b<5;b++)
clr	0x5                 		; 	CLR	r0x1004                        	000068 0605		
;	.line	101; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\15_XC8M6600_SPI通信\XC8M6600_SPI_主机\FILE_SPI.C	delayUs(48); //快1%
mov	a, @0x30            		; 	MOV	A,@0x30                        	000069 c030		
call	0x87               		; 	CALL	_delayUs                      	00006a 8087		
;	.line	99; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\15_XC8M6600_SPI通信\XC8M6600_SPI_主机\FILE_SPI.C	for(b=0;b<5;b++)
inc	0x5                 		; 	INC	r0x1004                        	00006b 2a05		
mov	a, @0x5             		; 	MOV	A,@0x05                        	00006c c005		
sub	a, 0x5              		; 	SUB	A,r0x1004                      	00006d 0805		
jbts	0x183, 0           		; 	JBTS	STATUS,0                      	00006e 7183		
jmp	0x69                		; 	JMP	_00142_DS_                     	00006f a069		
;	.line	97; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\15_XC8M6600_SPI通信\XC8M6600_SPI_主机\FILE_SPI.C	for(a=0;a<Time;a++)
inc	0x4                 		; 	INC	r0x1003                        	000070 2a04		
jmp	0x64                		; 	JMP	_00145_DS_                     	000071 a064		
;	.line	104; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\15_XC8M6600_SPI通信\XC8M6600_SPI_主机\FILE_SPI.C	}
ret                     		; 	RET	                               	000072 0082		
;	.line	85; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\15_XC8M6600_SPI通信\XC8M6600_SPI_主机\FILE_SPI.C	void delayUs(unsigned char Time)//
mov	0x1, a              		; 	MOV	r0x1000,A                      	000087 0201		
;	.line	88; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\15_XC8M6600_SPI通信\XC8M6600_SPI_主机\FILE_SPI.C	for(a=0;a<Time;a++)
clr	0x2                 		; 	CLR	r0x1001                        	000088 0602		
mov	a, 0x1              		; 	MOV	A,r0x1000                      	000089 2001		
sub	a, 0x2              		; 	SUB	A,r0x1001                      	00008a 0802		
jbtc	0x183, 0           		; 	JBTC	STATUS,0                      	00008b 6183		
jmp	0x90                		; 	JMP	_00135_DS_                     	00008c a090		
;	.line	90; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\15_XC8M6600_SPI通信\XC8M6600_SPI_主机\FILE_SPI.C	NOP();
nop                     		; 	nop	                               	00008d 0000		
;	.line	88; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\15_XC8M6600_SPI通信\XC8M6600_SPI_主机\FILE_SPI.C	for(a=0;a<Time;a++)
inc	0x2                 		; 	INC	r0x1001                        	00008e 2a02		
jmp	0x89                		; 	JMP	_00133_DS_                     	00008f a089		
;	.line	92; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\15_XC8M6600_SPI通信\XC8M6600_SPI_主机\FILE_SPI.C	}
ret                     		; 	RET	                               	000090 0082		
;	.line	39; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\15_XC8M6600_SPI通信\XC8M6600_SPI_主机\FILE_SPI.C	PORT6_2= 0;					//CS位拉低
btc	0x18b, 0x2          		; 	BTC	_PORT6bits,2                   	00000f 458b		
;	.line	40; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\15_XC8M6600_SPI通信\XC8M6600_SPI_主机\FILE_SPI.C	SSIBUF = 0xAB;				//发送指令AB
mov	a, @0xab            		; 	MOV	A,@0xab                        	000010 c0ab		
mov	0x1e6, a            		; 	MOV	_SSIBUF,A                      	000011 03e6		
;	.line	41; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\15_XC8M6600_SPI通信\XC8M6600_SPI_主机\FILE_SPI.C	RUN_EN = 1;
bts	0x1e4, 0x7          		; 	BTS	_SSICON1bits,7                 	000012 5fe4		
;	.line	42; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\15_XC8M6600_SPI通信\XC8M6600_SPI_主机\FILE_SPI.C	PORT7_0 = 1;
bts	0x18c, 0            		; 	BTS	_PORT7bits,0                   	000013 518c		
;	.line	44; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\15_XC8M6600_SPI通信\XC8M6600_SPI_主机\FILE_SPI.C	while(RUN_EN);
jbtc	0x1e4, 0x7         		; 	JBTC	_SSICON1bits,7                	000014 6fe4		
jmp	0x14                		; 	JMP	_00109_DS_                     	000015 a014		
;	.line	45; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\15_XC8M6600_SPI通信\XC8M6600_SPI_主机\FILE_SPI.C	PORT7_0 = 0;
btc	0x18c, 0            		; 	BTC	_PORT7bits,0                   	000016 418c		
;	.line	47; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\15_XC8M6600_SPI通信\XC8M6600_SPI_主机\FILE_SPI.C	SSIBUF = 0x00;
clr	0x1e6               		; 	CLR	_SSIBUF                        	000017 07e6		
;	.line	48; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\15_XC8M6600_SPI通信\XC8M6600_SPI_主机\FILE_SPI.C	RUN_EN = 1;
bts	0x1e4, 0x7          		; 	BTS	_SSICON1bits,7                 	000018 5fe4		
;	.line	49; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\15_XC8M6600_SPI通信\XC8M6600_SPI_主机\FILE_SPI.C	PORT7_0 = 1;	
bts	0x18c, 0            		; 	BTS	_PORT7bits,0                   	000019 518c		
;	.line	51; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\15_XC8M6600_SPI通信\XC8M6600_SPI_主机\FILE_SPI.C	while(RUN_EN);
jbtc	0x1e4, 0x7         		; 	JBTC	_SSICON1bits,7                	00001a 6fe4		
jmp	0x1a                		; 	JMP	_00112_DS_                     	00001b a01a		
;	.line	52; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\15_XC8M6600_SPI通信\XC8M6600_SPI_主机\FILE_SPI.C	PORT7_0 = 0;
btc	0x18c, 0            		; 	BTC	_PORT7bits,0                   	00001c 418c		
;	.line	54; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\15_XC8M6600_SPI通信\XC8M6600_SPI_主机\FILE_SPI.C	SSIBUF = 0x00;
clr	0x1e6               		; 	CLR	_SSIBUF                        	00001d 07e6		
;	.line	55; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\15_XC8M6600_SPI通信\XC8M6600_SPI_主机\FILE_SPI.C	RUN_EN = 1;
bts	0x1e4, 0x7          		; 	BTS	_SSICON1bits,7                 	00001e 5fe4		
;	.line	56; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\15_XC8M6600_SPI通信\XC8M6600_SPI_主机\FILE_SPI.C	PORT7_0 = 1;
bts	0x18c, 0            		; 	BTS	_PORT7bits,0                   	00001f 518c		
;	.line	58; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\15_XC8M6600_SPI通信\XC8M6600_SPI_主机\FILE_SPI.C	while(RUN_EN);
jbtc	0x1e4, 0x7         		; 	JBTC	_SSICON1bits,7                	000020 6fe4		
jmp	0x20                		; 	JMP	_00115_DS_                     	000021 a020		
;	.line	59; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\15_XC8M6600_SPI通信\XC8M6600_SPI_主机\FILE_SPI.C	PORT7_0 = 0; 
btc	0x18c, 0            		; 	BTC	_PORT7bits,0                   	000022 418c		
;	.line	61; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\15_XC8M6600_SPI通信\XC8M6600_SPI_主机\FILE_SPI.C	SSIBUF = 0x00;				//发送24byte地址
clr	0x1e6               		; 	CLR	_SSIBUF                        	000023 07e6		
;	.line	62; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\15_XC8M6600_SPI通信\XC8M6600_SPI_主机\FILE_SPI.C	RUN_EN = 1;
bts	0x1e4, 0x7          		; 	BTS	_SSICON1bits,7                 	000024 5fe4		
;	.line	63; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\15_XC8M6600_SPI通信\XC8M6600_SPI_主机\FILE_SPI.C	PORT7_0 = 1;
bts	0x18c, 0            		; 	BTS	_PORT7bits,0                   	000025 518c		
;	.line	65; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\15_XC8M6600_SPI通信\XC8M6600_SPI_主机\FILE_SPI.C	while(RUN_EN);
jbtc	0x1e4, 0x7         		; 	JBTC	_SSICON1bits,7                	000026 6fe4		
jmp	0x26                		; 	JMP	_00118_DS_                     	000027 a026		
;	.line	66; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\15_XC8M6600_SPI通信\XC8M6600_SPI_主机\FILE_SPI.C	PORT7_0 = 0;
btc	0x18c, 0            		; 	BTC	_PORT7bits,0                   	000028 418c		
;	.line	68; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\15_XC8M6600_SPI通信\XC8M6600_SPI_主机\FILE_SPI.C	SSIBUF = 0x00;				//发送空字节
clr	0x1e6               		; 	CLR	_SSIBUF                        	000029 07e6		
;	.line	69; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\15_XC8M6600_SPI通信\XC8M6600_SPI_主机\FILE_SPI.C	RUN_EN = 1;	
bts	0x1e4, 0x7          		; 	BTS	_SSICON1bits,7                 	00002a 5fe4		
;	.line	70; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\15_XC8M6600_SPI通信\XC8M6600_SPI_主机\FILE_SPI.C	PORT7_0 = 1;		
bts	0x18c, 0            		; 	BTS	_PORT7bits,0                   	00002b 518c		
;	.line	72; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\15_XC8M6600_SPI通信\XC8M6600_SPI_主机\FILE_SPI.C	while(RUN_EN);
jbtc	0x1e4, 0x7         		; 	JBTC	_SSICON1bits,7                	00002c 6fe4		
jmp	0x2c                		; 	JMP	_00121_DS_                     	00002d a02c		
;	.line	73; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\15_XC8M6600_SPI通信\XC8M6600_SPI_主机\FILE_SPI.C	PORT7_0 = 0;
btc	0x18c, 0            		; 	BTC	_PORT7bits,0                   	00002e 418c		
;	.line	74; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\15_XC8M6600_SPI通信\XC8M6600_SPI_主机\FILE_SPI.C	PORT6_2 = 1;				//CS位拉高
bts	0x18b, 0x2          		; 	BTS	_PORT6bits,2                   	00002f 558b		
;	.line	75; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\15_XC8M6600_SPI通信\XC8M6600_SPI_主机\FILE_SPI.C	DelayMs(2); 
mov	a, @0x2             		; 	MOV	A,@0x02                        	000030 c002		
call	0x62               		; 	CALL	_DelayMs                      	000031 8062		
;	.line	77; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\15_XC8M6600_SPI通信\XC8M6600_SPI_主机\FILE_SPI.C	if(SSIBUF == 0x4)			//判断从机接收数据
mov	a, 0x1e6            		; 	MOV	A,_SSIBUF                      	000032 21e6		
xor	a, @0x4             		; 	XOR	A,@0x04                        	000033 d804		
jbts	0x183, 0x2         		; 	JBTS	STATUS,2                      	000034 7583		
jmp	0x43                		; 	JMP	_00126_DS_                     	000035 a043		
;	.line	79; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\15_XC8M6600_SPI通信\XC8M6600_SPI_主机\FILE_SPI.C	PORT7_1 = !PORT7_1;
clr	0                   		; 	CLR	r0x1005                        	000036 0600		
jbtc	0x18c, 0x1         		; 	JBTC	_PORT7bits,1                  	000037 638c		
inc	0                   		; 	INC	r0x1005                        	000038 2a00		
mov	a, 0                		; 	MOV	A,r0x1005                      	000039 2000		
mov	a, @0               		; 	MOV	A,@0x00                        	00003a c000		
jbtc	0x183, 0x2         		; 	JBTC	STATUS,2                      	00003b 6583		
mov	a, @0x1             		; 	MOV	A,@0x01                        	00003c c001		
mov	0, a                		; 	MOV	r0x1005,A                      	00003d 0200		
rca	0                   		; 	RCA	r0x1005                        	00003e 3000		
jbts	0x183, 0           		; 	JBTS	STATUS,0                      	00003f 7183		
btc	0x18c, 0x1          		; 	BTC	_PORT7bits,1                   	000040 438c		
jbtc	0x183, 0           		; 	JBTC	STATUS,0                      	000041 6183		
bts	0x18c, 0x1          		; 	BTS	_PORT7bits,1                   	000042 538c		
;	.line	81; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\15_XC8M6600_SPI通信\XC8M6600_SPI_主机\FILE_SPI.C	}
ret                     		; 	RET	                               	000043 0082		
;	.line	17; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\15_XC8M6600_SPI通信\XC8M6600_SPI_主机\FILE_SPI.C	SSICON0 = 0xec;  			//bit7:SSIEN-三合一模块使能	
mov	a, @0xec            		; 	MOV	A,@0xec                        	000001 c0ec		
mov	0x1e3, a            		; 	MOV	_SSICON0,A                     	000002 03e3		
;	.line	22; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\15_XC8M6600_SPI通信\XC8M6600_SPI_主机\FILE_SPI.C	SSICON1 = 0x1C; //模式0	  //bit7:RUN_EN-发送开始	
mov	a, @0x1c            		; 	MOV	A,@0x1c                        	000003 c01c		
mov	0x1e4, a            		; 	MOV	_SSICON1,A                     	000004 03e4		
;	.line	32; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\15_XC8M6600_SPI通信\XC8M6600_SPI_主机\FILE_SPI.C	}
ret                     		; 	RET	                               	000005 0082		
