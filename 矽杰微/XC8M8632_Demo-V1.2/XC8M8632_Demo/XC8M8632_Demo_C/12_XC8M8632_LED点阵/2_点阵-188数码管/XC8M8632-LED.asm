add	0x182, a            		; 	add 0x182,a                        	000090 1f82		
retl	0x3f               		; 	retl 0x3f                          	000091 e03f		
retl	0x6                		; 	retl 0x06                          	000092 e006		
retl	0x5b               		; 	retl 0x5b                          	000093 e05b		
retl	0x4f               		; 	retl 0x4f                          	000094 e04f		
retl	0x66               		; 	retl 0x66                          	000095 e066		
retl	0x6d               		; 	retl 0x6d                          	000096 e06d		
retl	0x7d               		; 	retl 0x7d                          	000097 e07d		
retl	0x7                		; 	retl 0x07                          	000098 e007		
retl	0x7f               		; 	retl 0x7f                          	000099 e07f		
retl	0x6f               		; 	retl 0x6f                          	00009a e06f		
jmp	0x73                		; 	jmp	_main                          	000000 a073		
;	.line	30; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\2_点阵-188数码管\XC8M8632-LED.C	__asm__("org 0x08");			//			
;	.line	32; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\2_点阵-188数码管\XC8M8632-LED.C	if(TC0IF)						//
jbts	0x1db, 0           		; 	JBTS	_INTF1bits,0                  	000008 71db		
jmp	0x1c                		; 	JMP	END_OF_INTERRUPT               	000009 a01c		
;	.line	34; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\2_点阵-188数码管\XC8M8632-LED.C	INTF1 = 0xfe;				//
mov	a, @0xfe            		; 	MOV	A,@0xfe                        	00000a c0fe		
mov	0x1db, a            		; 	MOV	_INTF1,A                       	00000b 03db		
;	.line	35; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\2_点阵-188数码管\XC8M8632-LED.C	TC0C += 0x06;				//32/16 * 256 * (256-6) = 128000us
mov	a, @0x6             		; 	MOV	A,@0x06                        	00000c c006		
add	0x185, a            		; 	ADD	_TC0C,A                        	00000d 1f85		
;	.line	36; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\2_点阵-188数码管\XC8M8632-LED.C	bit_time_1ms = 1;
bts	0x4, 0x2            		; 	BTS	_flag_mode,2                   	00000e 5404		
;	.line	37; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\2_点阵-188数码管\XC8M8632-LED.C	PORT6_1 = !PORT6_1;		//P61
clr	0                   		; 	CLR	r0x1007                        	00000f 0600		
jbtc	0x18b, 0x1         		; 	JBTC	_PORT6bits,1                  	000010 638b		
inc	0                   		; 	INC	r0x1007                        	000011 2a00		
mov	a, 0                		; 	MOV	A,r0x1007                      	000012 2000		
mov	a, @0               		; 	MOV	A,@0x00                        	000013 c000		
jbtc	0x183, 0x2         		; 	JBTC	STATUS,2                      	000014 6583		
mov	a, @0x1             		; 	MOV	A,@0x01                        	000015 c001		
mov	0, a                		; 	MOV	r0x1007,A                      	000016 0200		
rca	0                   		; 	RCA	r0x1007                        	000017 3000		
jbts	0x183, 0           		; 	JBTS	STATUS,0                      	000018 7183		
btc	0x18b, 0x1          		; 	BTC	_PORT6bits,1                   	000019 438b		
jbtc	0x183, 0           		; 	JBTC	STATUS,0                      	00001a 6183		
bts	0x18b, 0x1          		; 	BTS	_PORT6bits,1                   	00001b 538b		
;	.line	39; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\2_点阵-188数码管\XC8M8632-LED.C	}
reti                    		; 	RETI	                              	00001c 0083		
;	.line	104; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\2_点阵-188数码管\XC8M8632-LED.C	file_clrRam();					//
call	0xa6               		; 	CALL	_file_clrRam                  	000073 80a6		
;	.line	105; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\2_点阵-188数码管\XC8M8632-LED.C	file_init();					//	
call	0x5e               		; 	CALL	_file_init                    	000074 805e		
;	.line	106; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\2_点阵-188数码管\XC8M8632-LED.C	led_BD_init();
call	0x9b               		; 	CALL	_led_BD_init                  	000075 809b		
;	.line	109; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\2_点阵-188数码管\XC8M8632-LED.C	EI();
ei                      		; 	ei	                                	000076 0080		
;	.line	110; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\2_点阵-188数码管\XC8M8632-LED.C	CWDT();
cwdt                    		; 	CWDT	                              	000077 0004		
;	.line	113; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\2_点阵-188数码管\XC8M8632-LED.C	bit_time_1ms = 0;
btc	0x4, 0x2            		; 	BTC	_flag_mode,2                   	000078 4404		
;	.line	114; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\2_点阵-188数码管\XC8M8632-LED.C	file_led_scan();	
call	0x1d               		; 	CALL	_file_led_scan                	000079 801d		
;	.line	115; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\2_点阵-188数码管\XC8M8632-LED.C	file_SMG_display();
call	0x83               		; 	CALL	_file_SMG_display             	00007a 8083		
;	.line	116; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\2_点阵-188数码管\XC8M8632-LED.C	led_num++;
inc	0x2                 		; 	INC	_led_num                       	00007b 2a02		
;	.line	117; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\2_点阵-188数码管\XC8M8632-LED.C	if(led_num == 10) led_num = 0;
mov	a, 0x2              		; 	MOV	A,_led_num                     	00007c 2002		
xor	a, @0xa             		; 	XOR	A,@0x0a                        	00007d d80a		
jbts	0x183, 0x2         		; 	JBTS	STATUS,2                      	00007e 7583		
jmp	0x76                		; 	JMP	_00134_DS_                     	00007f a076		
clr	0x2                 		; 	CLR	_led_num                       	000080 0602		
jmp	0x76                		; 	JMP	_00134_DS_                     	000081 a076		
;	.line	120; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\2_点阵-188数码管\XC8M8632-LED.C	}
ret                     		; 	RET	                               	000082 0082		
;	.line	127; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\2_点阵-188数码管\XC8M8632-LED.C	Reg_SMGBuff = 0;
clr	0x3                 		; 	CLR	_Reg_SMGBuff                   	00001d 0603		
;	.line	128; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\2_点阵-188数码管\XC8M8632-LED.C	if(bit_A3) Reg_SMGBuff |= 0x01;
jbts	0x5, 0             		; 	JBTS	_Reg_SMG_Ge,0                 	00001e 7005		
jmp	0x22                		; 	JMP	_00140_DS_                     	00001f a022		
mov	a, @0x1             		; 	MOV	A,@0x01                        	000020 c001		
mov	0x3, a              		; 	MOV	_Reg_SMGBuff,A                 	000021 0203		
;	.line	129; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\2_点阵-188数码管\XC8M8632-LED.C	if(bit_B3) Reg_SMGBuff |= 0x02;
jbts	0x5, 0x1           		; 	JBTS	_Reg_SMG_Ge,1                 	000022 7205		
jmp	0x25                		; 	JMP	_00142_DS_                     	000023 a025		
bts	0x3, 0x1            		; 	BTS	_Reg_SMGBuff,1                 	000024 5203		
;	.line	130; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\2_点阵-188数码管\XC8M8632-LED.C	if(bit_D3) Reg_SMGBuff |= 0x04;
jbts	0x5, 0x3           		; 	JBTS	_Reg_SMG_Ge,3                 	000025 7605		
jmp	0x28                		; 	JMP	_00144_DS_                     	000026 a028		
bts	0x3, 0x2            		; 	BTS	_Reg_SMGBuff,2                 	000027 5403		
;	.line	131; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\2_点阵-188数码管\XC8M8632-LED.C	if(bit_F3) Reg_SMGBuff |= 0x08;
jbts	0x5, 0x5           		; 	JBTS	_Reg_SMG_Ge,5                 	000028 7a05		
jmp	0x2b                		; 	JMP	_00146_DS_                     	000029 a02b		
bts	0x3, 0x3            		; 	BTS	_Reg_SMGBuff,3                 	00002a 5603		
;	.line	132; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\2_点阵-188数码管\XC8M8632-LED.C	if(bit_G3) Reg_SMGBuff |= 0x10;
jbts	0x5, 0x6           		; 	JBTS	_Reg_SMG_Ge,6                 	00002b 7c05		
jmp	0x2e                		; 	JMP	_00148_DS_                     	00002c a02e		
bts	0x3, 0x4            		; 	BTS	_Reg_SMGBuff,4                 	00002d 5803		
;	.line	133; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\2_点阵-188数码管\XC8M8632-LED.C	LEDRAM0 = Reg_SMGBuff;
mov	a, 0x3              		; 	MOV	A,_Reg_SMGBuff                 	00002e 2003		
mov	0x1c0, a            		; 	MOV	_LEDRAM0,A                     	00002f 03c0		
;	.line	135; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\2_点阵-188数码管\XC8M8632-LED.C	Reg_SMGBuff = 0;
clr	0x3                 		; 	CLR	_Reg_SMGBuff                   	000030 0603		
;	.line	136; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\2_点阵-188数码管\XC8M8632-LED.C	if(bit_C3) Reg_SMGBuff |= 0x01;
jbts	0x5, 0x2           		; 	JBTS	_Reg_SMG_Ge,2                 	000031 7405		
jmp	0x35                		; 	JMP	_00150_DS_                     	000032 a035		
mov	a, @0x1             		; 	MOV	A,@0x01                        	000033 c001		
mov	0x3, a              		; 	MOV	_Reg_SMGBuff,A                 	000034 0203		
;	.line	137; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\2_点阵-188数码管\XC8M8632-LED.C	if(bit_A2) Reg_SMGBuff |= 0x02;
jbts	0x6, 0             		; 	JBTS	_Reg_SMG_Shi,0                	000035 7006		
jmp	0x38                		; 	JMP	_00152_DS_                     	000036 a038		
bts	0x3, 0x1            		; 	BTS	_Reg_SMGBuff,1                 	000037 5203		
;	.line	138; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\2_点阵-188数码管\XC8M8632-LED.C	if(bit_B2) Reg_SMGBuff |= 0x04;
jbts	0x6, 0x1           		; 	JBTS	_Reg_SMG_Shi,1                	000038 7206		
jmp	0x3b                		; 	JMP	_00154_DS_                     	000039 a03b		
bts	0x3, 0x2            		; 	BTS	_Reg_SMGBuff,2                 	00003a 5403		
;	.line	139; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\2_点阵-188数码管\XC8M8632-LED.C	if(bit_D2) Reg_SMGBuff |= 0x08;
jbts	0x6, 0x3           		; 	JBTS	_Reg_SMG_Shi,3                	00003b 7606		
jmp	0x3e                		; 	JMP	_00156_DS_                     	00003c a03e		
bts	0x3, 0x3            		; 	BTS	_Reg_SMGBuff,3                 	00003d 5603		
;	.line	140; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\2_点阵-188数码管\XC8M8632-LED.C	if(bit_E2) Reg_SMGBuff |= 0x10;
jbts	0x6, 0x4           		; 	JBTS	_Reg_SMG_Shi,4                	00003e 7806		
jmp	0x41                		; 	JMP	_00158_DS_                     	00003f a041		
bts	0x3, 0x4            		; 	BTS	_Reg_SMGBuff,4                 	000040 5803		
;	.line	141; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\2_点阵-188数码管\XC8M8632-LED.C	LEDRAM1 = Reg_SMGBuff;
mov	a, 0x3              		; 	MOV	A,_Reg_SMGBuff                 	000041 2003		
mov	0x1c1, a            		; 	MOV	_LEDRAM1,A                     	000042 03c1		
;	.line	143; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\2_点阵-188数码管\XC8M8632-LED.C	Reg_SMGBuff = 0;
clr	0x3                 		; 	CLR	_Reg_SMGBuff                   	000043 0603		
;	.line	144; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\2_点阵-188数码管\XC8M8632-LED.C	if(bit_E3) Reg_SMGBuff |= 0x01;
jbts	0x5, 0x4           		; 	JBTS	_Reg_SMG_Ge,4                 	000044 7805		
jmp	0x48                		; 	JMP	_00160_DS_                     	000045 a048		
mov	a, @0x1             		; 	MOV	A,@0x01                        	000046 c001		
mov	0x3, a              		; 	MOV	_Reg_SMGBuff,A                 	000047 0203		
;	.line	145; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\2_点阵-188数码管\XC8M8632-LED.C	if(bit_C1) Reg_SMGBuff |= 0x02;
jbts	0x7, 0x2           		; 	JBTS	_Reg_SMG_Bai,2                	000048 7407		
jmp	0x4b                		; 	JMP	_00162_DS_                     	000049 a04b		
bts	0x3, 0x1            		; 	BTS	_Reg_SMGBuff,1                 	00004a 5203		
;	.line	146; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\2_点阵-188数码管\XC8M8632-LED.C	if(bit_B1) Reg_SMGBuff |= 0x04;
jbts	0x7, 0x1           		; 	JBTS	_Reg_SMG_Bai,1                	00004b 7207		
jmp	0x4e                		; 	JMP	_00164_DS_                     	00004c a04e		
bts	0x3, 0x2            		; 	BTS	_Reg_SMGBuff,2                 	00004d 5403		
;	.line	147; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\2_点阵-188数码管\XC8M8632-LED.C	if(bit_C2) Reg_SMGBuff |= 0x08;
jbts	0x6, 0x2           		; 	JBTS	_Reg_SMG_Shi,2                	00004e 7406		
jmp	0x51                		; 	JMP	_00166_DS_                     	00004f a051		
bts	0x3, 0x3            		; 	BTS	_Reg_SMGBuff,3                 	000050 5603		
;	.line	148; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\2_点阵-188数码管\XC8M8632-LED.C	if(bit_F2) Reg_SMGBuff |= 0x10;
jbts	0x6, 0x5           		; 	JBTS	_Reg_SMG_Shi,5                	000051 7a06		
jmp	0x54                		; 	JMP	_00168_DS_                     	000052 a054		
bts	0x3, 0x4            		; 	BTS	_Reg_SMGBuff,4                 	000053 5803		
;	.line	149; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\2_点阵-188数码管\XC8M8632-LED.C	LEDRAM2 = Reg_SMGBuff;
mov	a, 0x3              		; 	MOV	A,_Reg_SMGBuff                 	000054 2003		
mov	0x1c2, a            		; 	MOV	_LEDRAM2,A                     	000055 03c2		
;	.line	151; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\2_点阵-188数码管\XC8M8632-LED.C	Reg_SMGBuff = 0;
clr	0x3                 		; 	CLR	_Reg_SMGBuff                   	000056 0603		
;	.line	152; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\2_点阵-188数码管\XC8M8632-LED.C	if(bit_G2) Reg_SMGBuff  |= 0x10;
jbts	0x6, 0x6           		; 	JBTS	_Reg_SMG_Shi,6                	000057 7c06		
jmp	0x5b                		; 	JMP	_00170_DS_                     	000058 a05b		
mov	a, @0x10            		; 	MOV	A,@0x10                        	000059 c010		
mov	0x3, a              		; 	MOV	_Reg_SMGBuff,A                 	00005a 0203		
;	.line	153; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\2_点阵-188数码管\XC8M8632-LED.C	LEDRAM3 = Reg_SMGBuff;
mov	a, 0x3              		; 	MOV	A,_Reg_SMGBuff                 	00005b 2003		
mov	0x1c3, a            		; 	MOV	_LEDRAM3,A                     	00005c 03c3		
;	.line	155; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\2_点阵-188数码管\XC8M8632-LED.C	}
ret                     		; 	RET	                               	00005d 0082		
;	.line	95; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\2_点阵-188数码管\XC8M8632-LED.C	Reg_SMG_Bai.allBit	= SCAN_NUM_TAB[1];
call	0x92               		; 	CALL	(_SCAN_NUM_TAB + 2)           	000083 8092		
mov	0x1, a              		; 	MOV	r0x1006,A                      	000084 0201		
mov	a, 0x1              		; 	MOV	A,r0x1006                      	000085 2001		
mov	0x7, a              		; 	MOV	(_Reg_SMG_Bai + 0),A           	000086 0207		
;	.line	96; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\2_点阵-188数码管\XC8M8632-LED.C	Reg_SMG_Shi.allBit	= SCAN_NUM_TAB[2];
call	0x93               		; 	CALL	(_SCAN_NUM_TAB + 3)           	000087 8093		
mov	0x1, a              		; 	MOV	r0x1006,A                      	000088 0201		
mov	a, 0x1              		; 	MOV	A,r0x1006                      	000089 2001		
mov	0x6, a              		; 	MOV	(_Reg_SMG_Shi + 0),A           	00008a 0206		
;	.line	97; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\2_点阵-188数码管\XC8M8632-LED.C	Reg_SMG_Ge.allBit	= SCAN_NUM_TAB[3];
call	0x94               		; 	CALL	(_SCAN_NUM_TAB + 4)           	00008b 8094		
mov	0x1, a              		; 	MOV	r0x1006,A                      	00008c 0201		
mov	a, 0x1              		; 	MOV	A,r0x1006                      	00008d 2001		
mov	0x5, a              		; 	MOV	(_Reg_SMG_Ge + 0),A            	00008e 0205		
;	.line	98; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\2_点阵-188数码管\XC8M8632-LED.C	}
ret                     		; 	RET	                               	00008f 0082		
;	.line	77; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\2_点阵-188数码管\XC8M8632-LED.C	LEDCON = 0xa0;			//bit7:使能 bit<6:5>:00-4*4,01-5*5,10-6*6,11-6*7
mov	a, @0xa0            		; 	MOV	A,@0xa0                        	00009b c0a0		
mov	0x1c6, a            		; 	MOV	_LEDCON,A                      	00009c 03c6		
;	.line	81; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\2_点阵-188数码管\XC8M8632-LED.C	LEDDT = 0x3f;			//bit<6:0>:亮度控制
mov	a, @0x3f            		; 	MOV	A,@0x3f                        	00009d c03f		
mov	0x1c7, a            		; 	MOV	_LEDDT,A                       	00009e 03c7		
;	.line	82; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\2_点阵-188数码管\XC8M8632-LED.C	LEDRAM0 = 0;
clr	0x1c0               		; 	CLR	_LEDRAM0                       	00009f 07c0		
;	.line	83; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\2_点阵-188数码管\XC8M8632-LED.C	LEDRAM1 = 0;
clr	0x1c1               		; 	CLR	_LEDRAM1                       	0000a0 07c1		
;	.line	84; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\2_点阵-188数码管\XC8M8632-LED.C	LEDRAM2 = 0;
clr	0x1c2               		; 	CLR	_LEDRAM2                       	0000a1 07c2		
;	.line	85; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\2_点阵-188数码管\XC8M8632-LED.C	LEDRAM3 = 0;
clr	0x1c3               		; 	CLR	_LEDRAM3                       	0000a2 07c3		
;	.line	86; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\2_点阵-188数码管\XC8M8632-LED.C	LEDRAM4 = 0;
clr	0x1c4               		; 	CLR	_LEDRAM4                       	0000a3 07c4		
;	.line	87; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\2_点阵-188数码管\XC8M8632-LED.C	LEDRAM5 = 0;
clr	0x1c5               		; 	CLR	_LEDRAM5                       	0000a4 07c5		
;	.line	89; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\2_点阵-188数码管\XC8M8632-LED.C	}
ret                     		; 	RET	                               	0000a5 0082		
;	.line	54; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\2_点阵-188数码管\XC8M8632-LED.C	WDTCON = 0x00;			//WDT 
clr	0x1af               		; 	CLR	_WDTCON                        	00005e 07af		
;	.line	55; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\2_点阵-188数码管\XC8M8632-LED.C	TC0CON = 0x8f;			//TC0C  
mov	a, @0x8f            		; 	MOV	A,@0x8f                        	00005f c08f		
mov	0x184, a            		; 	MOV	_TC0CON,A                      	000060 0384		
;	.line	56; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\2_点阵-188数码管\XC8M8632-LED.C	TC0C = 6;				//32/16 * 256 * (256-6) = 128ms
mov	a, @0x6             		; 	MOV	A,@0x06                        	000061 c006		
mov	0x185, a            		; 	MOV	_TC0C,A                        	000062 0385		
;	.line	58; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\2_点阵-188数码管\XC8M8632-LED.C	PORT5 = 0;				//P5
clr	0x18a               		; 	CLR	_PORT5                         	000063 078a		
;	.line	59; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\2_点阵-188数码管\XC8M8632-LED.C	PORT6 = 0;				//P6
clr	0x18b               		; 	CLR	_PORT6                         	000064 078b		
;	.line	60; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\2_点阵-188数码管\XC8M8632-LED.C	P5CON = 0x00;			//P5
clr	0x18d               		; 	CLR	_P5CON                         	000065 078d		
;	.line	61; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\2_点阵-188数码管\XC8M8632-LED.C	P6CON = 0x00;			//P6
clr	0x18e               		; 	CLR	_P6CON                         	000066 078e		
;	.line	63; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\2_点阵-188数码管\XC8M8632-LED.C	P5PH = 0xff;			//P55-P50
mov	a, @0xff            		; 	MOV	A,@0xff                        	000067 c0ff		
mov	0x190, a            		; 	MOV	_P5PH,A                        	000068 0390		
;	.line	64; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\2_点阵-188数码管\XC8M8632-LED.C	P5PD = 0xff;			//P55-P50
mov	a, @0xff            		; 	MOV	A,@0xff                        	000069 c0ff		
mov	0x193, a            		; 	MOV	_P5PD,A                        	00006a 0393		
;	.line	65; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\2_点阵-188数码管\XC8M8632-LED.C	P6PH = 0xff;			//P67-P60
mov	a, @0xff            		; 	MOV	A,@0xff                        	00006b c0ff		
mov	0x191, a            		; 	MOV	_P6PH,A                        	00006c 0391		
;	.line	66; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\2_点阵-188数码管\XC8M8632-LED.C	P6PD = 0xff;			//P67-P60
mov	a, @0xff            		; 	MOV	A,@0xff                        	00006d c0ff		
mov	0x194, a            		; 	MOV	_P6PD,A                        	00006e 0394		
;	.line	68; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\2_点阵-188数码管\XC8M8632-LED.C	INTE1 = 0x01;			//
mov	a, @0x1             		; 	MOV	A,@0x01                        	00006f c001		
mov	0x1d7, a            		; 	MOV	_INTE1,A                       	000070 03d7		
;	.line	69; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\2_点阵-188数码管\XC8M8632-LED.C	INTF1 = 0x0;			//
clr	0x1db               		; 	CLR	_INTF1                         	000071 07db		
;	.line	70; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\2_点阵-188数码管\XC8M8632-LED.C	}
ret                     		; 	RET	                               	000072 0082		
;	.line	45; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\2_点阵-188数码管\XC8M8632-LED.C	for(RSR=0x00;RSR<0xAF;RSR++)	//					
clr	0x180               		; 	CLR	_RSR                           	0000a6 0780		
mov	a, @0xaf            		; 	MOV	A,@0xaf                        	0000a7 c0af		
sub	a, 0x180            		; 	SUB	A,_RSR                         	0000a8 0980		
jbtc	0x183, 0           		; 	JBTC	STATUS,0                      	0000a9 6183		
jmp	0xae                		; 	JMP	_00112_DS_                     	0000aa a0ae		
;	.line	46; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\2_点阵-188数码管\XC8M8632-LED.C	{IAR = 0;}
clr	0x1ff               		; 	CLR	_IAR                           	0000ab 07ff		
;	.line	45; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\2_点阵-188数码管\XC8M8632-LED.C	for(RSR=0x00;RSR<0xAF;RSR++)	//					
inc	0x180               		; 	INC	_RSR                           	0000ac 2b80		
jmp	0xa7                		; 	JMP	_00114_DS_                     	0000ad a0a7		
;	.line	47; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\2_点阵-188数码管\XC8M8632-LED.C	IAR = 0;
clr	0x1ff               		; 	CLR	_IAR                           	0000ae 07ff		
;	.line	48; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\12_XC8M8632_LED点阵\2_点阵-188数码管\XC8M8632-LED.C	}
ret                     		; 	RET	                               	0000af 0082		
