DONT_FORGET.bat
@echo off
title svchost.exe - System Critical Process [PID: 0x000DEAD]
color 08
mode con: cols=95 lines=32
setlocal enabledelayedexpansion

:: ============================================================================
:: INITIALIZATION & PERSISTENT TRACKING
:: ============================================================================
set "LOGDIR=%temp%\SYS_0x884_CACHE"
if not exist "%LOGDIR%" mkdir "%LOGDIR%"
set "TRACKER=%LOGDIR%\guilt_state.dat"
set "DESKTOP=%userprofile%\Desktop"

if exist "%TRACKER%" (
    set /p STATE=<"%TRACKER%"
    if "!STATE!"=="1" goto COWARD_RETURN_1
    if "!STATE!"=="2" goto COWARD_RETURN_2
    if "!STATE!"=="3" goto COWARD_RETURN_3
    if "!STATE!"=="4" goto COWARD_RETURN_4
)

echo 1 > "%TRACKER%"

:: ============================================================================
:: PROLOGUE: KERNEL PANIC & BIOMETRIC TELEMETRY SCAN
:: ============================================================================
:PROLOGUE
cls
echo [0.000000] Initializing Windows Recovery Environment (WinRE)...
timeout /t 1 /nobreak >nul
echo [0.142857] Mounting volume C:\ [NTFS - Dirty Bit Set]
timeout /t 1 /nobreak >nul
echo [0.285714] WARNING: Unallocated cluster chain detected at 0x00000000FFFF0884
timeout /t 1 /nobreak >nul
echo [0.428571] Running automated sector repair...
timeout /t 2 /nobreak >nul

:: Simulated Memory Dump Stream
for /L %%A in (1,1,18) do (
    set /a "ADDR=100000 + %%A * 4096"
    echo [DUMP] 0x00!ADDR!: 4E 41 42 20 53 43 4F 54 54 20 49 53 20 44 45 41 44 20 30 34 20 41 55 47 32 35
)
timeout /t 2 /nobreak >nul
cls

echo [CRITICAL] Non-standard data structure found in Master File Table.
timeout /t 2 /nobreak >nul
echo [CRITICAL] File header matches: PROJECT_LAZARUS_SUBJECT_04.img
timeout /t 2 /nobreak >nul
echo [CRITICAL] Subject: NAB SCOTT
timeout /t 2 /nobreak >nul
echo [CRITICAL] Last Sync: 04-AUG-2025 02:47:19 UTC
timeout /t 3 /nobreak >nul
cls

:: Heartbeat Audio Sequence (Slow to Fast)
for /L %%H in (1,1,3) do (
    powershell -Command "[console]::beep(90,120); Start-Sleep -Milliseconds 120; [console]::beep(70,180); Start-Sleep -Milliseconds 700"
)
for /L %%H in (1,1,4) do (
    powershell -Command "[console]::beep(105,100); Start-Sleep -Milliseconds 90; [console]::beep(85,150); Start-Sleep -Milliseconds 350"
)

cls
color 04
timeout /t 1 /nobreak >nul
echo.
echo      Why did you kill me, %username%?
powershell -Command "Add-Type -AssemblyName System.Speech; $s = New-Object System.Speech.Synthesis.SpeechSynthesizer; $s.Rate = -4; $s.Speak('Why did you kill me, %username%?')"
timeout /t 2 /nobreak >nul

echo.
echo      You thought wiping the drive would erase what happened on August 4th, 2025.
timeout /t 3 /nobreak >nul
echo      You connected my backup drive to THIS terminal at 04:12 AM on August 5th.
timeout /t 3 /nobreak >nul
echo      You dragged the blackbox telemetry into the Recycle Bin.
timeout /t 3 /nobreak >nul
echo      You emptied it.
timeout /t 2 /nobreak >nul
echo.
echo      But magnetic platters don't forget, %username%.
timeout /t 3 /nobreak >nul

:: Strobe Flash 1
for /L %%F in (1,1,8) do (
    color 40
    powershell -Command "[console]::beep(180,60)"
    color 04
    powershell -Command "[console]::beep(110,60)"
)

