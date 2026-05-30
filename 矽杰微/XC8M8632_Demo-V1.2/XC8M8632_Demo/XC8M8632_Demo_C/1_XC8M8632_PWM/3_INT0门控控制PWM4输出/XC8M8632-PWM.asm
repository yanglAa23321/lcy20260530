jmp	0x4f                		; 	jmp	_main                          	000000 a04f		
;	.line	24; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\3_INT0门控控制PWM4输出\FILE_PWM.C	__asm__("org 0x08");	//中断入口地址
;	.line	46; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\3_INT0门控控制PWM4输出\FILE_PWM.C	if(INT0IF)				//bit3:INT0IF清0
jbts	0x1da, 0x3         		; 	JBTS	_INTF0bits,3                  	000008 77da		
jmp	0x19                		; 	JMP	END_OF_INTERRUPT               	000009 a019		
;	.line	48; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\3_INT0门控控制PWM4输出\FILE_PWM.C	INTF0 = 0xf7;
mov	a, @0xf7            		; 	MOV	A,@0xf7                        	00000a c0f7		
mov	0x1da, a            		; 	MOV	_INTF0,A                       	00000b 03da		
;	.line	49; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\3_INT0门控控制PWM4输出\FILE_PWM.C	PORT5_3 = !PORT5_3;
clr	0x2                 		; 	CLR	r0x1000                        	00000c 0602		
jbtc	0x18a, 0x3         		; 	JBTC	_PORT5bits,3                  	00000d 678a		
inc	0x2                 		; 	INC	r0x1000                        	00000e 2a02		
mov	a, 0x2              		; 	MOV	A,r0x1000                      	00000f 2002		
mov	a, @0               		; 	MOV	A,@0x00                        	000010 c000		
jbtc	0x183, 0x2         		; 	JBTC	STATUS,2                      	000011 6583		
mov	a, @0x1             		; 	MOV	A,@0x01                        	000012 c001		
mov	0x2, a              		; 	MOV	r0x1000,A                      	000013 0202		
rca	0x2                 		; 	RCA	r0x1000                        	000014 3002		
jbts	0x183, 0           		; 	JBTS	STATUS,0                      	000015 7183		
btc	0x18a, 0x3          		; 	BTC	_PORT5bits,3                   	000016 478a		
jbtc	0x183, 0           		; 	JBTC	STATUS,0                      	000017 6183		
bts	0x18a, 0x3          		; 	BTS	_PORT5bits,3                   	000018 578a		
;	.line	51; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\3_INT0门控控制PWM4输出\FILE_PWM.C	}
reti                    		; 	RETI	                              	000019 0083		
;	.line	128; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\3_INT0门控控制PWM4输出\FILE_PWM.C	file_clrRam();			//清RAM
call	0x45               		; 	CALL	_file_clrRam                  	00004f 8045		
;	.line	129; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\3_INT0门控控制PWM4输出\FILE_PWM.C	file_init();			//io寄存器初始化
call	0x1a               		; 	CALL	_file_init                    	000050 801a		
;	.line	130; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\3_INT0门控控制PWM4输出\FILE_PWM.C	file_PWM();				//PWM设置
call	0x32               		; 	CALL	_file_PWM                     	000051 8032		
;	.line	131; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\3_INT0门控控制PWM4输出\FILE_PWM.C	EI();					//打开总中断
ei                      		; 	ei	                                	000052 0080		
;	.line	134; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\3_INT0门控控制PWM4输出\FILE_PWM.C	CWDT();
cwdt                    		; 	CWDT	                              	000053 0004		
;	.line	135; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\3_INT0门控控制PWM4输出\FILE_PWM.C	NOP();
nop                     		; 	nop	                               	000054 0000		
;	.line	136; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\3_INT0门控控制PWM4输出\FILE_PWM.C	NOP();
nop                     		; 	nop	                               	000055 0000		
jmp	0x53                		; 	JMP	_00128_DS_                     	000056 a053		
;	.line	138; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\3_INT0门控控制PWM4输出\FILE_PWM.C	}
ret                     		; 	RET	                               	000057 0082		
;	.line	109; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\3_INT0门控控制PWM4输出\FILE_PWM.C	TC2PRDL = 0xa0;			//PWM4/5/6周期低8位 周期=4000*1/16M*1=250us
mov	a, @0xa0            		; 	MOV	A,@0xa0                        	000032 c0a0		
mov	0x1b9, a            		; 	MOV	_TC2PRDL,A                     	000033 03b9		
;	.line	110; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\3_INT0门控控制PWM4输出\FILE_PWM.C	TC2PRDTH = 0xf3;		//PWM4/5/6周期高四位,PWM6占空比高4位 4000=fa0
mov	a, @0xf3            		; 	MOV	A,@0xf3                        	000034 c0f3		
mov	0x1bd, a            		; 	MOV	_TC2PRDTH,A                    	000035 03bd		
;	.line	111; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\3_INT0门控控制PWM4输出\FILE_PWM.C	PWM4DTL = 0xb8;			//PWM4占空比低8位 3000=bb8
mov	a, @0xb8            		; 	MOV	A,@0xb8                        	000036 c0b8		
mov	0x1ba, a            		; 	MOV	_PWM4DTL,A                     	000037 03ba		
;	.line	112; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\3_INT0门控控制PWM4输出\FILE_PWM.C	PWM5DTL = 0xd0;			//PWM5占空比低8位 2000=7d0
mov	a, @0xd0            		; 	MOV	A,@0xd0                        	000038 c0d0		
mov	0x1bb, a            		; 	MOV	_PWM5DTL,A                     	000039 03bb		
;	.line	113; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\3_INT0门控控制PWM4输出\FILE_PWM.C	PWM6DTL = 0xe8;			//PWM6占空比低8位 1000=3e8
mov	a, @0xe8            		; 	MOV	A,@0xe8                        	00003a c0e8		
mov	0x1bc, a            		; 	MOV	_PWM6DTL,A                     	00003b 03bc		
;	.line	114; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\3_INT0门控控制PWM4输出\FILE_PWM.C	PWM54DTH = 0x7b;		//PWM5/4占空比高4位
mov	a, @0x7b            		; 	MOV	A,@0x7b                        	00003c c07b		
mov	0x1be, a            		; 	MOV	_PWM54DTH,A                    	00003d 03be		
;	.line	115; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\3_INT0门控控制PWM4输出\FILE_PWM.C	PWMCON2 = 0x01;			//bit<6:4>=0/1:pwm6-P64/66,pwm5-P65/67,pwm4-P62/50
mov	a, @0x1             		; 	MOV	A,@0x01                        	00003e c001		
mov	0x1bf, a            		; 	MOV	_PWMCON2,A                     	00003f 03bf		
;	.line	117; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\3_INT0门控控制PWM4输出\FILE_PWM.C	TC2CON = 0xd0;			//bit4:0:Fcpu  1:Fosc(不算clocks分频)
mov	a, @0xd0            		; 	MOV	A,@0xd0                        	000040 c0d0		
mov	0x1b8, a            		; 	MOV	_TC2CON,A                      	000041 03b8		
;	.line	120; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\3_INT0门控控制PWM4输出\FILE_PWM.C	EXINTCON = 0x20;		//bit<7:6>:INT1模式 00:禁止 01:上升沿 10:下降沿 11:电平触发
mov	a, @0x20            		; 	MOV	A,@0x20                        	000042 c020		
mov	0x1ae, a            		; 	MOV	_EXINTCON,A                    	000043 03ae		
;	.line	122; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\3_INT0门控控制PWM4输出\FILE_PWM.C	}
ret                     		; 	RET	                               	000044 0082		
;	.line	66; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\3_INT0门控控制PWM4输出\FILE_PWM.C	DI();
di                      		; 	di	                                	00001a 0081		
;	.line	67; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\3_INT0门控控制PWM4输出\FILE_PWM.C	WDTCON = 0;				//close WDT
clr	0x1af               		; 	CLR	_WDTCON                        	00001b 07af		
;	.line	68; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\3_INT0门控控制PWM4输出\FILE_PWM.C	TC0C = data_tc0;		//(256-TC0C) * clocks/Fosc * TC0分频
mov	a, @0x9c            		; 	MOV	A,@0x9c                        	00001c c09c		
mov	0x185, a            		; 	MOV	_TC0C,A                        	00001d 0385		
;	.line	69; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\3_INT0门控控制PWM4输出\FILE_PWM.C	TC0CON = 0x00;			//bit5=0,P62为输出口
clr	0x184               		; 	CLR	_TC0CON                        	00001e 0784		
;	.line	71; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\3_INT0门控控制PWM4输出\FILE_PWM.C	PORT5 = 0x00;			//P5口输出低
clr	0x18a               		; 	CLR	_PORT5                         	00001f 078a		
;	.line	72; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\3_INT0门控控制PWM4输出\FILE_PWM.C	PORT6 = 0x00;			//P6
clr	0x18b               		; 	CLR	_PORT6                         	000020 078b		
;	.line	74; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\3_INT0门控控制PWM4输出\FILE_PWM.C	P5CON = 0x01;			//P5口设为输出 0:out 1:in 50in
mov	a, @0x1             		; 	MOV	A,@0x01                        	000021 c001		
mov	0x18d, a            		; 	MOV	_P5CON,A                       	000022 038d		
;	.line	75; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\3_INT0门控控制PWM4输出\FILE_PWM.C	P6CON = 0x00;			//P6
clr	0x18e               		; 	CLR	_P6CON                         	000023 078e		
;	.line	77; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\3_INT0门控控制PWM4输出\FILE_PWM.C	P5PH = 0xff;			//P5上拉 0:enadle 
mov	a, @0xff            		; 	MOV	A,@0xff                        	000024 c0ff		
mov	0x190, a            		; 	MOV	_P5PH,A                        	000025 0390		
;	.line	78; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\3_INT0门控控制PWM4输出\FILE_PWM.C	P6PH = 0xff;			//P6
mov	a, @0xff            		; 	MOV	A,@0xff                        	000026 c0ff		
mov	0x191, a            		; 	MOV	_P6PH,A                        	000027 0391		
;	.line	80; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\3_INT0门控控制PWM4输出\FILE_PWM.C	P5PD = 0xff;			//P5下拉 0:enadle
mov	a, @0xff            		; 	MOV	A,@0xff                        	000028 c0ff		
mov	0x193, a            		; 	MOV	_P5PD,A                        	000029 0393		
;	.line	81; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\3_INT0门控控制PWM4输出\FILE_PWM.C	P6PD = 0xff;			//P6
mov	a, @0xff            		; 	MOV	A,@0xff                        	00002a c0ff		
mov	0x194, a            		; 	MOV	_P6PD,A                        	00002b 0394		
;	.line	83; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\3_INT0门控控制PWM4输出\FILE_PWM.C	INTE1 = 0x00;			//bit2:TC2中断  bit1:TC1中断
clr	0x1d7               		; 	CLR	_INTE1                         	00002c 07d7		
;	.line	84; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\3_INT0门控控制PWM4输出\FILE_PWM.C	INTE0 = 0x08;			//bit4:INT1 bit3:INT0
mov	a, @0x8             		; 	MOV	A,@0x08                        	00002d c008		
mov	0x1d6, a            		; 	MOV	_INTE0,A                       	00002e 03d6		
;	.line	85; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\3_INT0门控控制PWM4输出\FILE_PWM.C	INTF1 = 0;
clr	0x1db               		; 	CLR	_INTF1                         	00002f 07db		
;	.line	86; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\3_INT0门控控制PWM4输出\FILE_PWM.C	INTF0 = 0;
clr	0x1da               		; 	CLR	_INTF0                         	000030 07da		
;	.line	87; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\3_INT0门控控制PWM4输出\FILE_PWM.C	}
ret                     		; 	RET	                               	000031 0082		
;	.line	57; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\3_INT0门控控制PWM4输出\FILE_PWM.C	for(RSR = 0x00;RSR < 0xAF;RSR++)	//清零RAM 
clr	0x180               		; 	CLR	_RSR                           	000045 0780		
mov	a, @0xaf            		; 	MOV	A,@0xaf                        	000046 c0af		
sub	a, 0x180            		; 	SUB	A,_RSR                         	000047 0980		
jbtc	0x183, 0           		; 	JBTC	STATUS,0                      	000048 6183		
jmp	0x4d                		; 	JMP	_00112_DS_                     	000049 a04d		
;	.line	58; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\3_INT0门控控制PWM4输出\FILE_PWM.C	{IAR = 0;}
clr	0x1ff               		; 	CLR	_IAR                           	00004a 07ff		
;	.line	57; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\3_INT0门控控制PWM4输出\FILE_PWM.C	for(RSR = 0x00;RSR < 0xAF;RSR++)	//清零RAM 
inc	0x180               		; 	INC	_RSR                           	00004b 2b80		
jmp	0x46                		; 	JMP	_00114_DS_                     	00004c a046		
;	.line	59; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\3_INT0门控控制PWM4输出\FILE_PWM.C	IAR = 0;
clr	0x1ff               		; 	CLR	_IAR                           	00004d 07ff		
;	.line	60; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\3_INT0门控控制PWM4输出\FILE_PWM.C	}
ret                     		; 	RET	                               	00004e 0082		
