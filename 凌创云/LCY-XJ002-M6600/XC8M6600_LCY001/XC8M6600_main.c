//*******************************************Disclaimer*******************************************//
/* translated_text ( translated_text : translated_text )reserved translated_text 、Function translated_text Description translated_text 。
 translated_text , translated_text , translated_text , translated_text 。
 translated_text Functiondemo, translated_text 。
 translated_text , translated_text , translated_text 。
 translated_text , translated_text 。 translated_text disable translated_text 。
 translated_text , translated_text , translated_text www.xjmcu.com。*/
//===================================================================================//
// Main frequency: 16M/4T ( translated_text 16MHz, 4T translated_text period)
// Feature description: BLDCBLDCmotor translated_text ( translated_text LCY-XJ002-M6600)
// Key features:
// 1. Hall translated_text inputdetect (P54)
// 2. PWM/ translated_text mode translated_text (P61)
// 3. advance phase angle translated_text (0-15 translated_text )
// 4. over-current protectionFunction (ADCsampling)
// 5. forward/reverse translated_text
// 6. soft startFunction ( translated_text )
// 7. stall protection (auto translated_text )
// 8. open-loop/closed-loop translated_text mode
// 9. FG/RD translated_text output (P50)
// 10. parameters translated_text EEPROMConfiguration
//===================================================================================//

#include <XC8M6600.h>   // translated_text XC8M6600 translated_text Register definitions translated_text
#include "XJ_Define.h"  // translated_text custom translated_text

//=================================== translated_text Macro definitions ===================================//
#define    Hall        PORT5_4      // Hall translated_text input translated_text (P54)
#define    Pwm_In      PORT6_1      // PWM translated_text input translated_text (P61)
#define    Toff        25           // translated_text ( translated_text : translated_text , translated_text 50uS)
#define    Rdout       PORT5_0      // RD/FG translated_text output translated_text (P50)
#define    On          1            // translated_text
#define    Off         0            // disable translated_text
#define    Max         15000000     // translated_text ( translated_text Speed = Max / Pwm)
#define    PWM_CAP_TICK_US         50U    // TC2 tick (fixed 20kHz PWM carrier)
#define    PWM_CAPTURE_MIN_EDGES     4U    // minimum capture edges
#define    PWM_CAPTURE_MAX_EDGES  6000U    // edge limit for up to 30kHz@100ms
#define    PWM_CAPTURE_TARGET_TICKS 2000U   // 100ms target at 50us/tick
#define    PWM_CAPTURE_MAX_TICKS  2000U   // hard limit: 100ms at 50us/tick

//=================================== translated_text flagvariable ===================================//
bit8    flag_mode, flag_mode1, flag_mode2;  // translated_text flagvariable

//=================================== translated_text variable ===================================//
volatile unsigned int     Buffer0;  // PWMduty cycle translated_text
volatile unsigned char    T1, T2, T3, T5;     // translated_text counter
volatile unsigned int     T4;                 // translated_text detectcounter( translated_text )
volatile unsigned int     Q2, Val2;     // advance phase angle and control values
volatile unsigned int     Pwm, Duty, Speed;
volatile unsigned int     Baffer_Up_duty, Baffer_Down_duty;   // PWMinput translated_text
                                            // Pwm: translated_text duty cycle Duty: translated_text duty cycle Speed: translated_text
volatile unsigned char    P1, P2, Speed_Dir;  // P1/P2:Hall translated_text Speed_Dir: translated_text
volatile unsigned int     Num_Pwm_In;         // PWM edge counter for capture window
volatile unsigned char    x1, x2;            // translated_text counter
volatile unsigned char    n, n2, n4;
                                            // n: translated_text n2: translated_text
extern volatile unsigned int  Time_Hall, Read_data;  // Time_Hall:Hallperiod Read_data:ADCsampling translated_text

//=================================== translated_text variable ===================================//
volatile signed char    pi_integral = 0;       // PI translated_text ( translated_text -10~10)
volatile unsigned int   Hall_Period = 0;       // Hallperiod(us), translated_text
volatile unsigned int   pwm_cap_ticks = 0;      // PWMcapture software tick (one TC2 period)
volatile unsigned int   pwm_capture_edges = 0;  // captured edge count for one PWM sample
volatile unsigned char  pwm_read_10ms_cnt = 0; // call Read_pwm once per 100ms

//===== UART translated_text =====//
#define FRAME_HEAD  0xAA    // translated_text
#define FRAME_TAIL  0x55    // translated_text
#define RSP_HEAD    0xBB    // translated_text
#define CMD_READ    0x01    // translated_text
#define CMD_WRITE   0x02    // translated_text

