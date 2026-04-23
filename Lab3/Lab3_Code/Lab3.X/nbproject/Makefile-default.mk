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
FINAL_IMAGE=${DISTDIR}/Lab3.X.${IMAGE_TYPE}.${OUTPUT_SUFFIX}
else
IMAGE_TYPE=production
OUTPUT_SUFFIX=hex
DEBUGGABLE_SUFFIX=elf
FINAL_IMAGE=${DISTDIR}/Lab3.X.${IMAGE_TYPE}.${OUTPUT_SUFFIX}
endif

ifeq ($(COMPARE_BUILD), true)
COMPARISON_BUILD=-mafrlcsj
else
COMPARISON_BUILD=
endif

# Object Directory
OBJECTDIR=build/${CND_CONF}/${IMAGE_TYPE}

# Distribution Directory
DISTDIR=dist/${CND_CONF}/${IMAGE_TYPE}

# Source Files Quoted if spaced
SOURCEFILES_QUOTED_IF_SPACED=C:/ECE118_Lab3/AD.c C:/ECE118_Lab3/BOARD.c C:/ECE118_Lab3/IO_Ports.c C:/ECE118_Lab3/LED.c C:/ECE118_Lab3/pwm.c C:/ECE118_Lab3/RC_Servo.c C:/ECE118_Lab3/roach.c C:/ECE118_Lab3/serial.c C:/ECE118_Lab3/timers.c C:/ECE118_Lab3/Lab3.X/Part1.c C:/ECE118_Lab3/Part2.c C:/ECE118_Lab3/Part4.c C:/ECE118_Lab3/Part5.c C:/ECE118_Lab3/Part6.c C:/ECE118_Lab3/Stepper.c

# Object Files Quoted if spaced
OBJECTFILES_QUOTED_IF_SPACED=${OBJECTDIR}/_ext/1146081992/AD.o ${OBJECTDIR}/_ext/1146081992/BOARD.o ${OBJECTDIR}/_ext/1146081992/IO_Ports.o ${OBJECTDIR}/_ext/1146081992/LED.o ${OBJECTDIR}/_ext/1146081992/pwm.o ${OBJECTDIR}/_ext/1146081992/RC_Servo.o ${OBJECTDIR}/_ext/1146081992/roach.o ${OBJECTDIR}/_ext/1146081992/serial.o ${OBJECTDIR}/_ext/1146081992/timers.o ${OBJECTDIR}/_ext/822371831/Part1.o ${OBJECTDIR}/_ext/1146081992/Part2.o ${OBJECTDIR}/_ext/1146081992/Part4.o ${OBJECTDIR}/_ext/1146081992/Part5.o ${OBJECTDIR}/_ext/1146081992/Part6.o ${OBJECTDIR}/_ext/1146081992/Stepper.o
POSSIBLE_DEPFILES=${OBJECTDIR}/_ext/1146081992/AD.o.d ${OBJECTDIR}/_ext/1146081992/BOARD.o.d ${OBJECTDIR}/_ext/1146081992/IO_Ports.o.d ${OBJECTDIR}/_ext/1146081992/LED.o.d ${OBJECTDIR}/_ext/1146081992/pwm.o.d ${OBJECTDIR}/_ext/1146081992/RC_Servo.o.d ${OBJECTDIR}/_ext/1146081992/roach.o.d ${OBJECTDIR}/_ext/1146081992/serial.o.d ${OBJECTDIR}/_ext/1146081992/timers.o.d ${OBJECTDIR}/_ext/822371831/Part1.o.d ${OBJECTDIR}/_ext/1146081992/Part2.o.d ${OBJECTDIR}/_ext/1146081992/Part4.o.d ${OBJECTDIR}/_ext/1146081992/Part5.o.d ${OBJECTDIR}/_ext/1146081992/Part6.o.d ${OBJECTDIR}/_ext/1146081992/Stepper.o.d