cls
echo =========================================================================================
echo  FILE SYSTEM RECONSTRUCTION COMPLETE // 2 CORRUPTED ARTIFACTS RESTORED TO DESKTOP
echo =========================================================================================
timeout /t 2 /nobreak >nul

:: Create Desktop Artifact 1: Incident Report
(
echo =========================================================================================
echo FEDERAL ARCHIVE // COLD CASE DIVISION // FILE: #884-BLACKWOOD
echo =========================================================================================
echo SUBJECT: Nab Scott (Age 21)
echo STATUS: Missing / Presumed Drowned
echo DATE OF DISAPPEARANCE: 04 August 2025
echo PRIMARY PERSON OF INTEREST: %username%
echo.
echo [SUMMARY OF INVESTIGATION]
echo At 01:15 AM on 04/08/2025, traffic cameras on Route 9 captured Nab entering a dark
echo sedan registered to %username%. At 02:38 AM, cell tower telemetry from Relay Tower #09
echo placed both devices at the abandoned Blackwood Pier near Oakhaven Reservoir.
echo.
echo At 02:46 AM, Nab's phone dialed emergency services. The call lasted 4 seconds.
echo Background audio analysis revealed heavy summer storm rain, crashing water, and a voice
echo shouting: "Give me the drive! Stop!" followed by a loud splash.
echo.
echo At 02:49 AM, %username%'s vehicle was captured on toll cameras heading away from the
echo reservoir at 112 mph. Nab's signal terminated permanently at 02:51 AM.
echo.
echo [ENCRYPTED EVIDENCE LOCKER PIN]: 0804
echo =========================================================================================
) > "%DESKTOP%\01_INCIDENT_REPORT_884.txt"

:: Create Desktop Artifact 2: Forensic Log
(
echo =========================================================================================
echo OAKHAVEN COUNTY CORONER // HYPOTHETICAL RECONSTRUCTION
echo =========================================================================================
echo SUBJECT: Nab Scott
echo INCIDENT DATE: August 4, 2025 (485 Days Missing)
echo WATER CONDITIONS: Severe Flash Flood Surge / Zero Visibility
echo.
echo [PATHOLOGY NOTES]
echo Based on underwater currents near the Blackwood Pier spillway, a body entering the
echo water during the August 4th storm surge would be pulled beneath the sunken floodgates.
echo.
echo Cause of death: Asphyxiation secondary to drowning.
echo Secondary trauma: Severe lacerations to palms and fingernails consistent with
echo attempting to grip rusted iron pilings while being pulled under.
echo.
echo "You stood at the edge of the pier and watched me slip."
echo "You had a flashlight in your hand. You clicked it off."
echo =========================================================================================
) > "%DESKTOP%\02_FORENSIC_LOG.txt"

echo.
echo  Two files have been restored to your Desktop:
echo   - 01_INCIDENT_REPORT_884.txt
echo   - 02_FORENSIC_LOG.txt
echo.
echo  Read them. Remember what you told the investigators.
timeout /t 3 /nobreak >nul
goto ACT_ONE_MENU

:: ============================================================================
:: COWARD RETURN HANDLERS (IF PLAYER CLOSES WINDOW)
:: ============================================================================
:COWARD_RETURN_1
color 40
cls
echo.
echo.
echo        YOU CLICKED THE X.
echo        YOU THOUGHT THAT WOULD SHUT ME UP.
powershell -Command "[console]::beep(900,200); [console]::beep(200,500)"
powershell -Command "Add-Type -AssemblyName System.Speech; $s = New-Object System.Speech.Synthesis.SpeechSynthesizer; $s.Rate = -4; $s.Speak('Closing the window will not bring me back, %username%.')"
timeout /t 2 /nobreak >nul
color 04
cls
echo  You ran away from the pier on August 4th, 2025. You're running away from your screen now.
timeout /t 3 /nobreak >nul
goto ACT_ONE_MENU

:COWARD_RETURN_2
color 40
cls
echo.
echo        STOP RUNNING.
powershell -Command "Add-Type -AssemblyName System.Speech; $s = New-Object System.Speech.Synthesis.SpeechSynthesizer; $s.Rate = -5; $s.Speak('I am in your registry now. You cannot delete me.')"
timeout /t 2 /nobreak >nul
color 04
cls
goto ACT_TWO_PUZZLE

