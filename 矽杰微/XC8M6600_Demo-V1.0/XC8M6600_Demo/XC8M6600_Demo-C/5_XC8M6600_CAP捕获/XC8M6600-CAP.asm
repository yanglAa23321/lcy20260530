jmp	0x145               		; 	jmp	_main                          	000000 a145		
;	.line	27; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\5_XC8M6600_CAP捕获\XC8M6600_MAIN.C	__asm__("org 0x08");	//中断入口地址
;	.line	29; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\5_XC8M6600_CAP捕获\XC8M6600_MAIN.C	if(TC0IF)				//bit0:TC0IF清0
jbts	0x1db, 0           		; 	JBTS	_INTF1bits,0                  	000008 71db		
jmp	0x1a                		; 	JMP	_00106_DS_                     	000009 a01a		
;	.line	31; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\5_XC8M6600_CAP捕获\XC8M6600_MAIN.C	INTF1 = 0xfe;
mov	a, @0xfe            		; 	MOV	A,@0xfe                        	00000a c0fe		
mov	0x1db, a            		; 	MOV	_INTF1,A                       	00000b 03db		
;	.line	32; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\5_XC8M6600_CAP捕获\XC8M6600_MAIN.C	PORT5_1 = !PORT5_1;		
clr	0xc                 		; 	CLR	r0x1005                        	00000c 060c		
jbtc	0x18a, 0x1         		; 	JBTC	_PORT5bits,1                  	00000d 638a		
inc	0xc                 		; 	INC	r0x1005                        	00000e 2a0c		
mov	a, 0xc              		; 	MOV	A,r0x1005                      	00000f 200c		
mov	a, @0               		; 	MOV	A,@0x00                        	000010 c000		
jbtc	0x183, 0x2         		; 	JBTC	STATUS,2                      	000011 6583		
mov	a, @0x1             		; 	MOV	A,@0x01                        	000012 c001		
mov	0xc, a              		; 	MOV	r0x1005,A                      	000013 020c		
mov	0xd, a              		; 	MOV	r0x1006,A                      	000014 020d		
rca	0xc                 		; 	RCA	r0x1005                        	000015 300c		
jbts	0x183, 0           		; 	JBTS	STATUS,0                      	000016 7183		
btc	0x18a, 0x1          		; 	BTC	_PORT5bits,1                   	000017 438a		
jbtc	0x183, 0           		; 	JBTC	STATUS,0                      	000018 6183		
bts	0x18a, 0x1          		; 	BTS	_PORT5bits,1                   	000019 538a		
;	.line	35; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\5_XC8M6600_CAP捕获\XC8M6600_MAIN.C	if(EX0IF)					//bit3:EX0IF清0
jbts	0x1da, 0x3         		; 	JBTS	_INTF0bits,3                  	00001a 77da		
jmp	0x34                		; 	JMP	_00108_DS_                     	00001b a034		
;	.line	37; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\5_XC8M6600_CAP捕获\XC8M6600_MAIN.C	INTF0 = 0xf7;
mov	a, @0xf7            		; 	MOV	A,@0xf7                        	00001c c0f7		
mov	0x1da, a            		; 	MOV	_INTF0,A                       	00001d 03da		
;	.line	38; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\5_XC8M6600_CAP捕获\XC8M6600_MAIN.C	PORT7_0 = !PORT7_0;
clr	0xc                 		; 	CLR	r0x1005                        	00001e 060c		
jbtc	0x18c, 0           		; 	JBTC	_PORT7bits,0                  	00001f 618c		
inc	0xc                 		; 	INC	r0x1005                        	000020 2a0c		
mov	a, 0xc              		; 	MOV	A,r0x1005                      	000021 200c		
mov	a, @0               		; 	MOV	A,@0x00                        	000022 c000		
jbtc	0x183, 0x2         		; 	JBTC	STATUS,2                      	000023 6583		
mov	a, @0x1             		; 	MOV	A,@0x01                        	000024 c001		
mov	0xc, a              		; 	MOV	r0x1005,A                      	000025 020c		
mov	0xd, a              		; 	MOV	r0x1006,A                      	000026 020d		
rca	0xc                 		; 	RCA	r0x1005                        	000027 300c		
jbts	0x183, 0           		; 	JBTS	STATUS,0                      	000028 7183		
btc	0x18c, 0            		; 	BTC	_PORT7bits,0                   	000029 418c		
jbtc	0x183, 0           		; 	JBTC	STATUS,0                      	00002a 6183		
bts	0x18c, 0            		; 	BTS	_PORT7bits,0                   	00002b 518c		
;	.line	39; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\5_XC8M6600_CAP捕获\XC8M6600_MAIN.C	reg_DatBuff_L1 = TPRE;	//TC0低8位
mov	a, 0x1ad            		; 	MOV	A,_TPRE                        	00002c 21ad		
mov	0x1a, a             		; 	MOV	_reg_DatBuff_L1,A              	00002d 021a		
;	.line	40; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\5_XC8M6600_CAP捕获\XC8M6600_MAIN.C	reg_DatBuff_H1 = TC0C;	//TC0高8位
mov	a, 0x1c1            		; 	MOV	A,_TC0C                        	00002e 21c1		
mov	0x1b, a             		; 	MOV	_reg_DatBuff_H1,A              	00002f 021b		
;	.line	42; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\5_XC8M6600_CAP捕获\XC8M6600_MAIN.C	bit_capture1 = 1;		//捕获标志位
bts	0x27, 0             		; 	BTS	_flag_mode,0                   	000030 5027		
;	.line	44; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\5_XC8M6600_CAP捕获\XC8M6600_MAIN.C	TC0PTEN = 0;			//关分频清除计数
btc	0x1c0, 0x3          		; 	BTC	_TC0CONbits,3                  	000031 47c0		
;	.line	45; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\5_XC8M6600_CAP捕获\XC8M6600_MAIN.C	TC0PTEN = 1;
bts	0x1c0, 0x3          		; 	BTS	_TC0CONbits,3                  	000032 57c0		
;	.line	46; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\5_XC8M6600_CAP捕获\XC8M6600_MAIN.C	TC0C = 0;				//退出清零
clr	0x1c1               		; 	CLR	_TC0C                          	000033 07c1		
;	.line	49; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\5_XC8M6600_CAP捕获\XC8M6600_MAIN.C	if(EX1IF)					//bit4:EX1IF清0
jbts	0x1da, 0x4         		; 	JBTS	_INTF0bits,4                  	000034 79da		
jmp	0x4e                		; 	JMP	END_OF_INTERRUPT               	000035 a04e		
;	.line	51; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\5_XC8M6600_CAP捕获\XC8M6600_MAIN.C	INTF0 = 0xef;
mov	a, @0xef            		; 	MOV	A,@0xef                        	000036 c0ef		
mov	0x1da, a            		; 	MOV	_INTF0,A                       	000037 03da		
;	.line	52; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\5_XC8M6600_CAP捕获\XC8M6600_MAIN.C	PORT7_1 = !PORT7_1;
clr	0xc                 		; 	CLR	r0x1005                        	000038 060c		
jbtc	0x18c, 0x1         		; 	JBTC	_PORT7bits,1                  	000039 638c		
inc	0xc                 		; 	INC	r0x1005                        	00003a 2a0c		
mov	a, 0xc              		; 	MOV	A,r0x1005                      	00003b 200c		
mov	a, @0               		; 	MOV	A,@0x00                        	00003c c000		
jbtc	0x183, 0x2         		; 	JBTC	STATUS,2                      	00003d 6583		
mov	a, @0x1             		; 	MOV	A,@0x01                        	00003e c001		
mov	0xc, a              		; 	MOV	r0x1005,A                      	00003f 020c		
mov	0xd, a              		; 	MOV	r0x1006,A                      	000040 020d		
rca	0xc                 		; 	RCA	r0x1005                        	000041 300c		
jbts	0x183, 0           		; 	JBTS	STATUS,0                      	000042 7183		
btc	0x18c, 0x1          		; 	BTC	_PORT7bits,1                   	000043 438c		
jbtc	0x183, 0           		; 	JBTC	STATUS,0                      	000044 6183		
bts	0x18c, 0x1          		; 	BTS	_PORT7bits,1                   	000045 538c		
;	.line	53; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\5_XC8M6600_CAP捕获\XC8M6600_MAIN.C	reg_DatBuff_L2 = TPRE;	//TC0低8位
mov	a, 0x1ad            		; 	MOV	A,_TPRE                        	000046 21ad		
mov	0x1c, a             		; 	MOV	_reg_DatBuff_L2,A              	000047 021c		
;	.line	54; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\5_XC8M6600_CAP捕获\XC8M6600_MAIN.C	reg_DatBuff_H2 = TC0C;	//TC0高8位
mov	a, 0x1c1            		; 	MOV	A,_TC0C                        	000048 21c1		
mov	0x1d, a             		; 	MOV	_reg_DatBuff_H2,A              	000049 021d		
;	.line	56; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\5_XC8M6600_CAP捕获\XC8M6600_MAIN.C	bit_capture2 = 1;		//捕获标志位
bts	0x27, 0x1           		; 	BTS	_flag_mode,1                   	00004a 5227		
;	.line	58; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\5_XC8M6600_CAP捕获\XC8M6600_MAIN.C	TC0PTEN = 0;			//关分频清除计数
btc	0x1c0, 0x3          		; 	BTC	_TC0CONbits,3                  	00004b 47c0		
;	.line	59; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\5_XC8M6600_CAP捕获\XC8M6600_MAIN.C	TC0PTEN = 1;
bts	0x1c0, 0x3          		; 	BTS	_TC0CONbits,3                  	00004c 57c0		
;	.line	60; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\5_XC8M6600_CAP捕获\XC8M6600_MAIN.C	TC0C = 0;				//退出清零
clr	0x1c1               		; 	CLR	_TC0C                          	00004d 07c1		
;	.line	62; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\5_XC8M6600_CAP捕获\XC8M6600_MAIN.C	}
reti                    		; 	RETI	                              	00004e 0083		
;	.line	110; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\5_XC8M6600_CAP捕获\XC8M6600_MAIN.C	file_clrRam();			//清RAM
call	0x13b              		; 	CALL	_file_clrRam                  	000145 813b		
;	.line	111; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\5_XC8M6600_CAP捕获\XC8M6600_MAIN.C	file_init();			//io寄存器初始化
call	0x123              		; 	CALL	_file_init                    	000146 8123		
;	.line	112; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\5_XC8M6600_CAP捕获\XC8M6600_MAIN.C	file_CAP();				//CAP初始化
call	0x106              		; 	CALL	_file_CAP                     	000147 8106		
;	.line	114; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\5_XC8M6600_CAP捕获\XC8M6600_MAIN.C	EI();					//打开总中断
ei                      		; 	ei	                                	000148 0080		
;	.line	117; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\5_XC8M6600_CAP捕获\XC8M6600_MAIN.C	EI();
ei                      		; 	ei	                                	000149 0080		
;	.line	118; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\5_XC8M6600_CAP捕获\XC8M6600_MAIN.C	CWDT();	
cwdt                    		; 	CWDT	                              	00014a 0004		
;	.line	119; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\5_XC8M6600_CAP捕获\XC8M6600_MAIN.C	file_CAP_lvbo();
call	0x4f               		; 	CALL	_file_CAP_lvbo                	00014b 804f		
jmp	0x149               		; 	JMP	_00128_DS_                     	00014c a149		
;	.line	121; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\5_XC8M6600_CAP捕获\XC8M6600_MAIN.C	}
ret                     		; 	RET	                               	00014d 0082		
;	.line	77; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\5_XC8M6600_CAP捕获\XC8M6600_MAIN.C	DI();
di                      		; 	di	                                	000123 0081		
;	.line	78; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\5_XC8M6600_CAP捕获\XC8M6600_MAIN.C	WDTCON = 0;				//close WDT
clr	0x1af               		; 	CLR	_WDTCON                        	000124 07af		
;	.line	79; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\5_XC8M6600_CAP捕获\XC8M6600_MAIN.C	TC0CON = 0x00;			//bit5=0,P62为输出口
clr	0x1c0               		; 	CLR	_TC0CON                        	000125 07c0		
;	.line	80; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\5_XC8M6600_CAP捕获\XC8M6600_MAIN.C	MTP_POWER = 1;
bts	0x186, 0x5          		; 	BTS	_TBRDHbits,5                   	000126 5b86		
;	.line	81; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\5_XC8M6600_CAP捕获\XC8M6600_MAIN.C	VDD_POWER = 1;
bts	0x186, 0x4          		; 	BTS	_TBRDHbits,4                   	000127 5986		
;	.line	83; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\5_XC8M6600_CAP捕获\XC8M6600_MAIN.C	PORT5 = 0x00;			//P5口输出低
clr	0x18a               		; 	CLR	_PORT5                         	000128 078a		
;	.line	84; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\5_XC8M6600_CAP捕获\XC8M6600_MAIN.C	PORT6 = 0x00;			//P6
clr	0x18b               		; 	CLR	_PORT6                         	000129 078b		
;	.line	85; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\5_XC8M6600_CAP捕获\XC8M6600_MAIN.C	PORT7 = 0x00;			//P7
clr	0x18c               		; 	CLR	_PORT7                         	00012a 078c		
;	.line	87; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\5_XC8M6600_CAP捕获\XC8M6600_MAIN.C	P5CON = 0x00;			//P5口设为输出 0:out 1:in  
clr	0x18d               		; 	CLR	_P5CON                         	00012b 078d		
;	.line	88; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\5_XC8M6600_CAP捕获\XC8M6600_MAIN.C	P6CON = 0x00;			//P6 
clr	0x18e               		; 	CLR	_P6CON                         	00012c 078e		
;	.line	89; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\5_XC8M6600_CAP捕获\XC8M6600_MAIN.C	P7CON = 0x00;			//P7
clr	0x18f               		; 	CLR	_P7CON                         	00012d 078f		
;	.line	91; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\5_XC8M6600_CAP捕获\XC8M6600_MAIN.C	P5PH = 0xff;			//P5上拉 0:enadle 
mov	a, @0xff            		; 	MOV	A,@0xff                        	00012e c0ff		
mov	0x190, a            		; 	MOV	_P5PH,A                        	00012f 0390		
;	.line	92; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\5_XC8M6600_CAP捕获\XC8M6600_MAIN.C	P6PH = 0xff;			//P6
mov	a, @0xff            		; 	MOV	A,@0xff                        	000130 c0ff		
mov	0x191, a            		; 	MOV	_P6PH,A                        	000131 0391		
;	.line	93; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\5_XC8M6600_CAP捕获\XC8M6600_MAIN.C	P7PH = 0xff;			//P7
mov	a, @0xff            		; 	MOV	A,@0xff                        	000132 c0ff		
mov	0x192, a            		; 	MOV	_P7PH,A                        	000133 0392		
;	.line	95; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\5_XC8M6600_CAP捕获\XC8M6600_MAIN.C	P5PD = 0xff;			//P5下拉 0:enadle
mov	a, @0xff            		; 	MOV	A,@0xff                        	000134 c0ff		
mov	0x193, a            		; 	MOV	_P5PD,A                        	000135 0393		
;	.line	96; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\5_XC8M6600_CAP捕获\XC8M6600_MAIN.C	P6PD = 0xff;			//P6
mov	a, @0xff            		; 	MOV	A,@0xff                        	000136 c0ff		
mov	0x194, a            		; 	MOV	_P6PD,A                        	000137 0394		
;	.line	97; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\5_XC8M6600_CAP捕获\XC8M6600_MAIN.C	P7PD = 0xff;			//P7
mov	a, @0xff            		; 	MOV	A,@0xff                        	000138 c0ff		
mov	0x195, a            		; 	MOV	_P7PD,A                        	000139 0395		
;	.line	103; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\5_XC8M6600_CAP捕获\XC8M6600_MAIN.C	}
ret                     		; 	RET	                               	00013a 0082		
;	.line	68; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\5_XC8M6600_CAP捕获\XC8M6600_MAIN.C	for(RSR = 0x00;RSR < 0xFF;RSR++)	//清零 BANK0 RAM 
clr	0x180               		; 	CLR	_RSR                           	00013b 0780		
mov	a, @0xff            		; 	MOV	A,@0xff                        	00013c c0ff		
sub	a, 0x180            		; 	SUB	A,_RSR                         	00013d 0980		
jbtc	0x183, 0           		; 	JBTC	STATUS,0                      	00013e 6183		
jmp	0x143               		; 	JMP	_00116_DS_                     	00013f a143		
;	.line	69; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\5_XC8M6600_CAP捕获\XC8M6600_MAIN.C	{IAR = 0;}
clr	0x1ff               		; 	CLR	_IAR                           	000140 07ff		
;	.line	68; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\5_XC8M6600_CAP捕获\XC8M6600_MAIN.C	for(RSR = 0x00;RSR < 0xFF;RSR++)	//清零 BANK0 RAM 
inc	0x180               		; 	INC	_RSR                           	000141 2b80		
jmp	0x13c               		; 	JMP	_00118_DS_                     	000142 a13c		
;	.line	70; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\5_XC8M6600_CAP捕获\XC8M6600_MAIN.C	IAR = 0;
clr	0x1ff               		; 	CLR	_IAR                           	000143 07ff		
;	.line	71; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\5_XC8M6600_CAP捕获\XC8M6600_MAIN.C	}
ret                     		; 	RET	                               	000144 0082		
;	.line	109; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\5_XC8M6600_CAP捕获\FILE_CAP.C	void file_UART_TXD(unsigned char reg_uartTXD)
mov	0x1e6, a            		; 	MOV	_SSIBUF,A                      	000001 03e6		
;	.line	112; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\5_XC8M6600_CAP捕获\FILE_CAP.C	while(!TI);
jbts	0x1e8, 0x5         		; 	JBTS	_SSISR1bits,5                 	000002 7be8		
jmp	0x2                 		; 	JMP	_00122_DS_                     	000003 a002		
;	.line	113; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\5_XC8M6600_CAP捕获\FILE_CAP.C	TI = 0;
btc	0x1e8, 0x5          		; 	BTC	_SSISR1bits,5                  	000004 4be8		
;	.line	114; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\5_XC8M6600_CAP捕获\FILE_CAP.C	}
ret                     		; 	RET	                               	000005 0082		
;	.line	66; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\5_XC8M6600_CAP捕获\FILE_CAP.C	if(bit_capture1)//EX0-P50				
jbts	0x27, 0            		; 	JBTS	_flag_mode,0                  	00004f 7027		
jmp	0xaa                		; 	JMP	_00112_DS_                     	000050 a0aa		
;	.line	68; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\5_XC8M6600_CAP捕获\FILE_CAP.C	bit_capture1 = 0;
btc	0x27, 0             		; 	BTC	_flag_mode,0                   	000051 4027		
;	.line	69; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\5_XC8M6600_CAP捕获\FILE_CAP.C	reg_DatBuff_temp1 = reg_DatBuff_H1 << 8;
mov	a, 0x1b             		; 	MOV	A,_reg_DatBuff_H1              	000052 201b		
mov	0xf, a              		; 	MOV	(_reg_DatBuff_temp1 + 1),A     	000053 020f		
mov	0x8, a              		; 	MOV	r0x1017,A                      	000054 0208		
clr	0x9                 		; 	CLR	r0x1018                        	000055 0609		
clr	0xe                 		; 	CLR	_reg_DatBuff_temp1             	000056 060e		
;	.line	70; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\5_XC8M6600_CAP捕获\FILE_CAP.C	reg_DatBuff_temp1 += reg_DatBuff_L1;
mov	a, 0x1a             		; 	MOV	A,_reg_DatBuff_L1              	000057 201a		
mov	0xa, a              		; 	MOV	r0x1019,A                      	000058 020a		
mov	0x8, a              		; 	MOV	r0x1017,A                      	000059 0208		
clr	0x9                 		; 	CLR	r0x1018                        	00005a 0609		
mov	a, @0               		; 	MOV	A,@0x00                        	00005b c000		
mov	0xb, a              		; 	MOV	r0x101A,A                      	00005c 020b		
mov	a, 0xa              		; 	MOV	A,r0x1019                      	00005d 200a		
add	0xe, a              		; 	ADD	_reg_DatBuff_temp1,A           	00005e 1e0e		
mov	a, 0xb              		; 	MOV	A,r0x101A                      	00005f 200b		
mov	a, 0xb              		; 	MOV	A,r0x101A                      	000060 200b		
jbtc	0x183, 0           		; 	JBTC	STATUS,0                      	000061 6183		
ija	0xb                 		; 	IJA	r0x101A                        	000062 3c0b		
add	0xf, a              		; 	ADD	(_reg_DatBuff_temp1 + 1),A     	000063 1e0f		
;	.line	71; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\5_XC8M6600_CAP捕获\FILE_CAP.C	reg_DatBuff_sum1 += reg_DatBuff_temp1;
mov	a, 0xe              		; 	MOV	A,_reg_DatBuff_temp1           	000064 200e		
mov	0x8, a              		; 	MOV	r0x1017,A                      	000065 0208		
mov	a, 0xf              		; 	MOV	A,(_reg_DatBuff_temp1 + 1)     	000066 200f		
mov	0x9, a              		; 	MOV	r0x1018,A                      	000067 0209		
clr	0xa                 		; 	CLR	r0x1019                        	000068 060a		
clr	0xb                 		; 	CLR	r0x101A                        	000069 060b		
mov	a, 0x8              		; 	MOV	A,r0x1017                      	00006a 2008		
add	0, a                		; 	ADD	_reg_DatBuff_sum1,A            	00006b 1e00		
mov	a, 0x9              		; 	MOV	A,r0x1018                      	00006c 2009		
mov	a, 0x9              		; 	MOV	A,r0x1018                      	00006d 2009		
jbtc	0x183, 0           		; 	JBTC	STATUS,0                      	00006e 6183		
ija	0x9                 		; 	IJA	r0x1018                        	00006f 3c09		
add	0x1, a              		; 	ADD	(_reg_DatBuff_sum1 + 1),A      	000070 1e01		
mov	a, 0xa              		; 	MOV	A,r0x1019                      	000071 200a		
mov	a, 0xa              		; 	MOV	A,r0x1019                      	000072 200a		
jbtc	0x183, 0           		; 	JBTC	STATUS,0                      	000073 6183		
ija	0xa                 		; 	IJA	r0x1019                        	000074 3c0a		
add	0x2, a              		; 	ADD	(_reg_DatBuff_sum1 + 2),A      	000075 1e02		
mov	a, 0xb              		; 	MOV	A,r0x101A                      	000076 200b		
mov	a, 0xb              		; 	MOV	A,r0x101A                      	000077 200b		
jbtc	0x183, 0           		; 	JBTC	STATUS,0                      	000078 6183		
ija	0xb                 		; 	IJA	r0x101A                        	000079 3c0b		
add	0x3, a              		; 	ADD	(_reg_DatBuff_sum1 + 3),A      	00007a 1e03		
;	.line	72; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\5_XC8M6600_CAP捕获\FILE_CAP.C	reg_count1++;
inc	0x1e                		; 	INC	_reg_count1                    	00007b 2a1e		
;	.line	73; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\5_XC8M6600_CAP捕获\FILE_CAP.C	if(reg_count1 >= 8)
mov	a, @0x8             		; 	MOV	A,@0x08                        	00007c c008		
sub	a, 0x1e             		; 	SUB	A,_reg_count1                  	00007d 081e		
jbts	0x183, 0           		; 	JBTS	STATUS,0                      	00007e 7183		
jmp	0xaa                		; 	JMP	_00112_DS_                     	00007f a0aa		
;	.line	75; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\5_XC8M6600_CAP捕获\FILE_CAP.C	reg_count1 = 0;
clr	0x1e                		; 	CLR	_reg_count1                    	000080 061e		
;	.line	76; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\5_XC8M6600_CAP捕获\FILE_CAP.C	reg_Time_now1 = reg_DatBuff_sum1 / 8;	//8次捕获值求平均
btc	0x183, 0            		; 	BTC	STATUS,0                       	000081 4183		
rca	0x3                 		; 	RCA	(_reg_DatBuff_sum1 + 3)        	000082 3003		
mov	0xb, a              		; 	MOV	r0x101A,A                      	000083 020b		
rca	0x2                 		; 	RCA	(_reg_DatBuff_sum1 + 2)        	000084 3002		
mov	0xa, a              		; 	MOV	r0x1019,A                      	000085 020a		
rca	0x1                 		; 	RCA	(_reg_DatBuff_sum1 + 1)        	000086 3001		
mov	0x9, a              		; 	MOV	r0x1018,A                      	000087 0209		
rca	0                   		; 	RCA	_reg_DatBuff_sum1              	000088 3000		
mov	0x8, a              		; 	MOV	r0x1017,A                      	000089 0208		
btc	0x183, 0            		; 	BTC	STATUS,0                       	00008a 4183		
rcr	0xb                 		; 	RCR	r0x101A                        	00008b 320b		
rcr	0xa                 		; 	RCR	r0x1019                        	00008c 320a		
rcr	0x9                 		; 	RCR	r0x1018                        	00008d 3209		
rcr	0x8                 		; 	RCR	r0x1017                        	00008e 3208		
btc	0x183, 0            		; 	BTC	STATUS,0                       	00008f 4183		
rcr	0xb                 		; 	RCR	r0x101A                        	000090 320b		
rcr	0xa                 		; 	RCR	r0x1019                        	000091 320a		
rcr	0x9                 		; 	RCR	r0x1018                        	000092 3209		
rcr	0x8                 		; 	RCR	r0x1017                        	000093 3208		
mov	a, 0x8              		; 	MOV	A,r0x1017                      	000094 2008		
mov	0x10, a             		; 	MOV	_reg_Time_now1,A               	000095 0210		
mov	a, 0x9              		; 	MOV	A,r0x1018                      	000096 2009		
mov	0x11, a             		; 	MOV	(_reg_Time_now1 + 1),A         	000097 0211		
;	.line	78; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\5_XC8M6600_CAP捕获\FILE_CAP.C	file_UART_TXD(0x11);
mov	a, @0x11            		; 	MOV	A,@0x11                        	000098 c011		
call	0x1                		; 	CALL	_file_UART_TXD                	000099 8001		
;	.line	79; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\5_XC8M6600_CAP捕获\FILE_CAP.C	file_UART_TXD(reg_Time_now1 >> 8);//高位
mov	a, 0x11             		; 	MOV	A,(_reg_Time_now1 + 1)         	00009a 2011		
mov	0x8, a              		; 	MOV	r0x1017,A                      	00009b 0208		
clr	0x9                 		; 	CLR	r0x1018                        	00009c 0609		
mov	a, 0x8              		; 	MOV	A,r0x1017                      	00009d 2008		
mov	0xa, a              		; 	MOV	r0x1019,A                      	00009e 020a		
call	0x1                		; 	CALL	_file_UART_TXD                	00009f 8001		
;	.line	80; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\5_XC8M6600_CAP捕获\FILE_CAP.C	file_UART_TXD(reg_Time_now1);	//低位
mov	a, 0x10             		; 	MOV	A,_reg_Time_now1               	0000a0 2010		
mov	0x8, a              		; 	MOV	r0x1017,A                      	0000a1 0208		
mov	a, 0x8              		; 	MOV	A,r0x1017                      	0000a2 2008		
call	0x1                		; 	CALL	_file_UART_TXD                	0000a3 8001		
;	.line	81; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\5_XC8M6600_CAP捕获\FILE_CAP.C	file_UART_TXD(0x55);
mov	a, @0x55            		; 	MOV	A,@0x55                        	0000a4 c055		
call	0x1                		; 	CALL	_file_UART_TXD                	0000a5 8001		
;	.line	82; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\5_XC8M6600_CAP捕获\FILE_CAP.C	reg_DatBuff_sum1 = 0;
clr	0                   		; 	CLR	_reg_DatBuff_sum1              	0000a6 0600		
clr	0x1                 		; 	CLR	(_reg_DatBuff_sum1 + 1)        	0000a7 0601		
clr	0x2                 		; 	CLR	(_reg_DatBuff_sum1 + 2)        	0000a8 0602		
clr	0x3                 		; 	CLR	(_reg_DatBuff_sum1 + 3)        	0000a9 0603		
;	.line	86; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\5_XC8M6600_CAP捕获\FILE_CAP.C	if(bit_capture2)//EX1-P60
jbts	0x27, 0x1          		; 	JBTS	_flag_mode,1                  	0000aa 7227		
jmp	0x105               		; 	JMP	_00117_DS_                     	0000ab a105		
;	.line	88; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\5_XC8M6600_CAP捕获\FILE_CAP.C	bit_capture2 = 0;
btc	0x27, 0x1           		; 	BTC	_flag_mode,1                   	0000ac 4227		
;	.line	89; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\5_XC8M6600_CAP捕获\FILE_CAP.C	reg_DatBuff_temp2 = reg_DatBuff_H2 << 8;
mov	a, 0x1d             		; 	MOV	A,_reg_DatBuff_H2              	0000ad 201d		
mov	0x15, a             		; 	MOV	(_reg_DatBuff_temp2 + 1),A     	0000ae 0215		
mov	0x8, a              		; 	MOV	r0x1017,A                      	0000af 0208		
clr	0x9                 		; 	CLR	r0x1018                        	0000b0 0609		
clr	0x14                		; 	CLR	_reg_DatBuff_temp2             	0000b1 0614		
;	.line	90; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\5_XC8M6600_CAP捕获\FILE_CAP.C	reg_DatBuff_temp2 += reg_DatBuff_L2;
mov	a, 0x1c             		; 	MOV	A,_reg_DatBuff_L2              	0000b2 201c		
mov	0x8, a              		; 	MOV	r0x1017,A                      	0000b3 0208		
clr	0x9                 		; 	CLR	r0x1018                        	0000b4 0609		
mov	a, @0               		; 	MOV	A,@0x00                        	0000b5 c000		
mov	0xb, a              		; 	MOV	r0x101A,A                      	0000b6 020b		
mov	a, 0x8              		; 	MOV	A,r0x1017                      	0000b7 2008		
mov	0xa, a              		; 	MOV	r0x1019,A                      	0000b8 020a		
add	0x14, a             		; 	ADD	_reg_DatBuff_temp2,A           	0000b9 1e14		
mov	a, 0xb              		; 	MOV	A,r0x101A                      	0000ba 200b		
mov	a, 0xb              		; 	MOV	A,r0x101A                      	0000bb 200b		
jbtc	0x183, 0           		; 	JBTC	STATUS,0                      	0000bc 6183		
ija	0xb                 		; 	IJA	r0x101A                        	0000bd 3c0b		
add	0x15, a             		; 	ADD	(_reg_DatBuff_temp2 + 1),A     	0000be 1e15		
;	.line	91; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\5_XC8M6600_CAP捕获\FILE_CAP.C	reg_DatBuff_sum2 += reg_DatBuff_temp2;
mov	a, 0x14             		; 	MOV	A,_reg_DatBuff_temp2           	0000bf 2014		
mov	0x8, a              		; 	MOV	r0x1017,A                      	0000c0 0208		
mov	a, 0x15             		; 	MOV	A,(_reg_DatBuff_temp2 + 1)     	0000c1 2015		
mov	0x9, a              		; 	MOV	r0x1018,A                      	0000c2 0209		
clr	0xa                 		; 	CLR	r0x1019                        	0000c3 060a		
clr	0xb                 		; 	CLR	r0x101A                        	0000c4 060b		
mov	a, 0x8              		; 	MOV	A,r0x1017                      	0000c5 2008		
add	0x4, a              		; 	ADD	_reg_DatBuff_sum2,A            	0000c6 1e04		
mov	a, 0x9              		; 	MOV	A,r0x1018                      	0000c7 2009		
mov	a, 0x9              		; 	MOV	A,r0x1018                      	0000c8 2009		
jbtc	0x183, 0           		; 	JBTC	STATUS,0                      	0000c9 6183		
ija	0x9                 		; 	IJA	r0x1018                        	0000ca 3c09		
add	0x5, a              		; 	ADD	(_reg_DatBuff_sum2 + 1),A      	0000cb 1e05		
mov	a, 0xa              		; 	MOV	A,r0x1019                      	0000cc 200a		
mov	a, 0xa              		; 	MOV	A,r0x1019                      	0000cd 200a		
jbtc	0x183, 0           		; 	JBTC	STATUS,0                      	0000ce 6183		
ija	0xa                 		; 	IJA	r0x1019                        	0000cf 3c0a		
add	0x6, a              		; 	ADD	(_reg_DatBuff_sum2 + 2),A      	0000d0 1e06		
mov	a, 0xb              		; 	MOV	A,r0x101A                      	0000d1 200b		
mov	a, 0xb              		; 	MOV	A,r0x101A                      	0000d2 200b		
jbtc	0x183, 0           		; 	JBTC	STATUS,0                      	0000d3 6183		
ija	0xb                 		; 	IJA	r0x101A                        	0000d4 3c0b		
add	0x7, a              		; 	ADD	(_reg_DatBuff_sum2 + 3),A      	0000d5 1e07		
;	.line	92; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\5_XC8M6600_CAP捕获\FILE_CAP.C	reg_count2++;
inc	0x1f                		; 	INC	_reg_count2                    	0000d6 2a1f		
;	.line	93; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\5_XC8M6600_CAP捕获\FILE_CAP.C	if(reg_count2 >= 8)
mov	a, @0x8             		; 	MOV	A,@0x08                        	0000d7 c008		
sub	a, 0x1f             		; 	SUB	A,_reg_count2                  	0000d8 081f		
jbts	0x183, 0           		; 	JBTS	STATUS,0                      	0000d9 7183		
jmp	0x105               		; 	JMP	_00117_DS_                     	0000da a105		
;	.line	95; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\5_XC8M6600_CAP捕获\FILE_CAP.C	reg_count2 = 0;
clr	0x1f                		; 	CLR	_reg_count2                    	0000db 061f		
;	.line	96; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\5_XC8M6600_CAP捕获\FILE_CAP.C	reg_Time_now2 = reg_DatBuff_sum2 / 8;	//8次捕获值求平均
btc	0x183, 0            		; 	BTC	STATUS,0                       	0000dc 4183		
rca	0x7                 		; 	RCA	(_reg_DatBuff_sum2 + 3)        	0000dd 3007		
mov	0xb, a              		; 	MOV	r0x101A,A                      	0000de 020b		
rca	0x6                 		; 	RCA	(_reg_DatBuff_sum2 + 2)        	0000df 3006		
mov	0xa, a              		; 	MOV	r0x1019,A                      	0000e0 020a		
rca	0x5                 		; 	RCA	(_reg_DatBuff_sum2 + 1)        	0000e1 3005		
mov	0x9, a              		; 	MOV	r0x1018,A                      	0000e2 0209		
rca	0x4                 		; 	RCA	_reg_DatBuff_sum2              	0000e3 3004		
mov	0x8, a              		; 	MOV	r0x1017,A                      	0000e4 0208		
btc	0x183, 0            		; 	BTC	STATUS,0                       	0000e5 4183		
rcr	0xb                 		; 	RCR	r0x101A                        	0000e6 320b		
rcr	0xa                 		; 	RCR	r0x1019                        	0000e7 320a		
rcr	0x9                 		; 	RCR	r0x1018                        	0000e8 3209		
rcr	0x8                 		; 	RCR	r0x1017                        	0000e9 3208		
btc	0x183, 0            		; 	BTC	STATUS,0                       	0000ea 4183		
rcr	0xb                 		; 	RCR	r0x101A                        	0000eb 320b		
rcr	0xa                 		; 	RCR	r0x1019                        	0000ec 320a		
rcr	0x9                 		; 	RCR	r0x1018                        	0000ed 3209		
rcr	0x8                 		; 	RCR	r0x1017                        	0000ee 3208		
mov	a, 0x8              		; 	MOV	A,r0x1017                      	0000ef 2008		
mov	0x16, a             		; 	MOV	_reg_Time_now2,A               	0000f0 0216		
mov	a, 0x9              		; 	MOV	A,r0x1018                      	0000f1 2009		
mov	0x17, a             		; 	MOV	(_reg_Time_now2 + 1),A         	0000f2 0217		
;	.line	98; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\5_XC8M6600_CAP捕获\FILE_CAP.C	file_UART_TXD(0x22);
mov	a, @0x22            		; 	MOV	A,@0x22                        	0000f3 c022		
call	0x1                		; 	CALL	_file_UART_TXD                	0000f4 8001		
;	.line	99; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\5_XC8M6600_CAP捕获\FILE_CAP.C	file_UART_TXD(reg_Time_now2 >> 8);//高位
mov	a, 0x17             		; 	MOV	A,(_reg_Time_now2 + 1)         	0000f5 2017		
mov	0xa, a              		; 	MOV	r0x1019,A                      	0000f6 020a		
mov	0x8, a              		; 	MOV	r0x1017,A                      	0000f7 0208		
clr	0x9                 		; 	CLR	r0x1018                        	0000f8 0609		
mov	a, 0xa              		; 	MOV	A,r0x1019                      	0000f9 200a		
call	0x1                		; 	CALL	_file_UART_TXD                	0000fa 8001		
;	.line	100; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\5_XC8M6600_CAP捕获\FILE_CAP.C	file_UART_TXD(reg_Time_now2);	//低位
mov	a, 0x16             		; 	MOV	A,_reg_Time_now2               	0000fb 2016		
mov	0x8, a              		; 	MOV	r0x1017,A                      	0000fc 0208		
mov	a, 0x8              		; 	MOV	A,r0x1017                      	0000fd 2008		
call	0x1                		; 	CALL	_file_UART_TXD                	0000fe 8001		
;	.line	101; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\5_XC8M6600_CAP捕获\FILE_CAP.C	file_UART_TXD(0xaa);
mov	a, @0xaa            		; 	MOV	A,@0xaa                        	0000ff c0aa		
call	0x1                		; 	CALL	_file_UART_TXD                	000100 8001		
;	.line	102; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\5_XC8M6600_CAP捕获\FILE_CAP.C	reg_DatBuff_sum2 = 0;
clr	0x4                 		; 	CLR	_reg_DatBuff_sum2              	000101 0604		
clr	0x5                 		; 	CLR	(_reg_DatBuff_sum2 + 1)        	000102 0605		
clr	0x6                 		; 	CLR	(_reg_DatBuff_sum2 + 2)        	000103 0606		
clr	0x7                 		; 	CLR	(_reg_DatBuff_sum2 + 3)        	000104 0607		
;	.line	105; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\5_XC8M6600_CAP捕获\FILE_CAP.C	}
ret                     		; 	RET	                               	000105 0082		
;	.line	28; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\5_XC8M6600_CAP捕获\FILE_CAP.C	SSICON0 = 0xa0;
mov	a, @0xa0            		; 	MOV	A,@0xa0                        	000106 c0a0		
mov	0x1e3, a            		; 	MOV	_SSICON0,A                     	000107 03e3		
;	.line	29; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\5_XC8M6600_CAP捕获\FILE_CAP.C	SSICON1 = 0x09;			//53
mov	a, @0x9             		; 	MOV	A,@0x09                        	000108 c009		
mov	0x1e4, a            		; 	MOV	_SSICON1,A                     	000109 03e4		
;	.line	30; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\5_XC8M6600_CAP捕获\FILE_CAP.C	SSICON0 |= 0x18;
mov	a, @0x18            		; 	MOV	A,@0x18                        	00010a c018		
or	0x1e3, a             		; 	OR	_SSICON0,A                      	00010b 13e3		
;	.line	31; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\5_XC8M6600_CAP捕获\FILE_CAP.C	TC3CH = 0xe6;			//tc3=26*1/16M*2=3.25us
mov	a, @0xe6            		; 	MOV	A,@0xe6                        	00010c c0e6		
mov	0x1ca, a            		; 	MOV	_TC3CH,A                       	00010d 03ca		
;	.line	32; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\5_XC8M6600_CAP捕获\FILE_CAP.C	TC3CL = 0xe6;			//3.25*32=104us--对应波特率9600
mov	a, @0xe6            		; 	MOV	A,@0xe6                        	00010e c0e6		
mov	0x1c9, a            		; 	MOV	_TC3CL,A                       	00010f 03c9		
;	.line	33; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\5_XC8M6600_CAP捕获\FILE_CAP.C	TC3CON = 0xa8;
mov	a, @0xa8            		; 	MOV	A,@0xa8                        	000110 c0a8		
mov	0x1c8, a            		; 	MOV	_TC3CON,A                      	000111 03c8		
;	.line	35; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\5_XC8M6600_CAP捕获\FILE_CAP.C	PORT5 = 0x00;
clr	0x18a               		; 	CLR	_PORT5                         	000112 078a		
;	.line	36; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\5_XC8M6600_CAP捕获\FILE_CAP.C	P5CON = 0x01;			//in
mov	a, @0x1             		; 	MOV	A,@0x01                        	000113 c001		
mov	0x18d, a            		; 	MOV	_P5CON,A                       	000114 038d		
;	.line	37; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\5_XC8M6600_CAP捕获\FILE_CAP.C	PORT6 = 0x00;
clr	0x18b               		; 	CLR	_PORT6                         	000115 078b		
;	.line	38; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\5_XC8M6600_CAP捕获\FILE_CAP.C	P6CON = 0x01;			//in
mov	a, @0x1             		; 	MOV	A,@0x01                        	000116 c001		
mov	0x18e, a            		; 	MOV	_P6CON,A                       	000117 038e		
;	.line	39; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\5_XC8M6600_CAP捕获\FILE_CAP.C	TC0C = 0;
clr	0x1c1               		; 	CLR	_TC0C                          	000118 07c1		
;	.line	40; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\5_XC8M6600_CAP捕获\FILE_CAP.C	TC0CON = 0x8f;			//256分频
mov	a, @0x8f            		; 	MOV	A,@0x8f                        	000119 c08f		
mov	0x1c0, a            		; 	MOV	_TC0CON,A                      	00011a 03c0		
;	.line	42; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\5_XC8M6600_CAP捕获\FILE_CAP.C	EXINTCON = 0x11;		//bit<7:6>:EXINT1模式 00:禁止 01:上升沿 10:下降沿 11:电平触发
mov	a, @0x11            		; 	MOV	A,@0x11                        	00011b c011		
mov	0x1ae, a            		; 	MOV	_EXINTCON,A                    	00011c 03ae		
;	.line	53; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\5_XC8M6600_CAP捕获\FILE_CAP.C	INTE1 = 0x00;			//bit0:TC0中断
clr	0x1d7               		; 	CLR	_INTE1                         	00011d 07d7		
;	.line	54; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\5_XC8M6600_CAP捕获\FILE_CAP.C	INTE0 = 0x08;			//bit4:INT1 bit3:INT0
mov	a, @0x8             		; 	MOV	A,@0x08                        	00011e c008		
mov	0x1d6, a            		; 	MOV	_INTE0,A                       	00011f 03d6		
;	.line	55; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\5_XC8M6600_CAP捕获\FILE_CAP.C	INTF1 = 0;
clr	0x1db               		; 	CLR	_INTF1                         	000120 07db		
;	.line	56; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\5_XC8M6600_CAP捕获\FILE_CAP.C	INTF0 = 0;
clr	0x1da               		; 	CLR	_INTF0                         	000121 07da		
;	.line	57; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\5_XC8M6600_CAP捕获\FILE_CAP.C	}
ret                     		; 	RET	                               	000122 0082		
