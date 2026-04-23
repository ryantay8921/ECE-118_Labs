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

#ifdef Part3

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

    }
}
#endif