# Object Files
OBJECTFILES=${OBJECTDIR}/_ext/1146081992/AD.o ${OBJECTDIR}/_ext/1146081992/BOARD.o ${OBJECTDIR}/_ext/1146081992/IO_Ports.o ${OBJECTDIR}/_ext/1146081992/LED.o ${OBJECTDIR}/_ext/1146081992/pwm.o ${OBJECTDIR}/_ext/1146081992/RC_Servo.o ${OBJECTDIR}/_ext/1146081992/roach.o ${OBJECTDIR}/_ext/1146081992/serial.o ${OBJECTDIR}/_ext/1146081992/timers.o ${OBJECTDIR}/_ext/822371831/Part1.o ${OBJECTDIR}/_ext/1146081992/Part2.o ${OBJECTDIR}/_ext/1146081992/Part4.o ${OBJECTDIR}/_ext/1146081992/Part5.o ${OBJECTDIR}/_ext/1146081992/Part6.o ${OBJECTDIR}/_ext/1146081992/Stepper.o

# Source Files
SOURCEFILES=C:/ECE118_Lab3/AD.c C:/ECE118_Lab3/BOARD.c C:/ECE118_Lab3/IO_Ports.c C:/ECE118_Lab3/LED.c C:/ECE118_Lab3/pwm.c C:/ECE118_Lab3/RC_Servo.c C:/ECE118_Lab3/roach.c C:/ECE118_Lab3/serial.c C:/ECE118_Lab3/timers.c C:/ECE118_Lab3/Lab3.X/Part1.c C:/ECE118_Lab3/Part2.c C:/ECE118_Lab3/Part4.c C:/ECE118_Lab3/Part5.c C:/ECE118_Lab3/Part6.c C:/ECE118_Lab3/Stepper.c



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

.build-conf:  ${BUILD_SUBPROJECTS}
ifneq ($(INFORMATION_MESSAGE), )
	@echo $(INFORMATION_MESSAGE)
endif
	${MAKE}  -f nbproject/Makefile-default.mk ${DISTDIR}/Lab3.X.${IMAGE_TYPE}.${OUTPUT_SUFFIX}

