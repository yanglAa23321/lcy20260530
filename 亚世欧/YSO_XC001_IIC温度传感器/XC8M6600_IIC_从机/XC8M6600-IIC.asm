jmp	0x8e                		; 	jmp	_main                          	000000 a08e		
;	.line	23; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_从机\XC8M6600_MAIN.C	__asm__("org 0x08");	//中断入口地址
;	.line	25; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_从机\XC8M6600_MAIN.C	if(TC0IF)				//bit0:TC0IF清0
jbts	0x1db, 0           		; 	JBTS	_INTF1bits,0                  	000008 71db		
jmp	0x10                		; 	JMP	END_OF_INTERRUPT               	000009 a010		
;	.line	27; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_从机\XC8M6600_MAIN.C	INTF1 = 0xfe;
mov	a, @0xfe            		; 	MOV	A,@0xfe                        	00000a c0fe		
mov	0x1db, a            		; 	MOV	_INTF1,A                       	00000b 03db		
;	.line	28; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_从机\XC8M6600_MAIN.C	TC0C += 0x06;
mov	a, @0x6             		; 	MOV	A,@0x06                        	00000c c006		
add	0x1c1, a            		; 	ADD	_TC0C,A                        	00000d 1fc1		
;	.line	29; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_从机\XC8M6600_MAIN.C	TC0C += 6;
mov	a, @0x6             		; 	MOV	A,@0x06                        	00000e c006		
add	0x1c1, a            		; 	ADD	_TC0C,A                        	00000f 1fc1		
;	.line	31; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_从机\XC8M6600_MAIN.C	}
reti                    		; 	RETI	                              	000010 0083		
;	.line	79; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_从机\XC8M6600_MAIN.C	file_clrRam();			//清RAM
call	0x9c               		; 	CALL	_file_clrRam                  	00008e 809c		
;	.line	80; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_从机\XC8M6600_MAIN.C	file_init();			//io寄存器初始化
call	0x61               		; 	CALL	_file_init                    	00008f 8061		
;	.line	81; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_从机\XC8M6600_MAIN.C	I2C_Init();				//IIC初始化
call	0xb0               		; 	CALL	_I2C_Init                     	000090 80b0		
;	.line	82; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_从机\XC8M6600_MAIN.C	EI();					//打开总中断							 
ei                      		; 	ei	                                	000091 0080		
;	.line	85; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_从机\XC8M6600_MAIN.C	CWDT();
cwdt                    		; 	CWDT	                              	000092 0004		
;	.line	86; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_从机\XC8M6600_MAIN.C	IIC_Slave_writeword(0x12,0x17,0x55);	//数据1 数据2 数据3
mov	a, @0x55            		; 	MOV	A,@0x55                        	000093 c055		
mov	0x25, a             		; 	MOV	STK01,A                        	000094 0225		
mov	a, @0x17            		; 	MOV	A,@0x17                        	000095 c017		
mov	0x26, a             		; 	MOV	STK00,A                        	000096 0226		
mov	a, @0x12            		; 	MOV	A,@0x12                        	000097 c012		
call	0x3a               		; 	CALL	_IIC_Slave_writeword          	000098 803a		
;	.line	87; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_从机\XC8M6600_MAIN.C	IIC_Slave_readword();	//			
call	0x11               		; 	CALL	_IIC_Slave_readword           	000099 8011		
jmp	0x92                		; 	JMP	_00124_DS_                     	00009a a092		
;	.line	89; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_从机\XC8M6600_MAIN.C	}
ret                     		; 	RET	                               	00009b 0082		
;	.line	46; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_从机\XC8M6600_MAIN.C	DI();
di                      		; 	di	                                	000061 0081		
;	.line	47; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_从机\XC8M6600_MAIN.C	WDTCON = 0;				//close WDT
clr	0x1af               		; 	CLR	_WDTCON                        	000062 07af		
;	.line	48; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_从机\XC8M6600_MAIN.C	TC0CON = 0x00;			//bit5=0,P62为输出口
clr	0x1c0               		; 	CLR	_TC0CON                        	000063 07c0		
;	.line	49; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_从机\XC8M6600_MAIN.C	MTP_POWER = 1;
bts	0x186, 0x5          		; 	BTS	_TBRDHbits,5                   	000064 5b86		
;	.line	50; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_从机\XC8M6600_MAIN.C	VDD_POWER = 1;
bts	0x186, 0x4          		; 	BTS	_TBRDHbits,4                   	000065 5986		
;	.line	52; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_从机\XC8M6600_MAIN.C	PORT5 = 0x00;			//P5口输出低
clr	0x18a               		; 	CLR	_PORT5                         	000066 078a		
;	.line	53; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_从机\XC8M6600_MAIN.C	PORT6 = 0x00;			//P6
clr	0x18b               		; 	CLR	_PORT6                         	000067 078b		
;	.line	54; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_从机\XC8M6600_MAIN.C	PORT7 = 0x00;			//P7
clr	0x18c               		; 	CLR	_PORT7                         	000068 078c		
;	.line	56; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_从机\XC8M6600_MAIN.C	P5CON = 0x00;			//P5口设为输出 0:out 1:in 
clr	0x18d               		; 	CLR	_P5CON                         	000069 078d		
;	.line	57; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_从机\XC8M6600_MAIN.C	P6CON = 0x00;			//P6  
clr	0x18e               		; 	CLR	_P6CON                         	00006a 078e		
;	.line	58; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_从机\XC8M6600_MAIN.C	P7CON = 0x00;			//P7
clr	0x18f               		; 	CLR	_P7CON                         	00006b 078f		
;	.line	60; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_从机\XC8M6600_MAIN.C	P5PH = 0xff;			//P5上拉 0:enadle 
mov	a, @0xff            		; 	MOV	A,@0xff                        	00006c c0ff		
mov	0x190, a            		; 	MOV	_P5PH,A                        	00006d 0390		
;	.line	61; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_从机\XC8M6600_MAIN.C	P6PH = 0xff;			//P6
mov	a, @0xff            		; 	MOV	A,@0xff                        	00006e c0ff		
mov	0x191, a            		; 	MOV	_P6PH,A                        	00006f 0391		
;	.line	62; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_从机\XC8M6600_MAIN.C	P7PH = 0xff;			//P7
mov	a, @0xff            		; 	MOV	A,@0xff                        	000070 c0ff		
mov	0x192, a            		; 	MOV	_P7PH,A                        	000071 0392		
;	.line	64; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_从机\XC8M6600_MAIN.C	P5PD = 0xff;			//P5下拉 0:enadle
mov	a, @0xff            		; 	MOV	A,@0xff                        	000072 c0ff		
mov	0x193, a            		; 	MOV	_P5PD,A                        	000073 0393		
;	.line	65; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_从机\XC8M6600_MAIN.C	P6PD = 0xff;			//P6
mov	a, @0xff            		; 	MOV	A,@0xff                        	000074 c0ff		
mov	0x194, a            		; 	MOV	_P6PD,A                        	000075 0394		
;	.line	66; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_从机\XC8M6600_MAIN.C	P7PD = 0xff;			//P7
mov	a, @0xff            		; 	MOV	A,@0xff                        	000076 c0ff		
mov	0x195, a            		; 	MOV	_P7PD,A                        	000077 0395		
;	.line	68; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_从机\XC8M6600_MAIN.C	INTE1 = 0x00;			//bit5:TX_IICIE
clr	0x1d7               		; 	CLR	_INTE1                         	000078 07d7		
;	.line	69; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_从机\XC8M6600_MAIN.C	INTE0 = 0x0;			
clr	0x1d6               		; 	CLR	_INTE0                         	000079 07d6		
;	.line	70; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_从机\XC8M6600_MAIN.C	INTF1 = 0;
clr	0x1db               		; 	CLR	_INTF1                         	00007a 07db		
;	.line	71; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_从机\XC8M6600_MAIN.C	INTF0 = 0;
clr	0x1da               		; 	CLR	_INTF0                         	00007b 07da		
;	.line	72; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_从机\XC8M6600_MAIN.C	}
ret                     		; 	RET	                               	00007c 0082		
;	.line	37; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_从机\XC8M6600_MAIN.C	for(RSR = 0x00;RSR < 0xFF;RSR++)	//清零 BANK0 RAM 
clr	0x180               		; 	CLR	_RSR                           	00009c 0780		
mov	a, @0xff            		; 	MOV	A,@0xff                        	00009d c0ff		
sub	a, 0x180            		; 	SUB	A,_RSR                         	00009e 0980		
jbtc	0x183, 0           		; 	JBTC	STATUS,0                      	00009f 6183		
jmp	0xa4                		; 	JMP	_00112_DS_                     	0000a0 a0a4		
;	.line	38; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_从机\XC8M6600_MAIN.C	{IAR = 0;}
clr	0x1ff               		; 	CLR	_IAR                           	0000a1 07ff		
;	.line	37; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_从机\XC8M6600_MAIN.C	for(RSR = 0x00;RSR < 0xFF;RSR++)	//清零 BANK0 RAM 
inc	0x180               		; 	INC	_RSR                           	0000a2 2b80		
jmp	0x9d                		; 	JMP	_00114_DS_                     	0000a3 a09d		
;	.line	39; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_从机\XC8M6600_MAIN.C	IAR = 0;
clr	0x1ff               		; 	CLR	_IAR                           	0000a4 07ff		
;	.line	40; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_从机\XC8M6600_MAIN.C	}
ret                     		; 	RET	                               	0000a5 0082		
;	.line	120; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_从机\FILE_IIC.C	void DelayMs(unsigned char Time)
mov	0x5, a              		; 	MOV	r0x1006,A                      	00007d 0205		
;	.line	123; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_从机\FILE_IIC.C	for(a=0;a<Time;a++)
clr	0x6                 		; 	CLR	r0x1007                        	00007e 0606		
mov	a, 0x5              		; 	MOV	A,r0x1006                      	00007f 2005		
sub	a, 0x6              		; 	SUB	A,r0x1007                      	000080 0806		
jbtc	0x183, 0           		; 	JBTC	STATUS,0                      	000081 6183		
jmp	0x8d                		; 	JMP	_00156_DS_                     	000082 a08d		
;	.line	125; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_从机\FILE_IIC.C	for(b=0;b<100;b++)
clr	0x7                 		; 	CLR	r0x1008                        	000083 0607		
;	.line	127; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_从机\FILE_IIC.C	delayUs(50); 
mov	a, @0x32            		; 	MOV	A,@0x32                        	000084 c032		
call	0xa6               		; 	CALL	_delayUs                      	000085 80a6		
;	.line	125; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_从机\FILE_IIC.C	for(b=0;b<100;b++)
inc	0x7                 		; 	INC	r0x1008                        	000086 2a07		
mov	a, @0x64            		; 	MOV	A,@0x64                        	000087 c064		
sub	a, 0x7              		; 	SUB	A,r0x1008                      	000088 0807		
jbts	0x183, 0           		; 	JBTS	STATUS,0                      	000089 7183		
jmp	0x84                		; 	JMP	_00151_DS_                     	00008a a084		
;	.line	123; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_从机\FILE_IIC.C	for(a=0;a<Time;a++)
inc	0x6                 		; 	INC	r0x1007                        	00008b 2a06		
jmp	0x7f                		; 	JMP	_00154_DS_                     	00008c a07f		
;	.line	130; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_从机\FILE_IIC.C	}
ret                     		; 	RET	                               	00008d 0082		
;	.line	111; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_从机\FILE_IIC.C	void delayUs(unsigned char Time)
mov	0x3, a              		; 	MOV	r0x1004,A                      	0000a6 0203		
;	.line	114; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_从机\FILE_IIC.C	for(a=0;a<Time;a++)
clr	0x4                 		; 	CLR	r0x1005                        	0000a7 0604		
mov	a, 0x3              		; 	MOV	A,r0x1004                      	0000a8 2003		
sub	a, 0x4              		; 	SUB	A,r0x1005                      	0000a9 0804		
jbtc	0x183, 0           		; 	JBTC	STATUS,0                      	0000aa 6183		
jmp	0xaf                		; 	JMP	_00144_DS_                     	0000ab a0af		
;	.line	116; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_从机\FILE_IIC.C	NOP();
nop                     		; 	nop	                               	0000ac 0000		
;	.line	114; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_从机\FILE_IIC.C	for(a=0;a<Time;a++)
inc	0x4                 		; 	INC	r0x1005                        	0000ad 2a04		
jmp	0xa8                		; 	JMP	_00142_DS_                     	0000ae a0a8		
;	.line	118; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_从机\FILE_IIC.C	}
ret                     		; 	RET	                               	0000af 0082		
;	.line	78; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_从机\FILE_IIC.C	void IIC_Slave_writeword(unsigned char Tx_Dat1,unsigned char Tx_Dat2,unsigned char Tx_Dat3)
mov	0, a                		; 	MOV	r0x1009,A                      	00003a 0200		
mov	a, 0x26             		; 	MOV	A,STK00                        	00003b 2026		
mov	0x1, a              		; 	MOV	r0x100A,A                      	00003c 0201		
mov	a, 0x25             		; 	MOV	A,STK01                        	00003d 2025		
mov	0x2, a              		; 	MOV	r0x100B,A                      	00003e 0202		
;	.line	80; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_从机\FILE_IIC.C	AA = 1;
bts	0x1e4, 0x1          		; 	BTS	_SSICON1bits,1                 	00003f 53e4		
;	.line	81; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_从机\FILE_IIC.C	PORT7_0 = 1;
bts	0x18c, 0            		; 	BTS	_PORT7bits,0                   	000040 518c		
;	.line	82; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_从机\FILE_IIC.C	while(!TREQ);			//ACK 等待读指令后应答
jbts	0x1e8, 0x1         		; 	JBTS	_SSISR1bits,1                 	000041 73e8		
jmp	0x41                		; 	JMP	_00126_DS_                     	000042 a041		
;	.line	83; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_从机\FILE_IIC.C	PORT7_0 = 0;
btc	0x18c, 0            		; 	BTC	_PORT7bits,0                   	000043 418c		
;	.line	84; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_从机\FILE_IIC.C	delayUs(2);				//延时一个主机ACK时间，即一个时钟周期
mov	a, @0x2             		; 	MOV	A,@0x02                        	000044 c002		
call	0xa6               		; 	CALL	_delayUs                      	000045 80a6		
;	.line	86; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_从机\FILE_IIC.C	SSIBUF = Tx_Dat1;		//写数据	
mov	a, 0                		; 	MOV	A,r0x1009                      	000046 2000		
mov	0x1e6, a            		; 	MOV	_SSIBUF,A                      	000047 03e6		
;	.line	87; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_从机\FILE_IIC.C	PORT7_0 = 1;		
bts	0x18c, 0            		; 	BTS	_PORT7bits,0                   	000048 518c		
;	.line	88; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_从机\FILE_IIC.C	while(!TREQ);			//从机发完，接到主机ACK后置一，写SSIBUF清零
jbts	0x1e8, 0x1         		; 	JBTS	_SSISR1bits,1                 	000049 73e8		
jmp	0x49                		; 	JMP	_00129_DS_                     	00004a a049		
;	.line	89; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_从机\FILE_IIC.C	PORT7_0 = 0;
btc	0x18c, 0            		; 	BTC	_PORT7bits,0                   	00004b 418c		
;	.line	90; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_从机\FILE_IIC.C	delayUs(2);				//延时一个主机ACK时间，即一个时钟周期
mov	a, @0x2             		; 	MOV	A,@0x02                        	00004c c002		
call	0xa6               		; 	CALL	_delayUs                      	00004d 80a6		
;	.line	92; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_从机\FILE_IIC.C	SSIBUF = Tx_Dat2;		//写数据	
mov	a, 0x1              		; 	MOV	A,r0x100A                      	00004e 2001		
mov	0x1e6, a            		; 	MOV	_SSIBUF,A                      	00004f 03e6		
;	.line	93; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_从机\FILE_IIC.C	PORT7_0 = 1;		
bts	0x18c, 0            		; 	BTS	_PORT7bits,0                   	000050 518c		
;	.line	94; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_从机\FILE_IIC.C	while(!TREQ);			//
jbts	0x1e8, 0x1         		; 	JBTS	_SSISR1bits,1                 	000051 73e8		
jmp	0x51                		; 	JMP	_00132_DS_                     	000052 a051		
;	.line	95; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_从机\FILE_IIC.C	PORT7_0 = 0;	
btc	0x18c, 0            		; 	BTC	_PORT7bits,0                   	000053 418c		
;	.line	96; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_从机\FILE_IIC.C	delayUs(2);	
mov	a, @0x2             		; 	MOV	A,@0x02                        	000054 c002		
call	0xa6               		; 	CALL	_delayUs                      	000055 80a6		
;	.line	98; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_从机\FILE_IIC.C	SSIBUF = Tx_Dat3;		//写数据	
mov	a, 0x2              		; 	MOV	A,r0x100B                      	000056 2002		
mov	0x1e6, a            		; 	MOV	_SSIBUF,A                      	000057 03e6		
;	.line	99; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_从机\FILE_IIC.C	PORT7_0 = 1;		
bts	0x18c, 0            		; 	BTS	_PORT7bits,0                   	000058 518c		
;	.line	100; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_从机\FILE_IIC.C	while(!TREQ);			//
jbts	0x1e8, 0x1         		; 	JBTS	_SSISR1bits,1                 	000059 73e8		
jmp	0x59                		; 	JMP	_00135_DS_                     	00005a a059		
;	.line	101; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_从机\FILE_IIC.C	PORT7_0 = 0;
btc	0x18c, 0            		; 	BTC	_PORT7bits,0                   	00005b 418c		
;	.line	102; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_从机\FILE_IIC.C	delayUs(2);
mov	a, @0x2             		; 	MOV	A,@0x02                        	00005c c002		
call	0xa6               		; 	CALL	_delayUs                      	00005d 80a6		
;	.line	104; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_从机\FILE_IIC.C	SSIBUF = 0;
clr	0x1e6               		; 	CLR	_SSIBUF                        	00005e 07e6		
;	.line	105; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_从机\FILE_IIC.C	SSISR1 = 0;	
clr	0x1e8               		; 	CLR	_SSISR1                        	00005f 07e8		
;	.line	106; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_从机\FILE_IIC.C	}
ret                     		; 	RET	                               	000060 0082		
;	.line	37; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_从机\FILE_IIC.C	PORT7_0 = 1;
bts	0x18c, 0            		; 	BTS	_PORT7bits,0                   	000011 518c		
;	.line	38; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_从机\FILE_IIC.C	while(!RREQ);			//A0 判断作为发送器已被寻址
jbts	0x1e8, 0           		; 	JBTS	_SSISR1bits,0                 	000012 71e8		
jmp	0x12                		; 	JMP	_00109_DS_                     	000013 a012		
;	.line	39; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_从机\FILE_IIC.C	RREQ = 0;
btc	0x1e8, 0            		; 	BTC	_SSISR1bits,0                  	000014 41e8		
;	.line	40; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_从机\FILE_IIC.C	AA = 1;
bts	0x1e4, 0x1          		; 	BTS	_SSICON1bits,1                 	000015 53e4		
;	.line	41; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_从机\FILE_IIC.C	PORT7_0 = 0;
btc	0x18c, 0            		; 	BTC	_PORT7bits,0                   	000016 418c		
;	.line	43; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_从机\FILE_IIC.C	PORT7_0 = 1;
bts	0x18c, 0            		; 	BTS	_PORT7bits,0                   	000017 518c		
;	.line	44; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_从机\FILE_IIC.C	while(!RREQ);			//读寄存器地址（数据）
jbts	0x1e8, 0           		; 	JBTS	_SSISR1bits,0                 	000018 71e8		
jmp	0x18                		; 	JMP	_00112_DS_                     	000019 a018		
;	.line	45; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_从机\FILE_IIC.C	RREQ = 0;
btc	0x1e8, 0            		; 	BTC	_SSISR1bits,0                  	00001a 41e8		
;	.line	46; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_从机\FILE_IIC.C	AA = 1;
bts	0x1e4, 0x1          		; 	BTS	_SSICON1bits,1                 	00001b 53e4		
;	.line	47; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_从机\FILE_IIC.C	reg_RW_Add = SSIBUF;
mov	a, 0x1e6            		; 	MOV	A,_SSIBUF                      	00001c 21e6		
mov	0xb, a              		; 	MOV	_reg_RW_Add,A                  	00001d 020b		
;	.line	48; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_从机\FILE_IIC.C	PORT7_0 = 0;
btc	0x18c, 0            		; 	BTC	_PORT7bits,0                   	00001e 418c		
;	.line	50; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_从机\FILE_IIC.C	PORT7_0 = 1;
bts	0x18c, 0            		; 	BTS	_PORT7bits,0                   	00001f 518c		
;	.line	51; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_从机\FILE_IIC.C	while(!RREQ);			//读数据
jbts	0x1e8, 0           		; 	JBTS	_SSISR1bits,0                 	000020 71e8		
jmp	0x20                		; 	JMP	_00115_DS_                     	000021 a020		
;	.line	52; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_从机\FILE_IIC.C	RREQ = 0;
btc	0x1e8, 0            		; 	BTC	_SSISR1bits,0                  	000022 41e8		
;	.line	53; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_从机\FILE_IIC.C	AA = 1;
bts	0x1e4, 0x1          		; 	BTS	_SSICON1bits,1                 	000023 53e4		
;	.line	54; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_从机\FILE_IIC.C	RX_DAT1 = SSIBUF;
mov	a, 0x1e6            		; 	MOV	A,_SSIBUF                      	000024 21e6		
mov	0x8, a              		; 	MOV	_RX_DAT1,A                     	000025 0208		
;	.line	55; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_从机\FILE_IIC.C	PORT7_0 = 0;
btc	0x18c, 0            		; 	BTC	_PORT7bits,0                   	000026 418c		
;	.line	57; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_从机\FILE_IIC.C	PORT7_0 = 1;
bts	0x18c, 0            		; 	BTS	_PORT7bits,0                   	000027 518c		
;	.line	58; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_从机\FILE_IIC.C	while(!RREQ);			//读数据
jbts	0x1e8, 0           		; 	JBTS	_SSISR1bits,0                 	000028 71e8		
jmp	0x28                		; 	JMP	_00118_DS_                     	000029 a028		
;	.line	59; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_从机\FILE_IIC.C	RREQ = 0;
btc	0x1e8, 0            		; 	BTC	_SSISR1bits,0                  	00002a 41e8		
;	.line	60; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_从机\FILE_IIC.C	AA = 1;
bts	0x1e4, 0x1          		; 	BTS	_SSICON1bits,1                 	00002b 53e4		
;	.line	61; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_从机\FILE_IIC.C	RX_DAT2 = SSIBUF;
mov	a, 0x1e6            		; 	MOV	A,_SSIBUF                      	00002c 21e6		
mov	0x9, a              		; 	MOV	_RX_DAT2,A                     	00002d 0209		
;	.line	62; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_从机\FILE_IIC.C	PORT7_0 = 0;
btc	0x18c, 0            		; 	BTC	_PORT7bits,0                   	00002e 418c		
;	.line	64; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_从机\FILE_IIC.C	PORT7_0 = 1;
bts	0x18c, 0            		; 	BTS	_PORT7bits,0                   	00002f 518c		
;	.line	65; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_从机\FILE_IIC.C	while(!RREQ);			//读数据
jbts	0x1e8, 0           		; 	JBTS	_SSISR1bits,0                 	000030 71e8		
jmp	0x30                		; 	JMP	_00121_DS_                     	000031 a030		
;	.line	66; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_从机\FILE_IIC.C	RREQ = 0;
btc	0x1e8, 0            		; 	BTC	_SSISR1bits,0                  	000032 41e8		
;	.line	67; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_从机\FILE_IIC.C	AA = 1;
bts	0x1e4, 0x1          		; 	BTS	_SSICON1bits,1                 	000033 53e4		
;	.line	68; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_从机\FILE_IIC.C	RX_DAT3 = SSIBUF;
mov	a, 0x1e6            		; 	MOV	A,_SSIBUF                      	000034 21e6		
mov	0xa, a              		; 	MOV	_RX_DAT3,A                     	000035 020a		
;	.line	69; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_从机\FILE_IIC.C	PORT7_0 = 0;
btc	0x18c, 0            		; 	BTC	_PORT7bits,0                   	000036 418c		
;	.line	71; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_从机\FILE_IIC.C	SSIBUF = 0;
clr	0x1e6               		; 	CLR	_SSIBUF                        	000037 07e6		
;	.line	72; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_从机\FILE_IIC.C	SSISR1 = 0;	
clr	0x1e8               		; 	CLR	_SSISR1                        	000038 07e8		
;	.line	73; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_从机\FILE_IIC.C	}
ret                     		; 	RET	                               	000039 0082		
;	.line	14; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_从机\FILE_IIC.C	SSICON0 = 0xce;  		//bit7:SSIEN-三合一模块使能
mov	a, @0xce            		; 	MOV	A,@0xce                        	0000b0 c0ce		
mov	0x1e3, a            		; 	MOV	_SSICON0,A                     	0000b1 03e3		
;	.line	18; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_从机\FILE_IIC.C	SSICON1 = 0x0c;  		//bit7:RUN-发送开始（UART自动）
mov	a, @0xc             		; 	MOV	A,@0x0c                        	0000b2 c00c		
mov	0x1e4, a            		; 	MOV	_SSICON1,A                     	0000b3 03e4		
;	.line	28; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_从机\FILE_IIC.C	I2CADDR = 0xa0;         //配置从机地址
mov	a, @0xa0            		; 	MOV	A,@0xa0                        	0000b4 c0a0		
mov	0x1e5, a            		; 	MOV	_I2CADDR,A                     	0000b5 03e5		
;	.line	29; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_从机\FILE_IIC.C	SSISR0 = 0x00;			//
clr	0x1e7               		; 	CLR	_SSISR0                        	0000b6 07e7		
;	.line	30; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_从机\FILE_IIC.C	SSISR1 = 0x00;			//	
clr	0x1e8               		; 	CLR	_SSISR1                        	0000b7 07e8		
;	.line	31; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_从机\FILE_IIC.C	}
ret                     		; 	RET	                               	0000b8 0082		
