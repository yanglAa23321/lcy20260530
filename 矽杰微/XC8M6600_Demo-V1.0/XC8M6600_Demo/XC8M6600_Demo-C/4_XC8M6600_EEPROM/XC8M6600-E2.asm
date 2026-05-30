jmp	0x58                		; 	jmp	_main                          	000000 a058		
;	.line	26; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\4_XC8M6600_EEPROM\XC8M6600_MAIN.C	__asm__("org 0x08");	//中断入口地址
;	.line	28; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\4_XC8M6600_EEPROM\XC8M6600_MAIN.C	if(TC0IF)				//bit0:TC0IF清0
jbts	0x1db, 0           		; 	JBTS	_INTF1bits,0                  	000008 71db		
jmp	0x1c                		; 	JMP	END_OF_INTERRUPT               	000009 a01c		
;	.line	30; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\4_XC8M6600_EEPROM\XC8M6600_MAIN.C	INTF1 = 0xfe;
mov	a, @0xfe            		; 	MOV	A,@0xfe                        	00000a c0fe		
mov	0x1db, a            		; 	MOV	_INTF1,A                       	00000b 03db		
;	.line	31; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\4_XC8M6600_EEPROM\XC8M6600_MAIN.C	TC0C += 6;
mov	a, @0x6             		; 	MOV	A,@0x06                        	00000c c006		
add	0x1c1, a            		; 	ADD	_TC0C,A                        	00000d 1fc1		
;	.line	32; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\4_XC8M6600_EEPROM\XC8M6600_MAIN.C	bit_time_1ms = 1;
bts	0xa, 0x2            		; 	BTS	_flag_mode,2                   	00000e 540a		
;	.line	33; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\4_XC8M6600_EEPROM\XC8M6600_MAIN.C	PORT7_0 = !PORT7_0;
clr	0x3                 		; 	CLR	r0x1001                        	00000f 0603		
jbtc	0x18c, 0           		; 	JBTC	_PORT7bits,0                  	000010 618c		
inc	0x3                 		; 	INC	r0x1001                        	000011 2a03		
mov	a, 0x3              		; 	MOV	A,r0x1001                      	000012 2003		
mov	a, @0               		; 	MOV	A,@0x00                        	000013 c000		
jbtc	0x183, 0x2         		; 	JBTC	STATUS,2                      	000014 6583		
mov	a, @0x1             		; 	MOV	A,@0x01                        	000015 c001		
mov	0x3, a              		; 	MOV	r0x1001,A                      	000016 0203		
rca	0x3                 		; 	RCA	r0x1001                        	000017 3003		
jbts	0x183, 0           		; 	JBTS	STATUS,0                      	000018 7183		
btc	0x18c, 0            		; 	BTC	_PORT7bits,0                   	000019 418c		
jbtc	0x183, 0           		; 	JBTC	STATUS,0                      	00001a 6183		
bts	0x18c, 0            		; 	BTS	_PORT7bits,0                   	00001b 518c		
;	.line	35; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\4_XC8M6600_EEPROM\XC8M6600_MAIN.C	}
reti                    		; 	RETI	                              	00001c 0083		
;	.line	83; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\4_XC8M6600_EEPROM\XC8M6600_MAIN.C	file_clrRam();			//清RAM
call	0x7a               		; 	CALL	_file_clrRam                  	000058 807a		
;	.line	84; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\4_XC8M6600_EEPROM\XC8M6600_MAIN.C	file_init();			//io寄存器初始化
call	0x1d               		; 	CALL	_file_init                    	000059 801d		
;	.line	85; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\4_XC8M6600_EEPROM\XC8M6600_MAIN.C	EI();					//打开总中断
ei                      		; 	ei	                                	00005a 0080		
;	.line	88; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\4_XC8M6600_EEPROM\XC8M6600_MAIN.C	CWDT();	
cwdt                    		; 	CWDT	                              	00005b 0004		
;	.line	89; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\4_XC8M6600_EEPROM\XC8M6600_MAIN.C	if(!bit_W_en)		//写一次
jbtc	0xa, 0             		; 	JBTC	_flag_mode,0                  	00005c 600a		
jmp	0x6a                		; 	JMP	_00124_DS_                     	00005d a06a		
;	.line	91; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\4_XC8M6600_EEPROM\XC8M6600_MAIN.C	EEPROM_WRITE_BYTE(0xa5,0x5a,0x00);//0x00地址写入0xa55a
mov	a, @0               		; 	MOV	A,@0x00                        	00005e c000		
mov	0x25, a             		; 	MOV	STK01,A                        	00005f 0225		
mov	a, @0x5a            		; 	MOV	A,@0x5a                        	000060 c05a		
mov	0x26, a             		; 	MOV	STK00,A                        	000061 0226		
mov	a, @0xa5            		; 	MOV	A,@0xa5                        	000062 c0a5		
call	0x3d               		; 	CALL	_EEPROM_WRITE_BYTE            	000063 803d		
;	.line	92; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\4_XC8M6600_EEPROM\XC8M6600_MAIN.C	NOP();
nop                     		; 	nop	                               	000064 0000		
;	.line	93; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\4_XC8M6600_EEPROM\XC8M6600_MAIN.C	NOP();
nop                     		; 	nop	                               	000065 0000		
;	.line	94; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\4_XC8M6600_EEPROM\XC8M6600_MAIN.C	NOP();
nop                     		; 	nop	                               	000066 0000		
;	.line	95; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\4_XC8M6600_EEPROM\XC8M6600_MAIN.C	EEPROM_READ_BYTE(0x00);//读0x00地址数据，存入E2PDAT_READH/L
mov	a, @0               		; 	MOV	A,@0x00                        	000067 c000		
call	0x6e               		; 	CALL	_EEPROM_READ_BYTE             	000068 806e		
;	.line	96; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\4_XC8M6600_EEPROM\XC8M6600_MAIN.C	bit_W_en = 1;
bts	0xa, 0              		; 	BTS	_flag_mode,0                   	000069 500a		
;	.line	98; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\4_XC8M6600_EEPROM\XC8M6600_MAIN.C	NOP();
nop                     		; 	nop	                               	00006a 0000		
;	.line	99; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\4_XC8M6600_EEPROM\XC8M6600_MAIN.C	NOP();
nop                     		; 	nop	                               	00006b 0000		
jmp	0x5b                		; 	JMP	_00126_DS_                     	00006c a05b		
;	.line	101; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\4_XC8M6600_EEPROM\XC8M6600_MAIN.C	}
ret                     		; 	RET	                               	00006d 0082		
;	.line	50; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\4_XC8M6600_EEPROM\XC8M6600_MAIN.C	DI();
di                      		; 	di	                                	00001d 0081		
;	.line	51; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\4_XC8M6600_EEPROM\XC8M6600_MAIN.C	WDTCON = 0;				//close WDT
clr	0x1af               		; 	CLR	_WDTCON                        	00001e 07af		
;	.line	52; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\4_XC8M6600_EEPROM\XC8M6600_MAIN.C	MTP_POWER = 1;
bts	0x186, 0x5          		; 	BTS	_TBRDHbits,5                   	00001f 5b86		
;	.line	53; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\4_XC8M6600_EEPROM\XC8M6600_MAIN.C	VDD_POWER = 1;
bts	0x186, 0x4          		; 	BTS	_TBRDHbits,4                   	000020 5986		
;	.line	54; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\4_XC8M6600_EEPROM\XC8M6600_MAIN.C	TC0C = 6;				//(256-TC0C) * 1/Fcpu * TC0分频
mov	a, @0x6             		; 	MOV	A,@0x06                        	000021 c006		
mov	0x1c1, a            		; 	MOV	_TC0C,A                        	000022 03c1		
;	.line	55; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\4_XC8M6600_EEPROM\XC8M6600_MAIN.C	TC0CON = 0x8b;			//bit5=0,P62为输出口
mov	a, @0x8b            		; 	MOV	A,@0x8b                        	000023 c08b		
mov	0x1c0, a            		; 	MOV	_TC0CON,A                      	000024 03c0		
;	.line	57; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\4_XC8M6600_EEPROM\XC8M6600_MAIN.C	PORT5 = 0x00;			//P5口输出低
clr	0x18a               		; 	CLR	_PORT5                         	000025 078a		
;	.line	58; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\4_XC8M6600_EEPROM\XC8M6600_MAIN.C	PORT6 = 0x00;			//P6
clr	0x18b               		; 	CLR	_PORT6                         	000026 078b		
;	.line	59; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\4_XC8M6600_EEPROM\XC8M6600_MAIN.C	PORT7 = 0x00;			//P7
clr	0x18c               		; 	CLR	_PORT7                         	000027 078c		
;	.line	61; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\4_XC8M6600_EEPROM\XC8M6600_MAIN.C	P5CON = 0x00;			//P5口设为输出 0:out 1:in
clr	0x18d               		; 	CLR	_P5CON                         	000028 078d		
;	.line	62; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\4_XC8M6600_EEPROM\XC8M6600_MAIN.C	P6CON = 0x00;			//P6
clr	0x18e               		; 	CLR	_P6CON                         	000029 078e		
;	.line	63; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\4_XC8M6600_EEPROM\XC8M6600_MAIN.C	P7CON = 0x00;			//P7
clr	0x18f               		; 	CLR	_P7CON                         	00002a 078f		
;	.line	65; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\4_XC8M6600_EEPROM\XC8M6600_MAIN.C	P5PH = 0xff;			//P5上拉 0:enadle 
mov	a, @0xff            		; 	MOV	A,@0xff                        	00002b c0ff		
mov	0x190, a            		; 	MOV	_P5PH,A                        	00002c 0390		
;	.line	66; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\4_XC8M6600_EEPROM\XC8M6600_MAIN.C	P6PH = 0xff;			//P6
mov	a, @0xff            		; 	MOV	A,@0xff                        	00002d c0ff		
mov	0x191, a            		; 	MOV	_P6PH,A                        	00002e 0391		
;	.line	67; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\4_XC8M6600_EEPROM\XC8M6600_MAIN.C	P7PH = 0xff;			//P7
mov	a, @0xff            		; 	MOV	A,@0xff                        	00002f c0ff		
mov	0x192, a            		; 	MOV	_P7PH,A                        	000030 0392		
;	.line	69; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\4_XC8M6600_EEPROM\XC8M6600_MAIN.C	P5PD = 0xff;			//P5下拉 0:enadle
mov	a, @0xff            		; 	MOV	A,@0xff                        	000031 c0ff		
mov	0x193, a            		; 	MOV	_P5PD,A                        	000032 0393		
;	.line	70; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\4_XC8M6600_EEPROM\XC8M6600_MAIN.C	P6PD = 0xff;			//P6
mov	a, @0xff            		; 	MOV	A,@0xff                        	000033 c0ff		
mov	0x194, a            		; 	MOV	_P6PD,A                        	000034 0394		
;	.line	71; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\4_XC8M6600_EEPROM\XC8M6600_MAIN.C	P7PD = 0xff;			//P7
mov	a, @0xff            		; 	MOV	A,@0xff                        	000035 c0ff		
mov	0x195, a            		; 	MOV	_P7PD,A                        	000036 0395		
;	.line	73; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\4_XC8M6600_EEPROM\XC8M6600_MAIN.C	INTE1 = 0x01;			//bit0:TC0中断
mov	a, @0x1             		; 	MOV	A,@0x01                        	000037 c001		
mov	0x1d7, a            		; 	MOV	_INTE1,A                       	000038 03d7		
;	.line	74; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\4_XC8M6600_EEPROM\XC8M6600_MAIN.C	INTE0 = 0x0;			//
clr	0x1d6               		; 	CLR	_INTE0                         	000039 07d6		
;	.line	75; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\4_XC8M6600_EEPROM\XC8M6600_MAIN.C	INTF1 = 0;
clr	0x1db               		; 	CLR	_INTF1                         	00003a 07db		
;	.line	76; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\4_XC8M6600_EEPROM\XC8M6600_MAIN.C	INTF0 = 0;
clr	0x1da               		; 	CLR	_INTF0                         	00003b 07da		
;	.line	77; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\4_XC8M6600_EEPROM\XC8M6600_MAIN.C	}
ret                     		; 	RET	                               	00003c 0082		
;	.line	41; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\4_XC8M6600_EEPROM\XC8M6600_MAIN.C	for(RSR = 0x00;RSR < 0xFF;RSR++)	//清零 BANK0 RAM 
clr	0x180               		; 	CLR	_RSR                           	00007a 0780		
mov	a, @0xff            		; 	MOV	A,@0xff                        	00007b c0ff		
sub	a, 0x180            		; 	SUB	A,_RSR                         	00007c 0980		
jbtc	0x183, 0           		; 	JBTC	STATUS,0                      	00007d 6183		
jmp	0x82                		; 	JMP	_00112_DS_                     	00007e a082		
;	.line	42; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\4_XC8M6600_EEPROM\XC8M6600_MAIN.C	{IAR = 0;}
clr	0x1ff               		; 	CLR	_IAR                           	00007f 07ff		
;	.line	41; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\4_XC8M6600_EEPROM\XC8M6600_MAIN.C	for(RSR = 0x00;RSR < 0xFF;RSR++)	//清零 BANK0 RAM 
inc	0x180               		; 	INC	_RSR                           	000080 2b80		
jmp	0x7b                		; 	JMP	_00114_DS_                     	000081 a07b		
;	.line	43; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\4_XC8M6600_EEPROM\XC8M6600_MAIN.C	IAR = 0;
clr	0x1ff               		; 	CLR	_IAR                           	000082 07ff		
;	.line	44; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\4_XC8M6600_EEPROM\XC8M6600_MAIN.C	}
ret                     		; 	RET	                               	000083 0082		
;	.line	39; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\4_XC8M6600_EEPROM\FILE_EEPROM.C	void EEPROM_READ_BYTE(unsigned char reg_EEPADR)
mov	0x187, a            		; 	MOV	_TBRDL,A                       	00006e 0387		
;	.line	42; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\4_XC8M6600_EEPROM\FILE_EEPROM.C	E2PRDEN = 1;				//读使能
bts	0x1e0, 0x1          		; 	BTS	_E2PCONbits,1                  	00006f 53e0		
;	.line	43; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\4_XC8M6600_EEPROM\FILE_EEPROM.C	NOP();
nop                     		; 	nop	                               	000070 0000		
;	.line	44; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\4_XC8M6600_EEPROM\FILE_EEPROM.C	NOP();
nop                     		; 	nop	                               	000071 0000		
;	.line	45; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\4_XC8M6600_EEPROM\FILE_EEPROM.C	NOP();
nop                     		; 	nop	                               	000072 0000		
;	.line	46; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\4_XC8M6600_EEPROM\FILE_EEPROM.C	NOP();
nop                     		; 	nop	                               	000073 0000		
;	.line	47; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\4_XC8M6600_EEPROM\FILE_EEPROM.C	NOP();
nop                     		; 	nop	                               	000074 0000		
;	.line	48; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\4_XC8M6600_EEPROM\FILE_EEPROM.C	NOP();
nop                     		; 	nop	                               	000075 0000		
;	.line	52; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\4_XC8M6600_EEPROM\FILE_EEPROM.C	__endasm;
tbrd	0x4                		; 	TBRD	_E2PDAT_READH                 	000076 f604		
mov	0x5, a              		; 	MOV	_E2PDAT_READL,a                	000077 0205		
;	.line	53; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\4_XC8M6600_EEPROM\FILE_EEPROM.C	E2PRDEN = 0;
btc	0x1e0, 0x1          		; 	BTC	_E2PCONbits,1                  	000078 43e0		
;	.line	54; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\4_XC8M6600_EEPROM\FILE_EEPROM.C	}
ret                     		; 	RET	                               	000079 0082		
;	.line	16; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\4_XC8M6600_EEPROM\FILE_EEPROM.C	void EEPROM_WRITE_BYTE(unsigned char reg_EEPDATH,unsigned char reg_EEPDATL,unsigned char reg_EEPADR)
mov	0, a                		; 	MOV	r0x1001,A                      	00003d 0200		
mov	a, 0x26             		; 	MOV	A,STK00                        	00003e 2026		
mov	0x1, a              		; 	MOV	r0x1002,A                      	00003f 0201		
mov	a, 0x25             		; 	MOV	A,STK01                        	000040 2025		
mov	0x2, a              		; 	MOV	r0x1003,A                      	000041 0202		
;	.line	18; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\4_XC8M6600_EEPROM\FILE_EEPROM.C	E2PCON = 0x90;				//bit<7:4>:1001解锁EEPROM写操作
mov	a, @0x90            		; 	MOV	A,@0x90                        	000042 c090		
mov	0x1e0, a            		; 	MOV	_E2PCON,A                      	000043 03e0		
;	.line	20; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\4_XC8M6600_EEPROM\FILE_EEPROM.C	TBRDL = reg_EEPADR;			//写地址
mov	a, 0x2              		; 	MOV	A,r0x1003                      	000044 2002		
mov	0x187, a            		; 	MOV	_TBRDL,A                       	000045 0387		
;	.line	21; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\4_XC8M6600_EEPROM\FILE_EEPROM.C	E2PDATL	= reg_EEPDATL;		//写数据
mov	a, 0x1              		; 	MOV	A,r0x1002                      	000046 2001		
mov	0x1e1, a            		; 	MOV	_E2PDATL,A                     	000047 03e1		
;	.line	22; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\4_XC8M6600_EEPROM\FILE_EEPROM.C	E2PDATH = reg_EEPDATH;
mov	a, 0                		; 	MOV	A,r0x1001                      	000048 2000		
mov	0x1e2, a            		; 	MOV	_E2PDATH,A                     	000049 03e2		
;	.line	23; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\4_XC8M6600_EEPROM\FILE_EEPROM.C	E2PWREN = 1;				//写使能
bts	0x1e0, 0            		; 	BTS	_E2PCONbits,0                  	00004a 51e0		
;	.line	24; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\4_XC8M6600_EEPROM\FILE_EEPROM.C	while(E2PWREN)				//防止写超时
jbts	0x1e0, 0           		; 	JBTS	_E2PCONbits,0                 	00004b 71e0		
jmp	0x56                		; 	JMP	_00109_DS_                     	00004c a056		
;	.line	26; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\4_XC8M6600_EEPROM\FILE_EEPROM.C	if(reg_delay_count++ >= 50) 
mov	a, 0x9              		; 	MOV	A,_reg_delay_count             	00004d 2009		
mov	0, a                		; 	MOV	r0x1001,A                      	00004e 0200		
inc	0x9                 		; 	INC	_reg_delay_count               	00004f 2a09		
mov	a, @0x32            		; 	MOV	A,@0x32                        	000050 c032		
sub	a, 0                		; 	SUB	A,r0x1001                      	000051 0800		
jbts	0x183, 0           		; 	JBTS	STATUS,0                      	000052 7183		
jmp	0x4b                		; 	JMP	_00107_DS_                     	000053 a04b		
;	.line	28; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\4_XC8M6600_EEPROM\FILE_EEPROM.C	reg_delay_count = 0;
clr	0x9                 		; 	CLR	_reg_delay_count               	000054 0609		
;	.line	29; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\4_XC8M6600_EEPROM\FILE_EEPROM.C	PORT7_1 = 1;
bts	0x18c, 0x1          		; 	BTS	_PORT7bits,1                   	000055 538c		
;	.line	33; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\4_XC8M6600_EEPROM\FILE_EEPROM.C	reg_delay_count = 0;
clr	0x9                 		; 	CLR	_reg_delay_count               	000056 0609		
;	.line	35; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\4_XC8M6600_EEPROM\FILE_EEPROM.C	}
ret                     		; 	RET	                               	000057 0082		
