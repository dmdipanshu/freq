@echo off
title Freqtrade — UltraScalp BTC/ETH Bot
color 0B

echo ================================================================
echo   UltraScalp BTC/ETH  ^|  Sub-Minute HFT  ^|  Freqtrade 2026
echo ================================================================
echo.
echo  Strategy : UltraScalpBTCETH
echo  Pairs    : BTC/USDT, ETH/USDT only
echo  timeframe: 1m  (sub-minute reactivity via 5s throttle)
echo  Web UI   : http://127.0.0.1:8081
echo.

cd /d "C:\Users\dmcom\OneDrive\Desktop\freqtrade-develop\freqtrade-develop"

echo Activating Python Virtual Environment...
call .\.venv\Scripts\activate.bat

echo.
echo Launching UltraScalp Bot...
echo.

freqtrade trade ^
    --config user_data/config_ultra.json ^
    --strategy UltraScalpBTCETH ^
    --logfile user_data/logs/ultra_scalp.log

echo.
echo Bot stopped or crashed!  Check user_data/logs/ultra_scalp.log for details.
pause
