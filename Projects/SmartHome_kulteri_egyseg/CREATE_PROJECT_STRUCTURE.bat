
@echo off
chcp 65001 >nul
setlocal

REM ==================================================
REM GENERAL HARDWARE PROJECT STRUCTURE GENERATOR
REM Run this script from the project root directory.
REM ==================================================

cd /d "%~dp0"

set "PROJECT_NAME=%~nxdp0"
if "%PROJECT_NAME:~-1%"=="\" set "PROJECT_NAME=%PROJECT_NAME:~0,-1%"
for %%I in ("%PROJECT_NAME%") do set "PROJECT_NAME=%%~nxI"

echo.
echo ==========================================
echo   HARDWARE PROJECT INITIALIZER
echo ==========================================
echo.
echo Project: %PROJECT_NAME%
echo Location: %CD%
echo.

REM --------------------------------------------------
REM MAIN DIRECTORIES
REM --------------------------------------------------

mkdir "modules" 2>nul
mkdir "hardware\kicad" 2>nul
mkdir "references\datasheets" 2>nul
mkdir "references\application_notes" 2>nul
mkdir "references\mechanical" 2>nul
mkdir "manufacturing" 2>nul

REM --------------------------------------------------
REM HARDWARE MODULES
REM --------------------------------------------------

mkdir "modules\MCU" 2>nul
mkdir "modules\POWER" 2>nul
mkdir "modules\DISPLAY" 2>nul
mkdir "modules\SENSORS_RTC" 2>nul
mkdir "modules\COMMUNICATION" 2>nul
mkdir "modules\USER_INTERFACE" 2>nul

REM --------------------------------------------------
REM CENTRAL DOCUMENTS
REM Existing files are never overwritten.
REM --------------------------------------------------

if not exist "PROJECT_BRIEF.md" (
    > "PROJECT_BRIEF.md" echo # %PROJECT_NAME%
    >> "PROJECT_BRIEF.md" echo.
    >> "PROJECT_BRIEF.md" echo ## Project description
    >> "PROJECT_BRIEF.md" echo.
    >> "PROJECT_BRIEF.md" echo ## Main objectives
    >> "PROJECT_BRIEF.md" echo.
    >> "PROJECT_BRIEF.md" echo ## General development rules
)

if not exist "REQUIREMENTS.md" (
    > "REQUIREMENTS.md" echo # Requirements
    >> "REQUIREMENTS.md" echo.
    >> "REQUIREMENTS.md" echo ## Functional requirements
    >> "REQUIREMENTS.md" echo.
    >> "REQUIREMENTS.md" echo ## Hardware requirements
    >> "REQUIREMENTS.md" echo.
    >> "REQUIREMENTS.md" echo ## Mechanical requirements
)

if not exist "ARCHITECTURE.md" (
    > "ARCHITECTURE.md" echo # System architecture
    >> "ARCHITECTURE.md" echo.
    >> "ARCHITECTURE.md" echo ## Main components
    >> "ARCHITECTURE.md" echo.
    >> "ARCHITECTURE.md" echo ## Interfaces and connections
    >> "ARCHITECTURE.md" echo.
    >> "ARCHITECTURE.md" echo ## Power architecture
)

if not exist "DECISIONS.md" (
    > "DECISIONS.md" echo # Design decisions
    >> "DECISIONS.md" echo.
    >> "DECISIONS.md" echo Document approved technical decisions here.
)

if not exist "DEVELOPMENT_LOG.md" (
    > "DEVELOPMENT_LOG.md" echo # Development log
    >> "DEVELOPMENT_LOG.md" echo.
    >> "DEVELOPMENT_LOG.md" echo ## Progress
    >> "DEVELOPMENT_LOG.md" echo.
    >> "DEVELOPMENT_LOG.md" echo ## Pending tasks
)

REM --------------------------------------------------
REM FINISH
REM --------------------------------------------------

echo.
echo ==========================================
echo   PROJECT STRUCTURE CREATED
echo ==========================================
echo.
echo Existing files were preserved.
echo.
echo Created structure:
tree /A
echo.
pause