MP_PROCESSOR_OPTION=32MX320F128H
MP_LINKER_FILE_OPTION=,--script="C:\ECE118_Lab3\bootloader320.ld"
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
${OBJECTDIR}/_ext/1146081992/AD.o: C:/ECE118_Lab3/AD.c  .generated_files/flags/default/67f7e7679658bec86f76d9f83f99c6628249cb5c .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1146081992" 
	@${RM} ${OBJECTDIR}/_ext/1146081992/AD.o.d 
	@${RM} ${OBJECTDIR}/_ext/1146081992/AD.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG   -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -fno-common -I"../" -MP -MMD -MF "${OBJECTDIR}/_ext/1146081992/AD.o.d" -o ${OBJECTDIR}/_ext/1146081992/AD.o C:/ECE118_Lab3/AD.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/1146081992/BOARD.o: C:/ECE118_Lab3/BOARD.c  .generated_files/flags/default/9701a8dfcf2131580d7138611fd91088d4d04818 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1146081992" 
	@${RM} ${OBJECTDIR}/_ext/1146081992/BOARD.o.d 
	@${RM} ${OBJECTDIR}/_ext/1146081992/BOARD.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG   -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -fno-common -I"../" -MP -MMD -MF "${OBJECTDIR}/_ext/1146081992/BOARD.o.d" -o ${OBJECTDIR}/_ext/1146081992/BOARD.o C:/ECE118_Lab3/BOARD.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/1146081992/IO_Ports.o: C:/ECE118_Lab3/IO_Ports.c  .generated_files/flags/default/2ef924322ede5e85d7431d10de818dd96f5f79c .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1146081992" 
	@${RM} ${OBJECTDIR}/_ext/1146081992/IO_Ports.o.d 
	@${RM} ${OBJECTDIR}/_ext/1146081992/IO_Ports.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG   -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -fno-common -I"../" -MP -MMD -MF "${OBJECTDIR}/_ext/1146081992/IO_Ports.o.d" -o ${OBJECTDIR}/_ext/1146081992/IO_Ports.o C:/ECE118_Lab3/IO_Ports.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/1146081992/LED.o: C:/ECE118_Lab3/LED.c  .generated_files/flags/default/579b6235ba73abe409504404c509e7665616493 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1146081992" 
	@${RM} ${OBJECTDIR}/_ext/1146081992/LED.o.d 
	@${RM} ${OBJECTDIR}/_ext/1146081992/LED.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG   -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -fno-common -I"../" -MP -MMD -MF "${OBJECTDIR}/_ext/1146081992/LED.o.d" -o ${OBJECTDIR}/_ext/1146081992/LED.o C:/ECE118_Lab3/LED.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/1146081992/pwm.o: C:/ECE118_Lab3/pwm.c  .generated_files/flags/default/e8d38ad58f95fcbc4c86b5b2e8ff98bb0c50982a .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1146081992" 
	@${RM} ${OBJECTDIR}/_ext/1146081992/pwm.o.d 
	@${RM} ${OBJECTDIR}/_ext/1146081992/pwm.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG   -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -fno-common -I"../" -MP -MMD -MF "${OBJECTDIR}/_ext/1146081992/pwm.o.d" -o ${OBJECTDIR}/_ext/1146081992/pwm.o C:/ECE118_Lab3/pwm.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/1146081992/RC_Servo.o: C:/ECE118_Lab3/RC_Servo.c  .generated_files/flags/default/36103a77b77326270c14d61467b5642b2aafe745 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1146081992" 
	@${RM} ${OBJECTDIR}/_ext/1146081992/RC_Servo.o.d 
	@${RM} ${OBJECTDIR}/_ext/1146081992/RC_Servo.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG   -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -fno-common -I"../" -MP -MMD -MF "${OBJECTDIR}/_ext/1146081992/RC_Servo.o.d" -o ${OBJECTDIR}/_ext/1146081992/RC_Servo.o C:/ECE118_Lab3/RC_Servo.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/1146081992/roach.o: C:/ECE118_Lab3/roach.c  .generated_files/flags/default/b36927cedeeb1817df3813267a0ee28806665ee2 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1146081992" 
	@${RM} ${OBJECTDIR}/_ext/1146081992/roach.o.d 
	@${RM} ${OBJECTDIR}/_ext/1146081992/roach.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG   -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -fno-common -I"../" -MP -MMD -MF "${OBJECTDIR}/_ext/1146081992/roach.o.d" -o ${OBJECTDIR}/_ext/1146081992/roach.o C:/ECE118_Lab3/roach.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/1146081992/serial.o: C:/ECE118_Lab3/serial.c  .generated_files/flags/default/57a697c3731bd415ffe66dd4f221dec5dbfd7971 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1146081992" 
	@${RM} ${OBJECTDIR}/_ext/1146081992/serial.o.d 
	@${RM} ${OBJECTDIR}/_ext/1146081992/serial.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG   -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -fno-common -I"../" -MP -MMD -MF "${OBJECTDIR}/_ext/1146081992/serial.o.d" -o ${OBJECTDIR}/_ext/1146081992/serial.o C:/ECE118_Lab3/serial.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/1146081992/timers.o: C:/ECE118_Lab3/timers.c  .generated_files/flags/default/fbceadd1f6df8b687eda93fbd2880b01157abdc9 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1146081992" 
	@${RM} ${OBJECTDIR}/_ext/1146081992/timers.o.d 
	@${RM} ${OBJECTDIR}/_ext/1146081992/timers.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG   -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -fno-common -I"../" -MP -MMD -MF "${OBJECTDIR}/_ext/1146081992/timers.o.d" -o ${OBJECTDIR}/_ext/1146081992/timers.o C:/ECE118_Lab3/timers.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/822371831/Part1.o: C:/ECE118_Lab3/Lab3.X/Part1.c  .generated_files/flags/default/b5cf29d36fd1eb0567cfc2c536c2e73f61c543d7 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/822371831" 
	@${RM} ${OBJECTDIR}/_ext/822371831/Part1.o.d 
	@${RM} ${OBJECTDIR}/_ext/822371831/Part1.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG   -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -fno-common -I"../" -MP -MMD -MF "${OBJECTDIR}/_ext/822371831/Part1.o.d" -o ${OBJECTDIR}/_ext/822371831/Part1.o C:/ECE118_Lab3/Lab3.X/Part1.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/1146081992/Part2.o: C:/ECE118_Lab3/Part2.c  .generated_files/flags/default/6efa81b6419edb1277f182f2ef1b6be80d7b46d1 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1146081992" 
	@${RM} ${OBJECTDIR}/_ext/1146081992/Part2.o.d 
	@${RM} ${OBJECTDIR}/_ext/1146081992/Part2.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG   -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -fno-common -I"../" -MP -MMD -MF "${OBJECTDIR}/_ext/1146081992/Part2.o.d" -o ${OBJECTDIR}/_ext/1146081992/Part2.o C:/ECE118_Lab3/Part2.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/1146081992/Part4.o: C:/ECE118_Lab3/Part4.c  .generated_files/flags/default/e9c0d72bca46120d558ed6fed323d7f7b7ec33c8 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1146081992" 
	@${RM} ${OBJECTDIR}/_ext/1146081992/Part4.o.d 
	@${RM} ${OBJECTDIR}/_ext/1146081992/Part4.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG   -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -fno-common -I"../" -MP -MMD -MF "${OBJECTDIR}/_ext/1146081992/Part4.o.d" -o ${OBJECTDIR}/_ext/1146081992/Part4.o C:/ECE118_Lab3/Part4.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/1146081992/Part5.o: C:/ECE118_Lab3/Part5.c  .generated_files/flags/default/e162bd9eb9856f8f7e42e423a77fdf6079d10151 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1146081992" 
	@${RM} ${OBJECTDIR}/_ext/1146081992/Part5.o.d 
	@${RM} ${OBJECTDIR}/_ext/1146081992/Part5.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG   -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -fno-common -I"../" -MP -MMD -MF "${OBJECTDIR}/_ext/1146081992/Part5.o.d" -o ${OBJECTDIR}/_ext/1146081992/Part5.o C:/ECE118_Lab3/Part5.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/1146081992/Part6.o: C:/ECE118_Lab3/Part6.c  .generated_files/flags/default/72aba6f291993f1e9b41a0c6e89b0d95101393ae .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1146081992" 
	@${RM} ${OBJECTDIR}/_ext/1146081992/Part6.o.d 
	@${RM} ${OBJECTDIR}/_ext/1146081992/Part6.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG   -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -fno-common -I"../" -MP -MMD -MF "${OBJECTDIR}/_ext/1146081992/Part6.o.d" -o ${OBJECTDIR}/_ext/1146081992/Part6.o C:/ECE118_Lab3/Part6.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/1146081992/Stepper.o: C:/ECE118_Lab3/Stepper.c  .generated_files/flags/default/b099aad361140fdcf1a4d4cd07793ca532a9e2b4 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1146081992" 
	@${RM} ${OBJECTDIR}/_ext/1146081992/Stepper.o.d 
	@${RM} ${OBJECTDIR}/_ext/1146081992/Stepper.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE) -g -D__DEBUG   -fframe-base-loclist  -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -fno-common -I"../" -MP -MMD -MF "${OBJECTDIR}/_ext/1146081992/Stepper.o.d" -o ${OBJECTDIR}/_ext/1146081992/Stepper.o C:/ECE118_Lab3/Stepper.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
