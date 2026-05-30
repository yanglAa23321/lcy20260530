jmp	0xb7                		; 	jmp	_main                          	000000 a0b7		
;	.line	31; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\8_XC8M8632_ISP\FILE_ISP.C	__asm__("org 0x08");	//中断入口地址
;	.line	33; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\8_XC8M8632_ISP\FILE_ISP.C	if(TC0IF)				//bit0:TC0IF清0
jbts	0x1db, 0           		; 	JBTS	_INTF1bits,0                  	000008 71db		
jmp	0x1c                		; 	JMP	_00106_DS_                     	000009 a01c		
;	.line	35; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\8_XC8M8632_ISP\FILE_ISP.C	INTF1 = 0xfe;
mov	a, @0xfe            		; 	MOV	A,@0xfe                        	00000a c0fe		
mov	0x1db, a            		; 	MOV	_INTF1,A                       	00000b 03db		
;	.line	36; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\8_XC8M8632_ISP\FILE_ISP.C	TC0C += data_tc0;
mov	a, @0x9c            		; 	MOV	A,@0x9c                        	00000c c09c		
add	0x185, a            		; 	ADD	_TC0C,A                        	00000d 1f85		
;	.line	37; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\8_XC8M8632_ISP\FILE_ISP.C	PORT5_0 = !PORT5_0;
clr	0                   		; 	CLR	r0x1009                        	00000e 0600		
jbtc	0x18a, 0           		; 	JBTC	_PORT5bits,0                  	00000f 618a		
inc	0                   		; 	INC	r0x1009                        	000010 2a00		
mov	a, 0                		; 	MOV	A,r0x1009                      	000011 2000		
mov	a, @0               		; 	MOV	A,@0x00                        	000012 c000		
jbtc	0x183, 0x2         		; 	JBTC	STATUS,2                      	000013 6583		
mov	a, @0x1             		; 	MOV	A,@0x01                        	000014 c001		
mov	0, a                		; 	MOV	r0x1009,A                      	000015 0200		
mov	0x1, a              		; 	MOV	r0x100A,A                      	000016 0201		
rca	0                   		; 	RCA	r0x1009                        	000017 3000		
jbts	0x183, 0           		; 	JBTS	STATUS,0                      	000018 7183		
btc	0x18a, 0            		; 	BTC	_PORT5bits,0                   	000019 418a		
jbtc	0x183, 0           		; 	JBTC	STATUS,0                      	00001a 6183		
bts	0x18a, 0            		; 	BTS	_PORT5bits,0                   	00001b 518a		
;	.line	40; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\8_XC8M8632_ISP\FILE_ISP.C	if(INT0IF)				//bit3:INT0IF清0
jbts	0x1da, 0x3         		; 	JBTS	_INTF0bits,3                  	00001c 77da		
jmp	0x37                		; 	JMP	END_OF_INTERRUPT               	00001d a037		
;	.line	42; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\8_XC8M8632_ISP\FILE_ISP.C	INTF0 = 0xf7;
mov	a, @0xf7            		; 	MOV	A,@0xf7                        	00001e c0f7		
mov	0x1da, a            		; 	MOV	_INTF0,A                       	00001f 03da		
;	.line	43; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\8_XC8M8632_ISP\FILE_ISP.C	PORT5_2 = !PORT5_2;
clr	0                   		; 	CLR	r0x1009                        	000020 0600		
jbtc	0x18a, 0x2         		; 	JBTC	_PORT5bits,2                  	000021 658a		
inc	0                   		; 	INC	r0x1009                        	000022 2a00		
mov	a, 0                		; 	MOV	A,r0x1009                      	000023 2000		
mov	a, @0               		; 	MOV	A,@0x00                        	000024 c000		
jbtc	0x183, 0x2         		; 	JBTC	STATUS,2                      	000025 6583		
mov	a, @0x1             		; 	MOV	A,@0x01                        	000026 c001		
mov	0, a                		; 	MOV	r0x1009,A                      	000027 0200		
mov	0x1, a              		; 	MOV	r0x100A,A                      	000028 0201		
rca	0                   		; 	RCA	r0x1009                        	000029 3000		
jbts	0x183, 0           		; 	JBTS	STATUS,0                      	00002a 7183		
btc	0x18a, 0x2          		; 	BTC	_PORT5bits,2                   	00002b 458a		
jbtc	0x183, 0           		; 	JBTC	STATUS,0                      	00002c 6183		
bts	0x18a, 0x2          		; 	BTS	_PORT5bits,2                   	00002d 558a		
;	.line	45; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\8_XC8M8632_ISP\FILE_ISP.C	reg_ISP_Dat <<= 1;
btc	0x183, 0            		; 	BTC	STATUS,0                       	00002e 4183		
lcr	0x7                 		; 	LCR	_reg_ISP_Dat                   	00002f 3607		
lcr	0x8                 		; 	LCR	(_reg_ISP_Dat + 1)             	000030 3608		
;	.line	46; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\8_XC8M8632_ISP\FILE_ISP.C	if(IO_ISP_DAT)	reg_ISP_Dat = reg_ISP_Dat + 1;	//1
jbts	0x18b, 0x5         		; 	JBTS	_PORT6bits,5                  	000031 7b8b		
jmp	0x37                		; 	JMP	END_OF_INTERRUPT               	000032 a037		
inc	0x7                 		; 	INC	_reg_ISP_Dat                   	000033 2a07		
jbtc	0x183, 0x2         		; 	JBTC	STATUS,2                      	000034 6583		
inc	0x8                 		; 	INC	(_reg_ISP_Dat + 1)             	000035 2a08		
jmp	0x37                		; 	JMP	END_OF_INTERRUPT               	000036 a037		
;	.line	49; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\8_XC8M8632_ISP\FILE_ISP.C	}
;	.line	47; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\8_XC8M8632_ISP\FILE_ISP.C	else reg_ISP_Dat = reg_ISP_Dat + 0;				//0
reti                    		; 	RETI	                              	000037 0083		
;	.line	153; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\8_XC8M8632_ISP\FILE_ISP.C	file_clrRam();			//清RAM
call	0xad               		; 	CALL	_file_clrRam                  	0000b7 80ad		
;	.line	154; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\8_XC8M8632_ISP\FILE_ISP.C	file_init();			//io寄存器初始化
call	0x38               		; 	CALL	_file_init                    	0000b8 8038		
;	.line	155; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\8_XC8M8632_ISP\FILE_ISP.C	EI();					//打开总中断
ei                      		; 	ei	                                	0000b9 0080		
;	.line	158; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\8_XC8M8632_ISP\FILE_ISP.C	CWDT();
cwdt                    		; 	CWDT	                              	0000ba 0004		
;	.line	159; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\8_XC8M8632_ISP\FILE_ISP.C	file_SLEEP();
call	0x6f               		; 	CALL	_file_SLEEP                   	0000bb 806f		
;	.line	160; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\8_XC8M8632_ISP\FILE_ISP.C	file_ISP();	
call	0x54               		; 	CALL	_file_ISP                     	0000bc 8054		
jmp	0xba                		; 	JMP	_00147_DS_                     	0000bd a0ba		
;	.line	162; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\8_XC8M8632_ISP\FILE_ISP.C	}
ret                     		; 	RET	                               	0000be 0082		
;	.line	183; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\8_XC8M8632_ISP\FILE_ISP.C	void delayMs(unsigned char Time)
mov	0x4, a              		; 	MOV	r0x1006,A                      	00009c 0204		
;	.line	186; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\8_XC8M8632_ISP\FILE_ISP.C	for(a = 0;a < Time;a++)
clr	0x5                 		; 	CLR	r0x1007                        	00009d 0605		
mov	a, 0x4              		; 	MOV	A,r0x1006                      	00009e 2004		
sub	a, 0x5              		; 	SUB	A,r0x1007                      	00009f 0805		
jbtc	0x183, 0           		; 	JBTC	STATUS,0                      	0000a0 6183		
jmp	0xac                		; 	JMP	_00168_DS_                     	0000a1 a0ac		
;	.line	188; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\8_XC8M8632_ISP\FILE_ISP.C	for(b = 0;b < 5;b++)
clr	0x6                 		; 	CLR	r0x1008                        	0000a2 0606		
;	.line	190; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\8_XC8M8632_ISP\FILE_ISP.C	delayUs(99); 
mov	a, @0x63            		; 	MOV	A,@0x63                        	0000a3 c063		
call	0x89               		; 	CALL	_delayUs                      	0000a4 8089		
;	.line	188; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\8_XC8M8632_ISP\FILE_ISP.C	for(b = 0;b < 5;b++)
inc	0x6                 		; 	INC	r0x1008                        	0000a5 2a06		
mov	a, @0x5             		; 	MOV	A,@0x05                        	0000a6 c005		
sub	a, 0x6              		; 	SUB	A,r0x1008                      	0000a7 0806		
jbts	0x183, 0           		; 	JBTS	STATUS,0                      	0000a8 7183		
jmp	0xa3                		; 	JMP	_00163_DS_                     	0000a9 a0a3		
;	.line	186; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\8_XC8M8632_ISP\FILE_ISP.C	for(a = 0;a < Time;a++)
inc	0x5                 		; 	INC	r0x1007                        	0000aa 2a05		
jmp	0x9e                		; 	JMP	_00166_DS_                     	0000ab a09e		
;	.line	193; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\8_XC8M8632_ISP\FILE_ISP.C	}
ret                     		; 	RET	                               	0000ac 0082		
;	.line	166; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\8_XC8M8632_ISP\FILE_ISP.C	void delayUs(unsigned char Time)
mov	0x2, a              		; 	MOV	r0x1004,A                      	000089 0202		
;	.line	169; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\8_XC8M8632_ISP\FILE_ISP.C	for(a = 0;a < Time;a++)
clr	0x3                 		; 	CLR	r0x1005                        	00008a 0603		
mov	a, 0x2              		; 	MOV	A,r0x1004                      	00008b 2002		
sub	a, 0x3              		; 	SUB	A,r0x1005                      	00008c 0803		
jbtc	0x183, 0           		; 	JBTC	STATUS,0                      	00008d 6183		
jmp	0x9b                		; 	JMP	_00156_DS_                     	00008e a09b		
;	.line	171; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\8_XC8M8632_ISP\FILE_ISP.C	NOP();
nop                     		; 	nop	                               	00008f 0000		
;	.line	172; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\8_XC8M8632_ISP\FILE_ISP.C	NOP();
nop                     		; 	nop	                               	000090 0000		
;	.line	173; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\8_XC8M8632_ISP\FILE_ISP.C	NOP();
nop                     		; 	nop	                               	000091 0000		
;	.line	174; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\8_XC8M8632_ISP\FILE_ISP.C	NOP();
nop                     		; 	nop	                               	000092 0000		
;	.line	175; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\8_XC8M8632_ISP\FILE_ISP.C	NOP();
nop                     		; 	nop	                               	000093 0000		
;	.line	176; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\8_XC8M8632_ISP\FILE_ISP.C	NOP();
nop                     		; 	nop	                               	000094 0000		
;	.line	177; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\8_XC8M8632_ISP\FILE_ISP.C	NOP();
nop                     		; 	nop	                               	000095 0000		
;	.line	178; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\8_XC8M8632_ISP\FILE_ISP.C	NOP();
nop                     		; 	nop	                               	000096 0000		
;	.line	179; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\8_XC8M8632_ISP\FILE_ISP.C	NOP();
nop                     		; 	nop	                               	000097 0000		
;	.line	180; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\8_XC8M8632_ISP\FILE_ISP.C	NOP();
nop                     		; 	nop	                               	000098 0000		
;	.line	169; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\8_XC8M8632_ISP\FILE_ISP.C	for(a = 0;a < Time;a++)
inc	0x3                 		; 	INC	r0x1005                        	000099 2a03		
jmp	0x8b                		; 	JMP	_00154_DS_                     	00009a a08b		
;	.line	182; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\8_XC8M8632_ISP\FILE_ISP.C	}
ret                     		; 	RET	                               	00009b 0082		
;	.line	118; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\8_XC8M8632_ISP\FILE_ISP.C	if(!bit_modeOpen)			//上电睡眠
jbtc	0xb, 0x2           		; 	JBTC	_flag_key,2                   	00006f 640b		
jmp	0x87                		; 	JMP	_00139_DS_                     	000070 a087		
;	.line	120; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\8_XC8M8632_ISP\FILE_ISP.C	reg_sleep_cnt++;
inc	0x9                 		; 	INC	_reg_sleep_cnt                 	000071 2a09		
;	.line	121; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\8_XC8M8632_ISP\FILE_ISP.C	if(reg_sleep_cnt >= 50) //
mov	a, @0x32            		; 	MOV	A,@0x32                        	000072 c032		
sub	a, 0x9              		; 	SUB	A,_reg_sleep_cnt               	000073 0809		
jbts	0x183, 0           		; 	JBTS	STATUS,0                      	000074 7183		
jmp	0x88                		; 	JMP	_00141_DS_                     	000075 a088		
;	.line	123; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\8_XC8M8632_ISP\FILE_ISP.C	reg_sleep_cnt = 0; 
clr	0x9                 		; 	CLR	_reg_sleep_cnt                 	000076 0609		
;	.line	125; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\8_XC8M8632_ISP\FILE_ISP.C	DI();				//禁止唤醒进入中断		
di                      		; 	di	                                	000077 0081		
;	.line	126; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\8_XC8M8632_ISP\FILE_ISP.C	INTF0 = 0;
clr	0x1da               		; 	CLR	_INTF0                         	000078 07da		
;	.line	127; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\8_XC8M8632_ISP\FILE_ISP.C	INTF1 = 0;
clr	0x1db               		; 	CLR	_INTF1                         	000079 07db		
;	.line	129; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\8_XC8M8632_ISP\FILE_ISP.C	WDTCON = 0x01;		//bit0:EX0唤醒
mov	a, @0x1             		; 	MOV	A,@0x01                        	00007a c001		
mov	0x1af, a            		; 	MOV	_WDTCON,A                      	00007b 03af		
;	.line	132; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\8_XC8M8632_ISP\FILE_ISP.C	SLEEP();
sleep                   		; 	sleep	                             	00007c 0003		
;	.line	133; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\8_XC8M8632_ISP\FILE_ISP.C	NOP(); 
nop                     		; 	nop	                               	00007d 0000		
;	.line	134; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\8_XC8M8632_ISP\FILE_ISP.C	NOP();
nop                     		; 	nop	                               	00007e 0000		
;	.line	135; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\8_XC8M8632_ISP\FILE_ISP.C	NOP();
nop                     		; 	nop	                               	00007f 0000		
;	.line	136; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\8_XC8M8632_ISP\FILE_ISP.C	NOP();
nop                     		; 	nop	                               	000080 0000		
;	.line	138; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\8_XC8M8632_ISP\FILE_ISP.C	CWDT();
cwdt                    		; 	CWDT	                              	000081 0004		
;	.line	140; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\8_XC8M8632_ISP\FILE_ISP.C	bit_modeOpen = 1;
bts	0xb, 0x2            		; 	BTS	_flag_key,2                    	000082 540b		
;	.line	141; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\8_XC8M8632_ISP\FILE_ISP.C	INTF0 = 0;			//如睡眠之前有其它设置，需要还原设置
clr	0x1da               		; 	CLR	_INTF0                         	000083 07da		
;	.line	142; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\8_XC8M8632_ISP\FILE_ISP.C	INTF1 = 0;
clr	0x1db               		; 	CLR	_INTF1                         	000084 07db		
;	.line	143; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\8_XC8M8632_ISP\FILE_ISP.C	EI();	
ei                      		; 	ei	                                	000085 0080		
jmp	0x88                		; 	JMP	_00141_DS_                     	000086 a088		
;	.line	146; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\8_XC8M8632_ISP\FILE_ISP.C	else reg_sleep_cnt = 0; 	
clr	0x9                 		; 	CLR	_reg_sleep_cnt                 	000087 0609		
;	.line	147; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\8_XC8M8632_ISP\FILE_ISP.C	}
ret                     		; 	RET	                               	000088 0082		
;	.line	94; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\8_XC8M8632_ISP\FILE_ISP.C	if(reg_ISP_Dat == 0x4321)
mov	a, 0x7              		; 	MOV	A,_reg_ISP_Dat                 	000054 2007		
xor	a, @0x21            		; 	XOR	A,@0x21                        	000055 d821		
jbts	0x183, 0x2         		; 	JBTS	STATUS,2                      	000056 7583		
jmp	0x6b                		; 	JMP	_00129_DS_                     	000057 a06b		
mov	a, 0x8              		; 	MOV	A,(_reg_ISP_Dat + 1)           	000058 2008		
xor	a, @0x43            		; 	XOR	A,@0x43                        	000059 d843		
jbts	0x183, 0x2         		; 	JBTS	STATUS,2                      	00005a 7583		
jmp	0x6b                		; 	JMP	_00129_DS_                     	00005b a06b		
;	.line	96; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\8_XC8M8632_ISP\FILE_ISP.C	E2PCON = 0x60;		//两步解锁ISP模式 
mov	a, @0x60            		; 	MOV	A,@0x60                        	00005c c060		
mov	0x1ca, a            		; 	MOV	_E2PCON,A                      	00005d 03ca		
;	.line	97; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\8_XC8M8632_ISP\FILE_ISP.C	E2PDATH = 0xC5;
mov	a, @0xc5            		; 	MOV	A,@0xc5                        	00005e c0c5		
mov	0x1cc, a            		; 	MOV	_E2PDATH,A                     	00005f 03cc		
;	.line	98; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\8_XC8M8632_ISP\FILE_ISP.C	E2PDATL = 0x3A;
mov	a, @0x3a            		; 	MOV	A,@0x3a                        	000060 c03a		
mov	0x1cb, a            		; 	MOV	_E2PDATL,A                     	000061 03cb		
;	.line	99; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\8_XC8M8632_ISP\FILE_ISP.C	PORT5_1 = 1;
bts	0x18a, 0x1          		; 	BTS	_PORT5bits,1                   	000062 538a		
;	.line	100; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\8_XC8M8632_ISP\FILE_ISP.C	NOP();
nop                     		; 	nop	                               	000063 0000		
;	.line	101; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\8_XC8M8632_ISP\FILE_ISP.C	NOP();
nop                     		; 	nop	                               	000064 0000		
;	.line	102; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\8_XC8M8632_ISP\FILE_ISP.C	PORT5_1 = 0;
btc	0x18a, 0x1          		; 	BTC	_PORT5bits,1                   	000065 438a		
;	.line	103; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\8_XC8M8632_ISP\FILE_ISP.C	delayMs(200);		//等待1s	
mov	a, @0xc8            		; 	MOV	A,@0xc8                        	000066 c0c8		
call	0x9c               		; 	CALL	_delayMs                      	000067 809c		
;	.line	104; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\8_XC8M8632_ISP\FILE_ISP.C	delayMs(200);
mov	a, @0xc8            		; 	MOV	A,@0xc8                        	000068 c0c8		
call	0x9c               		; 	CALL	_delayMs                      	000069 809c		
jmp	0x6e                		; 	JMP	_00131_DS_                     	00006a a06e		
;	.line	108; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\8_XC8M8632_ISP\FILE_ISP.C	E2PCON = 0x00;		//关闭ISP模式
clr	0x1ca               		; 	CLR	_E2PCON                        	00006b 07ca		
;	.line	109; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\8_XC8M8632_ISP\FILE_ISP.C	E2PDATH = 0x0;
clr	0x1cc               		; 	CLR	_E2PDATH                       	00006c 07cc		
;	.line	110; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\8_XC8M8632_ISP\FILE_ISP.C	E2PDATL = 0x0;
clr	0x1cb               		; 	CLR	_E2PDATL                       	00006d 07cb		
;	.line	112; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\8_XC8M8632_ISP\FILE_ISP.C	}
ret                     		; 	RET	                               	00006e 0082		
;	.line	64; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\8_XC8M8632_ISP\FILE_ISP.C	DI();
di                      		; 	di	                                	000038 0081		
;	.line	65; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\8_XC8M8632_ISP\FILE_ISP.C	WDTCON = 0;				//close WDT
clr	0x1af               		; 	CLR	_WDTCON                        	000039 07af		
;	.line	66; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\8_XC8M8632_ISP\FILE_ISP.C	TC0C = data_tc0;		//(256-TC0C) * clocks/Fosc * TC0分频
mov	a, @0x9c            		; 	MOV	A,@0x9c                        	00003a c09c		
mov	0x185, a            		; 	MOV	_TC0C,A                        	00003b 0385		
;	.line	67; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\8_XC8M8632_ISP\FILE_ISP.C	TC0CON = 0x89;			//bit5=0,P62为输出口
mov	a, @0x89            		; 	MOV	A,@0x89                        	00003c c089		
mov	0x184, a            		; 	MOV	_TC0CON,A                      	00003d 0384		
;	.line	69; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\8_XC8M8632_ISP\FILE_ISP.C	PORT5 = 0x00;			//P5口输出低
clr	0x18a               		; 	CLR	_PORT5                         	00003e 078a		
;	.line	70; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\8_XC8M8632_ISP\FILE_ISP.C	PORT6 = 0x00;			//P6
clr	0x18b               		; 	CLR	_PORT6                         	00003f 078b		
;	.line	72; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\8_XC8M8632_ISP\FILE_ISP.C	P5CON = 0x00;			//P5口设为输出 0:out 1:in 
clr	0x18d               		; 	CLR	_P5CON                         	000040 078d		
;	.line	73; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\8_XC8M8632_ISP\FILE_ISP.C	P6CON = 0x21;			//P6 60/65in
mov	a, @0x21            		; 	MOV	A,@0x21                        	000041 c021		
mov	0x18e, a            		; 	MOV	_P6CON,A                       	000042 038e		
;	.line	75; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\8_XC8M8632_ISP\FILE_ISP.C	P5PH = 0xff;			//P5上拉 0:enadle  
mov	a, @0xff            		; 	MOV	A,@0xff                        	000043 c0ff		
mov	0x190, a            		; 	MOV	_P5PH,A                        	000044 0390		
;	.line	76; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\8_XC8M8632_ISP\FILE_ISP.C	P6PH = 0xff;			//P6
mov	a, @0xff            		; 	MOV	A,@0xff                        	000045 c0ff		
mov	0x191, a            		; 	MOV	_P6PH,A                        	000046 0391		
;	.line	78; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\8_XC8M8632_ISP\FILE_ISP.C	P5PD = 0xff;			//P5下拉 0:enadle
mov	a, @0xff            		; 	MOV	A,@0xff                        	000047 c0ff		
mov	0x193, a            		; 	MOV	_P5PD,A                        	000048 0393		
;	.line	79; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\8_XC8M8632_ISP\FILE_ISP.C	P6PD = 0xff;			//P6
mov	a, @0xff            		; 	MOV	A,@0xff                        	000049 c0ff		
mov	0x194, a            		; 	MOV	_P6PD,A                        	00004a 0394		
;	.line	81; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\8_XC8M8632_ISP\FILE_ISP.C	EXINTCON = 0x10;		//外部中断0上升沿
mov	a, @0x10            		; 	MOV	A,@0x10                        	00004b c010		
mov	0x1ae, a            		; 	MOV	_EXINTCON,A                    	00004c 03ae		
;	.line	83; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\8_XC8M8632_ISP\FILE_ISP.C	INTE1 = 0x01;			//bit0:TC0中断
mov	a, @0x1             		; 	MOV	A,@0x01                        	00004d c001		
mov	0x1d7, a            		; 	MOV	_INTE1,A                       	00004e 03d7		
;	.line	84; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\8_XC8M8632_ISP\FILE_ISP.C	INTE0 = 0x08;			//bit3:INT0中断
mov	a, @0x8             		; 	MOV	A,@0x08                        	00004f c008		
mov	0x1d6, a            		; 	MOV	_INTE0,A                       	000050 03d6		
;	.line	85; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\8_XC8M8632_ISP\FILE_ISP.C	INTF1 = 0;
clr	0x1db               		; 	CLR	_INTF1                         	000051 07db		
;	.line	86; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\8_XC8M8632_ISP\FILE_ISP.C	INTF0 = 0;
clr	0x1da               		; 	CLR	_INTF0                         	000052 07da		
;	.line	87; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\8_XC8M8632_ISP\FILE_ISP.C	}
ret                     		; 	RET	                               	000053 0082		
;	.line	55; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\8_XC8M8632_ISP\FILE_ISP.C	for(RSR = 0x00;RSR < 0xAF;RSR++)	//清零 BANK0 RAM 
clr	0x180               		; 	CLR	_RSR                           	0000ad 0780		
mov	a, @0xaf            		; 	MOV	A,@0xaf                        	0000ae c0af		
sub	a, 0x180            		; 	SUB	A,_RSR                         	0000af 0980		
jbtc	0x183, 0           		; 	JBTC	STATUS,0                      	0000b0 6183		
jmp	0xb5                		; 	JMP	_00117_DS_                     	0000b1 a0b5		
;	.line	56; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\8_XC8M8632_ISP\FILE_ISP.C	{IAR = 0;}
clr	0x1ff               		; 	CLR	_IAR                           	0000b2 07ff		
;	.line	55; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\8_XC8M8632_ISP\FILE_ISP.C	for(RSR = 0x00;RSR < 0xAF;RSR++)	//清零 BANK0 RAM 
inc	0x180               		; 	INC	_RSR                           	0000b3 2b80		
jmp	0xae                		; 	JMP	_00119_DS_                     	0000b4 a0ae		
;	.line	57; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\8_XC8M8632_ISP\FILE_ISP.C	IAR = 0;
clr	0x1ff               		; 	CLR	_IAR                           	0000b5 07ff		
;	.line	58; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\8_XC8M8632_ISP\FILE_ISP.C	}
ret                     		; 	RET	                               	0000b6 0082		
