#include "global defines.h"

#include "xc.h"
#include <stdio.h>
#include <AD.h>
#include <IO_Ports.h>
#include <LED.h>
#include <pwm.h>
#include <RC_Servo.h>
#include <roach.h>
#include <serial.h>
#include <timers.h>

#ifdef Part2

int main()
{
    BOARD_Init();
    // Initialize ADC, LEDs, and Servo
    AD_Init();
    LED_Init();
    PWM_Init();

    printf("Part2: ");
    AD_AddPins(AD_PORTV3);
    PWM_AddPins(PWM_PORTX11);
    LED_AddBanks(LED_BANK1 | LED_BANK2 | LED_BANK3); // Set up LED banks
    PWM_SetFrequency(PWM_40KHZ);
    while (1)
    {
        int potValue = AD_ReadADPin(AD_PORTV3);
        PWM_SetDutyCycle(PWM_PORTX11, potValue);
        unsigned char leds = 0; // Clear all LEDs initially
        int potmask = potValue / 77;
        int16_t LedsOn = 0xFFFF >> potmask;
        LED_SetBank(LED_BANK1, ~LedsOn);
        LED_SetBank(LED_BANK2, ~(LedsOn >> 4));
        LED_SetBank(LED_BANK3, ~(LedsOn >> 8));
    }
}
#endif

if (potValue <= 255)
{
    leds &= ~(LED_BANK1 | LED_BANK2 | LED_BANK3); // Clear all banks
}
if (potValue >= 256 && potValue <= 511)
{
    leds = LED_BANK1;                 // Set Bank 1 only
    leds &= ~(LED_BANK2 | LED_BANK3); // Clear Banks 2 and 3
}
if (potValue >= 512 && potValue <= 768)
{
    leds = LED_BANK1 | LED_BANK2; // Set Banks 1 and 2
    leds &= ~LED_BANK3;           // Clear Bank 3
}
if (potValue >= 769 && potValue <= 1023)
{
    leds = LED_BANK1 | LED_BANK2 | LED_BANK3; // Set all banks
}

LED_SetBank(LED_BANK1 | LED_BANK2 | LED_BANK3, leds); // Apply bit mask to LED banks