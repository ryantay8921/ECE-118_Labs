#
# Generated Makefile - do not edit!
#
# Edit the Makefile in the project folder instead (../Makefile). Each target
# has a -pre and a -post target defined where you can add customized code.
#
# This makefile implements configuration specific macros and targets.


# Include project Makefile
ifeq "${IGNORE_LOCAL}" "TRUE"
# do not include local makefile. User is passing all local related variables already
else
include Makefile
# Include makefile containing local settings
ifeq "$(wildcard nbproject/Makefile-local-default.mk)" "nbproject/Makefile-local-default.mk"
include nbproject/Makefile-local-default.mk
endif
endif

# Environment
MKDIR=gnumkdir -p
RM=rm -f 
MV=mv 
CP=cp 

# Macros
CND_CONF=default
ifeq ($(TYPE_IMAGE), DEBUG_RUN)
IMAGE_TYPE=debug
OUTPUT_SUFFIX=elf
DEBUGGABLE_SUFFIX=elf
FINAL_IMAGE=${DISTDIR}/Lab0_Roach.X.${IMAGE_TYPE}.${OUTPUT_SUFFIX}
else
IMAGE_TYPE=production
OUTPUT_SUFFIX=hex
DEBUGGABLE_SUFFIX=elf
FINAL_IMAGE=${DISTDIR}/Lab0_Roach.X.${IMAGE_TYPE}.${OUTPUT_SUFFIX}
endif

ifeq ($(COMPARE_BUILD), true)
COMPARISON_BUILD=-mafrlcsj
else
COMPARISON_BUILD=
endif

ifdef SUB_IMAGE_ADDRESS

else
SUB_IMAGE_ADDRESS_COMMAND=
endif

# Object Directory
OBJECTDIR=build/${CND_CONF}/${IMAGE_TYPE}

# Distribution Directory
DISTDIR=dist/${CND_CONF}/${IMAGE_TYPE}

# Source Files Quoted if spaced
SOURCEFILES_QUOTED_IF_SPACED=C:/Users/ryctaylo/Desktop/ECE118_Lab0/Lab0_Roach.X/ES_CheckEvents.c C:/Users/ryctaylo/Desktop/ECE118_Lab0/Lab0_Roach.X/ES_Framework.c C:/Users/ryctaylo/Desktop/ECE118_Lab0/Lab0_Roach.X/ES_KeyboardInput.c C:/Users/ryctaylo/Desktop/ECE118_Lab0/Lab0_Roach.X/ES_PostList.c C:/Users/ryctaylo/Desktop/ECE118_Lab0/Lab0_Roach.X/ES_Queue.c C:/Users/ryctaylo/Desktop/ECE118_Lab0/Lab0_Roach.X/ES_TattleTale.c C:/Users/ryctaylo/Desktop/ECE118_Lab0/Lab0_Roach.X/ES_Timers.c C:/Users/ryctaylo/Desktop/ECE118_Lab0/Lab0_Roach.X/IO_Ports.c C:/Users/ryctaylo/Desktop/ECE118_Lab0/Lab0_Roach.X/LED.c C:/Users/ryctaylo/Desktop/ECE118_Lab0/Lab0_Roach.X/RC_Servo.c C:/Users/ryctaylo/Desktop/ECE118_Lab0/Lab0_Roach.X/pwm.c C:/Users/ryctaylo/Desktop/ECE118_Lab0/Lab0_Roach.X/roach.c C:/Users/ryctaylo/Desktop/ECE118_Lab0/Lab0_Roach.X/timers.c C:/ECE118/src/AD.c C:/ECE118/src/BOARD.c C:/ECE118/src/serial.c C:/Users/ryctaylo/Desktop/ECE118_Lab0/Lab0_Roach.X/TemplateES_Main.c C:/Users/ryctaylo/Desktop/ECE118_Lab0/Lab0_Roach.X/TemplateEventChecker.c C:/Users/ryctaylo/Desktop/ECE118_Lab0/Lab0_Roach.X/TemplateFSM.c C:/Users/ryctaylo/Desktop/ECE118_Lab0/Lab0_Roach.X/TemplateHSM.c C:/Users/ryctaylo/Desktop/ECE118_Lab0/Lab0_Roach.X/TemplateService.c C:/Users/ryctaylo/Desktop/ECE118_Lab0/Lab0_Roach.X/TemplateSubHSM.c ../../ECE118Lab0/Part8.X/HidingSubHSM.c RunningSubHSM.c

# Object Files Quoted if spaced
OBJECTFILES_QUOTED_IF_SPACED=${OBJECTDIR}/_ext/2010195215/ES_CheckEvents.o ${OBJECTDIR}/_ext/2010195215/ES_Framework.o ${OBJECTDIR}/_ext/2010195215/ES_KeyboardInput.o ${OBJECTDIR}/_ext/2010195215/ES_PostList.o ${OBJECTDIR}/_ext/2010195215/ES_Queue.o ${OBJECTDIR}/_ext/2010195215/ES_TattleTale.o ${OBJECTDIR}/_ext/2010195215/ES_Timers.o ${OBJECTDIR}/_ext/2010195215/IO_Ports.o ${OBJECTDIR}/_ext/2010195215/LED.o ${OBJECTDIR}/_ext/2010195215/RC_Servo.o ${OBJECTDIR}/_ext/2010195215/pwm.o ${OBJECTDIR}/_ext/2010195215/roach.o ${OBJECTDIR}/_ext/2010195215/timers.o ${OBJECTDIR}/_ext/1975241074/AD.o ${OBJECTDIR}/_ext/1975241074/BOARD.o ${OBJECTDIR}/_ext/1975241074/serial.o ${OBJECTDIR}/_ext/2010195215/TemplateES_Main.o ${OBJECTDIR}/_ext/2010195215/TemplateEventChecker.o ${OBJECTDIR}/_ext/2010195215/TemplateFSM.o ${OBJECTDIR}/_ext/2010195215/TemplateHSM.o ${OBJECTDIR}/_ext/2010195215/TemplateService.o ${OBJECTDIR}/_ext/2010195215/TemplateSubHSM.o ${OBJECTDIR}/_ext/1100082444/HidingSubHSM.o ${OBJECTDIR}/RunningSubHSM.o
POSSIBLE_DEPFILES=${OBJECTDIR}/_ext/2010195215/ES_CheckEvents.o.d ${OBJECTDIR}/_ext/2010195215/ES_Framework.o.d ${OBJECTDIR}/_ext/2010195215/ES_KeyboardInput.o.d ${OBJECTDIR}/_ext/2010195215/ES_PostList.o.d ${OBJECTDIR}/_ext/2010195215/ES_Queue.o.d ${OBJECTDIR}/_ext/2010195215/ES_TattleTale.o.d ${OBJECTDIR}/_ext/2010195215/ES_Timers.o.d ${OBJECTDIR}/_ext/2010195215/IO_Ports.o.d ${OBJECTDIR}/_ext/2010195215/LED.o.d ${OBJECTDIR}/_ext/2010195215/RC_Servo.o.d ${OBJECTDIR}/_ext/2010195215/pwm.o.d ${OBJECTDIR}/_ext/2010195215/roach.o.d ${OBJECTDIR}/_ext/2010195215/timers.o.d ${OBJECTDIR}/_ext/1975241074/AD.o.d ${OBJECTDIR}/_ext/1975241074/BOARD.o.d ${OBJECTDIR}/_ext/1975241074/serial.o.d ${OBJECTDIR}/_ext/2010195215/TemplateES_Main.o.d ${OBJECTDIR}/_ext/2010195215/TemplateEventChecker.o.d ${OBJECTDIR}/_ext/2010195215/TemplateFSM.o.d ${OBJECTDIR}/_ext/2010195215/TemplateHSM.o.d ${OBJECTDIR}/_ext/2010195215/TemplateService.o.d ${OBJECTDIR}/_ext/2010195215/TemplateSubHSM.o.d ${OBJECTDIR}/_ext/1100082444/HidingSubHSM.o.d ${OBJECTDIR}/RunningSubHSM.o.d

