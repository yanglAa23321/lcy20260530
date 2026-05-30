jmp	0x1d                		; 	jmp	_main                          	000000 a01d		
;	.line	21; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\11_XC8M8632_CAP捕获\2-CMPOUT门控-RFC\XC8M8632_MAIN.C	__asm__("org 0x08");	//中断入口地址
;	.line	23; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\11_XC8M8632_CAP捕获\2-CMPOUT门控-RFC\XC8M8632_MAIN.C	if(TC0IF)				//bit0:TC0IF清0
jbts	0x1db, 0           		; 	JBTS	_INTF1bits,0                  	000008 71db		
jmp	0xc                 		; 	JMP	_00106_DS_                     	000009 a00c		
;	.line	25; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\11_XC8M8632_CAP捕获\2-CMPOUT门控-RFC\XC8M8632_MAIN.C	INTF1 = 0xfe;
mov	a, @0xfe            		; 	MOV	A,@0xfe                        	00000a c0fe		
mov	0x1db, a            		; 	MOV	_INTF1,A                       	00000b 03db		
;	.line	29; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\11_XC8M8632_CAP捕获\2-CMPOUT门控-RFC\XC8M8632_MAIN.C	if(CMPIF)				//bit5:CMPIF清0
jbts	0x1da, 0x5         		; 	JBTS	_INTF0bits,5                  	00000c 7bda		
jmp	0x1c                		; 	JMP	END_OF_INTERRUPT               	00000d a01c		
;	.line	31; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\11_XC8M8632_CAP捕获\2-CMPOUT门控-RFC\XC8M8632_MAIN.C	INTF0 = 0xdf;
mov	a, @0xdf            		; 	MOV	A,@0xdf                        	00000e c0df		
mov	0x1da, a            		; 	MOV	_INTF0,A                       	00000f 03da		
;	.line	33; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\11_XC8M8632_CAP捕获\2-CMPOUT门控-RFC\XC8M8632_MAIN.C	if(CMPOUT == 0)		//是否停止计数	
jbtc	0x1c8, 0x6         		; 	JBTC	_CMPCON0bits,6                	000010 6dc8		
jmp	0x1c                		; 	JMP	END_OF_INTERRUPT               	000011 a01c		
;	.line	35; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\11_XC8M8632_CAP捕获\2-CMPOUT门控-RFC\XC8M8632_MAIN.C	reg_CMP_L = TPRE;
mov	a, 0x1ad            		; 	MOV	A,_TPRE                        	000012 21ad		
mov	0x2, a              		; 	MOV	_reg_CMP_L,A                   	000013 0202		
;	.line	36; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\11_XC8M8632_CAP捕获\2-CMPOUT门控-RFC\XC8M8632_MAIN.C	reg_CMP_H = TC0C;		//取值
mov	a, 0x185            		; 	MOV	A,_TC0C                        	000014 2185		
mov	0x3, a              		; 	MOV	_reg_CMP_H,A                   	000015 0203		
;	.line	38; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\11_XC8M8632_CAP捕获\2-CMPOUT门控-RFC\XC8M8632_MAIN.C	bit_cmp = 1;
bts	0x4, 0              		; 	BTS	_flag_mode,0                   	000016 5004		
;	.line	40; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\11_XC8M8632_CAP捕获\2-CMPOUT门控-RFC\XC8M8632_MAIN.C	EXINTCON = 0x0;			//采一次后禁止
clr	0x1ae               		; 	CLR	_EXINTCON                      	000017 07ae		
;	.line	41; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\11_XC8M8632_CAP捕获\2-CMPOUT门控-RFC\XC8M8632_MAIN.C	INTE0 = 0x00;
clr	0x1d6               		; 	CLR	_INTE0                         	000018 07d6		
;	.line	43; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\11_XC8M8632_CAP捕获\2-CMPOUT门控-RFC\XC8M8632_MAIN.C	TC0PTEN = 0;			//关分频清除计数
btc	0x184, 0x3          		; 	BTC	_TC0CONbits,3                  	000019 4784		
;	.line	44; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\11_XC8M8632_CAP捕获\2-CMPOUT门控-RFC\XC8M8632_MAIN.C	TC0PTEN = 1;
bts	0x184, 0x3          		; 	BTS	_TC0CONbits,3                  	00001a 5784		
;	.line	45; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\11_XC8M8632_CAP捕获\2-CMPOUT门控-RFC\XC8M8632_MAIN.C	TC0C = 0;			
clr	0x185               		; 	CLR	_TC0C                          	00001b 0785		
;	.line	48; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\11_XC8M8632_CAP捕获\2-CMPOUT门控-RFC\XC8M8632_MAIN.C	}
reti                    		; 	RETI	                              	00001c 0083		
;	.line	90; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\11_XC8M8632_CAP捕获\2-CMPOUT门控-RFC\XC8M8632_MAIN.C	file_clrRam();			//清RAM
call	0x92               		; 	CALL	_file_clrRam                  	00001d 8092		
;	.line	91; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\11_XC8M8632_CAP捕获\2-CMPOUT门控-RFC\XC8M8632_MAIN.C	file_init();			//io寄存器初始化
call	0x57               		; 	CALL	_file_init                    	00001e 8057		
;	.line	92; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\11_XC8M8632_CAP捕获\2-CMPOUT门控-RFC\XC8M8632_MAIN.C	file_CAP();				//CAP初始化
call	0x81               		; 	CALL	_file_CAP                     	00001f 8081		
;	.line	93; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\11_XC8M8632_CAP捕获\2-CMPOUT门控-RFC\XC8M8632_MAIN.C	EI();					//打开总中断
ei                      		; 	ei	                                	000020 0080		
;	.line	96; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\11_XC8M8632_CAP捕获\2-CMPOUT门控-RFC\XC8M8632_MAIN.C	CWDT();	
cwdt                    		; 	CWDT	                              	000021 0004		
;	.line	97; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\11_XC8M8632_CAP捕获\2-CMPOUT门控-RFC\XC8M8632_MAIN.C	PORT6_5 = 0;
btc	0x18b, 0x5          		; 	BTC	_PORT6bits,5                   	000022 4b8b		
;	.line	98; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\11_XC8M8632_CAP捕获\2-CMPOUT门控-RFC\XC8M8632_MAIN.C	if(bit_cmp)
jbts	0x4, 0             		; 	JBTS	_flag_mode,0                  	000023 7004		
jmp	0x21                		; 	JMP	_00130_DS_                     	000024 a021		
;	.line	100; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\11_XC8M8632_CAP捕获\2-CMPOUT门控-RFC\XC8M8632_MAIN.C	bit_cmp = 0;
btc	0x4, 0              		; 	BTC	_flag_mode,0                   	000025 4004		
;	.line	102; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\11_XC8M8632_CAP捕获\2-CMPOUT门控-RFC\XC8M8632_MAIN.C	R_UART_TX_BUF = 0x11;
mov	a, @0x11            		; 	MOV	A,@0x11                        	000026 c011		
mov	0x6, a              		; 	MOV	_R_UART_TX_BUF,A               	000027 0206		
;	.line	103; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\11_XC8M8632_CAP捕获\2-CMPOUT门控-RFC\XC8M8632_MAIN.C	File_UART_TX();
call	0x3c               		; 	CALL	_File_UART_TX                 	000028 803c		
;	.line	104; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\11_XC8M8632_CAP捕获\2-CMPOUT门控-RFC\XC8M8632_MAIN.C	R_UART_TX_BUF = reg_CMP_H;//捕获高8位
mov	a, 0x3              		; 	MOV	A,_reg_CMP_H                   	000029 2003		
mov	0x6, a              		; 	MOV	_R_UART_TX_BUF,A               	00002a 0206		
;	.line	105; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\11_XC8M8632_CAP捕获\2-CMPOUT门控-RFC\XC8M8632_MAIN.C	File_UART_TX();
call	0x3c               		; 	CALL	_File_UART_TX                 	00002b 803c		
;	.line	106; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\11_XC8M8632_CAP捕获\2-CMPOUT门控-RFC\XC8M8632_MAIN.C	R_UART_TX_BUF = reg_CMP_L;//捕获低8位
mov	a, 0x2              		; 	MOV	A,_reg_CMP_L                   	00002c 2002		
mov	0x6, a              		; 	MOV	_R_UART_TX_BUF,A               	00002d 0206		
;	.line	107; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\11_XC8M8632_CAP捕获\2-CMPOUT门控-RFC\XC8M8632_MAIN.C	File_UART_TX();
call	0x3c               		; 	CALL	_File_UART_TX                 	00002e 803c		
;	.line	108; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\11_XC8M8632_CAP捕获\2-CMPOUT门控-RFC\XC8M8632_MAIN.C	R_UART_TX_BUF = 0xaa;
mov	a, @0xaa            		; 	MOV	A,@0xaa                        	00002f c0aa		
mov	0x6, a              		; 	MOV	_R_UART_TX_BUF,A               	000030 0206		
;	.line	109; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\11_XC8M8632_CAP捕获\2-CMPOUT门控-RFC\XC8M8632_MAIN.C	File_UART_TX();
call	0x3c               		; 	CALL	_File_UART_TX                 	000031 803c		
;	.line	111; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\11_XC8M8632_CAP捕获\2-CMPOUT门控-RFC\XC8M8632_MAIN.C	file_discharge();	//放电
call	0x6c               		; 	CALL	_file_discharge               	000032 806c		
;	.line	113; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\11_XC8M8632_CAP捕获\2-CMPOUT门控-RFC\XC8M8632_MAIN.C	TC0C = 0;
clr	0x185               		; 	CLR	_TC0C                          	000033 0785		
;	.line	114; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\11_XC8M8632_CAP捕获\2-CMPOUT门控-RFC\XC8M8632_MAIN.C	TC0PTEN = 0;		//关分频清除计数
btc	0x184, 0x3          		; 	BTC	_TC0CONbits,3                  	000034 4784		
;	.line	115; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\11_XC8M8632_CAP捕获\2-CMPOUT门控-RFC\XC8M8632_MAIN.C	TC0PTEN = 1;
bts	0x184, 0x3          		; 	BTS	_TC0CONbits,3                  	000035 5784		
;	.line	117; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\11_XC8M8632_CAP捕获\2-CMPOUT门控-RFC\XC8M8632_MAIN.C	EXINTCON = 0x02;	//放电完成后打开
mov	a, @0x2             		; 	MOV	A,@0x02                        	000036 c002		
mov	0x1ae, a            		; 	MOV	_EXINTCON,A                    	000037 03ae		
;	.line	118; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\11_XC8M8632_CAP捕获\2-CMPOUT门控-RFC\XC8M8632_MAIN.C	INTE0 = 0x20;	
mov	a, @0x20            		; 	MOV	A,@0x20                        	000038 c020		
mov	0x1d6, a            		; 	MOV	_INTE0,A                       	000039 03d6		
jmp	0x21                		; 	JMP	_00130_DS_                     	00003a a021		
;	.line	121; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\11_XC8M8632_CAP捕获\2-CMPOUT门控-RFC\XC8M8632_MAIN.C	}
ret                     		; 	RET	                               	00003b 0082		
;	.line	63; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\11_XC8M8632_CAP捕获\2-CMPOUT门控-RFC\XC8M8632_MAIN.C	DI();
di                      		; 	di	                                	000057 0081		
;	.line	64; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\11_XC8M8632_CAP捕获\2-CMPOUT门控-RFC\XC8M8632_MAIN.C	WDTCON = 0;				//close WDT
clr	0x1af               		; 	CLR	_WDTCON                        	000058 07af		
;	.line	65; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\11_XC8M8632_CAP捕获\2-CMPOUT门控-RFC\XC8M8632_MAIN.C	TC0CON = 0x00;			//bit5=0,P62为输出口
clr	0x184               		; 	CLR	_TC0CON                        	000059 0784		
;	.line	67; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\11_XC8M8632_CAP捕获\2-CMPOUT门控-RFC\XC8M8632_MAIN.C	PORT5 = 0x00;			//P5口输出低
clr	0x18a               		; 	CLR	_PORT5                         	00005a 078a		
;	.line	68; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\11_XC8M8632_CAP捕获\2-CMPOUT门控-RFC\XC8M8632_MAIN.C	PORT6 = 0x00;			//P6
clr	0x18b               		; 	CLR	_PORT6                         	00005b 078b		
;	.line	70; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\11_XC8M8632_CAP捕获\2-CMPOUT门控-RFC\XC8M8632_MAIN.C	P5CON = 0x00;			//P5口设为输出 0:out 1:in  
clr	0x18d               		; 	CLR	_P5CON                         	00005c 078d		
;	.line	71; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\11_XC8M8632_CAP捕获\2-CMPOUT门控-RFC\XC8M8632_MAIN.C	P6CON = 0x00;			//P6 
clr	0x18e               		; 	CLR	_P6CON                         	00005d 078e		
;	.line	73; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\11_XC8M8632_CAP捕获\2-CMPOUT门控-RFC\XC8M8632_MAIN.C	P5PH = 0xff;			//P5上拉 0:enadle 
mov	a, @0xff            		; 	MOV	A,@0xff                        	00005e c0ff		
mov	0x190, a            		; 	MOV	_P5PH,A                        	00005f 0390		
;	.line	74; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\11_XC8M8632_CAP捕获\2-CMPOUT门控-RFC\XC8M8632_MAIN.C	P6PH = 0xff;			//P6
mov	a, @0xff            		; 	MOV	A,@0xff                        	000060 c0ff		
mov	0x191, a            		; 	MOV	_P6PH,A                        	000061 0391		
;	.line	76; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\11_XC8M8632_CAP捕获\2-CMPOUT门控-RFC\XC8M8632_MAIN.C	P5PD = 0xff;			//P5下拉 0:enadle
mov	a, @0xff            		; 	MOV	A,@0xff                        	000062 c0ff		
mov	0x193, a            		; 	MOV	_P5PD,A                        	000063 0393		
;	.line	77; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\11_XC8M8632_CAP捕获\2-CMPOUT门控-RFC\XC8M8632_MAIN.C	P6PD = 0xff;			//P6
mov	a, @0xff            		; 	MOV	A,@0xff                        	000064 c0ff		
mov	0x194, a            		; 	MOV	_P6PD,A                        	000065 0394		
;	.line	79; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\11_XC8M8632_CAP捕获\2-CMPOUT门控-RFC\XC8M8632_MAIN.C	INTE1 = 0x00;			//bit0:TC0中断
clr	0x1d7               		; 	CLR	_INTE1                         	000066 07d7		
;	.line	80; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\11_XC8M8632_CAP捕获\2-CMPOUT门控-RFC\XC8M8632_MAIN.C	INTE0 = 0x20;			//bit5:CMP
mov	a, @0x20            		; 	MOV	A,@0x20                        	000067 c020		
mov	0x1d6, a            		; 	MOV	_INTE0,A                       	000068 03d6		
;	.line	81; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\11_XC8M8632_CAP捕获\2-CMPOUT门控-RFC\XC8M8632_MAIN.C	INTF1 = 0;
clr	0x1db               		; 	CLR	_INTF1                         	000069 07db		
;	.line	82; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\11_XC8M8632_CAP捕获\2-CMPOUT门控-RFC\XC8M8632_MAIN.C	INTF0 = 0;
clr	0x1da               		; 	CLR	_INTF0                         	00006a 07da		
;	.line	83; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\11_XC8M8632_CAP捕获\2-CMPOUT门控-RFC\XC8M8632_MAIN.C	}
ret                     		; 	RET	                               	00006b 0082		
;	.line	54; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\11_XC8M8632_CAP捕获\2-CMPOUT门控-RFC\XC8M8632_MAIN.C	for(RSR = 0x00;RSR < 0xAF;RSR++)	//清零 BANK0 RAM 
clr	0x180               		; 	CLR	_RSR                           	000092 0780		
mov	a, @0xaf            		; 	MOV	A,@0xaf                        	000093 c0af		
sub	a, 0x180            		; 	SUB	A,_RSR                         	000094 0980		
jbtc	0x183, 0           		; 	JBTC	STATUS,0                      	000095 6183		
jmp	0x9a                		; 	JMP	_00116_DS_                     	000096 a09a		
;	.line	55; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\11_XC8M8632_CAP捕获\2-CMPOUT门控-RFC\XC8M8632_MAIN.C	{IAR = 0;}
clr	0x1ff               		; 	CLR	_IAR                           	000097 07ff		
;	.line	54; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\11_XC8M8632_CAP捕获\2-CMPOUT门控-RFC\XC8M8632_MAIN.C	for(RSR = 0x00;RSR < 0xAF;RSR++)	//清零 BANK0 RAM 
inc	0x180               		; 	INC	_RSR                           	000098 2b80		
jmp	0x93                		; 	JMP	_00118_DS_                     	000099 a093		
;	.line	56; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\11_XC8M8632_CAP捕获\2-CMPOUT门控-RFC\XC8M8632_MAIN.C	IAR = 0;
clr	0x1ff               		; 	CLR	_IAR                           	00009a 07ff		
;	.line	57; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\11_XC8M8632_CAP捕获\2-CMPOUT门控-RFC\XC8M8632_MAIN.C	}
ret                     		; 	RET	                               	00009b 0082		
;	.line	45; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\11_XC8M8632_CAP捕获\2-CMPOUT门控-RFC\FILE_CAP.C	P5CON = 0x00;	
clr	0x18d               		; 	CLR	_P5CON                         	00006c 078d		
;	.line	46; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\11_XC8M8632_CAP捕获\2-CMPOUT门控-RFC\FILE_CAP.C	PORT6_5 = 1;
bts	0x18b, 0x5          		; 	BTS	_PORT6bits,5                   	00006d 5b8b		
;	.line	47; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\11_XC8M8632_CAP捕获\2-CMPOUT门控-RFC\FILE_CAP.C	PORT5_1 = 0;
btc	0x18a, 0x1          		; 	BTC	_PORT5bits,1                   	00006e 438a		
;	.line	48; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\11_XC8M8632_CAP捕获\2-CMPOUT门控-RFC\FILE_CAP.C	delay();
call	0x1                		; 	CALL	_delay                        	00006f 8001		
;	.line	49; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\11_XC8M8632_CAP捕获\2-CMPOUT门控-RFC\FILE_CAP.C	delay();
call	0x1                		; 	CALL	_delay                        	000070 8001		
;	.line	50; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\11_XC8M8632_CAP捕获\2-CMPOUT门控-RFC\FILE_CAP.C	delay();
call	0x1                		; 	CALL	_delay                        	000071 8001		
;	.line	51; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\11_XC8M8632_CAP捕获\2-CMPOUT门控-RFC\FILE_CAP.C	delay();
call	0x1                		; 	CALL	_delay                        	000072 8001		
;	.line	52; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\11_XC8M8632_CAP捕获\2-CMPOUT门控-RFC\FILE_CAP.C	delay();
call	0x1                		; 	CALL	_delay                        	000073 8001		
;	.line	53; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\11_XC8M8632_CAP捕获\2-CMPOUT门控-RFC\FILE_CAP.C	delay();
call	0x1                		; 	CALL	_delay                        	000074 8001		
;	.line	54; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\11_XC8M8632_CAP捕获\2-CMPOUT门控-RFC\FILE_CAP.C	delay();
call	0x1                		; 	CALL	_delay                        	000075 8001		
;	.line	55; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\11_XC8M8632_CAP捕获\2-CMPOUT门控-RFC\FILE_CAP.C	delay();
call	0x1                		; 	CALL	_delay                        	000076 8001		
;	.line	56; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\11_XC8M8632_CAP捕获\2-CMPOUT门控-RFC\FILE_CAP.C	delay();
call	0x1                		; 	CALL	_delay                        	000077 8001		
;	.line	57; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\11_XC8M8632_CAP捕获\2-CMPOUT门控-RFC\FILE_CAP.C	delay();
call	0x1                		; 	CALL	_delay                        	000078 8001		
;	.line	58; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\11_XC8M8632_CAP捕获\2-CMPOUT门控-RFC\FILE_CAP.C	delay();
call	0x1                		; 	CALL	_delay                        	000079 8001		
;	.line	59; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\11_XC8M8632_CAP捕获\2-CMPOUT门控-RFC\FILE_CAP.C	delay();
call	0x1                		; 	CALL	_delay                        	00007a 8001		
;	.line	60; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\11_XC8M8632_CAP捕获\2-CMPOUT门控-RFC\FILE_CAP.C	P5CON = 0x02;		//P51输入	
mov	a, @0x2             		; 	MOV	A,@0x02                        	00007b c002		
mov	0x18d, a            		; 	MOV	_P5CON,A                       	00007c 038d		
;	.line	61; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\11_XC8M8632_CAP捕获\2-CMPOUT门控-RFC\FILE_CAP.C	TC0C = 0X00;
clr	0x185               		; 	CLR	_TC0C                          	00007d 0785		
;	.line	62; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\11_XC8M8632_CAP捕获\2-CMPOUT门控-RFC\FILE_CAP.C	TC0PTEN = 0;		//关分频清除计数
btc	0x184, 0x3          		; 	BTC	_TC0CONbits,3                  	00007e 4784		
;	.line	63; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\11_XC8M8632_CAP捕获\2-CMPOUT门控-RFC\FILE_CAP.C	TC0PTEN = 1;
bts	0x184, 0x3          		; 	BTS	_TC0CONbits,3                  	00007f 5784		
;	.line	64; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\11_XC8M8632_CAP捕获\2-CMPOUT门控-RFC\FILE_CAP.C	}
ret                     		; 	RET	                               	000080 0082		
;	.line	18; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\11_XC8M8632_CAP捕获\2-CMPOUT门控-RFC\FILE_CAP.C	TC0C = 0;
clr	0x185               		; 	CLR	_TC0C                          	000081 0785		
;	.line	19; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\11_XC8M8632_CAP捕获\2-CMPOUT门控-RFC\FILE_CAP.C	TC0CON = 0x8f;		//bit5=0,P62为输出口
mov	a, @0x8f            		; 	MOV	A,@0x8f                        	000082 c08f		
mov	0x184, a            		; 	MOV	_TC0CON,A                      	000083 0384		
;	.line	24; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\11_XC8M8632_CAP捕获\2-CMPOUT门控-RFC\FILE_CAP.C	PORT5 = 0x00;
clr	0x18a               		; 	CLR	_PORT5                         	000084 078a		
;	.line	25; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\11_XC8M8632_CAP捕获\2-CMPOUT门控-RFC\FILE_CAP.C	P5CON = 0x02;		//in
mov	a, @0x2             		; 	MOV	A,@0x02                        	000085 c002		
mov	0x18d, a            		; 	MOV	_P5CON,A                       	000086 038d		
;	.line	26; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\11_XC8M8632_CAP捕获\2-CMPOUT门控-RFC\FILE_CAP.C	P5AE = 0x02;		//模拟口	
mov	a, @0x2             		; 	MOV	A,@0x02                        	000087 c002		
mov	0x1a0, a            		; 	MOV	_P5AE,A                        	000088 03a0		
;	.line	27; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\11_XC8M8632_CAP捕获\2-CMPOUT门控-RFC\FILE_CAP.C	ADCON1 = 0x02;		//bit<2:0>:000-VDD,001-2V,010-3V,011-4V,111-P62输入
mov	a, @0x2             		; 	MOV	A,@0x02                        	000089 c002		
mov	0x1a7, a            		; 	MOV	_ADCON1,A                      	00008a 03a7		
;	.line	28; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\11_XC8M8632_CAP捕获\2-CMPOUT门控-RFC\FILE_CAP.C	CMPCON0 = 0x80;		//CMP使能与分压设置
mov	a, @0x80            		; 	MOV	A,@0x80                        	00008b c080		
mov	0x1c8, a            		; 	MOV	_CMPCON0,A                     	00008c 03c8		
;	.line	29; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\11_XC8M8632_CAP捕获\2-CMPOUT门控-RFC\FILE_CAP.C	CMPCON1 = 0x8f;		//67输出 不取反
mov	a, @0x8f            		; 	MOV	A,@0x8f                        	00008d c08f		
mov	0x1c9, a            		; 	MOV	_CMPCON1,A                     	00008e 03c9		
;	.line	33; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\11_XC8M8632_CAP捕获\2-CMPOUT门控-RFC\FILE_CAP.C	EXINTCON = 0x02;	//bit<7:6>:EXINT1模式 00:禁止 01:上升沿 10:下降沿 11:电平触发
mov	a, @0x2             		; 	MOV	A,@0x02                        	00008f c002		
mov	0x1ae, a            		; 	MOV	_EXINTCON,A                    	000090 03ae		
;	.line	39; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\11_XC8M8632_CAP捕获\2-CMPOUT门控-RFC\FILE_CAP.C	}
ret                     		; 	RET	                               	000091 0082		
;	.line	73; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\11_XC8M8632_CAP捕获\2-CMPOUT门控-RFC\FILE_UART.C	__endasm;
mov	a, @0x1d            		; 	mov	a,@29                          	000001 c01d		
mov	0x8, a              		; 	mov	_R_UART_TX_DELAY,a             	000002 0208		
jmp	0x4                 		; 	jmp	Delay_26us_1                   	000003 a004		
dj	0x8                  		; 	dj	_R_UART_TX_DELAY                	000004 2e08		
jmp	0x4                 		; 	jmp	Delay_26us_1                   	000005 a004		
ret                     		; 	ret                                	000006 0082		
;	.line	74; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\11_XC8M8632_CAP捕获\2-CMPOUT门控-RFC\FILE_UART.C	}
ret                     		; 	RET	                               	000007 0082		
;	.line	55; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\11_XC8M8632_CAP捕获\2-CMPOUT门控-RFC\FILE_UART.C	__endasm;
nop                     		; 	nop                                	00003c 0000		
btc	0x18e, 0x6          		; 	btc	P6CON,6                        	00003d 4d8e		
mov	0x6, a              		; 	mov	_R_UART_TX_BUF,a               	00003e 0206		
mov	a, @0x8             		; 	mov	a,@8                           	00003f c008		
mov	0x7, a              		; 	mov	_R_UART_TX_CNT,a               	000040 0207		
btc	0x18b, 0x6          		; 	btc	PORT6,6                        	000041 4d8b		
nop                     		; 	nop                                	000042 0000		
jmp	0x44                		; 	jmp	$+1                            	000043 a044		
jmp	0x45                		; 	jmp	$+1                            	000044 a045		
call	0x1                		; 	call	File_Delay_26us               	000045 8001		
rcr	0x6                 		; 	rcr	_R_UART_TX_BUF                 	000046 3206		
jbts	0x183, 0           		; 	jbts	STATUS,0                      	000047 7183		
jmp	0x4c                		; 	jmp	Send_0                         	000048 a04c		
nop                     		; 	nop                                	000049 0000		
bts	0x18b, 0x6          		; 	bts	PORT6,6                        	00004a 5d8b		
jmp	0x4e                		; 	jmp	Send_Dly                       	00004b a04e		
btc	0x18b, 0x6          		; 	btc	PORT6,6                        	00004c 4d8b		
jmp	0x4e                		; 	jmp	Send_Dly                       	00004d a04e		
call	0x1                		; 	call	File_Delay_26us               	00004e 8001		
dj	0x7                  		; 	dj	_R_UART_TX_CNT                  	00004f 2e07		
jmp	0x46                		; 	jmp	Uart_TxData                    	000050 a046		
bts	0x18b, 0x6          		; 	bts	PORT6,6                        	000051 5d8b		
call	0x1                		; 	call	File_Delay_26us               	000052 8001		
call	0x1                		; 	call	File_Delay_26us               	000053 8001		
nop                     		; 	nop                                	000054 0000		
ret                     		; 	ret                                	000055 0082		
;	.line	56; F:\3、程序包\2、DEMO编写\GPIO+AD\XC8M8632_DEMO\XC8M8632_DEMO_C\11_XC8M8632_CAP捕获\2-CMPOUT门控-RFC\FILE_UART.C	}
ret                     		; 	RET	                               	000056 0082		
