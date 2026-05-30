jmp	0x59                		; 	jmp	_main                          	000000 a059		
;	.line	69; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\10_XC8M8632_IDLE\XC8M8632_MAIN.C	file_clrRam();			//清RAM
call	0x4f               		; 	CALL	_file_clrRam                  	000059 804f		
;	.line	70; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\10_XC8M8632_IDLE\XC8M8632_MAIN.C	file_init();			//io寄存器初始化
call	0x1                		; 	CALL	_file_init                    	00005a 8001		
;	.line	71; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\10_XC8M8632_IDLE\XC8M8632_MAIN.C	EI();					//打开总中断
ei                      		; 	ei	                                	00005b 0080		
;	.line	74; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\10_XC8M8632_IDLE\XC8M8632_MAIN.C	CWDT();	
cwdt                    		; 	CWDT	                              	00005c 0004		
;	.line	75; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\10_XC8M8632_IDLE\XC8M8632_MAIN.C	file_IDLEWake_slep();
call	0x15               		; 	CALL	_file_IDLEWake_slep           	00005d 8015		
jmp	0x5c                		; 	JMP	_00117_DS_                     	00005e a05c		
;	.line	77; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\10_XC8M8632_IDLE\XC8M8632_MAIN.C	}
ret                     		; 	RET	                               	00005f 0082		
;	.line	42; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\10_XC8M8632_IDLE\XC8M8632_MAIN.C	DI();
di                      		; 	di	                                	000001 0081		
;	.line	43; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\10_XC8M8632_IDLE\XC8M8632_MAIN.C	WDTCON = 0;				//close WDT
clr	0x1af               		; 	CLR	_WDTCON                        	000002 07af		
;	.line	44; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\10_XC8M8632_IDLE\XC8M8632_MAIN.C	TC0CON = 0x00;			//bit5=0,P62为输出口
clr	0x184               		; 	CLR	_TC0CON                        	000003 0784		
;	.line	46; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\10_XC8M8632_IDLE\XC8M8632_MAIN.C	PORT5 = 0x00;			//P5口输出低
clr	0x18a               		; 	CLR	_PORT5                         	000004 078a		
;	.line	47; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\10_XC8M8632_IDLE\XC8M8632_MAIN.C	PORT6 = 0x00;			//P6
clr	0x18b               		; 	CLR	_PORT6                         	000005 078b		
;	.line	49; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\10_XC8M8632_IDLE\XC8M8632_MAIN.C	P5CON = 0x00;			//P5口设为输出 0:out 1:in
clr	0x18d               		; 	CLR	_P5CON                         	000006 078d		
;	.line	50; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\10_XC8M8632_IDLE\XC8M8632_MAIN.C	P6CON = 0x00;			//P6  
clr	0x18e               		; 	CLR	_P6CON                         	000007 078e		
;	.line	52; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\10_XC8M8632_IDLE\XC8M8632_MAIN.C	P5PH = 0xff;			//P5上拉 0:enadle 
mov	a, @0xff            		; 	MOV	A,@0xff                        	000008 c0ff		
mov	0x190, a            		; 	MOV	_P5PH,A                        	000009 0390		
;	.line	53; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\10_XC8M8632_IDLE\XC8M8632_MAIN.C	P6PH = 0xff;			//P6
mov	a, @0xff            		; 	MOV	A,@0xff                        	00000a c0ff		
mov	0x191, a            		; 	MOV	_P6PH,A                        	00000b 0391		
;	.line	55; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\10_XC8M8632_IDLE\XC8M8632_MAIN.C	P5PD = 0xff;			//P5下拉 0:enadle
mov	a, @0xff            		; 	MOV	A,@0xff                        	00000c c0ff		
mov	0x193, a            		; 	MOV	_P5PD,A                        	00000d 0393		
;	.line	56; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\10_XC8M8632_IDLE\XC8M8632_MAIN.C	P6PD = 0xff;			//P6
mov	a, @0xff            		; 	MOV	A,@0xff                        	00000e c0ff		
mov	0x194, a            		; 	MOV	_P6PD,A                        	00000f 0394		
;	.line	58; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\10_XC8M8632_IDLE\XC8M8632_MAIN.C	INTE0 = 0x00;			//
clr	0x1d6               		; 	CLR	_INTE0                         	000010 07d6		
;	.line	59; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\10_XC8M8632_IDLE\XC8M8632_MAIN.C	INTE1 = 0x00;			//TC0
clr	0x1d7               		; 	CLR	_INTE1                         	000011 07d7		
;	.line	60; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\10_XC8M8632_IDLE\XC8M8632_MAIN.C	INTF0 = 0;
clr	0x1da               		; 	CLR	_INTF0                         	000012 07da		
;	.line	61; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\10_XC8M8632_IDLE\XC8M8632_MAIN.C	INTF1 = 0;
clr	0x1db               		; 	CLR	_INTF1                         	000013 07db		
;	.line	62; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\10_XC8M8632_IDLE\XC8M8632_MAIN.C	}
ret                     		; 	RET	                               	000014 0082		
;	.line	33; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\10_XC8M8632_IDLE\XC8M8632_MAIN.C	for(RSR = 0x00;RSR < 0xAF;RSR++)	//清零 BANK0 RAM 
clr	0x180               		; 	CLR	_RSR                           	00004f 0780		
mov	a, @0xaf            		; 	MOV	A,@0xaf                        	000050 c0af		
sub	a, 0x180            		; 	SUB	A,_RSR                         	000051 0980		
jbtc	0x183, 0           		; 	JBTC	STATUS,0                      	000052 6183		
jmp	0x57                		; 	JMP	_00105_DS_                     	000053 a057		
;	.line	34; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\10_XC8M8632_IDLE\XC8M8632_MAIN.C	{IAR = 0;}
clr	0x1ff               		; 	CLR	_IAR                           	000054 07ff		
;	.line	33; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\10_XC8M8632_IDLE\XC8M8632_MAIN.C	for(RSR = 0x00;RSR < 0xAF;RSR++)	//清零 BANK0 RAM 
inc	0x180               		; 	INC	_RSR                           	000055 2b80		
jmp	0x50                		; 	JMP	_00107_DS_                     	000056 a050		
;	.line	35; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\10_XC8M8632_IDLE\XC8M8632_MAIN.C	IAR = 0;
clr	0x1ff               		; 	CLR	_IAR                           	000057 07ff		
;	.line	36; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\10_XC8M8632_IDLE\XC8M8632_MAIN.C	}
ret                     		; 	RET	                               	000058 0082		
;	.line	93; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\10_XC8M8632_IDLE\FILE_IDLE.C	for(reg_sleep_cnt1 = 0;reg_sleep_cnt1 < 10;reg_sleep_cnt1++)
clr	0                   		; 	CLR	_reg_sleep_cnt1                	000015 0600		
;	.line	95; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\10_XC8M8632_IDLE\FILE_IDLE.C	DI();
di                      		; 	di	                                	000016 0081		
;	.line	96; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\10_XC8M8632_IDLE\FILE_IDLE.C	CWDT();
cwdt                    		; 	CWDT	                              	000017 0004		
;	.line	98; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\10_XC8M8632_IDLE\FILE_IDLE.C	file_tc0_wakeIDLE_set();	//低速模式下,TC0唤醒IDLE
call	0x43               		; 	CALL	_file_tc0_wakeIDLE_set        	000018 8043		
;	.line	103; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\10_XC8M8632_IDLE\FILE_IDLE.C	SLEEP();
sleep                   		; 	sleep	                             	000019 0003		
;	.line	104; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\10_XC8M8632_IDLE\FILE_IDLE.C	NOP();
nop                     		; 	nop	                               	00001a 0000		
;	.line	105; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\10_XC8M8632_IDLE\FILE_IDLE.C	NOP();
nop                     		; 	nop	                               	00001b 0000		
;	.line	107; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\10_XC8M8632_IDLE\FILE_IDLE.C	file_tc0_exitIDLE_set();	//低速模式下,TC0唤醒IDLE
call	0x6c               		; 	CALL	_file_tc0_exitIDLE_set        	00001c 806c		
;	.line	93; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\10_XC8M8632_IDLE\FILE_IDLE.C	for(reg_sleep_cnt1 = 0;reg_sleep_cnt1 < 10;reg_sleep_cnt1++)
inc	0                   		; 	INC	_reg_sleep_cnt1                	00001d 2a00		
mov	a, @0xa             		; 	MOV	A,@0x0a                        	00001e c00a		
sub	a, 0                		; 	SUB	A,_reg_sleep_cnt1              	00001f 0800		
jbts	0x183, 0           		; 	JBTS	STATUS,0                      	000020 7183		
jmp	0x16                		; 	JMP	_00130_DS_                     	000021 a016		
;	.line	112; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\10_XC8M8632_IDLE\FILE_IDLE.C	reg_sleep_cnt1 = 0;
clr	0                   		; 	CLR	_reg_sleep_cnt1                	000022 0600		
;	.line	113; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\10_XC8M8632_IDLE\FILE_IDLE.C	io_ledOut = 1;	
bts	0x18a, 0x1          		; 	BTS	_PORT5bits,1                   	000023 538a		
;	.line	114; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\10_XC8M8632_IDLE\FILE_IDLE.C	NOP();
nop                     		; 	nop	                               	000024 0000		
;	.line	115; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\10_XC8M8632_IDLE\FILE_IDLE.C	NOP();
nop                     		; 	nop	                               	000025 0000		
;	.line	116; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\10_XC8M8632_IDLE\FILE_IDLE.C	io_ledOut = 0; 
btc	0x18a, 0x1          		; 	BTC	_PORT5bits,1                   	000026 438a		
;	.line	117; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\10_XC8M8632_IDLE\FILE_IDLE.C	}
ret                     		; 	RET	                               	000027 0082		
;	.line	81; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\10_XC8M8632_IDLE\FILE_IDLE.C	IDLE = 0;				//系统执行 SLEEP 指令时进入睡眠模式	
btc	0x188, 0            		; 	BTC	_CPUCONbits,0                  	000060 4188		
;	.line	82; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\10_XC8M8632_IDLE\FILE_IDLE.C	TC2CKS = 0;				//1:Fosc  0:Fcpu
btc	0x1b8, 0x4          		; 	BTC	_TC2CONbits,4                  	000061 49b8		
;	.line	83; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\10_XC8M8632_IDLE\FILE_IDLE.C	TC2WE = 0;				//0:PWM唤醒禁止
btc	0x188, 0x5          		; 	BTC	_CPUCONbits,5                  	000062 4b88		
;	.line	84; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\10_XC8M8632_IDLE\FILE_IDLE.C	STPHX = 0;				//0:IHRC使能 
btc	0x188, 0x2          		; 	BTC	_CPUCONbits,2                  	000063 4588		
;	.line	85; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\10_XC8M8632_IDLE\FILE_IDLE.C	CLKMD = 0;				//0:系统时钟使用IHRC
btc	0x188, 0x1          		; 	BTC	_CPUCONbits,1                  	000064 4388		
;	.line	86; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\10_XC8M8632_IDLE\FILE_IDLE.C	}
ret                     		; 	RET	                               	000065 0082		
;	.line	67; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\10_XC8M8632_IDLE\FILE_IDLE.C	TC2PRDL = 255;			//周期寄存器	
mov	a, @0xff            		; 	MOV	A,@0xff                        	000036 c0ff		
mov	0x1b9, a            		; 	MOV	_TC2PRDL,A                     	000037 03b9		
;	.line	68; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\10_XC8M8632_IDLE\FILE_IDLE.C	TC2CON = 0x88;
mov	a, @0x88            		; 	MOV	A,@0x88                        	000038 c088		
mov	0x1b8, a            		; 	MOV	_TC2CON,A                      	000039 03b8		
;	.line	69; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\10_XC8M8632_IDLE\FILE_IDLE.C	NOP();
nop                     		; 	nop	                               	00003a 0000		
;	.line	70; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\10_XC8M8632_IDLE\FILE_IDLE.C	NOP();		
nop                     		; 	nop	                               	00003b 0000		
;	.line	71; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\10_XC8M8632_IDLE\FILE_IDLE.C	INTF1 = 0x00;
clr	0x1db               		; 	CLR	_INTF1                         	00003c 07db		
;	.line	72; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\10_XC8M8632_IDLE\FILE_IDLE.C	IDLE = 1;				//1:系统执行 SLEEP 指令时进入空闲模式，系统时钟正常工作
bts	0x188, 0            		; 	BTS	_CPUCONbits,0                  	00003d 5188		
;	.line	73; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\10_XC8M8632_IDLE\FILE_IDLE.C	TC2WE = 1;				//1:TC2唤醒使能，可唤醒空闲模式 
bts	0x188, 0x5          		; 	BTS	_CPUCONbits,5                  	00003e 5b88		
;	.line	74; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\10_XC8M8632_IDLE\FILE_IDLE.C	TC2CKS = 1;				//1:Fosc  0:Fcpu 
bts	0x1b8, 0x4          		; 	BTS	_TC2CONbits,4                  	00003f 59b8		
;	.line	75; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\10_XC8M8632_IDLE\FILE_IDLE.C	CLKMD = 1;				//1:ILRC  0:IHRC  
bts	0x188, 0x1          		; 	BTS	_CPUCONbits,1                  	000040 5388		
;	.line	76; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\10_XC8M8632_IDLE\FILE_IDLE.C	STPHX = 1;				//1:IHRC禁止 0:IHRC使能 
bts	0x188, 0x2          		; 	BTS	_CPUCONbits,2                  	000041 5588		
;	.line	77; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\10_XC8M8632_IDLE\FILE_IDLE.C	}
ret                     		; 	RET	                               	000042 0082		
;	.line	55; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\10_XC8M8632_IDLE\FILE_IDLE.C	IDLE = 0;				//系统执行 SLEEP 指令时进入睡眠模式	
btc	0x188, 0            		; 	BTC	_CPUCONbits,0                  	000066 4188		
;	.line	56; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\10_XC8M8632_IDLE\FILE_IDLE.C	TC1CKS = 0;				//1:Fosc  0:Fcpu
btc	0x1b0, 0x4          		; 	BTC	_TC1CONbits,4                  	000067 49b0		
;	.line	57; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\10_XC8M8632_IDLE\FILE_IDLE.C	TC1WE = 0;				//0:PWM唤醒禁止
btc	0x188, 0x4          		; 	BTC	_CPUCONbits,4                  	000068 4988		
;	.line	58; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\10_XC8M8632_IDLE\FILE_IDLE.C	STPHX = 0;				//0:IHRC使能 
btc	0x188, 0x2          		; 	BTC	_CPUCONbits,2                  	000069 4588		
;	.line	59; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\10_XC8M8632_IDLE\FILE_IDLE.C	CLKMD = 0;				//0:系统时钟使用IHRC
btc	0x188, 0x1          		; 	BTC	_CPUCONbits,1                  	00006a 4388		
;	.line	60; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\10_XC8M8632_IDLE\FILE_IDLE.C	}
ret                     		; 	RET	                               	00006b 0082		
;	.line	40; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\10_XC8M8632_IDLE\FILE_IDLE.C	TC1PRDL = 255;			//周期寄存器	
mov	a, @0xff            		; 	MOV	A,@0xff                        	000028 c0ff		
mov	0x1b1, a            		; 	MOV	_TC1PRDL,A                     	000029 03b1		
;	.line	41; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\10_XC8M8632_IDLE\FILE_IDLE.C	TC1CON = 0x88;
mov	a, @0x88            		; 	MOV	A,@0x88                        	00002a c088		
mov	0x1b0, a            		; 	MOV	_TC1CON,A                      	00002b 03b0		
;	.line	42; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\10_XC8M8632_IDLE\FILE_IDLE.C	NOP();
nop                     		; 	nop	                               	00002c 0000		
;	.line	43; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\10_XC8M8632_IDLE\FILE_IDLE.C	NOP();		
nop                     		; 	nop	                               	00002d 0000		
;	.line	44; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\10_XC8M8632_IDLE\FILE_IDLE.C	INTF0 = 0x00;
clr	0x1da               		; 	CLR	_INTF0                         	00002e 07da		
;	.line	45; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\10_XC8M8632_IDLE\FILE_IDLE.C	INTF1 = 0x00;
clr	0x1db               		; 	CLR	_INTF1                         	00002f 07db		
;	.line	46; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\10_XC8M8632_IDLE\FILE_IDLE.C	IDLE = 1;				//1:系统执行 SLEEP 指令时进入空闲模式，系统时钟正常工作
bts	0x188, 0            		; 	BTS	_CPUCONbits,0                  	000030 5188		
;	.line	47; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\10_XC8M8632_IDLE\FILE_IDLE.C	TC1WE = 1;				//1:TC1唤醒使能，可唤醒空闲模式 
bts	0x188, 0x4          		; 	BTS	_CPUCONbits,4                  	000031 5988		
;	.line	48; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\10_XC8M8632_IDLE\FILE_IDLE.C	TC1CKS = 1;				//1:Fosc  0:Fcpu
bts	0x1b0, 0x4          		; 	BTS	_TC1CONbits,4                  	000032 59b0		
;	.line	49; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\10_XC8M8632_IDLE\FILE_IDLE.C	CLKMD = 1;				//1:ILRC  0:IHRC  
bts	0x188, 0x1          		; 	BTS	_CPUCONbits,1                  	000033 5388		
;	.line	50; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\10_XC8M8632_IDLE\FILE_IDLE.C	STPHX = 1;				//1:IHRC禁止 0:IHRC使能 
bts	0x188, 0x2          		; 	BTS	_CPUCONbits,2                  	000034 5588		
;	.line	51; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\10_XC8M8632_IDLE\FILE_IDLE.C	}
ret                     		; 	RET	                               	000035 0082		
;	.line	29; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\10_XC8M8632_IDLE\FILE_IDLE.C	IDLE = 0;				//0:系统执行 SLEEP 指令时进入睡眠模式
btc	0x188, 0            		; 	BTC	_CPUCONbits,0                  	00006c 4188		
;	.line	30; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\10_XC8M8632_IDLE\FILE_IDLE.C	TC0WE = 0;				//0:TC0 唤醒禁止	
btc	0x188, 0x3          		; 	BTC	_CPUCONbits,3                  	00006d 4788		
;	.line	31; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\10_XC8M8632_IDLE\FILE_IDLE.C	STPHX = 0;				//0:IHRC使能 
btc	0x188, 0x2          		; 	BTC	_CPUCONbits,2                  	00006e 4588		
;	.line	32; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\10_XC8M8632_IDLE\FILE_IDLE.C	CLKMD = 0;				//0:系统时钟使用IHRC
btc	0x188, 0x1          		; 	BTC	_CPUCONbits,1                  	00006f 4388		
;	.line	33; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\10_XC8M8632_IDLE\FILE_IDLE.C	}
ret                     		; 	RET	                               	000070 0082		
;	.line	16; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\10_XC8M8632_IDLE\FILE_IDLE.C	TC0C = 0;	
clr	0x185               		; 	CLR	_TC0C                          	000043 0785		
;	.line	17; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\10_XC8M8632_IDLE\FILE_IDLE.C	TC0CON = 0xc8;			//Fosc 2分频
mov	a, @0xc8            		; 	MOV	A,@0xc8                        	000044 c0c8		
mov	0x184, a            		; 	MOV	_TC0CON,A                      	000045 0384		
;	.line	18; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\10_XC8M8632_IDLE\FILE_IDLE.C	NOP();
nop                     		; 	nop	                               	000046 0000		
;	.line	19; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\10_XC8M8632_IDLE\FILE_IDLE.C	NOP();
nop                     		; 	nop	                               	000047 0000		
;	.line	20; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\10_XC8M8632_IDLE\FILE_IDLE.C	INTF1 = 0x00;
clr	0x1db               		; 	CLR	_INTF1                         	000048 07db		
;	.line	21; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\10_XC8M8632_IDLE\FILE_IDLE.C	INTF0 = 0x00;				
clr	0x1da               		; 	CLR	_INTF0                         	000049 07da		
;	.line	22; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\10_XC8M8632_IDLE\FILE_IDLE.C	IDLE = 1;				//1:系统执行 SLEEP 指令时进入空闲模式，系统时钟正常工作
bts	0x188, 0            		; 	BTS	_CPUCONbits,0                  	00004a 5188		
;	.line	23; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\10_XC8M8632_IDLE\FILE_IDLE.C	TC0WE = 1;				//1:TC0唤醒使能,可唤醒空闲模式
bts	0x188, 0x3          		; 	BTS	_CPUCONbits,3                  	00004b 5788		
;	.line	24; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\10_XC8M8632_IDLE\FILE_IDLE.C	CLKMD = 1;				//1:ILRC  0:IHRC  
bts	0x188, 0x1          		; 	BTS	_CPUCONbits,1                  	00004c 5388		
;	.line	25; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\10_XC8M8632_IDLE\FILE_IDLE.C	STPHX = 1;				//1:IHRC禁止 0:IHRC使能 	
bts	0x188, 0x2          		; 	BTS	_CPUCONbits,2                  	00004d 5588		
;	.line	26; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO\XC8M8632_DEMO_C\10_XC8M8632_IDLE\FILE_IDLE.C	}
ret                     		; 	RET	                               	00004e 0082		
