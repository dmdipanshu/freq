@echo off
title QuickProfit 1%% Bot — Freqtrade 2026
color 0E

echo ================================================================
echo   QuickProfit 1%%  ^|  1%% Profit / 0.5%% Stop  ^|  Freqtrade 2026
echo ================================================================
echo.
echo  Strategy  : QuickProfit1Pct
echo  Profit    : +1.00%%  (sell immediately at 1%% gain)
echo  Stop-Loss : -0.50%%  (hard stop, no trailing)
echo  Pairs     : Top-20 Volume Pairs (USDT)
echo  Timeframe : 1m
echo  Stake     : 20 USDT per trade  ^|  Max 5 open trades
echo  Web UI    : http://127.0.0.1:8082
echo.

cd /d "C:\Users\dmcom\OneDrive\Desktop\freqtrade-develop\freqtrade-develop"

echo Activating Python Virtual Environment...
call .\.venv\Scripts\activate.bat

echo.
echo Launching QuickProfit Bot...
echo.

freqtrade trade ^
    --config user_data/config_quickprofit.json ^
    --strategy QuickProfit1Pct ^
    --logfile user_data/logs/quickprofit.log

echo.
echo Bot stopped or crashed!  Check user_data/logs/quickprofit.log for details.
pause
