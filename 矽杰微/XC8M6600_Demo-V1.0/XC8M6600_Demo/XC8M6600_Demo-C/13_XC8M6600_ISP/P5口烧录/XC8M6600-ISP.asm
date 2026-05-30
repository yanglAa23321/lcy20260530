jmp	0xbf                		; 	jmp	_main                          	000000 a0bf		
;	.line	31; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\13_XC8M6600_ISP\P5口烧录\FILE_ISP.C	__asm__("org 0x08");	//中断入口地址
;	.line	33; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\13_XC8M6600_ISP\P5口烧录\FILE_ISP.C	if(TC0IF)				//bit0:TC0IF清0
jbts	0x1db, 0           		; 	JBTS	_INTF1bits,0                  	000008 71db		
jmp	0x1c                		; 	JMP	_00106_DS_                     	000009 a01c		
;	.line	35; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\13_XC8M6600_ISP\P5口烧录\FILE_ISP.C	INTF1 = 0xfe;
mov	a, @0xfe            		; 	MOV	A,@0xfe                        	00000a c0fe		
mov	0x1db, a            		; 	MOV	_INTF1,A                       	00000b 03db		
;	.line	36; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\13_XC8M6600_ISP\P5口烧录\FILE_ISP.C	TC0C += 0x6;
mov	a, @0x6             		; 	MOV	A,@0x06                        	00000c c006		
add	0x1c1, a            		; 	ADD	_TC0C,A                        	00000d 1fc1		
;	.line	37; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\13_XC8M6600_ISP\P5口烧录\FILE_ISP.C	PORT7_0 = !PORT7_0;
clr	0                   		; 	CLR	r0x1009                        	00000e 0600		
jbtc	0x18c, 0           		; 	JBTC	_PORT7bits,0                  	00000f 618c		
inc	0                   		; 	INC	r0x1009                        	000010 2a00		
mov	a, 0                		; 	MOV	A,r0x1009                      	000011 2000		
mov	a, @0               		; 	MOV	A,@0x00                        	000012 c000		
jbtc	0x183, 0x2         		; 	JBTC	STATUS,2                      	000013 6583		
mov	a, @0x1             		; 	MOV	A,@0x01                        	000014 c001		
mov	0, a                		; 	MOV	r0x1009,A                      	000015 0200		
mov	0x1, a              		; 	MOV	r0x100A,A                      	000016 0201		
rca	0                   		; 	RCA	r0x1009                        	000017 3000		
jbts	0x183, 0           		; 	JBTS	STATUS,0                      	000018 7183		
btc	0x18c, 0            		; 	BTC	_PORT7bits,0                   	000019 418c		
jbtc	0x183, 0           		; 	JBTC	STATUS,0                      	00001a 6183		
bts	0x18c, 0            		; 	BTS	_PORT7bits,0                   	00001b 518c		
;	.line	40; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\13_XC8M6600_ISP\P5口烧录\FILE_ISP.C	if(EX0IF)				//bit3:EX0IF清0
jbts	0x1da, 0x3         		; 	JBTS	_INTF0bits,3                  	00001c 77da		
jmp	0x37                		; 	JMP	END_OF_INTERRUPT               	00001d a037		
;	.line	42; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\13_XC8M6600_ISP\P5口烧录\FILE_ISP.C	INTF0 = 0xf7;
mov	a, @0xf7            		; 	MOV	A,@0xf7                        	00001e c0f7		
mov	0x1da, a            		; 	MOV	_INTF0,A                       	00001f 03da		
;	.line	43; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\13_XC8M6600_ISP\P5口烧录\FILE_ISP.C	PORT7_1 = !PORT7_1;
clr	0                   		; 	CLR	r0x1009                        	000020 0600		
jbtc	0x18c, 0x1         		; 	JBTC	_PORT7bits,1                  	000021 638c		
inc	0                   		; 	INC	r0x1009                        	000022 2a00		
mov	a, 0                		; 	MOV	A,r0x1009                      	000023 2000		
mov	a, @0               		; 	MOV	A,@0x00                        	000024 c000		
jbtc	0x183, 0x2         		; 	JBTC	STATUS,2                      	000025 6583		
mov	a, @0x1             		; 	MOV	A,@0x01                        	000026 c001		
mov	0, a                		; 	MOV	r0x1009,A                      	000027 0200		
mov	0x1, a              		; 	MOV	r0x100A,A                      	000028 0201		
rca	0                   		; 	RCA	r0x1009                        	000029 3000		
jbts	0x183, 0           		; 	JBTS	STATUS,0                      	00002a 7183		
btc	0x18c, 0x1          		; 	BTC	_PORT7bits,1                   	00002b 438c		
jbtc	0x183, 0           		; 	JBTC	STATUS,0                      	00002c 6183		
bts	0x18c, 0x1          		; 	BTS	_PORT7bits,1                   	00002d 538c		
;	.line	45; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\13_XC8M6600_ISP\P5口烧录\FILE_ISP.C	reg_ISP_Dat <<= 1;
btc	0x183, 0            		; 	BTC	STATUS,0                       	00002e 4183		
lcr	0x7                 		; 	LCR	_reg_ISP_Dat                   	00002f 3607		
lcr	0x8                 		; 	LCR	(_reg_ISP_Dat + 1)             	000030 3608		
;	.line	46; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\13_XC8M6600_ISP\P5口烧录\FILE_ISP.C	if(IO_ISP_DAT)	reg_ISP_Dat = reg_ISP_Dat + 1;	//1
jbts	0x18a, 0x3         		; 	JBTS	_PORT5bits,3                  	000031 778a		
jmp	0x37                		; 	JMP	END_OF_INTERRUPT               	000032 a037		
inc	0x7                 		; 	INC	_reg_ISP_Dat                   	000033 2a07		
jbtc	0x183, 0x2         		; 	JBTC	STATUS,2                      	000034 6583		
inc	0x8                 		; 	INC	(_reg_ISP_Dat + 1)             	000035 2a08		
jmp	0x37                		; 	JMP	END_OF_INTERRUPT               	000036 a037		
;	.line	49; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\13_XC8M6600_ISP\P5口烧录\FILE_ISP.C	}
;	.line	47; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\13_XC8M6600_ISP\P5口烧录\FILE_ISP.C	else reg_ISP_Dat = reg_ISP_Dat + 0;				//0
reti                    		; 	RETI	                              	000037 0083		
;	.line	159; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\13_XC8M6600_ISP\P5口烧录\FILE_ISP.C	file_clrRam();				//清RAM
call	0xb5               		; 	CALL	_file_clrRam                  	0000bf 80b5		
;	.line	160; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\13_XC8M6600_ISP\P5口烧录\FILE_ISP.C	file_init();				//io寄存器初始化
call	0x38               		; 	CALL	_file_init                    	0000c0 8038		
;	.line	161; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\13_XC8M6600_ISP\P5口烧录\FILE_ISP.C	EI();						//打开总中断
ei                      		; 	ei	                                	0000c1 0080		
;	.line	164; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\13_XC8M6600_ISP\P5口烧录\FILE_ISP.C	CWDT();
cwdt                    		; 	CWDT	                              	0000c2 0004		
;	.line	165; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\13_XC8M6600_ISP\P5口烧录\FILE_ISP.C	file_SLEEP();
call	0x77               		; 	CALL	_file_SLEEP                   	0000c3 8077		
;	.line	166; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\13_XC8M6600_ISP\P5口烧录\FILE_ISP.C	file_ISP();
call	0x5c               		; 	CALL	_file_ISP                     	0000c4 805c		
jmp	0xc2                		; 	JMP	_00147_DS_                     	0000c5 a0c2		
;	.line	168; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\13_XC8M6600_ISP\P5口烧录\FILE_ISP.C	}
ret                     		; 	RET	                               	0000c6 0082		
;	.line	190; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\13_XC8M6600_ISP\P5口烧录\FILE_ISP.C	void delayMs(unsigned char Time)
mov	0x4, a              		; 	MOV	r0x1006,A                      	0000a4 0204		
;	.line	193; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\13_XC8M6600_ISP\P5口烧录\FILE_ISP.C	for(a = 0;a < Time;a++)
clr	0x5                 		; 	CLR	r0x1007                        	0000a5 0605		
mov	a, 0x4              		; 	MOV	A,r0x1006                      	0000a6 2004		
sub	a, 0x5              		; 	SUB	A,r0x1007                      	0000a7 0805		
jbtc	0x183, 0           		; 	JBTC	STATUS,0                      	0000a8 6183		
jmp	0xb4                		; 	JMP	_00168_DS_                     	0000a9 a0b4		
;	.line	195; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\13_XC8M6600_ISP\P5口烧录\FILE_ISP.C	for(b = 0;b < 5;b++)
clr	0x6                 		; 	CLR	r0x1008                        	0000aa 0606		
;	.line	197; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\13_XC8M6600_ISP\P5口烧录\FILE_ISP.C	delayUs(99); 
mov	a, @0x63            		; 	MOV	A,@0x63                        	0000ab c063		
call	0x91               		; 	CALL	_delayUs                      	0000ac 8091		
;	.line	195; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\13_XC8M6600_ISP\P5口烧录\FILE_ISP.C	for(b = 0;b < 5;b++)
inc	0x6                 		; 	INC	r0x1008                        	0000ad 2a06		
mov	a, @0x5             		; 	MOV	A,@0x05                        	0000ae c005		
sub	a, 0x6              		; 	SUB	A,r0x1008                      	0000af 0806		
jbts	0x183, 0           		; 	JBTS	STATUS,0                      	0000b0 7183		
jmp	0xab                		; 	JMP	_00163_DS_                     	0000b1 a0ab		
;	.line	193; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\13_XC8M6600_ISP\P5口烧录\FILE_ISP.C	for(a = 0;a < Time;a++)
inc	0x5                 		; 	INC	r0x1007                        	0000b2 2a05		
jmp	0xa6                		; 	JMP	_00166_DS_                     	0000b3 a0a6		
;	.line	200; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\13_XC8M6600_ISP\P5口烧录\FILE_ISP.C	}
ret                     		; 	RET	                               	0000b4 0082		
;	.line	173; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\13_XC8M6600_ISP\P5口烧录\FILE_ISP.C	void delayUs(unsigned char Time)
mov	0x2, a              		; 	MOV	r0x1004,A                      	000091 0202		
;	.line	176; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\13_XC8M6600_ISP\P5口烧录\FILE_ISP.C	for(a = 0;a < Time;a++)
clr	0x3                 		; 	CLR	r0x1005                        	000092 0603		
mov	a, 0x2              		; 	MOV	A,r0x1004                      	000093 2002		
sub	a, 0x3              		; 	SUB	A,r0x1005                      	000094 0803		
jbtc	0x183, 0           		; 	JBTC	STATUS,0                      	000095 6183		
jmp	0xa3                		; 	JMP	_00156_DS_                     	000096 a0a3		
;	.line	178; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\13_XC8M6600_ISP\P5口烧录\FILE_ISP.C	NOP();
nop                     		; 	nop	                               	000097 0000		
;	.line	179; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\13_XC8M6600_ISP\P5口烧录\FILE_ISP.C	NOP();
nop                     		; 	nop	                               	000098 0000		
;	.line	180; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\13_XC8M6600_ISP\P5口烧录\FILE_ISP.C	NOP();
nop                     		; 	nop	                               	000099 0000		
;	.line	181; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\13_XC8M6600_ISP\P5口烧录\FILE_ISP.C	NOP();
nop                     		; 	nop	                               	00009a 0000		
;	.line	182; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\13_XC8M6600_ISP\P5口烧录\FILE_ISP.C	NOP();
nop                     		; 	nop	                               	00009b 0000		
;	.line	183; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\13_XC8M6600_ISP\P5口烧录\FILE_ISP.C	NOP();
nop                     		; 	nop	                               	00009c 0000		
;	.line	184; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\13_XC8M6600_ISP\P5口烧录\FILE_ISP.C	NOP();
nop                     		; 	nop	                               	00009d 0000		
;	.line	185; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\13_XC8M6600_ISP\P5口烧录\FILE_ISP.C	NOP();
nop                     		; 	nop	                               	00009e 0000		
;	.line	186; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\13_XC8M6600_ISP\P5口烧录\FILE_ISP.C	NOP();
nop                     		; 	nop	                               	00009f 0000		
;	.line	187; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\13_XC8M6600_ISP\P5口烧录\FILE_ISP.C	NOP();
nop                     		; 	nop	                               	0000a0 0000		
;	.line	176; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\13_XC8M6600_ISP\P5口烧录\FILE_ISP.C	for(a = 0;a < Time;a++)
inc	0x3                 		; 	INC	r0x1005                        	0000a1 2a03		
jmp	0x93                		; 	JMP	_00154_DS_                     	0000a2 a093		
;	.line	189; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\13_XC8M6600_ISP\P5口烧录\FILE_ISP.C	}
ret                     		; 	RET	                               	0000a3 0082		
;	.line	124; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\13_XC8M6600_ISP\P5口烧录\FILE_ISP.C	if(!bit_modeOpen)			//
jbtc	0xb, 0x2           		; 	JBTC	_flag_key,2                   	000077 640b		
jmp	0x8f                		; 	JMP	_00139_DS_                     	000078 a08f		
;	.line	126; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\13_XC8M6600_ISP\P5口烧录\FILE_ISP.C	reg_sleep_cnt++;
inc	0x9                 		; 	INC	_reg_sleep_cnt                 	000079 2a09		
;	.line	127; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\13_XC8M6600_ISP\P5口烧录\FILE_ISP.C	if(reg_sleep_cnt >= 50) //
mov	a, @0x32            		; 	MOV	A,@0x32                        	00007a c032		
sub	a, 0x9              		; 	SUB	A,_reg_sleep_cnt               	00007b 0809		
jbts	0x183, 0           		; 	JBTS	STATUS,0                      	00007c 7183		
jmp	0x90                		; 	JMP	_00141_DS_                     	00007d a090		
;	.line	129; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\13_XC8M6600_ISP\P5口烧录\FILE_ISP.C	reg_sleep_cnt = 0; 
clr	0x9                 		; 	CLR	_reg_sleep_cnt                 	00007e 0609		
;	.line	131; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\13_XC8M6600_ISP\P5口烧录\FILE_ISP.C	DI();				//禁止唤醒进入中断		
di                      		; 	di	                                	00007f 0081		
;	.line	132; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\13_XC8M6600_ISP\P5口烧录\FILE_ISP.C	INTF0 = 0;
clr	0x1da               		; 	CLR	_INTF0                         	000080 07da		
;	.line	133; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\13_XC8M6600_ISP\P5口烧录\FILE_ISP.C	INTF1 = 0;
clr	0x1db               		; 	CLR	_INTF1                         	000081 07db		
;	.line	135; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\13_XC8M6600_ISP\P5口烧录\FILE_ISP.C	WDTCON = 0x01;		//bit0:EX0唤醒
mov	a, @0x1             		; 	MOV	A,@0x01                        	000082 c001		
mov	0x1af, a            		; 	MOV	_WDTCON,A                      	000083 03af		
;	.line	138; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\13_XC8M6600_ISP\P5口烧录\FILE_ISP.C	SLEEP();
sleep                   		; 	sleep	                             	000084 0003		
;	.line	139; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\13_XC8M6600_ISP\P5口烧录\FILE_ISP.C	NOP(); 
nop                     		; 	nop	                               	000085 0000		
;	.line	140; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\13_XC8M6600_ISP\P5口烧录\FILE_ISP.C	NOP();
nop                     		; 	nop	                               	000086 0000		
;	.line	141; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\13_XC8M6600_ISP\P5口烧录\FILE_ISP.C	NOP();
nop                     		; 	nop	                               	000087 0000		
;	.line	142; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\13_XC8M6600_ISP\P5口烧录\FILE_ISP.C	NOP();
nop                     		; 	nop	                               	000088 0000		
;	.line	144; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\13_XC8M6600_ISP\P5口烧录\FILE_ISP.C	CWDT();
cwdt                    		; 	CWDT	                              	000089 0004		
;	.line	146; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\13_XC8M6600_ISP\P5口烧录\FILE_ISP.C	bit_modeOpen = 1;
bts	0xb, 0x2            		; 	BTS	_flag_key,2                    	00008a 540b		
;	.line	147; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\13_XC8M6600_ISP\P5口烧录\FILE_ISP.C	INTF0 = 0;			//如睡眠之前有其它设置，需要还原设置
clr	0x1da               		; 	CLR	_INTF0                         	00008b 07da		
;	.line	148; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\13_XC8M6600_ISP\P5口烧录\FILE_ISP.C	INTF1 = 0;
clr	0x1db               		; 	CLR	_INTF1                         	00008c 07db		
;	.line	149; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\13_XC8M6600_ISP\P5口烧录\FILE_ISP.C	EI();	
ei                      		; 	ei	                                	00008d 0080		
jmp	0x90                		; 	JMP	_00141_DS_                     	00008e a090		
;	.line	152; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\13_XC8M6600_ISP\P5口烧录\FILE_ISP.C	else reg_sleep_cnt = 0; 	
clr	0x9                 		; 	CLR	_reg_sleep_cnt                 	00008f 0609		
;	.line	153; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\13_XC8M6600_ISP\P5口烧录\FILE_ISP.C	}
ret                     		; 	RET	                               	000090 0082		
;	.line	100; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\13_XC8M6600_ISP\P5口烧录\FILE_ISP.C	if(reg_ISP_Dat == 0x4321)
mov	a, 0x7              		; 	MOV	A,_reg_ISP_Dat                 	00005c 2007		
xor	a, @0x21            		; 	XOR	A,@0x21                        	00005d d821		
jbts	0x183, 0x2         		; 	JBTS	STATUS,2                      	00005e 7583		
jmp	0x73                		; 	JMP	_00129_DS_                     	00005f a073		
mov	a, 0x8              		; 	MOV	A,(_reg_ISP_Dat + 1)           	000060 2008		
xor	a, @0x43            		; 	XOR	A,@0x43                        	000061 d843		
jbts	0x183, 0x2         		; 	JBTS	STATUS,2                      	000062 7583		
jmp	0x73                		; 	JMP	_00129_DS_                     	000063 a073		
;	.line	102; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\13_XC8M6600_ISP\P5口烧录\FILE_ISP.C	E2PCON = 0x60;		//两步解锁ISP模式 
mov	a, @0x60            		; 	MOV	A,@0x60                        	000064 c060		
mov	0x1e0, a            		; 	MOV	_E2PCON,A                      	000065 03e0		
;	.line	103; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\13_XC8M6600_ISP\P5口烧录\FILE_ISP.C	E2PDATH = 0xC5;
mov	a, @0xc5            		; 	MOV	A,@0xc5                        	000066 c0c5		
mov	0x1e2, a            		; 	MOV	_E2PDATH,A                     	000067 03e2		
;	.line	104; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\13_XC8M6600_ISP\P5口烧录\FILE_ISP.C	E2PDATL = 0x3A;	
mov	a, @0x3a            		; 	MOV	A,@0x3a                        	000068 c03a		
mov	0x1e1, a            		; 	MOV	_E2PDATL,A                     	000069 03e1		
;	.line	105; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\13_XC8M6600_ISP\P5口烧录\FILE_ISP.C	PORT5_1 = 1;
bts	0x18a, 0x1          		; 	BTS	_PORT5bits,1                   	00006a 538a		
;	.line	106; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\13_XC8M6600_ISP\P5口烧录\FILE_ISP.C	NOP();
nop                     		; 	nop	                               	00006b 0000		
;	.line	107; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\13_XC8M6600_ISP\P5口烧录\FILE_ISP.C	NOP();
nop                     		; 	nop	                               	00006c 0000		
;	.line	108; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\13_XC8M6600_ISP\P5口烧录\FILE_ISP.C	PORT5_1 = 0;
btc	0x18a, 0x1          		; 	BTC	_PORT5bits,1                   	00006d 438a		
;	.line	109; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\13_XC8M6600_ISP\P5口烧录\FILE_ISP.C	delayMs(200);		//等待1s	
mov	a, @0xc8            		; 	MOV	A,@0xc8                        	00006e c0c8		
call	0xa4               		; 	CALL	_delayMs                      	00006f 80a4		
;	.line	110; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\13_XC8M6600_ISP\P5口烧录\FILE_ISP.C	delayMs(200);
mov	a, @0xc8            		; 	MOV	A,@0xc8                        	000070 c0c8		
call	0xa4               		; 	CALL	_delayMs                      	000071 80a4		
jmp	0x76                		; 	JMP	_00131_DS_                     	000072 a076		
;	.line	114; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\13_XC8M6600_ISP\P5口烧录\FILE_ISP.C	E2PCON = 0x00;		//关闭ISP模式
clr	0x1e0               		; 	CLR	_E2PCON                        	000073 07e0		
;	.line	115; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\13_XC8M6600_ISP\P5口烧录\FILE_ISP.C	E2PDATH = 0x0;
clr	0x1e2               		; 	CLR	_E2PDATH                       	000074 07e2		
;	.line	116; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\13_XC8M6600_ISP\P5口烧录\FILE_ISP.C	E2PDATL = 0x0;
clr	0x1e1               		; 	CLR	_E2PDATL                       	000075 07e1		
;	.line	118; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\13_XC8M6600_ISP\P5口烧录\FILE_ISP.C	}
ret                     		; 	RET	                               	000076 0082		
;	.line	64; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\13_XC8M6600_ISP\P5口烧录\FILE_ISP.C	DI();
di                      		; 	di	                                	000038 0081		
;	.line	65; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\13_XC8M6600_ISP\P5口烧录\FILE_ISP.C	WDTCON = 0;				//close WDT
clr	0x1af               		; 	CLR	_WDTCON                        	000039 07af		
;	.line	66; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\13_XC8M6600_ISP\P5口烧录\FILE_ISP.C	MTP_POWER = 1;
bts	0x186, 0x5          		; 	BTS	_TBRDHbits,5                   	00003a 5b86		
;	.line	67; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\13_XC8M6600_ISP\P5口烧录\FILE_ISP.C	VDD_POWER = 1;
bts	0x186, 0x4          		; 	BTS	_TBRDHbits,4                   	00003b 5986		
;	.line	68; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\13_XC8M6600_ISP\P5口烧录\FILE_ISP.C	TC0C = 0x6;				//(256-TC0C) * 1/Fcpu * TC0分频
mov	a, @0x6             		; 	MOV	A,@0x06                        	00003c c006		
mov	0x1c1, a            		; 	MOV	_TC0C,A                        	00003d 03c1		
;	.line	69; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\13_XC8M6600_ISP\P5口烧录\FILE_ISP.C	TC0CON = 0x8b;			//bit5=0,P62为输出口
mov	a, @0x8b            		; 	MOV	A,@0x8b                        	00003e c08b		
mov	0x1c0, a            		; 	MOV	_TC0CON,A                      	00003f 03c0		
;	.line	71; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\13_XC8M6600_ISP\P5口烧录\FILE_ISP.C	PORT5 = 0x00;			//P5口输出低
clr	0x18a               		; 	CLR	_PORT5                         	000040 078a		
;	.line	72; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\13_XC8M6600_ISP\P5口烧录\FILE_ISP.C	PORT6 = 0x00;			//P6
clr	0x18b               		; 	CLR	_PORT6                         	000041 078b		
;	.line	73; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\13_XC8M6600_ISP\P5口烧录\FILE_ISP.C	PORT7 = 0x00;			//P7
clr	0x18c               		; 	CLR	_PORT7                         	000042 078c		
;	.line	75; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\13_XC8M6600_ISP\P5口烧录\FILE_ISP.C	P5CON = 0x18;			//P5口设为输出 0:out 1:in 
mov	a, @0x18            		; 	MOV	A,@0x18                        	000043 c018		
mov	0x18d, a            		; 	MOV	_P5CON,A                       	000044 038d		
;	.line	76; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\13_XC8M6600_ISP\P5口烧录\FILE_ISP.C	P6CON = 0x00;			//P6 
clr	0x18e               		; 	CLR	_P6CON                         	000045 078e		
;	.line	77; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\13_XC8M6600_ISP\P5口烧录\FILE_ISP.C	P7CON = 0x00;			//P7
clr	0x18f               		; 	CLR	_P7CON                         	000046 078f		
;	.line	79; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\13_XC8M6600_ISP\P5口烧录\FILE_ISP.C	P5PH = 0xff;			//P5上拉 0:enadle  
mov	a, @0xff            		; 	MOV	A,@0xff                        	000047 c0ff		
mov	0x190, a            		; 	MOV	_P5PH,A                        	000048 0390		
;	.line	80; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\13_XC8M6600_ISP\P5口烧录\FILE_ISP.C	P6PH = 0xff;			//P6
mov	a, @0xff            		; 	MOV	A,@0xff                        	000049 c0ff		
mov	0x191, a            		; 	MOV	_P6PH,A                        	00004a 0391		
;	.line	81; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\13_XC8M6600_ISP\P5口烧录\FILE_ISP.C	P7PH = 0xff;			//P7
mov	a, @0xff            		; 	MOV	A,@0xff                        	00004b c0ff		
mov	0x192, a            		; 	MOV	_P7PH,A                        	00004c 0392		
;	.line	83; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\13_XC8M6600_ISP\P5口烧录\FILE_ISP.C	P5PD = 0xff;			//P5下拉 0:enadle
mov	a, @0xff            		; 	MOV	A,@0xff                        	00004d c0ff		
mov	0x193, a            		; 	MOV	_P5PD,A                        	00004e 0393		
;	.line	84; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\13_XC8M6600_ISP\P5口烧录\FILE_ISP.C	P6PD = 0xff;			//P6
mov	a, @0xff            		; 	MOV	A,@0xff                        	00004f c0ff		
mov	0x194, a            		; 	MOV	_P6PD,A                        	000050 0394		
;	.line	85; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\13_XC8M6600_ISP\P5口烧录\FILE_ISP.C	P7PD = 0xff;			//P7
mov	a, @0xff            		; 	MOV	A,@0xff                        	000051 c0ff		
mov	0x195, a            		; 	MOV	_P7PD,A                        	000052 0395		
;	.line	87; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\13_XC8M6600_ISP\P5口烧录\FILE_ISP.C	EXINTCON = 0x14;		//EX0上升沿，P54
mov	a, @0x14            		; 	MOV	A,@0x14                        	000053 c014		
mov	0x1ae, a            		; 	MOV	_EXINTCON,A                    	000054 03ae		
;	.line	89; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\13_XC8M6600_ISP\P5口烧录\FILE_ISP.C	INTE1 = 0x01;			//bit0:TC0中断
mov	a, @0x1             		; 	MOV	A,@0x01                        	000055 c001		
mov	0x1d7, a            		; 	MOV	_INTE1,A                       	000056 03d7		
;	.line	90; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\13_XC8M6600_ISP\P5口烧录\FILE_ISP.C	INTE0 = 0x08;			//bit3:EX0中断
mov	a, @0x8             		; 	MOV	A,@0x08                        	000057 c008		
mov	0x1d6, a            		; 	MOV	_INTE0,A                       	000058 03d6		
;	.line	91; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\13_XC8M6600_ISP\P5口烧录\FILE_ISP.C	INTF1 = 0;
clr	0x1db               		; 	CLR	_INTF1                         	000059 07db		
;	.line	92; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\13_XC8M6600_ISP\P5口烧录\FILE_ISP.C	INTF0 = 0;
clr	0x1da               		; 	CLR	_INTF0                         	00005a 07da		
;	.line	93; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\13_XC8M6600_ISP\P5口烧录\FILE_ISP.C	}
ret                     		; 	RET	                               	00005b 0082		
;	.line	55; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\13_XC8M6600_ISP\P5口烧录\FILE_ISP.C	for(RSR = 0x00;RSR < 0xFF;RSR++)	//清零 BANK0 RAM 
clr	0x180               		; 	CLR	_RSR                           	0000b5 0780		
mov	a, @0xff            		; 	MOV	A,@0xff                        	0000b6 c0ff		
sub	a, 0x180            		; 	SUB	A,_RSR                         	0000b7 0980		
jbtc	0x183, 0           		; 	JBTC	STATUS,0                      	0000b8 6183		
jmp	0xbd                		; 	JMP	_00117_DS_                     	0000b9 a0bd		
;	.line	56; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\13_XC8M6600_ISP\P5口烧录\FILE_ISP.C	{IAR = 0;}
clr	0x1ff               		; 	CLR	_IAR                           	0000ba 07ff		
;	.line	55; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\13_XC8M6600_ISP\P5口烧录\FILE_ISP.C	for(RSR = 0x00;RSR < 0xFF;RSR++)	//清零 BANK0 RAM 
inc	0x180               		; 	INC	_RSR                           	0000bb 2b80		
jmp	0xb6                		; 	JMP	_00119_DS_                     	0000bc a0b6		
;	.line	57; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\13_XC8M6600_ISP\P5口烧录\FILE_ISP.C	IAR = 0;
clr	0x1ff               		; 	CLR	_IAR                           	0000bd 07ff		
;	.line	58; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\13_XC8M6600_ISP\P5口烧录\FILE_ISP.C	}
ret                     		; 	RET	                               	0000be 0082		
