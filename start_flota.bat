@echo off
chcp 65001 >nul
set "PYTHONIOENCODING=utf-8"

echo ====================================================
echo   START FLOTY BOTOW + STATYSTYK (MEXC / KRAKEN)
echo ====================================================
echo.

REM --- 1. Aktywacja srodowiska Conda (base) ---
set "CONDA_ACTIVATE="
if exist "%USERPROFILE%\anaconda3\Scripts\activate.bat" set "CONDA_ACTIVATE=%USERPROFILE%\anaconda3\Scripts\activate.bat"
if not defined CONDA_ACTIVATE if exist "%USERPROFILE%\miniconda3\Scripts\activate.bat" set "CONDA_ACTIVATE=%USERPROFILE%\miniconda3\Scripts\activate.bat"
if not defined CONDA_ACTIVATE if exist "%LOCALAPPDATA%\anaconda3\Scripts\activate.bat" set "CONDA_ACTIVATE=%LOCALAPPDATA%\anaconda3\Scripts\activate.bat"
if not defined CONDA_ACTIVATE if exist "%LOCALAPPDATA%\miniconda3\Scripts\activate.bat" set "CONDA_ACTIVATE=%LOCALAPPDATA%\miniconda3\Scripts\activate.bat"
if not defined CONDA_ACTIVATE if exist "C:\ProgramData\anaconda3\Scripts\activate.bat" set "CONDA_ACTIVATE=C:\ProgramData\anaconda3\Scripts\activate.bat"
if not defined CONDA_ACTIVATE if exist "C:\ProgramData\miniconda3\Scripts\activate.bat" set "CONDA_ACTIVATE=C:\ProgramData\miniconda3\Scripts\activate.bat"
if not defined CONDA_ACTIVATE if exist "D:\anaconda3\Scripts\activate.bat" set "CONDA_ACTIVATE=D:\anaconda3\Scripts\activate.bat"
if not defined CONDA_ACTIVATE if exist "D:\miniconda3\Scripts\activate.bat" set "CONDA_ACTIVATE=D:\miniconda3\Scripts\activate.bat"

if defined CONDA_ACTIVATE (
    echo [INFO] Aktywuje Conda: "%CONDA_ACTIVATE%"
    call "%CONDA_ACTIVATE%" base
) else (
    echo [UWAGA] Nie znaleziono activate.bat - uzywam domyslnego python z PATH.
)
echo.

REM --- 2. Boty MEXC (folder D:\phyton) ---
call :LAUNCH "MEXC_INDEX_v6_9"  "D:\phyton" "bot_index_v6_9.py"
call :LAUNCH "MEXC_ALT_v10_6"   "D:\phyton" "Bot_v10_6_Pro.py"
call :LAUNCH "MEXC_MIDCAP_v2_2" "D:\phyton" "Bot_M15_MidCap_v2_3_Pro.py"
call :LAUNCH "MEXC_SMC_v9"      "D:\phyton" "AsyncMexcSMCBot_v9_0.py"
call :LAUNCH "Układ"      "D:\phyton\uklad" "mexc_bot.py"
REM --- 3. Boty MEXC (podfolder D:\phyton\MEXC) ---
call :LAUNCH "MEXC_JPY_v1"      "D:\phyton\MEXC" "jpy_mexc_live_v1.py"
REM Wpisz dokladna nazwe i folder bota BTC H1, potem usun "REM ":
REM call :LAUNCH "MEXC_BTC_H1"  "D:\phyton\MEXC" "TWOJ_BOT_BTC_H1.py"

REM --- 4. Boty KRAKEN (folder D:\phyton\KRAKEN) ---
call :LAUNCH "KRAKEN_ALT_v10_7"    "D:\phyton\KRAKEN" "Bot_Kraken_v10_7_Pro.py"
call :LAUNCH "KRAKEN_MIDCAP_v1_8"  "D:\phyton\KRAKEN" "Bot_Kraken_MidCap_M15_v1_8.py"
REM Wylaczone boty (nie uruchamiaja sie, dopoki jest REM):
REM call :LAUNCH "KRAKEN_PAXG_M30" "D:\phyton\KRAKEN" "Bot_Kraken_PAXG_JIFU_v3_Pro.py"
REM call :LAUNCH "KRAKEN_SMC_v1_2" "D:\phyton\KRAKEN" "Bot_Kraken_SMC_Async_v1_2.py"

REM --- 5. Statystyki i archiwum (raport 4h + podsumowania 23:55) ---
timeout /t 4 /nobreak >nul
call :LAUNCH "STATS_MEXC"   "D:\phyton"        "stats_his9_mexc.py"
call :LAUNCH "STATS_KRAKEN" "D:\phyton\KRAKEN" "stats_his_kraken5.py"

echo.
echo Gotowe! Sprawdz powyzej, czy zadnego pliku nie pominieto.
pause
exit /b

:LAUNCH
set "WIN_TITLE=%~1"
set "WORK_DIR=%~2"
set "SCRIPT_FILE=%~3"
if not exist "%WORK_DIR%\%SCRIPT_FILE%" (
    echo [POMINIETO] Brak pliku: "%WORK_DIR%\%SCRIPT_FILE%"
    exit /b
)
echo [START] %WIN_TITLE% ^> %SCRIPT_FILE%
start "%WIN_TITLE%" /D "%WORK_DIR%" cmd /k "chcp 65001 >nul && python %SCRIPT_FILE%"
timeout /t 3 /nobreak >nul
exit /b