//=================================== EEPROMparameters translated_text ===================================//
// My_flag[20] array translated_text , translated_text EEPROMreadConfigurationparameters
#define Start_duty       0    // translated_text duty cycle ( translated_text : 240 = 30%)
#define Stop_duty        1    // stop rotationduty cycle ( translated_text : 48 = 6%)
#define Low_speed        2    // translated_text ( translated_text : 160 = 20%)
#define Slow_start       3    // soft start translated_text ( translated_text : 171, translated_text 0.85 translated_text )
#define Re_speed         4    // translated_text ( translated_text : 0, translated_text )
#define Retime           5    // translated_text delay ( translated_text : 200, translated_text 5 translated_text )
#define Lim_current      6    // over-current protection translated_text ( translated_text : 481)
#define Adva_phase       7    // advance phase angle ( translated_text : 15 translated_text )
#define Single_frequency 8    // FG translated_text frequency division translated_text ( translated_text : 1)
#define Single           9    // coast/stop rotationmode ( translated_text : 0, stop rotation)
#define Dir              10   // direction translated_text ( translated_text : 1, translated_text )
#define Restr            11   // speed limitenable ( translated_text : 0, translated_text speed limit)
#define Open_close       12   // open-loop/closed-loop ( translated_text : 0, open-loop)
#define FR_single        13   // FG/RDoutputmode ( translated_text : 0, RD)
#define Over_current     14   // over-current protectionenable ( translated_text : 0, translated_text )
#define Cw_ccw           15   // forward/reverse translated_text enable ( translated_text : 0, translated_text )
#define Pwm_adj          16   // PWM/ translated_text ( translated_text : 0, PWM)
#define Curve_table      17   // customcurveenable ( translated_text : 0, translated_text )
#define Check            18   // parameterschecksum ( translated_text : 0x0B81 = 2945)
#define Y_date           19   // production date (reserved)

volatile unsigned int My_flag[20];  // EEPROMConfigurationparametersarray (20 translated_text 16 translated_text parameters)

//===================================================================================
// us translated_text delay translated_text
                                            // n: translated_text n2: translated_text
// parameters: Time - delay translated_text ( translated_text 10 translated_text NOP translated_text )
// translated_text : translated_text
// Description: 16MMain frequency translated_text , translated_text NOP translated_text 0.25us, 10 translated_text 2.5us
//===================================================================================
void Delay_us(unsigned char Time)
{
    unsigned char a;
    for(a = 0; a < Time; a++)
    {
        NOP(); NOP(); NOP(); NOP(); NOP();
        NOP(); NOP(); NOP(); NOP(); NOP();
    }
}

//===================================================================================
// ms translated_text delay translated_text
                                            // n: translated_text n2: translated_text
// parameters: Time - delayms translated_text
// translated_text : translated_text
                                            // n: translated_text n2: translated_text
//===================================================================================
void Delay_ms(unsigned char Time)
{
    while(Time)
    {
        if(bit_time_1ms)    // detect1ms translated_text flag
        {
            CWDT();         // translated_text watchdog
            bit_time_1ms = 0; // clearflag
            Time--;         // delay translated_text
        }
    }
}

//===================================================================================
// EEPROMparameterswrite translated_text
                                            // n: translated_text n2: translated_text
// parameters: x - EEPROM translated_text (0:Configuration translated_text , 1-5:customcurve translated_text )
// translated_text : translated_text
                                            // n: translated_text n2: translated_text
//===================================================================================
void Write_parameter(unsigned char x)
{
    unsigned char a;
    a = x * 20;              // translated_text EEPROM translated_text address translated_text
    for(n = 0; n < 20; n++)  // translated_text write20 translated_text parameters
    {
        EEPROM_WRITE_INT(My_flag[n], (a + n));  // write translated_text 16 translated_text data
    }
}

//===================================================================================
// EEPROMparametersread translated_text
                                            // n: translated_text n2: translated_text
// parameters: translated_text
// translated_text : translated_text
                                            // n: translated_text n2: translated_text
//===================================================================================
void Read_parameter()
{
    for(n = 0; n < 20; n++)  // translated_text read20 translated_text parameters
    {
        EEPROM_READ_INT(n);      // translated_text EEPROMread16 translated_text data
        My_flag[n] = Read_data;  // translated_text My_flagarray
    }
}


unsigned int BuildDateYYMM(void)
{
    unsigned char m = 1;

    if(__DATE__[0] == 'J')
    {
        if(__DATE__[1] == 'a') m = 1;      // Jan
        else if(__DATE__[2] == 'n') m = 6; // Jun
        else m = 7;                        // Jul
    }
    else if(__DATE__[0] == 'F') m = 2;
    else if(__DATE__[0] == 'M')
    {
        if(__DATE__[2] == 'r') m = 3;      // Mar
        else m = 5;                        // May
    }
    else if(__DATE__[0] == 'A')
    {
        if(__DATE__[1] == 'p') m = 4;      // Apr
        else m = 8;                        // Aug
    }
    else if(__DATE__[0] == 'S') m = 9;
    else if(__DATE__[0] == 'O') m = 10;
    else if(__DATE__[0] == 'N') m = 11;
    else if(__DATE__[0] == 'D') m = 12;

    return (unsigned int)(((__DATE__[9] - '0') * 10 + (__DATE__[10] - '0')) * 100 + m);
}

unsigned int YYMMToMonthIndex(unsigned int yymm)
{
    unsigned int yy = (yymm / 100) % 100;
    unsigned int mm = yymm % 100;

    if(mm < 1 || mm > 12)
        return 0xFFFF;

    return (unsigned int)(yy * 12 + (mm - 1));
}

