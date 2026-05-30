jmp	0x9e                		; 	jmp	_main                          	000000 a09e		
;	.line	25; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\XC8M6600_MAIN.C	__asm__("org 0x08");	//中断入口地址
;	.line	27; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\XC8M6600_MAIN.C	if(TC0IF)				//bit0:TC0IF清0
jbts	0x1db, 0           		; 	JBTS	_INTF1bits,0                  	000008 71db		
jmp	0xe                 		; 	JMP	END_OF_INTERRUPT               	000009 a00e		
;	.line	29; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\XC8M6600_MAIN.C	INTF1 = 0xfe;
mov	a, @0xfe            		; 	MOV	A,@0xfe                        	00000a c0fe		
mov	0x1db, a            		; 	MOV	_INTF1,A                       	00000b 03db		
;	.line	30; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\XC8M6600_MAIN.C	TC0C += 6;
mov	a, @0x6             		; 	MOV	A,@0x06                        	00000c c006		
add	0x1c1, a            		; 	ADD	_TC0C,A                        	00000d 1fc1		
;	.line	32; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\XC8M6600_MAIN.C	}
reti                    		; 	RETI	                              	00000e 0083		
;	.line	80; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\XC8M6600_MAIN.C	file_clrRam();			//清RAM
call	0xc2               		; 	CALL	_file_clrRam                  	00009e 80c2		
;	.line	81; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\XC8M6600_MAIN.C	file_init();			//io寄存器初始化
call	0x82               		; 	CALL	_file_init                    	00009f 8082		
;	.line	82; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\XC8M6600_MAIN.C	I2C_Init();				//IIC初始化
call	0x1                		; 	CALL	_I2C_Init                     	0000a0 8001		
;	.line	83; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\XC8M6600_MAIN.C	EI();					//打开总中断							 
ei                      		; 	ei	                                	0000a1 0080		
;	.line	86; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\XC8M6600_MAIN.C	CWDT();
cwdt                    		; 	CWDT	                              	0000a2 0004		
;	.line	87; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\XC8M6600_MAIN.C	I2C_Write(0x00,0xaa,0x55,0xa5);	//地址 数据1 数据2 数据3
mov	a, @0xa5            		; 	MOV	A,@0xa5                        	0000a3 c0a5		
mov	0x24, a             		; 	MOV	STK02,A                        	0000a4 0224		
mov	a, @0x55            		; 	MOV	A,@0x55                        	0000a5 c055		
mov	0x25, a             		; 	MOV	STK01,A                        	0000a6 0225		
mov	a, @0xaa            		; 	MOV	A,@0xaa                        	0000a7 c0aa		
mov	0x26, a             		; 	MOV	STK00,A                        	0000a8 0226		
mov	a, @0               		; 	MOV	A,@0x00                        	0000a9 c000		
call	0x4f               		; 	CALL	_I2C_Write                    	0000aa 804f		
;	.line	88; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\XC8M6600_MAIN.C	DelayMs(10);			//延时5ms
mov	a, @0xa             		; 	MOV	A,@0x0a                        	0000ab c00a		
call	0xb1               		; 	CALL	_DelayMs                      	0000ac 80b1		
;	.line	89; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\XC8M6600_MAIN.C	IIC_Read(0x00);			//地址			
mov	a, @0               		; 	MOV	A,@0x00                        	0000ad c000		
call	0xf                		; 	CALL	_IIC_Read                     	0000ae 800f		
jmp	0xa2                		; 	JMP	_00124_DS_                     	0000af a0a2		
;	.line	91; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\XC8M6600_MAIN.C	}
ret                     		; 	RET	                               	0000b0 0082		
;	.line	47; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\XC8M6600_MAIN.C	DI();
di                      		; 	di	                                	000082 0081		
;	.line	48; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\XC8M6600_MAIN.C	WDTCON = 0;				//close WDT
clr	0x1af               		; 	CLR	_WDTCON                        	000083 07af		
;	.line	49; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\XC8M6600_MAIN.C	TC0CON = 0x00;			//bit5=0,P62为输出口
clr	0x1c0               		; 	CLR	_TC0CON                        	000084 07c0		
;	.line	50; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\XC8M6600_MAIN.C	MTP_POWER = 1;
bts	0x186, 0x5          		; 	BTS	_TBRDHbits,5                   	000085 5b86		
;	.line	51; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\XC8M6600_MAIN.C	VDD_POWER = 1;
bts	0x186, 0x4          		; 	BTS	_TBRDHbits,4                   	000086 5986		
;	.line	53; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\XC8M6600_MAIN.C	PORT5 = 0x00;			//P5口输出低
clr	0x18a               		; 	CLR	_PORT5                         	000087 078a		
;	.line	54; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\XC8M6600_MAIN.C	PORT6 = 0x00;			//P6
clr	0x18b               		; 	CLR	_PORT6                         	000088 078b		
;	.line	55; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\XC8M6600_MAIN.C	PORT7 = 0x00;			//P7
clr	0x18c               		; 	CLR	_PORT7                         	000089 078c		
;	.line	57; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\XC8M6600_MAIN.C	P5CON = 0x00;			//P5口设为输出 0:out 1:in 
clr	0x18d               		; 	CLR	_P5CON                         	00008a 078d		
;	.line	58; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\XC8M6600_MAIN.C	P6CON = 0x00;			//P6  
clr	0x18e               		; 	CLR	_P6CON                         	00008b 078e		
;	.line	59; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\XC8M6600_MAIN.C	P7CON = 0x00;			//P7
clr	0x18f               		; 	CLR	_P7CON                         	00008c 078f		
;	.line	61; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\XC8M6600_MAIN.C	P5PH = 0xff;			//P5上拉 0:enadle 
mov	a, @0xff            		; 	MOV	A,@0xff                        	00008d c0ff		
mov	0x190, a            		; 	MOV	_P5PH,A                        	00008e 0390		
;	.line	62; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\XC8M6600_MAIN.C	P6PH = 0xff;			//P6
mov	a, @0xff            		; 	MOV	A,@0xff                        	00008f c0ff		
mov	0x191, a            		; 	MOV	_P6PH,A                        	000090 0391		
;	.line	63; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\XC8M6600_MAIN.C	P7PH = 0xff;			//P7
mov	a, @0xff            		; 	MOV	A,@0xff                        	000091 c0ff		
mov	0x192, a            		; 	MOV	_P7PH,A                        	000092 0392		
;	.line	65; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\XC8M6600_MAIN.C	P5PD = 0xff;			//P5下拉 0:enadle
mov	a, @0xff            		; 	MOV	A,@0xff                        	000093 c0ff		
mov	0x193, a            		; 	MOV	_P5PD,A                        	000094 0393		
;	.line	66; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\XC8M6600_MAIN.C	P6PD = 0xff;			//P6
mov	a, @0xff            		; 	MOV	A,@0xff                        	000095 c0ff		
mov	0x194, a            		; 	MOV	_P6PD,A                        	000096 0394		
;	.line	67; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\XC8M6600_MAIN.C	P7PD = 0xff;			//P7
mov	a, @0xff            		; 	MOV	A,@0xff                        	000097 c0ff		
mov	0x195, a            		; 	MOV	_P7PD,A                        	000098 0395		
;	.line	69; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\XC8M6600_MAIN.C	INTE1 = 0x00;			//TC0
clr	0x1d7               		; 	CLR	_INTE1                         	000099 07d7		
;	.line	70; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\XC8M6600_MAIN.C	INTE0 = 0x0;			
clr	0x1d6               		; 	CLR	_INTE0                         	00009a 07d6		
;	.line	71; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\XC8M6600_MAIN.C	INTF1 = 0;
clr	0x1db               		; 	CLR	_INTF1                         	00009b 07db		
;	.line	72; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\XC8M6600_MAIN.C	INTF0 = 0;
clr	0x1da               		; 	CLR	_INTF0                         	00009c 07da		
;	.line	73; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\XC8M6600_MAIN.C	}
ret                     		; 	RET	                               	00009d 0082		
;	.line	38; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\XC8M6600_MAIN.C	for(RSR = 0x00;RSR < 0xFF;RSR++)	//清零 BANK0 RAM 
clr	0x180               		; 	CLR	_RSR                           	0000c2 0780		
mov	a, @0xff            		; 	MOV	A,@0xff                        	0000c3 c0ff		
sub	a, 0x180            		; 	SUB	A,_RSR                         	0000c4 0980		
jbtc	0x183, 0           		; 	JBTC	STATUS,0                      	0000c5 6183		
jmp	0xca                		; 	JMP	_00112_DS_                     	0000c6 a0ca		
;	.line	39; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\XC8M6600_MAIN.C	{IAR = 0;}
clr	0x1ff               		; 	CLR	_IAR                           	0000c7 07ff		
;	.line	38; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\XC8M6600_MAIN.C	for(RSR = 0x00;RSR < 0xFF;RSR++)	//清零 BANK0 RAM 
inc	0x180               		; 	INC	_RSR                           	0000c8 2b80		
jmp	0xc3                		; 	JMP	_00114_DS_                     	0000c9 a0c3		
;	.line	40; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\XC8M6600_MAIN.C	IAR = 0;
clr	0x1ff               		; 	CLR	_IAR                           	0000ca 07ff		
;	.line	41; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\XC8M6600_MAIN.C	}
ret                     		; 	RET	                               	0000cb 0082		
;	.line	155; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\FILE_IIC.C	void DelayMs(unsigned char Time)
mov	0x7, a              		; 	MOV	r0x1005,A                      	0000b1 0207		
;	.line	158; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\FILE_IIC.C	for(a=0;a<Time;a++)
clr	0x8                 		; 	CLR	r0x1006                        	0000b2 0608		
mov	a, 0x7              		; 	MOV	A,r0x1005                      	0000b3 2007		
sub	a, 0x8              		; 	SUB	A,r0x1006                      	0000b4 0808		
jbtc	0x183, 0           		; 	JBTC	STATUS,0                      	0000b5 6183		
jmp	0xc1                		; 	JMP	_00162_DS_                     	0000b6 a0c1		
;	.line	160; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\FILE_IIC.C	for(b=0;b<10;b++)
clr	0x9                 		; 	CLR	r0x1007                        	0000b7 0609		
;	.line	162; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\FILE_IIC.C	delayUs(50); 
mov	a, @0x32            		; 	MOV	A,@0x32                        	0000b8 c032		
call	0xcc               		; 	CALL	_delayUs                      	0000b9 80cc		
;	.line	160; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\FILE_IIC.C	for(b=0;b<10;b++)
inc	0x9                 		; 	INC	r0x1007                        	0000ba 2a09		
mov	a, @0xa             		; 	MOV	A,@0x0a                        	0000bb c00a		
sub	a, 0x9              		; 	SUB	A,r0x1007                      	0000bc 0809		
jbts	0x183, 0           		; 	JBTS	STATUS,0                      	0000bd 7183		
jmp	0xb8                		; 	JMP	_00157_DS_                     	0000be a0b8		
;	.line	158; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\FILE_IIC.C	for(a=0;a<Time;a++)
inc	0x8                 		; 	INC	r0x1006                        	0000bf 2a08		
jmp	0xb3                		; 	JMP	_00160_DS_                     	0000c0 a0b3		
;	.line	165; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\FILE_IIC.C	}
ret                     		; 	RET	                               	0000c1 0082		
;	.line	146; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\FILE_IIC.C	void delayUs(unsigned char Time)
mov	0x5, a              		; 	MOV	r0x1003,A                      	0000cc 0205		
;	.line	149; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\FILE_IIC.C	for(a=0;a<Time;a++)
clr	0x6                 		; 	CLR	r0x1004                        	0000cd 0606		
mov	a, 0x5              		; 	MOV	A,r0x1003                      	0000ce 2005		
sub	a, 0x6              		; 	SUB	A,r0x1004                      	0000cf 0806		
jbtc	0x183, 0           		; 	JBTC	STATUS,0                      	0000d0 6183		
jmp	0xd5                		; 	JMP	_00150_DS_                     	0000d1 a0d5		
;	.line	151; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\FILE_IIC.C	NOP();
nop                     		; 	nop	                               	0000d2 0000		
;	.line	149; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\FILE_IIC.C	for(a=0;a<Time;a++)
inc	0x6                 		; 	INC	r0x1004                        	0000d3 2a06		
jmp	0xce                		; 	JMP	_00148_DS_                     	0000d4 a0ce		
;	.line	153; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\FILE_IIC.C	}
ret                     		; 	RET	                               	0000d5 0082		
;	.line	84; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\FILE_IIC.C	void IIC_Read(unsigned char reg_add)
mov	0x4, a              		; 	MOV	r0x1008,A                      	00000f 0204		
;	.line	86; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\FILE_IIC.C	SSIBUF = 0;					//清数据
clr	0x1e6               		; 	CLR	_SSIBUF                        	000010 07e6		
;	.line	87; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\FILE_IIC.C	I2CADDR = 0xA0;  			//从机地址+写（0）
mov	a, @0xa0            		; 	MOV	A,@0xa0                        	000011 c0a0		
mov	0x1e5, a            		; 	MOV	_I2CADDR,A                     	000012 03e5		
;	.line	88; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\FILE_IIC.C	NOP();
nop                     		; 	nop	                               	000013 0000		
;	.line	89; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\FILE_IIC.C	NOP();
nop                     		; 	nop	                               	000014 0000		
;	.line	90; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\FILE_IIC.C	NOP(); 
nop                     		; 	nop	                               	000015 0000		
;	.line	91; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\FILE_IIC.C	SSICON1 |= 0xc0;			//bit7:RUN_EN开始发送
mov	a, @0xc0            		; 	MOV	A,@0xc0                        	000016 c0c0		
or	0x1e4, a             		; 	OR	_SSICON1,A                      	000017 13e4		
;	.line	93; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\FILE_IIC.C	PORT7_0 = 1;
bts	0x18c, 0            		; 	BTS	_PORT7bits,0                   	000018 518c		
;	.line	94; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\FILE_IIC.C	while(RUN_EN);
jbtc	0x1e4, 0x7         		; 	JBTC	_SSICON1bits,7                	000019 6fe4		
jmp	0x19                		; 	JMP	_00126_DS_                     	00001a a019		
;	.line	95; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\FILE_IIC.C	PORT7_0 = 0;	
btc	0x18c, 0            		; 	BTC	_PORT7bits,0                   	00001b 418c		
;	.line	96; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\FILE_IIC.C	START_EN = 0;				//手动清除起始信号
btc	0x1e4, 0x6          		; 	BTC	_SSICON1bits,6                 	00001c 4de4		
;	.line	98; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\FILE_IIC.C	SSIBUF = reg_add;  			//写要读的寄存器
mov	a, 0x4              		; 	MOV	A,r0x1008                      	00001d 2004		
mov	0x1e6, a            		; 	MOV	_SSIBUF,A                      	00001e 03e6		
;	.line	99; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\FILE_IIC.C	RUN_EN = 1;
bts	0x1e4, 0x7          		; 	BTS	_SSICON1bits,7                 	00001f 5fe4		
;	.line	100; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\FILE_IIC.C	PORT7_0 = 1;
bts	0x18c, 0            		; 	BTS	_PORT7bits,0                   	000020 518c		
;	.line	101; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\FILE_IIC.C	while(RUN_EN);
jbtc	0x1e4, 0x7         		; 	JBTC	_SSICON1bits,7                	000021 6fe4		
jmp	0x21                		; 	JMP	_00129_DS_                     	000022 a021		
;	.line	102; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\FILE_IIC.C	PORT7_0 = 0;
btc	0x18c, 0            		; 	BTC	_PORT7bits,0                   	000023 418c		
;	.line	104; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\FILE_IIC.C	SSIBUF = 0x1;				//bit0=1使能读，必须同步写1
mov	a, @0x1             		; 	MOV	A,@0x01                        	000024 c001		
mov	0x1e6, a            		; 	MOV	_SSIBUF,A                      	000025 03e6		
;	.line	105; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\FILE_IIC.C	I2CADDR = 0xA1;				//配置从机地址，最低位写1（读）	
mov	a, @0xa1            		; 	MOV	A,@0xa1                        	000026 c0a1		
mov	0x1e5, a            		; 	MOV	_I2CADDR,A                     	000027 03e5		
;	.line	106; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\FILE_IIC.C	NOP();
nop                     		; 	nop	                               	000028 0000		
;	.line	107; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\FILE_IIC.C	NOP();
nop                     		; 	nop	                               	000029 0000		
;	.line	108; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\FILE_IIC.C	NOP();
nop                     		; 	nop	                               	00002a 0000		
;	.line	109; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\FILE_IIC.C	SSICON1 |= 0xc0;			//bit7:RUN_EN开始发送
mov	a, @0xc0            		; 	MOV	A,@0xc0                        	00002b c0c0		
or	0x1e4, a             		; 	OR	_SSICON1,A                      	00002c 13e4		
;	.line	111; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\FILE_IIC.C	PORT7_0 = 1;	
bts	0x18c, 0            		; 	BTS	_PORT7bits,0                   	00002d 518c		
;	.line	112; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\FILE_IIC.C	while(RUN_EN);
jbtc	0x1e4, 0x7         		; 	JBTC	_SSICON1bits,7                	00002e 6fe4		
jmp	0x2e                		; 	JMP	_00132_DS_                     	00002f a02e		
;	.line	113; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\FILE_IIC.C	PORT7_0 = 0;
btc	0x18c, 0            		; 	BTC	_PORT7bits,0                   	000030 418c		
;	.line	114; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\FILE_IIC.C	START_EN = 0;				//手动清除起始信号
btc	0x1e4, 0x6          		; 	BTC	_SSICON1bits,6                 	000031 4de4		
;	.line	116; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\FILE_IIC.C	AA = 1;						//ACK-写在RUN之前
bts	0x1e4, 0x1          		; 	BTS	_SSICON1bits,1                 	000032 53e4		
;	.line	117; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\FILE_IIC.C	RUN_EN = 1;	
bts	0x1e4, 0x7          		; 	BTS	_SSICON1bits,7                 	000033 5fe4		
;	.line	118; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\FILE_IIC.C	PORT7_0 = 1;
bts	0x18c, 0            		; 	BTS	_PORT7bits,0                   	000034 518c		
;	.line	119; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\FILE_IIC.C	while(RUN_EN);
jbtc	0x1e4, 0x7         		; 	JBTC	_SSICON1bits,7                	000035 6fe4		
jmp	0x35                		; 	JMP	_00135_DS_                     	000036 a035		
;	.line	120; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\FILE_IIC.C	PORT7_0 = 0;
btc	0x18c, 0            		; 	BTC	_PORT7bits,0                   	000037 418c		
;	.line	121; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\FILE_IIC.C	RX_DAT1 = SSIBUF;
mov	a, 0x1e6            		; 	MOV	A,_SSIBUF                      	000038 21e6		
mov	0xa, a              		; 	MOV	_RX_DAT1,A                     	000039 020a		
;	.line	123; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\FILE_IIC.C	AA = 1;						//ACK-写在RUN之前
bts	0x1e4, 0x1          		; 	BTS	_SSICON1bits,1                 	00003a 53e4		
;	.line	124; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\FILE_IIC.C	RUN_EN = 1;	
bts	0x1e4, 0x7          		; 	BTS	_SSICON1bits,7                 	00003b 5fe4		
;	.line	125; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\FILE_IIC.C	PORT7_0 = 1;
bts	0x18c, 0            		; 	BTS	_PORT7bits,0                   	00003c 518c		
;	.line	126; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\FILE_IIC.C	while(RUN_EN);
jbtc	0x1e4, 0x7         		; 	JBTC	_SSICON1bits,7                	00003d 6fe4		
jmp	0x3d                		; 	JMP	_00138_DS_                     	00003e a03d		
;	.line	127; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\FILE_IIC.C	PORT7_0 = 0;
btc	0x18c, 0            		; 	BTC	_PORT7bits,0                   	00003f 418c		
;	.line	128; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\FILE_IIC.C	RX_DAT2 = SSIBUF;
mov	a, 0x1e6            		; 	MOV	A,_SSIBUF                      	000040 21e6		
mov	0xb, a              		; 	MOV	_RX_DAT2,A                     	000041 020b		
;	.line	129; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\FILE_IIC.C	SSIBUF = 0;
clr	0x1e6               		; 	CLR	_SSIBUF                        	000042 07e6		
;	.line	131; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\FILE_IIC.C	AA = 0;						//NACK-写在RUN之前
btc	0x1e4, 0x1          		; 	BTC	_SSICON1bits,1                 	000043 43e4		
;	.line	132; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\FILE_IIC.C	SSICON1 |= 0xa0;			//bit7:RUN_EN开始发送
mov	a, @0xa0            		; 	MOV	A,@0xa0                        	000044 c0a0		
or	0x1e4, a             		; 	OR	_SSICON1,A                      	000045 13e4		
;	.line	134; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\FILE_IIC.C	PORT7_0 = 1;
bts	0x18c, 0            		; 	BTS	_PORT7bits,0                   	000046 518c		
;	.line	135; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\FILE_IIC.C	while(RUN_EN);
jbtc	0x1e4, 0x7         		; 	JBTC	_SSICON1bits,7                	000047 6fe4		
jmp	0x47                		; 	JMP	_00141_DS_                     	000048 a047		
;	.line	136; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\FILE_IIC.C	PORT7_0 = 0;
btc	0x18c, 0            		; 	BTC	_PORT7bits,0                   	000049 418c		
;	.line	137; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\FILE_IIC.C	RX_DAT3 = SSIBUF;
mov	a, 0x1e6            		; 	MOV	A,_SSIBUF                      	00004a 21e6		
mov	0xc, a              		; 	MOV	_RX_DAT3,A                     	00004b 020c		
;	.line	139; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\FILE_IIC.C	STOP_EN = 0;				//手动清停止信号
btc	0x1e4, 0x5          		; 	BTC	_SSICON1bits,5                 	00004c 4be4		
;	.line	140; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\FILE_IIC.C	SSIBUF = 0;
clr	0x1e6               		; 	CLR	_SSIBUF                        	00004d 07e6		
;	.line	141; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\FILE_IIC.C	}
ret                     		; 	RET	                               	00004e 0082		
;	.line	34; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\FILE_IIC.C	void I2C_Write(unsigned char reg_add,unsigned char reg_dat1,unsigned char reg_dat2,unsigned char reg_dat3)
mov	0, a                		; 	MOV	r0x1009,A                      	00004f 0200		
mov	a, 0x26             		; 	MOV	A,STK00                        	000050 2026		
mov	0x1, a              		; 	MOV	r0x100A,A                      	000051 0201		
mov	a, 0x25             		; 	MOV	A,STK01                        	000052 2025		
mov	0x2, a              		; 	MOV	r0x100B,A                      	000053 0202		
mov	a, 0x24             		; 	MOV	A,STK02                        	000054 2024		
mov	0x3, a              		; 	MOV	r0x100C,A                      	000055 0203		
;	.line	36; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\FILE_IIC.C	SSIBUF = 0;					//清数据
clr	0x1e6               		; 	CLR	_SSIBUF                        	000056 07e6		
;	.line	37; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\FILE_IIC.C	I2CADDR = 0xA0;  			//从机地址+写（0）
mov	a, @0xa0            		; 	MOV	A,@0xa0                        	000057 c0a0		
mov	0x1e5, a            		; 	MOV	_I2CADDR,A                     	000058 03e5		
;	.line	38; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\FILE_IIC.C	NOP();
nop                     		; 	nop	                               	000059 0000		
;	.line	39; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\FILE_IIC.C	NOP();
nop                     		; 	nop	                               	00005a 0000		
;	.line	40; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\FILE_IIC.C	NOP(); 
nop                     		; 	nop	                               	00005b 0000		
;	.line	41; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\FILE_IIC.C	SSICON1 |= 0xc0;			//bit7:RUN_EN开始发送
mov	a, @0xc0            		; 	MOV	A,@0xc0                        	00005c c0c0		
or	0x1e4, a             		; 	OR	_SSICON1,A                      	00005d 13e4		
;	.line	43; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\FILE_IIC.C	PORT7_0 = 1;
bts	0x18c, 0            		; 	BTS	_PORT7bits,0                   	00005e 518c		
;	.line	45; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\FILE_IIC.C	while(RUN_EN);
jbtc	0x1e4, 0x7         		; 	JBTC	_SSICON1bits,7                	00005f 6fe4		
jmp	0x5f                		; 	JMP	_00109_DS_                     	000060 a05f		
;	.line	46; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\FILE_IIC.C	PORT7_0 = 0;	
btc	0x18c, 0            		; 	BTC	_PORT7bits,0                   	000061 418c		
;	.line	47; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\FILE_IIC.C	START_EN = 0;				//手动清除起始信号
btc	0x1e4, 0x6          		; 	BTC	_SSICON1bits,6                 	000062 4de4		
;	.line	49; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\FILE_IIC.C	SSIBUF = reg_add;  			//写要写的寄存器
mov	a, 0                		; 	MOV	A,r0x1009                      	000063 2000		
mov	0x1e6, a            		; 	MOV	_SSIBUF,A                      	000064 03e6		
;	.line	50; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\FILE_IIC.C	RUN_EN = 1;
bts	0x1e4, 0x7          		; 	BTS	_SSICON1bits,7                 	000065 5fe4		
;	.line	51; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\FILE_IIC.C	PORT7_0 = 1;
bts	0x18c, 0            		; 	BTS	_PORT7bits,0                   	000066 518c		
;	.line	53; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\FILE_IIC.C	while(RUN_EN);
jbtc	0x1e4, 0x7         		; 	JBTC	_SSICON1bits,7                	000067 6fe4		
jmp	0x67                		; 	JMP	_00112_DS_                     	000068 a067		
;	.line	54; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\FILE_IIC.C	PORT7_0 = 0;
btc	0x18c, 0            		; 	BTC	_PORT7bits,0                   	000069 418c		
;	.line	56; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\FILE_IIC.C	SSIBUF = reg_dat1;  		//写数据
mov	a, 0x1              		; 	MOV	A,r0x100A                      	00006a 2001		
mov	0x1e6, a            		; 	MOV	_SSIBUF,A                      	00006b 03e6		
;	.line	57; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\FILE_IIC.C	RUN_EN = 1;
bts	0x1e4, 0x7          		; 	BTS	_SSICON1bits,7                 	00006c 5fe4		
;	.line	58; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\FILE_IIC.C	PORT7_0 = 1;
bts	0x18c, 0            		; 	BTS	_PORT7bits,0                   	00006d 518c		
;	.line	60; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\FILE_IIC.C	while(RUN_EN);
jbtc	0x1e4, 0x7         		; 	JBTC	_SSICON1bits,7                	00006e 6fe4		
jmp	0x6e                		; 	JMP	_00115_DS_                     	00006f a06e		
;	.line	61; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\FILE_IIC.C	PORT7_0 = 0;
btc	0x18c, 0            		; 	BTC	_PORT7bits,0                   	000070 418c		
;	.line	63; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\FILE_IIC.C	SSIBUF = reg_dat2;  		//写数据
mov	a, 0x2              		; 	MOV	A,r0x100B                      	000071 2002		
mov	0x1e6, a            		; 	MOV	_SSIBUF,A                      	000072 03e6		
;	.line	64; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\FILE_IIC.C	RUN_EN = 1;
bts	0x1e4, 0x7          		; 	BTS	_SSICON1bits,7                 	000073 5fe4		
;	.line	65; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\FILE_IIC.C	PORT7_0 = 1;
bts	0x18c, 0            		; 	BTS	_PORT7bits,0                   	000074 518c		
;	.line	67; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\FILE_IIC.C	while(RUN_EN);
jbtc	0x1e4, 0x7         		; 	JBTC	_SSICON1bits,7                	000075 6fe4		
jmp	0x75                		; 	JMP	_00118_DS_                     	000076 a075		
;	.line	68; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\FILE_IIC.C	PORT7_0 = 0;
btc	0x18c, 0            		; 	BTC	_PORT7bits,0                   	000077 418c		
;	.line	70; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\FILE_IIC.C	SSIBUF = reg_dat3;  		//写数据
mov	a, 0x3              		; 	MOV	A,r0x100C                      	000078 2003		
mov	0x1e6, a            		; 	MOV	_SSIBUF,A                      	000079 03e6		
;	.line	71; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\FILE_IIC.C	SSICON1 |= 0xa0;			//bit7:RUN_EN开始发送
mov	a, @0xa0            		; 	MOV	A,@0xa0                        	00007a c0a0		
or	0x1e4, a             		; 	OR	_SSICON1,A                      	00007b 13e4		
;	.line	73; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\FILE_IIC.C	PORT7_0 = 1;
bts	0x18c, 0            		; 	BTS	_PORT7bits,0                   	00007c 518c		
;	.line	75; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\FILE_IIC.C	while(RUN_EN);
jbtc	0x1e4, 0x7         		; 	JBTC	_SSICON1bits,7                	00007d 6fe4		
jmp	0x7d                		; 	JMP	_00121_DS_                     	00007e a07d		
;	.line	76; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\FILE_IIC.C	PORT7_0 = 0;
btc	0x18c, 0            		; 	BTC	_PORT7bits,0                   	00007f 418c		
;	.line	78; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\FILE_IIC.C	STOP_EN = 0;				//手动清停止信号			
btc	0x1e4, 0x5          		; 	BTC	_SSICON1bits,5                 	000080 4be4		
;	.line	79; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\FILE_IIC.C	}
ret                     		; 	RET	                               	000081 0082		
;	.line	13; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\FILE_IIC.C	SSICON0 = 0xce;  		//bit7:SSIEN-三合一模块使能
mov	a, @0xce            		; 	MOV	A,@0xce                        	000001 c0ce		
mov	0x1e3, a            		; 	MOV	_SSICON0,A                     	000002 03e3		
;	.line	17; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\FILE_IIC.C	SSICON1 = 0x1c;  		//bit7:RUN-发送开始（UART自动）
mov	a, @0x1c            		; 	MOV	A,@0x1c                        	000003 c01c		
mov	0x1e4, a            		; 	MOV	_SSICON1,A                     	000004 03e4		
;	.line	28; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\FILE_IIC.C	SSISR0 = 0x00;			//
clr	0x1e7               		; 	CLR	_SSISR0                        	000005 07e7		
;	.line	29; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\FILE_IIC.C	SSISR1 = 0x00;			//	
clr	0x1e8               		; 	CLR	_SSISR1                        	000006 07e8		
;	.line	30; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\14_XC8M6600_IIC\XC8M6600_IIC_主机\FILE_IIC.C	}
ret                     		; 	RET	                               	000007 0082		
