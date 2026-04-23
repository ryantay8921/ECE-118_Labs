/*
 * File: TemplateSubHSM.c
 * Author: J. Edward Carryer
 * Modified: Gabriel H Elkaim
 *
 * Template file to set up a Heirarchical State Machine to work with the Events and
 * Services Framework (ES_Framework) on the Uno32 for the CMPE-118/L class. Note that
 * this file will need to be modified to fit your exact needs, and most of the names
 * will have to be changed to match your code.
 *
 * There is for a substate machine. Make sure it has a unique name
 *
 * This is provided as an example and a good place to start.
 *
 * History
 * When           Who     What/Why
 * -------------- ---     --------
 * 09/13/13 15:17 ghe      added tattletail functionality and recursive calls
 * 01/15/12 11:12 jec      revisions for Gen2 framework
 * 11/07/11 11:26 jec      made the queue static
 * 10/30/11 17:59 jec      fixed references to CurrentEvent in RunTemplateSM()
 * 10/23/11 18:20 jec      began conversion from SMTemplate.c (02/20/07 rev)
 */


/*******************************************************************************
 * MODULE #INCLUDE                                                             *
 ******************************************************************************/

#include "ES_Configure.h"
#include "ES_Framework.h"
#include "BOARD.h"
#include "TemplateHSM.h"
#include "RunningSubHSM.h"
#include "TemplateService.h"
#include "roach.h"
#include "TemplateEventChecker.h"
#include "ES_Timers.h"

/*******************************************************************************
 * MODULE #DEFINES                                                             *
 ******************************************************************************/
typedef enum {
    InitPSubState,
    Running,
    FrontLeftBumper,
    FrontRightBumper,
    RearLeftBumper,
    RearRightBumper,
    RearBumpers,
    FrontBumpers,
    Dance,
} RunningSubHSMState_t;

static const char *StateNames[] = {
	"InitPSubState",
	"Running",
	"FrontLeftBumper",
	"FrontRightBumper",
	"RearLeftBumper",
	"RearRightBumper",
	"RearBumpers",
	"FrontBumpers",
	"Dance",
};



/*******************************************************************************
 * PRIVATE FUNCTION PROTOTYPES                                                 *
 ******************************************************************************/
/* Prototypes for private functions for this machine. They should be functions
   relevant to the behavior of this state machine */

/*******************************************************************************
 * PRIVATE MODULE VARIABLES                                                            *
 ******************************************************************************/
/* You will need MyPriority and the state variable; you may need others as well.
 * The type of state variable should match that of enum in header file. */

static RunningSubHSMState_t CurrentState = InitPSubState; // <- change name to match ENUM
static uint8_t MyPriority;


/*******************************************************************************
 * PUBLIC FUNCTIONS                                                            *
 ******************************************************************************/

/**
 * @Function InitTemplateSubHSM(uint8_t Priority)
 * @param Priority - internal variable to track which event queue to use
 * @return TRUE or FALSE
 * @brief This will get called by the framework at the beginning of the code
 *        execution. It will post an ES_INIT event to the appropriate event
 *        queue, which will be handled inside RunTemplateFSM function. Remember
 *        to rename this to something appropriate.
 *        Returns TRUE if successful, FALSE otherwise
 * @author J. Edward Carryer, 2011.10.23 19:25 */
uint8_t InitRunningSubHSM(void) {
    ES_Event returnEvent;

    CurrentState = InitPSubState;
    returnEvent = RunRunningSubHSM(INIT_EVENT);
    if (returnEvent.EventType == ES_NO_EVENT) {
        return TRUE;
    }
    return FALSE;
}

/**
 * @Function RunTemplateSubHSM(ES_Event ThisEvent)
 * @param ThisEvent - the event (type and param) to be responded.
 * @return Event - return event (type and param), in general should be ES_NO_EVENT
 * @brief This function is where you implement the whole of the heirarchical state
 *        machine, as this is called any time a new event is passed to the event
 *        queue. This function will be called recursively to implement the correct
 *        order for a state transition to be: exit current state -> enter next state
 *        using the ES_EXIT and ES_ENTRY events.
 * @note Remember to rename to something appropriate.
 *       The lower level state machines are run first, to see if the event is dealt
 *       with there rather than at the current level. ES_EXIT and ES_ENTRY events are
 *       not consumed as these need to pass pack to the higher level state machine.
 * @author J. Edward Carryer, 2011.10.23 19:25
 * @author Gabriel H Elkaim, 2011.10.23 19:25 */
