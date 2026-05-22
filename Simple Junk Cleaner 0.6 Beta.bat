@echo off
:: Set UTF-8 encoding just in case
chcp 65001 >nul

:: Check for Administrator privileges
net session >nul 2>&1
if %errorLevel% neq 0 (
    echo [!] ERROR: Please run this file AS ADMINISTRATOR!
    pause
    exit
)

title Simple Junk Cleaner v0.6 Beta
color 0b

echo ==================================================
echo    GLOBAL SYSTEM CLEANING STARTED
echo ==================================================

:: Function to calculate size before cleaning
set "getsize=[math]::round((dir -Path 'C:\Windows\Temp','%temp%','C:\Windows\Prefetch' -Recurse -ErrorAction SilentlyContinue | Measure-Object -Property Length -Sum).Sum / 1MB, 2)"

for /f "usebackq tokens=*" %%a in (`powershell -command "%getsize% "`) do set sizeBefore=%%a
set sizeBefore=%sizeBefore:,=.%

echo [1/8] Removing temporary files...
del /q /f /s %temp%\* >nul 2>&1
for /d %%x in (%temp%\*) do rd /s /q "%%x" >nul 2>&1
del /q /f /s C:\Windows\Temp\* >nul 2>&1
for /d %%x in (C:\Windows\Temp\*) do rd /s /q "%%x" >nul 2>&1

echo [2/8] Cleaning Prefetch folder...
del /q /f /s C:\Windows\Prefetch\* >nul 2>&1

echo [3/8] Cleaning thumbnail cache...
del /f /s /q /a %LocalAppData%\Microsoft\Windows\Explorer\thumbcache_*.db >nul 2>&1

echo [4/8] Flushing DNS cache...
ipconfig /flushdns >nul

echo [5/8] Cleaning Windows Update cache...
net stop wuauserv >nul 2>&1
del /q /f /s C:\Windows\SoftwareDistribution\Download\* >nul 2>&1
net start wuauserv >nul 2>&1

echo [6/8] Cleaning DirectX shader cache...
del /q /f /s %LocalAppData%\D3DSCache\* >nul 2>&1

echo [7/8] Emptying Recycle Bin...
rd /s /q %systemdrive%\$Recycle.Bin >nul 2>&1

echo [8/8] Deleting log files...
del /q /f /s C:\Windows\Logs\* >nul 2>&1

:: Calculate size after cleaning and output the result
for /f "usebackq tokens=*" %%a in (`powershell -command "%getsize% "`) do set sizeAfter=%%a
set sizeAfter=%sizeAfter:,=.%

echo --------------------------------------------------
powershell -command "$diff = [math]::round(%sizeBefore% - %sizeAfter%, 2); if ($diff -lt 0) { $diff = 0 }; echo 'Space released: '$diff' MB'"
echo --------------------------------------------------

echo ==================================================
echo    CLEANING COMPLETED!
echo ==================================================
pause