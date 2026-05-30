add	0x182, a            		; 	add 0x182,a                        	000095 1f82		
retl	0x3f               		; 	retl 0x3f                          	000096 e03f		
retl	0x6                		; 	retl 0x06                          	000097 e006		
retl	0x5b               		; 	retl 0x5b                          	000098 e05b		
retl	0x4f               		; 	retl 0x4f                          	000099 e04f		
retl	0x66               		; 	retl 0x66                          	00009a e066		
retl	0x6d               		; 	retl 0x6d                          	00009b e06d		
retl	0x7d               		; 	retl 0x7d                          	00009c e07d		
retl	0x7                		; 	retl 0x07                          	00009d e007		
retl	0x7f               		; 	retl 0x7f                          	00009e e07f		
retl	0x6f               		; 	retl 0x6f                          	00009f e06f		
jmp	0x77                		; 	jmp	_main                          	000000 a077		
;	.line	20; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\11_XC8M6600_LED点阵\XC8M6600_MAIN.C	__asm__("org 0x08");	//中断入口地址
;	.line	22; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\11_XC8M6600_LED点阵\XC8M6600_MAIN.C	if(TC0IF)				//bit0:TC0IF清0
jbts	0x1db, 0           		; 	JBTS	_INTF1bits,0                  	000008 71db		
jmp	0x19                		; 	JMP	END_OF_INTERRUPT               	000009 a019		
;	.line	24; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\11_XC8M6600_LED点阵\XC8M6600_MAIN.C	INTF1 = 0xfe;
mov	a, @0xfe            		; 	MOV	A,@0xfe                        	00000a c0fe		
mov	0x1db, a            		; 	MOV	_INTF1,A                       	00000b 03db		
;	.line	26; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\11_XC8M6600_LED点阵\XC8M6600_MAIN.C	PORT7_0 = !PORT7_0;
clr	0                   		; 	CLR	r0x1006                        	00000c 0600		
jbtc	0x18c, 0           		; 	JBTC	_PORT7bits,0                  	00000d 618c		
inc	0                   		; 	INC	r0x1006                        	00000e 2a00		
mov	a, 0                		; 	MOV	A,r0x1006                      	00000f 2000		
mov	a, @0               		; 	MOV	A,@0x00                        	000010 c000		
jbtc	0x183, 0x2         		; 	JBTC	STATUS,2                      	000011 6583		
mov	a, @0x1             		; 	MOV	A,@0x01                        	000012 c001		
mov	0, a                		; 	MOV	r0x1006,A                      	000013 0200		
rca	0                   		; 	RCA	r0x1006                        	000014 3000		
jbts	0x183, 0           		; 	JBTS	STATUS,0                      	000015 7183		
btc	0x18c, 0            		; 	BTC	_PORT7bits,0                   	000016 418c		
jbtc	0x183, 0           		; 	JBTC	STATUS,0                      	000017 6183		
bts	0x18c, 0            		; 	BTS	_PORT7bits,0                   	000018 518c		
;	.line	28; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\11_XC8M6600_LED点阵\XC8M6600_MAIN.C	}
reti                    		; 	RETI	                              	000019 0083		
;	.line	143; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\11_XC8M6600_LED点阵\XC8M6600_MAIN.C	file_clrRam();			//清RAM
call	0xab               		; 	CALL	_file_clrRam                  	000077 80ab		
;	.line	144; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\11_XC8M6600_LED点阵\XC8M6600_MAIN.C	file_init();			//io寄存器初始化
call	0x5b               		; 	CALL	_file_init                    	000078 805b		
;	.line	145; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\11_XC8M6600_LED点阵\XC8M6600_MAIN.C	led_BD_init();
call	0xa0               		; 	CALL	_led_BD_init                  	000079 80a0		
;	.line	146; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\11_XC8M6600_LED点阵\XC8M6600_MAIN.C	EI();					//打开总中断
ei                      		; 	ei	                                	00007a 0080		
;	.line	149; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\11_XC8M6600_LED点阵\XC8M6600_MAIN.C	CWDT();	
cwdt                    		; 	CWDT	                              	00007b 0004		
;	.line	150; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\11_XC8M6600_LED点阵\XC8M6600_MAIN.C	file_SMG_display();
call	0x88               		; 	CALL	_file_SMG_display             	00007c 8088		
;	.line	151; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\11_XC8M6600_LED点阵\XC8M6600_MAIN.C	file_led_scan();	
call	0x1a               		; 	CALL	_file_led_scan                	00007d 801a		
;	.line	152; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\11_XC8M6600_LED点阵\XC8M6600_MAIN.C	led_num++;
inc	0x2                 		; 	INC	_led_num                       	00007e 2a02		
;	.line	153; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\11_XC8M6600_LED点阵\XC8M6600_MAIN.C	if(led_num == 10) led_num = 0;
mov	a, 0x2              		; 	MOV	A,_led_num                     	00007f 2002		
xor	a, @0xa             		; 	XOR	A,@0x0a                        	000080 d80a		
jbts	0x183, 0x2         		; 	JBTS	STATUS,2                      	000081 7583		
jmp	0x84                		; 	JMP	_00168_DS_                     	000082 a084		
clr	0x2                 		; 	CLR	_led_num                       	000083 0602		
;	.line	154; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\11_XC8M6600_LED点阵\XC8M6600_MAIN.C	NOP();
nop                     		; 	nop	                               	000084 0000		
;	.line	155; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\11_XC8M6600_LED点阵\XC8M6600_MAIN.C	NOP();
nop                     		; 	nop	                               	000085 0000		
jmp	0x7b                		; 	JMP	_00170_DS_                     	000086 a07b		
;	.line	157; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\11_XC8M6600_LED点阵\XC8M6600_MAIN.C	}
ret                     		; 	RET	                               	000087 0082		
;	.line	109; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\11_XC8M6600_LED点阵\XC8M6600_MAIN.C	Reg_SMGBuff = 0;
clr	0x3                 		; 	CLR	_Reg_SMGBuff                   	00001a 0603		
;	.line	110; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\11_XC8M6600_LED点阵\XC8M6600_MAIN.C	if(bit_A3) Reg_SMGBuff |= 0x01;
jbts	0x5, 0             		; 	JBTS	_Reg_SMG_Ge,0                 	00001b 7005		
jmp	0x1f                		; 	JMP	_00132_DS_                     	00001c a01f		
mov	a, @0x1             		; 	MOV	A,@0x01                        	00001d c001		
mov	0x3, a              		; 	MOV	_Reg_SMGBuff,A                 	00001e 0203		
;	.line	111; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\11_XC8M6600_LED点阵\XC8M6600_MAIN.C	if(bit_B3) Reg_SMGBuff |= 0x02;
jbts	0x5, 0x1           		; 	JBTS	_Reg_SMG_Ge,1                 	00001f 7205		
jmp	0x22                		; 	JMP	_00134_DS_                     	000020 a022		
bts	0x3, 0x1            		; 	BTS	_Reg_SMGBuff,1                 	000021 5203		
;	.line	112; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\11_XC8M6600_LED点阵\XC8M6600_MAIN.C	if(bit_D3) Reg_SMGBuff |= 0x04;
jbts	0x5, 0x3           		; 	JBTS	_Reg_SMG_Ge,3                 	000022 7605		
jmp	0x25                		; 	JMP	_00136_DS_                     	000023 a025		
bts	0x3, 0x2            		; 	BTS	_Reg_SMGBuff,2                 	000024 5403		
;	.line	113; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\11_XC8M6600_LED点阵\XC8M6600_MAIN.C	if(bit_F3) Reg_SMGBuff |= 0x08;
jbts	0x5, 0x5           		; 	JBTS	_Reg_SMG_Ge,5                 	000025 7a05		
jmp	0x28                		; 	JMP	_00138_DS_                     	000026 a028		
bts	0x3, 0x3            		; 	BTS	_Reg_SMGBuff,3                 	000027 5603		
;	.line	114; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\11_XC8M6600_LED点阵\XC8M6600_MAIN.C	if(bit_G3) Reg_SMGBuff |= 0x10;
jbts	0x5, 0x6           		; 	JBTS	_Reg_SMG_Ge,6                 	000028 7c05		
jmp	0x2b                		; 	JMP	_00140_DS_                     	000029 a02b		
bts	0x3, 0x4            		; 	BTS	_Reg_SMGBuff,4                 	00002a 5803		
;	.line	115; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\11_XC8M6600_LED点阵\XC8M6600_MAIN.C	LEDRAM0 = Reg_SMGBuff;
mov	a, 0x3              		; 	MOV	A,_Reg_SMGBuff                 	00002b 2003		
mov	0x1f0, a            		; 	MOV	_LEDRAM0,A                     	00002c 03f0		
;	.line	117; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\11_XC8M6600_LED点阵\XC8M6600_MAIN.C	Reg_SMGBuff = 0;
clr	0x3                 		; 	CLR	_Reg_SMGBuff                   	00002d 0603		
;	.line	118; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\11_XC8M6600_LED点阵\XC8M6600_MAIN.C	if(bit_C3) Reg_SMGBuff |= 0x01;
jbts	0x5, 0x2           		; 	JBTS	_Reg_SMG_Ge,2                 	00002e 7405		
jmp	0x32                		; 	JMP	_00142_DS_                     	00002f a032		
mov	a, @0x1             		; 	MOV	A,@0x01                        	000030 c001		
mov	0x3, a              		; 	MOV	_Reg_SMGBuff,A                 	000031 0203		
;	.line	119; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\11_XC8M6600_LED点阵\XC8M6600_MAIN.C	if(bit_A2) Reg_SMGBuff |= 0x02;
jbts	0x6, 0             		; 	JBTS	_Reg_SMG_Shi,0                	000032 7006		
jmp	0x35                		; 	JMP	_00144_DS_                     	000033 a035		
bts	0x3, 0x1            		; 	BTS	_Reg_SMGBuff,1                 	000034 5203		
;	.line	120; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\11_XC8M6600_LED点阵\XC8M6600_MAIN.C	if(bit_B2) Reg_SMGBuff |= 0x04;
jbts	0x6, 0x1           		; 	JBTS	_Reg_SMG_Shi,1                	000035 7206		
jmp	0x38                		; 	JMP	_00146_DS_                     	000036 a038		
bts	0x3, 0x2            		; 	BTS	_Reg_SMGBuff,2                 	000037 5403		
;	.line	121; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\11_XC8M6600_LED点阵\XC8M6600_MAIN.C	if(bit_D2) Reg_SMGBuff |= 0x08;
jbts	0x6, 0x3           		; 	JBTS	_Reg_SMG_Shi,3                	000038 7606		
jmp	0x3b                		; 	JMP	_00148_DS_                     	000039 a03b		
bts	0x3, 0x3            		; 	BTS	_Reg_SMGBuff,3                 	00003a 5603		
;	.line	122; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\11_XC8M6600_LED点阵\XC8M6600_MAIN.C	if(bit_E2) Reg_SMGBuff |= 0x10;
jbts	0x6, 0x4           		; 	JBTS	_Reg_SMG_Shi,4                	00003b 7806		
jmp	0x3e                		; 	JMP	_00150_DS_                     	00003c a03e		
bts	0x3, 0x4            		; 	BTS	_Reg_SMGBuff,4                 	00003d 5803		
;	.line	123; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\11_XC8M6600_LED点阵\XC8M6600_MAIN.C	LEDRAM1 = Reg_SMGBuff;
mov	a, 0x3              		; 	MOV	A,_Reg_SMGBuff                 	00003e 2003		
mov	0x1f1, a            		; 	MOV	_LEDRAM1,A                     	00003f 03f1		
;	.line	125; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\11_XC8M6600_LED点阵\XC8M6600_MAIN.C	Reg_SMGBuff = 0;
clr	0x3                 		; 	CLR	_Reg_SMGBuff                   	000040 0603		
;	.line	126; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\11_XC8M6600_LED点阵\XC8M6600_MAIN.C	if(bit_E3) Reg_SMGBuff |= 0x01;
jbts	0x5, 0x4           		; 	JBTS	_Reg_SMG_Ge,4                 	000041 7805		
jmp	0x45                		; 	JMP	_00152_DS_                     	000042 a045		
mov	a, @0x1             		; 	MOV	A,@0x01                        	000043 c001		
mov	0x3, a              		; 	MOV	_Reg_SMGBuff,A                 	000044 0203		
;	.line	127; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\11_XC8M6600_LED点阵\XC8M6600_MAIN.C	if(bit_C1) Reg_SMGBuff |= 0x02;
jbts	0x7, 0x2           		; 	JBTS	_Reg_SMG_Bai,2                	000045 7407		
jmp	0x48                		; 	JMP	_00154_DS_                     	000046 a048		
bts	0x3, 0x1            		; 	BTS	_Reg_SMGBuff,1                 	000047 5203		
;	.line	128; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\11_XC8M6600_LED点阵\XC8M6600_MAIN.C	if(bit_B1) Reg_SMGBuff |= 0x04;
jbts	0x7, 0x1           		; 	JBTS	_Reg_SMG_Bai,1                	000048 7207		
jmp	0x4b                		; 	JMP	_00156_DS_                     	000049 a04b		
bts	0x3, 0x2            		; 	BTS	_Reg_SMGBuff,2                 	00004a 5403		
;	.line	129; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\11_XC8M6600_LED点阵\XC8M6600_MAIN.C	if(bit_C2) Reg_SMGBuff |= 0x08;
jbts	0x6, 0x2           		; 	JBTS	_Reg_SMG_Shi,2                	00004b 7406		
jmp	0x4e                		; 	JMP	_00158_DS_                     	00004c a04e		
bts	0x3, 0x3            		; 	BTS	_Reg_SMGBuff,3                 	00004d 5603		
;	.line	130; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\11_XC8M6600_LED点阵\XC8M6600_MAIN.C	if(bit_F2) Reg_SMGBuff |= 0x10;
jbts	0x6, 0x5           		; 	JBTS	_Reg_SMG_Shi,5                	00004e 7a06		
jmp	0x51                		; 	JMP	_00160_DS_                     	00004f a051		
bts	0x3, 0x4            		; 	BTS	_Reg_SMGBuff,4                 	000050 5803		
;	.line	131; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\11_XC8M6600_LED点阵\XC8M6600_MAIN.C	LEDRAM2 = Reg_SMGBuff;
mov	a, 0x3              		; 	MOV	A,_Reg_SMGBuff                 	000051 2003		
mov	0x1f2, a            		; 	MOV	_LEDRAM2,A                     	000052 03f2		
;	.line	133; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\11_XC8M6600_LED点阵\XC8M6600_MAIN.C	Reg_SMGBuff = 0;
clr	0x3                 		; 	CLR	_Reg_SMGBuff                   	000053 0603		
;	.line	134; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\11_XC8M6600_LED点阵\XC8M6600_MAIN.C	if(bit_G2) Reg_SMGBuff  |= 0x10;
jbts	0x6, 0x6           		; 	JBTS	_Reg_SMG_Shi,6                	000054 7c06		
jmp	0x58                		; 	JMP	_00162_DS_                     	000055 a058		
mov	a, @0x10            		; 	MOV	A,@0x10                        	000056 c010		
mov	0x3, a              		; 	MOV	_Reg_SMGBuff,A                 	000057 0203		
;	.line	135; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\11_XC8M6600_LED点阵\XC8M6600_MAIN.C	LEDRAM3 = Reg_SMGBuff;
mov	a, 0x3              		; 	MOV	A,_Reg_SMGBuff                 	000058 2003		
mov	0x1f3, a            		; 	MOV	_LEDRAM3,A                     	000059 03f3		
;	.line	137; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\11_XC8M6600_LED点阵\XC8M6600_MAIN.C	}
ret                     		; 	RET	                               	00005a 0082		
;	.line	93; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\11_XC8M6600_LED点阵\XC8M6600_MAIN.C	Reg_SMG_Bai.allBit	= SCAN_NUM_TAB[1];
call	0x97               		; 	CALL	(_SCAN_NUM_TAB + 2)           	000088 8097		
mov	0x1, a              		; 	MOV	r0x1005,A                      	000089 0201		
mov	a, 0x1              		; 	MOV	A,r0x1005                      	00008a 2001		
mov	0x7, a              		; 	MOV	(_Reg_SMG_Bai + 0),A           	00008b 0207		
;	.line	94; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\11_XC8M6600_LED点阵\XC8M6600_MAIN.C	Reg_SMG_Shi.allBit	= SCAN_NUM_TAB[2];
call	0x98               		; 	CALL	(_SCAN_NUM_TAB + 3)           	00008c 8098		
mov	0x1, a              		; 	MOV	r0x1005,A                      	00008d 0201		
mov	a, 0x1              		; 	MOV	A,r0x1005                      	00008e 2001		
mov	0x6, a              		; 	MOV	(_Reg_SMG_Shi + 0),A           	00008f 0206		
;	.line	95; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\11_XC8M6600_LED点阵\XC8M6600_MAIN.C	Reg_SMG_Ge.allBit	= SCAN_NUM_TAB[3];
call	0x99               		; 	CALL	(_SCAN_NUM_TAB + 4)           	000090 8099		
mov	0x1, a              		; 	MOV	r0x1005,A                      	000091 0201		
mov	a, 0x1              		; 	MOV	A,r0x1005                      	000092 2001		
mov	0x5, a              		; 	MOV	(_Reg_SMG_Ge + 0),A            	000093 0205		
;	.line	96; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\11_XC8M6600_LED点阵\XC8M6600_MAIN.C	}
ret                     		; 	RET	                               	000094 0082		
;	.line	75; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\11_XC8M6600_LED点阵\XC8M6600_MAIN.C	LEDCON = 0xa0;			//bit7:使能 bit<6:5>:00-4*4,01-5*5,10-6*6,11-6*7
mov	a, @0xa0            		; 	MOV	A,@0xa0                        	0000a0 c0a0		
mov	0x1f8, a            		; 	MOV	_LEDCON,A                      	0000a1 03f8		
;	.line	79; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\11_XC8M6600_LED点阵\XC8M6600_MAIN.C	LEDDT = 0x3f;			//bit<6:0>:亮度控制
mov	a, @0x3f            		; 	MOV	A,@0x3f                        	0000a2 c03f		
mov	0x1f9, a            		; 	MOV	_LEDDT,A                       	0000a3 03f9		
;	.line	80; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\11_XC8M6600_LED点阵\XC8M6600_MAIN.C	LEDRAM0 = 0;
clr	0x1f0               		; 	CLR	_LEDRAM0                       	0000a4 07f0		
;	.line	81; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\11_XC8M6600_LED点阵\XC8M6600_MAIN.C	LEDRAM1 = 0;
clr	0x1f1               		; 	CLR	_LEDRAM1                       	0000a5 07f1		
;	.line	82; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\11_XC8M6600_LED点阵\XC8M6600_MAIN.C	LEDRAM2 = 0;
clr	0x1f2               		; 	CLR	_LEDRAM2                       	0000a6 07f2		
;	.line	83; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\11_XC8M6600_LED点阵\XC8M6600_MAIN.C	LEDRAM3 = 0;
clr	0x1f3               		; 	CLR	_LEDRAM3                       	0000a7 07f3		
;	.line	84; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\11_XC8M6600_LED点阵\XC8M6600_MAIN.C	LEDRAM4 = 0;
clr	0x1f4               		; 	CLR	_LEDRAM4                       	0000a8 07f4		
;	.line	85; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\11_XC8M6600_LED点阵\XC8M6600_MAIN.C	LEDRAM5 = 0;
clr	0x1f5               		; 	CLR	_LEDRAM5                       	0000a9 07f5		
;	.line	87; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\11_XC8M6600_LED点阵\XC8M6600_MAIN.C	}
ret                     		; 	RET	                               	0000aa 0082		
;	.line	43; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\11_XC8M6600_LED点阵\XC8M6600_MAIN.C	DI();
di                      		; 	di	                                	00005b 0081		
;	.line	44; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\11_XC8M6600_LED点阵\XC8M6600_MAIN.C	WDTCON = 0;				//close WDT
clr	0x1af               		; 	CLR	_WDTCON                        	00005c 07af		
;	.line	45; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\11_XC8M6600_LED点阵\XC8M6600_MAIN.C	TC0CON = 0x00;			//bit5=0,P62为输出口
clr	0x1c0               		; 	CLR	_TC0CON                        	00005d 07c0		
;	.line	46; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\11_XC8M6600_LED点阵\XC8M6600_MAIN.C	MTP_POWER = 1;
bts	0x186, 0x5          		; 	BTS	_TBRDHbits,5                   	00005e 5b86		
;	.line	47; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\11_XC8M6600_LED点阵\XC8M6600_MAIN.C	VDD_POWER = 1;
bts	0x186, 0x4          		; 	BTS	_TBRDHbits,4                   	00005f 5986		
;	.line	49; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\11_XC8M6600_LED点阵\XC8M6600_MAIN.C	PORT5 = 0x00;			//P5口输出低
clr	0x18a               		; 	CLR	_PORT5                         	000060 078a		
;	.line	50; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\11_XC8M6600_LED点阵\XC8M6600_MAIN.C	PORT6 = 0x00;			//P6
clr	0x18b               		; 	CLR	_PORT6                         	000061 078b		
;	.line	51; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\11_XC8M6600_LED点阵\XC8M6600_MAIN.C	PORT7 = 0x00;			//P7
clr	0x18c               		; 	CLR	_PORT7                         	000062 078c		
;	.line	53; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\11_XC8M6600_LED点阵\XC8M6600_MAIN.C	P5CON = 0x00;			//P5口设为输出 0:out 1:in 
clr	0x18d               		; 	CLR	_P5CON                         	000063 078d		
;	.line	54; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\11_XC8M6600_LED点阵\XC8M6600_MAIN.C	P6CON = 0x00;			//P6  
clr	0x18e               		; 	CLR	_P6CON                         	000064 078e		
;	.line	55; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\11_XC8M6600_LED点阵\XC8M6600_MAIN.C	P7CON = 0x00;			//P7
clr	0x18f               		; 	CLR	_P7CON                         	000065 078f		
;	.line	57; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\11_XC8M6600_LED点阵\XC8M6600_MAIN.C	P5PH = 0xff;			//P5上拉 0:enadle 
mov	a, @0xff            		; 	MOV	A,@0xff                        	000066 c0ff		
mov	0x190, a            		; 	MOV	_P5PH,A                        	000067 0390		
;	.line	58; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\11_XC8M6600_LED点阵\XC8M6600_MAIN.C	P6PH = 0xff;			//P6
mov	a, @0xff            		; 	MOV	A,@0xff                        	000068 c0ff		
mov	0x191, a            		; 	MOV	_P6PH,A                        	000069 0391		
;	.line	59; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\11_XC8M6600_LED点阵\XC8M6600_MAIN.C	P7PH = 0xff;			//P7
mov	a, @0xff            		; 	MOV	A,@0xff                        	00006a c0ff		
mov	0x192, a            		; 	MOV	_P7PH,A                        	00006b 0392		
;	.line	61; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\11_XC8M6600_LED点阵\XC8M6600_MAIN.C	P5PD = 0xff;			//P5下拉 0:enadle
mov	a, @0xff            		; 	MOV	A,@0xff                        	00006c c0ff		
mov	0x193, a            		; 	MOV	_P5PD,A                        	00006d 0393		
;	.line	62; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\11_XC8M6600_LED点阵\XC8M6600_MAIN.C	P6PD = 0xff;			//P6
mov	a, @0xff            		; 	MOV	A,@0xff                        	00006e c0ff		
mov	0x194, a            		; 	MOV	_P6PD,A                        	00006f 0394		
;	.line	63; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\11_XC8M6600_LED点阵\XC8M6600_MAIN.C	P7PD = 0xff;			//P7
mov	a, @0xff            		; 	MOV	A,@0xff                        	000070 c0ff		
mov	0x195, a            		; 	MOV	_P7PD,A                        	000071 0395		
;	.line	65; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\11_XC8M6600_LED点阵\XC8M6600_MAIN.C	INTE1 = 0x00;			//TC0
clr	0x1d7               		; 	CLR	_INTE1                         	000072 07d7		
;	.line	66; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\11_XC8M6600_LED点阵\XC8M6600_MAIN.C	INTE0 = 0x0;			//
clr	0x1d6               		; 	CLR	_INTE0                         	000073 07d6		
;	.line	67; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\11_XC8M6600_LED点阵\XC8M6600_MAIN.C	INTF1 = 0;
clr	0x1db               		; 	CLR	_INTF1                         	000074 07db		
;	.line	68; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\11_XC8M6600_LED点阵\XC8M6600_MAIN.C	INTF0 = 0;
clr	0x1da               		; 	CLR	_INTF0                         	000075 07da		
;	.line	69; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\11_XC8M6600_LED点阵\XC8M6600_MAIN.C	}
ret                     		; 	RET	                               	000076 0082		
;	.line	34; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\11_XC8M6600_LED点阵\XC8M6600_MAIN.C	for(RSR = 0x00;RSR < 0xFF;RSR++)	//清零 BANK0 RAM 
clr	0x180               		; 	CLR	_RSR                           	0000ab 0780		
mov	a, @0xff            		; 	MOV	A,@0xff                        	0000ac c0ff		
sub	a, 0x180            		; 	SUB	A,_RSR                         	0000ad 0980		
jbtc	0x183, 0           		; 	JBTC	STATUS,0                      	0000ae 6183		
jmp	0xb3                		; 	JMP	_00112_DS_                     	0000af a0b3		
;	.line	35; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\11_XC8M6600_LED点阵\XC8M6600_MAIN.C	{IAR = 0;}
clr	0x1ff               		; 	CLR	_IAR                           	0000b0 07ff		
;	.line	34; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\11_XC8M6600_LED点阵\XC8M6600_MAIN.C	for(RSR = 0x00;RSR < 0xFF;RSR++)	//清零 BANK0 RAM 
inc	0x180               		; 	INC	_RSR                           	0000b1 2b80		
jmp	0xac                		; 	JMP	_00114_DS_                     	0000b2 a0ac		
;	.line	36; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\11_XC8M6600_LED点阵\XC8M6600_MAIN.C	IAR = 0;
clr	0x1ff               		; 	CLR	_IAR                           	0000b3 07ff		
;	.line	37; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\11_XC8M6600_LED点阵\XC8M6600_MAIN.C	}
ret                     		; 	RET	                               	0000b4 0082		
