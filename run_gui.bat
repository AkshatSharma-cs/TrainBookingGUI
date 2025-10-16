@echo off
echo ================================================
echo  Train Ticket Booking System - GUI Version
echo ================================================
echo.

REM Check if JDBC driver exists
if not exist lib/* (
    echo [ERROR] MySQL JDBC driver not found in /lib folder!
    echo Please download mysql-connector-j-x.x.x.jar and place it in:
    echo     TrainBookingGUI\lib\
    pause
    exit /b 1
)

echo [1/2] Compiling Java files...
javac -cp "lib/*;src" src\*.java

if %ERRORLEVEL% NEQ 0 (
    echo.
    echo [ERROR] Compilation failed! Please check for errors.
    pause
    exit /b 1
)

REM === OPTIONAL: Run DB connectivity test ===
echo.
echo -----------------------------------------------
echo  Running DB Connectivity Test (AdminServiceGUI)
echo -----------------------------------------------
java -cp "lib/*;src" AdminServiceGUI
echo -----------------------------------------------
echo.

REM === Uncomment below to skip GUI launch during testing ===
REM goto end

echo [2/2] Starting GUI Application...
echo.
echo ================================================
echo  Application is starting...
echo  Look for the main window!
echo ================================================
echo.

java -cp "lib/*;src" TrainBookingGUI

:end
echo.
echo Application closed.
pause