unsigned char IsModifyWindowExpired(unsigned int current_yymm, unsigned int factory_yymm)
{
    unsigned int current_idx_u;
    unsigned int factory_idx_u;
    signed int diff;

    current_idx_u = YYMMToMonthIndex(current_yymm);
    factory_idx_u = YYMMToMonthIndex(factory_yymm);

    if(current_idx_u == 0xFFFF || factory_idx_u == 0xFFFF)
        return 0;

    diff = (signed int)current_idx_u - (signed int)factory_idx_u;

    return (diff > 3) ? 1 : 0;
}
void UART_SendByte(unsigned char dat)
{
    SSIBUF = dat;
    while(!TI)
    {
        CWDT();
    }
    TI = 0;
}

//===================================================================================
// translated_text
                                            // n: translated_text n2: translated_text
// parameters: translated_text
// translated_text : translated_text
// translated_text Description( translated_text ):
// - translated_text : 0xAA + translated_text (1) + address(1) + data(0/40) + 0x55
// - translated_text : 0x01( translated_text ) / 0x02( translated_text )
// - address translated_text : 0-5 ( translated_text 20 translated_text int, translated_text 40 translated_text )
// - translated_text : 0xBB + translated_text + address + data + 0x55
// - translated_text : 350ms (4 translated_text )
// - translated_text , translated_text
//===================================================================================
void Handshake(void)
{
    unsigned char  d = 0, s = 0, cmd = 0, addr = 0, index = 0;
    unsigned int   temp = 0;
    unsigned int   t = 35;
    unsigned int   factory_date = 0;
    unsigned int   current_date = 0;
    unsigned char  allow_write = 1;

    file_Timer();
    file_PWM();
    file_init();
    file_UART();
    file_INT();
    TC3IE = 0;
    RX_SPIIE = 1;
    EI();

    while(t)
    {
        CWDT();
        if(bit_RX_read)
        {
            bit_RX_read = 0;
            d = SSIBUF;
            t = 35;

            if(s == 0)
            {
                if(d == FRAME_HEAD)
                {
                    s = 1;
                    index = 0;
                    temp = 0;
                }
            }
            else if(s == 1)
            {
                if(d == CMD_READ || d == CMD_WRITE)
                {
                    cmd = d;
                    s = 2;
                }
                else
                {
                    s = 0;
                }
            }
            else if(s == 2)
            {
                if(d < 6)
                {
                    addr = d;
                    s = (cmd == CMD_READ) ? 5 : 3;
                }
                else
                {
                    s = 0;
                }
            }
            else if(s == 3)
            {
                temp = ((unsigned int)d) << 8;
                s = 4;
            }
            else if(s == 4)
            {
                temp += d;
                My_flag[index++] = temp;
                s = (index >= 20) ? 5 : 3;
            }
            else if(s == 5)
            {
                if(d == FRAME_TAIL)
                {
                    if(cmd == CMD_WRITE)
                    {
                        allow_write = 1;

                        if(addr == 0)
                        {
                            EEPROM_READ_INT(Y_date);
                            factory_date = Read_data;
                            if(factory_date == 0 || factory_date == 0xFFFF)
                                factory_date = BuildDateYYMM();

                            current_date = My_flag[Y_date];
                            if(IsModifyWindowExpired(current_date, factory_date))
                                allow_write = 0;
                        }

                        if(allow_write)
                        {
                            DI();
                            Write_parameter(addr);
                            EI();
                        }

                        UART_SendByte(RSP_HEAD);
                        UART_SendByte(cmd);
                        UART_SendByte(addr);
                    }
                    else
                    {
                        UART_SendByte(RSP_HEAD);
                        UART_SendByte(cmd);
                        UART_SendByte(addr);

                        for(index = 0; index < 20; index++)
                        {
                            EEPROM_READ_INT((addr * 20) + index);
                            UART_SendByte(Read_data >> 8);
                            UART_SendByte(Read_data & 0xff);
                        }
                    }

                    UART_SendByte(FRAME_TAIL);
                    return;
                }
                s = 0;
            }
        }

        if(bit_time_10ms)
        {
            bit_time_10ms = 0;
            if(--t == 0) return;
        }
    }
}

//===================================================================================
// ADC translated_text
// Function: ConfigurationADCsampling translated_text reference voltage
// parameters:
// adch - sampling translated_text (0-15)
// adldo - reference voltage translated_text (0:VDD, 1:1.2V, 2:2V, 3:3V, 4:4V)
// translated_text : translated_text
// Description: sampling translated_text input translated_text
//===================================================================================
void ADC_Select(unsigned char adch, unsigned char adldo)
{
    ADCON0 &= 0x07;               // clear translated_text
    ADCON0 += (adch << 3);        // translated_text sampling translated_text (bit<7:3>)

    if(adldo > 0)                 // translated_text LDO translated_text
    {
        ADCGATE = 1;              // enable translated_text LDO
        ADCON1 &= 0xF8;           // clearreference voltage translated_text
        ADCON1 += (adldo - 1);    // translated_text reference voltage (000=1.2V, 001=2V, 010=3V, 011=4V)
    }
    else                          // translated_text VDD translated_text
    {
        ADCGATE = 0;              // disable translated_text LDO
    }
}

//===================================================================================
// PWMduty cycle translated_text
                                            // n: translated_text n2: translated_text