# Object Files
OBJECTFILES=${OBJECTDIR}/_ext/2010195215/ES_CheckEvents.o ${OBJECTDIR}/_ext/2010195215/ES_Framework.o ${OBJECTDIR}/_ext/2010195215/ES_KeyboardInput.o ${OBJECTDIR}/_ext/2010195215/ES_PostList.o ${OBJECTDIR}/_ext/2010195215/ES_Queue.o ${OBJECTDIR}/_ext/2010195215/ES_TattleTale.o ${OBJECTDIR}/_ext/2010195215/ES_Timers.o ${OBJECTDIR}/_ext/2010195215/IO_Ports.o ${OBJECTDIR}/_ext/2010195215/LED.o ${OBJECTDIR}/_ext/2010195215/RC_Servo.o ${OBJECTDIR}/_ext/2010195215/pwm.o ${OBJECTDIR}/_ext/2010195215/roach.o ${OBJECTDIR}/_ext/2010195215/timers.o ${OBJECTDIR}/_ext/1975241074/AD.o ${OBJECTDIR}/_ext/1975241074/BOARD.o ${OBJECTDIR}/_ext/1975241074/serial.o ${OBJECTDIR}/_ext/2010195215/TemplateES_Main.o ${OBJECTDIR}/_ext/2010195215/TemplateEventChecker.o ${OBJECTDIR}/_ext/2010195215/TemplateFSM.o ${OBJECTDIR}/_ext/2010195215/TemplateHSM.o ${OBJECTDIR}/_ext/2010195215/TemplateService.o ${OBJECTDIR}/_ext/2010195215/TemplateSubHSM.o ${OBJECTDIR}/_ext/1100082444/HidingSubHSM.o ${OBJECTDIR}/RunningSubHSM.o

# Source Files
SOURCEFILES=C:/Users/ryctaylo/Desktop/ECE118_Lab0/Lab0_Roach.X/ES_CheckEvents.c C:/Users/ryctaylo/Desktop/ECE118_Lab0/Lab0_Roach.X/ES_Framework.c C:/Users/ryctaylo/Desktop/ECE118_Lab0/Lab0_Roach.X/ES_KeyboardInput.c C:/Users/ryctaylo/Desktop/ECE118_Lab0/Lab0_Roach.X/ES_PostList.c C:/Users/ryctaylo/Desktop/ECE118_Lab0/Lab0_Roach.X/ES_Queue.c C:/Users/ryctaylo/Desktop/ECE118_Lab0/Lab0_Roach.X/ES_TattleTale.c C:/Users/ryctaylo/Desktop/ECE118_Lab0/Lab0_Roach.X/ES_Timers.c C:/Users/ryctaylo/Desktop/ECE118_Lab0/Lab0_Roach.X/IO_Ports.c C:/Users/ryctaylo/Desktop/ECE118_Lab0/Lab0_Roach.X/LED.c C:/Users/ryctaylo/Desktop/ECE118_Lab0/Lab0_Roach.X/RC_Servo.c C:/Users/ryctaylo/Desktop/ECE118_Lab0/Lab0_Roach.X/pwm.c C:/Users/ryctaylo/Desktop/ECE118_Lab0/Lab0_Roach.X/roach.c C:/Users/ryctaylo/Desktop/ECE118_Lab0/Lab0_Roach.X/timers.c C:/ECE118/src/AD.c C:/ECE118/src/BOARD.c C:/ECE118/src/serial.c C:/Users/ryctaylo/Desktop/ECE118_Lab0/Lab0_Roach.X/TemplateES_Main.c C:/Users/ryctaylo/Desktop/ECE118_Lab0/Lab0_Roach.X/TemplateEventChecker.c C:/Users/ryctaylo/Desktop/ECE118_Lab0/Lab0_Roach.X/TemplateFSM.c C:/Users/ryctaylo/Desktop/ECE118_Lab0/Lab0_Roach.X/TemplateHSM.c C:/Users/ryctaylo/Desktop/ECE118_Lab0/Lab0_Roach.X/TemplateService.c C:/Users/ryctaylo/Desktop/ECE118_Lab0/Lab0_Roach.X/TemplateSubHSM.c ../../ECE118Lab0/Part8.X/HidingSubHSM.c RunningSubHSM.c



CFLAGS=
ASFLAGS=
LDLIBSOPTIONS=

############# Tool locations ##########################################
# If you copy a project from one host to another, the path where the  #
# compiler is installed may be different.                             #
# If you open this project with MPLAB X in the new host, this         #
# makefile will be regenerated and the paths will be corrected.       #
#######################################################################
# fixDeps replaces a bunch of sed/cat/printf statements that slow down the build
FIXDEPS=fixDeps

# The following macros may be used in the pre and post step lines
_/_=\\
ShExtension=.bat
Device=PIC32MX320F128H
ProjectDir="C:\Users\ryctaylo\Desktop\ECE118_Lab0\Lab0_Roach.X"
ProjectName=Lab0_Roach
ConfName=default
ImagePath="${DISTDIR}\Lab0_Roach.X.${IMAGE_TYPE}.${OUTPUT_SUFFIX}"
ImageDir="${DISTDIR}"
ImageName="Lab0_Roach.X.${IMAGE_TYPE}.${OUTPUT_SUFFIX}"
ifeq ($(TYPE_IMAGE), DEBUG_RUN)
IsDebug="true"
else
IsDebug="false"
endif

.build-conf:  .pre ${BUILD_SUBPROJECTS}
ifneq ($(INFORMATION_MESSAGE), )
	@echo $(INFORMATION_MESSAGE)
endif
	${MAKE}  -f nbproject/Makefile-default.mk ${DISTDIR}/Lab0_Roach.X.${IMAGE_TYPE}.${OUTPUT_SUFFIX}

MP_PROCESSOR_OPTION=32MX320F128H
MP_LINKER_FILE_OPTION=,--script="C:\Users\ryctaylo\Desktop\ECE118_Lab0\Lab0_Roach.X\bootloader320.ld"
# ------------------------------------------------------------------------------------
# Rules for buildStep: assemble
ifeq ($(TYPE_IMAGE), DEBUG_RUN)
else
endif

# ------------------------------------------------------------------------------------
# Rules for buildStep: assembleWithPreprocess
ifeq ($(TYPE_IMAGE), DEBUG_RUN)
else
endif

