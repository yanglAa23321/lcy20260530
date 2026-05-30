;	.line	302; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	r_add = 0x20;
mov	a, @0x20            		; 	MOV	A,@0x20                        	0000e0 c020		
mov	0xd, a              		; 	MOV	_r_add,A                       	0000e1 020d		
;	.line	303; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	file_i2c_readByte();
call	0xf0               		; 	CALL	_file_i2c_readByte            	0000e2 80f0		
;	.line	304; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	reg_temp1=data24;
mov	a, 0xf              		; 	MOV	A,_data24                      	0000e3 200f		
mov	0x11, a             		; 	MOV	_reg_temp1,A                   	0000e4 0211		
;	.line	305; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	r_add = 0x21;
mov	a, @0x21            		; 	MOV	A,@0x21                        	0000e5 c021		
mov	0xd, a              		; 	MOV	_r_add,A                       	0000e6 020d		
;	.line	306; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	file_i2c_readByte();
call	0xf0               		; 	CALL	_file_i2c_readByte            	0000e7 80f0		
;	.line	307; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	reg_temp2=data24;
mov	a, 0xf              		; 	MOV	A,_data24                      	0000e8 200f		
mov	0x12, a             		; 	MOV	_reg_temp2,A                   	0000e9 0212		
;	.line	308; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	r_add = 0x22;
mov	a, @0x22            		; 	MOV	A,@0x22                        	0000ea c022		
mov	0xd, a              		; 	MOV	_r_add,A                       	0000eb 020d		
;	.line	309; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	file_i2c_readByte();
call	0xf0               		; 	CALL	_file_i2c_readByte            	0000ec 80f0		
;	.line	310; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	reg_temp3=data24;
mov	a, 0xf              		; 	MOV	A,_data24                      	0000ed 200f		
mov	0x13, a             		; 	MOV	_reg_temp3,A                   	0000ee 0213		
;	.line	311; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	}
ret                     		; 	RET	                               	0000ef 0082		
;	.line	279; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	r_add = 0x20;
mov	a, @0x20            		; 	MOV	A,@0x20                        	0000a4 c020		
mov	0xd, a              		; 	MOV	_r_add,A                       	0000a5 020d		
;	.line	280; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	w24_data=0xab;
mov	a, @0xab            		; 	MOV	A,@0xab                        	0000a6 c0ab		
mov	0xe, a              		; 	MOV	_w24_data,A                    	0000a7 020e		
;	.line	281; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	file_i2c_writeByte();
call	0x11d              		; 	CALL	_file_i2c_writeByte           	0000a8 811d		
;	.line	282; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	delayMs(10);
mov	a, @0xa             		; 	MOV	A,@0x0a                        	0000a9 c00a		
call	0xcf               		; 	CALL	_delayMs                      	0000aa 80cf		
;	.line	284; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	r_add = 0x21;
mov	a, @0x21            		; 	MOV	A,@0x21                        	0000ab c021		
mov	0xd, a              		; 	MOV	_r_add,A                       	0000ac 020d		
;	.line	285; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	w24_data=0xcd;
mov	a, @0xcd            		; 	MOV	A,@0xcd                        	0000ad c0cd		
mov	0xe, a              		; 	MOV	_w24_data,A                    	0000ae 020e		
;	.line	286; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	file_i2c_writeByte();
call	0x11d              		; 	CALL	_file_i2c_writeByte           	0000af 811d		
;	.line	287; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	delayMs(10);
mov	a, @0xa             		; 	MOV	A,@0x0a                        	0000b0 c00a		
call	0xcf               		; 	CALL	_delayMs                      	0000b1 80cf		
;	.line	289; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	r_add = 0x22; 
mov	a, @0x22            		; 	MOV	A,@0x22                        	0000b2 c022		
mov	0xd, a              		; 	MOV	_r_add,A                       	0000b3 020d		
;	.line	290; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	w24_data=0xef;
mov	a, @0xef            		; 	MOV	A,@0xef                        	0000b4 c0ef		
mov	0xe, a              		; 	MOV	_w24_data,A                    	0000b5 020e		
;	.line	291; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	file_i2c_writeByte();
call	0x11d              		; 	CALL	_file_i2c_writeByte           	0000b6 811d		
;	.line	292; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	delayMs(10);
mov	a, @0xa             		; 	MOV	A,@0x0a                        	0000b7 c00a		
call	0xcf               		; 	CALL	_delayMs                      	0000b8 80cf		
;	.line	293; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	}
ret                     		; 	RET	                               	0000b9 0082		
;	.line	259; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	i2c_start();					//启动IIC总线
call	0x110              		; 	CALL	_i2c_start                    	0000f0 8110		
;	.line	260; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	file_i2c_write8bit(0xa0);		//向SDA线上发送一个数据字节
mov	a, @0xa0            		; 	MOV	A,@0xa0                        	0000f1 c0a0		
call	0x4b               		; 	CALL	_file_i2c_write8bit           	0000f2 804b		
;	.line	261; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	i2c_Wait_ack();
call	0xba               		; 	CALL	_i2c_Wait_ack                 	0000f3 80ba		
;	.line	262; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	file_i2c_write8bit(r_add);		//地址
mov	a, 0xd              		; 	MOV	A,_r_add                       	0000f4 200d		
call	0x4b               		; 	CALL	_file_i2c_write8bit           	0000f5 804b		
;	.line	263; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	i2c_Wait_ack();
call	0xba               		; 	CALL	_i2c_Wait_ack                 	0000f6 80ba		
;	.line	264; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	i2c_start();
call	0x110              		; 	CALL	_i2c_start                    	0000f7 8110		
;	.line	265; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	file_i2c_write8bit(0xa1);		//读24C02
mov	a, @0xa1            		; 	MOV	A,@0xa1                        	0000f8 c0a1		
call	0x4b               		; 	CALL	_file_i2c_write8bit           	0000f9 804b		
;	.line	266; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	i2c_Wait_ack();
call	0xba               		; 	CALL	_i2c_Wait_ack                 	0000fa 80ba		
;	.line	267; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	data24=file_i2c_read8bit(0);	//在仿真环境中执行到下一步观察temp_1的值,从SDA线上读取一个数据字节
mov	a, @0               		; 	MOV	A,@0x00                        	0000fb c000		
call	0x6c               		; 	CALL	_file_i2c_read8bit            	0000fc 806c		
mov	0xf, a              		; 	MOV	_data24,A                      	0000fd 020f		
;	.line	269; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	i2c_stop(); 
call	0x129              		; 	CALL	_i2c_stop                     	0000fe 8129		
;	.line	270; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	}
ret                     		; 	RET	                               	0000ff 0082		
;	.line	240; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	i2c_start();
call	0x110              		; 	CALL	_i2c_start                    	00011d 8110		
;	.line	241; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	file_i2c_write8bit(0xa0);		//写24C02 
mov	a, @0xa0            		; 	MOV	A,@0xa0                        	00011e c0a0		
call	0x4b               		; 	CALL	_file_i2c_write8bit           	00011f 804b		
;	.line	242; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	i2c_Wait_ack();
call	0xba               		; 	CALL	_i2c_Wait_ack                 	000120 80ba		
;	.line	243; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	file_i2c_write8bit(r_add);		//地址 
mov	a, 0xd              		; 	MOV	A,_r_add                       	000121 200d		
call	0x4b               		; 	CALL	_file_i2c_write8bit           	000122 804b		
;	.line	244; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	i2c_Wait_ack();
call	0xba               		; 	CALL	_i2c_Wait_ack                 	000123 80ba		
;	.line	245; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	file_i2c_write8bit(w24_data);	//写数据
mov	a, 0xe              		; 	MOV	A,_w24_data                    	000124 200e		
call	0x4b               		; 	CALL	_file_i2c_write8bit           	000125 804b		
;	.line	246; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	i2c_Wait_ack();
call	0xba               		; 	CALL	_i2c_Wait_ack                 	000126 80ba		
;	.line	247; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	i2c_stop(); 
call	0x129              		; 	CALL	_i2c_stop                     	000127 8129		
;	.line	248; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	}
ret                     		; 	RET	                               	000128 0082		
;	.line	207; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	uchar file_i2c_read8bit(unsigned char ack)//从SDA线上读取一个数据字节
mov	0x7, a              		; 	MOV	r0x1009,A                      	00006c 0207		
;	.line	209; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	setSdaIn;			//sda设为输入 
mov	a, @0x10            		; 	MOV	A,@0x10                        	00006d c010		
mov	0x18e, a            		; 	MOV	_P6CON,A                       	00006e 038e		
;	.line	211; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	i2c_dataTemp=0x00;
clr	0xb                 		; 	CLR	_i2c_dataTemp                  	00006f 060b		
;	.line	212; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	for(i2c_cnt=0;i2c_cnt<8;i2c_cnt++)
clr	0xc                 		; 	CLR	_i2c_cnt                       	000070 060c		
;	.line	214; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	I2C_SCL=0;
btc	0x18b, 0x6          		; 	BTC	_PORT6bits,6                   	000071 4d8b		
;	.line	215; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	file_delayUs(); 
call	0x135              		; 	CALL	_file_delayUs                 	000072 8135		
;	.line	216; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	I2C_SCL=1;
bts	0x18b, 0x6          		; 	BTS	_PORT6bits,6                   	000073 5d8b		
;	.line	217; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	file_delayUs(); 
call	0x135              		; 	CALL	_file_delayUs                 	000074 8135		
;	.line	219; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	i2c_dataTemp<<=1;
btc	0x183, 0            		; 	BTC	STATUS,0                       	000075 4183		
lcr	0xb                 		; 	LCR	_i2c_dataTemp                  	000076 360b		
;	.line	220; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	if(I2C_SDA)  i2c_dataTemp++;
jbts	0x18b, 0x4         		; 	JBTS	_PORT6bits,4                  	000077 798b		
jmp	0x7a                		; 	JMP	_00166_DS_                     	000078 a07a		
inc	0xb                 		; 	INC	_i2c_dataTemp                  	000079 2a0b		
;	.line	221; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	file_delayUs();
call	0x135              		; 	CALL	_file_delayUs                 	00007a 8135		
;	.line	212; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	for(i2c_cnt=0;i2c_cnt<8;i2c_cnt++)
inc	0xc                 		; 	INC	_i2c_cnt                       	00007b 2a0c		
mov	a, @0x8             		; 	MOV	A,@0x08                        	00007c c008		
sub	a, 0xc              		; 	SUB	A,_i2c_cnt                     	00007d 080c		
jbts	0x183, 0           		; 	JBTS	STATUS,0                      	00007e 7183		
jmp	0x71                		; 	JMP	_00171_DS_                     	00007f a071		
;	.line	223; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	if (!ack)
mov	a, @0               		; 	MOV	A,@0x00                        	000080 c000		
or	a, 0x7               		; 	OR	A,r0x1009                       	000081 1007		
jbts	0x183, 0x2         		; 	JBTS	STATUS,2                      	000082 7583		
jmp	0x86                		; 	JMP	_00169_DS_                     	000083 a086		
;	.line	224; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	mnack();	//发送nACK
call	0x155              		; 	CALL	_mnack                        	000084 8155		
jmp	0x87                		; 	JMP	_00170_DS_                     	000085 a087		
;	.line	226; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	i2c_ack(); //发送ACK 
call	0x15e              		; 	CALL	_i2c_ack                      	000086 815e		
;	.line	227; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	return i2c_dataTemp;
mov	a, 0xb              		; 	MOV	A,_i2c_dataTemp                	000087 200b		
;	.line	228; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	}
ret                     		; 	RET	                               	000088 0082		
;	.line	174; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	void file_i2c_write8bit(uchar date_w24)	//向SDA线上发送一个数据字节
mov	0x7, a              		; 	MOV	r0x1009,A                      	00004b 0207		
;	.line	176; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	setSdaOut;		//;sda设为输出 
mov	a, @0xef            		; 	MOV	A,@0xef                        	00004c c0ef		
mov	0x18e, a            		; 	MOV	_P6CON,A                       	00004d 038e		
;	.line	177; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	setSclOut;		//;scl设为输出 
mov	a, @0xaf            		; 	MOV	A,@0xaf                        	00004e c0af		
mov	0x18e, a            		; 	MOV	_P6CON,A                       	00004f 038e		
;	.line	178; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	I2C_SCL=0;
btc	0x18b, 0x6          		; 	BTC	_PORT6bits,6                   	000050 4d8b		
;	.line	180; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	for(i2c_cnt=0;i2c_cnt<8;i2c_cnt++)
clr	0xc                 		; 	CLR	_i2c_cnt                       	000051 060c		
;	.line	182; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	if((date_w24&0x80)>>7)
mov	a, @0x80            		; 	MOV	A,@0x80                        	000052 c080		
and	a, 0x7              		; 	AND	A,r0x1009                      	000053 1407		
mov	0x8, a              		; 	MOV	r0x100A,A                      	000054 0208		
lca	0x8                 		; 	LCA	r0x100A                        	000055 3408		
clr	0x9                 		; 	CLR	r0x100B                        	000056 0609		
lcr	0x9                 		; 	LCR	r0x100B                        	000057 3609		
mov	a, @0               		; 	MOV	A,@0x00                        	000058 c000		
or	a, 0x9               		; 	OR	A,r0x100B                       	000059 1009		
jbtc	0x183, 0x2         		; 	JBTC	STATUS,2                      	00005a 6583		
jmp	0x5e                		; 	JMP	_00157_DS_                     	00005b a05e		
;	.line	184; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	I2C_SDA=1; 
bts	0x18b, 0x4          		; 	BTS	_PORT6bits,4                   	00005c 598b		
jmp	0x5f                		; 	JMP	_00158_DS_                     	00005d a05f		
;	.line	188; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	I2C_SDA=0; 
btc	0x18b, 0x4          		; 	BTC	_PORT6bits,4                   	00005e 498b		
;	.line	190; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	date_w24<<=1; 	  
btc	0x183, 0            		; 	BTC	STATUS,0                       	00005f 4183		
lcr	0x7                 		; 	LCR	r0x1009                        	000060 3607		
;	.line	191; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	file_delayUs();   //对TEA5767这三个延时都是必须的
call	0x135              		; 	CALL	_file_delayUs                 	000061 8135		
;	.line	192; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	I2C_SCL=1;
bts	0x18b, 0x6          		; 	BTS	_PORT6bits,6                   	000062 5d8b		
;	.line	193; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	file_delayUs();
call	0x135              		; 	CALL	_file_delayUs                 	000063 8135		
;	.line	194; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	I2C_SCL=0;	
btc	0x18b, 0x6          		; 	BTC	_PORT6bits,6                   	000064 4d8b		
;	.line	195; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	file_delayUs();
call	0x135              		; 	CALL	_file_delayUs                 	000065 8135		
;	.line	180; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	for(i2c_cnt=0;i2c_cnt<8;i2c_cnt++)
inc	0xc                 		; 	INC	_i2c_cnt                       	000066 2a0c		
mov	a, @0x8             		; 	MOV	A,@0x08                        	000067 c008		
sub	a, 0xc              		; 	SUB	A,_i2c_cnt                     	000068 080c		
jbts	0x183, 0           		; 	JBTS	STATUS,0                      	000069 7183		
jmp	0x52                		; 	JMP	_00160_DS_                     	00006a a052		
;	.line	197; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	}
ret                     		; 	RET	                               	00006b 0082		
;	.line	158; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	I2C_SCL = 0;
btc	0x18b, 0x6          		; 	BTC	_PORT6bits,6                   	000155 4d8b		
;	.line	159; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	setSdaOut;
mov	a, @0xef            		; 	MOV	A,@0xef                        	000156 c0ef		
mov	0x18e, a            		; 	MOV	_P6CON,A                       	000157 038e		
;	.line	160; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	I2C_SDA = 1;
bts	0x18b, 0x4          		; 	BTS	_PORT6bits,4                   	000158 598b		
;	.line	161; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	file_delayUs();
call	0x135              		; 	CALL	_file_delayUs                 	000159 8135		
;	.line	162; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	I2C_SCL = 1;
bts	0x18b, 0x6          		; 	BTS	_PORT6bits,6                   	00015a 5d8b		
;	.line	163; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	file_delayUs();
call	0x135              		; 	CALL	_file_delayUs                 	00015b 8135		
;	.line	164; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	I2C_SCL = 0;
btc	0x18b, 0x6          		; 	BTC	_PORT6bits,6                   	00015c 4d8b		
;	.line	165; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	}
ret                     		; 	RET	                               	00015d 0082		
;	.line	140; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	I2C_SCL=0;
btc	0x18b, 0x6          		; 	BTC	_PORT6bits,6                   	00015e 4d8b		
;	.line	141; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	setSdaOut;
mov	a, @0xef            		; 	MOV	A,@0xef                        	00015f c0ef		
mov	0x18e, a            		; 	MOV	_P6CON,A                       	000160 038e		
;	.line	142; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	I2C_SDA=0;
btc	0x18b, 0x4          		; 	BTC	_PORT6bits,4                   	000161 498b		
;	.line	143; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	file_delayUs();
call	0x135              		; 	CALL	_file_delayUs                 	000162 8135		
;	.line	144; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	I2C_SCL=1;
bts	0x18b, 0x6          		; 	BTS	_PORT6bits,6                   	000163 5d8b		
;	.line	145; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	file_delayUs();
call	0x135              		; 	CALL	_file_delayUs                 	000164 8135		
;	.line	146; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	I2C_SCL=0;
btc	0x18b, 0x6          		; 	BTC	_PORT6bits,6                   	000165 4d8b		
;	.line	147; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	}
ret                     		; 	RET	                               	000166 0082		
;	.line	111; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	setSdaIn;		//sda设为输入
mov	a, @0x10            		; 	MOV	A,@0x10                        	0000ba c010		
mov	0x18e, a            		; 	MOV	_P6CON,A                       	0000bb 038e		
;	.line	112; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	I2C_SDA	=1;
bts	0x18b, 0x4          		; 	BTS	_PORT6bits,4                   	0000bc 598b		
;	.line	113; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	file_delayUs(); 
call	0x135              		; 	CALL	_file_delayUs                 	0000bd 8135		
;	.line	114; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	I2C_SCL	=1;
bts	0x18b, 0x6          		; 	BTS	_PORT6bits,6                   	0000be 5d8b		
;	.line	115; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	file_delayUs();
call	0x135              		; 	CALL	_file_delayUs                 	0000bf 8135		
;	.line	117; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	reg_AckCnt=0;
clr	0xa                 		; 	CLR	_reg_AckCnt                    	0000c0 060a		
;	.line	118; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	while(I2C_SDA) 	//为0检测到应答信号，跳出;为1，没应答，死循环
jbts	0x18b, 0x4         		; 	JBTS	_PORT6bits,4                  	0000c1 798b		
jmp	0xcb                		; 	JMP	_00142_DS_                     	0000c2 a0cb		
;	.line	120; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	if(++reg_AckCnt>250)
inc	0xa                 		; 	INC	_reg_AckCnt                    	0000c3 2a0a		
mov	a, @0xfb            		; 	MOV	A,@0xfb                        	0000c4 c0fb		
sub	a, 0xa              		; 	SUB	A,_reg_AckCnt                  	0000c5 080a		
jbts	0x183, 0           		; 	JBTS	STATUS,0                      	0000c6 7183		
jmp	0xc1                		; 	JMP	_00140_DS_                     	0000c7 a0c1		
;	.line	122; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	i2c_stop();
call	0x129              		; 	CALL	_i2c_stop                     	0000c8 8129		
;	.line	123; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	return 1;
mov	a, @0x1             		; 	MOV	A,@0x01                        	0000c9 c001		
jmp	0xce                		; 	JMP	_00143_DS_                     	0000ca a0ce		
;	.line	126; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	I2C_SCL	=0;
btc	0x18b, 0x6          		; 	BTC	_PORT6bits,6                   	0000cb 4d8b		
;	.line	127; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	NOP();
nop                     		; 	nop	                               	0000cc 0000		
;	.line	128; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	return 0;
mov	a, @0               		; 	MOV	A,@0x00                        	0000cd c000		
;	.line	129; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	}
ret                     		; 	RET	                               	0000ce 0082		
;	.line	95; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	setSdaOut;		//;sda设为输出 
mov	a, @0xef            		; 	MOV	A,@0xef                        	000129 c0ef		
mov	0x18e, a            		; 	MOV	_P6CON,A                       	00012a 038e		
;	.line	96; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	setSclOut;		//;scl设为输出 
mov	a, @0xaf            		; 	MOV	A,@0xaf                        	00012b c0af		
mov	0x18e, a            		; 	MOV	_P6CON,A                       	00012c 038e		
;	.line	98; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	I2C_SCL = 0;
btc	0x18b, 0x6          		; 	BTC	_PORT6bits,6                   	00012d 4d8b		
;	.line	99; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	I2C_SDA = 0;	//结束条件的数据信号
btc	0x18b, 0x4          		; 	BTC	_PORT6bits,4                   	00012e 498b		
;	.line	100; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	file_delayUs();
call	0x135              		; 	CALL	_file_delayUs                 	00012f 8135		
;	.line	101; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	I2C_SCL = 1;	//结束条件的时钟信号
bts	0x18b, 0x6          		; 	BTS	_PORT6bits,6                   	000130 5d8b		
;	.line	102; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	file_delayUs();
call	0x135              		; 	CALL	_file_delayUs                 	000131 8135		
;	.line	103; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	I2C_SDA = 1;	//结束信号
bts	0x18b, 0x4          		; 	BTS	_PORT6bits,4                   	000132 598b		
;	.line	104; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	file_delayUs();       
call	0x135              		; 	CALL	_file_delayUs                 	000133 8135		
;	.line	105; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	}
ret                     		; 	RET	                               	000134 0082		
;	.line	73; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	setSdaOut;		//sda设为输出 
mov	a, @0xef            		; 	MOV	A,@0xef                        	000110 c0ef		
mov	0x18e, a            		; 	MOV	_P6CON,A                       	000111 038e		
;	.line	74; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	setSclOut;		//scl设为输出 
mov	a, @0xaf            		; 	MOV	A,@0xaf                        	000112 c0af		
mov	0x18e, a            		; 	MOV	_P6CON,A                       	000113 038e		
;	.line	76; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	I2C_SDA=1;		//起始条件的数据信号
bts	0x18b, 0x4          		; 	BTS	_PORT6bits,4                   	000114 598b		
;	.line	77; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	NOP();
nop                     		; 	nop	                               	000115 0000		
;	.line	78; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	I2C_SCL=1;		//起始条件时钟信号
bts	0x18b, 0x6          		; 	BTS	_PORT6bits,6                   	000116 5d8b		
;	.line	79; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	file_delayUs();
call	0x135              		; 	CALL	_file_delayUs                 	000117 8135		
;	.line	80; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	I2C_SDA=0;		//起始信号
btc	0x18b, 0x4          		; 	BTC	_PORT6bits,4                   	000118 498b		
;	.line	81; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	file_delayUs();
call	0x135              		; 	CALL	_file_delayUs                 	000119 8135		
;	.line	82; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	I2C_SCL=0;		//钳住I2C总线, 准备发送或者接受数据
btc	0x18b, 0x6          		; 	BTC	_PORT6bits,6                   	00011a 4d8b		
;	.line	83; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	file_delayUs();
call	0x135              		; 	CALL	_file_delayUs                 	00011b 8135		
;	.line	84; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	}
ret                     		; 	RET	                               	00011c 0082		
;	.line	51; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	void delayMs(unsigned char Time)
mov	0x4, a              		; 	MOV	r0x100E,A                      	0000cf 0204		
;	.line	54; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	for(a=0;a<Time;a++)
clr	0x5                 		; 	CLR	r0x100F                        	0000d0 0605		
mov	a, 0x4              		; 	MOV	A,r0x100E                      	0000d1 2004		
sub	a, 0x5              		; 	SUB	A,r0x100F                      	0000d2 0805		
jbtc	0x183, 0           		; 	JBTC	STATUS,0                      	0000d3 6183		
jmp	0xdf                		; 	JMP	_00125_DS_                     	0000d4 a0df		
;	.line	56; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	for(b=0;b<5;b++)
clr	0x6                 		; 	CLR	r0x1010                        	0000d5 0606		
;	.line	58; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	delayUs(48); //快1%
mov	a, @0x30            		; 	MOV	A,@0x30                        	0000d6 c030		
call	0x14b              		; 	CALL	_delayUs                      	0000d7 814b		
;	.line	56; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	for(b=0;b<5;b++)
inc	0x6                 		; 	INC	r0x1010                        	0000d8 2a06		
mov	a, @0x5             		; 	MOV	A,@0x05                        	0000d9 c005		
sub	a, 0x6              		; 	SUB	A,r0x1010                      	0000da 0806		
jbts	0x183, 0           		; 	JBTS	STATUS,0                      	0000db 7183		
jmp	0xd6                		; 	JMP	_00120_DS_                     	0000dc a0d6		
;	.line	54; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	for(a=0;a<Time;a++)
inc	0x5                 		; 	INC	r0x100F                        	0000dd 2a05		
jmp	0xd1                		; 	JMP	_00123_DS_                     	0000de a0d1		
;	.line	61; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	}
ret                     		; 	RET	                               	0000df 0082		
;	.line	37; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	void delayUs(unsigned char Time)//delayUs(10)=47us
mov	0x2, a              		; 	MOV	r0x100C,A                      	00014b 0202		
;	.line	40; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	for(a=0;a<Time;a++)
clr	0x3                 		; 	CLR	r0x100D                        	00014c 0603		
mov	a, 0x2              		; 	MOV	A,r0x100C                      	00014d 2002		
sub	a, 0x3              		; 	SUB	A,r0x100D                      	00014e 0803		
jbtc	0x183, 0           		; 	JBTC	STATUS,0                      	00014f 6183		
jmp	0x154               		; 	JMP	_00113_DS_                     	000150 a154		
;	.line	42; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	NOP();
nop                     		; 	nop	                               	000151 0000		
;	.line	40; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	for(a=0;a<Time;a++)
inc	0x3                 		; 	INC	r0x100D                        	000152 2a03		
jmp	0x14d               		; 	JMP	_00111_DS_                     	000153 a14d		
;	.line	44; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	}
ret                     		; 	RET	                               	000154 0082		
;	.line	20; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	NOP();
nop                     		; 	nop	                               	000135 0000		
;	.line	21; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	NOP();
nop                     		; 	nop	                               	000136 0000		
;	.line	22; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	NOP();
nop                     		; 	nop	                               	000137 0000		
;	.line	23; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	NOP();
nop                     		; 	nop	                               	000138 0000		
;	.line	24; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	NOP();
nop                     		; 	nop	                               	000139 0000		
;	.line	25; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	NOP();
nop                     		; 	nop	                               	00013a 0000		
;	.line	26; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	NOP();
nop                     		; 	nop	                               	00013b 0000		
;	.line	27; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	NOP();
nop                     		; 	nop	                               	00013c 0000		
;	.line	28; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	NOP();
nop                     		; 	nop	                               	00013d 0000		
;	.line	29; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	NOP();
nop                     		; 	nop	                               	00013e 0000		
;	.line	30; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\FILE_24C02.C	}
ret                     		; 	RET	                               	00013f 0082		
jmp	0x17                		; 	jmp	_main                          	000000 a017		
;	.line	148; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\XC8E8611_E2.C	file_ClrRam();			//清寄存器
call	0x140              		; 	CALL	_file_ClrRam                  	000017 8140		
;	.line	149; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\XC8E8611_E2.C	file_init();			//初始化
call	0x100              		; 	CALL	_file_init                    	000018 8100		
;	.line	153; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\XC8E8611_E2.C	CWDT();				//清看门狗
cwdt                    		; 	cwdt	                              	000019 0004		
;	.line	154; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\XC8E8611_E2.C	DI();				//24c02读写调用
di                      		; 	di	                                	00001a 0081		
;	.line	155; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\XC8E8611_E2.C	file_read24C02();	//读24c02
call	0xe0               		; 	CALL	_file_read24C02               	00001b 80e0		
;	.line	156; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\XC8E8611_E2.C	NOP();
nop                     		; 	nop	                               	00001c 0000		
;	.line	157; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\XC8E8611_E2.C	NOP();
nop                     		; 	nop	                               	00001d 0000		
;	.line	158; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\XC8E8611_E2.C	NOP();
nop                     		; 	nop	                               	00001e 0000		
;	.line	159; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\XC8E8611_E2.C	file_write24C02();	//写24c02
call	0xa4               		; 	CALL	_file_write24C02              	00001f 80a4		
;	.line	160; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\XC8E8611_E2.C	NOP();
nop                     		; 	nop	                               	000020 0000		
;	.line	161; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\XC8E8611_E2.C	NOP();
nop                     		; 	nop	                               	000021 0000		
;	.line	162; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\XC8E8611_E2.C	NOP();
nop                     		; 	nop	                               	000022 0000		
;	.line	163; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\XC8E8611_E2.C	file_read24C02();	//读24c02
call	0xe0               		; 	CALL	_file_read24C02               	000023 80e0		
;	.line	164; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\XC8E8611_E2.C	NOP();
nop                     		; 	nop	                               	000024 0000		
;	.line	165; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\XC8E8611_E2.C	NOP();
nop                     		; 	nop	                               	000025 0000		
;	.line	166; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\XC8E8611_E2.C	NOP();
nop                     		; 	nop	                               	000026 0000		
;	.line	167; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\XC8E8611_E2.C	PORT6_1 = 1;
bts	0x18b, 0x1          		; 	BTS	_PORT6bits,1                   	000027 538b		
;	.line	169; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\XC8E8611_E2.C	R_UART_TX_BUF = 0x11;
mov	a, @0x11            		; 	MOV	A,@0x11                        	000028 c011		
mov	0x14, a             		; 	MOV	_R_UART_TX_BUF,A               	000029 0214		
;	.line	170; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\XC8E8611_E2.C	File_UART_TX();
call	0x89               		; 	CALL	_File_UART_TX                 	00002a 8089		
;	.line	171; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\XC8E8611_E2.C	R_UART_TX_BUF = reg_temp1;
mov	a, 0x11             		; 	MOV	A,_reg_temp1                   	00002b 2011		
mov	0x14, a             		; 	MOV	_R_UART_TX_BUF,A               	00002c 0214		
;	.line	172; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\XC8E8611_E2.C	File_UART_TX();	
call	0x89               		; 	CALL	_File_UART_TX                 	00002d 8089		
;	.line	173; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\XC8E8611_E2.C	R_UART_TX_BUF = reg_temp2;
mov	a, 0x12             		; 	MOV	A,_reg_temp2                   	00002e 2012		
mov	0x14, a             		; 	MOV	_R_UART_TX_BUF,A               	00002f 0214		
;	.line	174; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\XC8E8611_E2.C	File_UART_TX();	
call	0x89               		; 	CALL	_File_UART_TX                 	000030 8089		
;	.line	175; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\XC8E8611_E2.C	R_UART_TX_BUF = reg_temp3;
mov	a, 0x13             		; 	MOV	A,_reg_temp3                   	000031 2013		
mov	0x14, a             		; 	MOV	_R_UART_TX_BUF,A               	000032 0214		
;	.line	176; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\XC8E8611_E2.C	File_UART_TX();	
call	0x89               		; 	CALL	_File_UART_TX                 	000033 8089		
;	.line	177; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\XC8E8611_E2.C	R_UART_TX_BUF = 0x55;
mov	a, @0x55            		; 	MOV	A,@0x55                        	000034 c055		
mov	0x14, a             		; 	MOV	_R_UART_TX_BUF,A               	000035 0214		
;	.line	178; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\XC8E8611_E2.C	File_UART_TX();	
call	0x89               		; 	CALL	_File_UART_TX                 	000036 8089		
;	.line	180; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\XC8E8611_E2.C	if((reg_temp1 == 0xab)&&(reg_temp2 == 0xcd)&&(reg_temp3 == 0xef))
mov	a, 0x11             		; 	MOV	A,_reg_temp1                   	000037 2011		
xor	a, @0xab            		; 	XOR	A,@0xab                        	000038 d8ab		
jbts	0x183, 0x2         		; 	JBTS	STATUS,2                      	000039 7583		
jmp	0x48                		; 	JMP	_00131_DS_                     	00003a a048		
mov	a, 0x12             		; 	MOV	A,_reg_temp2                   	00003b 2012		
xor	a, @0xcd            		; 	XOR	A,@0xcd                        	00003c d8cd		
jbts	0x183, 0x2         		; 	JBTS	STATUS,2                      	00003d 7583		
jmp	0x48                		; 	JMP	_00131_DS_                     	00003e a048		
mov	a, 0x13             		; 	MOV	A,_reg_temp3                   	00003f 2013		
xor	a, @0xef            		; 	XOR	A,@0xef                        	000040 d8ef		
jbts	0x183, 0x2         		; 	JBTS	STATUS,2                      	000041 7583		
jmp	0x48                		; 	JMP	_00131_DS_                     	000042 a048		
;	.line	182; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\XC8E8611_E2.C	PORT6_0 = 1;	//P60点亮
bts	0x18b, 0            		; 	BTS	_PORT6bits,0                   	000043 518b		
;	.line	183; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\XC8E8611_E2.C	reg_temp1 = 0;
clr	0x11                		; 	CLR	_reg_temp1                     	000044 0611		
;	.line	184; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\XC8E8611_E2.C	reg_temp2 = 0;
clr	0x12                		; 	CLR	_reg_temp2                     	000045 0612		
;	.line	185; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\XC8E8611_E2.C	reg_temp3 = 0;
clr	0x13                		; 	CLR	_reg_temp3                     	000046 0613		
jmp	0x19                		; 	JMP	_00136_DS_                     	000047 a019		
;	.line	187; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\XC8E8611_E2.C	else PORT6_0 = 0;
btc	0x18b, 0            		; 	BTC	_PORT6bits,0                   	000048 418b		
jmp	0x19                		; 	JMP	_00136_DS_                     	000049 a019		
;	.line	189; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\XC8E8611_E2.C	}
ret                     		; 	RET	                               	00004a 0082		
;	.line	140; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\XC8E8611_E2.C	__endasm;
mov	a, @0xc             		; 	mov	a,@12                          	000001 c00c		
mov	0x16, a             		; 	mov	_R_UART_TX_DELAY,a             	000002 0216		
jmp	0x4                 		; 	jmp	Delay_26us_1                   	000003 a004		
dj	0x16                 		; 	dj	_R_UART_TX_DELAY                	000004 2e16		
jmp	0x4                 		; 	jmp	Delay_26us_1                   	000005 a004		
ret                     		; 	ret                                	000006 0082		
;	.line	141; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\XC8E8611_E2.C	}
ret                     		; 	RET	                               	000007 0082		
;	.line	123; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\XC8E8611_E2.C	__endasm;
nop                     		; 	nop                                	000089 0000		
btc	0x18e, 0x5          		; 	btc	P6CON,5                        	00008a 4b8e		
mov	0x14, a             		; 	mov	_R_UART_TX_BUF,a               	00008b 0214		
mov	a, @0x8             		; 	mov	a,@8                           	00008c c008		
mov	0x15, a             		; 	mov	_R_UART_TX_CNT,a               	00008d 0215		
btc	0x18b, 0x5          		; 	btc	PORT6,5                        	00008e 4b8b		
nop                     		; 	nop                                	00008f 0000		
jmp	0x91                		; 	jmp	$+1                            	000090 a091		
jmp	0x92                		; 	jmp	$+1                            	000091 a092		
call	0x1                		; 	call	File_Delay_26us               	000092 8001		
rcr	0x14                		; 	rcr	_R_UART_TX_BUF                 	000093 3214		
jbts	0x183, 0           		; 	jbts	STATUS,0                      	000094 7183		
jmp	0x99                		; 	jmp	Send_0                         	000095 a099		
nop                     		; 	nop                                	000096 0000		
bts	0x18b, 0x5          		; 	bts	PORT6,5                        	000097 5b8b		
jmp	0x9b                		; 	jmp	Send_Dly                       	000098 a09b		
btc	0x18b, 0x5          		; 	btc	PORT6,5                        	000099 4b8b		
jmp	0x9b                		; 	jmp	Send_Dly                       	00009a a09b		
call	0x1                		; 	call	File_Delay_26us               	00009b 8001		
dj	0x15                 		; 	dj	_R_UART_TX_CNT                  	00009c 2e15		
jmp	0x93                		; 	jmp	Uart_TxData                    	00009d a093		
bts	0x18b, 0x5          		; 	bts	PORT6,5                        	00009e 5b8b		
call	0x1                		; 	call	File_Delay_26us               	00009f 8001		
call	0x1                		; 	call	File_Delay_26us               	0000a0 8001		
nop                     		; 	nop                                	0000a1 0000		
ret                     		; 	ret                                	0000a2 0082		
;	.line	124; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\XC8E8611_E2.C	}
ret                     		; 	RET	                               	0000a3 0082		
;	.line	65; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\XC8E8611_E2.C	WDTCON = 0x00;					//bit6:5，P63功能控制位,00:普通IO口，bit7，看门狗使能位，1使能
clr	0x1af               		; 	CLR	_WDTCON                        	000100 07af		
;	.line	66; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\XC8E8611_E2.C	TC0C = data_tc0;				//1/2 * 8 * (256-6) = 1000us	公式：1/IRC频率 * 预分频 *（256-初值）
mov	a, @0x6             		; 	MOV	A,@0x06                        	000101 c006		
mov	0x185, a            		; 	MOV	_TC0C,A                        	000102 0385		
;	.line	67; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\XC8E8611_E2.C	TC0CON = data_contw;
mov	a, @0x8a            		; 	MOV	A,@0x8a                        	000103 c08a		
mov	0x184, a            		; 	MOV	_TC0CON,A                      	000104 0384		
;	.line	68; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\XC8E8611_E2.C	PORT6 = 0;						//P6口输出低
clr	0x18b               		; 	CLR	_PORT6                         	000105 078b		
;	.line	69; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\XC8E8611_E2.C	P6CON = 0x00;					//P6口设为输出,1输入
clr	0x18e               		; 	CLR	_P6CON                         	000106 078e		
;	.line	70; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\XC8E8611_E2.C	P6HSWD = 0x00;					//强弱驱动禁止
clr	0x19a               		; 	CLR	_P6HSWD                        	000107 079a		
;	.line	76; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\XC8E8611_E2.C	P6PD = 0xff;					//下拉寄存器，0使能，bit0~bit7对应P60~P67
mov	a, @0xff            		; 	MOV	A,@0xff                        	000108 c0ff		
mov	0x194, a            		; 	MOV	_P6PD,A                        	000109 0394		
;	.line	77; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\XC8E8611_E2.C	P6PH = 0xef;					//上拉寄存器，0使能，bit0~bit7对应P60~P67 SDA-P64上拉
mov	a, @0xef            		; 	MOV	A,@0xef                        	00010a c0ef		
mov	0x191, a            		; 	MOV	_P6PH,A                        	00010b 0391		
;	.line	78; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\XC8E8611_E2.C	INTE = 0x03;					//bit0对应TCC中断，bit1对应tc1/pwm中断			
mov	a, @0x3             		; 	MOV	A,@0x03                        	00010c c003		
mov	0x1d6, a            		; 	MOV	_INTE,A                        	00010d 03d6		
;	.line	79; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\XC8E8611_E2.C	INTF = 0x00;					//中断标志寄存器		
clr	0x1da               		; 	CLR	_INTF                          	00010e 07da		
;	.line	80; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\XC8E8611_E2.C	}
ret                     		; 	RET	                               	00010f 0082		
;	.line	55; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\XC8E8611_E2.C	for(RSR = 0x80;RSR < 0xff;RSR++)//RAM清零 高位默认只读为1
mov	a, @0x80            		; 	MOV	A,@0x80                        	000140 c080		
mov	0x180, a            		; 	MOV	_RSR,A                         	000141 0380		
mov	a, @0xff            		; 	MOV	A,@0xff                        	000142 c0ff		
sub	a, 0x180            		; 	SUB	A,_RSR                         	000143 0980		
jbtc	0x183, 0           		; 	JBTC	STATUS,0                      	000144 6183		
jmp	0x149               		; 	JMP	_00111_DS_                     	000145 a149		
;	.line	56; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\XC8E8611_E2.C	{IAR = 0;}
clr	0x1ff               		; 	CLR	_IAR                           	000146 07ff		
;	.line	55; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\XC8E8611_E2.C	for(RSR = 0x80;RSR < 0xff;RSR++)//RAM清零 高位默认只读为1
inc	0x180               		; 	INC	_RSR                           	000147 2b80		
jmp	0x142               		; 	JMP	_00113_DS_                     	000148 a142		
;	.line	57; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\XC8E8611_E2.C	IAR = 0;		
clr	0x1ff               		; 	CLR	_IAR                           	000149 07ff		
;	.line	58; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\XC8E8611_E2.C	}
ret                     		; 	RET	                               	00014a 0082		
;	.line	35; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\XC8E8611_E2.C	__asm__("org 0x08");			//中断入口地址
;	.line	36; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\XC8E8611_E2.C	PUSH(_A_BUFF,_R3_BUFF);			//中断入栈保护
mov	0, a                		; 	mov	_A_BUFF,a                      	000008 0200		
swap	0                  		; 	swap	_A_BUFF                       	000009 3a00		
swapa	0x183             		; 	swapa	STATUS                       	00000a 3983		
mov	0x1, a              		; 	mov	_R3_BUFF,a                     	00000b 0201		
;	.line	39; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\XC8E8611_E2.C	if(TC0IF)						//判断TC0IF是否为1
jbts	0x1da, 0           		; 	JBTS	_INTFbits,0                   	00000c 71da		
jmp	0x12                		; 	JMP	_00106_DS_                     	00000d a012		
;	.line	41; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\XC8E8611_E2.C	TC0C = data_tc0;			//1/2 * 8 * (256-6) = 1000us	公式：1/IRC频率 * 预分频 * （256-初值）
mov	a, @0x6             		; 	MOV	A,@0x06                        	00000e c006		
mov	0x185, a            		; 	MOV	_TC0C,A                        	00000f 0385		
;	.line	42; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\XC8E8611_E2.C	INTF  = 0xfe;				//清TC0中断标志位
mov	a, @0xfe            		; 	MOV	A,@0xfe                        	000010 c0fe		
mov	0x1da, a            		; 	MOV	_INTF,A                        	000011 03da		
;	.line	45; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\XC8E8611_E2.C	POP(_A_BUFF,_R3_BUFF);			//中断出栈保护恢复
swapa	0x1               		; 	swapa	_R3_BUFF                     	000012 3801		
mov	0x183, a            		; 	mov	STATUS,a                       	000013 0383		
swapa	0                 		; 	swapa	_A_BUFF                      	000014 3800		
;	.line	46; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\XC8E8611_E2.C	EI();							//如果用2个及以上中断，注意堆栈层级
ei                      		; 	ei	                                	000015 0080		
;	.line	48; F:\3、程序包\2、DEMO编写\9、改看门狗\GPIO+E2\XC8E8611_DMEO\XC8E8611_EEPROM_C\XC8E8611_E2.C	}
ret                     		; 	RET	                               	000016 0082		