else
${OBJECTDIR}/_ext/1146081992/AD.o: C:/ECE118_Lab3/AD.c  .generated_files/flags/default/172be85f0dedeaf9686f6405add56f94639eedfa .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1146081992" 
	@${RM} ${OBJECTDIR}/_ext/1146081992/AD.o.d 
	@${RM} ${OBJECTDIR}/_ext/1146081992/AD.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -fno-common -I"../" -MP -MMD -MF "${OBJECTDIR}/_ext/1146081992/AD.o.d" -o ${OBJECTDIR}/_ext/1146081992/AD.o C:/ECE118_Lab3/AD.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/1146081992/BOARD.o: C:/ECE118_Lab3/BOARD.c  .generated_files/flags/default/14090e46ccb056a92acde255a0becdd01e67c317 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1146081992" 
	@${RM} ${OBJECTDIR}/_ext/1146081992/BOARD.o.d 
	@${RM} ${OBJECTDIR}/_ext/1146081992/BOARD.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -fno-common -I"../" -MP -MMD -MF "${OBJECTDIR}/_ext/1146081992/BOARD.o.d" -o ${OBJECTDIR}/_ext/1146081992/BOARD.o C:/ECE118_Lab3/BOARD.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/1146081992/IO_Ports.o: C:/ECE118_Lab3/IO_Ports.c  .generated_files/flags/default/19718bef5c4b74ee14aa7e25f4fd52099aa2ce0b .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1146081992" 
	@${RM} ${OBJECTDIR}/_ext/1146081992/IO_Ports.o.d 
	@${RM} ${OBJECTDIR}/_ext/1146081992/IO_Ports.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -fno-common -I"../" -MP -MMD -MF "${OBJECTDIR}/_ext/1146081992/IO_Ports.o.d" -o ${OBJECTDIR}/_ext/1146081992/IO_Ports.o C:/ECE118_Lab3/IO_Ports.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/1146081992/LED.o: C:/ECE118_Lab3/LED.c  .generated_files/flags/default/5a56570ccc81985060e68e3f952492e4502c21d9 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1146081992" 
	@${RM} ${OBJECTDIR}/_ext/1146081992/LED.o.d 
	@${RM} ${OBJECTDIR}/_ext/1146081992/LED.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -fno-common -I"../" -MP -MMD -MF "${OBJECTDIR}/_ext/1146081992/LED.o.d" -o ${OBJECTDIR}/_ext/1146081992/LED.o C:/ECE118_Lab3/LED.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/1146081992/pwm.o: C:/ECE118_Lab3/pwm.c  .generated_files/flags/default/1777a1ad649e6e0ac7ba4a004d076c24f6e8230a .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1146081992" 
	@${RM} ${OBJECTDIR}/_ext/1146081992/pwm.o.d 
	@${RM} ${OBJECTDIR}/_ext/1146081992/pwm.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -fno-common -I"../" -MP -MMD -MF "${OBJECTDIR}/_ext/1146081992/pwm.o.d" -o ${OBJECTDIR}/_ext/1146081992/pwm.o C:/ECE118_Lab3/pwm.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/1146081992/RC_Servo.o: C:/ECE118_Lab3/RC_Servo.c  .generated_files/flags/default/a7e9f4209d542ae39e250971f8aca333670ebd2b .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1146081992" 
	@${RM} ${OBJECTDIR}/_ext/1146081992/RC_Servo.o.d 
	@${RM} ${OBJECTDIR}/_ext/1146081992/RC_Servo.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -fno-common -I"../" -MP -MMD -MF "${OBJECTDIR}/_ext/1146081992/RC_Servo.o.d" -o ${OBJECTDIR}/_ext/1146081992/RC_Servo.o C:/ECE118_Lab3/RC_Servo.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/1146081992/roach.o: C:/ECE118_Lab3/roach.c  .generated_files/flags/default/5d14a468b3c3a4b46c665af8b30802f97e4493ba .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1146081992" 
	@${RM} ${OBJECTDIR}/_ext/1146081992/roach.o.d 
	@${RM} ${OBJECTDIR}/_ext/1146081992/roach.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -fno-common -I"../" -MP -MMD -MF "${OBJECTDIR}/_ext/1146081992/roach.o.d" -o ${OBJECTDIR}/_ext/1146081992/roach.o C:/ECE118_Lab3/roach.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/1146081992/serial.o: C:/ECE118_Lab3/serial.c  .generated_files/flags/default/bd3c45c5bbad091a88fc6d4547ca9fcf892fe330 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1146081992" 
	@${RM} ${OBJECTDIR}/_ext/1146081992/serial.o.d 
	@${RM} ${OBJECTDIR}/_ext/1146081992/serial.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -fno-common -I"../" -MP -MMD -MF "${OBJECTDIR}/_ext/1146081992/serial.o.d" -o ${OBJECTDIR}/_ext/1146081992/serial.o C:/ECE118_Lab3/serial.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/1146081992/timers.o: C:/ECE118_Lab3/timers.c  .generated_files/flags/default/e7e4302fd971035ee69357207cc53cb198bebe25 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1146081992" 
	@${RM} ${OBJECTDIR}/_ext/1146081992/timers.o.d 
	@${RM} ${OBJECTDIR}/_ext/1146081992/timers.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -fno-common -I"../" -MP -MMD -MF "${OBJECTDIR}/_ext/1146081992/timers.o.d" -o ${OBJECTDIR}/_ext/1146081992/timers.o C:/ECE118_Lab3/timers.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/822371831/Part1.o: C:/ECE118_Lab3/Lab3.X/Part1.c  .generated_files/flags/default/91dc701982c2ba9e3fe6ff664c0e174f4fe2fcbf .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/822371831" 
	@${RM} ${OBJECTDIR}/_ext/822371831/Part1.o.d 
	@${RM} ${OBJECTDIR}/_ext/822371831/Part1.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -fno-common -I"../" -MP -MMD -MF "${OBJECTDIR}/_ext/822371831/Part1.o.d" -o ${OBJECTDIR}/_ext/822371831/Part1.o C:/ECE118_Lab3/Lab3.X/Part1.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/1146081992/Part2.o: C:/ECE118_Lab3/Part2.c  .generated_files/flags/default/cc7fa59721d454da74d6894cfff3888be0e8e838 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1146081992" 
	@${RM} ${OBJECTDIR}/_ext/1146081992/Part2.o.d 
	@${RM} ${OBJECTDIR}/_ext/1146081992/Part2.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -fno-common -I"../" -MP -MMD -MF "${OBJECTDIR}/_ext/1146081992/Part2.o.d" -o ${OBJECTDIR}/_ext/1146081992/Part2.o C:/ECE118_Lab3/Part2.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/1146081992/Part4.o: C:/ECE118_Lab3/Part4.c  .generated_files/flags/default/e134c596024b1e19a7dad876f98593c945a1bbf7 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1146081992" 
	@${RM} ${OBJECTDIR}/_ext/1146081992/Part4.o.d 
	@${RM} ${OBJECTDIR}/_ext/1146081992/Part4.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -fno-common -I"../" -MP -MMD -MF "${OBJECTDIR}/_ext/1146081992/Part4.o.d" -o ${OBJECTDIR}/_ext/1146081992/Part4.o C:/ECE118_Lab3/Part4.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/1146081992/Part5.o: C:/ECE118_Lab3/Part5.c  .generated_files/flags/default/b6d02731066cc6267fd905a22972767e8e76526d .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1146081992" 
	@${RM} ${OBJECTDIR}/_ext/1146081992/Part5.o.d 
	@${RM} ${OBJECTDIR}/_ext/1146081992/Part5.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -fno-common -I"../" -MP -MMD -MF "${OBJECTDIR}/_ext/1146081992/Part5.o.d" -o ${OBJECTDIR}/_ext/1146081992/Part5.o C:/ECE118_Lab3/Part5.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/1146081992/Part6.o: C:/ECE118_Lab3/Part6.c  .generated_files/flags/default/41258a718b47a25d55e2067ad16ce3a499881d3b .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1146081992" 
	@${RM} ${OBJECTDIR}/_ext/1146081992/Part6.o.d 
	@${RM} ${OBJECTDIR}/_ext/1146081992/Part6.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -fno-common -I"../" -MP -MMD -MF "${OBJECTDIR}/_ext/1146081992/Part6.o.d" -o ${OBJECTDIR}/_ext/1146081992/Part6.o C:/ECE118_Lab3/Part6.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