# ------------------------------------------------------------------------------------
# Rules for buildStep: compile
ifeq ($(TYPE_IMAGE), DEBUG_RUN)
${OBJECTDIR}/_ext/2010195215/ES_CheckEvents.o: C:/Users/ryctaylo/Desktop/ECE118_Lab0/Lab0_Roach.X/ES_CheckEvents.c  .generated_files/flags/default/78d9e05b00f5559092abfbad272fc6da2cf08bd6 .generated_files/flags/default/5c6b98b8923ce30ee24d180da03fe6585119c89b
	@${MKDIR} "${OBJECTDIR}/_ext/2010195215" 
	@${RM} ${OBJECTDIR}/_ext/2010195215/ES_CheckEvents.o.d 
	@${RM} ${OBJECTDIR}/_ext/2010195215/ES_CheckEvents.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG   -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -fno-common -I"." -MP -MMD -MF "${OBJECTDIR}/_ext/2010195215/ES_CheckEvents.o.d" -o ${OBJECTDIR}/_ext/2010195215/ES_CheckEvents.o C:/Users/ryctaylo/Desktop/ECE118_Lab0/Lab0_Roach.X/ES_CheckEvents.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/2010195215/ES_Framework.o: C:/Users/ryctaylo/Desktop/ECE118_Lab0/Lab0_Roach.X/ES_Framework.c  .generated_files/flags/default/16d8f8752c7925b8579d45f2695eac859d23e7df .generated_files/flags/default/5c6b98b8923ce30ee24d180da03fe6585119c89b
	@${MKDIR} "${OBJECTDIR}/_ext/2010195215" 
	@${RM} ${OBJECTDIR}/_ext/2010195215/ES_Framework.o.d 
	@${RM} ${OBJECTDIR}/_ext/2010195215/ES_Framework.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG   -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -fno-common -I"." -MP -MMD -MF "${OBJECTDIR}/_ext/2010195215/ES_Framework.o.d" -o ${OBJECTDIR}/_ext/2010195215/ES_Framework.o C:/Users/ryctaylo/Desktop/ECE118_Lab0/Lab0_Roach.X/ES_Framework.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/2010195215/ES_KeyboardInput.o: C:/Users/ryctaylo/Desktop/ECE118_Lab0/Lab0_Roach.X/ES_KeyboardInput.c  .generated_files/flags/default/e1a1df1b4ddcfd600b07f3d59f8abb3fa03ba7ae .generated_files/flags/default/5c6b98b8923ce30ee24d180da03fe6585119c89b
	@${MKDIR} "${OBJECTDIR}/_ext/2010195215" 
	@${RM} ${OBJECTDIR}/_ext/2010195215/ES_KeyboardInput.o.d 
	@${RM} ${OBJECTDIR}/_ext/2010195215/ES_KeyboardInput.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG   -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -fno-common -I"." -MP -MMD -MF "${OBJECTDIR}/_ext/2010195215/ES_KeyboardInput.o.d" -o ${OBJECTDIR}/_ext/2010195215/ES_KeyboardInput.o C:/Users/ryctaylo/Desktop/ECE118_Lab0/Lab0_Roach.X/ES_KeyboardInput.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/2010195215/ES_PostList.o: C:/Users/ryctaylo/Desktop/ECE118_Lab0/Lab0_Roach.X/ES_PostList.c  .generated_files/flags/default/fe7b249bba4c77706266b4544311204d5a3a3319 .generated_files/flags/default/5c6b98b8923ce30ee24d180da03fe6585119c89b
	@${MKDIR} "${OBJECTDIR}/_ext/2010195215" 
	@${RM} ${OBJECTDIR}/_ext/2010195215/ES_PostList.o.d 
	@${RM} ${OBJECTDIR}/_ext/2010195215/ES_PostList.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG   -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -fno-common -I"." -MP -MMD -MF "${OBJECTDIR}/_ext/2010195215/ES_PostList.o.d" -o ${OBJECTDIR}/_ext/2010195215/ES_PostList.o C:/Users/ryctaylo/Desktop/ECE118_Lab0/Lab0_Roach.X/ES_PostList.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/2010195215/ES_Queue.o: C:/Users/ryctaylo/Desktop/ECE118_Lab0/Lab0_Roach.X/ES_Queue.c  .generated_files/flags/default/35ee0d457bdef1b070a0055ac7346186afc8770c .generated_files/flags/default/5c6b98b8923ce30ee24d180da03fe6585119c89b
	@${MKDIR} "${OBJECTDIR}/_ext/2010195215" 
	@${RM} ${OBJECTDIR}/_ext/2010195215/ES_Queue.o.d 
	@${RM} ${OBJECTDIR}/_ext/2010195215/ES_Queue.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG   -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -fno-common -I"." -MP -MMD -MF "${OBJECTDIR}/_ext/2010195215/ES_Queue.o.d" -o ${OBJECTDIR}/_ext/2010195215/ES_Queue.o C:/Users/ryctaylo/Desktop/ECE118_Lab0/Lab0_Roach.X/ES_Queue.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/2010195215/ES_TattleTale.o: C:/Users/ryctaylo/Desktop/ECE118_Lab0/Lab0_Roach.X/ES_TattleTale.c  .generated_files/flags/default/fd16d84969d0ecc8968a521b2be86d769deaf37b .generated_files/flags/default/5c6b98b8923ce30ee24d180da03fe6585119c89b
	@${MKDIR} "${OBJECTDIR}/_ext/2010195215" 
	@${RM} ${OBJECTDIR}/_ext/2010195215/ES_TattleTale.o.d 
	@${RM} ${OBJECTDIR}/_ext/2010195215/ES_TattleTale.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG   -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -fno-common -I"." -MP -MMD -MF "${OBJECTDIR}/_ext/2010195215/ES_TattleTale.o.d" -o ${OBJECTDIR}/_ext/2010195215/ES_TattleTale.o C:/Users/ryctaylo/Desktop/ECE118_Lab0/Lab0_Roach.X/ES_TattleTale.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/2010195215/ES_Timers.o: C:/Users/ryctaylo/Desktop/ECE118_Lab0/Lab0_Roach.X/ES_Timers.c  .generated_files/flags/default/aed2f2ea055de0bca624ea837e62cbf71e7fc8a5 .generated_files/flags/default/5c6b98b8923ce30ee24d180da03fe6585119c89b
	@${MKDIR} "${OBJECTDIR}/_ext/2010195215" 
	@${RM} ${OBJECTDIR}/_ext/2010195215/ES_Timers.o.d 
	@${RM} ${OBJECTDIR}/_ext/2010195215/ES_Timers.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG   -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -fno-common -I"." -MP -MMD -MF "${OBJECTDIR}/_ext/2010195215/ES_Timers.o.d" -o ${OBJECTDIR}/_ext/2010195215/ES_Timers.o C:/Users/ryctaylo/Desktop/ECE118_Lab0/Lab0_Roach.X/ES_Timers.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/2010195215/IO_Ports.o: C:/Users/ryctaylo/Desktop/ECE118_Lab0/Lab0_Roach.X/IO_Ports.c  .generated_files/flags/default/cc87ae8df41c22c459c0d3551b2512b64fd17e1 .generated_files/flags/default/5c6b98b8923ce30ee24d180da03fe6585119c89b
	@${MKDIR} "${OBJECTDIR}/_ext/2010195215" 
	@${RM} ${OBJECTDIR}/_ext/2010195215/IO_Ports.o.d 
	@${RM} ${OBJECTDIR}/_ext/2010195215/IO_Ports.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG   -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -fno-common -I"." -MP -MMD -MF "${OBJECTDIR}/_ext/2010195215/IO_Ports.o.d" -o ${OBJECTDIR}/_ext/2010195215/IO_Ports.o C:/Users/ryctaylo/Desktop/ECE118_Lab0/Lab0_Roach.X/IO_Ports.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/2010195215/LED.o: C:/Users/ryctaylo/Desktop/ECE118_Lab0/Lab0_Roach.X/LED.c  .generated_files/flags/default/f05ef5e3b4a61aebb1da4f2f3c33489a2ff70e1f .generated_files/flags/default/5c6b98b8923ce30ee24d180da03fe6585119c89b
	@${MKDIR} "${OBJECTDIR}/_ext/2010195215" 
	@${RM} ${OBJECTDIR}/_ext/2010195215/LED.o.d 
	@${RM} ${OBJECTDIR}/_ext/2010195215/LED.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG   -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -fno-common -I"." -MP -MMD -MF "${OBJECTDIR}/_ext/2010195215/LED.o.d" -o ${OBJECTDIR}/_ext/2010195215/LED.o C:/Users/ryctaylo/Desktop/ECE118_Lab0/Lab0_Roach.X/LED.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/2010195215/RC_Servo.o: C:/Users/ryctaylo/Desktop/ECE118_Lab0/Lab0_Roach.X/RC_Servo.c  .generated_files/flags/default/6d649d4052b0de20101d0dbb912c40e1e5c74c81 .generated_files/flags/default/5c6b98b8923ce30ee24d180da03fe6585119c89b
	@${MKDIR} "${OBJECTDIR}/_ext/2010195215" 
	@${RM} ${OBJECTDIR}/_ext/2010195215/RC_Servo.o.d 
	@${RM} ${OBJECTDIR}/_ext/2010195215/RC_Servo.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG   -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -fno-common -I"." -MP -MMD -MF "${OBJECTDIR}/_ext/2010195215/RC_Servo.o.d" -o ${OBJECTDIR}/_ext/2010195215/RC_Servo.o C:/Users/ryctaylo/Desktop/ECE118_Lab0/Lab0_Roach.X/RC_Servo.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/2010195215/pwm.o: C:/Users/ryctaylo/Desktop/ECE118_Lab0/Lab0_Roach.X/pwm.c  .generated_files/flags/default/52dc5dc1bdc9aefab2e0771d16def7f5eae4097c .generated_files/flags/default/5c6b98b8923ce30ee24d180da03fe6585119c89b
	@${MKDIR} "${OBJECTDIR}/_ext/2010195215" 
	@${RM} ${OBJECTDIR}/_ext/2010195215/pwm.o.d 
	@${RM} ${OBJECTDIR}/_ext/2010195215/pwm.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG   -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -fno-common -I"." -MP -MMD -MF "${OBJECTDIR}/_ext/2010195215/pwm.o.d" -o ${OBJECTDIR}/_ext/2010195215/pwm.o C:/Users/ryctaylo/Desktop/ECE118_Lab0/Lab0_Roach.X/pwm.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/2010195215/roach.o: C:/Users/ryctaylo/Desktop/ECE118_Lab0/Lab0_Roach.X/roach.c  .generated_files/flags/default/7e86ca79387ecbf1a2c31c1c6ffc0b2e9e96a5fd .generated_files/flags/default/5c6b98b8923ce30ee24d180da03fe6585119c89b
	@${MKDIR} "${OBJECTDIR}/_ext/2010195215" 
	@${RM} ${OBJECTDIR}/_ext/2010195215/roach.o.d 
	@${RM} ${OBJECTDIR}/_ext/2010195215/roach.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG   -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -fno-common -I"." -MP -MMD -MF "${OBJECTDIR}/_ext/2010195215/roach.o.d" -o ${OBJECTDIR}/_ext/2010195215/roach.o C:/Users/ryctaylo/Desktop/ECE118_Lab0/Lab0_Roach.X/roach.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/2010195215/timers.o: C:/Users/ryctaylo/Desktop/ECE118_Lab0/Lab0_Roach.X/timers.c  .generated_files/flags/default/d2519ca0cb9872c852abd7655a94ef4171fbfea4 .generated_files/flags/default/5c6b98b8923ce30ee24d180da03fe6585119c89b
	@${MKDIR} "${OBJECTDIR}/_ext/2010195215" 
	@${RM} ${OBJECTDIR}/_ext/2010195215/timers.o.d 
	@${RM} ${OBJECTDIR}/_ext/2010195215/timers.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG   -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -fno-common -I"." -MP -MMD -MF "${OBJECTDIR}/_ext/2010195215/timers.o.d" -o ${OBJECTDIR}/_ext/2010195215/timers.o C:/Users/ryctaylo/Desktop/ECE118_Lab0/Lab0_Roach.X/timers.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/1975241074/AD.o: C:/ECE118/src/AD.c  .generated_files/flags/default/ab423639da5bbf04aefcd88e2ffeed91b5b082a1 .generated_files/flags/default/5c6b98b8923ce30ee24d180da03fe6585119c89b
	@${MKDIR} "${OBJECTDIR}/_ext/1975241074" 
	@${RM} ${OBJECTDIR}/_ext/1975241074/AD.o.d 
	@${RM} ${OBJECTDIR}/_ext/1975241074/AD.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG   -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -fno-common -I"." -MP -MMD -MF "${OBJECTDIR}/_ext/1975241074/AD.o.d" -o ${OBJECTDIR}/_ext/1975241074/AD.o C:/ECE118/src/AD.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/1975241074/BOARD.o: C:/ECE118/src/BOARD.c  .generated_files/flags/default/fdaf7f42d28a1dbc5ea8632e92298bdf97dc5b57 .generated_files/flags/default/5c6b98b8923ce30ee24d180da03fe6585119c89b
	@${MKDIR} "${OBJECTDIR}/_ext/1975241074" 
	@${RM} ${OBJECTDIR}/_ext/1975241074/BOARD.o.d 
	@${RM} ${OBJECTDIR}/_ext/1975241074/BOARD.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG   -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -fno-common -I"." -MP -MMD -MF "${OBJECTDIR}/_ext/1975241074/BOARD.o.d" -o ${OBJECTDIR}/_ext/1975241074/BOARD.o C:/ECE118/src/BOARD.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/1975241074/serial.o: C:/ECE118/src/serial.c  .generated_files/flags/default/7c262467789654be718b449b9acea63c86b6aedd .generated_files/flags/default/5c6b98b8923ce30ee24d180da03fe6585119c89b
	@${MKDIR} "${OBJECTDIR}/_ext/1975241074" 
	@${RM} ${OBJECTDIR}/_ext/1975241074/serial.o.d 
	@${RM} ${OBJECTDIR}/_ext/1975241074/serial.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG   -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -fno-common -I"." -MP -MMD -MF "${OBJECTDIR}/_ext/1975241074/serial.o.d" -o ${OBJECTDIR}/_ext/1975241074/serial.o C:/ECE118/src/serial.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/2010195215/TemplateES_Main.o: C:/Users/ryctaylo/Desktop/ECE118_Lab0/Lab0_Roach.X/TemplateES_Main.c  .generated_files/flags/default/1504a4061a4f50f83de371f983577ab8c6372346 .generated_files/flags/default/5c6b98b8923ce30ee24d180da03fe6585119c89b
	@${MKDIR} "${OBJECTDIR}/_ext/2010195215" 
	@${RM} ${OBJECTDIR}/_ext/2010195215/TemplateES_Main.o.d 
	@${RM} ${OBJECTDIR}/_ext/2010195215/TemplateES_Main.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG   -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -fno-common -I"." -MP -MMD -MF "${OBJECTDIR}/_ext/2010195215/TemplateES_Main.o.d" -o ${OBJECTDIR}/_ext/2010195215/TemplateES_Main.o C:/Users/ryctaylo/Desktop/ECE118_Lab0/Lab0_Roach.X/TemplateES_Main.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/2010195215/TemplateEventChecker.o: C:/Users/ryctaylo/Desktop/ECE118_Lab0/Lab0_Roach.X/TemplateEventChecker.c  .generated_files/flags/default/de6ae7dd32e231f475700f4beb2bde89fa30761b .generated_files/flags/default/5c6b98b8923ce30ee24d180da03fe6585119c89b
	@${MKDIR} "${OBJECTDIR}/_ext/2010195215" 
	@${RM} ${OBJECTDIR}/_ext/2010195215/TemplateEventChecker.o.d 
	@${RM} ${OBJECTDIR}/_ext/2010195215/TemplateEventChecker.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG   -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -fno-common -I"." -MP -MMD -MF "${OBJECTDIR}/_ext/2010195215/TemplateEventChecker.o.d" -o ${OBJECTDIR}/_ext/2010195215/TemplateEventChecker.o C:/Users/ryctaylo/Desktop/ECE118_Lab0/Lab0_Roach.X/TemplateEventChecker.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/2010195215/TemplateFSM.o: C:/Users/ryctaylo/Desktop/ECE118_Lab0/Lab0_Roach.X/TemplateFSM.c  .generated_files/flags/default/59532a3dbb730067d43d03092ce852a018f9ca43 .generated_files/flags/default/5c6b98b8923ce30ee24d180da03fe6585119c89b
	@${MKDIR} "${OBJECTDIR}/_ext/2010195215" 
	@${RM} ${OBJECTDIR}/_ext/2010195215/TemplateFSM.o.d 
	@${RM} ${OBJECTDIR}/_ext/2010195215/TemplateFSM.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG   -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -fno-common -I"." -MP -MMD -MF "${OBJECTDIR}/_ext/2010195215/TemplateFSM.o.d" -o ${OBJECTDIR}/_ext/2010195215/TemplateFSM.o C:/Users/ryctaylo/Desktop/ECE118_Lab0/Lab0_Roach.X/TemplateFSM.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/2010195215/TemplateHSM.o: C:/Users/ryctaylo/Desktop/ECE118_Lab0/Lab0_Roach.X/TemplateHSM.c  .generated_files/flags/default/a216d9e06320cf884f83cd676d4859f505d2c09d .generated_files/flags/default/5c6b98b8923ce30ee24d180da03fe6585119c89b
	@${MKDIR} "${OBJECTDIR}/_ext/2010195215" 
	@${RM} ${OBJECTDIR}/_ext/2010195215/TemplateHSM.o.d 
	@${RM} ${OBJECTDIR}/_ext/2010195215/TemplateHSM.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG   -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -fno-common -I"." -MP -MMD -MF "${OBJECTDIR}/_ext/2010195215/TemplateHSM.o.d" -o ${OBJECTDIR}/_ext/2010195215/TemplateHSM.o C:/Users/ryctaylo/Desktop/ECE118_Lab0/Lab0_Roach.X/TemplateHSM.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/2010195215/TemplateService.o: C:/Users/ryctaylo/Desktop/ECE118_Lab0/Lab0_Roach.X/TemplateService.c  .generated_files/flags/default/3cda403af39608dc30423e5239e1d53f8c36a900 .generated_files/flags/default/5c6b98b8923ce30ee24d180da03fe6585119c89b
	@${MKDIR} "${OBJECTDIR}/_ext/2010195215" 
	@${RM} ${OBJECTDIR}/_ext/2010195215/TemplateService.o.d 
	@${RM} ${OBJECTDIR}/_ext/2010195215/TemplateService.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG   -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -fno-common -I"." -MP -MMD -MF "${OBJECTDIR}/_ext/2010195215/TemplateService.o.d" -o ${OBJECTDIR}/_ext/2010195215/TemplateService.o C:/Users/ryctaylo/Desktop/ECE118_Lab0/Lab0_Roach.X/TemplateService.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/2010195215/TemplateSubHSM.o: C:/Users/ryctaylo/Desktop/ECE118_Lab0/Lab0_Roach.X/TemplateSubHSM.c  .generated_files/flags/default/2eb93b9b2afdfa6c457dc8e5bda3c3127fc34cc9 .generated_files/flags/default/5c6b98b8923ce30ee24d180da03fe6585119c89b
	@${MKDIR} "${OBJECTDIR}/_ext/2010195215" 
	@${RM} ${OBJECTDIR}/_ext/2010195215/TemplateSubHSM.o.d 
	@${RM} ${OBJECTDIR}/_ext/2010195215/TemplateSubHSM.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG   -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -fno-common -I"." -MP -MMD -MF "${OBJECTDIR}/_ext/2010195215/TemplateSubHSM.o.d" -o ${OBJECTDIR}/_ext/2010195215/TemplateSubHSM.o C:/Users/ryctaylo/Desktop/ECE118_Lab0/Lab0_Roach.X/TemplateSubHSM.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/1100082444/HidingSubHSM.o: ../../ECE118Lab0/Part8.X/HidingSubHSM.c  .generated_files/flags/default/bd2aaab9453418aff62afc6c5d84bb43db409be0 .generated_files/flags/default/5c6b98b8923ce30ee24d180da03fe6585119c89b
	@${MKDIR} "${OBJECTDIR}/_ext/1100082444" 
	@${RM} ${OBJECTDIR}/_ext/1100082444/HidingSubHSM.o.d 
	@${RM} ${OBJECTDIR}/_ext/1100082444/HidingSubHSM.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG   -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -fno-common -I"." -MP -MMD -MF "${OBJECTDIR}/_ext/1100082444/HidingSubHSM.o.d" -o ${OBJECTDIR}/_ext/1100082444/HidingSubHSM.o ../../ECE118Lab0/Part8.X/HidingSubHSM.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/RunningSubHSM.o: RunningSubHSM.c  .generated_files/flags/default/dbbdf5081e2d0b67efe96d70a91189dc07c300a6 .generated_files/flags/default/5c6b98b8923ce30ee24d180da03fe6585119c89b
	@${MKDIR} "${OBJECTDIR}" 
	@${RM} ${OBJECTDIR}/RunningSubHSM.o.d 
	@${RM} ${OBJECTDIR}/RunningSubHSM.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG   -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -fno-common -I"." -MP -MMD -MF "${OBJECTDIR}/RunningSubHSM.o.d" -o ${OBJECTDIR}/RunningSubHSM.o RunningSubHSM.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
