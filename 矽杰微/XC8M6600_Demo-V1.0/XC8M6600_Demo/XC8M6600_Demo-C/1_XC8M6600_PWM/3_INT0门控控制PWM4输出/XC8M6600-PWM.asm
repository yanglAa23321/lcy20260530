jmp	0x96                		; 	jmp	_main                          	000000 a096		
;	.line	24; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\1_XC8M6600_PWM\3_INT0门控控制PWM4输出\FILE_PWM.C	__asm__("org 0x08");	//中断入口地址
;	.line	26; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\1_XC8M6600_PWM\3_INT0门控控制PWM4输出\FILE_PWM.C	if(TC0IF)				//bit0:TC0IF清0
jbts	0x1db, 0           		; 	JBTS	_INTF1bits,0                  	000008 71db		
jmp	0x1d                		; 	JMP	_00106_DS_                     	000009 a01d		
;	.line	28; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\1_XC8M6600_PWM\3_INT0门控控制PWM4输出\FILE_PWM.C	INTF1 = 0xfe;
mov	a, @0xfe            		; 	MOV	A,@0xfe                        	00000a c0fe		
mov	0x1db, a            		; 	MOV	_INTF1,A                       	00000b 03db		
;	.line	29; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\1_XC8M6600_PWM\3_INT0门控控制PWM4输出\FILE_PWM.C	TC0C += 0x6;
mov	a, @0x6             		; 	MOV	A,@0x06                        	00000c c006		
add	0x1c1, a            		; 	ADD	_TC0C,A                        	00000d 1fc1		
;	.line	30; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\1_XC8M6600_PWM\3_INT0门控控制PWM4输出\FILE_PWM.C	bit_time_1ms = 1;
bts	0x2, 0x2            		; 	BTS	_flag_mode,2                   	00000e 5402		
;	.line	31; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\1_XC8M6600_PWM\3_INT0门控控制PWM4输出\FILE_PWM.C	PORT7_0 = !PORT7_0;
clr	0                   		; 	CLR	r0x1001                        	00000f 0600		
jbtc	0x18c, 0           		; 	JBTC	_PORT7bits,0                  	000010 618c		
inc	0                   		; 	INC	r0x1001                        	000011 2a00		
mov	a, 0                		; 	MOV	A,r0x1001                      	000012 2000		
mov	a, @0               		; 	MOV	A,@0x00                        	000013 c000		
jbtc	0x183, 0x2         		; 	JBTC	STATUS,2                      	000014 6583		
mov	a, @0x1             		; 	MOV	A,@0x01                        	000015 c001		
mov	0, a                		; 	MOV	r0x1001,A                      	000016 0200		
mov	0x1, a              		; 	MOV	r0x1002,A                      	000017 0201		
rca	0                   		; 	RCA	r0x1001                        	000018 3000		
jbts	0x183, 0           		; 	JBTS	STATUS,0                      	000019 7183		
btc	0x18c, 0            		; 	BTC	_PORT7bits,0                   	00001a 418c		
jbtc	0x183, 0           		; 	JBTC	STATUS,0                      	00001b 6183		
bts	0x18c, 0            		; 	BTS	_PORT7bits,0                   	00001c 518c		
;	.line	34; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\1_XC8M6600_PWM\3_INT0门控控制PWM4输出\FILE_PWM.C	if(TC1IF)				//bit1:TC1IF清0
jbts	0x1db, 0x1         		; 	JBTS	_INTF1bits,1                  	00001d 73db		
jmp	0x2f                		; 	JMP	_00108_DS_                     	00001e a02f		
;	.line	36; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\1_XC8M6600_PWM\3_INT0门控控制PWM4输出\FILE_PWM.C	INTF1 = 0xfd;
mov	a, @0xfd            		; 	MOV	A,@0xfd                        	00001f c0fd		
mov	0x1db, a            		; 	MOV	_INTF1,A                       	000020 03db		
;	.line	37; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\1_XC8M6600_PWM\3_INT0门控控制PWM4输出\FILE_PWM.C	PORT7_1 = !PORT7_1;
clr	0                   		; 	CLR	r0x1001                        	000021 0600		
jbtc	0x18c, 0x1         		; 	JBTC	_PORT7bits,1                  	000022 638c		
inc	0                   		; 	INC	r0x1001                        	000023 2a00		
mov	a, 0                		; 	MOV	A,r0x1001                      	000024 2000		
mov	a, @0               		; 	MOV	A,@0x00                        	000025 c000		
jbtc	0x183, 0x2         		; 	JBTC	STATUS,2                      	000026 6583		
mov	a, @0x1             		; 	MOV	A,@0x01                        	000027 c001		
mov	0, a                		; 	MOV	r0x1001,A                      	000028 0200		
mov	0x1, a              		; 	MOV	r0x1002,A                      	000029 0201		
rca	0                   		; 	RCA	r0x1001                        	00002a 3000		
jbts	0x183, 0           		; 	JBTS	STATUS,0                      	00002b 7183		
btc	0x18c, 0x1          		; 	BTC	_PORT7bits,1                   	00002c 438c		
jbtc	0x183, 0           		; 	JBTC	STATUS,0                      	00002d 6183		
bts	0x18c, 0x1          		; 	BTS	_PORT7bits,1                   	00002e 538c		
;	.line	40; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\1_XC8M6600_PWM\3_INT0门控控制PWM4输出\FILE_PWM.C	if(TC2IF)				//bit2:TC2IF清0
jbts	0x1db, 0x2         		; 	JBTS	_INTF1bits,2                  	00002f 75db		
jmp	0x41                		; 	JMP	_00110_DS_                     	000030 a041		
;	.line	42; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\1_XC8M6600_PWM\3_INT0门控控制PWM4输出\FILE_PWM.C	INTF1 = 0xfb;
mov	a, @0xfb            		; 	MOV	A,@0xfb                        	000031 c0fb		
mov	0x1db, a            		; 	MOV	_INTF1,A                       	000032 03db		
;	.line	43; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\1_XC8M6600_PWM\3_INT0门控控制PWM4输出\FILE_PWM.C	PORT5_2 = !PORT5_2;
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
;	.line	46; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\1_XC8M6600_PWM\3_INT0门控控制PWM4输出\FILE_PWM.C	if(EX0IF)				//bit3:EX0IF清0
jbts	0x1da, 0x3         		; 	JBTS	_INTF0bits,3                  	000041 77da		
jmp	0x53                		; 	JMP	END_OF_INTERRUPT               	000042 a053		
;	.line	48; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\1_XC8M6600_PWM\3_INT0门控控制PWM4输出\FILE_PWM.C	INTF0 = 0xf7;
mov	a, @0xf7            		; 	MOV	A,@0xf7                        	000043 c0f7		
mov	0x1da, a            		; 	MOV	_INTF0,A                       	000044 03da		
;	.line	49; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\1_XC8M6600_PWM\3_INT0门控控制PWM4输出\FILE_PWM.C	PORT5_3 = !PORT5_3;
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
;	.line	51; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\1_XC8M6600_PWM\3_INT0门控控制PWM4输出\FILE_PWM.C	}
reti                    		; 	RETI	                              	000053 0083		
;	.line	140; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\1_XC8M6600_PWM\3_INT0门控控制PWM4输出\FILE_PWM.C	file_clrRam();			//清RAM
call	0x8c               		; 	CALL	_file_clrRam                  	000096 808c		
;	.line	141; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\1_XC8M6600_PWM\3_INT0门控控制PWM4输出\FILE_PWM.C	file_init();			//io寄存器初始化
call	0x54               		; 	CALL	_file_init                    	000097 8054		
;	.line	142; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\1_XC8M6600_PWM\3_INT0门控控制PWM4输出\FILE_PWM.C	file_PWM();				//PWM设置
call	0x75               		; 	CALL	_file_PWM                     	000098 8075		
;	.line	143; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\1_XC8M6600_PWM\3_INT0门控控制PWM4输出\FILE_PWM.C	EI();					//打开总中断
ei                      		; 	ei	                                	000099 0080		
;	.line	146; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\1_XC8M6600_PWM\3_INT0门控控制PWM4输出\FILE_PWM.C	CWDT();
cwdt                    		; 	CWDT	                              	00009a 0004		
;	.line	147; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\1_XC8M6600_PWM\3_INT0门控控制PWM4输出\FILE_PWM.C	NOP();
nop                     		; 	nop	                               	00009b 0000		
;	.line	148; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\1_XC8M6600_PWM\3_INT0门控控制PWM4输出\FILE_PWM.C	NOP();
nop                     		; 	nop	                               	00009c 0000		
jmp	0x9a                		; 	JMP	_00134_DS_                     	00009d a09a		
;	.line	150; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\1_XC8M6600_PWM\3_INT0门控控制PWM4输出\FILE_PWM.C	}
ret                     		; 	RET	                               	00009e 0082		
;	.line	116; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\1_XC8M6600_PWM\3_INT0门控控制PWM4输出\FILE_PWM.C	TC2PRDL = 0xa0;			//PWM4/5/6周期低8位 4000=fa0
mov	a, @0xa0            		; 	MOV	A,@0xa0                        	000075 c0a0		
mov	0x1b9, a            		; 	MOV	_TC2PRDL,A                     	000076 03b9		
;	.line	117; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\1_XC8M6600_PWM\3_INT0门控控制PWM4输出\FILE_PWM.C	TC2PRDTH = 0xf3;		//PWM4/5/6周期高四位,PWM6占空比高4位
mov	a, @0xf3            		; 	MOV	A,@0xf3                        	000077 c0f3		
mov	0x1bd, a            		; 	MOV	_TC2PRDTH,A                    	000078 03bd		
;	.line	118; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\1_XC8M6600_PWM\3_INT0门控控制PWM4输出\FILE_PWM.C	PWM4DTL = 0xb8;			//PWM4占空比低8位 3000=bb8
mov	a, @0xb8            		; 	MOV	A,@0xb8                        	000079 c0b8		
mov	0x1ba, a            		; 	MOV	_PWM4DTL,A                     	00007a 03ba		
;	.line	119; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\1_XC8M6600_PWM\3_INT0门控控制PWM4输出\FILE_PWM.C	PWM5DTL = 0xd0;			//PWM5占空比低8位 2000=7d0
mov	a, @0xd0            		; 	MOV	A,@0xd0                        	00007b c0d0		
mov	0x1bb, a            		; 	MOV	_PWM5DTL,A                     	00007c 03bb		
;	.line	120; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\1_XC8M6600_PWM\3_INT0门控控制PWM4输出\FILE_PWM.C	PWM6DTL = 0xe8;			//PWM6占空比低8位 1000=3e8
mov	a, @0xe8            		; 	MOV	A,@0xe8                        	00007d c0e8		
mov	0x1bc, a            		; 	MOV	_PWM6DTL,A                     	00007e 03bc		
;	.line	121; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\1_XC8M6600_PWM\3_INT0门控控制PWM4输出\FILE_PWM.C	PWM7DTL = 0x20;			//PWM7占空比低8位 800=320
mov	a, @0x20            		; 	MOV	A,@0x20                        	00007f c020		
mov	0x1c2, a            		; 	MOV	_PWM7DTL,A                     	000080 03c2		
;	.line	122; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\1_XC8M6600_PWM\3_INT0门控控制PWM4输出\FILE_PWM.C	PWM7CON = 0x13;			//PWM7控制及占空比高4位寄存器
mov	a, @0x13            		; 	MOV	A,@0x13                        	000081 c013		
mov	0x1c3, a            		; 	MOV	_PWM7CON,A                     	000082 03c3		
;	.line	124; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\1_XC8M6600_PWM\3_INT0门控控制PWM4输出\FILE_PWM.C	PWM54DTH = 0x7b;		//PWM5/4占空比高4位
mov	a, @0x7b            		; 	MOV	A,@0x7b                        	000083 c07b		
mov	0x1be, a            		; 	MOV	_PWM54DTH,A                    	000084 03be		
;	.line	125; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\1_XC8M6600_PWM\3_INT0门控控制PWM4输出\FILE_PWM.C	PWMCON2 = 0x07;			//bit<6:4>=0/1:pwm6-P64/50,pwm5-P63/52,pwm4-P62/51
mov	a, @0x7             		; 	MOV	A,@0x07                        	000085 c007		
mov	0x1bf, a            		; 	MOV	_PWMCON2,A                     	000086 03bf		
;	.line	127; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\1_XC8M6600_PWM\3_INT0门控控制PWM4输出\FILE_PWM.C	TC2CON = 0xc8;			//bit6:1:EXINT0=1控制PWM4输出
mov	a, @0xc8            		; 	MOV	A,@0xc8                        	000087 c0c8		
mov	0x1b8, a            		; 	MOV	_TC2CON,A                      	000088 03b8		
;	.line	130; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\1_XC8M6600_PWM\3_INT0门控控制PWM4输出\FILE_PWM.C	EXINTCON = 0x20;		//bit<7:6>:EXINT1模式 00:禁止 01:上升沿 10:下降沿 11:电平触发
mov	a, @0x20            		; 	MOV	A,@0x20                        	000089 c020		
mov	0x1ae, a            		; 	MOV	_EXINTCON,A                    	00008a 03ae		
;	.line	134; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\1_XC8M6600_PWM\3_INT0门控控制PWM4输出\FILE_PWM.C	}
ret                     		; 	RET	                               	00008b 0082		
;	.line	66; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\1_XC8M6600_PWM\3_INT0门控控制PWM4输出\FILE_PWM.C	DI();
di                      		; 	di	                                	000054 0081		
;	.line	67; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\1_XC8M6600_PWM\3_INT0门控控制PWM4输出\FILE_PWM.C	WDTCON = 0;				//close WDT
clr	0x1af               		; 	CLR	_WDTCON                        	000055 07af		
;	.line	68; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\1_XC8M6600_PWM\3_INT0门控控制PWM4输出\FILE_PWM.C	MTP_POWER = 1;
bts	0x186, 0x5          		; 	BTS	_TBRDHbits,5                   	000056 5b86		
;	.line	69; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\1_XC8M6600_PWM\3_INT0门控控制PWM4输出\FILE_PWM.C	VDD_POWER = 1;
bts	0x186, 0x4          		; 	BTS	_TBRDHbits,4                   	000057 5986		
;	.line	70; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\1_XC8M6600_PWM\3_INT0门控控制PWM4输出\FILE_PWM.C	TC0C = 0x6;				//(256-TC0C) * 1/Fcpu * TC0分频
mov	a, @0x6             		; 	MOV	A,@0x06                        	000058 c006		
mov	0x1c1, a            		; 	MOV	_TC0C,A                        	000059 03c1		
;	.line	72; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\1_XC8M6600_PWM\3_INT0门控控制PWM4输出\FILE_PWM.C	TC0CON = 0x8b;			//bit5=0,P62为输出口
mov	a, @0x8b            		; 	MOV	A,@0x8b                        	00005a c08b		
mov	0x1c0, a            		; 	MOV	_TC0CON,A                      	00005b 03c0		
;	.line	74; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\1_XC8M6600_PWM\3_INT0门控控制PWM4输出\FILE_PWM.C	PORT5 = 0x00;			//P5口输出低
clr	0x18a               		; 	CLR	_PORT5                         	00005c 078a		
;	.line	75; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\1_XC8M6600_PWM\3_INT0门控控制PWM4输出\FILE_PWM.C	PORT6 = 0x00;			//P6
clr	0x18b               		; 	CLR	_PORT6                         	00005d 078b		
;	.line	76; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\1_XC8M6600_PWM\3_INT0门控控制PWM4输出\FILE_PWM.C	PORT7 = 0x00;			//P7
clr	0x18c               		; 	CLR	_PORT7                         	00005e 078c		
;	.line	78; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\1_XC8M6600_PWM\3_INT0门控控制PWM4输出\FILE_PWM.C	P5CON = 0x00;			//P5口设为输出 0:out 1:in
clr	0x18d               		; 	CLR	_P5CON                         	00005f 078d		
;	.line	79; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\1_XC8M6600_PWM\3_INT0门控控制PWM4输出\FILE_PWM.C	P6CON = 0x00;			//P6
clr	0x18e               		; 	CLR	_P6CON                         	000060 078e		
;	.line	80; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\1_XC8M6600_PWM\3_INT0门控控制PWM4输出\FILE_PWM.C	P7CON = 0x00;			//P7
clr	0x18f               		; 	CLR	_P7CON                         	000061 078f		
;	.line	82; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\1_XC8M6600_PWM\3_INT0门控控制PWM4输出\FILE_PWM.C	P5PH = 0xff;			//P5上拉 0:enadle 
mov	a, @0xff            		; 	MOV	A,@0xff                        	000062 c0ff		
mov	0x190, a            		; 	MOV	_P5PH,A                        	000063 0390		
;	.line	83; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\1_XC8M6600_PWM\3_INT0门控控制PWM4输出\FILE_PWM.C	P6PH = 0xff;			//P6
mov	a, @0xff            		; 	MOV	A,@0xff                        	000064 c0ff		
mov	0x191, a            		; 	MOV	_P6PH,A                        	000065 0391		
;	.line	84; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\1_XC8M6600_PWM\3_INT0门控控制PWM4输出\FILE_PWM.C	P7PH = 0xff;			//P7
mov	a, @0xff            		; 	MOV	A,@0xff                        	000066 c0ff		
mov	0x192, a            		; 	MOV	_P7PH,A                        	000067 0392		
;	.line	86; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\1_XC8M6600_PWM\3_INT0门控控制PWM4输出\FILE_PWM.C	P5PD = 0xff;			//P5下拉 0:enadle
mov	a, @0xff            		; 	MOV	A,@0xff                        	000068 c0ff		
mov	0x193, a            		; 	MOV	_P5PD,A                        	000069 0393		
;	.line	87; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\1_XC8M6600_PWM\3_INT0门控控制PWM4输出\FILE_PWM.C	P6PD = 0xff;			//P6
mov	a, @0xff            		; 	MOV	A,@0xff                        	00006a c0ff		
mov	0x194, a            		; 	MOV	_P6PD,A                        	00006b 0394		
;	.line	88; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\1_XC8M6600_PWM\3_INT0门控控制PWM4输出\FILE_PWM.C	P7PD = 0xff;			//P7
mov	a, @0xff            		; 	MOV	A,@0xff                        	00006c c0ff		
mov	0x195, a            		; 	MOV	_P7PD,A                        	00006d 0395		
;	.line	90; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\1_XC8M6600_PWM\3_INT0门控控制PWM4输出\FILE_PWM.C	INTE1 = 0x01;			//bit2:TC2中断  bit1:TC1中断 bit0:TC0中断 
mov	a, @0x1             		; 	MOV	A,@0x01                        	00006e c001		
mov	0x1d7, a            		; 	MOV	_INTE1,A                       	00006f 03d7		
;	.line	91; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\1_XC8M6600_PWM\3_INT0门控控制PWM4输出\FILE_PWM.C	INTE0 = 0x80;			//bit7:PWM7占空比中断
mov	a, @0x80            		; 	MOV	A,@0x80                        	000070 c080		
mov	0x1d6, a            		; 	MOV	_INTE0,A                       	000071 03d6		
;	.line	92; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\1_XC8M6600_PWM\3_INT0门控控制PWM4输出\FILE_PWM.C	INTF1 = 0;
clr	0x1db               		; 	CLR	_INTF1                         	000072 07db		
;	.line	93; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\1_XC8M6600_PWM\3_INT0门控控制PWM4输出\FILE_PWM.C	INTF0 = 0;
clr	0x1da               		; 	CLR	_INTF0                         	000073 07da		
;	.line	94; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\1_XC8M6600_PWM\3_INT0门控控制PWM4输出\FILE_PWM.C	}
ret                     		; 	RET	                               	000074 0082		
;	.line	57; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\1_XC8M6600_PWM\3_INT0门控控制PWM4输出\FILE_PWM.C	for(RSR = 0x00;RSR < 0xFF;RSR++)	//清零 BANK0 RAM 
clr	0x180               		; 	CLR	_RSR                           	00008c 0780		
mov	a, @0xff            		; 	MOV	A,@0xff                        	00008d c0ff		
sub	a, 0x180            		; 	SUB	A,_RSR                         	00008e 0980		
jbtc	0x183, 0           		; 	JBTC	STATUS,0                      	00008f 6183		
jmp	0x94                		; 	JMP	_00118_DS_                     	000090 a094		
;	.line	58; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\1_XC8M6600_PWM\3_INT0门控控制PWM4输出\FILE_PWM.C	{IAR = 0;}
clr	0x1ff               		; 	CLR	_IAR                           	000091 07ff		
;	.line	57; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\1_XC8M6600_PWM\3_INT0门控控制PWM4输出\FILE_PWM.C	for(RSR = 0x00;RSR < 0xFF;RSR++)	//清零 BANK0 RAM 
inc	0x180               		; 	INC	_RSR                           	000092 2b80		
jmp	0x8d                		; 	JMP	_00120_DS_                     	000093 a08d		
;	.line	59; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\1_XC8M6600_PWM\3_INT0门控控制PWM4输出\FILE_PWM.C	IAR = 0;
clr	0x1ff               		; 	CLR	_IAR                           	000094 07ff		
;	.line	60; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\1_XC8M6600_PWM\3_INT0门控控制PWM4输出\FILE_PWM.C	}
ret                     		; 	RET	                               	000095 0082		