${OBJECTDIR}/_ext/1146081992/Stepper.o: C:/ECE118_Lab3/Stepper.c  .generated_files/flags/default/b40d829090731b73d22b066adc802ade406bff7d .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1146081992" 
	@${RM} ${OBJECTDIR}/_ext/1146081992/Stepper.o.d 
	@${RM} ${OBJECTDIR}/_ext/1146081992/Stepper.o 
	${MP_CC}  $(MP_EXTRA_CC_PRE)  -g -x c -c -mprocessor=$(MP_PROCESSOR_OPTION)  -fno-common -I"../" -MP -MMD -MF "${OBJECTDIR}/_ext/1146081992/Stepper.o.d" -o ${OBJECTDIR}/_ext/1146081992/Stepper.o C:/ECE118_Lab3/Stepper.c    -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -mdfp="${DFP_DIR}"  
	
endif

# ------------------------------------------------------------------------------------
# Rules for buildStep: compileCPP
ifeq ($(TYPE_IMAGE), DEBUG_RUN)
else
endif

# ------------------------------------------------------------------------------------
# Rules for buildStep: link
ifeq ($(TYPE_IMAGE), DEBUG_RUN)
${DISTDIR}/Lab3.X.${IMAGE_TYPE}.${OUTPUT_SUFFIX}: ${OBJECTFILES}  nbproject/Makefile-${CND_CONF}.mk    C:/ECE118_Lab3/bootloader320.ld
	@${MKDIR} ${DISTDIR} 
	${MP_CC} $(MP_EXTRA_LD_PRE) -g   -mprocessor=$(MP_PROCESSOR_OPTION)  -o ${DISTDIR}/Lab3.X.${IMAGE_TYPE}.${OUTPUT_SUFFIX} ${OBJECTFILES_QUOTED_IF_SPACED}          -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)      -Wl,--defsym=__MPLAB_BUILD=1$(MP_EXTRA_LD_POST)$(MP_LINKER_FILE_OPTION),--defsym=__MPLAB_DEBUG=1,--defsym=__DEBUG=1,-D=__DEBUG_D,--defsym=_min_heap_size=1024,--no-code-in-dinit,--no-dinit-in-serial-mem,-Map="${DISTDIR}/${PROJECTNAME}.${IMAGE_TYPE}.map",--memorysummary,${DISTDIR}/memoryfile.xml -mdfp="${DFP_DIR}"
	