// parameters: x - duty cycle translated_text (0-800, translated_text 0-100%)
// translated_text : translated_text
// Description:
// - translated_text = (PWMDx[9:0] + 1) * (CLKDIVfrequency division translated_text ) / Fosc
// - translated_text duty cycle translated_text 0 translated_text output, translated_text level translated_text disablePWMenable
void Cycle(unsigned int x)
{
    if(x > 800) x = 800;  // duty cycle translated_text
    TC2PRDTH = ((x & 0x300) >> 4) + ((x & 0x300) >> 8);
    PWM4DTL = x & 0xff;
    PWM5DTL = x & 0xff;
}

void Read_pwm(void)
{
    if(My_flag[Pwm_adj])  // translated_text
    {
        CWDT();
        P6ICIE = 0;
        pwm_cap_ticks = 0;
        pwm_capture_edges = 0;
        file_adc_start();
        if(bit_adrun_OK)
        {
            bit_adrun_OK = 0;
            Buffer0 += Read_data;
            if(++x2 >= 4)
            {
                x2 = 0;
                Pwm = (unsigned char)(Buffer0 / 20);
                bit_Read_pwm_OK = 1;
            }
        }
    }
    else  // PWMinput
    {
        P6ICIE = 1;
        if(pwm_cap_ticks > 20000) pwm_cap_ticks = 0;
        CWDT();
        if(bit_cap1_OK)
        {
            unsigned int up_ticks, down_ticks, total_ticks;
            P6ICIE = 0;
            bit_cap1_OK = 0;
            bit_Read_pwm_OK = 1;

            up_ticks = Baffer_Up_duty;
            down_ticks = Baffer_Down_duty;
            total_ticks = up_ticks + down_ticks;

            // duty cycle translated_text : Pwm = (Up * 800) / (Up + Down)
            if(total_ticks)
                Pwm = (unsigned char)(((unsigned long)up_ticks * 800UL) / total_ticks);
            else
                Pwm = Pwm_In ? 800 : 0;


            Baffer_Up_duty = Baffer_Down_duty = 0;  // clear
            pwm_capture_edges = 0;
            pwm_cap_ticks = 0;
        }
    }
}

//===================================================================================
// translated_text disable translated_text
                                            // n: translated_text n2: translated_text
// parameters: translated_text
// translated_text : translated_text
                                            // n: translated_text n2: translated_text
//===================================================================================
void Close(void)
{
    PORT5_1 = 0;           // disable translated_text 1
    PORT6_0 = 0;           // disable translated_text 2
    // PWM4EN = Off; // optional: disablePWM4
    PWM5EN = Off;          // disablePWM5
    Delay_us(Toff);        // translated_text
}

//===================================================================================
// translated_text
                                            // n: translated_text n2: translated_text
// parameters: translated_text
// translated_text : translated_text
// Description:
// - P4=1 translated_text ( translated_text )
// - Vhall translated_text Hall translated_text
//===================================================================================
void Change(void)
{
    // translated_text directionflag translated_text Hall translated_text
    if(P4 == My_flag[Dir])  // translated_text mode (P4 translated_text )
    {
        Vhall = Hall ? 0 : 1;  // Hall translated_text
    }
    else
    {
        Vhall = Hall ? 1 : 0;  // Hall translated_text
    }

    // translated_text Hall translated_text
    if(Vhall)
    {
        Close();           // translated_text disable translated_text
        PORT6_0 = 1;       // translated_text 2
        Delay_us(Toff);    // translated_text delay
        PWM5EN = On;       // enablePWM5 ( translated_text 2)
    }
    else
    {
        Close();           // translated_text disable translated_text
        PORT5_1 = 1;       // translated_text 1
        Delay_us(Toff);    // translated_text delay
        PWM5EN = On;       // enablePWM5 ( translated_text 1)
    }
}

//===== translated_text ( translated_text ) =====//
void Adv_Change(void)
{
    // translated_text : translated_text flag + translated_text >=8 + translated_text + Q2>0( translated_text )
    if(bit_Adva_phase && (n >= 8) && (P3 == 0) && (Q2 > 0))
    {
        bit_Adva_phase = 0;
        P4 = 1;
        Cycle(Duty >> 1);  // translated_text duty cycle translated_text
        Change();
        P5 = 0;
        n = 0;
    }
}

//===================================================================================
// translated_text
                                            // n: translated_text n2: translated_text
// parameters: translated_text
// translated_text : translated_text
                                            // n: translated_text n2: translated_text
//===================================================================================
void Normal_Change(void)
{
    if(P5)  // translated_text flag
    {
        Cycle(Duty);        // translated_text PWMduty cycle
        if(P3)              // P3=1 translated_text
        {
            P4 = 0;         // clear translated_text flag
            Change();       // translated_text
            P3 = 0;         // clear translated_text flag
            P5 = 0;         // clear translated_text
        }
    }
}

//===================================================================================
// stall protection translated_text
// Function: motor translated_text
// parameters: translated_text
// translated_text : translated_text
// Description:
// - disableHallinterrupt
// - disable translated_text
// - translated_text
// - translated_text PWM=0 translated_text ( translated_text )
//===================================================================================
void Astart(void)
{
    EX0IE = 0;       // disableHall translated_text interrupt
    EX0IF = 0;       // clearinterruptflag
    Close();         // disable translated_text
    P1 = 0;          // translated_text clear

    // translated_text RDoutput translated_text
    if(My_flag[FR_single] <= 1)
        Rdout = 0;   // translated_text RDoutput
    else
        Rdout = 1;   // translated_text RDoutput

    x1 = 0;
    // translated_text (My_flag[Retime] * 10ms)
    while(x1 < My_flag[Retime])
    {
        if(bit_time_10ms)
        {
            T5++;
            bit_time_10ms = 0;
        }
        CWDT();
        if(Pwm == 0)  // PWM translated_text 0 translated_text ( translated_text )
            break;
    }
}

