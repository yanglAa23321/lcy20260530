jmp	0x44                		; 	jmp	_main                          	000000 a044		
;	.line	22; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\5_XC8M8632_CMP\XC8M8632_MAIN.C	__asm__("org 0x08");	//中断入口地址
;	.line	24; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\5_XC8M8632_CMP\XC8M8632_MAIN.C	if(TC0IF)				//bit0:TC0IF清0
jbts	0x1db, 0           		; 	JBTS	_INTF1bits,0                  	000008 71db		
jmp	0x1c                		; 	JMP	_00106_DS_                     	000009 a01c		
;	.line	26; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\5_XC8M8632_CMP\XC8M8632_MAIN.C	INTF1 = 0xfe;
mov	a, @0xfe            		; 	MOV	A,@0xfe                        	00000a c0fe		
mov	0x1db, a            		; 	MOV	_INTF1,A                       	00000b 03db		
;	.line	27; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\5_XC8M8632_CMP\XC8M8632_MAIN.C	TC0C += data_tc0;
mov	a, @0x9c            		; 	MOV	A,@0x9c                        	00000c c09c		
add	0x185, a            		; 	ADD	_TC0C,A                        	00000d 1f85		
;	.line	28; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\5_XC8M8632_CMP\XC8M8632_MAIN.C	PORT5_0 = !PORT5_0;
clr	0                   		; 	CLR	r0x1001                        	00000e 0600		
jbtc	0x18a, 0           		; 	JBTC	_PORT5bits,0                  	00000f 618a		
inc	0                   		; 	INC	r0x1001                        	000010 2a00		
mov	a, 0                		; 	MOV	A,r0x1001                      	000011 2000		
mov	a, @0               		; 	MOV	A,@0x00                        	000012 c000		
jbtc	0x183, 0x2         		; 	JBTC	STATUS,2                      	000013 6583		
mov	a, @0x1             		; 	MOV	A,@0x01                        	000014 c001		
mov	0, a                		; 	MOV	r0x1001,A                      	000015 0200		
mov	0x1, a              		; 	MOV	r0x1002,A                      	000016 0201		
rca	0                   		; 	RCA	r0x1001                        	000017 3000		
jbts	0x183, 0           		; 	JBTS	STATUS,0                      	000018 7183		
btc	0x18a, 0            		; 	BTC	_PORT5bits,0                   	000019 418a		
jbtc	0x183, 0           		; 	JBTC	STATUS,0                      	00001a 6183		
bts	0x18a, 0            		; 	BTS	_PORT5bits,0                   	00001b 518a		
;	.line	31; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\5_XC8M8632_CMP\XC8M8632_MAIN.C	if(CMPIF)				//bit5:CMPIF清0
jbts	0x1da, 0x5         		; 	JBTS	_INTF0bits,5                  	00001c 7bda		
jmp	0x2e                		; 	JMP	END_OF_INTERRUPT               	00001d a02e		
;	.line	33; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\5_XC8M8632_CMP\XC8M8632_MAIN.C	INTF0 = 0xdf;
mov	a, @0xdf            		; 	MOV	A,@0xdf                        	00001e c0df		
mov	0x1da, a            		; 	MOV	_INTF0,A                       	00001f 03da		
;	.line	34; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\5_XC8M8632_CMP\XC8M8632_MAIN.C	PORT5_2 = !PORT5_2;
clr	0                   		; 	CLR	r0x1001                        	000020 0600		
jbtc	0x18a, 0x2         		; 	JBTC	_PORT5bits,2                  	000021 658a		
inc	0                   		; 	INC	r0x1001                        	000022 2a00		
mov	a, 0                		; 	MOV	A,r0x1001                      	000023 2000		
mov	a, @0               		; 	MOV	A,@0x00                        	000024 c000		
jbtc	0x183, 0x2         		; 	JBTC	STATUS,2                      	000025 6583		
mov	a, @0x1             		; 	MOV	A,@0x01                        	000026 c001		
mov	0, a                		; 	MOV	r0x1001,A                      	000027 0200		
mov	0x1, a              		; 	MOV	r0x1002,A                      	000028 0201		
rca	0                   		; 	RCA	r0x1001                        	000029 3000		
jbts	0x183, 0           		; 	JBTS	STATUS,0                      	00002a 7183		
btc	0x18a, 0x2          		; 	BTC	_PORT5bits,2                   	00002b 458a		
jbtc	0x183, 0           		; 	JBTC	STATUS,0                      	00002c 6183		
bts	0x18a, 0x2          		; 	BTS	_PORT5bits,2                   	00002d 558a		
;	.line	36; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\5_XC8M8632_CMP\XC8M8632_MAIN.C	}
reti                    		; 	RETI	                              	00002e 0083		
;	.line	78; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\5_XC8M8632_CMP\XC8M8632_MAIN.C	file_clrRam();			//清RAM
call	0x58               		; 	CALL	_file_clrRam                  	000044 8058		
;	.line	79; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\5_XC8M8632_CMP\XC8M8632_MAIN.C	file_init();			//io寄存器初始化
call	0x2f               		; 	CALL	_file_init                    	000045 802f		
;	.line	80; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\5_XC8M8632_CMP\XC8M8632_MAIN.C	file_CMP();				//CMP初始化
call	0x62               		; 	CALL	_file_CMP                     	000046 8062		
;	.line	81; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\5_XC8M8632_CMP\XC8M8632_MAIN.C	EI();					//打开总中断
ei                      		; 	ei	                                	000047 0080		
;	.line	84; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\5_XC8M8632_CMP\XC8M8632_MAIN.C	CWDT();	
cwdt                    		; 	CWDT	                              	000048 0004		
;	.line	85; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\5_XC8M8632_CMP\XC8M8632_MAIN.C	if(CMPOUT)
jbts	0x1c8, 0x6         		; 	JBTS	_CMPCON0bits,6                	000049 7dc8		
jmp	0x53                		; 	JMP	_00128_DS_                     	00004a a053		
;	.line	87; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\5_XC8M8632_CMP\XC8M8632_MAIN.C	reg_delayT++;
inc	0x2                 		; 	INC	_reg_delayT                    	00004b 2a02		
;	.line	88; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\5_XC8M8632_CMP\XC8M8632_MAIN.C	if(reg_delayT >= 20)
mov	a, @0x14            		; 	MOV	A,@0x14                        	00004c c014		
sub	a, 0x2              		; 	SUB	A,_reg_delayT                  	00004d 0802		
jbts	0x183, 0           		; 	JBTS	STATUS,0                      	00004e 7183		
jmp	0x54                		; 	JMP	_00129_DS_                     	00004f a054		
;	.line	90; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\5_XC8M8632_CMP\XC8M8632_MAIN.C	reg_delayT = 0;
clr	0x2                 		; 	CLR	_reg_delayT                    	000050 0602		
;	.line	91; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\5_XC8M8632_CMP\XC8M8632_MAIN.C	PORT6_0 = 1;
bts	0x18b, 0            		; 	BTS	_PORT6bits,0                   	000051 518b		
jmp	0x54                		; 	JMP	_00129_DS_                     	000052 a054		
;	.line	94; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\5_XC8M8632_CMP\XC8M8632_MAIN.C	else PORT6_0 = 0;
btc	0x18b, 0            		; 	BTC	_PORT6bits,0                   	000053 418b		
;	.line	95; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\5_XC8M8632_CMP\XC8M8632_MAIN.C	NOP();
nop                     		; 	nop	                               	000054 0000		
;	.line	96; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\5_XC8M8632_CMP\XC8M8632_MAIN.C	NOP();
nop                     		; 	nop	                               	000055 0000		
jmp	0x48                		; 	JMP	_00131_DS_                     	000056 a048		
;	.line	98; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\5_XC8M8632_CMP\XC8M8632_MAIN.C	}
ret                     		; 	RET	                               	000057 0082		
;	.line	51; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\5_XC8M8632_CMP\XC8M8632_MAIN.C	DI();
di                      		; 	di	                                	00002f 0081		
;	.line	52; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\5_XC8M8632_CMP\XC8M8632_MAIN.C	WDTCON = 0;				//close WDT
clr	0x1af               		; 	CLR	_WDTCON                        	000030 07af		
;	.line	53; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\5_XC8M8632_CMP\XC8M8632_MAIN.C	TC0CON = 0x00;			//bit5=0,P62为输出口
clr	0x184               		; 	CLR	_TC0CON                        	000031 0784		
;	.line	55; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\5_XC8M8632_CMP\XC8M8632_MAIN.C	PORT5 = 0x00;			//P5口输出低
clr	0x18a               		; 	CLR	_PORT5                         	000032 078a		
;	.line	56; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\5_XC8M8632_CMP\XC8M8632_MAIN.C	PORT6 = 0x00;			//P6
clr	0x18b               		; 	CLR	_PORT6                         	000033 078b		
;	.line	58; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\5_XC8M8632_CMP\XC8M8632_MAIN.C	P5CON = 0x00;			//P5口设为输出 0:out 1:in 
clr	0x18d               		; 	CLR	_P5CON                         	000034 078d		
;	.line	59; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\5_XC8M8632_CMP\XC8M8632_MAIN.C	P6CON = 0x00;			//P6  
clr	0x18e               		; 	CLR	_P6CON                         	000035 078e		
;	.line	61; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\5_XC8M8632_CMP\XC8M8632_MAIN.C	P5PH = 0xff;			//P5上拉 0:enadle 
mov	a, @0xff            		; 	MOV	A,@0xff                        	000036 c0ff		
mov	0x190, a            		; 	MOV	_P5PH,A                        	000037 0390		
;	.line	62; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\5_XC8M8632_CMP\XC8M8632_MAIN.C	P6PH = 0xff;			//P6
mov	a, @0xff            		; 	MOV	A,@0xff                        	000038 c0ff		
mov	0x191, a            		; 	MOV	_P6PH,A                        	000039 0391		
;	.line	64; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\5_XC8M8632_CMP\XC8M8632_MAIN.C	P5PD = 0xff;			//P5下拉 0:enadle
mov	a, @0xff            		; 	MOV	A,@0xff                        	00003a c0ff		
mov	0x193, a            		; 	MOV	_P5PD,A                        	00003b 0393		
;	.line	65; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\5_XC8M8632_CMP\XC8M8632_MAIN.C	P6PD = 0xff;			//P6
mov	a, @0xff            		; 	MOV	A,@0xff                        	00003c c0ff		
mov	0x194, a            		; 	MOV	_P6PD,A                        	00003d 0394		
;	.line	67; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\5_XC8M8632_CMP\XC8M8632_MAIN.C	INTE1 = 0x00;			//
clr	0x1d7               		; 	CLR	_INTE1                         	00003e 07d7		
;	.line	68; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\5_XC8M8632_CMP\XC8M8632_MAIN.C	INTE0 = 0x20;			//CMP
mov	a, @0x20            		; 	MOV	A,@0x20                        	00003f c020		
mov	0x1d6, a            		; 	MOV	_INTE0,A                       	000040 03d6		
;	.line	69; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\5_XC8M8632_CMP\XC8M8632_MAIN.C	INTF1 = 0;
clr	0x1db               		; 	CLR	_INTF1                         	000041 07db		
;	.line	70; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\5_XC8M8632_CMP\XC8M8632_MAIN.C	INTF0 = 0;
clr	0x1da               		; 	CLR	_INTF0                         	000042 07da		
;	.line	71; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\5_XC8M8632_CMP\XC8M8632_MAIN.C	}
ret                     		; 	RET	                               	000043 0082		
;	.line	42; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\5_XC8M8632_CMP\XC8M8632_MAIN.C	for(RSR = 0x00;RSR < 0xAF;RSR++)	//清零RAM 
clr	0x180               		; 	CLR	_RSR                           	000058 0780		
mov	a, @0xaf            		; 	MOV	A,@0xaf                        	000059 c0af		
sub	a, 0x180            		; 	SUB	A,_RSR                         	00005a 0980		
jbtc	0x183, 0           		; 	JBTC	STATUS,0                      	00005b 6183		
jmp	0x60                		; 	JMP	_00114_DS_                     	00005c a060		
;	.line	43; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\5_XC8M8632_CMP\XC8M8632_MAIN.C	{IAR = 0;}
clr	0x1ff               		; 	CLR	_IAR                           	00005d 07ff		
;	.line	42; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\5_XC8M8632_CMP\XC8M8632_MAIN.C	for(RSR = 0x00;RSR < 0xAF;RSR++)	//清零RAM 
inc	0x180               		; 	INC	_RSR                           	00005e 2b80		
jmp	0x59                		; 	JMP	_00116_DS_                     	00005f a059		
;	.line	44; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\5_XC8M8632_CMP\XC8M8632_MAIN.C	IAR = 0;
clr	0x1ff               		; 	CLR	_IAR                           	000060 07ff		
;	.line	45; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\5_XC8M8632_CMP\XC8M8632_MAIN.C	}
ret                     		; 	RET	                               	000061 0082		
;	.line	36; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\5_XC8M8632_CMP\FILE_CMP.C	P5CON = 0x00;		//0:out   1:in
clr	0x18d               		; 	CLR	_P5CON                         	000062 078d		
;	.line	37; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\5_XC8M8632_CMP\FILE_CMP.C	P6AE = 0x00;		//
clr	0x1a1               		; 	CLR	_P6AE                          	000063 07a1		
;	.line	38; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\5_XC8M8632_CMP\FILE_CMP.C	P5AE = 0x00;		//模拟口	
clr	0x1a0               		; 	CLR	_P5AE                          	000064 07a0		
;	.line	39; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\5_XC8M8632_CMP\FILE_CMP.C	ADCON1 = 0x01;		//bit<2:0>:000-VDD,001-2V,010-3V,011-4V,111-P62输入
mov	a, @0x1             		; 	MOV	A,@0x01                        	000065 c001		
mov	0x1a7, a            		; 	MOV	_ADCON1,A                      	000066 03a7		
;	.line	40; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\5_XC8M8632_CMP\FILE_CMP.C	CMPCON0 = 0x95;		//CMP使能与分压设置
mov	a, @0x95            		; 	MOV	A,@0x95                        	000067 c095		
mov	0x1c8, a            		; 	MOV	_CMPCON0,A                     	000068 03c8		
;	.line	41; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\5_XC8M8632_CMP\FILE_CMP.C	CMPCON1 = 0x87;		//67输出 不取反 
mov	a, @0x87            		; 	MOV	A,@0x87                        	000069 c087		
mov	0x1c9, a            		; 	MOV	_CMPCON1,A                     	00006a 03c9		
;	.line	102; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\5_XC8M8632_CMP\FILE_CMP.C	}
ret                     		; 	RET	                               	00006b 0082		
