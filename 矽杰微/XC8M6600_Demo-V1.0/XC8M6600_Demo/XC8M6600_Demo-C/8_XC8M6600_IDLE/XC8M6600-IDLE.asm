jmp	0x1                 		; 	jmp	_main                          	000000 a001		
;	.line	20; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\8_XC8M6600_IDLE\XC8M6600_MAIN.C	__asm__("org 0x08");	//中断入口地址
;	.line	22; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\8_XC8M6600_IDLE\XC8M6600_MAIN.C	if(TC0IF)				//bit0:TC0IF清0
jbts	0x1db, 0           		; 	JBTS	_INTF1bits,0                  	000008 71db		
jmp	0x19                		; 	JMP	END_OF_INTERRUPT               	000009 a019		
;	.line	24; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\8_XC8M6600_IDLE\XC8M6600_MAIN.C	INTF1 = 0xfe;
mov	a, @0xfe            		; 	MOV	A,@0xfe                        	00000a c0fe		
mov	0x1db, a            		; 	MOV	_INTF1,A                       	00000b 03db		
;	.line	25; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\8_XC8M6600_IDLE\XC8M6600_MAIN.C	PORT7_0 = !PORT7_0;
clr	0                   		; 	CLR	r0x1000                        	00000c 0600		
jbtc	0x18c, 0           		; 	JBTC	_PORT7bits,0                  	00000d 618c		
inc	0                   		; 	INC	r0x1000                        	00000e 2a00		
mov	a, 0                		; 	MOV	A,r0x1000                      	00000f 2000		
mov	a, @0               		; 	MOV	A,@0x00                        	000010 c000		
jbtc	0x183, 0x2         		; 	JBTC	STATUS,2                      	000011 6583		
mov	a, @0x1             		; 	MOV	A,@0x01                        	000012 c001		
mov	0, a                		; 	MOV	r0x1000,A                      	000013 0200		
rca	0                   		; 	RCA	r0x1000                        	000014 3000		
jbts	0x183, 0           		; 	JBTS	STATUS,0                      	000015 7183		
btc	0x18c, 0            		; 	BTC	_PORT7bits,0                   	000016 418c		
jbtc	0x183, 0           		; 	JBTC	STATUS,0                      	000017 6183		
bts	0x18c, 0            		; 	BTS	_PORT7bits,0                   	000018 518c		
;	.line	27; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\8_XC8M6600_IDLE\XC8M6600_MAIN.C	}
reti                    		; 	RETI	                              	000019 0083		
;	.line	75; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\8_XC8M6600_IDLE\XC8M6600_MAIN.C	file_clrRam();			//清RAM
call	0x7a               		; 	CALL	_file_clrRam                  	000001 807a		
;	.line	76; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\8_XC8M6600_IDLE\XC8M6600_MAIN.C	file_init();			//io寄存器初始化
call	0x1a               		; 	CALL	_file_init                    	000002 801a		
;	.line	77; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\8_XC8M6600_IDLE\XC8M6600_MAIN.C	EI();					//打开总中断
ei                      		; 	ei	                                	000003 0080		
;	.line	80; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\8_XC8M6600_IDLE\XC8M6600_MAIN.C	CWDT();	
cwdt                    		; 	CWDT	                              	000004 0004		
;	.line	81; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\8_XC8M6600_IDLE\XC8M6600_MAIN.C	file_IDLEWake_slep();
call	0x36               		; 	CALL	_file_IDLEWake_slep           	000005 8036		
jmp	0x4                 		; 	JMP	_00124_DS_                     	000006 a004		
;	.line	83; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\8_XC8M6600_IDLE\XC8M6600_MAIN.C	}
ret                     		; 	RET	                               	000007 0082		
;	.line	42; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\8_XC8M6600_IDLE\XC8M6600_MAIN.C	DI();
di                      		; 	di	                                	00001a 0081		
;	.line	43; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\8_XC8M6600_IDLE\XC8M6600_MAIN.C	WDTCON = 0;				//close WDT
clr	0x1af               		; 	CLR	_WDTCON                        	00001b 07af		
;	.line	44; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\8_XC8M6600_IDLE\XC8M6600_MAIN.C	TC0CON = 0x00;			//bit5=0,P62为输出口
clr	0x1c0               		; 	CLR	_TC0CON                        	00001c 07c0		
;	.line	45; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\8_XC8M6600_IDLE\XC8M6600_MAIN.C	MTP_POWER = 1;
bts	0x186, 0x5          		; 	BTS	_TBRDHbits,5                   	00001d 5b86		
;	.line	46; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\8_XC8M6600_IDLE\XC8M6600_MAIN.C	VDD_POWER = 1;
bts	0x186, 0x4          		; 	BTS	_TBRDHbits,4                   	00001e 5986		
;	.line	48; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\8_XC8M6600_IDLE\XC8M6600_MAIN.C	PORT5 = 0x00;			//P5口输出低
clr	0x18a               		; 	CLR	_PORT5                         	00001f 078a		
;	.line	49; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\8_XC8M6600_IDLE\XC8M6600_MAIN.C	PORT6 = 0x00;			//P6
clr	0x18b               		; 	CLR	_PORT6                         	000020 078b		
;	.line	50; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\8_XC8M6600_IDLE\XC8M6600_MAIN.C	PORT7 = 0x00;			//P7
clr	0x18c               		; 	CLR	_PORT7                         	000021 078c		
;	.line	52; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\8_XC8M6600_IDLE\XC8M6600_MAIN.C	P5CON = 0x00;			//P5口设为输出 0:out 1:in
clr	0x18d               		; 	CLR	_P5CON                         	000022 078d		
;	.line	53; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\8_XC8M6600_IDLE\XC8M6600_MAIN.C	P6CON = 0x00;			//P6  
clr	0x18e               		; 	CLR	_P6CON                         	000023 078e		
;	.line	54; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\8_XC8M6600_IDLE\XC8M6600_MAIN.C	P7CON = 0x00;			//P7
clr	0x18f               		; 	CLR	_P7CON                         	000024 078f		
;	.line	56; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\8_XC8M6600_IDLE\XC8M6600_MAIN.C	P5PH = 0xff;			//P5上拉 0:enadle 
mov	a, @0xff            		; 	MOV	A,@0xff                        	000025 c0ff		
mov	0x190, a            		; 	MOV	_P5PH,A                        	000026 0390		
;	.line	57; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\8_XC8M6600_IDLE\XC8M6600_MAIN.C	P6PH = 0xff;			//P6
mov	a, @0xff            		; 	MOV	A,@0xff                        	000027 c0ff		
mov	0x191, a            		; 	MOV	_P6PH,A                        	000028 0391		
;	.line	58; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\8_XC8M6600_IDLE\XC8M6600_MAIN.C	P7PH = 0xff;			//P7
mov	a, @0xff            		; 	MOV	A,@0xff                        	000029 c0ff		
mov	0x192, a            		; 	MOV	_P7PH,A                        	00002a 0392		
;	.line	60; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\8_XC8M6600_IDLE\XC8M6600_MAIN.C	P5PD = 0xff;			//P5下拉 0:enadle
mov	a, @0xff            		; 	MOV	A,@0xff                        	00002b c0ff		
mov	0x193, a            		; 	MOV	_P5PD,A                        	00002c 0393		
;	.line	61; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\8_XC8M6600_IDLE\XC8M6600_MAIN.C	P6PD = 0xff;			//P6
mov	a, @0xff            		; 	MOV	A,@0xff                        	00002d c0ff		
mov	0x194, a            		; 	MOV	_P6PD,A                        	00002e 0394		
;	.line	62; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\8_XC8M6600_IDLE\XC8M6600_MAIN.C	P7PD = 0xff;			//P7
mov	a, @0xff            		; 	MOV	A,@0xff                        	00002f c0ff		
mov	0x195, a            		; 	MOV	_P7PD,A                        	000030 0395		
;	.line	64; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\8_XC8M6600_IDLE\XC8M6600_MAIN.C	INTE0 = 0x00;			//
clr	0x1d6               		; 	CLR	_INTE0                         	000031 07d6		
;	.line	65; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\8_XC8M6600_IDLE\XC8M6600_MAIN.C	INTE1 = 0x00;			//TC0
clr	0x1d7               		; 	CLR	_INTE1                         	000032 07d7		
;	.line	66; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\8_XC8M6600_IDLE\XC8M6600_MAIN.C	INTF0 = 0;
clr	0x1da               		; 	CLR	_INTF0                         	000033 07da		
;	.line	67; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\8_XC8M6600_IDLE\XC8M6600_MAIN.C	INTF1 = 0;
clr	0x1db               		; 	CLR	_INTF1                         	000034 07db		
;	.line	68; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\8_XC8M6600_IDLE\XC8M6600_MAIN.C	}
ret                     		; 	RET	                               	000035 0082		
;	.line	33; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\8_XC8M6600_IDLE\XC8M6600_MAIN.C	for(RSR = 0x00;RSR < 0xFF;RSR++)	//清零 BANK0 RAM 
clr	0x180               		; 	CLR	_RSR                           	00007a 0780		
mov	a, @0xff            		; 	MOV	A,@0xff                        	00007b c0ff		
sub	a, 0x180            		; 	SUB	A,_RSR                         	00007c 0980		
jbtc	0x183, 0           		; 	JBTC	STATUS,0                      	00007d 6183		
jmp	0x82                		; 	JMP	_00112_DS_                     	00007e a082		
;	.line	34; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\8_XC8M6600_IDLE\XC8M6600_MAIN.C	{IAR = 0;}
clr	0x1ff               		; 	CLR	_IAR                           	00007f 07ff		
;	.line	33; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\8_XC8M6600_IDLE\XC8M6600_MAIN.C	for(RSR = 0x00;RSR < 0xFF;RSR++)	//清零 BANK0 RAM 
inc	0x180               		; 	INC	_RSR                           	000080 2b80		
jmp	0x7b                		; 	JMP	_00114_DS_                     	000081 a07b		
;	.line	35; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\8_XC8M6600_IDLE\XC8M6600_MAIN.C	IAR = 0;
clr	0x1ff               		; 	CLR	_IAR                           	000082 07ff		
;	.line	36; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\8_XC8M6600_IDLE\XC8M6600_MAIN.C	}
ret                     		; 	RET	                               	000083 0082		
;	.line	121; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\8_XC8M6600_IDLE\FILE_IDLE.C	for(reg_sleep_cnt1 = 0;reg_sleep_cnt1 < 10;reg_sleep_cnt1++)
clr	0x1                 		; 	CLR	_reg_sleep_cnt1                	000036 0601		
;	.line	123; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\8_XC8M6600_IDLE\FILE_IDLE.C	DI();
di                      		; 	di	                                	000037 0081		
;	.line	124; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\8_XC8M6600_IDLE\FILE_IDLE.C	CWDT();
cwdt                    		; 	CWDT	                              	000038 0004		
;	.line	126; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\8_XC8M6600_IDLE\FILE_IDLE.C	file_tc0_wakeIDLE_set();	//低速模式下,TC0唤醒IDLE
call	0x6e               		; 	CALL	_file_tc0_wakeIDLE_set        	000039 806e		
;	.line	132; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\8_XC8M6600_IDLE\FILE_IDLE.C	SLEEP();
sleep                   		; 	sleep	                             	00003a 0003		
;	.line	133; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\8_XC8M6600_IDLE\FILE_IDLE.C	NOP();
nop                     		; 	nop	                               	00003b 0000		
;	.line	134; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\8_XC8M6600_IDLE\FILE_IDLE.C	NOP();
nop                     		; 	nop	                               	00003c 0000		
;	.line	136; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\8_XC8M6600_IDLE\FILE_IDLE.C	file_tc0_exitIDLE_set();	//低速模式下,TC0唤醒IDLE
call	0x94               		; 	CALL	_file_tc0_exitIDLE_set        	00003d 8094		
;	.line	121; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\8_XC8M6600_IDLE\FILE_IDLE.C	for(reg_sleep_cnt1 = 0;reg_sleep_cnt1 < 10;reg_sleep_cnt1++)
inc	0x1                 		; 	INC	_reg_sleep_cnt1                	00003e 2a01		
mov	a, @0xa             		; 	MOV	A,@0x0a                        	00003f c00a		
sub	a, 0x1              		; 	SUB	A,_reg_sleep_cnt1              	000040 0801		
jbts	0x183, 0           		; 	JBTS	STATUS,0                      	000041 7183		
jmp	0x37                		; 	JMP	_00138_DS_                     	000042 a037		
;	.line	142; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\8_XC8M6600_IDLE\FILE_IDLE.C	reg_sleep_cnt1 = 0;
clr	0x1                 		; 	CLR	_reg_sleep_cnt1                	000043 0601		
;	.line	143; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\8_XC8M6600_IDLE\FILE_IDLE.C	io_ledOut = 1;	
bts	0x18c, 0x1          		; 	BTS	_PORT7bits,1                   	000044 538c		
;	.line	144; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\8_XC8M6600_IDLE\FILE_IDLE.C	NOP();
nop                     		; 	nop	                               	000045 0000		
;	.line	145; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\8_XC8M6600_IDLE\FILE_IDLE.C	NOP();
nop                     		; 	nop	                               	000046 0000		
;	.line	146; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\8_XC8M6600_IDLE\FILE_IDLE.C	io_ledOut = 0; 
btc	0x18c, 0x1          		; 	BTC	_PORT7bits,1                   	000047 438c		
;	.line	147; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\8_XC8M6600_IDLE\FILE_IDLE.C	}
ret                     		; 	RET	                               	000048 0082		
;	.line	109; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\8_XC8M6600_IDLE\FILE_IDLE.C	IDLE = 0;				//系统执行 SLEEP 指令时进入睡眠模式	
btc	0x188, 0            		; 	BTC	_CPUCONbits,0                  	000084 4188		
;	.line	110; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\8_XC8M6600_IDLE\FILE_IDLE.C	TC3CKS = 0;				//1:ILRC  0:Fosc
btc	0x1c8, 0x6          		; 	BTC	_TC3CONbits,6                  	000085 4dc8		
;	.line	111; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\8_XC8M6600_IDLE\FILE_IDLE.C	TC3WE = 0;				//0:唤醒禁止
btc	0x188, 0x6          		; 	BTC	_CPUCONbits,6                  	000086 4d88		
;	.line	112; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\8_XC8M6600_IDLE\FILE_IDLE.C	STPHX = 0;				//0:IHRC使能 
btc	0x188, 0x2          		; 	BTC	_CPUCONbits,2                  	000087 4588		
;	.line	113; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\8_XC8M6600_IDLE\FILE_IDLE.C	CLKMD = 0;				//0:系统时钟使用IHRC
btc	0x188, 0x1          		; 	BTC	_CPUCONbits,1                  	000088 4388		
;	.line	114; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\8_XC8M6600_IDLE\FILE_IDLE.C	}
ret                     		; 	RET	                               	000089 0082		
;	.line	94; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\8_XC8M6600_IDLE\FILE_IDLE.C	TC3CL = 0;				//
clr	0x1c9               		; 	CLR	_TC3CL                         	000049 07c9		
;	.line	95; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\8_XC8M6600_IDLE\FILE_IDLE.C	TC3CH = 0;				//	
clr	0x1ca               		; 	CLR	_TC3CH                         	00004a 07ca		
;	.line	96; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\8_XC8M6600_IDLE\FILE_IDLE.C	TC3CON = 0xa8;
mov	a, @0xa8            		; 	MOV	A,@0xa8                        	00004b c0a8		
mov	0x1c8, a            		; 	MOV	_TC3CON,A                      	00004c 03c8		
;	.line	97; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\8_XC8M6600_IDLE\FILE_IDLE.C	NOP();
nop                     		; 	nop	                               	00004d 0000		
;	.line	98; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\8_XC8M6600_IDLE\FILE_IDLE.C	NOP();		
nop                     		; 	nop	                               	00004e 0000		
;	.line	99; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\8_XC8M6600_IDLE\FILE_IDLE.C	INTF1 = 0x00;
clr	0x1db               		; 	CLR	_INTF1                         	00004f 07db		
;	.line	100; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\8_XC8M6600_IDLE\FILE_IDLE.C	IDLE = 1;				//1:系统执行 SLEEP 指令时进入空闲模式，系统时钟正常工作
bts	0x188, 0            		; 	BTS	_CPUCONbits,0                  	000050 5188		
;	.line	101; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\8_XC8M6600_IDLE\FILE_IDLE.C	TC3WE = 1;				//1:TC3唤醒使能，可唤醒空闲模式 
bts	0x188, 0x6          		; 	BTS	_CPUCONbits,6                  	000051 5d88		
;	.line	102; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\8_XC8M6600_IDLE\FILE_IDLE.C	TC3CKS = 1;				//1:ILRC  0:Fosc
bts	0x1c8, 0x6          		; 	BTS	_TC3CONbits,6                  	000052 5dc8		
;	.line	103; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\8_XC8M6600_IDLE\FILE_IDLE.C	CLKMD = 1;				//1:ILRC  0:IHRC  
bts	0x188, 0x1          		; 	BTS	_CPUCONbits,1                  	000053 5388		
;	.line	104; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\8_XC8M6600_IDLE\FILE_IDLE.C	STPHX = 1;				//1:IHRC禁止 0:IHRC使能 
bts	0x188, 0x2          		; 	BTS	_CPUCONbits,2                  	000054 5588		
;	.line	105; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\8_XC8M6600_IDLE\FILE_IDLE.C	}
ret                     		; 	RET	                               	000055 0082		
;	.line	81; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\8_XC8M6600_IDLE\FILE_IDLE.C	IDLE = 0;				//系统执行 SLEEP 指令时进入睡眠模式	
btc	0x188, 0            		; 	BTC	_CPUCONbits,0                  	00008a 4188		
;	.line	83; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\8_XC8M6600_IDLE\FILE_IDLE.C	TC2WE = 0;				//0:PWM唤醒禁止
btc	0x188, 0x5          		; 	BTC	_CPUCONbits,5                  	00008b 4b88		
;	.line	84; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\8_XC8M6600_IDLE\FILE_IDLE.C	STPHX = 0;				//0:IHRC使能 
btc	0x188, 0x2          		; 	BTC	_CPUCONbits,2                  	00008c 4588		
;	.line	85; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\8_XC8M6600_IDLE\FILE_IDLE.C	CLKMD = 0;				//0:系统时钟使用IHRC
btc	0x188, 0x1          		; 	BTC	_CPUCONbits,1                  	00008d 4388		
;	.line	86; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\8_XC8M6600_IDLE\FILE_IDLE.C	}
ret                     		; 	RET	                               	00008e 0082		
;	.line	67; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\8_XC8M6600_IDLE\FILE_IDLE.C	TC2PRDL = 255;			//周期寄存器	
mov	a, @0xff            		; 	MOV	A,@0xff                        	000056 c0ff		
mov	0x1b9, a            		; 	MOV	_TC2PRDL,A                     	000057 03b9		
;	.line	68; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\8_XC8M6600_IDLE\FILE_IDLE.C	TC2CON = 0x88;
mov	a, @0x88            		; 	MOV	A,@0x88                        	000058 c088		
mov	0x1b8, a            		; 	MOV	_TC2CON,A                      	000059 03b8		
;	.line	69; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\8_XC8M6600_IDLE\FILE_IDLE.C	NOP();
nop                     		; 	nop	                               	00005a 0000		
;	.line	70; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\8_XC8M6600_IDLE\FILE_IDLE.C	NOP();		
nop                     		; 	nop	                               	00005b 0000		
;	.line	71; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\8_XC8M6600_IDLE\FILE_IDLE.C	INTF1 = 0x00;
clr	0x1db               		; 	CLR	_INTF1                         	00005c 07db		
;	.line	72; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\8_XC8M6600_IDLE\FILE_IDLE.C	IDLE = 1;				//1:系统执行 SLEEP 指令时进入空闲模式，系统时钟正常工作
bts	0x188, 0            		; 	BTS	_CPUCONbits,0                  	00005d 5188		
;	.line	73; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\8_XC8M6600_IDLE\FILE_IDLE.C	TC2WE = 1;				//1:TC2唤醒使能，可唤醒空闲模式 
bts	0x188, 0x5          		; 	BTS	_CPUCONbits,5                  	00005e 5b88		
;	.line	75; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\8_XC8M6600_IDLE\FILE_IDLE.C	CLKMD = 1;				//1:ILRC  0:IHRC  
bts	0x188, 0x1          		; 	BTS	_CPUCONbits,1                  	00005f 5388		
;	.line	76; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\8_XC8M6600_IDLE\FILE_IDLE.C	STPHX = 1;				//1:IHRC禁止 0:IHRC使能 
bts	0x188, 0x2          		; 	BTS	_CPUCONbits,2                  	000060 5588		
;	.line	77; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\8_XC8M6600_IDLE\FILE_IDLE.C	}
ret                     		; 	RET	                               	000061 0082		
;	.line	55; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\8_XC8M6600_IDLE\FILE_IDLE.C	IDLE = 0;				//系统执行 SLEEP 指令时进入睡眠模式	
btc	0x188, 0            		; 	BTC	_CPUCONbits,0                  	00008f 4188		
;	.line	57; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\8_XC8M6600_IDLE\FILE_IDLE.C	TC1WE = 0;				//0:PWM唤醒禁止
btc	0x188, 0x4          		; 	BTC	_CPUCONbits,4                  	000090 4988		
;	.line	58; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\8_XC8M6600_IDLE\FILE_IDLE.C	STPHX = 0;				//0:IHRC使能 
btc	0x188, 0x2          		; 	BTC	_CPUCONbits,2                  	000091 4588		
;	.line	59; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\8_XC8M6600_IDLE\FILE_IDLE.C	CLKMD = 0;				//0:系统时钟使用IHRC
btc	0x188, 0x1          		; 	BTC	_CPUCONbits,1                  	000092 4388		
;	.line	60; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\8_XC8M6600_IDLE\FILE_IDLE.C	}
ret                     		; 	RET	                               	000093 0082		
;	.line	41; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\8_XC8M6600_IDLE\FILE_IDLE.C	TC1PRDL = 255;			//周期寄存器	
mov	a, @0xff            		; 	MOV	A,@0xff                        	000062 c0ff		
mov	0x1b1, a            		; 	MOV	_TC1PRDL,A                     	000063 03b1		
;	.line	42; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\8_XC8M6600_IDLE\FILE_IDLE.C	TC1CON = 0x88;
mov	a, @0x88            		; 	MOV	A,@0x88                        	000064 c088		
mov	0x1b0, a            		; 	MOV	_TC1CON,A                      	000065 03b0		
;	.line	43; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\8_XC8M6600_IDLE\FILE_IDLE.C	NOP();
nop                     		; 	nop	                               	000066 0000		
;	.line	44; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\8_XC8M6600_IDLE\FILE_IDLE.C	NOP();		
nop                     		; 	nop	                               	000067 0000		
;	.line	45; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\8_XC8M6600_IDLE\FILE_IDLE.C	INTF1 = 0x00;
clr	0x1db               		; 	CLR	_INTF1                         	000068 07db		
;	.line	46; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\8_XC8M6600_IDLE\FILE_IDLE.C	IDLE = 1;				//1:系统执行 SLEEP 指令时进入空闲模式，系统时钟正常工作
bts	0x188, 0            		; 	BTS	_CPUCONbits,0                  	000069 5188		
;	.line	47; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\8_XC8M6600_IDLE\FILE_IDLE.C	TC1WE = 1;				//1:TC1唤醒使能，可唤醒空闲模式 
bts	0x188, 0x4          		; 	BTS	_CPUCONbits,4                  	00006a 5988		
;	.line	49; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\8_XC8M6600_IDLE\FILE_IDLE.C	CLKMD = 1;				//1:ILRC  0:IHRC  
bts	0x188, 0x1          		; 	BTS	_CPUCONbits,1                  	00006b 5388		
;	.line	50; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\8_XC8M6600_IDLE\FILE_IDLE.C	STPHX = 1;				//1:IHRC禁止 0:IHRC使能 
bts	0x188, 0x2          		; 	BTS	_CPUCONbits,2                  	00006c 5588		
;	.line	51; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\8_XC8M6600_IDLE\FILE_IDLE.C	}
ret                     		; 	RET	                               	00006d 0082		
;	.line	30; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\8_XC8M6600_IDLE\FILE_IDLE.C	IDLE = 0;				//0:系统执行 SLEEP 指令时进入睡眠模式
btc	0x188, 0            		; 	BTC	_CPUCONbits,0                  	000094 4188		
;	.line	31; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\8_XC8M6600_IDLE\FILE_IDLE.C	TC0WE = 0;				//0:TC0 唤醒禁止	
btc	0x188, 0x3          		; 	BTC	_CPUCONbits,3                  	000095 4788		
;	.line	32; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\8_XC8M6600_IDLE\FILE_IDLE.C	STPHX = 0;				//0:IHRC使能 
btc	0x188, 0x2          		; 	BTC	_CPUCONbits,2                  	000096 4588		
;	.line	33; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\8_XC8M6600_IDLE\FILE_IDLE.C	CLKMD = 0;				//0:系统时钟使用IHRC
btc	0x188, 0x1          		; 	BTC	_CPUCONbits,1                  	000097 4388		
;	.line	34; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\8_XC8M6600_IDLE\FILE_IDLE.C	}
ret                     		; 	RET	                               	000098 0082		
;	.line	17; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\8_XC8M6600_IDLE\FILE_IDLE.C	TC0C = 0;	
clr	0x1c1               		; 	CLR	_TC0C                          	00006e 07c1		
;	.line	18; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\8_XC8M6600_IDLE\FILE_IDLE.C	TC0CON = 0xc8;			//2分频
mov	a, @0xc8            		; 	MOV	A,@0xc8                        	00006f c0c8		
mov	0x1c0, a            		; 	MOV	_TC0CON,A                      	000070 03c0		
;	.line	19; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\8_XC8M6600_IDLE\FILE_IDLE.C	NOP();
nop                     		; 	nop	                               	000071 0000		
;	.line	20; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\8_XC8M6600_IDLE\FILE_IDLE.C	NOP();
nop                     		; 	nop	                               	000072 0000		
;	.line	21; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\8_XC8M6600_IDLE\FILE_IDLE.C	INTF1 = 0x00;
clr	0x1db               		; 	CLR	_INTF1                         	000073 07db		
;	.line	22; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\8_XC8M6600_IDLE\FILE_IDLE.C	INTF0 = 0x00;				
clr	0x1da               		; 	CLR	_INTF0                         	000074 07da		
;	.line	23; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\8_XC8M6600_IDLE\FILE_IDLE.C	IDLE = 1;				//1:系统执行 SLEEP 指令时进入空闲模式，系统时钟正常工作
bts	0x188, 0            		; 	BTS	_CPUCONbits,0                  	000075 5188		
;	.line	24; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\8_XC8M6600_IDLE\FILE_IDLE.C	TC0WE = 1;				//1:TC0唤醒使能,可唤醒空闲模式
bts	0x188, 0x3          		; 	BTS	_CPUCONbits,3                  	000076 5788		
;	.line	25; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\8_XC8M6600_IDLE\FILE_IDLE.C	CLKMD = 1;				//1:ILRC  0:IHRC  
bts	0x188, 0x1          		; 	BTS	_CPUCONbits,1                  	000077 5388		
;	.line	26; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\8_XC8M6600_IDLE\FILE_IDLE.C	STPHX = 1;				//1:IHRC禁止 0:IHRC使能 	
bts	0x188, 0x2          		; 	BTS	_CPUCONbits,2                  	000078 5588		
;	.line	27; F:\3、程序包\2、DEMO编写\GPIO+AD\1-XC8M6600_DEMO\XC8M6600_DEMO\XC8M6600_DEMO-C\8_XC8M6600_IDLE\FILE_IDLE.C	}
ret                     		; 	RET	                               	000079 0082		
