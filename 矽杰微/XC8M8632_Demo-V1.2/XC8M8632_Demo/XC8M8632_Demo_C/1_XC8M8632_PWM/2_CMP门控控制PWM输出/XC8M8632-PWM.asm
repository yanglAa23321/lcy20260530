jmp	0x39                		; 	jmp	_main                          	000000 a039		
;	.line	146; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\2_CMP门控控制PWM输出\FILE_PWM.C	file_clrRam();			//清RAM
call	0x43               		; 	CALL	_file_clrRam                  	000039 8043		
;	.line	147; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\2_CMP门控控制PWM输出\FILE_PWM.C	file_init();			//io寄存器初始化
call	0x22               		; 	CALL	_file_init                    	00003a 8022		
;	.line	148; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\2_CMP门控控制PWM输出\FILE_PWM.C	file_PWM();				//PWM设置
call	0x1                		; 	CALL	_file_PWM                     	00003b 8001		
;	.line	149; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\2_CMP门控控制PWM输出\FILE_PWM.C	file_CMP();				//CMP初始化
call	0x4d               		; 	CALL	_file_CMP                     	00003c 804d		
;	.line	150; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\2_CMP门控控制PWM输出\FILE_PWM.C	EI();					//打开总中断
ei                      		; 	ei	                                	00003d 0080		
;	.line	153; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\2_CMP门控控制PWM输出\FILE_PWM.C	CWDT();
cwdt                    		; 	CWDT	                              	00003e 0004		
;	.line	154; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\2_CMP门控控制PWM输出\FILE_PWM.C	NOP();
nop                     		; 	nop	                               	00003f 0000		
;	.line	155; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\2_CMP门控控制PWM输出\FILE_PWM.C	NOP();
nop                     		; 	nop	                               	000040 0000		
jmp	0x3e                		; 	JMP	_00125_DS_                     	000041 a03e		
;	.line	157; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\2_CMP门控控制PWM输出\FILE_PWM.C	}
ret                     		; 	RET	                               	000042 0082		
;	.line	134; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\2_CMP门控控制PWM输出\FILE_PWM.C	ADCON1 = 0x01;			//bit<2:0>:000-VDD,001-2V,010-3V,011-4V,111-P62输入
mov	a, @0x1             		; 	MOV	A,@0x01                        	00004d c001		
mov	0x1a7, a            		; 	MOV	_ADCON1,A                      	00004e 03a7		
;	.line	135; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\2_CMP门控控制PWM输出\FILE_PWM.C	CMPCON0 = 0x95;			//CMP使能与分压设置
mov	a, @0x95            		; 	MOV	A,@0x95                        	00004f c095		
mov	0x1c8, a            		; 	MOV	_CMPCON0,A                     	000050 03c8		
;	.line	136; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\2_CMP门控控制PWM输出\FILE_PWM.C	CMPCON1 = 0x87;			//67输出 不取反 
mov	a, @0x87            		; 	MOV	A,@0x87                        	000051 c087		
mov	0x1c9, a            		; 	MOV	_CMPCON1,A                     	000052 03c9		
;	.line	140; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\2_CMP门控控制PWM输出\FILE_PWM.C	}
ret                     		; 	RET	                               	000053 0082		
;	.line	101; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\2_CMP门控控制PWM输出\FILE_PWM.C	TC1PRDL = 0xa0;			//PWM1/2/3周期低8位  周期=4000*4/16M*1=1ms
mov	a, @0xa0            		; 	MOV	A,@0xa0                        	000001 c0a0		
mov	0x1b1, a            		; 	MOV	_TC1PRDL,A                     	000002 03b1		
;	.line	102; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\2_CMP门控控制PWM输出\FILE_PWM.C	TC1PRDTH = 0xf3;		//PWM1/2/3周期高四位,PWM3占空比高4位 4000=fa0
mov	a, @0xf3            		; 	MOV	A,@0xf3                        	000003 c0f3		
mov	0x1b5, a            		; 	MOV	_TC1PRDTH,A                    	000004 03b5		
;	.line	103; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\2_CMP门控控制PWM输出\FILE_PWM.C	PWM1DTL = 0xb8;			//PWM1占空比低8位 3000=bb8
mov	a, @0xb8            		; 	MOV	A,@0xb8                        	000005 c0b8		
mov	0x1b2, a            		; 	MOV	_PWM1DTL,A                     	000006 03b2		
;	.line	104; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\2_CMP门控控制PWM输出\FILE_PWM.C	PWM2DTL = 0xd0;			//PWM2占空比低8位 2000=7d0
mov	a, @0xd0            		; 	MOV	A,@0xd0                        	000007 c0d0		
mov	0x1b3, a            		; 	MOV	_PWM2DTL,A                     	000008 03b3		
;	.line	105; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\2_CMP门控控制PWM输出\FILE_PWM.C	PWM3DTL = 0xe8;			//PWM3占空比低8位 1000=3e8
mov	a, @0xe8            		; 	MOV	A,@0xe8                        	000009 c0e8		
mov	0x1b4, a            		; 	MOV	_PWM3DTL,A                     	00000a 03b4		
;	.line	106; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\2_CMP门控控制PWM输出\FILE_PWM.C	PWM21DTH = 0x7b;		//PWM2/1占空比高4位
mov	a, @0x7b            		; 	MOV	A,@0x7b                        	00000b c07b		
mov	0x1b6, a            		; 	MOV	_PWM21DTH,A                    	00000c 03b6		
;	.line	107; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\2_CMP门控控制PWM输出\FILE_PWM.C	PWMCON1 = 0x01;			//bit<6:4>=0/1:pwm3-P63/51,pwm2-P61/52,pwm1-P60/53
mov	a, @0x1             		; 	MOV	A,@0x01                        	00000d c001		
mov	0x1b7, a            		; 	MOV	_PWMCON1,A                     	00000e 03b7		
;	.line	109; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\2_CMP门控控制PWM输出\FILE_PWM.C	TC1CON = 0xa0;			//bit4:0:Fcpu  1:Fosc(不算clocks分频)
mov	a, @0xa0            		; 	MOV	A,@0xa0                        	00000f c0a0		
mov	0x1b0, a            		; 	MOV	_TC1CON,A                      	000010 03b0		
;	.line	112; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\2_CMP门控控制PWM输出\FILE_PWM.C	TC2PRDL = 0xa0;			//PWM4/5/6周期低8位 周期=4000*1/16M*1=250us
mov	a, @0xa0            		; 	MOV	A,@0xa0                        	000011 c0a0		
mov	0x1b9, a            		; 	MOV	_TC2PRDL,A                     	000012 03b9		
;	.line	113; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\2_CMP门控控制PWM输出\FILE_PWM.C	TC2PRDTH = 0xf3;		//PWM4/5/6周期高四位,PWM6占空比高4位 4000=fa0
mov	a, @0xf3            		; 	MOV	A,@0xf3                        	000013 c0f3		
mov	0x1bd, a            		; 	MOV	_TC2PRDTH,A                    	000014 03bd		
;	.line	114; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\2_CMP门控控制PWM输出\FILE_PWM.C	PWM4DTL = 0xb8;			//PWM4占空比低8位 3000=bb8
mov	a, @0xb8            		; 	MOV	A,@0xb8                        	000015 c0b8		
mov	0x1ba, a            		; 	MOV	_PWM4DTL,A                     	000016 03ba		
;	.line	115; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\2_CMP门控控制PWM输出\FILE_PWM.C	PWM5DTL = 0xd0;			//PWM5占空比低8位 2000=7d0
mov	a, @0xd0            		; 	MOV	A,@0xd0                        	000017 c0d0		
mov	0x1bb, a            		; 	MOV	_PWM5DTL,A                     	000018 03bb		
;	.line	116; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\2_CMP门控控制PWM输出\FILE_PWM.C	PWM6DTL = 0xe8;			//PWM6占空比低8位 1000=3e8
mov	a, @0xe8            		; 	MOV	A,@0xe8                        	000019 c0e8		
mov	0x1bc, a            		; 	MOV	_PWM6DTL,A                     	00001a 03bc		
;	.line	117; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\2_CMP门控控制PWM输出\FILE_PWM.C	PWM54DTH = 0x7b;		//PWM5/4占空比高4位
mov	a, @0x7b            		; 	MOV	A,@0x7b                        	00001b c07b		
mov	0x1be, a            		; 	MOV	_PWM54DTH,A                    	00001c 03be		
;	.line	118; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\2_CMP门控控制PWM输出\FILE_PWM.C	PWMCON2 = 0x01;			//bit<6:4>=0/1:pwm6-P64/66,pwm5-P65/67,pwm4-P62/50
mov	a, @0x1             		; 	MOV	A,@0x01                        	00001d c001		
mov	0x1bf, a            		; 	MOV	_PWMCON2,A                     	00001e 03bf		
;	.line	120; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\2_CMP门控控制PWM输出\FILE_PWM.C	TC2CON = 0xb0;			//bit4:0:Fcpu  1:Fosc(不算clocks分频)
mov	a, @0xb0            		; 	MOV	A,@0xb0                        	00001f c0b0		
mov	0x1b8, a            		; 	MOV	_TC2CON,A                      	000020 03b8		
;	.line	122; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\2_CMP门控控制PWM输出\FILE_PWM.C	}
ret                     		; 	RET	                               	000021 0082		
;	.line	70; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\2_CMP门控控制PWM输出\FILE_PWM.C	DI();
di                      		; 	di	                                	000022 0081		
;	.line	71; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\2_CMP门控控制PWM输出\FILE_PWM.C	WDTCON = 0;				//close WDT
clr	0x1af               		; 	CLR	_WDTCON                        	000023 07af		
;	.line	72; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\2_CMP门控控制PWM输出\FILE_PWM.C	TC0C = data_tc0;		//(256-TC0C) * clocks/Fosc * TC0分频
mov	a, @0x9c            		; 	MOV	A,@0x9c                        	000024 c09c		
mov	0x185, a            		; 	MOV	_TC0C,A                        	000025 0385		
;	.line	73; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\2_CMP门控控制PWM输出\FILE_PWM.C	TC0CON = 0x89;			//bit5=0,P62为输出口
mov	a, @0x89            		; 	MOV	A,@0x89                        	000026 c089		
mov	0x184, a            		; 	MOV	_TC0CON,A                      	000027 0384		
;	.line	75; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\2_CMP门控控制PWM输出\FILE_PWM.C	PORT5 = 0x00;			//P5口输出低
clr	0x18a               		; 	CLR	_PORT5                         	000028 078a		
;	.line	76; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\2_CMP门控控制PWM输出\FILE_PWM.C	PORT6 = 0x00;			//P6
clr	0x18b               		; 	CLR	_PORT6                         	000029 078b		
;	.line	78; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\2_CMP门控控制PWM输出\FILE_PWM.C	P5CON = 0x00;			//P5口设为输出 0:out 1:in
clr	0x18d               		; 	CLR	_P5CON                         	00002a 078d		
;	.line	79; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\2_CMP门控控制PWM输出\FILE_PWM.C	P6CON = 0x00;			//P6
clr	0x18e               		; 	CLR	_P6CON                         	00002b 078e		
;	.line	81; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\2_CMP门控控制PWM输出\FILE_PWM.C	P5PH = 0xff;			//P5上拉 0:enadle 
mov	a, @0xff            		; 	MOV	A,@0xff                        	00002c c0ff		
mov	0x190, a            		; 	MOV	_P5PH,A                        	00002d 0390		
;	.line	82; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\2_CMP门控控制PWM输出\FILE_PWM.C	P6PH = 0xff;			//P6
mov	a, @0xff            		; 	MOV	A,@0xff                        	00002e c0ff		
mov	0x191, a            		; 	MOV	_P6PH,A                        	00002f 0391		
;	.line	84; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\2_CMP门控控制PWM输出\FILE_PWM.C	P5PD = 0xff;			//P5下拉 0:enadle
mov	a, @0xff            		; 	MOV	A,@0xff                        	000030 c0ff		
mov	0x193, a            		; 	MOV	_P5PD,A                        	000031 0393		
;	.line	85; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\2_CMP门控控制PWM输出\FILE_PWM.C	P6PD = 0xff;			//P6
mov	a, @0xff            		; 	MOV	A,@0xff                        	000032 c0ff		
mov	0x194, a            		; 	MOV	_P6PD,A                        	000033 0394		
;	.line	87; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\2_CMP门控控制PWM输出\FILE_PWM.C	INTE1 = 0x00;			//bit2:TC2中断  bit1:TC1中断
clr	0x1d7               		; 	CLR	_INTE1                         	000034 07d7		
;	.line	88; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\2_CMP门控控制PWM输出\FILE_PWM.C	INTE0 = 0x00;			//bit7:PWM2占空比中断
clr	0x1d6               		; 	CLR	_INTE0                         	000035 07d6		
;	.line	89; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\2_CMP门控控制PWM输出\FILE_PWM.C	INTF1 = 0;
clr	0x1db               		; 	CLR	_INTF1                         	000036 07db		
;	.line	90; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\2_CMP门控控制PWM输出\FILE_PWM.C	INTF0 = 0;
clr	0x1da               		; 	CLR	_INTF0                         	000037 07da		
;	.line	91; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\2_CMP门控控制PWM输出\FILE_PWM.C	}
ret                     		; 	RET	                               	000038 0082		
;	.line	61; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\2_CMP门控控制PWM输出\FILE_PWM.C	for(RSR = 0x00;RSR < 0xAF;RSR++)	//清零 BANK0 RAM 
clr	0x180               		; 	CLR	_RSR                           	000043 0780		
mov	a, @0xaf            		; 	MOV	A,@0xaf                        	000044 c0af		
sub	a, 0x180            		; 	SUB	A,_RSR                         	000045 0980		
jbtc	0x183, 0           		; 	JBTC	STATUS,0                      	000046 6183		
jmp	0x4b                		; 	JMP	_00105_DS_                     	000047 a04b		
;	.line	62; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\2_CMP门控控制PWM输出\FILE_PWM.C	{IAR = 0;}
clr	0x1ff               		; 	CLR	_IAR                           	000048 07ff		
;	.line	61; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\2_CMP门控控制PWM输出\FILE_PWM.C	for(RSR = 0x00;RSR < 0xAF;RSR++)	//清零 BANK0 RAM 
inc	0x180               		; 	INC	_RSR                           	000049 2b80		
jmp	0x44                		; 	JMP	_00107_DS_                     	00004a a044		
;	.line	63; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\2_CMP门控控制PWM输出\FILE_PWM.C	IAR = 0;
clr	0x1ff               		; 	CLR	_IAR                           	00004b 07ff		
;	.line	64; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\2_CMP门控控制PWM输出\FILE_PWM.C	}
ret                     		; 	RET	                               	00004c 0082		
