jmp	0x6e                		; 	jmp	_main                          	000000 a06e		
;	.line	23; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\9_XC8M8632_EXINT\FILE_EX.C	__asm__("org 0x08");	//中断入口地址
;	.line	25; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\9_XC8M8632_EXINT\FILE_EX.C	if(TC0IF)				//bit0:TC0IF清0
jbts	0x1db, 0           		; 	JBTS	_INTF1bits,0                  	000008 71db		
jmp	0x1c                		; 	JMP	_00106_DS_                     	000009 a01c		
;	.line	27; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\9_XC8M8632_EXINT\FILE_EX.C	INTF1 = 0xfe;
mov	a, @0xfe            		; 	MOV	A,@0xfe                        	00000a c0fe		
mov	0x1db, a            		; 	MOV	_INTF1,A                       	00000b 03db		
;	.line	28; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\9_XC8M8632_EXINT\FILE_EX.C	TC0C += data_tc0;
mov	a, @0x9c            		; 	MOV	A,@0x9c                        	00000c c09c		
add	0x185, a            		; 	ADD	_TC0C,A                        	00000d 1f85		
;	.line	29; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\9_XC8M8632_EXINT\FILE_EX.C	PORT5_1 = !PORT5_1;
clr	0                   		; 	CLR	r0x1000                        	00000e 0600		
jbtc	0x18a, 0x1         		; 	JBTC	_PORT5bits,1                  	00000f 638a		
inc	0                   		; 	INC	r0x1000                        	000010 2a00		
mov	a, 0                		; 	MOV	A,r0x1000                      	000011 2000		
mov	a, @0               		; 	MOV	A,@0x00                        	000012 c000		
jbtc	0x183, 0x2         		; 	JBTC	STATUS,2                      	000013 6583		
mov	a, @0x1             		; 	MOV	A,@0x01                        	000014 c001		
mov	0, a                		; 	MOV	r0x1000,A                      	000015 0200		
mov	0x1, a              		; 	MOV	r0x1001,A                      	000016 0201		
rca	0                   		; 	RCA	r0x1000                        	000017 3000		
jbts	0x183, 0           		; 	JBTS	STATUS,0                      	000018 7183		
btc	0x18a, 0x1          		; 	BTC	_PORT5bits,1                   	000019 438a		
jbtc	0x183, 0           		; 	JBTC	STATUS,0                      	00001a 6183		
bts	0x18a, 0x1          		; 	BTS	_PORT5bits,1                   	00001b 538a		
;	.line	32; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\9_XC8M8632_EXINT\FILE_EX.C	if(INT0IF)				//bit3:INT0IF清0
jbts	0x1da, 0x3         		; 	JBTS	_INTF0bits,3                  	00001c 77da		
jmp	0x2e                		; 	JMP	_00108_DS_                     	00001d a02e		
;	.line	34; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\9_XC8M8632_EXINT\FILE_EX.C	INTF0 = 0xf7;
mov	a, @0xf7            		; 	MOV	A,@0xf7                        	00001e c0f7		
mov	0x1da, a            		; 	MOV	_INTF0,A                       	00001f 03da		
;	.line	35; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\9_XC8M8632_EXINT\FILE_EX.C	PORT5_2 = !PORT5_2;
clr	0                   		; 	CLR	r0x1000                        	000020 0600		
jbtc	0x18a, 0x2         		; 	JBTC	_PORT5bits,2                  	000021 658a		
inc	0                   		; 	INC	r0x1000                        	000022 2a00		
mov	a, 0                		; 	MOV	A,r0x1000                      	000023 2000		
mov	a, @0               		; 	MOV	A,@0x00                        	000024 c000		
jbtc	0x183, 0x2         		; 	JBTC	STATUS,2                      	000025 6583		
mov	a, @0x1             		; 	MOV	A,@0x01                        	000026 c001		
mov	0, a                		; 	MOV	r0x1000,A                      	000027 0200		
mov	0x1, a              		; 	MOV	r0x1001,A                      	000028 0201		
rca	0                   		; 	RCA	r0x1000                        	000029 3000		
jbts	0x183, 0           		; 	JBTS	STATUS,0                      	00002a 7183		
btc	0x18a, 0x2          		; 	BTC	_PORT5bits,2                   	00002b 458a		
jbtc	0x183, 0           		; 	JBTC	STATUS,0                      	00002c 6183		
bts	0x18a, 0x2          		; 	BTS	_PORT5bits,2                   	00002d 558a		
;	.line	38; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\9_XC8M8632_EXINT\FILE_EX.C	if(INT1IF)				//bit4:INT1IF清0
jbts	0x1da, 0x4         		; 	JBTS	_INTF0bits,4                  	00002e 79da		
jmp	0x40                		; 	JMP	END_OF_INTERRUPT               	00002f a040		
;	.line	40; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\9_XC8M8632_EXINT\FILE_EX.C	INTF0 = 0xef;
mov	a, @0xef            		; 	MOV	A,@0xef                        	000030 c0ef		
mov	0x1da, a            		; 	MOV	_INTF0,A                       	000031 03da		
;	.line	41; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\9_XC8M8632_EXINT\FILE_EX.C	PORT5_3 = !PORT5_3;
clr	0                   		; 	CLR	r0x1000                        	000032 0600		
jbtc	0x18a, 0x3         		; 	JBTC	_PORT5bits,3                  	000033 678a		
inc	0                   		; 	INC	r0x1000                        	000034 2a00		
mov	a, 0                		; 	MOV	A,r0x1000                      	000035 2000		
mov	a, @0               		; 	MOV	A,@0x00                        	000036 c000		
jbtc	0x183, 0x2         		; 	JBTC	STATUS,2                      	000037 6583		
mov	a, @0x1             		; 	MOV	A,@0x01                        	000038 c001		
mov	0, a                		; 	MOV	r0x1000,A                      	000039 0200		
mov	0x1, a              		; 	MOV	r0x1001,A                      	00003a 0201		
rca	0                   		; 	RCA	r0x1000                        	00003b 3000		
jbts	0x183, 0           		; 	JBTS	STATUS,0                      	00003c 7183		
btc	0x18a, 0x3          		; 	BTC	_PORT5bits,3                   	00003d 478a		
jbtc	0x183, 0           		; 	JBTC	STATUS,0                      	00003e 6183		
bts	0x18a, 0x3          		; 	BTS	_PORT5bits,3                   	00003f 578a		
;	.line	43; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\9_XC8M8632_EXINT\FILE_EX.C	}
reti                    		; 	RETI	                              	000040 0083		
;	.line	102; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\9_XC8M8632_EXINT\FILE_EX.C	file_clrRam();			//清RAM
call	0x64               		; 	CALL	_file_clrRam                  	00006e 8064		
;	.line	103; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\9_XC8M8632_EXINT\FILE_EX.C	file_init();			//io寄存器初始化
call	0x41               		; 	CALL	_file_init                    	00006f 8041		
;	.line	104; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\9_XC8M8632_EXINT\FILE_EX.C	file_INT();				//中断设置
call	0x57               		; 	CALL	_file_INT                     	000070 8057		
;	.line	105; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\9_XC8M8632_EXINT\FILE_EX.C	EI();					//打开总中断
ei                      		; 	ei	                                	000071 0080		
;	.line	108; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\9_XC8M8632_EXINT\FILE_EX.C	CWDT();
cwdt                    		; 	CWDT	                              	000072 0004		
;	.line	109; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\9_XC8M8632_EXINT\FILE_EX.C	NOP();
nop                     		; 	nop	                               	000073 0000		
;	.line	110; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\9_XC8M8632_EXINT\FILE_EX.C	NOP();
nop                     		; 	nop	                               	000074 0000		
jmp	0x72                		; 	JMP	_00132_DS_                     	000075 a072		
;	.line	112; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\9_XC8M8632_EXINT\FILE_EX.C	}
ret                     		; 	RET	                               	000076 0082		
;	.line	86; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\9_XC8M8632_EXINT\FILE_EX.C	TC0C = data_tc0;		//(256-156)*4/16M*4=100us
mov	a, @0x9c            		; 	MOV	A,@0x9c                        	000057 c09c		
mov	0x185, a            		; 	MOV	_TC0C,A                        	000058 0385		
;	.line	87; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\9_XC8M8632_EXINT\FILE_EX.C	TC0CON = 0x89;			//bit<5:4>:01-ILRC时钟源
mov	a, @0x89            		; 	MOV	A,@0x89                        	000059 c089		
mov	0x184, a            		; 	MOV	_TC0CON,A                      	00005a 0384		
;	.line	89; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\9_XC8M8632_EXINT\FILE_EX.C	EXINTCON = 0xf0;		//bit<7:6>:EXINT1模式 00:禁止 01:上升沿 10:下降沿 11:电平触发
mov	a, @0xf0            		; 	MOV	A,@0xf0                        	00005b c0f0		
mov	0x1ae, a            		; 	MOV	_EXINTCON,A                    	00005c 03ae		
;	.line	92; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\9_XC8M8632_EXINT\FILE_EX.C	INTE1 = 0x01;			//bit0:TC0
mov	a, @0x1             		; 	MOV	A,@0x01                        	00005d c001		
mov	0x1d7, a            		; 	MOV	_INTE1,A                       	00005e 03d7		
;	.line	93; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\9_XC8M8632_EXINT\FILE_EX.C	INTE0 = 0x18;			//bit4:INT1 bit3:INT0
mov	a, @0x18            		; 	MOV	A,@0x18                        	00005f c018		
mov	0x1d6, a            		; 	MOV	_INTE0,A                       	000060 03d6		
;	.line	94; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\9_XC8M8632_EXINT\FILE_EX.C	INTF1 = 0;
clr	0x1db               		; 	CLR	_INTF1                         	000061 07db		
;	.line	95; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\9_XC8M8632_EXINT\FILE_EX.C	INTF0 = 0;
clr	0x1da               		; 	CLR	_INTF0                         	000062 07da		
;	.line	96; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\9_XC8M8632_EXINT\FILE_EX.C	}
ret                     		; 	RET	                               	000063 0082		
;	.line	58; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\9_XC8M8632_EXINT\FILE_EX.C	DI();
di                      		; 	di	                                	000041 0081		
;	.line	59; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\9_XC8M8632_EXINT\FILE_EX.C	WDTCON = 0;				//close WDT
clr	0x1af               		; 	CLR	_WDTCON                        	000042 07af		
;	.line	60; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\9_XC8M8632_EXINT\FILE_EX.C	TC0CON = 0x0;			//bit5=0,P62为输出口
clr	0x184               		; 	CLR	_TC0CON                        	000043 0784		
;	.line	62; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\9_XC8M8632_EXINT\FILE_EX.C	PORT5 = 0x00;			//P5口输出低
clr	0x18a               		; 	CLR	_PORT5                         	000044 078a		
;	.line	63; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\9_XC8M8632_EXINT\FILE_EX.C	PORT6 = 0x00;			//P6
clr	0x18b               		; 	CLR	_PORT6                         	000045 078b		
;	.line	65; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\9_XC8M8632_EXINT\FILE_EX.C	P5CON = 0x01;			//P5口设为输出 0:out 1:in 50in
mov	a, @0x1             		; 	MOV	A,@0x01                        	000046 c001		
mov	0x18d, a            		; 	MOV	_P5CON,A                       	000047 038d		
;	.line	66; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\9_XC8M8632_EXINT\FILE_EX.C	P6CON = 0x01;			//P6 60in
mov	a, @0x1             		; 	MOV	A,@0x01                        	000048 c001		
mov	0x18e, a            		; 	MOV	_P6CON,A                       	000049 038e		
;	.line	68; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\9_XC8M8632_EXINT\FILE_EX.C	P5PH = 0xff;			//P5上拉 0:enadle 
mov	a, @0xff            		; 	MOV	A,@0xff                        	00004a c0ff		
mov	0x190, a            		; 	MOV	_P5PH,A                        	00004b 0390		
;	.line	69; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\9_XC8M8632_EXINT\FILE_EX.C	P6PH = 0xff;			//P6
mov	a, @0xff            		; 	MOV	A,@0xff                        	00004c c0ff		
mov	0x191, a            		; 	MOV	_P6PH,A                        	00004d 0391		
;	.line	71; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\9_XC8M8632_EXINT\FILE_EX.C	P5PD = 0xff;			//P5下拉 0:enadle
mov	a, @0xff            		; 	MOV	A,@0xff                        	00004e c0ff		
mov	0x193, a            		; 	MOV	_P5PD,A                        	00004f 0393		
;	.line	72; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\9_XC8M8632_EXINT\FILE_EX.C	P6PD = 0xff;			//P6
mov	a, @0xff            		; 	MOV	A,@0xff                        	000050 c0ff		
mov	0x194, a            		; 	MOV	_P6PD,A                        	000051 0394		
;	.line	74; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\9_XC8M8632_EXINT\FILE_EX.C	INTE1 = 0x00;			//
clr	0x1d7               		; 	CLR	_INTE1                         	000052 07d7		
;	.line	75; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\9_XC8M8632_EXINT\FILE_EX.C	INTE0 = 0x0;			//
clr	0x1d6               		; 	CLR	_INTE0                         	000053 07d6		
;	.line	76; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\9_XC8M8632_EXINT\FILE_EX.C	INTF1 = 0;
clr	0x1db               		; 	CLR	_INTF1                         	000054 07db		
;	.line	77; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\9_XC8M8632_EXINT\FILE_EX.C	INTF0 = 0;
clr	0x1da               		; 	CLR	_INTF0                         	000055 07da		
;	.line	78; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\9_XC8M8632_EXINT\FILE_EX.C	}
ret                     		; 	RET	                               	000056 0082		
;	.line	49; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\9_XC8M8632_EXINT\FILE_EX.C	for(RSR = 0x00;RSR < 0xAF;RSR++)	//清零 BANK0 RAM 
clr	0x180               		; 	CLR	_RSR                           	000064 0780		
mov	a, @0xaf            		; 	MOV	A,@0xaf                        	000065 c0af		
sub	a, 0x180            		; 	SUB	A,_RSR                         	000066 0980		
jbtc	0x183, 0           		; 	JBTC	STATUS,0                      	000067 6183		
jmp	0x6c                		; 	JMP	_00116_DS_                     	000068 a06c		
;	.line	50; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\9_XC8M8632_EXINT\FILE_EX.C	{IAR = 0;}
clr	0x1ff               		; 	CLR	_IAR                           	000069 07ff		
;	.line	49; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\9_XC8M8632_EXINT\FILE_EX.C	for(RSR = 0x00;RSR < 0xAF;RSR++)	//清零 BANK0 RAM 
inc	0x180               		; 	INC	_RSR                           	00006a 2b80		
jmp	0x65                		; 	JMP	_00118_DS_                     	00006b a065		
;	.line	51; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\9_XC8M8632_EXINT\FILE_EX.C	IAR = 0;
clr	0x1ff               		; 	CLR	_IAR                           	00006c 07ff		
;	.line	52; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\9_XC8M8632_EXINT\FILE_EX.C	}
ret                     		; 	RET	                               	00006d 0082		