else
${OBJECTDIR}/_ext/2010195215/ES_CheckEvents.o: C:/Users/ryctaylo/Desktop/ECE118_Lab0/Lab0_Roach.X/ES_CheckEvents.c  .generated_files/flags/default/a844fd892f468d834be436a51442c9c249e866be .generated_files/flags/default/5c6b98b8923ce30ee24d180da03fe6585119c89b
	@${MKDIR} "${OBJECTDIR}/_ext/2010195215" 
	@${RM} ${OBJECTDIR}/_ext/2010195215/ES_CheckEvents.o.d 
	@${RM} ${OBJECTDIR}/_ext/2010195215/ES_CheckEvents.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -fno-common -I"." -MP -MMD -MF "${OBJECTDIR}/_ext/2010195215/ES_CheckEvents.o.d" -o ${OBJECTDIR}/_ext/2010195215/ES_CheckEvents.o C:/Users/ryctaylo/Desktop/ECE118_Lab0/Lab0_Roach.X/ES_CheckEvents.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/2010195215/ES_Framework.o: C:/Users/ryctaylo/Desktop/ECE118_Lab0/Lab0_Roach.X/ES_Framework.c  .generated_files/flags/default/52fab7c88e63d62626d62ca0b6ef33c9c2a00227 .generated_files/flags/default/5c6b98b8923ce30ee24d180da03fe6585119c89b
	@${MKDIR} "${OBJECTDIR}/_ext/2010195215" 
	@${RM} ${OBJECTDIR}/_ext/2010195215/ES_Framework.o.d 
	@${RM} ${OBJECTDIR}/_ext/2010195215/ES_Framework.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -fno-common -I"." -MP -MMD -MF "${OBJECTDIR}/_ext/2010195215/ES_Framework.o.d" -o ${OBJECTDIR}/_ext/2010195215/ES_Framework.o C:/Users/ryctaylo/Desktop/ECE118_Lab0/Lab0_Roach.X/ES_Framework.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/2010195215/ES_KeyboardInput.o: C:/Users/ryctaylo/Desktop/ECE118_Lab0/Lab0_Roach.X/ES_KeyboardInput.c  .generated_files/flags/default/18202a5a61e201064575fb07c6ae12452e844c7b .generated_files/flags/default/5c6b98b8923ce30ee24d180da03fe6585119c89b
	@${MKDIR} "${OBJECTDIR}/_ext/2010195215" 
	@${RM} ${OBJECTDIR}/_ext/2010195215/ES_KeyboardInput.o.d 
	@${RM} ${OBJECTDIR}/_ext/2010195215/ES_KeyboardInput.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -fno-common -I"." -MP -MMD -MF "${OBJECTDIR}/_ext/2010195215/ES_KeyboardInput.o.d" -o ${OBJECTDIR}/_ext/2010195215/ES_KeyboardInput.o C:/Users/ryctaylo/Desktop/ECE118_Lab0/Lab0_Roach.X/ES_KeyboardInput.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/2010195215/ES_PostList.o: C:/Users/ryctaylo/Desktop/ECE118_Lab0/Lab0_Roach.X/ES_PostList.c  .generated_files/flags/default/fe5ed9e003b89ad4e6b18adfa3783b88efef9850 .generated_files/flags/default/5c6b98b8923ce30ee24d180da03fe6585119c89b
	@${MKDIR} "${OBJECTDIR}/_ext/2010195215" 
	@${RM} ${OBJECTDIR}/_ext/2010195215/ES_PostList.o.d 
	@${RM} ${OBJECTDIR}/_ext/2010195215/ES_PostList.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -fno-common -I"." -MP -MMD -MF "${OBJECTDIR}/_ext/2010195215/ES_PostList.o.d" -o ${OBJECTDIR}/_ext/2010195215/ES_PostList.o C:/Users/ryctaylo/Desktop/ECE118_Lab0/Lab0_Roach.X/ES_PostList.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/2010195215/ES_Queue.o: C:/Users/ryctaylo/Desktop/ECE118_Lab0/Lab0_Roach.X/ES_Queue.c  .generated_files/flags/default/a9e76b76655926999d351a87ce5b56e7bbae1688 .generated_files/flags/default/5c6b98b8923ce30ee24d180da03fe6585119c89b
	@${MKDIR} "${OBJECTDIR}/_ext/2010195215" 
	@${RM} ${OBJECTDIR}/_ext/2010195215/ES_Queue.o.d 
	@${RM} ${OBJECTDIR}/_ext/2010195215/ES_Queue.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -fno-common -I"." -MP -MMD -MF "${OBJECTDIR}/_ext/2010195215/ES_Queue.o.d" -o ${OBJECTDIR}/_ext/2010195215/ES_Queue.o C:/Users/ryctaylo/Desktop/ECE118_Lab0/Lab0_Roach.X/ES_Queue.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/2010195215/ES_TattleTale.o: C:/Users/ryctaylo/Desktop/ECE118_Lab0/Lab0_Roach.X/ES_TattleTale.c  .generated_files/flags/default/79c2ab7061414c8565f8c37f4d875e057ebb3b26 .generated_files/flags/default/5c6b98b8923ce30ee24d180da03fe6585119c89b
	@${MKDIR} "${OBJECTDIR}/_ext/2010195215" 
	@${RM} ${OBJECTDIR}/_ext/2010195215/ES_TattleTale.o.d 
	@${RM} ${OBJECTDIR}/_ext/2010195215/ES_TattleTale.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -fno-common -I"." -MP -MMD -MF "${OBJECTDIR}/_ext/2010195215/ES_TattleTale.o.d" -o ${OBJECTDIR}/_ext/2010195215/ES_TattleTale.o C:/Users/ryctaylo/Desktop/ECE118_Lab0/Lab0_Roach.X/ES_TattleTale.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/2010195215/ES_Timers.o: C:/Users/ryctaylo/Desktop/ECE118_Lab0/Lab0_Roach.X/ES_Timers.c  .generated_files/flags/default/2d4a32a766e772f598cec6e347aa09a2a6e5e34b .generated_files/flags/default/5c6b98b8923ce30ee24d180da03fe6585119c89b
	@${MKDIR} "${OBJECTDIR}/_ext/2010195215" 
	@${RM} ${OBJECTDIR}/_ext/2010195215/ES_Timers.o.d 
	@${RM} ${OBJECTDIR}/_ext/2010195215/ES_Timers.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -fno-common -I"." -MP -MMD -MF "${OBJECTDIR}/_ext/2010195215/ES_Timers.o.d" -o ${OBJECTDIR}/_ext/2010195215/ES_Timers.o C:/Users/ryctaylo/Desktop/ECE118_Lab0/Lab0_Roach.X/ES_Timers.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/2010195215/IO_Ports.o: C:/Users/ryctaylo/Desktop/ECE118_Lab0/Lab0_Roach.X/IO_Ports.c  .generated_files/flags/default/d8817dbb8f80ffd6d34ef559aad29858519c38aa .generated_files/flags/default/5c6b98b8923ce30ee24d180da03fe6585119c89b
	@${MKDIR} "${OBJECTDIR}/_ext/2010195215" 
	@${RM} ${OBJECTDIR}/_ext/2010195215/IO_Ports.o.d 
	@${RM} ${OBJECTDIR}/_ext/2010195215/IO_Ports.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -fno-common -I"." -MP -MMD -MF "${OBJECTDIR}/_ext/2010195215/IO_Ports.o.d" -o ${OBJECTDIR}/_ext/2010195215/IO_Ports.o C:/Users/ryctaylo/Desktop/ECE118_Lab0/Lab0_Roach.X/IO_Ports.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/2010195215/LED.o: C:/Users/ryctaylo/Desktop/ECE118_Lab0/Lab0_Roach.X/LED.c  .generated_files/flags/default/bb61f3068a8166563c5f109e1964eb916de3f481 .generated_files/flags/default/5c6b98b8923ce30ee24d180da03fe6585119c89b
	@${MKDIR} "${OBJECTDIR}/_ext/2010195215" 
	@${RM} ${OBJECTDIR}/_ext/2010195215/LED.o.d 
	@${RM} ${OBJECTDIR}/_ext/2010195215/LED.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -fno-common -I"." -MP -MMD -MF "${OBJECTDIR}/_ext/2010195215/LED.o.d" -o ${OBJECTDIR}/_ext/2010195215/LED.o C:/Users/ryctaylo/Desktop/ECE118_Lab0/Lab0_Roach.X/LED.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/2010195215/RC_Servo.o: C:/Users/ryctaylo/Desktop/ECE118_Lab0/Lab0_Roach.X/RC_Servo.c  .generated_files/flags/default/9bd94557678cd30f9b6b7199d0a4cb64d39f6d25 .generated_files/flags/default/5c6b98b8923ce30ee24d180da03fe6585119c89b
	@${MKDIR} "${OBJECTDIR}/_ext/2010195215" 
	@${RM} ${OBJECTDIR}/_ext/2010195215/RC_Servo.o.d 
	@${RM} ${OBJECTDIR}/_ext/2010195215/RC_Servo.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -fno-common -I"." -MP -MMD -MF "${OBJECTDIR}/_ext/2010195215/RC_Servo.o.d" -o ${OBJECTDIR}/_ext/2010195215/RC_Servo.o C:/Users/ryctaylo/Desktop/ECE118_Lab0/Lab0_Roach.X/RC_Servo.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/2010195215/pwm.o: C:/Users/ryctaylo/Desktop/ECE118_Lab0/Lab0_Roach.X/pwm.c  .generated_files/flags/default/9d3738467f654c2a88553dc2c5e9c53352940f55 .generated_files/flags/default/5c6b98b8923ce30ee24d180da03fe6585119c89b
	@${MKDIR} "${OBJECTDIR}/_ext/2010195215" 
	@${RM} ${OBJECTDIR}/_ext/2010195215/pwm.o.d 
	@${RM} ${OBJECTDIR}/_ext/2010195215/pwm.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -fno-common -I"." -MP -MMD -MF "${OBJECTDIR}/_ext/2010195215/pwm.o.d" -o ${OBJECTDIR}/_ext/2010195215/pwm.o C:/Users/ryctaylo/Desktop/ECE118_Lab0/Lab0_Roach.X/pwm.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/2010195215/roach.o: C:/Users/ryctaylo/Desktop/ECE118_Lab0/Lab0_Roach.X/roach.c  .generated_files/flags/default/12ba329d8cb7fa40e085234c31cf756eb69a029f .generated_files/flags/default/5c6b98b8923ce30ee24d180da03fe6585119c89b
	@${MKDIR} "${OBJECTDIR}/_ext/2010195215" 
	@${RM} ${OBJECTDIR}/_ext/2010195215/roach.o.d 
	@${RM} ${OBJECTDIR}/_ext/2010195215/roach.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -fno-common -I"." -MP -MMD -MF "${OBJECTDIR}/_ext/2010195215/roach.o.d" -o ${OBJECTDIR}/_ext/2010195215/roach.o C:/Users/ryctaylo/Desktop/ECE118_Lab0/Lab0_Roach.X/roach.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/2010195215/timers.o: C:/Users/ryctaylo/Desktop/ECE118_Lab0/Lab0_Roach.X/timers.c  .generated_files/flags/default/baab2620cc1dbd3dd9cca601d70fc8d6e272578 .generated_files/flags/default/5c6b98b8923ce30ee24d180da03fe6585119c89b
	@${MKDIR} "${OBJECTDIR}/_ext/2010195215" 
	@${RM} ${OBJECTDIR}/_ext/2010195215/timers.o.d 
	@${RM} ${OBJECTDIR}/_ext/2010195215/timers.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -fno-common -I"." -MP -MMD -MF "${OBJECTDIR}/_ext/2010195215/timers.o.d" -o ${OBJECTDIR}/_ext/2010195215/timers.o C:/Users/ryctaylo/Desktop/ECE118_Lab0/Lab0_Roach.X/timers.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/1975241074/AD.o: C:/ECE118/src/AD.c  .generated_files/flags/default/a4137cabd3e12ee845ec5e0c0d96d88441d81425 .generated_files/flags/default/5c6b98b8923ce30ee24d180da03fe6585119c89b
	@${MKDIR} "${OBJECTDIR}/_ext/1975241074" 
	@${RM} ${OBJECTDIR}/_ext/1975241074/AD.o.d 
	@${RM} ${OBJECTDIR}/_ext/1975241074/AD.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -fno-common -I"." -MP -MMD -MF "${OBJECTDIR}/_ext/1975241074/AD.o.d" -o ${OBJECTDIR}/_ext/1975241074/AD.o C:/ECE118/src/AD.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/1975241074/BOARD.o: C:/ECE118/src/BOARD.c  .generated_files/flags/default/7b74ccd4a0dd803ffad9db21506fc5b35abf3b06 .generated_files/flags/default/5c6b98b8923ce30ee24d180da03fe6585119c89b
	@${MKDIR} "${OBJECTDIR}/_ext/1975241074" 
	@${RM} ${OBJECTDIR}/_ext/1975241074/BOARD.o.d 
	@${RM} ${OBJECTDIR}/_ext/1975241074/BOARD.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -fno-common -I"." -MP -MMD -MF "${OBJECTDIR}/_ext/1975241074/BOARD.o.d" -o ${OBJECTDIR}/_ext/1975241074/BOARD.o C:/ECE118/src/BOARD.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/1975241074/serial.o: C:/ECE118/src/serial.c  .generated_files/flags/default/4536a2e030d2ade6b4643682ecf2a86b680e26ca .generated_files/flags/default/5c6b98b8923ce30ee24d180da03fe6585119c89b
	@${MKDIR} "${OBJECTDIR}/_ext/1975241074" 
	@${RM} ${OBJECTDIR}/_ext/1975241074/serial.o.d 
	@${RM} ${OBJECTDIR}/_ext/1975241074/serial.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -fno-common -I"." -MP -MMD -MF "${OBJECTDIR}/_ext/1975241074/serial.o.d" -o ${OBJECTDIR}/_ext/1975241074/serial.o C:/ECE118/src/serial.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/2010195215/TemplateES_Main.o: C:/Users/ryctaylo/Desktop/ECE118_Lab0/Lab0_Roach.X/TemplateES_Main.c  .generated_files/flags/default/b7693a259d120ac8b5ba5561c03b68acf41ac9a5 .generated_files/flags/default/5c6b98b8923ce30ee24d180da03fe6585119c89b
	@${MKDIR} "${OBJECTDIR}/_ext/2010195215" 
	@${RM} ${OBJECTDIR}/_ext/2010195215/TemplateES_Main.o.d 
	@${RM} ${OBJECTDIR}/_ext/2010195215/TemplateES_Main.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -fno-common -I"." -MP -MMD -MF "${OBJECTDIR}/_ext/2010195215/TemplateES_Main.o.d" -o ${OBJECTDIR}/_ext/2010195215/TemplateES_Main.o C:/Users/ryctaylo/Desktop/ECE118_Lab0/Lab0_Roach.X/TemplateES_Main.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/2010195215/TemplateEventChecker.o: C:/Users/ryctaylo/Desktop/ECE118_Lab0/Lab0_Roach.X/TemplateEventChecker.c  .generated_files/flags/default/be553041dcbb00b7118759e4cae3c315ec42e873 .generated_files/flags/default/5c6b98b8923ce30ee24d180da03fe6585119c89b
	@${MKDIR} "${OBJECTDIR}/_ext/2010195215" 
	@${RM} ${OBJECTDIR}/_ext/2010195215/TemplateEventChecker.o.d 
	@${RM} ${OBJECTDIR}/_ext/2010195215/TemplateEventChecker.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -fno-common -I"." -MP -MMD -MF "${OBJECTDIR}/_ext/2010195215/TemplateEventChecker.o.d" -o ${OBJECTDIR}/_ext/2010195215/TemplateEventChecker.o C:/Users/ryctaylo/Desktop/ECE118_Lab0/Lab0_Roach.X/TemplateEventChecker.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/2010195215/TemplateFSM.o: C:/Users/ryctaylo/Desktop/ECE118_Lab0/Lab0_Roach.X/TemplateFSM.c  .generated_files/flags/default/ff47dcd6bd567aefa5343a57a6a8a0db78bba9d .generated_files/flags/default/5c6b98b8923ce30ee24d180da03fe6585119c89b
	@${MKDIR} "${OBJECTDIR}/_ext/2010195215" 
	@${RM} ${OBJECTDIR}/_ext/2010195215/TemplateFSM.o.d 
	@${RM} ${OBJECTDIR}/_ext/2010195215/TemplateFSM.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -fno-common -I"." -MP -MMD -MF "${OBJECTDIR}/_ext/2010195215/TemplateFSM.o.d" -o ${OBJECTDIR}/_ext/2010195215/TemplateFSM.o C:/Users/ryctaylo/Desktop/ECE118_Lab0/Lab0_Roach.X/TemplateFSM.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/2010195215/TemplateHSM.o: C:/Users/ryctaylo/Desktop/ECE118_Lab0/Lab0_Roach.X/TemplateHSM.c  .generated_files/flags/default/907bc565fdf9fcba40bedcfc3a4ade2273f4d91e .generated_files/flags/default/5c6b98b8923ce30ee24d180da03fe6585119c89b
	@${MKDIR} "${OBJECTDIR}/_ext/2010195215" 
	@${RM} ${OBJECTDIR}/_ext/2010195215/TemplateHSM.o.d 
	@${RM} ${OBJECTDIR}/_ext/2010195215/TemplateHSM.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -fno-common -I"." -MP -MMD -MF "${OBJECTDIR}/_ext/2010195215/TemplateHSM.o.d" -o ${OBJECTDIR}/_ext/2010195215/TemplateHSM.o C:/Users/ryctaylo/Desktop/ECE118_Lab0/Lab0_Roach.X/TemplateHSM.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/2010195215/TemplateService.o: C:/Users/ryctaylo/Desktop/ECE118_Lab0/Lab0_Roach.X/TemplateService.c  .generated_files/flags/default/2eb8a578e48c61a92d227c5c6cca4c6c2c27c6f5 .generated_files/flags/default/5c6b98b8923ce30ee24d180da03fe6585119c89b
	@${MKDIR} "${OBJECTDIR}/_ext/2010195215" 
	@${RM} ${OBJECTDIR}/_ext/2010195215/TemplateService.o.d 
	@${RM} ${OBJECTDIR}/_ext/2010195215/TemplateService.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -fno-common -I"." -MP -MMD -MF "${OBJECTDIR}/_ext/2010195215/TemplateService.o.d" -o ${OBJECTDIR}/_ext/2010195215/TemplateService.o C:/Users/ryctaylo/Desktop/ECE118_Lab0/Lab0_Roach.X/TemplateService.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/2010195215/TemplateSubHSM.o: C:/Users/ryctaylo/Desktop/ECE118_Lab0/Lab0_Roach.X/TemplateSubHSM.c  .generated_files/flags/default/30207014db0f2ba97fa43eac38b40cbc794b0e70 .generated_files/flags/default/5c6b98b8923ce30ee24d180da03fe6585119c89b
	@${MKDIR} "${OBJECTDIR}/_ext/2010195215" 
	@${RM} ${OBJECTDIR}/_ext/2010195215/TemplateSubHSM.o.d 
	@${RM} ${OBJECTDIR}/_ext/2010195215/TemplateSubHSM.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -fno-common -I"." -MP -MMD -MF "${OBJECTDIR}/_ext/2010195215/TemplateSubHSM.o.d" -o ${OBJECTDIR}/_ext/2010195215/TemplateSubHSM.o C:/Users/ryctaylo/Desktop/ECE118_Lab0/Lab0_Roach.X/TemplateSubHSM.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/1100082444/HidingSubHSM.o: ../../ECE118Lab0/Part8.X/HidingSubHSM.c  .generated_files/flags/default/521f72652accfe5f7549a326f7533284ea87ee2b .generated_files/flags/default/5c6b98b8923ce30ee24d180da03fe6585119c89b
	@${MKDIR} "${OBJECTDIR}/_ext/1100082444" 
	@${RM} ${OBJECTDIR}/_ext/1100082444/HidingSubHSM.o.d 
	@${RM} ${OBJECTDIR}/_ext/1100082444/HidingSubHSM.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -fno-common -I"." -MP -MMD -MF "${OBJECTDIR}/_ext/1100082444/HidingSubHSM.o.d" -o ${OBJECTDIR}/_ext/1100082444/HidingSubHSM.o ../../ECE118Lab0/Part8.X/HidingSubHSM.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/RunningSubHSM.o: RunningSubHSM.c  .generated_files/flags/default/165727d19cd4bebadb92f87197065a6e396f1ade .generated_files/flags/default/5c6b98b8923ce30ee24d180da03fe6585119c89b
	@${MKDIR} "${OBJECTDIR}" 
	@${RM} ${OBJECTDIR}/RunningSubHSM.o.d 
	@${RM} ${OBJECTDIR}/RunningSubHSM.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -fno-common -I"." -MP -MMD -MF "${OBJECTDIR}/RunningSubHSM.o.d" -o ${OBJECTDIR}/RunningSubHSM.o RunningSubHSM.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