//===================================================================================
// duty cycle translated_text
                                            // n: translated_text n2: translated_text
// parameters: translated_text
// translated_text : translated_text
// Description:
// - translated_text 1 translated_text
// - interruptperiod1ms, translated_text 0 translated_text 800 translated_text 0.8 translated_text (soft start translated_text )
//===================================================================================
void Adjust(void)
{
    if(Duty < Pwm)   // translated_text
    {
        if(Duty < 800)
            Duty++;  // translated_text duty cycle
    }
    else  // translated_text
    {
        if(Duty > 0)
            Duty--;  // translated_text duty cycle
    }
}

//===================================================================================
// Interrupt service routine
                                            // n: translated_text n2: translated_text
// interrupt translated_text address: 0x08
//===================================================================================
void int_isr(void) __interrupt
{
    __asm__("org 0x08");

    // TC0interrupt
    if(TC0IF) INTF1 = 0xfe;

    // TC1interrupt
    if(TC1IF) INTF1 = 0xfd;

    // TC2interrupt (PWM carrier period tick, fixed 20kHz = 50us)
    if(TC2IF)
    {
        INTF1 = 0xfb;
        T5++;
        if(pwm_cap_ticks < 0xFFFE) pwm_cap_ticks++;

        if(++T1 >= 2)
        {
            T1 = 0;
            bit_time_100us = 1;
            if(++T2 >= 10)
            {
                T2 = 0;
                bit_time_1ms = 1;
                T4++;
                if(++T3 >= 10) { T3 = 0; bit_time_10ms = 1; }
            }
        }
    }

    // TC3interrupt ( translated_text )
    if(TC3IF) { INTF1 = 0xf7; bit_Adva_phase = 1; }

    // INT0interrupt (Hall)
    if(EX0IF)
    {
        INTF0 = 0xf7;
        reg_DatBuff_L1 = TPRE;
        reg_DatBuff_H1 = TC0C;
        
        // translated_text Hallperiod(TC0 translated_text 16 translated_text , 1MHz translated_text , 1us translated_text )
        Hall_Period = (TC0C << 8) | TPRE;
        
        // translated_text : translated_text 1/4period, translated_text 1/16period
        if(Hall_Period > 2000)
        {
            Q2 = (Hall_Period * My_flag[Adva_phase]) / 360;
            // translated_text : 1/4period
            if(Q2 > Hall_Period / 4) Q2 = Hall_Period / 4;
            // translated_text : 1/16period
            if(Q2 < Hall_Period / 16) Q2 = Hall_Period / 16;
            
            // translated_text : translated_text Q2 translated_text period, translated_text 0xFFFF-Q2+1
            TC3CH = (0xFFFF - Q2 + 1) >> 8;
            TC3CL = (0xFFFF - Q2 + 1) & 0xFF;
            TC3EN = 1;  // enable translated_text
        }
        else
        {
            Q2 = 0;
            TC3EN = 0;  // disable translated_text , translated_text invalidinterrupt
        }
        bit_capture1 = 1;
        bit_Hall_phase = 1;
        TC0PTEN = 0; TC0PTEN = 1;
        TC0C = 0; T4 = 0;
    }

    // INT1interrupt
    if(EX1IF) INTF0 = 0xef;

        // PWMinputcaptureinterrupt
    if(P6ICIF)
    {
        unsigned int cap_ticks;
        unsigned int total_ticks;

        INTF0 = 0xFE;

        cap_ticks = pwm_cap_ticks;
        pwm_cap_ticks = 0;

        // translated_text : translated_text level translated_text / translated_text level translated_text
        if(Pwm_In)
            Baffer_Down_duty += cap_ticks;
        else
            Baffer_Up_duty += cap_ticks;

        ++Num_Pwm_In;
        total_ticks = Baffer_Up_duty + Baffer_Down_duty;
        if((Num_Pwm_In >= PWM_CAPTURE_MIN_EDGES) &&
           ((total_ticks >= PWM_CAPTURE_TARGET_TICKS) || (Num_Pwm_In >= PWM_CAPTURE_MAX_EDGES) || (total_ticks >= PWM_CAPTURE_MAX_TICKS)) &&
           ((Num_Pwm_In & 0x01) == 0))
        {
            bit_cap1_OK = 1;
            pwm_capture_edges = Num_Pwm_In;
            Num_Pwm_In = 0;
            P6ICIE = 0;
        }
    }

    //--------------------- UARTreceiveinterrupt ---------------------//
    if(RX_SPIIE)
    {
        INTF1 = 0xbf;           // clearRXinterruptflag
        RI = 0;                 // clearreceiveflag
        bit_RX_read = 1;        // translated_text receiveflag
    }

    //--------------------- ADC translated_text interrupt ---------------------//
    if(ADIF)
    {
        INTF0 = 0xbf;           // clearADCinterruptflag
        bit_adrun_EN = 1;       // translated_text ADC translated_text flag
    }
}

