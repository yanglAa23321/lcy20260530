jmp	0x91                		; 	jmp	_main                          	000000 a091		
;	.line	24; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\2_XC8M6600_TIMER\FILE_TIMER.C	__asm__("org 0x08");	//中断入口地址
;	.line	26; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\2_XC8M6600_TIMER\FILE_TIMER.C	if(TC0IF)				//bit0:TC0IF清0
jbts	0x1db, 0           		; 	JBTS	_INTF1bits,0                  	000008 71db		
jmp	0x1c                		; 	JMP	_00106_DS_                     	000009 a01c		
;	.line	28; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\2_XC8M6600_TIMER\FILE_TIMER.C	INTF1 = 0xfe;
mov	a, @0xfe            		; 	MOV	A,@0xfe                        	00000a c0fe		
mov	0x1db, a            		; 	MOV	_INTF1,A                       	00000b 03db		
;	.line	29; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\2_XC8M6600_TIMER\FILE_TIMER.C	TC0C += 156;
mov	a, @0x9c            		; 	MOV	A,@0x9c                        	00000c c09c		
add	0x1c1, a            		; 	ADD	_TC0C,A                        	00000d 1fc1		
;	.line	30; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\2_XC8M6600_TIMER\FILE_TIMER.C	PORT7_0 = !PORT7_0;
clr	0                   		; 	CLR	r0x1000                        	00000e 0600		
jbtc	0x18c, 0           		; 	JBTC	_PORT7bits,0                  	00000f 618c		
inc	0                   		; 	INC	r0x1000                        	000010 2a00		
mov	a, 0                		; 	MOV	A,r0x1000                      	000011 2000		
mov	a, @0               		; 	MOV	A,@0x00                        	000012 c000		
jbtc	0x183, 0x2         		; 	JBTC	STATUS,2                      	000013 6583		
mov	a, @0x1             		; 	MOV	A,@0x01                        	000014 c001		
mov	0, a                		; 	MOV	r0x1000,A                      	000015 0200		
mov	0x1, a              		; 	MOV	r0x1001,A                      	000016 0201		
rca	0                   		; 	RCA	r0x1000                        	000017 3000		
jbts	0x183, 0           		; 	JBTS	STATUS,0                      	000018 7183		
btc	0x18c, 0            		; 	BTC	_PORT7bits,0                   	000019 418c		
jbtc	0x183, 0           		; 	JBTC	STATUS,0                      	00001a 6183		
bts	0x18c, 0            		; 	BTS	_PORT7bits,0                   	00001b 518c		
;	.line	33; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\2_XC8M6600_TIMER\FILE_TIMER.C	if(TC1IF)				//bit1:TC1IF清0
jbts	0x1db, 0x1         		; 	JBTS	_INTF1bits,1                  	00001c 73db		
jmp	0x2e                		; 	JMP	_00108_DS_                     	00001d a02e		
;	.line	35; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\2_XC8M6600_TIMER\FILE_TIMER.C	INTF1 = 0xfd;
mov	a, @0xfd            		; 	MOV	A,@0xfd                        	00001e c0fd		
mov	0x1db, a            		; 	MOV	_INTF1,A                       	00001f 03db		
;	.line	36; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\2_XC8M6600_TIMER\FILE_TIMER.C	PORT7_1 = !PORT7_1;
clr	0                   		; 	CLR	r0x1000                        	000020 0600		
jbtc	0x18c, 0x1         		; 	JBTC	_PORT7bits,1                  	000021 638c		
inc	0                   		; 	INC	r0x1000                        	000022 2a00		
mov	a, 0                		; 	MOV	A,r0x1000                      	000023 2000		
mov	a, @0               		; 	MOV	A,@0x00                        	000024 c000		
jbtc	0x183, 0x2         		; 	JBTC	STATUS,2                      	000025 6583		
mov	a, @0x1             		; 	MOV	A,@0x01                        	000026 c001		
mov	0, a                		; 	MOV	r0x1000,A                      	000027 0200		
mov	0x1, a              		; 	MOV	r0x1001,A                      	000028 0201		
rca	0                   		; 	RCA	r0x1000                        	000029 3000		
jbts	0x183, 0           		; 	JBTS	STATUS,0                      	00002a 7183		
btc	0x18c, 0x1          		; 	BTC	_PORT7bits,1                   	00002b 438c		
jbtc	0x183, 0           		; 	JBTC	STATUS,0                      	00002c 6183		
bts	0x18c, 0x1          		; 	BTS	_PORT7bits,1                   	00002d 538c		
;	.line	39; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\2_XC8M6600_TIMER\FILE_TIMER.C	if(TC2IF)				//bit2:TC2IF清0
jbts	0x1db, 0x2         		; 	JBTS	_INTF1bits,2                  	00002e 75db		
jmp	0x40                		; 	JMP	_00110_DS_                     	00002f a040		
;	.line	41; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\2_XC8M6600_TIMER\FILE_TIMER.C	INTF1 = 0xfb;
mov	a, @0xfb            		; 	MOV	A,@0xfb                        	000030 c0fb		
mov	0x1db, a            		; 	MOV	_INTF1,A                       	000031 03db		
;	.line	42; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\2_XC8M6600_TIMER\FILE_TIMER.C	PORT5_2 = !PORT5_2;
clr	0                   		; 	CLR	r0x1000                        	000032 0600		
jbtc	0x18a, 0x2         		; 	JBTC	_PORT5bits,2                  	000033 658a		
inc	0                   		; 	INC	r0x1000                        	000034 2a00		
mov	a, 0                		; 	MOV	A,r0x1000                      	000035 2000		
mov	a, @0               		; 	MOV	A,@0x00                        	000036 c000		
jbtc	0x183, 0x2         		; 	JBTC	STATUS,2                      	000037 6583		
mov	a, @0x1             		; 	MOV	A,@0x01                        	000038 c001		
mov	0, a                		; 	MOV	r0x1000,A                      	000039 0200		
mov	0x1, a              		; 	MOV	r0x1001,A                      	00003a 0201		
rca	0                   		; 	RCA	r0x1000                        	00003b 3000		
jbts	0x183, 0           		; 	JBTS	STATUS,0                      	00003c 7183		
btc	0x18a, 0x2          		; 	BTC	_PORT5bits,2                   	00003d 458a		
jbtc	0x183, 0           		; 	JBTC	STATUS,0                      	00003e 6183		
bts	0x18a, 0x2          		; 	BTS	_PORT5bits,2                   	00003f 558a		
;	.line	45; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\2_XC8M6600_TIMER\FILE_TIMER.C	if(TC3IF)				//bit3:TC3IF清0
jbts	0x1db, 0x3         		; 	JBTS	_INTF1bits,3                  	000040 77db		
jmp	0x52                		; 	JMP	END_OF_INTERRUPT               	000041 a052		
;	.line	47; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\2_XC8M6600_TIMER\FILE_TIMER.C	INTF1 = 0xf7;
mov	a, @0xf7            		; 	MOV	A,@0xf7                        	000042 c0f7		
mov	0x1db, a            		; 	MOV	_INTF1,A                       	000043 03db		
;	.line	50; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\2_XC8M6600_TIMER\FILE_TIMER.C	PORT5_3 = !PORT5_3;
clr	0                   		; 	CLR	r0x1000                        	000044 0600		
jbtc	0x18a, 0x3         		; 	JBTC	_PORT5bits,3                  	000045 678a		
inc	0                   		; 	INC	r0x1000                        	000046 2a00		
mov	a, 0                		; 	MOV	A,r0x1000                      	000047 2000		
mov	a, @0               		; 	MOV	A,@0x00                        	000048 c000		
jbtc	0x183, 0x2         		; 	JBTC	STATUS,2                      	000049 6583		
mov	a, @0x1             		; 	MOV	A,@0x01                        	00004a c001		
mov	0, a                		; 	MOV	r0x1000,A                      	00004b 0200		
mov	0x1, a              		; 	MOV	r0x1001,A                      	00004c 0201		
rca	0                   		; 	RCA	r0x1000                        	00004d 3000		
jbts	0x183, 0           		; 	JBTS	STATUS,0                      	00004e 7183		
btc	0x18a, 0x3          		; 	BTC	_PORT5bits,3                   	00004f 478a		
jbtc	0x183, 0           		; 	JBTC	STATUS,0                      	000050 6183		
bts	0x18a, 0x3          		; 	BTS	_PORT5bits,3                   	000051 578a		
;	.line	52; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\2_XC8M6600_TIMER\FILE_TIMER.C	}
reti                    		; 	RETI	                              	000052 0083		
;	.line	130; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\2_XC8M6600_TIMER\FILE_TIMER.C	file_clrRam();			//清RAM
call	0x87               		; 	CALL	_file_clrRam                  	000091 8087		
;	.line	131; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\2_XC8M6600_TIMER\FILE_TIMER.C	file_init();			//io寄存器初始化
call	0x53               		; 	CALL	_file_init                    	000092 8053		
;	.line	132; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\2_XC8M6600_TIMER\FILE_TIMER.C	file_Timer();			//PWM设置
call	0x70               		; 	CALL	_file_Timer                   	000093 8070		
;	.line	133; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\2_XC8M6600_TIMER\FILE_TIMER.C	EI();					//打开总中断
ei                      		; 	ei	                                	000094 0080		
;	.line	136; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\2_XC8M6600_TIMER\FILE_TIMER.C	CWDT();
cwdt                    		; 	CWDT	                              	000095 0004		
;	.line	137; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\2_XC8M6600_TIMER\FILE_TIMER.C	NOP();
nop                     		; 	nop	                               	000096 0000		
;	.line	138; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\2_XC8M6600_TIMER\FILE_TIMER.C	NOP();
nop                     		; 	nop	                               	000097 0000		
jmp	0x95                		; 	JMP	_00134_DS_                     	000098 a095		
;	.line	140; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\2_XC8M6600_TIMER\FILE_TIMER.C	}
ret                     		; 	RET	                               	000099 0082		
;	.line	101; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\2_XC8M6600_TIMER\FILE_TIMER.C	TC0C = 156;				//(256-156)*4/16M*4=100us
mov	a, @0x9c            		; 	MOV	A,@0x9c                        	000070 c09c		
mov	0x1c1, a            		; 	MOV	_TC0C,A                        	000071 03c1		
;	.line	102; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\2_XC8M6600_TIMER\FILE_TIMER.C	TC0CON = 0x89;			//
mov	a, @0x89            		; 	MOV	A,@0x89                        	000072 c089		
mov	0x1c0, a            		; 	MOV	_TC0CON,A                      	000073 03c0		
;	.line	106; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\2_XC8M6600_TIMER\FILE_TIMER.C	TC1PRDL = 0xa0;			//PRD低8位 fa0=4000
mov	a, @0xa0            		; 	MOV	A,@0xa0                        	000074 c0a0		
mov	0x1b1, a            		; 	MOV	_TC1PRDL,A                     	000075 03b1		
;	.line	107; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\2_XC8M6600_TIMER\FILE_TIMER.C	TC1PRDTH = 0xf0;		//PRD高4位 4000*4*1/16M=1ms
mov	a, @0xf0            		; 	MOV	A,@0xf0                        	000076 c0f0		
mov	0x1b5, a            		; 	MOV	_TC1PRDTH,A                    	000077 03b5		
;	.line	108; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\2_XC8M6600_TIMER\FILE_TIMER.C	TC1CON = 0x89;			//bit4:0:Fosc  1:ILRC
mov	a, @0x89            		; 	MOV	A,@0x89                        	000078 c089		
mov	0x1b0, a            		; 	MOV	_TC1CON,A                      	000079 03b0		
;	.line	111; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\2_XC8M6600_TIMER\FILE_TIMER.C	TC2PRDL = 0xa0;			//PRD低8位
mov	a, @0xa0            		; 	MOV	A,@0xa0                        	00007a c0a0		
mov	0x1b9, a            		; 	MOV	_TC2PRDL,A                     	00007b 03b9		
;	.line	112; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\2_XC8M6600_TIMER\FILE_TIMER.C	TC2PRDTH = 0xf0;		//PRD高4位 4000*4*1/16M=1ms
mov	a, @0xf0            		; 	MOV	A,@0xf0                        	00007c c0f0		
mov	0x1bd, a            		; 	MOV	_TC2PRDTH,A                    	00007d 03bd		
;	.line	113; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\2_XC8M6600_TIMER\FILE_TIMER.C	TC2CON = 0x89;			//bit4:0:Fosc  1:ILRC
mov	a, @0x89            		; 	MOV	A,@0x89                        	00007e c089		
mov	0x1b8, a            		; 	MOV	_TC2CON,A                      	00007f 03b8		
;	.line	119; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\2_XC8M6600_TIMER\FILE_TIMER.C	TC3CH = 0x6;			//8bit:(256-6)*1/16M*16=250us
mov	a, @0x6             		; 	MOV	A,@0x06                        	000080 c006		
mov	0x1ca, a            		; 	MOV	_TC3CH,A                       	000081 03ca		
;	.line	120; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\2_XC8M6600_TIMER\FILE_TIMER.C	TC3CL = 0x18;			//计数低8位 64536=fc18
mov	a, @0x18            		; 	MOV	A,@0x18                        	000082 c018		
mov	0x1c9, a            		; 	MOV	_TC3CL,A                       	000083 03c9		
;	.line	121; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\2_XC8M6600_TIMER\FILE_TIMER.C	TC3CON = 0xab;			//bit7:1:enable  bit6:0:Fosc 1:ILRC
mov	a, @0xab            		; 	MOV	A,@0xab                        	000084 c0ab		
mov	0x1c8, a            		; 	MOV	_TC3CON,A                      	000085 03c8		
;	.line	124; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\2_XC8M6600_TIMER\FILE_TIMER.C	}
ret                     		; 	RET	                               	000086 0082		
;	.line	67; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\2_XC8M6600_TIMER\FILE_TIMER.C	DI();
di                      		; 	di	                                	000053 0081		
;	.line	68; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\2_XC8M6600_TIMER\FILE_TIMER.C	WDTCON = 0;				//close WDT
clr	0x1af               		; 	CLR	_WDTCON                        	000054 07af		
;	.line	69; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\2_XC8M6600_TIMER\FILE_TIMER.C	TC0CON = 0x0;			//bit5=0,P62为输出口
clr	0x1c0               		; 	CLR	_TC0CON                        	000055 07c0		
;	.line	70; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\2_XC8M6600_TIMER\FILE_TIMER.C	MTP_POWER = 1;
bts	0x186, 0x5          		; 	BTS	_TBRDHbits,5                   	000056 5b86		
;	.line	71; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\2_XC8M6600_TIMER\FILE_TIMER.C	VDD_POWER = 1;
bts	0x186, 0x4          		; 	BTS	_TBRDHbits,4                   	000057 5986		
;	.line	73; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\2_XC8M6600_TIMER\FILE_TIMER.C	PORT5 = 0x00;			//P5口输出低
clr	0x18a               		; 	CLR	_PORT5                         	000058 078a		
;	.line	74; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\2_XC8M6600_TIMER\FILE_TIMER.C	PORT6 = 0x00;			//P6
clr	0x18b               		; 	CLR	_PORT6                         	000059 078b		
;	.line	75; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\2_XC8M6600_TIMER\FILE_TIMER.C	PORT7 = 0x00;			//P7
clr	0x18c               		; 	CLR	_PORT7                         	00005a 078c		
;	.line	77; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\2_XC8M6600_TIMER\FILE_TIMER.C	P5CON = 0x00;			//P5口设为输出 0:out 1:in
clr	0x18d               		; 	CLR	_P5CON                         	00005b 078d		
;	.line	78; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\2_XC8M6600_TIMER\FILE_TIMER.C	P6CON = 0x00;			//P6
clr	0x18e               		; 	CLR	_P6CON                         	00005c 078e		
;	.line	79; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\2_XC8M6600_TIMER\FILE_TIMER.C	P7CON = 0x00;			//P7
clr	0x18f               		; 	CLR	_P7CON                         	00005d 078f		
;	.line	81; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\2_XC8M6600_TIMER\FILE_TIMER.C	P5PH = 0xff;			//P5上拉 0:enadle 
mov	a, @0xff            		; 	MOV	A,@0xff                        	00005e c0ff		
mov	0x190, a            		; 	MOV	_P5PH,A                        	00005f 0390		
;	.line	82; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\2_XC8M6600_TIMER\FILE_TIMER.C	P6PH = 0xff;			//P6
mov	a, @0xff            		; 	MOV	A,@0xff                        	000060 c0ff		
mov	0x191, a            		; 	MOV	_P6PH,A                        	000061 0391		
;	.line	83; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\2_XC8M6600_TIMER\FILE_TIMER.C	P7PH = 0xff;			//P7
mov	a, @0xff            		; 	MOV	A,@0xff                        	000062 c0ff		
mov	0x192, a            		; 	MOV	_P7PH,A                        	000063 0392		
;	.line	85; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\2_XC8M6600_TIMER\FILE_TIMER.C	P5PD = 0xff;			//P5下拉 0:enadle
mov	a, @0xff            		; 	MOV	A,@0xff                        	000064 c0ff		
mov	0x193, a            		; 	MOV	_P5PD,A                        	000065 0393		
;	.line	86; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\2_XC8M6600_TIMER\FILE_TIMER.C	P6PD = 0xff;			//P6
mov	a, @0xff            		; 	MOV	A,@0xff                        	000066 c0ff		
mov	0x194, a            		; 	MOV	_P6PD,A                        	000067 0394		
;	.line	87; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\2_XC8M6600_TIMER\FILE_TIMER.C	P7PD = 0xff;			//P7
mov	a, @0xff            		; 	MOV	A,@0xff                        	000068 c0ff		
mov	0x195, a            		; 	MOV	_P7PD,A                        	000069 0395		
;	.line	89; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\2_XC8M6600_TIMER\FILE_TIMER.C	INTE1 = 0x0f;			//TC3/2/1/0
mov	a, @0xf             		; 	MOV	A,@0x0f                        	00006a c00f		
mov	0x1d7, a            		; 	MOV	_INTE1,A                       	00006b 03d7		
;	.line	90; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\2_XC8M6600_TIMER\FILE_TIMER.C	INTE0 = 0x0;			//
clr	0x1d6               		; 	CLR	_INTE0                         	00006c 07d6		
;	.line	91; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\2_XC8M6600_TIMER\FILE_TIMER.C	INTF1 = 0;
clr	0x1db               		; 	CLR	_INTF1                         	00006d 07db		
;	.line	92; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\2_XC8M6600_TIMER\FILE_TIMER.C	INTF0 = 0;
clr	0x1da               		; 	CLR	_INTF0                         	00006e 07da		
;	.line	93; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\2_XC8M6600_TIMER\FILE_TIMER.C	}
ret                     		; 	RET	                               	00006f 0082		
;	.line	58; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\2_XC8M6600_TIMER\FILE_TIMER.C	for(RSR = 0x00;RSR < 0xFF;RSR++)	//清零 BANK0 RAM 
clr	0x180               		; 	CLR	_RSR                           	000087 0780		
mov	a, @0xff            		; 	MOV	A,@0xff                        	000088 c0ff		
sub	a, 0x180            		; 	SUB	A,_RSR                         	000089 0980		
jbtc	0x183, 0           		; 	JBTC	STATUS,0                      	00008a 6183		
jmp	0x8f                		; 	JMP	_00118_DS_                     	00008b a08f		
;	.line	59; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\2_XC8M6600_TIMER\FILE_TIMER.C	{IAR = 0;}
clr	0x1ff               		; 	CLR	_IAR                           	00008c 07ff		
;	.line	58; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\2_XC8M6600_TIMER\FILE_TIMER.C	for(RSR = 0x00;RSR < 0xFF;RSR++)	//清零 BANK0 RAM 
inc	0x180               		; 	INC	_RSR                           	00008d 2b80		
jmp	0x88                		; 	JMP	_00120_DS_                     	00008e a088		
;	.line	60; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\2_XC8M6600_TIMER\FILE_TIMER.C	IAR = 0;
clr	0x1ff               		; 	CLR	_IAR                           	00008f 07ff		
;	.line	61; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\2_XC8M6600_TIMER\FILE_TIMER.C	}
ret                     		; 	RET	                               	000090 0082		
