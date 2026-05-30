jmp	0x98                		; 	jmp	_main                          	000000 a098		
;	.line	33; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\1_PWMANDIPWM\FILE_PWM.C	__asm__("org 0x08");	//中断入口地址
;	.line	35; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\1_PWMANDIPWM\FILE_PWM.C	if(TC0IF)				//bit0:TC0IF清0
jbts	0x1db, 0           		; 	JBTS	_INTF1bits,0                  	000008 71db		
jmp	0x1d                		; 	JMP	_00106_DS_                     	000009 a01d		
;	.line	37; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\1_PWMANDIPWM\FILE_PWM.C	INTF1 = 0xfe;
mov	a, @0xfe            		; 	MOV	A,@0xfe                        	00000a c0fe		
mov	0x1db, a            		; 	MOV	_INTF1,A                       	00000b 03db		
;	.line	38; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\1_PWMANDIPWM\FILE_PWM.C	bit_time_1ms = 1;
bts	0x2, 0x2            		; 	BTS	_flag_mode,2                   	00000c 5402		
;	.line	39; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\1_PWMANDIPWM\FILE_PWM.C	TC0C += data_tc0;
mov	a, @0x9c            		; 	MOV	A,@0x9c                        	00000d c09c		
add	0x185, a            		; 	ADD	_TC0C,A                        	00000e 1f85		
;	.line	40; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\1_PWMANDIPWM\FILE_PWM.C	PORT5_0 = !PORT5_0;
clr	0                   		; 	CLR	r0x1001                        	00000f 0600		
jbtc	0x18a, 0           		; 	JBTC	_PORT5bits,0                  	000010 618a		
inc	0                   		; 	INC	r0x1001                        	000011 2a00		
mov	a, 0                		; 	MOV	A,r0x1001                      	000012 2000		
mov	a, @0               		; 	MOV	A,@0x00                        	000013 c000		
jbtc	0x183, 0x2         		; 	JBTC	STATUS,2                      	000014 6583		
mov	a, @0x1             		; 	MOV	A,@0x01                        	000015 c001		
mov	0, a                		; 	MOV	r0x1001,A                      	000016 0200		
mov	0x1, a              		; 	MOV	r0x1002,A                      	000017 0201		
rca	0                   		; 	RCA	r0x1001                        	000018 3000		
jbts	0x183, 0           		; 	JBTS	STATUS,0                      	000019 7183		
btc	0x18a, 0            		; 	BTC	_PORT5bits,0                   	00001a 418a		
jbtc	0x183, 0           		; 	JBTC	STATUS,0                      	00001b 6183		
bts	0x18a, 0            		; 	BTS	_PORT5bits,0                   	00001c 518a		
;	.line	43; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\1_PWMANDIPWM\FILE_PWM.C	if(TC1IF)				//bit1:TC1IF清0
jbts	0x1db, 0x1         		; 	JBTS	_INTF1bits,1                  	00001d 73db		
jmp	0x2f                		; 	JMP	_00108_DS_                     	00001e a02f		
;	.line	45; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\1_PWMANDIPWM\FILE_PWM.C	INTF1 = 0xfd;
mov	a, @0xfd            		; 	MOV	A,@0xfd                        	00001f c0fd		
mov	0x1db, a            		; 	MOV	_INTF1,A                       	000020 03db		
;	.line	46; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\1_PWMANDIPWM\FILE_PWM.C	PORT5_1 = !PORT5_1;
clr	0                   		; 	CLR	r0x1001                        	000021 0600		
jbtc	0x18a, 0x1         		; 	JBTC	_PORT5bits,1                  	000022 638a		
inc	0                   		; 	INC	r0x1001                        	000023 2a00		
mov	a, 0                		; 	MOV	A,r0x1001                      	000024 2000		
mov	a, @0               		; 	MOV	A,@0x00                        	000025 c000		
jbtc	0x183, 0x2         		; 	JBTC	STATUS,2                      	000026 6583		
mov	a, @0x1             		; 	MOV	A,@0x01                        	000027 c001		
mov	0, a                		; 	MOV	r0x1001,A                      	000028 0200		
mov	0x1, a              		; 	MOV	r0x1002,A                      	000029 0201		
rca	0                   		; 	RCA	r0x1001                        	00002a 3000		
jbts	0x183, 0           		; 	JBTS	STATUS,0                      	00002b 7183		
btc	0x18a, 0x1          		; 	BTC	_PORT5bits,1                   	00002c 438a		
jbtc	0x183, 0           		; 	JBTC	STATUS,0                      	00002d 6183		
bts	0x18a, 0x1          		; 	BTS	_PORT5bits,1                   	00002e 538a		
;	.line	49; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\1_PWMANDIPWM\FILE_PWM.C	if(TC2IF)				//bit2:TC2IF清0
jbts	0x1db, 0x2         		; 	JBTS	_INTF1bits,2                  	00002f 75db		
jmp	0x41                		; 	JMP	_00110_DS_                     	000030 a041		
;	.line	51; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\1_PWMANDIPWM\FILE_PWM.C	INTF1 = 0xfb;
mov	a, @0xfb            		; 	MOV	A,@0xfb                        	000031 c0fb		
mov	0x1db, a            		; 	MOV	_INTF1,A                       	000032 03db		
;	.line	52; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\1_PWMANDIPWM\FILE_PWM.C	PORT5_2 = !PORT5_2;
clr	0                   		; 	CLR	r0x1001                        	000033 0600		
jbtc	0x18a, 0x2         		; 	JBTC	_PORT5bits,2                  	000034 658a		
inc	0                   		; 	INC	r0x1001                        	000035 2a00		
mov	a, 0                		; 	MOV	A,r0x1001                      	000036 2000		
mov	a, @0               		; 	MOV	A,@0x00                        	000037 c000		
jbtc	0x183, 0x2         		; 	JBTC	STATUS,2                      	000038 6583		
mov	a, @0x1             		; 	MOV	A,@0x01                        	000039 c001		
mov	0, a                		; 	MOV	r0x1001,A                      	00003a 0200		
mov	0x1, a              		; 	MOV	r0x1002,A                      	00003b 0201		
rca	0                   		; 	RCA	r0x1001                        	00003c 3000		
jbts	0x183, 0           		; 	JBTS	STATUS,0                      	00003d 7183		
btc	0x18a, 0x2          		; 	BTC	_PORT5bits,2                   	00003e 458a		
jbtc	0x183, 0           		; 	JBTC	STATUS,0                      	00003f 6183		
bts	0x18a, 0x2          		; 	BTS	_PORT5bits,2                   	000040 558a		
;	.line	55; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\1_PWMANDIPWM\FILE_PWM.C	if(PWM2DTIF)			//bit7:PWM2DTIF清0
jbts	0x1da, 0x7         		; 	JBTS	_INTF0bits,7                  	000041 7fda		
jmp	0x53                		; 	JMP	END_OF_INTERRUPT               	000042 a053		
;	.line	57; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\1_PWMANDIPWM\FILE_PWM.C	INTF0 = 0x7f;
mov	a, @0x7f            		; 	MOV	A,@0x7f                        	000043 c07f		
mov	0x1da, a            		; 	MOV	_INTF0,A                       	000044 03da		
;	.line	58; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\1_PWMANDIPWM\FILE_PWM.C	PORT5_3 = !PORT5_3;
clr	0                   		; 	CLR	r0x1001                        	000045 0600		
jbtc	0x18a, 0x3         		; 	JBTC	_PORT5bits,3                  	000046 678a		
inc	0                   		; 	INC	r0x1001                        	000047 2a00		
mov	a, 0                		; 	MOV	A,r0x1001                      	000048 2000		
mov	a, @0               		; 	MOV	A,@0x00                        	000049 c000		
jbtc	0x183, 0x2         		; 	JBTC	STATUS,2                      	00004a 6583		
mov	a, @0x1             		; 	MOV	A,@0x01                        	00004b c001		
mov	0, a                		; 	MOV	r0x1001,A                      	00004c 0200		
mov	0x1, a              		; 	MOV	r0x1002,A                      	00004d 0201		
rca	0                   		; 	RCA	r0x1001                        	00004e 3000		
jbts	0x183, 0           		; 	JBTS	STATUS,0                      	00004f 7183		
btc	0x18a, 0x3          		; 	BTC	_PORT5bits,3                   	000050 478a		
jbtc	0x183, 0           		; 	JBTC	STATUS,0                      	000051 6183		
bts	0x18a, 0x3          		; 	BTS	_PORT5bits,3                   	000052 578a		
;	.line	60; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\1_PWMANDIPWM\FILE_PWM.C	}
reti                    		; 	RETI	                              	000053 0083		
;	.line	137; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\1_PWMANDIPWM\FILE_PWM.C	file_clrRam();			//清RAM
call	0x8e               		; 	CALL	_file_clrRam                  	000098 808e		
;	.line	138; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\1_PWMANDIPWM\FILE_PWM.C	file_init();			//io寄存器初始化
call	0x75               		; 	CALL	_file_init                    	000099 8075		
;	.line	139; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\1_PWMANDIPWM\FILE_PWM.C	file_PWM();				//PWM设置
call	0x54               		; 	CALL	_file_PWM                     	00009a 8054		
;	.line	140; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\1_PWMANDIPWM\FILE_PWM.C	EI();					//打开总中断
ei                      		; 	ei	                                	00009b 0080		
;	.line	143; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\1_PWMANDIPWM\FILE_PWM.C	CWDT();
cwdt                    		; 	CWDT	                              	00009c 0004		
;	.line	144; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\1_PWMANDIPWM\FILE_PWM.C	NOP();
nop                     		; 	nop	                               	00009d 0000		
;	.line	145; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\1_PWMANDIPWM\FILE_PWM.C	NOP();
nop                     		; 	nop	                               	00009e 0000		
jmp	0x9c                		; 	JMP	_00134_DS_                     	00009f a09c		
;	.line	147; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\1_PWMANDIPWM\FILE_PWM.C	}
ret                     		; 	RET	                               	0000a0 0082		
;	.line	105; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\1_PWMANDIPWM\FILE_PWM.C	TC1PRDL = 0xa0;			//PWM1/2/3周期低8位 4000=fa0
mov	a, @0xa0            		; 	MOV	A,@0xa0                        	000054 c0a0		
mov	0x1b1, a            		; 	MOV	_TC1PRDL,A                     	000055 03b1		
;	.line	106; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\1_PWMANDIPWM\FILE_PWM.C	TC1PRDTH = 0xf3;		//PWM1/2/3周期高四位,PWM3占空比高4位
mov	a, @0xf3            		; 	MOV	A,@0xf3                        	000056 c0f3		
mov	0x1b5, a            		; 	MOV	_TC1PRDTH,A                    	000057 03b5		
;	.line	107; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\1_PWMANDIPWM\FILE_PWM.C	PWM1DTL = 0xb8;			//PWM1占空比低8位 3000=bb8
mov	a, @0xb8            		; 	MOV	A,@0xb8                        	000058 c0b8		
mov	0x1b2, a            		; 	MOV	_PWM1DTL,A                     	000059 03b2		
;	.line	108; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\1_PWMANDIPWM\FILE_PWM.C	PWM2DTL = 0xd0;			//PWM2占空比低8位 2000=7d0
mov	a, @0xd0            		; 	MOV	A,@0xd0                        	00005a c0d0		
mov	0x1b3, a            		; 	MOV	_PWM2DTL,A                     	00005b 03b3		
;	.line	109; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\1_PWMANDIPWM\FILE_PWM.C	PWM3DTL = 0xe8;			//PWM3占空比低8位 1000=3e8
mov	a, @0xe8            		; 	MOV	A,@0xe8                        	00005c c0e8		
mov	0x1b4, a            		; 	MOV	_PWM3DTL,A                     	00005d 03b4		
;	.line	110; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\1_PWMANDIPWM\FILE_PWM.C	PWM21DTH = 0x7b;		//PWM2/1占空比高4位
mov	a, @0x7b            		; 	MOV	A,@0x7b                        	00005e c07b		
mov	0x1b6, a            		; 	MOV	_PWM21DTH,A                    	00005f 03b6		
;	.line	111; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\1_PWMANDIPWM\FILE_PWM.C	PWMCON1 = 0x07;			//bit<6:4>=0/1:pwm3-P63/51,pwm2-P61/52,pwm1-P60/53
mov	a, @0x7             		; 	MOV	A,@0x07                        	000060 c007		
mov	0x1b7, a            		; 	MOV	_PWMCON1,A                     	000061 03b7		
;	.line	113; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\1_PWMANDIPWM\FILE_PWM.C	TC1CON = 0x80;			//bit4:0:Fcpu  1:Fosc(不算clocks分频)
mov	a, @0x80            		; 	MOV	A,@0x80                        	000062 c080		
mov	0x1b0, a            		; 	MOV	_TC1CON,A                      	000063 03b0		
;	.line	117; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\1_PWMANDIPWM\FILE_PWM.C	TC2PRDL = 0xa0;			//PWM4/5/6周期低8位 4000=fa0
mov	a, @0xa0            		; 	MOV	A,@0xa0                        	000064 c0a0		
mov	0x1b9, a            		; 	MOV	_TC2PRDL,A                     	000065 03b9		
;	.line	118; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\1_PWMANDIPWM\FILE_PWM.C	TC2PRDTH = 0xf3;		//PWM4/5/6周期高四位,PWM6占空比高4位
mov	a, @0xf3            		; 	MOV	A,@0xf3                        	000066 c0f3		
mov	0x1bd, a            		; 	MOV	_TC2PRDTH,A                    	000067 03bd		
;	.line	119; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\1_PWMANDIPWM\FILE_PWM.C	PWM4DTL = 0xb8;			//PWM4占空比低8位 3000=bb8
mov	a, @0xb8            		; 	MOV	A,@0xb8                        	000068 c0b8		
mov	0x1ba, a            		; 	MOV	_PWM4DTL,A                     	000069 03ba		
;	.line	120; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\1_PWMANDIPWM\FILE_PWM.C	PWM5DTL = 0xd0;			//PWM5占空比低8位 2000=7d0
mov	a, @0xd0            		; 	MOV	A,@0xd0                        	00006a c0d0		
mov	0x1bb, a            		; 	MOV	_PWM5DTL,A                     	00006b 03bb		
;	.line	121; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\1_PWMANDIPWM\FILE_PWM.C	PWM6DTL = 0xe8;			//PWM6占空比低8位 1000=3e8
mov	a, @0xe8            		; 	MOV	A,@0xe8                        	00006c c0e8		
mov	0x1bc, a            		; 	MOV	_PWM6DTL,A                     	00006d 03bc		
;	.line	122; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\1_PWMANDIPWM\FILE_PWM.C	PWM54DTH = 0x7b;		//PWM5/4占空比高4位
mov	a, @0x7b            		; 	MOV	A,@0x7b                        	00006e c07b		
mov	0x1be, a            		; 	MOV	_PWM54DTH,A                    	00006f 03be		
;	.line	123; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\1_PWMANDIPWM\FILE_PWM.C	PWMCON2 = 0x07;			//bit<6:4>=0/1:pwm6-P64/66,pwm5-P65/67,pwm4-P62/50
mov	a, @0x7             		; 	MOV	A,@0x07                        	000070 c007		
mov	0x1bf, a            		; 	MOV	_PWMCON2,A                     	000071 03bf		
;	.line	125; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\1_PWMANDIPWM\FILE_PWM.C	TC2CON = 0x90;			//bit4:0:Fcpu  1:Fosc(不算clocks分频)
mov	a, @0x90            		; 	MOV	A,@0x90                        	000072 c090		
mov	0x1b8, a            		; 	MOV	_TC2CON,A                      	000073 03b8		
;	.line	131; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\1_PWMANDIPWM\FILE_PWM.C	}
ret                     		; 	RET	                               	000074 0082		
;	.line	75; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\1_PWMANDIPWM\FILE_PWM.C	DI();
di                      		; 	di	                                	000075 0081		
;	.line	76; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\1_PWMANDIPWM\FILE_PWM.C	WDTCON = 0;				//close WDT
clr	0x1af               		; 	CLR	_WDTCON                        	000076 07af		
;	.line	77; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\1_PWMANDIPWM\FILE_PWM.C	TC0C = data_tc0;		//(256-TC0C) * clocks/Fosc * TC0分频
mov	a, @0x9c            		; 	MOV	A,@0x9c                        	000077 c09c		
mov	0x185, a            		; 	MOV	_TC0C,A                        	000078 0385		
;	.line	78; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\1_PWMANDIPWM\FILE_PWM.C	TC0CON = 0x89;			//bit5=0,P62为输出口
mov	a, @0x89            		; 	MOV	A,@0x89                        	000079 c089		
mov	0x184, a            		; 	MOV	_TC0CON,A                      	00007a 0384		
;	.line	80; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\1_PWMANDIPWM\FILE_PWM.C	PORT5 = 0x00;			//P5口输出低
clr	0x18a               		; 	CLR	_PORT5                         	00007b 078a		
;	.line	81; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\1_PWMANDIPWM\FILE_PWM.C	PORT6 = 0x00;			//P6
clr	0x18b               		; 	CLR	_PORT6                         	00007c 078b		
;	.line	83; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\1_PWMANDIPWM\FILE_PWM.C	P5CON = 0x00;			//P5口设为输出 0:out 1:in
clr	0x18d               		; 	CLR	_P5CON                         	00007d 078d		
;	.line	84; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\1_PWMANDIPWM\FILE_PWM.C	P6CON = 0x00;			//P6
clr	0x18e               		; 	CLR	_P6CON                         	00007e 078e		
;	.line	86; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\1_PWMANDIPWM\FILE_PWM.C	P5PH = 0xff;			//P5上拉 0:enadle 
mov	a, @0xff            		; 	MOV	A,@0xff                        	00007f c0ff		
mov	0x190, a            		; 	MOV	_P5PH,A                        	000080 0390		
;	.line	87; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\1_PWMANDIPWM\FILE_PWM.C	P6PH = 0xff;			//P6
mov	a, @0xff            		; 	MOV	A,@0xff                        	000081 c0ff		
mov	0x191, a            		; 	MOV	_P6PH,A                        	000082 0391		
;	.line	89; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\1_PWMANDIPWM\FILE_PWM.C	P5PD = 0xff;			//P5下拉 0:enadle
mov	a, @0xff            		; 	MOV	A,@0xff                        	000083 c0ff		
mov	0x193, a            		; 	MOV	_P5PD,A                        	000084 0393		
;	.line	90; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\1_PWMANDIPWM\FILE_PWM.C	P6PD = 0xff;			//P6
mov	a, @0xff            		; 	MOV	A,@0xff                        	000085 c0ff		
mov	0x194, a            		; 	MOV	_P6PD,A                        	000086 0394		
;	.line	92; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\1_PWMANDIPWM\FILE_PWM.C	INTE1 = 0x07;			//bit2:TC2中断  bit1:TC1中断 bit0:TC0中断
mov	a, @0x7             		; 	MOV	A,@0x07                        	000087 c007		
mov	0x1d7, a            		; 	MOV	_INTE1,A                       	000088 03d7		
;	.line	93; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\1_PWMANDIPWM\FILE_PWM.C	INTE0 = 0x80;			//bit7:PWM2占空比中断
mov	a, @0x80            		; 	MOV	A,@0x80                        	000089 c080		
mov	0x1d6, a            		; 	MOV	_INTE0,A                       	00008a 03d6		
;	.line	94; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\1_PWMANDIPWM\FILE_PWM.C	INTF1 = 0;
clr	0x1db               		; 	CLR	_INTF1                         	00008b 07db		
;	.line	95; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\1_PWMANDIPWM\FILE_PWM.C	INTF0 = 0;
clr	0x1da               		; 	CLR	_INTF0                         	00008c 07da		
;	.line	96; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\1_PWMANDIPWM\FILE_PWM.C	}
ret                     		; 	RET	                               	00008d 0082		
;	.line	66; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\1_PWMANDIPWM\FILE_PWM.C	for(RSR = 0x00;RSR < 0xAF;RSR++)	//清零 BANK0 RAM 
clr	0x180               		; 	CLR	_RSR                           	00008e 0780		
mov	a, @0xaf            		; 	MOV	A,@0xaf                        	00008f c0af		
sub	a, 0x180            		; 	SUB	A,_RSR                         	000090 0980		
jbtc	0x183, 0           		; 	JBTC	STATUS,0                      	000091 6183		
jmp	0x96                		; 	JMP	_00118_DS_                     	000092 a096		
;	.line	67; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\1_PWMANDIPWM\FILE_PWM.C	{IAR = 0;}
clr	0x1ff               		; 	CLR	_IAR                           	000093 07ff		
;	.line	66; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\1_PWMANDIPWM\FILE_PWM.C	for(RSR = 0x00;RSR < 0xAF;RSR++)	//清零 BANK0 RAM 
inc	0x180               		; 	INC	_RSR                           	000094 2b80		
jmp	0x8f                		; 	JMP	_00120_DS_                     	000095 a08f		
;	.line	68; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\1_PWMANDIPWM\FILE_PWM.C	IAR = 0;
clr	0x1ff               		; 	CLR	_IAR                           	000096 07ff		
;	.line	69; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\1_XC8M8632_PWM\1_PWMANDIPWM\FILE_PWM.C	}
ret                     		; 	RET	                               	000097 0082		