//===================================================================================
// RAMInitialize translated_text
// Function: clearBANK0 translated_text RAM (0x00~0xAF)
// parameters: translated_text
// translated_text : translated_text
//===================================================================================
void file_clrRam()
{
    for(RSR = 0x00; RSR < 0xAF; RSR++)
    {
        IAR = 0;  // translated_text write0
    }
    IAR = 0;      // clear translated_text address
}

//===================================================================================
// Port initialization translated_text
// Function: ConfigurationI/O translated_text inputoutput translated_text pull-uppull-down
// parameters: translated_text
// translated_text : translated_text
//===================================================================================
void file_init(void)
{
    DI();           // translated_text interrupt

    WDTCON = 0;     // disablewatchdog
    MTP_POWER = 1;  // enableMTP translated_text
    VDD_POWER = 1;  // enableVDD translated_text

    //--------------------- translated_text data translated_text ---------------------//
    PORT5 = 0x00;   // P5 translated_text output translated_text level
    PORT6 = 0x00;   // P6 translated_text output translated_text level

    //--------------------- translated_text Configuration ---------------------//
    P5CON = 0x10;   // P5 translated_text (bit4=1: P54input, translated_text output)
    P6CON = 0x02;   // P6 translated_text (bit1=1: P61input, translated_text output)

    //--------------------- pull-up translated_text Configuration ---------------------//
    P5PH = 0x11;    // P5 translated_text pull-up (P50/P54disablepull-up)
    P6PH = 0x02;    // P6 translated_text pull-up (P61disablepull-up)

    //--------------------- pull-down translated_text Configuration ---------------------//
    P5PD = 0x00;    // P5 translated_text pull-down ( translated_text enable)
    P6PD = 0x00;    // P6 translated_text pull-down ( translated_text enable)

    //--------------------- disableUART ---------------------//
    SSIEN = 0;      // disableUART
}

//===================================================================================
// MAINMain program
                                            // n: translated_text n2: translated_text