endif

# ------------------------------------------------------------------------------------
# Rules for buildStep: compileCPP
ifeq ($(TYPE_IMAGE), DEBUG_RUN)
else
endif

# ------------------------------------------------------------------------------------
# Rules for buildStep: link
ifeq ($(TYPE_IMAGE), DEBUG_RUN)
${DISTDIR}/Lab0_Roach.X.${IMAGE_TYPE}.${OUTPUT_SUFFIX}: ${OBJECTFILES}  nbproject/Makefile-${CND_CONF}.mk    C:/Users/ryctaylo/Desktop/ECE118_Lab0/Lab0_Roach.X/bootloader320.ld
	@${MKDIR} ${DISTDIR} 
	${MP_CC} $(MP_EXTRA_LD_PRE) -g   -mprocessor=$(MP_PROCESSOR_OPTION)  -o ${DISTDIR}/Lab0_Roach.X.${IMAGE_TYPE}.${OUTPUT_SUFFIX} ${OBJECTFILES_QUOTED_IF_SPACED}          -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)      -Wl,--defsym=__MPLAB_BUILD=1$(MP_EXTRA_LD_POST)$(MP_LINKER_FILE_OPTION),--defsym=__MPLAB_DEBUG=1,--defsym=__DEBUG=1,-D=__DEBUG_D,--defsym=_min_heap_size=1024,--no-code-in-dinit,--no-dinit-in-serial-mem,-Map="${DISTDIR}/${PROJECTNAME}.${IMAGE_TYPE}.map",--memorysummary,${DISTDIR}/memoryfile.xml -mdfp="${DFP_DIR}"
	
