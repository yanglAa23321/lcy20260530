jmp	0x4a                		; 	jmp	_main                          	000000 a04a		
;	.line	23; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\12_XC8M6600_WDT\FILE_WDT.C	__asm__("org 0x08");	//中断入口地址
;	.line	25; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\12_XC8M6600_WDT\FILE_WDT.C	if(TC0IF)				//bit0:TC0IF清0
jbts	0x1db, 0           		; 	JBTS	_INTF1bits,0                  	000008 71db		
jmp	0x1c                		; 	JMP	END_OF_INTERRUPT               	000009 a01c		
;	.line	27; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\12_XC8M6600_WDT\FILE_WDT.C	INTF1 = 0xfe;
mov	a, @0xfe            		; 	MOV	A,@0xfe                        	00000a c0fe		
mov	0x1db, a            		; 	MOV	_INTF1,A                       	00000b 03db		
;	.line	28; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\12_XC8M6600_WDT\FILE_WDT.C	TC0C += 0x06;
mov	a, @0x6             		; 	MOV	A,@0x06                        	00000c c006		
add	0x1c1, a            		; 	ADD	_TC0C,A                        	00000d 1fc1		
;	.line	29; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\12_XC8M6600_WDT\FILE_WDT.C	bit_time_1ms = 1;
bts	0x1, 0x2            		; 	BTS	_flag_mode,2                   	00000e 5401		
;	.line	30; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\12_XC8M6600_WDT\FILE_WDT.C	PORT7_0 = !PORT7_0;
clr	0x3                 		; 	CLR	r0x1002                        	00000f 0603		
jbtc	0x18c, 0           		; 	JBTC	_PORT7bits,0                  	000010 618c		
inc	0x3                 		; 	INC	r0x1002                        	000011 2a03		
mov	a, 0x3              		; 	MOV	A,r0x1002                      	000012 2003		
mov	a, @0               		; 	MOV	A,@0x00                        	000013 c000		
jbtc	0x183, 0x2         		; 	JBTC	STATUS,2                      	000014 6583		
mov	a, @0x1             		; 	MOV	A,@0x01                        	000015 c001		
mov	0x3, a              		; 	MOV	r0x1002,A                      	000016 0203		
rca	0x3                 		; 	RCA	r0x1002                        	000017 3003		
jbts	0x183, 0           		; 	JBTS	STATUS,0                      	000018 7183		
btc	0x18c, 0            		; 	BTC	_PORT7bits,0                   	000019 418c		
jbtc	0x183, 0           		; 	JBTC	STATUS,0                      	00001a 6183		
bts	0x18c, 0            		; 	BTS	_PORT7bits,0                   	00001b 518c		
;	.line	32; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\12_XC8M6600_WDT\FILE_WDT.C	}
reti                    		; 	RETI	                              	00001c 0083		
;	.line	109; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\12_XC8M6600_WDT\FILE_WDT.C	if(T)
jbts	0x183, 0x4         		; 	JBTS	_STATUSbits,4                 	00004a 7983		
jmp	0x4d                		; 	JMP	_00135_DS_                     	00004b a04d		
;	.line	111; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\12_XC8M6600_WDT\FILE_WDT.C	file_clrRam();			//T=1上电复位，反之WDT复位
call	0x55               		; 	CALL	_file_clrRam                  	00004c 8055		
;	.line	113; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\12_XC8M6600_WDT\FILE_WDT.C	file_init();				//io寄存器初始化
call	0x1d               		; 	CALL	_file_init                    	00004d 801d		
;	.line	114; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\12_XC8M6600_WDT\FILE_WDT.C	EI();						//打开总中断
ei                      		; 	ei	                                	00004e 0080		
;	.line	118; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\12_XC8M6600_WDT\FILE_WDT.C	file_WDTTime();			//WDT定时
call	0x3d               		; 	CALL	_file_WDTTime                 	00004f 803d		
;	.line	119; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\12_XC8M6600_WDT\FILE_WDT.C	file_WDTWake_slep();	//WDT唤醒睡眠
call	0x5f               		; 	CALL	_file_WDTWake_slep            	000050 805f		
;	.line	120; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\12_XC8M6600_WDT\FILE_WDT.C	NOP();
nop                     		; 	nop	                               	000051 0000		
;	.line	121; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\12_XC8M6600_WDT\FILE_WDT.C	NOP();
nop                     		; 	nop	                               	000052 0000		
jmp	0x4f                		; 	JMP	_00137_DS_                     	000053 a04f		
;	.line	123; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\12_XC8M6600_WDT\FILE_WDT.C	}
ret                     		; 	RET	                               	000054 0082		
;	.line	97; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\12_XC8M6600_WDT\FILE_WDT.C	CWDT();
cwdt                    		; 	CWDT	                              	00005f 0004		
;	.line	98; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\12_XC8M6600_WDT\FILE_WDT.C	WDTCON = 0x80;		//bit<6:5>:00:2分频 01:4分频 10:8分频 11:16分频
mov	a, @0x80            		; 	MOV	A,@0x80                        	000060 c080		
mov	0x1af, a            		; 	MOV	_WDTCON,A                      	000061 03af		
;	.line	99; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\12_XC8M6600_WDT\FILE_WDT.C	DI();
di                      		; 	di	                                	000062 0081		
;	.line	100; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\12_XC8M6600_WDT\FILE_WDT.C	SLEEP();			//唤醒复位，SLEEP后语句不执行
sleep                   		; 	sleep	                             	000063 0003		
;	.line	101; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\12_XC8M6600_WDT\FILE_WDT.C	NOP();
nop                     		; 	nop	                               	000064 0000		
;	.line	102; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\12_XC8M6600_WDT\FILE_WDT.C	NOP();
nop                     		; 	nop	                               	000065 0000		
;	.line	103; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\12_XC8M6600_WDT\FILE_WDT.C	}
ret                     		; 	RET	                               	000066 0082		
;	.line	80; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\12_XC8M6600_WDT\FILE_WDT.C	if(++reg_sleep_cnt >= 10) // 
inc	0                   		; 	INC	_reg_sleep_cnt                 	00003d 2a00		
mov	a, @0xa             		; 	MOV	A,@0x0a                        	00003e c00a		
sub	a, 0                		; 	SUB	A,_reg_sleep_cnt               	00003f 0800		
jbts	0x183, 0           		; 	JBTS	STATUS,0                      	000040 7183		
jmp	0x49                		; 	JMP	_00125_DS_                     	000041 a049		
;	.line	82; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\12_XC8M6600_WDT\FILE_WDT.C	reg_sleep_cnt = 0;
clr	0                   		; 	CLR	_reg_sleep_cnt                 	000042 0600		
;	.line	83; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\12_XC8M6600_WDT\FILE_WDT.C	io_led2Out = 1;
bts	0x18c, 0x1          		; 	BTS	_PORT7bits,1                   	000043 538c		
;	.line	84; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\12_XC8M6600_WDT\FILE_WDT.C	NOP();
nop                     		; 	nop	                               	000044 0000		
;	.line	85; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\12_XC8M6600_WDT\FILE_WDT.C	NOP();
nop                     		; 	nop	                               	000045 0000		
;	.line	86; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\12_XC8M6600_WDT\FILE_WDT.C	NOP();
nop                     		; 	nop	                               	000046 0000		
;	.line	87; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\12_XC8M6600_WDT\FILE_WDT.C	NOP();		
nop                     		; 	nop	                               	000047 0000		
;	.line	88; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\12_XC8M6600_WDT\FILE_WDT.C	io_led2Out = 0;
btc	0x18c, 0x1          		; 	BTC	_PORT7bits,1                   	000048 438c		
;	.line	90; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\12_XC8M6600_WDT\FILE_WDT.C	}
ret                     		; 	RET	                               	000049 0082		
;	.line	47; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\12_XC8M6600_WDT\FILE_WDT.C	DI();
di                      		; 	di	                                	00001d 0081		
;	.line	48; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\12_XC8M6600_WDT\FILE_WDT.C	WDTCON = 0;				//close WDT
clr	0x1af               		; 	CLR	_WDTCON                        	00001e 07af		
;	.line	49; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\12_XC8M6600_WDT\FILE_WDT.C	MTP_POWER = 1;
bts	0x186, 0x5          		; 	BTS	_TBRDHbits,5                   	00001f 5b86		
;	.line	50; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\12_XC8M6600_WDT\FILE_WDT.C	VDD_POWER = 1;
bts	0x186, 0x4          		; 	BTS	_TBRDHbits,4                   	000020 5986		
;	.line	51; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\12_XC8M6600_WDT\FILE_WDT.C	TC0C = 0x06;			//(256-TC0C) * 1/Fcpu * TC0分频
mov	a, @0x6             		; 	MOV	A,@0x06                        	000021 c006		
mov	0x1c1, a            		; 	MOV	_TC0C,A                        	000022 03c1		
;	.line	52; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\12_XC8M6600_WDT\FILE_WDT.C	TC0CON = 0x8b;			//bit5=0,P62为输出口
mov	a, @0x8b            		; 	MOV	A,@0x8b                        	000023 c08b		
mov	0x1c0, a            		; 	MOV	_TC0CON,A                      	000024 03c0		
;	.line	54; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\12_XC8M6600_WDT\FILE_WDT.C	PORT5 = 0x00;			//P5口输出低
clr	0x18a               		; 	CLR	_PORT5                         	000025 078a		
;	.line	55; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\12_XC8M6600_WDT\FILE_WDT.C	PORT6 = 0x00;			//P6
clr	0x18b               		; 	CLR	_PORT6                         	000026 078b		
;	.line	56; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\12_XC8M6600_WDT\FILE_WDT.C	PORT7 = 0x00;			//P7
clr	0x18c               		; 	CLR	_PORT7                         	000027 078c		
;	.line	58; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\12_XC8M6600_WDT\FILE_WDT.C	P5CON = 0x00;			//P5口设为输出 0:out 1:in
clr	0x18d               		; 	CLR	_P5CON                         	000028 078d		
;	.line	59; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\12_XC8M6600_WDT\FILE_WDT.C	P6CON = 0x00;			//P6
clr	0x18e               		; 	CLR	_P6CON                         	000029 078e		
;	.line	60; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\12_XC8M6600_WDT\FILE_WDT.C	P7CON = 0x00;			//P7
clr	0x18f               		; 	CLR	_P7CON                         	00002a 078f		
;	.line	62; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\12_XC8M6600_WDT\FILE_WDT.C	P5PH = 0xff;			//P5上拉 0:enadle 
mov	a, @0xff            		; 	MOV	A,@0xff                        	00002b c0ff		
mov	0x190, a            		; 	MOV	_P5PH,A                        	00002c 0390		
;	.line	63; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\12_XC8M6600_WDT\FILE_WDT.C	P6PH = 0xff;			//P6
mov	a, @0xff            		; 	MOV	A,@0xff                        	00002d c0ff		
mov	0x191, a            		; 	MOV	_P6PH,A                        	00002e 0391		
;	.line	64; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\12_XC8M6600_WDT\FILE_WDT.C	P7PH = 0xff;			//P7
mov	a, @0xff            		; 	MOV	A,@0xff                        	00002f c0ff		
mov	0x192, a            		; 	MOV	_P7PH,A                        	000030 0392		
;	.line	66; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\12_XC8M6600_WDT\FILE_WDT.C	P5PD = 0xff;			//P5下拉 0:enadle
mov	a, @0xff            		; 	MOV	A,@0xff                        	000031 c0ff		
mov	0x193, a            		; 	MOV	_P5PD,A                        	000032 0393		
;	.line	67; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\12_XC8M6600_WDT\FILE_WDT.C	P6PD = 0xff;			//P6
mov	a, @0xff            		; 	MOV	A,@0xff                        	000033 c0ff		
mov	0x194, a            		; 	MOV	_P6PD,A                        	000034 0394		
;	.line	68; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\12_XC8M6600_WDT\FILE_WDT.C	P7PD = 0xff;			//P7
mov	a, @0xff            		; 	MOV	A,@0xff                        	000035 c0ff		
mov	0x195, a            		; 	MOV	_P7PD,A                        	000036 0395		
;	.line	70; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\12_XC8M6600_WDT\FILE_WDT.C	INTE1 = 0x01;			//bit0:TC0中断
mov	a, @0x1             		; 	MOV	A,@0x01                        	000037 c001		
mov	0x1d7, a            		; 	MOV	_INTE1,A                       	000038 03d7		
;	.line	71; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\12_XC8M6600_WDT\FILE_WDT.C	INTE0 = 0x00;			//
clr	0x1d6               		; 	CLR	_INTE0                         	000039 07d6		
;	.line	72; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\12_XC8M6600_WDT\FILE_WDT.C	INTF1 = 0;
clr	0x1db               		; 	CLR	_INTF1                         	00003a 07db		
;	.line	73; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\12_XC8M6600_WDT\FILE_WDT.C	INTF0 = 0;
clr	0x1da               		; 	CLR	_INTF0                         	00003b 07da		
;	.line	74; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\12_XC8M6600_WDT\FILE_WDT.C	}
ret                     		; 	RET	                               	00003c 0082		
;	.line	38; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\12_XC8M6600_WDT\FILE_WDT.C	for(RSR = 0x00;RSR < 0xFF;RSR++)	//清零 BANK0 RAM 
clr	0x180               		; 	CLR	_RSR                           	000055 0780		
mov	a, @0xff            		; 	MOV	A,@0xff                        	000056 c0ff		
sub	a, 0x180            		; 	SUB	A,_RSR                         	000057 0980		
jbtc	0x183, 0           		; 	JBTC	STATUS,0                      	000058 6183		
jmp	0x5d                		; 	JMP	_00112_DS_                     	000059 a05d		
;	.line	39; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\12_XC8M6600_WDT\FILE_WDT.C	{IAR = 0;}
clr	0x1ff               		; 	CLR	_IAR                           	00005a 07ff		
;	.line	38; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\12_XC8M6600_WDT\FILE_WDT.C	for(RSR = 0x00;RSR < 0xFF;RSR++)	//清零 BANK0 RAM 
inc	0x180               		; 	INC	_RSR                           	00005b 2b80		
jmp	0x56                		; 	JMP	_00114_DS_                     	00005c a056		
;	.line	40; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\12_XC8M6600_WDT\FILE_WDT.C	IAR = 0;
clr	0x1ff               		; 	CLR	_IAR                           	00005d 07ff		
;	.line	41; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\12_XC8M6600_WDT\FILE_WDT.C	}
ret                     		; 	RET	                               	00005e 0082		
