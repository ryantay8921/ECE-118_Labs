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

#ifdef Part1

int main() {
    BOARD_Init();
    // Initialize ADC, LEDs, and Servo
    AD_Init();
    LED_Init();
    RC_Init();

    printf("Part1: ");


    AD_AddPins(AD_PORTV3);
    RC_AddPins(RC_PORTV04);
    LED_AddBanks(LED_BANK1 | LED_BANK2 | LED_BANK3);



    while (1) {

        int potValue = AD_ReadADPin(AD_PORTV3);
        printf("PotValue = %d ", potValue);
        RC_SetPulseTime(RC_PORTV04, potValue + 1000);

        // unsigned char off = 0x00;
        // unsigned char on = 0xFF;
        // if (potValue <= 255) {
        //     LED_SetBank(LED_BANK1, off);
        //     LED_SetBank(LED_BANK2, off);
        //     LED_SetBank(LED_BANK3, off);
        // }
        // if (potValue >= 256 && potValue <= 511) {
        //     LED_SetBank(LED_BANK1, on);
        //     LED_SetBank(LED_BANK2, off);
        //     LED_SetBank(LED_BANK3, off);
        // }
        // if (potValue >= 512 && potValue <= 768) {
        //     LED_SetBank(LED_BANK1, on);
        //     LED_SetBank(LED_BANK2, on);
        //     LED_SetBank(LED_BANK3, off);
        // }
        // if (potValue >= 769 && potValue <= 1023) {
        //     LED_SetBank(LED_BANK1, on);
        //     LED_SetBank(LED_BANK2, on);
        //     LED_SetBank(LED_BANK3, on);
        }
    }
}
#endif