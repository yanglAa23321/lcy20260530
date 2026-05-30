add	0x182, a            		; 	add 0x182,a                        	0000e8 1f82		
retl	0x3f               		; 	retl 0x3f                          	0000e9 e03f		
retl	0x6                		; 	retl 0x06                          	0000ea e006		
retl	0x5b               		; 	retl 0x5b                          	0000eb e05b		
retl	0x4f               		; 	retl 0x4f                          	0000ec e04f		
retl	0x66               		; 	retl 0x66                          	0000ed e066		
retl	0x6d               		; 	retl 0x6d                          	0000ee e06d		
retl	0x7d               		; 	retl 0x7d                          	0000ef e07d		
retl	0x7                		; 	retl 0x07                          	0000f0 e007		
retl	0x7f               		; 	retl 0x7f                          	0000f1 e07f		
retl	0x6f               		; 	retl 0x6f                          	0000f2 e06f		
jmp	0xd6                		; 	jmp	_main                          	000000 a0d6		
;	.line	31; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	__asm__("org 0x08");			//			
;	.line	33; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	if(TC0IF)						//
jbts	0x1db, 0           		; 	JBTS	_INTF1bits,0                  	000008 71db		
jmp	0x1c                		; 	JMP	END_OF_INTERRUPT               	000009 a01c		
;	.line	35; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	INTF1 = 0xfe;				//
mov	a, @0xfe            		; 	MOV	A,@0xfe                        	00000a c0fe		
mov	0x1db, a            		; 	MOV	_INTF1,A                       	00000b 03db		
;	.line	36; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	TC0C += 0x06;				//1/2 * 8 * (256-6) = 1000us
mov	a, @0x6             		; 	MOV	A,@0x06                        	00000c c006		
add	0x185, a            		; 	ADD	_TC0C,A                        	00000d 1f85		
;	.line	37; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	bit_time_1ms = 1;
bts	0x4, 0x2            		; 	BTS	_flag_mode,2                   	00000e 5404		
;	.line	38; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	io_ledOut = !io_ledOut;		//P61
clr	0                   		; 	CLR	r0x100A                        	00000f 0600		
jbtc	0x18b, 0x1         		; 	JBTC	_PORT6bits,1                  	000010 638b		
inc	0                   		; 	INC	r0x100A                        	000011 2a00		
mov	a, 0                		; 	MOV	A,r0x100A                      	000012 2000		
mov	a, @0               		; 	MOV	A,@0x00                        	000013 c000		
jbtc	0x183, 0x2         		; 	JBTC	STATUS,2                      	000014 6583		
mov	a, @0x1             		; 	MOV	A,@0x01                        	000015 c001		
mov	0, a                		; 	MOV	r0x100A,A                      	000016 0200		
rca	0                   		; 	RCA	r0x100A                        	000017 3000		
jbts	0x183, 0           		; 	JBTS	STATUS,0                      	000018 7183		
btc	0x18b, 0x1          		; 	BTC	_PORT6bits,1                   	000019 438b		
jbtc	0x183, 0           		; 	JBTC	STATUS,0                      	00001a 6183		
bts	0x18b, 0x1          		; 	BTS	_PORT6bits,1                   	00001b 538b		
;	.line	40; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	}
reti                    		; 	RETI	                              	00001c 0083		
;	.line	108; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	file_clrRam();					//
call	0xfe               		; 	CALL	_file_clrRam                  	0000d6 80fe		
;	.line	109; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	file_init();					//	
call	0xae               		; 	CALL	_file_init                    	0000d7 80ae		
;	.line	110; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	led_BD_init();
call	0xf3               		; 	CALL	_led_BD_init                  	0000d8 80f3		
;	.line	113; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	EI();
ei                      		; 	ei	                                	0000d9 0080		
;	.line	114; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	CWDT();
cwdt                    		; 	CWDT	                              	0000da 0004		
;	.line	115; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	if(bit_time_1ms)
jbts	0x4, 0x2           		; 	JBTS	_flag_mode,2                  	0000db 7404		
jmp	0xd9                		; 	JMP	_00136_DS_                     	0000dc a0d9		
;	.line	117; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	bit_time_1ms = 0;	
btc	0x4, 0x2            		; 	BTC	_flag_mode,2                   	0000dd 4404		
;	.line	118; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	file_led_scan();
call	0x1d               		; 	CALL	_file_led_scan                	0000de 801d		
;	.line	119; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	file_SMG_display();
call	0xc3               		; 	CALL	_file_SMG_display             	0000df 80c3		
;	.line	120; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	led_num++;
inc	0x2                 		; 	INC	_led_num                       	0000e0 2a02		
;	.line	121; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	if(led_num == 10) led_num = 0;
mov	a, 0x2              		; 	MOV	A,_led_num                     	0000e1 2002		
xor	a, @0xa             		; 	XOR	A,@0x0a                        	0000e2 d80a		
jbts	0x183, 0x2         		; 	JBTS	STATUS,2                      	0000e3 7583		
jmp	0xd9                		; 	JMP	_00136_DS_                     	0000e4 a0d9		
clr	0x2                 		; 	CLR	_led_num                       	0000e5 0602		
jmp	0xd9                		; 	JMP	_00136_DS_                     	0000e6 a0d9		
;	.line	124; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	}
ret                     		; 	RET	                               	0000e7 0082		
;	.line	130; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	Reg_SMGBuff = 0;
clr	0x3                 		; 	CLR	_Reg_SMGBuff                   	00001d 0603		
;	.line	131; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	if(bit_A4) Reg_SMGBuff |= 0x01;
jbts	0x5, 0             		; 	JBTS	_Reg_SMG_Ge,0                 	00001e 7005		
jmp	0x22                		; 	JMP	_00142_DS_                     	00001f a022		
mov	a, @0x1             		; 	MOV	A,@0x01                        	000020 c001		
mov	0x3, a              		; 	MOV	_Reg_SMGBuff,A                 	000021 0203		
;	.line	132; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	if(bit_F1) Reg_SMGBuff |= 0x02;
jbts	0x8, 0x5           		; 	JBTS	_Reg_SMG_Qian,5               	000022 7a08		
jmp	0x25                		; 	JMP	_00144_DS_                     	000023 a025		
bts	0x3, 0x1            		; 	BTS	_Reg_SMGBuff,1                 	000024 5203		
;	.line	133; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	if(bit_G1) Reg_SMGBuff |= 0x04;
jbts	0x8, 0x6           		; 	JBTS	_Reg_SMG_Qian,6               	000025 7c08		
jmp	0x28                		; 	JMP	_00146_DS_                     	000026 a028		
bts	0x3, 0x2            		; 	BTS	_Reg_SMGBuff,2                 	000027 5403		
;	.line	134; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	if(bit_C1) Reg_SMGBuff |= 0x08;
jbts	0x8, 0x2           		; 	JBTS	_Reg_SMG_Qian,2               	000028 7408		
jmp	0x2b                		; 	JMP	_00148_DS_                     	000029 a02b		
bts	0x3, 0x3            		; 	BTS	_Reg_SMGBuff,3                 	00002a 5603		
;	.line	135; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	if(bit_D1) Reg_SMGBuff |= 0x10;
jbts	0x8, 0x3           		; 	JBTS	_Reg_SMG_Qian,3               	00002b 7608		
jmp	0x2e                		; 	JMP	_00150_DS_                     	00002c a02e		
bts	0x3, 0x4            		; 	BTS	_Reg_SMGBuff,4                 	00002d 5803		
;	.line	136; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	if(bit_D3) Reg_SMGBuff |= 0x20;
jbts	0x6, 0x3           		; 	JBTS	_Reg_SMG_Shi,3                	00002e 7606		
jmp	0x31                		; 	JMP	_00152_DS_                     	00002f a031		
bts	0x3, 0x5            		; 	BTS	_Reg_SMGBuff,5                 	000030 5a03		
;	.line	137; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	if(bit_K8) Reg_SMGBuff |= 0x40;
jbts	0xa, 0             		; 	JBTS	_Reg_SMG_Bz2,0                	000031 700a		
jmp	0x34                		; 	JMP	_00154_DS_                     	000032 a034		
bts	0x3, 0x6            		; 	BTS	_Reg_SMGBuff,6                 	000033 5c03		
;	.line	138; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	LEDRAM0 = Reg_SMGBuff;
mov	a, 0x3              		; 	MOV	A,_Reg_SMGBuff                 	000034 2003		
mov	0x1c0, a            		; 	MOV	_LEDRAM0,A                     	000035 03c0		
;	.line	140; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	Reg_SMGBuff = 0;
clr	0x3                 		; 	CLR	_Reg_SMGBuff                   	000036 0603		
;	.line	141; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	if(bit_B1) Reg_SMGBuff  |= 0x01;
jbts	0x8, 0x1           		; 	JBTS	_Reg_SMG_Qian,1               	000037 7208		
jmp	0x3b                		; 	JMP	_00156_DS_                     	000038 a03b		
mov	a, @0x1             		; 	MOV	A,@0x01                        	000039 c001		
mov	0x3, a              		; 	MOV	_Reg_SMGBuff,A                 	00003a 0203		
;	.line	142; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	if(bit_A2) Reg_SMGBuff  |= 0x02;
jbts	0x7, 0             		; 	JBTS	_Reg_SMG_Bai,0                	00003b 7007		
jmp	0x3e                		; 	JMP	_00158_DS_                     	00003c a03e		
bts	0x3, 0x1            		; 	BTS	_Reg_SMGBuff,1                 	00003d 5203		
;	.line	143; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	if(bit_F2) Reg_SMGBuff  |= 0x04;
jbts	0x7, 0x5           		; 	JBTS	_Reg_SMG_Bai,5                	00003e 7a07		
jmp	0x41                		; 	JMP	_00160_DS_                     	00003f a041		
bts	0x3, 0x2            		; 	BTS	_Reg_SMGBuff,2                 	000040 5403		
;	.line	144; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	if(bit_G2) Reg_SMGBuff  |= 0x08;
jbts	0x7, 0x6           		; 	JBTS	_Reg_SMG_Bai,6                	000041 7c07		
jmp	0x44                		; 	JMP	_00162_DS_                     	000042 a044		
bts	0x3, 0x3            		; 	BTS	_Reg_SMGBuff,3                 	000043 5603		
;	.line	145; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	if(bit_C2) Reg_SMGBuff  |= 0x10;
jbts	0x7, 0x2           		; 	JBTS	_Reg_SMG_Bai,2                	000044 7407		
jmp	0x47                		; 	JMP	_00164_DS_                     	000045 a047		
bts	0x3, 0x4            		; 	BTS	_Reg_SMGBuff,4                 	000046 5803		
;	.line	146; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	if(bit_K12) Reg_SMGBuff |= 0x20;
jbts	0xa, 0x4           		; 	JBTS	_Reg_SMG_Bz2,4                	000047 780a		
jmp	0x4a                		; 	JMP	_00166_DS_                     	000048 a04a		
bts	0x3, 0x5            		; 	BTS	_Reg_SMGBuff,5                 	000049 5a03		
;	.line	147; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	if(bit_K11) Reg_SMGBuff |= 0x40;
jbts	0xa, 0x3           		; 	JBTS	_Reg_SMG_Bz2,3                	00004a 760a		
jmp	0x4d                		; 	JMP	_00168_DS_                     	00004b a04d		
bts	0x3, 0x6            		; 	BTS	_Reg_SMGBuff,6                 	00004c 5c03		
;	.line	148; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	LEDRAM1 = Reg_SMGBuff;
mov	a, 0x3              		; 	MOV	A,_Reg_SMGBuff                 	00004d 2003		
mov	0x1c1, a            		; 	MOV	_LEDRAM1,A                     	00004e 03c1		
;	.line	150; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	Reg_SMGBuff = 0;
clr	0x3                 		; 	CLR	_Reg_SMGBuff                   	00004f 0603		
;	.line	151; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	if(bit_E1) Reg_SMGBuff |= 0x01;
jbts	0x8, 0x4           		; 	JBTS	_Reg_SMG_Qian,4               	000050 7808		
jmp	0x54                		; 	JMP	_00170_DS_                     	000051 a054		
mov	a, @0x1             		; 	MOV	A,@0x01                        	000052 c001		
mov	0x3, a              		; 	MOV	_Reg_SMGBuff,A                 	000053 0203		
;	.line	152; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	if(bit_B2) Reg_SMGBuff |= 0x02;
jbts	0x7, 0x1           		; 	JBTS	_Reg_SMG_Bai,1                	000054 7207		
jmp	0x57                		; 	JMP	_00172_DS_                     	000055 a057		
bts	0x3, 0x1            		; 	BTS	_Reg_SMGBuff,1                 	000056 5203		
;	.line	153; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	if(bit_F3) Reg_SMGBuff |= 0x08;
jbts	0x6, 0x5           		; 	JBTS	_Reg_SMG_Shi,5                	000057 7a06		
jmp	0x5a                		; 	JMP	_00174_DS_                     	000058 a05a		
bts	0x3, 0x3            		; 	BTS	_Reg_SMGBuff,3                 	000059 5603		
;	.line	154; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	if(bit_G3) Reg_SMGBuff |= 0x10;
jbts	0x6, 0x6           		; 	JBTS	_Reg_SMG_Shi,6                	00005a 7c06		
jmp	0x5d                		; 	JMP	_00176_DS_                     	00005b a05d		
bts	0x3, 0x4            		; 	BTS	_Reg_SMGBuff,4                 	00005c 5803		
;	.line	155; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	if(bit_E3) Reg_SMGBuff |= 0x20;
jbts	0x6, 0x4           		; 	JBTS	_Reg_SMG_Shi,4                	00005d 7806		
jmp	0x60                		; 	JMP	_00178_DS_                     	00005e a060		
bts	0x3, 0x5            		; 	BTS	_Reg_SMGBuff,5                 	00005f 5a03		
;	.line	156; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	if(bit_K1) Reg_SMGBuff |= 0x40;
jbts	0x9, 0             		; 	JBTS	_Reg_SMG_Bz1,0                	000060 7009		
jmp	0x63                		; 	JMP	_00180_DS_                     	000061 a063		
bts	0x3, 0x6            		; 	BTS	_Reg_SMGBuff,6                 	000062 5c03		
;	.line	157; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	LEDRAM2 = Reg_SMGBuff;
mov	a, 0x3              		; 	MOV	A,_Reg_SMGBuff                 	000063 2003		
mov	0x1c2, a            		; 	MOV	_LEDRAM2,A                     	000064 03c2		
;	.line	159; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	Reg_SMGBuff = 0;
clr	0x3                 		; 	CLR	_Reg_SMGBuff                   	000065 0603		
;	.line	160; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	if(bit_K10) Reg_SMGBuff |= 0x01;
jbts	0xa, 0x2           		; 	JBTS	_Reg_SMG_Bz2,2                	000066 740a		
jmp	0x6a                		; 	JMP	_00182_DS_                     	000067 a06a		
mov	a, @0x1             		; 	MOV	A,@0x01                        	000068 c001		
mov	0x3, a              		; 	MOV	_Reg_SMGBuff,A                 	000069 0203		
;	.line	161; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	if(bit_E2) Reg_SMGBuff  |= 0x02;
jbts	0x7, 0x4           		; 	JBTS	_Reg_SMG_Bai,4                	00006a 7807		
jmp	0x6d                		; 	JMP	_00184_DS_                     	00006b a06d		
bts	0x3, 0x1            		; 	BTS	_Reg_SMGBuff,1                 	00006c 5203		
;	.line	162; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	if(bit_B3) Reg_SMGBuff  |= 0x04;
jbts	0x6, 0x1           		; 	JBTS	_Reg_SMG_Shi,1                	00006d 7206		
jmp	0x70                		; 	JMP	_00186_DS_                     	00006e a070		
bts	0x3, 0x2            		; 	BTS	_Reg_SMGBuff,2                 	00006f 5403		
;	.line	163; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	if(bit_C3) Reg_SMGBuff  |= 0x08;
jbts	0x6, 0x2           		; 	JBTS	_Reg_SMG_Shi,2                	000070 7406		
jmp	0x73                		; 	JMP	_00188_DS_                     	000071 a073		
bts	0x3, 0x3            		; 	BTS	_Reg_SMGBuff,3                 	000072 5603		
;	.line	164; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	if(bit_A3) Reg_SMGBuff  |= 0x10;
jbts	0x6, 0             		; 	JBTS	_Reg_SMG_Shi,0                	000073 7006		
jmp	0x76                		; 	JMP	_00190_DS_                     	000074 a076		
bts	0x3, 0x4            		; 	BTS	_Reg_SMGBuff,4                 	000075 5803		
;	.line	165; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	if(bit_D4) Reg_SMGBuff  |= 0x20;
jbts	0x5, 0x3           		; 	JBTS	_Reg_SMG_Ge,3                 	000076 7605		
jmp	0x79                		; 	JMP	_00192_DS_                     	000077 a079		
bts	0x3, 0x5            		; 	BTS	_Reg_SMGBuff,5                 	000078 5a03		
;	.line	166; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	LEDRAM3 = Reg_SMGBuff;
mov	a, 0x3              		; 	MOV	A,_Reg_SMGBuff                 	000079 2003		
mov	0x1c3, a            		; 	MOV	_LEDRAM3,A                     	00007a 03c3		
;	.line	168; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	Reg_SMGBuff = 0;
clr	0x3                 		; 	CLR	_Reg_SMGBuff                   	00007b 0603		
;	.line	169; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	if(bit_K4) Reg_SMGBuff |= 0x01;
jbts	0x9, 0x3           		; 	JBTS	_Reg_SMG_Bz1,3                	00007c 7609		
jmp	0x80                		; 	JMP	_00194_DS_                     	00007d a080		
mov	a, @0x1             		; 	MOV	A,@0x01                        	00007e c001		
mov	0x3, a              		; 	MOV	_Reg_SMGBuff,A                 	00007f 0203		
;	.line	170; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	if(bit_D2) Reg_SMGBuff |= 0x02;
jbts	0x7, 0x3           		; 	JBTS	_Reg_SMG_Bai,3                	000080 7607		
jmp	0x83                		; 	JMP	_00196_DS_                     	000081 a083		
bts	0x3, 0x1            		; 	BTS	_Reg_SMGBuff,1                 	000082 5203		
;	.line	171; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	if(bit_K3) Reg_SMGBuff |= 0x04;
jbts	0x9, 0x2           		; 	JBTS	_Reg_SMG_Bz1,2                	000083 7409		
jmp	0x86                		; 	JMP	_00198_DS_                     	000084 a086		
bts	0x3, 0x2            		; 	BTS	_Reg_SMGBuff,2                 	000085 5403		
;	.line	172; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	if(bit_E4) Reg_SMGBuff |= 0x08;
jbts	0x5, 0x4           		; 	JBTS	_Reg_SMG_Ge,4                 	000086 7805		
jmp	0x89                		; 	JMP	_00200_DS_                     	000087 a089		
bts	0x3, 0x3            		; 	BTS	_Reg_SMGBuff,3                 	000088 5603		
;	.line	173; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	if(bit_C4) Reg_SMGBuff |= 0x10;
jbts	0x5, 0x2           		; 	JBTS	_Reg_SMG_Ge,2                 	000089 7405		
jmp	0x8c                		; 	JMP	_00202_DS_                     	00008a a08c		
bts	0x3, 0x4            		; 	BTS	_Reg_SMGBuff,4                 	00008b 5803		
;	.line	174; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	if(bit_F4) Reg_SMGBuff |= 0x20;
jbts	0x5, 0x5           		; 	JBTS	_Reg_SMG_Ge,5                 	00008c 7a05		
jmp	0x8f                		; 	JMP	_00204_DS_                     	00008d a08f		
bts	0x3, 0x5            		; 	BTS	_Reg_SMGBuff,5                 	00008e 5a03		
;	.line	175; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	if(bit_K9) Reg_SMGBuff |= 0x40;
jbts	0xa, 0x1           		; 	JBTS	_Reg_SMG_Bz2,1                	00008f 720a		
jmp	0x92                		; 	JMP	_00206_DS_                     	000090 a092		
bts	0x3, 0x6            		; 	BTS	_Reg_SMGBuff,6                 	000091 5c03		
;	.line	176; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	LEDRAM4 = Reg_SMGBuff;
mov	a, 0x3              		; 	MOV	A,_Reg_SMGBuff                 	000092 2003		
mov	0x1c4, a            		; 	MOV	_LEDRAM4,A                     	000093 03c4		
;	.line	178; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	Reg_SMGBuff = 0;
clr	0x3                 		; 	CLR	_Reg_SMGBuff                   	000094 0603		
;	.line	179; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	if(bit_K5) Reg_SMGBuff |= 0x01;
jbts	0x9, 0x4           		; 	JBTS	_Reg_SMG_Bz1,4                	000095 7809		
jmp	0x99                		; 	JMP	_00208_DS_                     	000096 a099		
mov	a, @0x1             		; 	MOV	A,@0x01                        	000097 c001		
mov	0x3, a              		; 	MOV	_Reg_SMGBuff,A                 	000098 0203		
;	.line	180; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	if(bit_K6) Reg_SMGBuff |= 0x02;
jbts	0x9, 0x5           		; 	JBTS	_Reg_SMG_Bz1,5                	000099 7a09		
jmp	0x9c                		; 	JMP	_00210_DS_                     	00009a a09c		
bts	0x3, 0x1            		; 	BTS	_Reg_SMGBuff,1                 	00009b 5203		
;	.line	181; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	if(bit_K2) Reg_SMGBuff |= 0x04;
jbts	0x9, 0x1           		; 	JBTS	_Reg_SMG_Bz1,1                	00009c 7209		
jmp	0x9f                		; 	JMP	_00212_DS_                     	00009d a09f		
bts	0x3, 0x2            		; 	BTS	_Reg_SMGBuff,2                 	00009e 5403		
;	.line	182; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	if(bit_K7) Reg_SMGBuff |= 0x08;
jbts	0x9, 0x6           		; 	JBTS	_Reg_SMG_Bz1,6                	00009f 7c09		
jmp	0xa2                		; 	JMP	_00214_DS_                     	0000a0 a0a2		
bts	0x3, 0x3            		; 	BTS	_Reg_SMGBuff,3                 	0000a1 5603		
;	.line	183; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	if(bit_G4) Reg_SMGBuff |= 0x10;
jbts	0x5, 0x6           		; 	JBTS	_Reg_SMG_Ge,6                 	0000a2 7c05		
jmp	0xa5                		; 	JMP	_00216_DS_                     	0000a3 a0a5		
bts	0x3, 0x4            		; 	BTS	_Reg_SMGBuff,4                 	0000a4 5803		
;	.line	184; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	if(bit_B4) Reg_SMGBuff |= 0x20;
jbts	0x5, 0x1           		; 	JBTS	_Reg_SMG_Ge,1                 	0000a5 7205		
jmp	0xa8                		; 	JMP	_00218_DS_                     	0000a6 a0a8		
bts	0x3, 0x5            		; 	BTS	_Reg_SMGBuff,5                 	0000a7 5a03		
;	.line	185; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	if(bit_A4) Reg_SMGBuff |= 0x40;
jbts	0x5, 0             		; 	JBTS	_Reg_SMG_Ge,0                 	0000a8 7005		
jmp	0xab                		; 	JMP	_00220_DS_                     	0000a9 a0ab		
bts	0x3, 0x6            		; 	BTS	_Reg_SMGBuff,6                 	0000aa 5c03		
;	.line	186; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	LEDRAM5 = Reg_SMGBuff;
mov	a, 0x3              		; 	MOV	A,_Reg_SMGBuff                 	0000ab 2003		
mov	0x1c5, a            		; 	MOV	_LEDRAM5,A                     	0000ac 03c5		
;	.line	187; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	}
ret                     		; 	RET	                               	0000ad 0082		
;	.line	95; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	Reg_SMG_Qian.allBit = SCAN_NUM_TAB[1];
call	0xea               		; 	CALL	(_SCAN_NUM_TAB + 2)           	0000c3 80ea		
mov	0x1, a              		; 	MOV	r0x1009,A                      	0000c4 0201		
mov	a, 0x1              		; 	MOV	A,r0x1009                      	0000c5 2001		
mov	0x8, a              		; 	MOV	(_Reg_SMG_Qian + 0),A          	0000c6 0208		
;	.line	96; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	Reg_SMG_Bai.allBit	= SCAN_NUM_TAB[2];
call	0xeb               		; 	CALL	(_SCAN_NUM_TAB + 3)           	0000c7 80eb		
mov	0x1, a              		; 	MOV	r0x1009,A                      	0000c8 0201		
mov	a, 0x1              		; 	MOV	A,r0x1009                      	0000c9 2001		
mov	0x7, a              		; 	MOV	(_Reg_SMG_Bai + 0),A           	0000ca 0207		
;	.line	97; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	Reg_SMG_Shi.allBit	= SCAN_NUM_TAB[3];
call	0xec               		; 	CALL	(_SCAN_NUM_TAB + 4)           	0000cb 80ec		
mov	0x1, a              		; 	MOV	r0x1009,A                      	0000cc 0201		
mov	a, 0x1              		; 	MOV	A,r0x1009                      	0000cd 2001		
mov	0x6, a              		; 	MOV	(_Reg_SMG_Shi + 0),A           	0000ce 0206		
;	.line	98; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	Reg_SMG_Ge.allBit	= SCAN_NUM_TAB[4];
call	0xed               		; 	CALL	(_SCAN_NUM_TAB + 5)           	0000cf 80ed		
mov	0x1, a              		; 	MOV	r0x1009,A                      	0000d0 0201		
mov	a, 0x1              		; 	MOV	A,r0x1009                      	0000d1 2001		
mov	0x5, a              		; 	MOV	(_Reg_SMG_Ge + 0),A            	0000d2 0205		
;	.line	100; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	Reg_SMG_Bz1.allBit	= 0;
clr	0x9                 		; 	CLR	(_Reg_SMG_Bz1 + 0)             	0000d3 0609		
;	.line	101; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	Reg_SMG_Bz2.allBit	= 0;
clr	0xa                 		; 	CLR	(_Reg_SMG_Bz2 + 0)             	0000d4 060a		
;	.line	102; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	}
ret                     		; 	RET	                               	0000d5 0082		
;	.line	77; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	LEDCON = 0xe0;				 	//bit7:1使能 bit<6:5>:00-4*4,01-5*5,10-6*6,11-6*7
mov	a, @0xe0            		; 	MOV	A,@0xe0                        	0000f3 c0e0		
mov	0x1c6, a            		; 	MOV	_LEDCON,A                      	0000f4 03c6		
;	.line	81; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	LEDDT = 0x3f;					//bit<6:0>:亮度控制
mov	a, @0x3f            		; 	MOV	A,@0x3f                        	0000f5 c03f		
mov	0x1c7, a            		; 	MOV	_LEDDT,A                       	0000f6 03c7		
;	.line	82; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	LEDRAM0 = 0;
clr	0x1c0               		; 	CLR	_LEDRAM0                       	0000f7 07c0		
;	.line	83; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	LEDRAM1 = 0;
clr	0x1c1               		; 	CLR	_LEDRAM1                       	0000f8 07c1		
;	.line	84; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	LEDRAM2 = 0;
clr	0x1c2               		; 	CLR	_LEDRAM2                       	0000f9 07c2		
;	.line	85; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	LEDRAM3 = 0;
clr	0x1c3               		; 	CLR	_LEDRAM3                       	0000fa 07c3		
;	.line	86; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	LEDRAM4 = 0;
clr	0x1c4               		; 	CLR	_LEDRAM4                       	0000fb 07c4		
;	.line	87; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	LEDRAM5 = 0;
clr	0x1c5               		; 	CLR	_LEDRAM5                       	0000fc 07c5		
;	.line	89; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	}
ret                     		; 	RET	                               	0000fd 0082		
;	.line	55; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	WDTCON = 0x00;			//WDT 
clr	0x1af               		; 	CLR	_WDTCON                        	0000ae 07af		
;	.line	56; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	TC0CON = 0x8f;			//TC0C  
mov	a, @0x8f            		; 	MOV	A,@0x8f                        	0000af c08f		
mov	0x184, a            		; 	MOV	_TC0CON,A                      	0000b0 0384		
;	.line	57; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	TC0C = 6;				//4/16 * 8 * (256-6) = 500us
mov	a, @0x6             		; 	MOV	A,@0x06                        	0000b1 c006		
mov	0x185, a            		; 	MOV	_TC0C,A                        	0000b2 0385		
;	.line	59; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	PORT5 = 0;				//P5
clr	0x18a               		; 	CLR	_PORT5                         	0000b3 078a		
;	.line	60; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	PORT6 = 0;				//P6
clr	0x18b               		; 	CLR	_PORT6                         	0000b4 078b		
;	.line	61; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	P5CON = 0x00;			//P5
clr	0x18d               		; 	CLR	_P5CON                         	0000b5 078d		
;	.line	62; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	P6CON = 0x00;			//P6
clr	0x18e               		; 	CLR	_P6CON                         	0000b6 078e		
;	.line	64; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	P5PH = 0xff;			//P55-P50
mov	a, @0xff            		; 	MOV	A,@0xff                        	0000b7 c0ff		
mov	0x190, a            		; 	MOV	_P5PH,A                        	0000b8 0390		
;	.line	65; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	P5PD = 0xff;			//P55-P50
mov	a, @0xff            		; 	MOV	A,@0xff                        	0000b9 c0ff		
mov	0x193, a            		; 	MOV	_P5PD,A                        	0000ba 0393		
;	.line	66; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	P6PH = 0xff;			//P67-P60
mov	a, @0xff            		; 	MOV	A,@0xff                        	0000bb c0ff		
mov	0x191, a            		; 	MOV	_P6PH,A                        	0000bc 0391		
;	.line	67; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	P6PD = 0xff;			//P67-P60
mov	a, @0xff            		; 	MOV	A,@0xff                        	0000bd c0ff		
mov	0x194, a            		; 	MOV	_P6PD,A                        	0000be 0394		
;	.line	69; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	INTE1 = 0x01;			//
mov	a, @0x1             		; 	MOV	A,@0x01                        	0000bf c001		
mov	0x1d7, a            		; 	MOV	_INTE1,A                       	0000c0 03d7		
;	.line	70; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	INTF1 = 0x0;			//
clr	0x1db               		; 	CLR	_INTF1                         	0000c1 07db		
;	.line	71; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	}
ret                     		; 	RET	                               	0000c2 0082		
;	.line	46; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	for(RSR=0x00;RSR<0xAF;RSR++)	//					
clr	0x180               		; 	CLR	_RSR                           	0000fe 0780		
mov	a, @0xaf            		; 	MOV	A,@0xaf                        	0000ff c0af		
sub	a, 0x180            		; 	SUB	A,_RSR                         	000100 0980		
jbtc	0x183, 0           		; 	JBTC	STATUS,0                      	000101 6183		
jmp	0x106               		; 	JMP	_00112_DS_                     	000102 a106		
;	.line	47; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	{IAR = 0;}
clr	0x1ff               		; 	CLR	_IAR                           	000103 07ff		
;	.line	46; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	for(RSR=0x00;RSR<0xAF;RSR++)	//					
inc	0x180               		; 	INC	_RSR                           	000104 2b80		
jmp	0xff                		; 	JMP	_00114_DS_                     	000105 a0ff		
;	.line	48; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	IAR = 0;
clr	0x1ff               		; 	CLR	_IAR                           	000106 07ff		
;	.line	49; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\1_点阵-1516-7脚数码管\XC8M8632-LED.C	}
ret                     		; 	RET	                               	000107 0082		
