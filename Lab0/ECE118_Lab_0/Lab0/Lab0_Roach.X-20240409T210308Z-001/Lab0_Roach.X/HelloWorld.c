//#define part1
#define part4_ryan


#ifdef part1

#include <BOARD.h>
#include <stdio.h>

int main(void) {
    BOARD_Init();
    printf("Hello World!");
    while (1) {
        ;
    }
}
#endif


#ifdef part4_ryan
/*
 * File:   HelloWorld_Main.c
 * Author: rafael
 *
 * Created on April 4, 2024, 5:29 PM
 */

#include <AD.h>
#include <roach.h>
#include <BOARD.h>
#include <serial.h>
#include <stdio.h>
#include <pwm.h>
#include <RC_Servo.h>
#include <timers.h>

// Function prototypes for test cases
void test_Roach_Init(void);
void test_Roach_LeftMtrSpeed(void);
void test_Roach_RightMtrSpeed(void);
void test_Roach_LightLevel(void);
void test_Roach_BatteryVoltage(void);
void test_Roach_ReadFrontLeftBumper(void);
void test_Roach_ReadFrontRightBumper(void);
void test_Roach_ReadRearLeftBumper(void);
void test_Roach_ReadRearRightBumper(void);
void test_Roach_ReadBumpers(void);
void test_Roach_LEDSSet(void);
void test_Roach_LEDSGet(void);
void test_Roach_BarGraph(void);
void test_RoachLEDSGet(void);
void test_RoachBarGraph(void);
// Main function to run all test cases

int main() {
    // Initialize Roach
    BOARD_Init();
    printf("Starting Tests");
    Roach_Init();
    // Check if any bumper is pressed to start the test
    while (1) {
        if (Roach_ReadFrontLeftBumper()) // if bumper 1 is pressed
        {
            printf("Bumper %d pressed.\n");
            printf("Starting tests...\n");
            test_Roach_Init();
            return 0;
        }
        if (Roach_ReadFrontRightBumper()) // if bumper 2 is pressed
        {
            printf("Bumper %d pressed.\n");
            printf("Starting tests...\n");
            test_Roach_LeftMtrSpeed();
            test_Roach_RightMtrSpeed();
            return 0;
        }
        if (Roach_ReadRearLeftBumper()) // if bumper 3 is pressed
        {
            printf("Bumper %d pressed.\n");
            printf("Starting tests...\n");
            test_Roach_LightLevel();
            test_Roach_BatteryVoltage();
            test_Roach_LEDSSet();
            test_Roach_LEDSGet();
            test_Roach_BarGraph();
            return 0;
        }
        if (Roach_ReadRearRightBumper()) // if bumper 4 is pressed
        {
            printf("Bumper %d pressed.\n");
            printf("Starting tests...\n");
            test_Roach_ReadFrontLeftBumper();
            test_Roach_ReadFrontRightBumper();
            test_Roach_ReadRearLeftBumper();
            test_Roach_ReadRearRightBumper();
            test_Roach_ReadBumpers();
            return 0;
        }
    }
    return 0; // Indicate success
}
// Implement test cases for each function

void test_Roach_Init(void) {
    // Test Roach_Init function
    Roach_Init();
    printf("Roach initialized.\n");
}

void test_Roach_LEDSGet(void) {
    uint16_t ledsState = Roach_LEDSGet();
    printf("Current LEDs state: 0x\%X\n", ledsState);
}

void test_Roach_LEDSSet(void) {
    Roach_LEDSSet(0xAAAA);
    printf("LEDS set to on \n");
}

void test_Roach_BarGraph(void) {
    Roach_BarGraph(6);
    printf("LED Bar Graph set to half \n");
}

void test_Roach_LeftMtrSpeed(void) {
    Roach_LeftMtrSpeed(-100); // Set left motor speed to 50
    printf("Left motor speed set to 50.\n");
}

void test_Roach_RightMtrSpeed(void) {
    Roach_RightMtrSpeed(-100); // Set right motor speed to -30
    printf("Right motor speed set to -30.\n");
}

void test_Roach_LightLevel(void) {
    unsigned int light_level = Roach_LightLevel();
    Roach_LEDSSet(light_level); // Set LEDs to light level
    printf("Current light level: %u\n", light_level);
}

void test_Roach_BatteryVoltage(void) {
    unsigned int battery_voltage = Roach_BatteryVoltage();
    Roach_LEDSSet(battery_voltage); // Set LEDs to battery voltage
    printf("Current battery voltage: %u\n", battery_voltage);
}

void test_Roach_ReadFrontLeftBumper(void) {
    unsigned char bumper_state = Roach_ReadFrontLeftBumper();
    printf("Front left bumper state: %u\n", bumper_state);
}

void test_Roach_ReadFrontRightBumper(void) {
    unsigned char bumper_state = Roach_ReadFrontRightBumper();
    printf("Front right bumper state: %u\n", bumper_state);
}

void test_Roach_ReadRearLeftBumper(void) {
    unsigned char bumper_state = Roach_ReadRearLeftBumper();
    printf("rear left bumper state: %u\n", bumper_state);
}

void test_Roach_ReadRearRightBumper(void) {
    unsigned char bumper_state = Roach_ReadRearRightBumper();
    printf("Rear right bumper state: %u\n", bumper_state);
}

void test_Roach_ReadBumpers(void) {
    unsigned char bumper_state = Roach_ReadBumpers();
    printf("Bumper state: %u\n", bumper_state);
}

#endif