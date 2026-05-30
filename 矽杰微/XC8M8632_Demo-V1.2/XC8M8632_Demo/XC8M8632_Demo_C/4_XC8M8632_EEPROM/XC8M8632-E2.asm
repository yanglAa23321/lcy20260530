jmp	0x30                		; 	jmp	_main                          	000000 a030		
;	.line	27; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\4_XC8M8632_EEPROM\XC8M8632_MAIN.C	__asm__("org 0x08");	//中断入口地址
;	.line	29; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\4_XC8M8632_EEPROM\XC8M8632_MAIN.C	if(TC0IF)				
jbts	0x1db, 0           		; 	JBTS	_INTF1bits,0                  	000008 71db		
jmp	0x1d                		; 	JMP	_00106_DS_                     	000009 a01d		
;	.line	31; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\4_XC8M8632_EEPROM\XC8M8632_MAIN.C	INTF1 = 0xfe;		//bit0:TC0IF清0
mov	a, @0xfe            		; 	MOV	A,@0xfe                        	00000a c0fe		
mov	0x1db, a            		; 	MOV	_INTF1,A                       	00000b 03db		
;	.line	32; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\4_XC8M8632_EEPROM\XC8M8632_MAIN.C	TC0C += data_tc0;
mov	a, @0x9c            		; 	MOV	A,@0x9c                        	00000c c09c		
add	0x185, a            		; 	ADD	_TC0C,A                        	00000d 1f85		
;	.line	33; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\4_XC8M8632_EEPROM\XC8M8632_MAIN.C	bit_time_1ms = 1;
bts	0x11, 0x2           		; 	BTS	_flag_mode,2                   	00000e 5411		
;	.line	34; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\4_XC8M8632_EEPROM\XC8M8632_MAIN.C	PORT5_0 = !PORT5_0;
clr	0                   		; 	CLR	r0x1009                        	00000f 0600		
jbtc	0x18a, 0           		; 	JBTC	_PORT5bits,0                  	000010 618a		
inc	0                   		; 	INC	r0x1009                        	000011 2a00		
mov	a, 0                		; 	MOV	A,r0x1009                      	000012 2000		
mov	a, @0               		; 	MOV	A,@0x00                        	000013 c000		
jbtc	0x183, 0x2         		; 	JBTC	STATUS,2                      	000014 6583		
mov	a, @0x1             		; 	MOV	A,@0x01                        	000015 c001		
mov	0, a                		; 	MOV	r0x1009,A                      	000016 0200		
mov	0x1, a              		; 	MOV	r0x100A,A                      	000017 0201		
rca	0                   		; 	RCA	r0x1009                        	000018 3000		
jbts	0x183, 0           		; 	JBTS	STATUS,0                      	000019 7183		
btc	0x18a, 0            		; 	BTC	_PORT5bits,0                   	00001a 418a		
jbtc	0x183, 0           		; 	JBTC	STATUS,0                      	00001b 6183		
bts	0x18a, 0            		; 	BTS	_PORT5bits,0                   	00001c 518a		
;	.line	36; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\4_XC8M8632_EEPROM\XC8M8632_MAIN.C	if(E2PIF)
jbts	0x1da, 0x2         		; 	JBTS	_INTF0bits,2                  	00001d 75da		
jmp	0x2f                		; 	JMP	END_OF_INTERRUPT               	00001e a02f		
;	.line	38; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\4_XC8M8632_EEPROM\XC8M8632_MAIN.C	INTF0 = 0xfb;		//bit2:E2PIF清0
mov	a, @0xfb            		; 	MOV	A,@0xfb                        	00001f c0fb		
mov	0x1da, a            		; 	MOV	_INTF0,A                       	000020 03da		
;	.line	39; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\4_XC8M8632_EEPROM\XC8M8632_MAIN.C	PORT5_2 = !PORT5_2;
clr	0                   		; 	CLR	r0x1009                        	000021 0600		
jbtc	0x18a, 0x2         		; 	JBTC	_PORT5bits,2                  	000022 658a		
inc	0                   		; 	INC	r0x1009                        	000023 2a00		
mov	a, 0                		; 	MOV	A,r0x1009                      	000024 2000		
mov	a, @0               		; 	MOV	A,@0x00                        	000025 c000		
jbtc	0x183, 0x2         		; 	JBTC	STATUS,2                      	000026 6583		
mov	a, @0x1             		; 	MOV	A,@0x01                        	000027 c001		
mov	0, a                		; 	MOV	r0x1009,A                      	000028 0200		
mov	0x1, a              		; 	MOV	r0x100A,A                      	000029 0201		
rca	0                   		; 	RCA	r0x1009                        	00002a 3000		
jbts	0x183, 0           		; 	JBTS	STATUS,0                      	00002b 7183		
btc	0x18a, 0x2          		; 	BTC	_PORT5bits,2                   	00002c 458a		
jbtc	0x183, 0           		; 	JBTC	STATUS,0                      	00002d 6183		
bts	0x18a, 0x2          		; 	BTS	_PORT5bits,2                   	00002e 558a		
;	.line	41; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\4_XC8M8632_EEPROM\XC8M8632_MAIN.C	}
reti                    		; 	RETI	                              	00002f 0083		
;	.line	83; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\4_XC8M8632_EEPROM\XC8M8632_MAIN.C	file_clrRam();			//清RAM
call	0x97               		; 	CALL	_file_clrRam                  	000030 8097		
;	.line	84; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\4_XC8M8632_EEPROM\XC8M8632_MAIN.C	file_init();			//io寄存器初始化
call	0x73               		; 	CALL	_file_init                    	000031 8073		
;	.line	85; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\4_XC8M8632_EEPROM\XC8M8632_MAIN.C	EI();					//打开总中断
ei                      		; 	ei	                                	000032 0080		
;	.line	88; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\4_XC8M8632_EEPROM\XC8M8632_MAIN.C	CWDT();	
cwdt                    		; 	CWDT	                              	000033 0004		
;	.line	89; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\4_XC8M8632_EEPROM\XC8M8632_MAIN.C	if(!bit_W_en)		//写一次
jbtc	0x11, 0            		; 	JBTC	_flag_mode,0                  	000034 6011		
jmp	0x54                		; 	JMP	_00126_DS_                     	000035 a054		
;	.line	91; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\4_XC8M8632_EEPROM\XC8M8632_MAIN.C	EEPROM_WRITE_BYTE(0xa5,0x5a,0x00);//0x00地址写入0xa55a
mov	a, @0               		; 	MOV	A,@0x00                        	000036 c000		
mov	0x25, a             		; 	MOV	STK01,A                        	000037 0225		
mov	a, @0x5a            		; 	MOV	A,@0x5a                        	000038 c05a		
mov	0x26, a             		; 	MOV	STK00,A                        	000039 0226		
mov	a, @0xa5            		; 	MOV	A,@0xa5                        	00003a c0a5		
call	0x58               		; 	CALL	_EEPROM_WRITE_BYTE            	00003b 8058		
;	.line	92; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\4_XC8M8632_EEPROM\XC8M8632_MAIN.C	NOP();
nop                     		; 	nop	                               	00003c 0000		
;	.line	93; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\4_XC8M8632_EEPROM\XC8M8632_MAIN.C	NOP();
nop                     		; 	nop	                               	00003d 0000		
;	.line	94; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\4_XC8M8632_EEPROM\XC8M8632_MAIN.C	NOP();
nop                     		; 	nop	                               	00003e 0000		
;	.line	95; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\4_XC8M8632_EEPROM\XC8M8632_MAIN.C	EEPROM_READ_BYTE(0x00);//读0x00地址数据，存入E2PDAT_READH/L
mov	a, @0               		; 	MOV	A,@0x00                        	00003f c000		
call	0x8b               		; 	CALL	_EEPROM_READ_BYTE             	000040 808b		
;	.line	96; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\4_XC8M8632_EEPROM\XC8M8632_MAIN.C	E2PDAT_READ = (E2PDAT_READH << 8) + E2PDAT_READL;
mov	a, 0xb              		; 	MOV	A,_E2PDAT_READH                	000041 200b		
mov	0x5, a              		; 	MOV	r0x1007,A                      	000042 0205		
mov	0x2, a              		; 	MOV	r0x1005,A                      	000043 0202		
clr	0x3                 		; 	CLR	r0x1006                        	000044 0603		
clr	0x4                 		; 	CLR	r0x1008                        	000045 0604		
mov	a, 0xc              		; 	MOV	A,_E2PDAT_READL                	000046 200c		
mov	0x2, a              		; 	MOV	r0x1005,A                      	000047 0202		
clr	0x3                 		; 	CLR	r0x1006                        	000048 0603		
mov	a, 0x2              		; 	MOV	A,r0x1005                      	000049 2002		
add	a, 0x4              		; 	ADD	A,r0x1008                      	00004a 1c04		
mov	0x9, a              		; 	MOV	_E2PDAT_READ,A                 	00004b 0209		
mov	a, 0x5              		; 	MOV	A,r0x1007                      	00004c 2005		
mov	0xa, a              		; 	MOV	(_E2PDAT_READ + 1),A           	00004d 020a		
mov	a, @0               		; 	MOV	A,@0x00                        	00004e c000		
mov	a, @0               		; 	MOV	A,@0x00                        	00004f c000		
jbtc	0x183, 0           		; 	JBTC	STATUS,0                      	000050 6183		
ija	0x3                 		; 	IJA	r0x1006                        	000051 3c03		
add	0xa, a              		; 	ADD	(_E2PDAT_READ + 1),A           	000052 1e0a		
;	.line	97; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\4_XC8M8632_EEPROM\XC8M8632_MAIN.C	bit_W_en = 1;
bts	0x11, 0             		; 	BTS	_flag_mode,0                   	000053 5011		
;	.line	99; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\4_XC8M8632_EEPROM\XC8M8632_MAIN.C	NOP();
nop                     		; 	nop	                               	000054 0000		
;	.line	100; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\4_XC8M8632_EEPROM\XC8M8632_MAIN.C	NOP();
nop                     		; 	nop	                               	000055 0000		
jmp	0x33                		; 	JMP	_00128_DS_                     	000056 a033		
;	.line	102; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\4_XC8M8632_EEPROM\XC8M8632_MAIN.C	}
ret                     		; 	RET	                               	000057 0082		
;	.line	56; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\4_XC8M8632_EEPROM\XC8M8632_MAIN.C	DI();
di                      		; 	di	                                	000073 0081		
;	.line	57; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\4_XC8M8632_EEPROM\XC8M8632_MAIN.C	WDTCON = 0;				//close WDT
clr	0x1af               		; 	CLR	_WDTCON                        	000074 07af		
;	.line	58; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\4_XC8M8632_EEPROM\XC8M8632_MAIN.C	TC0C = data_tc0;		//(256-TC0C) * clocks/Fosc * TC0分频
mov	a, @0x9c            		; 	MOV	A,@0x9c                        	000075 c09c		
mov	0x185, a            		; 	MOV	_TC0C,A                        	000076 0385		
;	.line	59; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\4_XC8M8632_EEPROM\XC8M8632_MAIN.C	TC0CON = 0x89;			//bit5=0,P62为输出口
mov	a, @0x89            		; 	MOV	A,@0x89                        	000077 c089		
mov	0x184, a            		; 	MOV	_TC0CON,A                      	000078 0384		
;	.line	61; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\4_XC8M8632_EEPROM\XC8M8632_MAIN.C	PORT5 = 0x00;			//P5口输出低
clr	0x18a               		; 	CLR	_PORT5                         	000079 078a		
;	.line	62; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\4_XC8M8632_EEPROM\XC8M8632_MAIN.C	PORT6 = 0x00;			//P6
clr	0x18b               		; 	CLR	_PORT6                         	00007a 078b		
;	.line	64; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\4_XC8M8632_EEPROM\XC8M8632_MAIN.C	P5CON = 0x00;			//P5口设为输出 0:out 1:in
clr	0x18d               		; 	CLR	_P5CON                         	00007b 078d		
;	.line	65; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\4_XC8M8632_EEPROM\XC8M8632_MAIN.C	P6CON = 0x00;			//P6
clr	0x18e               		; 	CLR	_P6CON                         	00007c 078e		
;	.line	67; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\4_XC8M8632_EEPROM\XC8M8632_MAIN.C	P5PH = 0xff;			//P5上拉 0:enadle 
mov	a, @0xff            		; 	MOV	A,@0xff                        	00007d c0ff		
mov	0x190, a            		; 	MOV	_P5PH,A                        	00007e 0390		
;	.line	68; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\4_XC8M8632_EEPROM\XC8M8632_MAIN.C	P6PH = 0xff;			//P6
mov	a, @0xff            		; 	MOV	A,@0xff                        	00007f c0ff		
mov	0x191, a            		; 	MOV	_P6PH,A                        	000080 0391		
;	.line	70; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\4_XC8M8632_EEPROM\XC8M8632_MAIN.C	P5PD = 0xff;			//P5下拉 0:enadle
mov	a, @0xff            		; 	MOV	A,@0xff                        	000081 c0ff		
mov	0x193, a            		; 	MOV	_P5PD,A                        	000082 0393		
;	.line	71; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\4_XC8M8632_EEPROM\XC8M8632_MAIN.C	P6PD = 0xff;			//P6
mov	a, @0xff            		; 	MOV	A,@0xff                        	000083 c0ff		
mov	0x194, a            		; 	MOV	_P6PD,A                        	000084 0394		
;	.line	73; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\4_XC8M8632_EEPROM\XC8M8632_MAIN.C	INTE1 = 0x01;			//bit0:TC0中断
mov	a, @0x1             		; 	MOV	A,@0x01                        	000085 c001		
mov	0x1d7, a            		; 	MOV	_INTE1,A                       	000086 03d7		
;	.line	74; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\4_XC8M8632_EEPROM\XC8M8632_MAIN.C	INTE0 = 0x0;			//
clr	0x1d6               		; 	CLR	_INTE0                         	000087 07d6		
;	.line	75; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\4_XC8M8632_EEPROM\XC8M8632_MAIN.C	INTF1 = 0;
clr	0x1db               		; 	CLR	_INTF1                         	000088 07db		
;	.line	76; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\4_XC8M8632_EEPROM\XC8M8632_MAIN.C	INTF0 = 0;
clr	0x1da               		; 	CLR	_INTF0                         	000089 07da		
;	.line	77; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\4_XC8M8632_EEPROM\XC8M8632_MAIN.C	}
ret                     		; 	RET	                               	00008a 0082		
;	.line	47; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\4_XC8M8632_EEPROM\XC8M8632_MAIN.C	for(RSR = 0x00;RSR < 0xAF;RSR++)	//清零RAM 
clr	0x180               		; 	CLR	_RSR                           	000097 0780		
mov	a, @0xaf            		; 	MOV	A,@0xaf                        	000098 c0af		
sub	a, 0x180            		; 	SUB	A,_RSR                         	000099 0980		
jbtc	0x183, 0           		; 	JBTC	STATUS,0                      	00009a 6183		
jmp	0x9f                		; 	JMP	_00114_DS_                     	00009b a09f		
;	.line	48; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\4_XC8M8632_EEPROM\XC8M8632_MAIN.C	{IAR = 0;}
clr	0x1ff               		; 	CLR	_IAR                           	00009c 07ff		
;	.line	47; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\4_XC8M8632_EEPROM\XC8M8632_MAIN.C	for(RSR = 0x00;RSR < 0xAF;RSR++)	//清零RAM 
inc	0x180               		; 	INC	_RSR                           	00009d 2b80		
jmp	0x98                		; 	JMP	_00116_DS_                     	00009e a098		
;	.line	49; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\4_XC8M8632_EEPROM\XC8M8632_MAIN.C	IAR = 0;
clr	0x1ff               		; 	CLR	_IAR                           	00009f 07ff		
;	.line	50; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\4_XC8M8632_EEPROM\XC8M8632_MAIN.C	}
ret                     		; 	RET	                               	0000a0 0082		
;	.line	39; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\4_XC8M8632_EEPROM\FILE_EEPROM.C	void EEPROM_READ_BYTE(unsigned char reg_EEPADR)
mov	0x187, a            		; 	MOV	_TBRDL,A                       	00008b 0387		
;	.line	42; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\4_XC8M8632_EEPROM\FILE_EEPROM.C	E2PRDEN = 1;				//读使能
bts	0x1ca, 0x1          		; 	BTS	_E2PCONbits,1                  	00008c 53ca		
;	.line	43; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\4_XC8M8632_EEPROM\FILE_EEPROM.C	NOP();
nop                     		; 	nop	                               	00008d 0000		
;	.line	44; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\4_XC8M8632_EEPROM\FILE_EEPROM.C	NOP();
nop                     		; 	nop	                               	00008e 0000		
;	.line	45; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\4_XC8M8632_EEPROM\FILE_EEPROM.C	NOP();
nop                     		; 	nop	                               	00008f 0000		
;	.line	46; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\4_XC8M8632_EEPROM\FILE_EEPROM.C	NOP();
nop                     		; 	nop	                               	000090 0000		
;	.line	47; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\4_XC8M8632_EEPROM\FILE_EEPROM.C	NOP();
nop                     		; 	nop	                               	000091 0000		
;	.line	48; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\4_XC8M8632_EEPROM\FILE_EEPROM.C	NOP();
nop                     		; 	nop	                               	000092 0000		
;	.line	52; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\4_XC8M8632_EEPROM\FILE_EEPROM.C	__endasm;
tbrd	0xb                		; 	TBRD	_E2PDAT_READH                 	000093 f60b		
mov	0xc, a              		; 	MOV	_E2PDAT_READL,a                	000094 020c		
;	.line	53; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\4_XC8M8632_EEPROM\FILE_EEPROM.C	E2PRDEN = 0;
btc	0x1ca, 0x1          		; 	BTC	_E2PCONbits,1                  	000095 43ca		
;	.line	54; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\4_XC8M8632_EEPROM\FILE_EEPROM.C	}
ret                     		; 	RET	                               	000096 0082		
;	.line	16; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\4_XC8M8632_EEPROM\FILE_EEPROM.C	void EEPROM_WRITE_BYTE(unsigned char reg_EEPDATH,unsigned char reg_EEPDATL,unsigned char reg_EEPADR)
mov	0x6, a              		; 	MOV	r0x1001,A                      	000058 0206		
mov	a, 0x26             		; 	MOV	A,STK00                        	000059 2026		
mov	0x7, a              		; 	MOV	r0x1002,A                      	00005a 0207		
mov	a, 0x25             		; 	MOV	A,STK01                        	00005b 2025		
mov	0x8, a              		; 	MOV	r0x1003,A                      	00005c 0208		
;	.line	18; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\4_XC8M8632_EEPROM\FILE_EEPROM.C	E2PCON = 0x90;				//bit<7:4>:1001解锁EEPROM写操作
mov	a, @0x90            		; 	MOV	A,@0x90                        	00005d c090		
mov	0x1ca, a            		; 	MOV	_E2PCON,A                      	00005e 03ca		
;	.line	20; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\4_XC8M8632_EEPROM\FILE_EEPROM.C	TBRDL = reg_EEPADR;			//写地址
mov	a, 0x8              		; 	MOV	A,r0x1003                      	00005f 2008		
mov	0x187, a            		; 	MOV	_TBRDL,A                       	000060 0387		
;	.line	21; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\4_XC8M8632_EEPROM\FILE_EEPROM.C	E2PDATL	= reg_EEPDATL;		//写数据
mov	a, 0x7              		; 	MOV	A,r0x1002                      	000061 2007		
mov	0x1cb, a            		; 	MOV	_E2PDATL,A                     	000062 03cb		
;	.line	22; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\4_XC8M8632_EEPROM\FILE_EEPROM.C	E2PDATH = reg_EEPDATH;
mov	a, 0x6              		; 	MOV	A,r0x1001                      	000063 2006		
mov	0x1cc, a            		; 	MOV	_E2PDATH,A                     	000064 03cc		
;	.line	23; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\4_XC8M8632_EEPROM\FILE_EEPROM.C	E2PWREN = 1;				//写使能
bts	0x1ca, 0            		; 	BTS	_E2PCONbits,0                  	000065 51ca		
;	.line	24; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\4_XC8M8632_EEPROM\FILE_EEPROM.C	while(E2PWREN)				//防止写超时
jbts	0x1ca, 0           		; 	JBTS	_E2PCONbits,0                 	000066 71ca		
jmp	0x71                		; 	JMP	_00109_DS_                     	000067 a071		
;	.line	26; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\4_XC8M8632_EEPROM\FILE_EEPROM.C	if(reg_delay_count++ >= 50) 
mov	a, 0x10             		; 	MOV	A,_reg_delay_count             	000068 2010		
mov	0x6, a              		; 	MOV	r0x1001,A                      	000069 0206		
inc	0x10                		; 	INC	_reg_delay_count               	00006a 2a10		
mov	a, @0x32            		; 	MOV	A,@0x32                        	00006b c032		
sub	a, 0x6              		; 	SUB	A,r0x1001                      	00006c 0806		
jbts	0x183, 0           		; 	JBTS	STATUS,0                      	00006d 7183		
jmp	0x66                		; 	JMP	_00107_DS_                     	00006e a066		
;	.line	28; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\4_XC8M8632_EEPROM\FILE_EEPROM.C	reg_delay_count = 0;
clr	0x10                		; 	CLR	_reg_delay_count               	00006f 0610		
;	.line	29; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\4_XC8M8632_EEPROM\FILE_EEPROM.C	io_e2_err = 1;
bts	0x18a, 0x1          		; 	BTS	_PORT5bits,1                   	000070 538a		
;	.line	33; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\4_XC8M8632_EEPROM\FILE_EEPROM.C	reg_delay_count = 0;
clr	0x10                		; 	CLR	_reg_delay_count               	000071 0610		
;	.line	35; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\4_XC8M8632_EEPROM\FILE_EEPROM.C	}
ret                     		; 	RET	                               	000072 0082		