else
${DISTDIR}/Lab0_Roach.X.${IMAGE_TYPE}.${OUTPUT_SUFFIX}: ${OBJECTFILES}  nbproject/Makefile-${CND_CONF}.mk   C:/Users/ryctaylo/Desktop/ECE118_Lab0/Lab0_Roach.X/bootloader320.ld
	@${MKDIR} ${DISTDIR} 
	${MP_CC} $(MP_EXTRA_LD_PRE)  -mprocessor=$(MP_PROCESSOR_OPTION)  -o ${DISTDIR}/Lab0_Roach.X.${IMAGE_TYPE}.${DEBUGGABLE_SUFFIX} ${OBJECTFILES_QUOTED_IF_SPACED}          -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -Wl,--defsym=__MPLAB_BUILD=1$(MP_EXTRA_LD_POST)$(MP_LINKER_FILE_OPTION),--defsym=_min_heap_size=1024,--no-code-in-dinit,--no-dinit-in-serial-mem,-Map="${DISTDIR}/${PROJECTNAME}.${IMAGE_TYPE}.map",--memorysummary,${DISTDIR}/memoryfile.xml -mdfp="${DFP_DIR}"
	${MP_CC_DIR}\\xc32-bin2hex ${DISTDIR}/Lab0_Roach.X.${IMAGE_TYPE}.${DEBUGGABLE_SUFFIX} 
endif

.pre:
	@echo "--------------------------------------"
	@echo "User defined pre-build step: [python C:\ECE118\scripts\Enum_To_String.py]"
	@python C:\ECE118\scripts\Enum_To_String.py
	@echo "--------------------------------------"

# Subprojects
.build-subprojects:


# Subprojects
.clean-subprojects:

# Clean Targets
.clean-conf: ${CLEAN_SUBPROJECTS}
	${RM} -r ${OBJECTDIR}
	${RM} -r ${DISTDIR}

# Enable dependency checking
.dep.inc: .depcheck-impl

DEPFILES=$(shell mplabwildcard ${POSSIBLE_DEPFILES})
ifneq (${DEPFILES},)
include ${DEPFILES}
endif