//===================================================================================
void main()
{
    Handshake();      // translated_text Configuration translated_text : translated_text

    //--------------------- translated_text Initialize ---------------------//
    file_clrRam();     // clearRAM
    file_init();       // Port initialization
    file_PWM();        // PWMConfiguration
    file_Timer();      // translated_text Configuration
    file_INT();        // interruptConfiguration

Labe1:
    //--------------------- parametersread translated_text ---------------------//
    Read_parameter();  // translated_text EEPROMreadConfigurationparameters

    // translated_text parametersvalid translated_text (checksum)
    if(My_flag[Check] != 0x0B81)  // 0x0B81 = 2945
    {
        // EEPROM translated_text validparameters, translated_text
        My_flag[Start_duty] = 240;    // translated_text duty cycle 30%
        My_flag[Stop_duty] = 48;      // stop rotationduty cycle 6%
        My_flag[Low_speed] = 160;     // translated_text 20%
        My_flag[Slow_start] = 171;    // soft start translated_text
        My_flag[Re_speed] = 0;        // translated_text (0= translated_text )
        My_flag[Retime] = 200;        // translated_text 5 translated_text
        My_flag[Lim_current] = 481;   // translated_text
        My_flag[Adva_phase] = 15;     // advance phase angle 15 translated_text
        My_flag[Single_frequency] = 1; // frequency division translated_text
        My_flag[Single] = 0;          // coast/stop rotationmode
        My_flag[Dir] = 1;             // translated_text
        My_flag[Restr] = 0;           // translated_text speed limit
        My_flag[Open_close] = 0;      // open-loop
        My_flag[FR_single] = 0;       // RDoutput
        My_flag[Over_current] = 0;    // translated_text over-current protection
        My_flag[Cw_ccw] = 0;          // translated_text forward/reverse
        My_flag[Pwm_adj] = 0;         // PWM translated_text
        My_flag[Curve_table] = 0;     // translated_text curve
        My_flag[Y_date] = BuildDateYYMM(); // factory date YYMM
        My_flag[Check] = 2945;        // checksum
        My_flag[Y_date] = 2506;    // default factory date
        Write_parameter(0);           // writeEEPROM
        goto Labe1;                   // translated_text read
    }

    //--------------------- translated_text parameters translated_text ---------------------//
    CWDT();
    Val2 = (My_flag[Open_close] > 0) ? My_flag[Re_speed] : 800;  // closed-loop translated_text , open-loop translated_text 800
    Duty = My_flag[Start_duty];        // translated_text duty cycle
    Cycle(Duty);                       // translated_text PWMoutput

    // translated_text
    Speed_Dir = (My_flag[Pwm_adj] > 1) ? 1 : 0;
    if(My_flag[Pwm_adj] > 1)
        My_flag[Pwm_adj] -= 2;

    //--------------------- translated_text FunctionConfiguration ---------------------//
    if(My_flag[Pwm_adj] > 0)  // translated_text mode
    {
        P6CON |= 0x02;       // P61 translated_text input
        P6PH &= 0xFD;        // disablepull-up
        P6PD &= 0xFD;        // disablepull-down
        P6AE |= 0x02;        // translated_text input
        ADC_Select(9, 0);    // translated_text 9, VDD translated_text
    }
    else  // PWMinputmode
    {
        P6CON |= 0x02;       // P61 translated_text input
        P6PH |= 0x02;        // enablepull-up
        P6PD &= 0xFD;        // disablepull-down
        P6AE &= 0xFD;        // translated_text input
        P6IWE = 0x02;        // enableP61level changeinterrupt
    }

    // translated_text /forward/reverse/RDFunction translated_text
    if(My_flag[Over_current] > 0)  // over-current protection
    {
        P5CON |= 0x01;       // P50 translated_text input
        P5PH &= 0xFE;        // disablepull-up
        P5PD &= 0xFE;        // disablepull-down
        P5AE |= 0x01;        // translated_text input
        ADC_Select(0, 2);    // translated_text 0, 2V translated_text
    }
    else if(My_flag[Cw_ccw] > 0)  // forward/reverse translated_text
    {
        P5CON |= 0x01;       // P50 translated_text input
        P5PH |= 0x01;        // enablepull-up
        P5PD &= 0xFE;        // disablepull-down
        P5AE &= 0xFE;        // translated_text input
    }
    else  // RD/FGoutput
    {
        P5CON &= 0xFE;       // P50 translated_text output
        P5PH &= 0xFE;        // disablepull-up
        P5PD |= 0x01;        // enablepull-down
        P5AE &= 0xFE;        // translated_text output
        Rdout = (My_flag[FR_single] <= 1) ? 0 : 1;  // translated_text
    }

    //--------------------- translated_text interrupt translated_text ---------------------//
    EI();                    // translated_text interrupt

    // Initializevariable
    bit_Read_pwm_OK = 0;
    bit_time_10ms = 0;
    Baffer_Up_duty = 0;
    Baffer_Down_duty = 0;
    pwm_cap_ticks = 0;
    pwm_capture_edges = 0;
    pwm_read_10ms_cnt = 0;
    bit_cap1_OK = 0;

    // translated_text PWMinput translated_text
    while(bit_Read_pwm_OK == 0)
    {
        Read_pwm();
        if(bit_time_10ms)
        {
            x1++;
            if(x1 > 20)  // 200ms translated_text
            {
                Pwm = Pwm_In ? 800 : 0;  // translated_text readlevel translated_text
                bit_Read_pwm_OK = 1;
                P6ICIE = 0;
            }
        }
    }

    // translated_text
    if(Speed_Dir)
        Pwm = 800 - Pwm;

    // enableHallinterrupt
    EX0IF = 0;
    EX0IE = 1;

    // stop rotation translated_text
    if(My_flag[Single] == 0 && Pwm < My_flag[Stop_duty])
        goto Labe1;  // stop rotation, translated_text
    if(My_flag[Single] != 0)
        Pwm = Duty;  // coastmode

    P2 = P1;  // translated_text

    // direction translated_text
    if(My_flag[Dir] > 1)
    {
        My_flag[Dir] -= 2;
        P4 = 1;  // translated_text
    }
    else
        P4 = 0;  // translated_text

    Change();  // translated_text

    // forward/reverse translated_text Initialize
    if(My_flag[Cw_ccw] > 0)
    {
        Q3 = Rdout ? 1 : 0;
        Q4 = Q3;
    }

    //--------------------- translated_text variableInitialize ---------------------//
    T2 = T3 = P3 = P4 = n = n2 = x1 = 0;

    //--------------------- translated_text ---------------------//
    while(1)
    {
        CWDT();  // translated_text watchdog

        //===== Hall translated_text =====//
        if(bit_Hall_phase)
        {
            bit_Hall_phase = 0;
            T3 = 0;
            P1 ^= P1;              // Hall translated_text
            Normal_Change();       // translated_text
            n++;                   // translated_text

            // translated_text start translated_text
            if(n > 40)
            {
                n2++;
                n = 40;  // translated_text
            }

            P3 = (P3 == 0) ? 1 : 0;  // translated_text flag translated_text
            P5 = 1;                  // translated_text
            n4++;                    // frequency division translated_text
        }

        //===== forward/reverse translated_text =====//
        if((My_flag[Cw_ccw] > 0) && (n > 2))
        {
            Q3 = Rdout ? 1 : 0;
            My_flag[Dir] = Q3;
            if(Q4 != Q3)  // direction translated_text
            {
                Astart();   // stall protection
                goto Labe1; // translated_text
            }
            Q4 = Q3;
        }

        //===== translated_text =====//
        Adv_Change();

        //===== PWM translated_text read =====//
        if(bit_time_10ms)
        {
            bit_time_10ms = 0;
            if(++pwm_read_10ms_cnt >= 10)  // 100ms cadence
            {
                pwm_read_10ms_cnt = 0;
                if(My_flag[Pwm_adj] > 0)
                    ADC_Select(9, 0);  // translated_text
                else
                    P6ICIE = 1;        // PWM translated_text
                Read_pwm();
                bit_Adc_lock = 1;      // ADC translated_text
                x1++;
                if((x1 > 1) && !bit_Read_pwm_OK)  // 200ms fallback
                {
                    x1 = 0;
                    Pwm = Pwm_In ? 800 : 0;
                    bit_Read_pwm_OK = 1;
                }
            }
        }

        //===== PWMdata translated_text =====//
        if(bit_Read_pwm_OK)
        {
            P6ICIE = 0;
            bit_Read_pwm_OK = 0;
            bit_Adc_lock = 0;

            if(Speed_Dir)
                Pwm = 800 - Pwm;

                        // translated_text curve translated_text
            if(My_flag[Curve_table])
            {
                unsigned char curve_idx = (unsigned char)(Pwm / 8);
                if(curve_idx > 99) curve_idx = 99;   // translated_text 1%-100% translated_text
                EEPROM_READ_INT((unsigned char)(curve_idx + 20));

                if(My_flag[Open_close])
                {
                    // closed-loop: curve translated_text speed translated_text
                    Speed = Read_data;
                }
                else
                {
                    // open-loop: curve translated_text PWMduty cycle translated_text
                    Pwm = Read_data;

                    // stop rotation translated_text
                    if(My_flag[Single] == 0 && Pwm < My_flag[Stop_duty])
                    {
                        Pwm = 0;
                    }
                    else
                    {
                        // translated_text
                        if(Pwm < My_flag[Low_speed])
                            Pwm = My_flag[Low_speed];
                        // translated_text
                        if(Pwm > (Val2 - 40))
                            Pwm = Val2;
                    }
                }
            }
            else
            {
                // closed-loop translated_text
                if(My_flag[Open_close])
                    Pwm = Val2 * Pwm / 800;
                // stop rotation translated_text
                if(My_flag[Single] == 0 && Pwm < My_flag[Stop_duty])
                {
                    Pwm = 0;
                }
                else
                {
                    // translated_text
                    if(Pwm < My_flag[Low_speed])
                        Pwm = My_flag[Low_speed];
                    // translated_text
                    if(Pwm > (Val2 - 40))
                        Pwm = Val2;
                }
            }
        }

        //===== translated_text =====//
        if((T5 > My_flag[Slow_start]) && (n == 40))
        {
            T5 = 0;
            if(My_flag[Restr] > 0)  // speed limitmode
            {
                                if(My_flag[Open_close])
                {
                    if(!(My_flag[Curve_table]))
                    {
                        unsigned int pwm_calc = Pwm;
                        unsigned int speed_new;
                        if(pwm_calc < 8) pwm_calc = 8;                // translated_text
                        if(pwm_calc < My_flag[Low_speed]) pwm_calc = My_flag[Low_speed];

                        speed_new = Max / pwm_calc;
                        if(Speed == 0)
                            Speed = speed_new;
                        else
                            Speed = (Speed * 3 + speed_new) >> 2;      // translated_text
                    }
                    // curve + closed-loop translated_text: Speed translated_text curve translated_text
                }
                else
                {
                    Speed = My_flag[Re_speed];
                }
            }
            else
            {
                Adjust();  // translated_text
            }
        }

        //===== translated_text detect =====//
        if((T4 > (1000 - Duty)) && (n == 40))
        {
            bit_Fan_lock = 1;
        }

        //===== stall protection =====//
        if(((P1 == P2) && (T4 >= 600)) || bit_Fan_lock)
        {
            bit_Fan_lock = 0;
            Astart();
            goto Labe1;  // translated_text
        }

        //===== RD/FG translated_text output =====//
        if(My_flag[FR_single] > 0)
        {
            Rdout = (My_flag[FR_single] == 1) ? 1 : 0;
        }
        else
        {
            if(n4 >= My_flag[Single_frequency])
            {
                n4 = 0;
                Rdout = !Rdout;  // translated_text output
            }
        }

        //===== translated_text closed-loop translated_text ( translated_text PI) =====//
        if((n2 >= 5) && (n == 40))
        {
            n2 = 0;
            if(My_flag[Restr] > 0)
            {
                // translated_text PI translated_text : translated_text
                signed int error = (signed int)Speed - (signed int)Time_Hall;
                signed char p_step = 0;
                signed char ctrl = 0;

                // translated_text translated_text
                if(error > 60) p_step = 2;
                else if(error > 8) p_step = 1;
                else if(error < -60) p_step = -2;
                else if(error < -8) p_step = -1;

                // translated_text + translated_text translated_text
                if(p_step > 0)
                {
                    if(pi_integral < 20) pi_integral++;
                }
                else if(p_step < 0)
                {
                    if(pi_integral > -20) pi_integral--;
                }
                else
                {
                    if(pi_integral > 0) pi_integral--;
                    else if(pi_integral < 0) pi_integral++;
                }

                ctrl = p_step;
                if(pi_integral > 6) ctrl++;
                else if(pi_integral < -6) ctrl--;

                // output translated_text: translated_text
                if(ctrl > 0)
                {
                    if(Duty < 799) Duty += (ctrl > 1) ? 2 : 1;
                }
                else if(ctrl < 0)
                {
                    if(Duty > 82) Duty -= (ctrl < -1) ? 2 : 1;
                }
            }
        }

        //===== over-current protection =====//
        if((My_flag[Over_current] > 0) && (bit_Adc_lock == 0))
        {
            ADC_Select(0, 2);
            file_adc_start();
            if(bit_adrun_OK)
            {
                bit_adrun_OK = 0;
                if(Read_data > My_flag[Lim_current])
                {
                    if(Duty > 0)
                        Duty--;  // translated_text duty cycle
                }
            }
        }

        //===== translated_text PWMoutput =====//
        Cycle(Duty);
        P2 = P1;  // translated_text
    }
}