ES_Event RunRunningSubHSM(ES_Event ThisEvent) {
    uint8_t makeTransition = FALSE; // use to flag transition
    RunningSubHSMState_t nextState; // <- change type to correct enum

    ES_Tattle(); // trace call stack

    switch (CurrentState) {
        case InitPSubState: // If current state is initial Psedudo State
            if (ThisEvent.EventType == ES_INIT)// only respond to ES_Init
            {
                nextState = Running;
                makeTransition = TRUE;
                ThisEvent.EventType = ES_NO_EVENT;
            }
            break;

        case Running: // in the first state, replace this with correct names

            switch (ThisEvent.EventType) {

                case ES_ENTRY: // only respond to ES_Init
                    Roach_RightMtrSpeed(100);
                    Roach_LeftMtrSpeed(100);
                    ThisEvent.EventType = ES_NO_EVENT;
                    ES_Timer_InitTimer(Dance_Timer, 5000);

                    break;
                case BUMPED:
                    if (ThisEvent.EventParam == 1) {
                        nextState = FrontLeftBumper;
                        makeTransition = TRUE;
                        ThisEvent.EventType = ES_NO_EVENT;
                        break;
                    }
                    if (ThisEvent.EventParam == 2) {
                        nextState = FrontRightBumper;
                        makeTransition = TRUE;
                        ThisEvent.EventType = ES_NO_EVENT;
                        break;
                    }
                    if (ThisEvent.EventParam == 4) {
                        nextState = RearLeftBumper;
                        makeTransition = TRUE;
                        ThisEvent.EventType = ES_NO_EVENT;
                        break;
                    }
                    if (ThisEvent.EventParam == 8) {
                        nextState = RearRightBumper;
                        makeTransition = TRUE;
                        ThisEvent.EventType = ES_NO_EVENT;
                        break;
                    }
                    if (ThisEvent.EventParam == 3) {
                        nextState = FrontBumpers;
                        makeTransition = TRUE;
                        ThisEvent.EventType = ES_NO_EVENT;
                    }
                    if (ThisEvent.EventParam == 0xC) {
                        nextState = RearBumpers;
                        makeTransition = TRUE;
                        ThisEvent.EventType = ES_NO_EVENT;
                    }
                    break;
                case ES_EXIT:
                    ES_Timer_StopTimer(2);
                    ES_Timer_StopTimer(3);
                    ES_Timer_StopTimer(4);
                    ES_Timer_StopTimer(5);
                    ES_Timer_StopTimer(6);
                    ES_Timer_StopTimer(7);
                    break;

                default: // all unhandled events pass the event back up to the next level
                    break;
            }
            break;

        case FrontLeftBumper:

            switch (ThisEvent.EventType) {

                case ES_ENTRY:
                    Roach_RightMtrSpeed(-100);
                    Roach_LeftMtrSpeed(-50);
                    ThisEvent.EventType = ES_NO_EVENT;
                    ES_Timer_InitTimer(FrontLeftBumperTimer, 2000);
                    ES_Timer_StopTimer(3);
                    ES_Timer_StopTimer(4);
                    ES_Timer_StopTimer(5);
                    ES_Timer_StopTimer(6);
                    ES_Timer_StopTimer(7);
                    break;
                    break;
                case ES_TIMEOUT:
                    if (ThisEvent.EventParam == FrontLeftBumperTimer) {
                        nextState = Running;
                        makeTransition = TRUE;
                        ThisEvent.EventType = ES_NO_EVENT;
                    }

                case BUMPED:
                    if (ThisEvent.EventParam == 1) {
                        nextState = FrontLeftBumper;
                        makeTransition = TRUE;
                        ThisEvent.EventType = ES_NO_EVENT;
                        break;
                    }
                    if (ThisEvent.EventParam == 2) {
                        nextState = FrontRightBumper;
                        makeTransition = TRUE;
                        ThisEvent.EventType = ES_NO_EVENT;
                        break;
                    }
                    if (ThisEvent.EventParam == 4) {
                        nextState = RearLeftBumper;
                        makeTransition = TRUE;
                        ThisEvent.EventType = ES_NO_EVENT;
                        break;
                    }
                    if (ThisEvent.EventParam == 8) {
                        nextState = RearRightBumper;
                        makeTransition = TRUE;
                        ThisEvent.EventType = ES_NO_EVENT;
                        break;
                    }
                    if (ThisEvent.EventParam == 3) {
                        nextState = FrontBumpers;
                        makeTransition = TRUE;
                        ThisEvent.EventType = ES_NO_EVENT;
                    }
                    if (ThisEvent.EventParam == 0xC) {
                        nextState = RearBumpers;
                        makeTransition = TRUE;
                        ThisEvent.EventType = ES_NO_EVENT;
                    }
                    break;
                case ES_EXIT:
                    ES_Timer_StopTimer(FrontLeftBumperTimer);
                    break;
                case ES_NO_EVENT:
                    break;
                default:
                    break;
            }
            break;

        case FrontRightBumper:
            switch (ThisEvent.EventType) {
                case ES_ENTRY:
                    Roach_RightMtrSpeed(-50);
                    Roach_LeftMtrSpeed(-100);
                    ThisEvent.EventType = ES_NO_EVENT;
                    ES_Timer_InitTimer(FrontRightBumperTimer, 2000);
                    ES_Timer_StopTimer(3);
                    ES_Timer_StopTimer(4);
                    ES_Timer_StopTimer(5);
                    ES_Timer_StopTimer(6);
                    ES_Timer_StopTimer(7);
                    break;
                case ES_TIMEOUT:
                    if (ThisEvent.EventParam == FrontRightBumperTimer) {
                        nextState = Running;
                        makeTransition = TRUE;
                        ThisEvent.EventType = ES_NO_EVENT;
                    }

                case BUMPED:
                    if (ThisEvent.EventParam == 1) {
                        nextState = FrontLeftBumper;
                        makeTransition = TRUE;
                        ThisEvent.EventType = ES_NO_EVENT;
                        break;
                    }
                    if (ThisEvent.EventParam == 2) {
                        nextState = FrontRightBumper;
                        makeTransition = TRUE;
                        ThisEvent.EventType = ES_NO_EVENT;
                        break;
                    }
                    if (ThisEvent.EventParam == 4) {
                        nextState = RearLeftBumper;
                        makeTransition = TRUE;
                        ThisEvent.EventType = ES_NO_EVENT;
                        break;
                    }
                    if (ThisEvent.EventParam == 8) {
                        nextState = RearRightBumper;
                        makeTransition = TRUE;
                        ThisEvent.EventType = ES_NO_EVENT;
                        break;
                    }
                    if (ThisEvent.EventParam == 3) {
                        nextState = FrontBumpers;
                        makeTransition = TRUE;
                        ThisEvent.EventType = ES_NO_EVENT;
                    }
                    if (ThisEvent.EventParam == 0xC) {
                        nextState = RearBumpers;
                        makeTransition = TRUE;
                        ThisEvent.EventType = ES_NO_EVENT;
                    }
                    break;
                case ES_EXIT:
                    ES_Timer_StopTimer(FrontRightBumperTimer);
                    break;
                case ES_NO_EVENT:
                    break;
                default:
                    break;
            }
            break;

        case RearLeftBumper:

            switch (ThisEvent.EventType) {

                case ES_ENTRY:
                    Roach_RightMtrSpeed(40);
                    Roach_LeftMtrSpeed(100);
                    ThisEvent.EventType = ES_NO_EVENT;
                    ES_Timer_InitTimer(RearLeftBumperTimer, 2000);
                    ES_Timer_StopTimer(3);
                    ES_Timer_StopTimer(4);
                    ES_Timer_StopTimer(5);
                    ES_Timer_StopTimer(6);
                    ES_Timer_StopTimer(7);
                    break;
                case ES_TIMEOUT:
                    if (ThisEvent.EventParam == RearLeftBumperTimer) {
                        nextState = Running;
                        makeTransition = TRUE;
                        ThisEvent.EventType = ES_NO_EVENT;
                    }

                case BUMPED:
                    if (ThisEvent.EventParam == 1) {
                        nextState = FrontLeftBumper;
                        makeTransition = TRUE;
                        ThisEvent.EventType = ES_NO_EVENT;
                        break;
                    }
                    if (ThisEvent.EventParam == 2) {
                        nextState = FrontRightBumper;
                        makeTransition = TRUE;
                        ThisEvent.EventType = ES_NO_EVENT;
                        break;
                    }
                    if (ThisEvent.EventParam == 4) {
                        nextState = RearLeftBumper;
                        makeTransition = TRUE;
                        ThisEvent.EventType = ES_NO_EVENT;
                        break;
                    }
                    if (ThisEvent.EventParam == 8) {
                        nextState = RearRightBumper;
                        makeTransition = TRUE;
                        ThisEvent.EventType = ES_NO_EVENT;
                        break;
                    }
                    if (ThisEvent.EventParam == 3) {
                        nextState = FrontBumpers;
                        makeTransition = TRUE;
                        ThisEvent.EventType = ES_NO_EVENT;
                    }
                    if (ThisEvent.EventParam == 0xC) {
                        nextState = RearBumpers;
                        makeTransition = TRUE;
                        ThisEvent.EventType = ES_NO_EVENT;
                    }
                    break;
                case ES_EXIT:
                    ES_Timer_StopTimer(RearLeftBumperTimer);
                    break;
                case ES_NO_EVENT:
                    break;
                default:
                    break;
            }
            break;

        case RearRightBumper:

            switch (ThisEvent.EventType) {

                case ES_ENTRY:
                    Roach_RightMtrSpeed(50);
                    Roach_LeftMtrSpeed(100);
                    ThisEvent.EventType = ES_NO_EVENT;
                    ES_Timer_InitTimer(RearRightBumperTimer, 2000);
                    ES_Timer_StopTimer(3);
                    ES_Timer_StopTimer(4);
                    ES_Timer_StopTimer(5);
                    ES_Timer_StopTimer(6);
                    ES_Timer_StopTimer(7);
                    break;
                case ES_TIMEOUT:
                    if (ThisEvent.EventParam == RearRightBumperTimer) {
                        nextState = Running;
                        makeTransition = TRUE;
                        ThisEvent.EventType = ES_NO_EVENT;
                    }

                case BUMPED:
                    if (ThisEvent.EventParam == 1) {
                        nextState = FrontLeftBumper;
                        makeTransition = TRUE;
                        ThisEvent.EventType = ES_NO_EVENT;
                        break;
                    }
                    if (ThisEvent.EventParam == 2) {
                        nextState = FrontRightBumper;
                        makeTransition = TRUE;
                        ThisEvent.EventType = ES_NO_EVENT;
                        break;
                    }
                    if (ThisEvent.EventParam == 4) {
                        nextState = RearLeftBumper;
                        makeTransition = TRUE;
                        ThisEvent.EventType = ES_NO_EVENT;
                        break;
                    }
                    if (ThisEvent.EventParam == 8) {
                        nextState = RearRightBumper;
                        makeTransition = TRUE;
                        ThisEvent.EventType = ES_NO_EVENT;
                        break;
                    }
                    if (ThisEvent.EventParam == 3) {
                        nextState = FrontBumpers;
                        makeTransition = TRUE;
                        ThisEvent.EventType = ES_NO_EVENT;
                    }
                    if (ThisEvent.EventParam == 0xC) {
                        nextState = RearBumpers;
                        makeTransition = TRUE;
                        ThisEvent.EventType = ES_NO_EVENT;
                    }
                    break;
                case ES_EXIT:
                    ES_Timer_StopTimer(RearRightBumperTimer);
                    break;
                case ES_NO_EVENT:
                    break;
                default:
                    break;
            }
            break;

        case FrontBumpers:

            switch (ThisEvent.EventType) {

                case ES_ENTRY:
                    Roach_RightMtrSpeed(-100);
                    Roach_LeftMtrSpeed(-50);
                    ThisEvent.EventType = ES_NO_EVENT;
                    ES_Timer_InitTimer(FrontBumpersTimer, 2000);
                    ES_Timer_StopTimer(3);
                    ES_Timer_StopTimer(4);
                    ES_Timer_StopTimer(5);
                    ES_Timer_StopTimer(6);
                    ES_Timer_StopTimer(7);
                    break;
                case ES_TIMEOUT:
                    if (ThisEvent.EventParam == FrontBumpersTimer) {
                        nextState = Running;
                        makeTransition = TRUE;
                        ThisEvent.EventType = ES_NO_EVENT;
                    }

                case BUMPED:
                    if (ThisEvent.EventParam == 1) {
                        nextState = FrontLeftBumper;
                        makeTransition = TRUE;
                        ThisEvent.EventType = ES_NO_EVENT;
                        break;
                    }
                    if (ThisEvent.EventParam == 2) {
                        nextState = FrontRightBumper;
                        makeTransition = TRUE;
                        ThisEvent.EventType = ES_NO_EVENT;
                        break;
                    }
                    if (ThisEvent.EventParam == 4) {
                        nextState = RearLeftBumper;
                        makeTransition = TRUE;
                        ThisEvent.EventType = ES_NO_EVENT;
                        break;
                    }
                    if (ThisEvent.EventParam == 8) {
                        nextState = RearRightBumper;
                        makeTransition = TRUE;
                        ThisEvent.EventType = ES_NO_EVENT;
                        break;
                    }
                    if (ThisEvent.EventParam == 3) {
                        nextState = FrontBumpers;
                        makeTransition = TRUE;
                        ThisEvent.EventType = ES_NO_EVENT;
                    }
                    if (ThisEvent.EventParam == 0xC) {
                        nextState = RearBumpers;
                        makeTransition = TRUE;
                        ThisEvent.EventType = ES_NO_EVENT;
                    }
                    break;
                case ES_EXIT:
                    ES_Timer_StopTimer(FrontBumpersTimer);
                    break;
                case ES_NO_EVENT:
                    break;
                default:
                    break;
            }
            break;
        case RearBumpers:

            switch (ThisEvent.EventType) {

                case ES_ENTRY:
                    Roach_RightMtrSpeed(100);
                    Roach_LeftMtrSpeed(100);
                    ThisEvent.EventType = ES_NO_EVENT;
                    ES_Timer_InitTimer(RearBumpersTimer, 2000);
                    ES_Timer_StopTimer(3);
                    ES_Timer_StopTimer(4);
                    ES_Timer_StopTimer(5);
                    ES_Timer_StopTimer(6);
                    ES_Timer_StopTimer(7);
                    break;
                case ES_TIMEOUT:
                    if (ThisEvent.EventParam == RearBumpersTimer) {
                        nextState = Running;
                        makeTransition = TRUE;
                        ThisEvent.EventType = ES_NO_EVENT;
                    }
                case BUMPED:
                    if (ThisEvent.EventParam == 1) {
                        nextState = FrontLeftBumper;
                        makeTransition = TRUE;
                        ThisEvent.EventType = ES_NO_EVENT;
                        break;
                    }
                    if (ThisEvent.EventParam == 2) {
                        nextState = FrontRightBumper;
                        makeTransition = TRUE;
                        ThisEvent.EventType = ES_NO_EVENT;
                        break;
                    }
                    if (ThisEvent.EventParam == 4) {
                        nextState = RearLeftBumper;
                        makeTransition = TRUE;
                        ThisEvent.EventType = ES_NO_EVENT;
                        break;
                    }
                    if (ThisEvent.EventParam == 8) {
                        nextState = RearRightBumper;
                        makeTransition = TRUE;
                        ThisEvent.EventType = ES_NO_EVENT;
                        break;
                    }
                    if (ThisEvent.EventParam == 3) {
                        nextState = FrontBumpers;
                        makeTransition = TRUE;
                        ThisEvent.EventType = ES_NO_EVENT;
                    }
                    if (ThisEvent.EventParam == 0xC) {
                        nextState = RearBumpers;
                        makeTransition = TRUE;
                        ThisEvent.EventType = ES_NO_EVENT;
                    }
                    break;
                case ES_EXIT:
                    ES_Timer_StopTimer(RearBumpersTimer);
                    break;
                case ES_NO_EVENT:
                    break;
                default:
                    break;
            }
            break;

        default: // all unhandled states fall into here
            break;
    } // end switch on Current State

    if (makeTransition == TRUE) { // making a state transition, send EXIT and ENTRY
        // recursively call the current state with an exit event
        RunRunningSubHSM(EXIT_EVENT); // <- rename to your own Run function
        CurrentState = nextState;
        RunRunningSubHSM(ENTRY_EVENT); // <- rename to your own Run function
    }

    ES_Tail(); // trace call stack end
    return ThisEvent;
}


/*******************************************************************************
 * PRIVATE FUNCTIONS                                                           *
 ******************************************************************************/

