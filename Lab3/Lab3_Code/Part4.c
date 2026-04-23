#include "global defines.h"

#include "IO_Ports.h"
#include "pwm.h"
#include "AD.h"
#include "LED.h"
#include <stdbool.h> // For bool data type
#include <xc.h>
#include <stdio.h>

#ifdef Part4

int main() {
    printf("Part4: ");
    // Run setup configuration
    BOARD_Init();
    PWM_Init();
    AD_Init();
    LED_Init();
    // Set PWM frequency
    PWM_SetFrequency(PWM_1KHZ);
    // Add the potentiometer pin
    AD_AddPins(AD_PORTV3);
    PWM_AddPins(PWM_PORTX11);
    LED_AddBanks(LED_BANK1 | LED_BANK2 | LED_BANK3);
    PORTX03_TRIS = 1;
    PORTX04_TRIS = 0;
    PORTX06_TRIS = 0;
    while (1) {
        int potValue = AD_ReadADPin(AD_PORTV3);
        PWM_SetDutyCycle(PWM_PORTX11, potValue);
        int potmask = potValue / 77;
        int16_t LedsOn = 0xFFFF >> potmask;
        LED_SetBank(LED_BANK1, ~LedsOn);
        LED_SetBank(LED_BANK2, ~(LedsOn >> 4));
        LED_SetBank(LED_BANK3, ~(LedsOn >> 8));
        if (PORTX03_BIT) {
            PORTX04_LAT = 1;
            PORTX06_LAT = 0;
        }
        if (!PORTX03_BIT) {
            PORTX04_LAT = 0;
            PORTX06_LAT = 1;
        }
    }
}
#endif
