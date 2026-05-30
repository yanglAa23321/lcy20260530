jmp	0x4c                		; 	jmp	_main                          	000000 a04c		
;	.line	21; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\9_XC8M6600_CMP\XC8M6600_MAIN.C	__asm__("org 0x08");	//中断入口地址
;	.line	23; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\9_XC8M6600_CMP\XC8M6600_MAIN.C	if(TC0IF)				//bit0:TC0IF清0
jbts	0x1db, 0           		; 	JBTS	_INTF1bits,0                  	000008 71db		
jmp	0x1c                		; 	JMP	_00106_DS_                     	000009 a01c		
;	.line	25; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\9_XC8M6600_CMP\XC8M6600_MAIN.C	INTF1 = 0xfe;
mov	a, @0xfe            		; 	MOV	A,@0xfe                        	00000a c0fe		
mov	0x1db, a            		; 	MOV	_INTF1,A                       	00000b 03db		
;	.line	26; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\9_XC8M6600_CMP\XC8M6600_MAIN.C	TC0C += 6;
mov	a, @0x6             		; 	MOV	A,@0x06                        	00000c c006		
add	0x1c1, a            		; 	ADD	_TC0C,A                        	00000d 1fc1		
;	.line	27; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\9_XC8M6600_CMP\XC8M6600_MAIN.C	PORT7_0 = !PORT7_0;
clr	0                   		; 	CLR	r0x1001                        	00000e 0600		
jbtc	0x18c, 0           		; 	JBTC	_PORT7bits,0                  	00000f 618c		
inc	0                   		; 	INC	r0x1001                        	000010 2a00		
mov	a, 0                		; 	MOV	A,r0x1001                      	000011 2000		
mov	a, @0               		; 	MOV	A,@0x00                        	000012 c000		
jbtc	0x183, 0x2         		; 	JBTC	STATUS,2                      	000013 6583		
mov	a, @0x1             		; 	MOV	A,@0x01                        	000014 c001		
mov	0, a                		; 	MOV	r0x1001,A                      	000015 0200		
mov	0x1, a              		; 	MOV	r0x1002,A                      	000016 0201		
rca	0                   		; 	RCA	r0x1001                        	000017 3000		
jbts	0x183, 0           		; 	JBTS	STATUS,0                      	000018 7183		
btc	0x18c, 0            		; 	BTC	_PORT7bits,0                   	000019 418c		
jbtc	0x183, 0           		; 	JBTC	STATUS,0                      	00001a 6183		
bts	0x18c, 0            		; 	BTS	_PORT7bits,0                   	00001b 518c		
;	.line	30; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\9_XC8M6600_CMP\XC8M6600_MAIN.C	if(CMPIF)				//bit5:CMPIF清0
jbts	0x1da, 0x5         		; 	JBTS	_INTF0bits,5                  	00001c 7bda		
jmp	0x2e                		; 	JMP	END_OF_INTERRUPT               	00001d a02e		
;	.line	32; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\9_XC8M6600_CMP\XC8M6600_MAIN.C	INTF0 = 0xdf;
mov	a, @0xdf            		; 	MOV	A,@0xdf                        	00001e c0df		
mov	0x1da, a            		; 	MOV	_INTF0,A                       	00001f 03da		
;	.line	33; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\9_XC8M6600_CMP\XC8M6600_MAIN.C	PORT7_1 = !PORT7_1;
clr	0                   		; 	CLR	r0x1001                        	000020 0600		
jbtc	0x18c, 0x1         		; 	JBTC	_PORT7bits,1                  	000021 638c		
inc	0                   		; 	INC	r0x1001                        	000022 2a00		
mov	a, 0                		; 	MOV	A,r0x1001                      	000023 2000		
mov	a, @0               		; 	MOV	A,@0x00                        	000024 c000		
jbtc	0x183, 0x2         		; 	JBTC	STATUS,2                      	000025 6583		
mov	a, @0x1             		; 	MOV	A,@0x01                        	000026 c001		
mov	0, a                		; 	MOV	r0x1001,A                      	000027 0200		
mov	0x1, a              		; 	MOV	r0x1002,A                      	000028 0201		
rca	0                   		; 	RCA	r0x1001                        	000029 3000		
jbts	0x183, 0           		; 	JBTS	STATUS,0                      	00002a 7183		
btc	0x18c, 0x1          		; 	BTC	_PORT7bits,1                   	00002b 438c		
jbtc	0x183, 0           		; 	JBTC	STATUS,0                      	00002c 6183		
bts	0x18c, 0x1          		; 	BTS	_PORT7bits,1                   	00002d 538c		
;	.line	35; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\9_XC8M6600_CMP\XC8M6600_MAIN.C	}
reti                    		; 	RETI	                              	00002e 0083		
;	.line	83; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\9_XC8M6600_CMP\XC8M6600_MAIN.C	file_clrRam();			//清RAM
call	0x6c               		; 	CALL	_file_clrRam                  	00004c 806c		
;	.line	84; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\9_XC8M6600_CMP\XC8M6600_MAIN.C	file_init();			//io寄存器初始化
call	0x2f               		; 	CALL	_file_init                    	00004d 802f		
;	.line	85; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\9_XC8M6600_CMP\XC8M6600_MAIN.C	file_CMP();				//CMP初始化
call	0x60               		; 	CALL	_file_CMP                     	00004e 8060		
;	.line	86; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\9_XC8M6600_CMP\XC8M6600_MAIN.C	EI();					//打开总中断
ei                      		; 	ei	                                	00004f 0080		
;	.line	89; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\9_XC8M6600_CMP\XC8M6600_MAIN.C	CWDT();	
cwdt                    		; 	CWDT	                              	000050 0004		
;	.line	90; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\9_XC8M6600_CMP\XC8M6600_MAIN.C	if(CMPOUT)
jbts	0x1ea, 0x6         		; 	JBTS	_CMPCON0bits,6                	000051 7dea		
jmp	0x5b                		; 	JMP	_00128_DS_                     	000052 a05b		
;	.line	92; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\9_XC8M6600_CMP\XC8M6600_MAIN.C	count++;
inc	0x2                 		; 	INC	_count                         	000053 2a02		
;	.line	93; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\9_XC8M6600_CMP\XC8M6600_MAIN.C	if(count == 20)
mov	a, 0x2              		; 	MOV	A,_count                       	000054 2002		
xor	a, @0x14            		; 	XOR	A,@0x14                        	000055 d814		
jbts	0x183, 0x2         		; 	JBTS	STATUS,2                      	000056 7583		
jmp	0x5c                		; 	JMP	_00129_DS_                     	000057 a05c		
;	.line	95; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\9_XC8M6600_CMP\XC8M6600_MAIN.C	count = 0;
clr	0x2                 		; 	CLR	_count                         	000058 0602		
;	.line	96; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\9_XC8M6600_CMP\XC8M6600_MAIN.C	PORT5_3 = 1;
bts	0x18a, 0x3          		; 	BTS	_PORT5bits,3                   	000059 578a		
jmp	0x5c                		; 	JMP	_00129_DS_                     	00005a a05c		
;	.line	99; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\9_XC8M6600_CMP\XC8M6600_MAIN.C	else PORT5_3 = 0;
btc	0x18a, 0x3          		; 	BTC	_PORT5bits,3                   	00005b 478a		
;	.line	100; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\9_XC8M6600_CMP\XC8M6600_MAIN.C	NOP();
nop                     		; 	nop	                               	00005c 0000		
;	.line	101; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\9_XC8M6600_CMP\XC8M6600_MAIN.C	NOP();
nop                     		; 	nop	                               	00005d 0000		
jmp	0x50                		; 	JMP	_00131_DS_                     	00005e a050		
;	.line	103; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\9_XC8M6600_CMP\XC8M6600_MAIN.C	}
ret                     		; 	RET	                               	00005f 0082		
;	.line	50; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\9_XC8M6600_CMP\XC8M6600_MAIN.C	DI();
di                      		; 	di	                                	00002f 0081		
;	.line	51; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\9_XC8M6600_CMP\XC8M6600_MAIN.C	WDTCON = 0;				//close WDT
clr	0x1af               		; 	CLR	_WDTCON                        	000030 07af		
;	.line	52; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\9_XC8M6600_CMP\XC8M6600_MAIN.C	TC0CON = 0x00;			//bit5=0,P62为输出口
clr	0x1c0               		; 	CLR	_TC0CON                        	000031 07c0		
;	.line	53; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\9_XC8M6600_CMP\XC8M6600_MAIN.C	MTP_POWER = 1;
bts	0x186, 0x5          		; 	BTS	_TBRDHbits,5                   	000032 5b86		
;	.line	54; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\9_XC8M6600_CMP\XC8M6600_MAIN.C	VDD_POWER = 1;
bts	0x186, 0x4          		; 	BTS	_TBRDHbits,4                   	000033 5986		
;	.line	56; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\9_XC8M6600_CMP\XC8M6600_MAIN.C	PORT5 = 0x00;			//P5口输出低
clr	0x18a               		; 	CLR	_PORT5                         	000034 078a		
;	.line	57; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\9_XC8M6600_CMP\XC8M6600_MAIN.C	PORT6 = 0x00;			//P6
clr	0x18b               		; 	CLR	_PORT6                         	000035 078b		
;	.line	58; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\9_XC8M6600_CMP\XC8M6600_MAIN.C	PORT7 = 0x00;			//P7
clr	0x18c               		; 	CLR	_PORT7                         	000036 078c		
;	.line	60; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\9_XC8M6600_CMP\XC8M6600_MAIN.C	P5CON = 0x00;			//P5口设为输出 0:out 1:in 
clr	0x18d               		; 	CLR	_P5CON                         	000037 078d		
;	.line	61; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\9_XC8M6600_CMP\XC8M6600_MAIN.C	P6CON = 0x00;			//P6  
clr	0x18e               		; 	CLR	_P6CON                         	000038 078e		
;	.line	62; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\9_XC8M6600_CMP\XC8M6600_MAIN.C	P7CON = 0x00;			//P7
clr	0x18f               		; 	CLR	_P7CON                         	000039 078f		
;	.line	64; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\9_XC8M6600_CMP\XC8M6600_MAIN.C	P5PH = 0xff;			//P5上拉 0:enadle 
mov	a, @0xff            		; 	MOV	A,@0xff                        	00003a c0ff		
mov	0x190, a            		; 	MOV	_P5PH,A                        	00003b 0390		
;	.line	65; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\9_XC8M6600_CMP\XC8M6600_MAIN.C	P6PH = 0xff;			//P6
mov	a, @0xff            		; 	MOV	A,@0xff                        	00003c c0ff		
mov	0x191, a            		; 	MOV	_P6PH,A                        	00003d 0391		
;	.line	66; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\9_XC8M6600_CMP\XC8M6600_MAIN.C	P7PH = 0xff;			//P7
mov	a, @0xff            		; 	MOV	A,@0xff                        	00003e c0ff		
mov	0x192, a            		; 	MOV	_P7PH,A                        	00003f 0392		
;	.line	68; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\9_XC8M6600_CMP\XC8M6600_MAIN.C	P5PD = 0xff;			//P5下拉 0:enadle
mov	a, @0xff            		; 	MOV	A,@0xff                        	000040 c0ff		
mov	0x193, a            		; 	MOV	_P5PD,A                        	000041 0393		
;	.line	69; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\9_XC8M6600_CMP\XC8M6600_MAIN.C	P6PD = 0xff;			//P6
mov	a, @0xff            		; 	MOV	A,@0xff                        	000042 c0ff		
mov	0x194, a            		; 	MOV	_P6PD,A                        	000043 0394		
;	.line	70; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\9_XC8M6600_CMP\XC8M6600_MAIN.C	P7PD = 0xff;			//P7
mov	a, @0xff            		; 	MOV	A,@0xff                        	000044 c0ff		
mov	0x195, a            		; 	MOV	_P7PD,A                        	000045 0395		
;	.line	72; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\9_XC8M6600_CMP\XC8M6600_MAIN.C	INTE1 = 0x00;			//
clr	0x1d7               		; 	CLR	_INTE1                         	000046 07d7		
;	.line	73; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\9_XC8M6600_CMP\XC8M6600_MAIN.C	INTE0 = 0x20;			//CMP
mov	a, @0x20            		; 	MOV	A,@0x20                        	000047 c020		
mov	0x1d6, a            		; 	MOV	_INTE0,A                       	000048 03d6		
;	.line	74; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\9_XC8M6600_CMP\XC8M6600_MAIN.C	INTF1 = 0;
clr	0x1db               		; 	CLR	_INTF1                         	000049 07db		
;	.line	75; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\9_XC8M6600_CMP\XC8M6600_MAIN.C	INTF0 = 0;
clr	0x1da               		; 	CLR	_INTF0                         	00004a 07da		
;	.line	76; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\9_XC8M6600_CMP\XC8M6600_MAIN.C	}
ret                     		; 	RET	                               	00004b 0082		
;	.line	41; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\9_XC8M6600_CMP\XC8M6600_MAIN.C	for(RSR = 0x00;RSR < 0xFF;RSR++)	//清零 BANK0 RAM 
clr	0x180               		; 	CLR	_RSR                           	00006c 0780		
mov	a, @0xff            		; 	MOV	A,@0xff                        	00006d c0ff		
sub	a, 0x180            		; 	SUB	A,_RSR                         	00006e 0980		
jbtc	0x183, 0           		; 	JBTC	STATUS,0                      	00006f 6183		
jmp	0x74                		; 	JMP	_00114_DS_                     	000070 a074		
;	.line	42; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\9_XC8M6600_CMP\XC8M6600_MAIN.C	{IAR = 0;}
clr	0x1ff               		; 	CLR	_IAR                           	000071 07ff		
;	.line	41; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\9_XC8M6600_CMP\XC8M6600_MAIN.C	for(RSR = 0x00;RSR < 0xFF;RSR++)	//清零 BANK0 RAM 
inc	0x180               		; 	INC	_RSR                           	000072 2b80		
jmp	0x6d                		; 	JMP	_00116_DS_                     	000073 a06d		
;	.line	43; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\9_XC8M6600_CMP\XC8M6600_MAIN.C	IAR = 0;
clr	0x1ff               		; 	CLR	_IAR                           	000074 07ff		
;	.line	44; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\9_XC8M6600_CMP\XC8M6600_MAIN.C	}
ret                     		; 	RET	                               	000075 0082		
;	.line	80; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\9_XC8M6600_CMP\FILE_CMP.C	P5CON = 0x04;		//0:out   1:in
mov	a, @0x4             		; 	MOV	A,@0x04                        	000060 c004		
mov	0x18d, a            		; 	MOV	_P5CON,A                       	000061 038d		
;	.line	81; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\9_XC8M6600_CMP\FILE_CMP.C	P5AE = 0x04;		//模拟口	
mov	a, @0x4             		; 	MOV	A,@0x04                        	000062 c004		
mov	0x1a0, a            		; 	MOV	_P5AE,A                        	000063 03a0		
;	.line	82; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\9_XC8M6600_CMP\FILE_CMP.C	DACON = 0xe0;		//bit7:DAC使能
mov	a, @0xe0            		; 	MOV	A,@0xe0                        	000064 c0e0		
mov	0x1a5, a            		; 	MOV	_DACON,A                       	000065 03a5		
;	.line	85; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\9_XC8M6600_CMP\FILE_CMP.C	VREFCAL = 0x00;		//调整电压1.2V~4.9V
clr	0x1ac               		; 	CLR	_VREFCAL                       	000066 07ac		
;	.line	86; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\9_XC8M6600_CMP\FILE_CMP.C	CMPCON0 = 0x87;		//CMP使能与分压设置
mov	a, @0x87            		; 	MOV	A,@0x87                        	000067 c087		
mov	0x1ea, a            		; 	MOV	_CMPCON0,A                     	000068 03ea		
;	.line	87; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\9_XC8M6600_CMP\FILE_CMP.C	CMPCON1 = 0x50;		//bit7:比较结果取反 0:不取反  1:取反
mov	a, @0x50            		; 	MOV	A,@0x50                        	000069 c050		
mov	0x1eb, a            		; 	MOV	_CMPCON1,A                     	00006a 03eb		
;	.line	132; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\9_XC8M6600_CMP\FILE_CMP.C	}
ret                     		; 	RET	                               	00006b 0082		