else
${DISTDIR}/Lab3.X.${IMAGE_TYPE}.${OUTPUT_SUFFIX}: ${OBJECTFILES}  nbproject/Makefile-${CND_CONF}.mk   C:/ECE118_Lab3/bootloader320.ld
	@${MKDIR} ${DISTDIR} 
	${MP_CC} $(MP_EXTRA_LD_PRE)  -mprocessor=$(MP_PROCESSOR_OPTION)  -o ${DISTDIR}/Lab3.X.${IMAGE_TYPE}.${DEBUGGABLE_SUFFIX} ${OBJECTFILES_QUOTED_IF_SPACED}          -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -Wl,--defsym=__MPLAB_BUILD=1$(MP_EXTRA_LD_POST)$(MP_LINKER_FILE_OPTION),--defsym=_min_heap_size=1024,--no-code-in-dinit,--no-dinit-in-serial-mem,-Map="${DISTDIR}/${PROJECTNAME}.${IMAGE_TYPE}.map",--memorysummary,${DISTDIR}/memoryfile.xml -mdfp="${DFP_DIR}"
	${MP_CC_DIR}\\xc32-bin2hex ${DISTDIR}/Lab3.X.${IMAGE_TYPE}.${DEBUGGABLE_SUFFIX} 
endif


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
