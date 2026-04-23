#include "global defines.h"

#include "IO_Ports.h"
#include "pwm.h"
#include "AD.h"
#include "LED.h"
#include <stdbool.h> // For bool data type
#include <xc.h>
#include <stdio.h>
#include "Stepper.h"

#ifdef Part6

int main()
{
    printf("Part: 5");
    // Run setup configuration
    BOARD_Init();
    AD_Init();
    LED_Init();
    LED_AddBanks(LED_BANK1 | LED_BANK2 | LED_BANK3);
    Stepper_Init();
    Stepper_SetRate(100);
    Stepper_SetSteps(1, 500);
    Stepper_StartSteps();
    while (Stepper_IsStepping())
    {
        printf("Step forward count: %d", Stepper_GetRemainingSteps());
    }
    Stepper_SetSteps(0, 500);
    Stepper_StartSteps();
    while (Stepper_IsStepping())
    {
        printf("Step backwards count: %d", Stepper_GetRemainingSteps());
    }
}
#endif