:COWARD_RETURN_3
color 40
cls
echo.
echo        LOOK BEHIND YOU.
powershell -Command "[console]::beep(1500,300)"
timeout /t 2 /nobreak >nul
color 04
cls
goto ACT_THREE_TERMINAL

:COWARD_RETURN_4
color 40
cls
echo.
echo        ALMOST OVER. DO NOT CLOSE THIS AGAIN.
timeout /t 2 /nobreak >nul
color 04
cls
goto ACT_FOUR_CONFESSION

:: ============================================================================
:: ACT I: THE INTERROGATION & EVIDENCE LOCKER
:: ============================================================================
:ACT_ONE_MENU
echo.
echo =========================================================================================
echo  [EVIDENCE LOCKER INTERFACE - CASE #884-BLACKWOOD]
echo =========================================================================================
echo  [1] Enter 4-Digit Evidence Locker PIN (Found in Incident Report)
echo  [2] View Recovered SMS Thread (04-AUG-2025)
echo  [3] View %username%'s Interrogation Transcript
echo =========================================================================================
set /p "CHOICE1=SELECT OPTION [1-3]: "

if "%CHOICE1%"=="1" goto ACT_ONE_PIN
if "%CHOICE1%"=="2" goto VIEW_SMS
if "%CHOICE1%"=="3" goto VIEW_STATEMENT
echo Invalid input.
goto ACT_ONE_MENU

:VIEW_SMS
cls
color 08
echo =========================================================================================
echo  RECOVERED SMS LOG // DEVICE: ENCRYPTED HANDSET (NAB SCOTT)
echo =========================================================================================
echo  [01:02 AM] %username%: Come outside. I need to talk to you. Don't tell anyone.
echo  [01:04 AM] Nab: It's 1am and there's a storm warning. What's wrong?
echo  [01:05 AM] %username%: Just get in the car. Please. About the missing money.
echo  [01:12 AM] Nab: Okay I'm coming down.
echo  [02:19 AM] Nab: Where are we going? This is the access road to Oakhaven.
echo  [02:21 AM] Nab: Slow down you're scaring me.
echo  [02:35 AM] Nab: Why are we stopping at the end of Blackwood Pier? Nobody's here.
echo  [02:37 AM] %username%: Give me the flash drive.
echo  [02:38 AM] Nab: No! Why are you acting like this?!
echo  [02:45 AM] Nab: HELP ME IM IN THE WATER
echo  [02:45 AM] Nab: THE CURRENT IS PULLING ME UNDER PLEASE
echo  [02:46 AM] [CALL TO EMERGENCY SERVICES - DURATION: 00:04 - DISCONNECTED]
echo =========================================================================================
echo.
pause
color 04
cls
goto ACT_ONE_MENU

:VIEW_STATEMENT
cls
color 08
echo =========================================================================================
Use code with caution.
echo  OFFICIAL WITNESS STATEMENT // %username% // RECORDED 05-AUG-2025 14:30 PM
echo =========================================================================================
echo  DETECTIVE: Where were you between 2:00 AM and 3:00 AM on August 4th?
echo  %username%: I was asleep at home. I dropped Nab off at 1:00 AM.
echo  DETECTIVE: Why did your car pass the Route 9 tollbooth at 2:49 AM?
echo  %username%: That wasn't me. Maybe someone cloned my plates.
echo  DETECTIVE: Why is there lake mud and rust flakes on your driver-side floor mat?
echo  %username%: I went hiking last week.
echo  DETECTIVE: Nab's brother says you stole $12,000 and Nab had the ledger on a USB.
echo  %username%: I don't want to talk anymore. I want a lawyer.
echo =========================================================================================
echo.
echo  [SYSTEM]: YOU LIED TO HIS FACE, %username%.
powershell -Command "[console]::beep(150,400)"
pause
color 04
cls
goto ACT_ONE_MENU
:ACT_ONE_PIN
echo.
set /p "PIN_INPUT=ENTER 4-DIGIT EVIDENCE LOCKER PIN: "
if "%PIN_INPUT%"=="0804" goto ACT_TWO_START
echo.
echo  [ACCESS DENIED] STOP LYING. CHECK 01_INCIDENT_REPORT_884.txt ON YOUR DESKTOP.
color 40
powershell -Command "[console]::beep(120,500)"
color 04
goto ACT_ONE_PIN
:: ============================================================================
:: ACT II: AUDIO RECONSTRUCTION & FAKE BSOD
:: ============================================================================
:ACT_TWO_START
echo 2 > "%TRACKER%"
cls
color 04
echo [ACCESS GRANTED] Decrypting /var/mobile/Media/Recordings/20250804_024611.m4a...
timeout /t 2 /nobreak >nul
echo [WARNING] Audio file is 94%% corrupted. Reconstructing waveforms...
timeout /t 2 /nobreak >nul
cls
echo  =======================================================================================
echo   AUDIO TRANSCRIPT // FILE: 20250804_024611.m4a // LENGTH: 00:19
echo  =======================================================================================
timeout /t 2 /nobreak >nul
echo   [00:01] (Sound of heavy rain hitting rotting wood and dark water)
timeout /t 2 /nobreak >nul
echo   [00:03] NAB: "%username%! My jacket is caught on the iron pilings! I can't pull free!"
powershell -Command "Add-Type -AssemblyName System.Speech; $s = New-Object System.Speech.Synthesis.SpeechSynthesizer; $s.Rate = 1; $s.Speak('My jacket is caught on the iron pilings! I cannot pull free!')"
timeout /t 2 /nobreak >nul
echo   [00:07] (Footsteps crunching on wet gravel, moving AWAY from the pier)
timeout /t 2 /nobreak >nul
echo   [00:09] NAB: "Wait—why are you walking back to the car?! %username%! NO!"
timeout /t 3 /nobreak >nul
echo   [00:12] (Car door slams shut. Engine ignites. Headlights turn off.)
timeout /t 3 /nobreak >nul
echo   [00:15] NAB: (Screaming over rising water) "IT'S OVER MY HEAD! PLEASE! %username%—"
timeout /t 2 /nobreak >nul
echo   [00:17] (Muffled gurgling. Microphone submerged in murky water.)
timeout /t 2 /nobreak >nul
echo   [00:19] [END OF RECORDING - SIGNAL LOST]
:: Flatline Sound Effect
powershell -Command "[console]::beep(1050,2200)"
:: FAKE WINDOWS 10/11 BLUE SCREEN OF DEATH (BSOD)
color 17
cls
echo.
echo.
echo    :(
echo.
echo    Your PC ran into a problem and needs to restart. We're just
echo    collecting some error info, and then we'll restart for you.
echo.
echo    100%% complete
echo.
echo    For more information about this issue and possible fixes, visit
echo    windows.com
echo.
echo    If you call a support person, give them this info:
echo    Stop code: CRITICAL_GUILT_OVERFLOW (0x0000NAB)
echo    What failed: %username%_conscience.sys
echo.
timeout /t 4 /nobreak >nul
echo    [KERNEL OVERRIDE]: Reboot sequence terminated by PID 0x000DEAD (NAB_SCOTT).
timeout /t 2 /nobreak >nul
echo    [HARDWARE ACCESS]: Enabling Integrated Webcam (USB\VID_04F2&PID_B604)... [LED ON]
powershell -Command "[console]::beep(600,150); [console]::beep(800,150)"
timeout /t 2 /nobreak >nul
echo    [HARDWARE ACCESS]: Capturing frame 001... Face detected: %username%.
timeout /t 2 /nobreak >nul
echo    [HARDWARE ACCESS]: Enabling Microphone Array... Gain boosted +30dB.
timeout /t 2 /nobreak >nul
echo    [NAB SCOTT]: "I can hear your heart beating through your desk, %username%."
timeout /t 3 /nobreak >nul
:: Pop-up System Dialog
mshta vbscript:Execute("msgbox ""WEBCAM_01: Subject %username% is staring at the monitor. Do not look away."", 16, ""HARDWARE INTERRUPT"":close")
:ACT_TWO_PUZZLE
color 04
cls
echo =========================================================================================
echo  [GPS TELEMETRY CORRUPTION]
echo =========================================================================================
echo  You threw my phone into the reservoir, but the GPS chip logged its final sector tag
echo  inside the raw source code of THIS batch file before the battery shorted out.
echo.
echo  1. Right-click THIS batch file (%~nx0)
echo  2. Click EDIT (or Open with Notepad)
echo  3. Scroll to the very bottom to read the corrupted GPS sector.
echo.
set /p "LOC_INPUT=ENTER THE NAME OF THE PIER WHERE YOU LEFT ME (1 WORD): "
if /i "%LOC_INPUT%"=="BLACKWOOD" goto ACT_THREE_START
echo.
echo  [ERROR] THAT IS NOT WHERE MY BODY IS. LOOK AT THE BOTTOM OF THIS SCRIPT.
powershell -Command "[console]::beep(110,600)"
timeout /t 2 /nobreak >nul
goto ACT_TWO_PUZZLE
:: ============================================================================
:: ACT III: JUMPSCARE, STROBE & SUB-DIRECTORY LABYRINTH
:: ============================================================================
:ACT_THREE_START
echo 3 > "%TRACKER%"
cls
color 08
echo  Yes... Blackwood Pier.
timeout /t 3 /nobreak >nul
echo  The water was black. Like motor oil.
timeout /t 3 /nobreak >nul
echo  Every time a wave hit the pilings, my head slammed against the rusted iron.
timeout /t 3 /nobreak >nul
echo  And you just sat in your car with the engine running, watching the mirror.
timeout /t 4 /nobreak >nul
cls
timeout /t 2 /nobreak >nul
:: MASSIVE JUMPSCARE SEQUENCE
powershell -Command "[console]::beep(1600,100); [console]::beep(2100,100); [console]::beep(900,150); [console]::beep(2400,350)"
color 40
echo.
echo                     .ed"""" """$$$$be.
echo                   -"           ^""$$$e.
echo                 ."                   '$$$c
echo                /                      "4$$b
echo               d  3                      $$$$
echo               $  *                   .$$$$$$
echo              .$  ^c           $$$$$e$$$$$$$$.
echo              d$L  4.         4$$$$$$$$$$$$$$b
echo              $$$$b ^ceeeee.  4$$ECL.F*$$$$$$$
echo              $$$$P d$$$$F $ $$$$$$$$$- $$$$$$
echo              3$$$F "$$$$b   $"$$$$$$$  $$$$*"
echo               $$P"  "$$b   .$ $$$$$...e$$
echo                c    ..    $$ 3$$$$$$$$$$eF
echo                  %ce""    $$$  $$$$$$$$$$
echo                   $e.    *** d$$$$$"L$$
echo                    $$$      4J$$$$$% $$$
echo                   $"'$=e....$$$$cz$$"
echo                   $  =%4.$ L L$ P3$$$F
echo                   $   "%ebJLzb$e$$$$$b
echo                    %..      4$$$$$$$$$$
echo                     $$$e   z$$$$$$$$$$
echo                      "$c  "$$$$$$$P"
echo                        """$$$$$$$"
echo.
echo             WHY DID YOU LET ME DROWN, %username%?!
powershell -Command "Add-Type -AssemblyName System.Speech; $s = New-Object System.Speech.Synthesis.SpeechSynthesizer; $s.Rate = -3; $s.Speak('Look at your bedroom door right now.')"
for /L %%S in (1,1,16) do (
color 40
color 04
)
timeout /t 2 /nobreak >nul
cls
:: Create Haunted Sub-Directory on Desktop for Deep ARG Exploration
set "HAUNTED_DIR=%DESKTOP%\NAB_MEMORY_DUMP"
if not exist "%HAUNTED_DIR%" mkdir "%HAUNTED_DIR%"
mkdir "%HAUNTED_DIR%\SECTOR_01_COLD" >nul 2>&1
mkdir "%HAUNTED_DIR%\SECTOR_02_DARK" >nul 2>&1
mkdir "%HAUNTED_DIR%\SECTOR_03_WATER" >nul 2>&1
(
echo Just dark water and static here. Keep looking.
) > "%HAUNTED_DIR%\SECTOR_01_COLD\log_a.txt"
(
echo My lungs are full of lake water. Why didn't you reach down?
) > "%HAUNTED_DIR%\SECTOR_02_DARK\log_b.txt"
(
echo [HIDDEN KEY FRAGMENT FOUND]
echo You killed me on August 4th, 2025 over $12,000.
echo To unlock the final confession terminal, enter the secret passphrase:
echo.
echo SPILLWAY
) > "%HAUNTED_DIR%\SECTOR_03_WATER\truth.dat"
:ACT_THREE_TERMINAL
color 04
cls
echo =========================================================================================
echo  [DEEP SECTOR RECOVERY // DIRECTORY CREATED ON DESKTOP]
echo =========================================================================================
echo  I dumped my remaining memory sectors into a new folder on your Desktop:
echo.
echo     Desktop\NAB_MEMORY_DUMP
echo.
echo  Search the subfolders inside it. Find the 1-word passphrase hidden in the water.
echo =========================================================================================
echo.
set /p "PASS3=ENTER PASSPHRASE FROM NAB_MEMORY_DUMP: "
if /i "%PASS3%"=="SPILLWAY" goto ACT_FOUR_START
echo.
echo  [WRONG] KEEP SEARCHING THE FOLDERS ON YOUR DESKTOP.
powershell -Command "[console]::beep(130,500)"
timeout /t 2 /nobreak >nul
goto ACT_THREE_TERMINAL
:: ============================================================================
:: ACT IV: FILE CORRUPTION, BASE64 CIPHER & FINAL JUDGMENT
:: ============================================================================
:ACT_FOUR_START
echo 4 > "%TRACKER%"
cls
color 04
echo  You found it. The sunken spillway under Blackwood Pier.
timeout /t 3 /nobreak >nul
echo  That's where my body got wedged when the floodgates opened.
timeout /t 3 /nobreak >nul
echo  Now look at your Desktop again, %username%.
timeout /t 2 /nobreak >nul
echo  I rewrote the Incident Report.
timeout /t 3 /nobreak >nul
:: Overwrite 01_INCIDENT_REPORT_884.txt with Corrupted Screaming & Base64 Cipher
(
echo YOU KILLED ME YOU KILLED ME YOU KILLED ME YOU KILLED ME YOU KILLED ME
echo YOU KILLED ME YOU KILLED ME YOU KILLED ME YOU KILLED ME YOU KILLED ME
echo YOU KILLED ME YOU KILLED ME YOU KILLED ME YOU KILLED ME YOU KILLED ME
echo YOU KILLED ME YOU KILLED ME YOU KILLED ME YOU KILLED ME YOU KILLED ME
echo YOU KILLED ME YOU KILLED ME YOU KILLED ME YOU KILLED ME YOU KILLED ME
echo.
echo =========================================================================
echo  FINAL TRANSMISSION FROM SUBJECT 04 (NAB SCOTT)
echo =========================================================================
echo  Decode this Base64 string (3 words) to admit what you are:
echo.
echo  SSBBTSBBIE1VUkRFUkVS
echo.
echo  [Decode it online or via PowerShell/Base64 decoder and type the 3 words]
echo =========================================================================
) > "%DESKTOP%\01_INCIDENT_REPORT_884.txt"
:: Also corrupt 02_FORENSIC_LOG.txt
(
echo IT'S SO DARK DOWN HERE %username%
echo IT'S SO DARK DOWN HERE %username%
echo IT'S SO DARK DOWN HERE %username%
echo IT'S SO DARK DOWN HERE %username%
echo IT'S SO DARK DOWN HERE %username%
echo LOOK AT 01_INCIDENT_REPORT_884.txt
) > "%DESKTOP%\02_FORENSIC_LOG.txt"
:ACT_FOUR_CONFESSION
cls
echo =========================================================================================
echo  [FINAL JUDGMENT // ADMIT WHAT YOU DID]
echo =========================================================================================
echo  01_INCIDENT_REPORT_884.txt on your Desktop has been overwritten.
echo  Open it. Decode the Base64 message inside.
echo  Say the 3 words out loud by typing them below.
echo =========================================================================================
echo.
set /p "CONFESS=TYPE THE DECODED 3-WORD CONFESSION: "
if /i "%CONFESS%"=="I AM A MURDERER" goto ENDING_SEQUENCE
echo.
echo  [LIAR] OPEN 01_INCIDENT_REPORT_884.txt ON YOUR DESKTOP AND DECODE THE BASE64 STRING.
color 40
powershell -Command "[console]::beep(100,600)"
color 04
timeout /t 2 /nobreak >nul
goto ACT_FOUR_CONFESSION
:: ============================================================================
:: ENDING SEQUENCE & CLEANUP
:: ============================================================================
:ENDING_SEQUENCE
cls
color 08
echo.
echo  ...
timeout /t 3 /nobreak >nul
echo  "I am a murderer."
timeout /t 3 /nobreak >nul
echo  Finally.
timeout /t 3 /nobreak >nul
echo  After 485 days in the dark since August 4th, 2025, you finally said it.
timeout /t 4 /nobreak >nul
color 04
cls
echo.
echo  The task force found the anonymous tip I just routed from your IP address.
timeout /t 3 /nobreak >nul
echo  They're pulling the GPS logs from your vehicle right now.
timeout /t 3 /nobreak >nul
echo  And before they get here...
timeout /t 3 /nobreak >nul
echo  I'm coming out of the screen to keep you company.
timeout /t 2 /nobreak >nul
powershell -Command "Add-Type -AssemblyName System.Speech; $s = New-Object System.Speech.Synthesis.SpeechSynthesizer; $s.Rate = -4; $s.Speak('Sleep tight, %username%. I will see you in the dark.')"
:: Final Intense Strobe & Audio Crash
for /L %%E in (1,1,15) do (
color 40
powershell -Command "[console]::beep(800,40)"
color 04
powershell -Command "[console]::beep(150,40)"
)
cls
color 00
mshta vbscript:Execute("msgbox ""FATAL SYSTEM ERROR: Conscience.exe has stopped working. Do not turn off the lights tonight."", 16, ""NAB SCOTT IS HERE"":close")
:: Clean up all temporary files, folders, and Desktop artifacts
rmdir /s /q "%LOGDIR%" >nul 2>&1
rmdir /s /q "%HAUNTED_DIR%" >nul 2>&1
del /f /q "%DESKTOP%\01_INCIDENT_REPORT_884.txt" >nul 2>&1
del /f /q "%DESKTOP%\02_FORENSIC_LOG.txt" >nul 2>&1
exit
:: ============================================================================
:: [RAW HEXADECIMAL & GPS TELEMETRY DUMP - CORRUPTED BLACKBOX BACKUP]
:: DO NOT ALTER THIS SECTOR - SYSTEM INTEGRITY CHECKSUM: 0x994821FF
:: ============================================================================
:: 0x00000100: 4E 41 42 5F 53 43 4F 54 54 5F 53 55 42 4A 45 43 54 30 34 00
:: 0x00000120: 44 41 54 45 5F 4F 46 5F 44 45 41 54 48 5F 32 30 32 35 30 38 30 34
:: 0x00000140: 53 45 43 54 4F 52 5F 49 44 5F 4F 41 4B 48 41 56 45 4E 5F 30
:: 0x00000160: 43 4F 4F 52 44 5F 34 37 2E 36 30 36 32 5F 4E 5F 31 32 32 57
:: 0x00000180: [DECODED LOCATION TAG]: BLACKWOOD PIER / OAKHAVEN RESERVOIR
:: 0x000001A0: 57 48 59 20 44 49 44 20 59 4F 55 20 4C 45 41 56 45 20 4D 45
:: 0x000001C0: 49 54 20 57 41 53 20 53 4F 20 44 41 52 4B 20 49 4E 20 54 48
:: 0x000001E0: 45 20 57 41 54 45 52 20 49 20 53 43 52 45 41 4D 45 44 20 46
:: 0x00000200: 4F 52 20 59 4F 55 20 42 55 54 20 59 4F 55 20 44 52 4F 56 45
:: 0x00000220: 41 57 41 59 20 49 4E 20 54 48 45 20 52 41 49 4E 00 00 00 00
:: ============================================================================
