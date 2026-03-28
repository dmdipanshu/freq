@echo off
title Freqtrade Trading Bot
color 0A

echo ===================================================
echo   Starting Freqtrade Bot (HFScalpMaster Strategy)
echo ===================================================
echo.

cd /d "C:\Users\dmcom\OneDrive\Desktop\freqtrade-develop\freqtrade-develop"

echo Activating Python Virtual Environment...
call .\.venv\Scripts\activate.bat

echo.
echo Launching the bot...
echo.
freqtrade trade --config user_data/config.json --strategy HFScalpMaster

echo.
echo Bot stopped or crashed!
pause
