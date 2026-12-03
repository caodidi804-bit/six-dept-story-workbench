@echo off
chcp 65001 >nul
title 六部门小说剧本导演工作台 (Magpie × WorkBuddy)
cd /d "%~dp0"

echo ========================================================
echo   🎬 六部门小说剧本导演工作台 · Six-Dept Story Workbench
echo ========================================================

REM 探测本地 Magpie 网关 (127.0.0.1:3425)，若未启动则自动后台启动
powershell -NoProfile -Command "try { $null = Invoke-RestMethod -Uri 'http://127.0.0.1:3425/api/hello' -TimeoutSec 2; Write-Host '✓ 本地 Magpie 网关已在线 (http://127.0.0.1:3425)' -ForegroundColor Green } catch { if (Test-Path 'D:\开源项目\magpie\magpie.com') { Write-Host '↻ 正在后台启动本地 Magpie 网关...' -ForegroundColor Yellow; Start-Process -FilePath 'D:\开源项目\magpie\magpie.com' -ArgumentList 'serve' -WindowStyle Hidden; Start-Sleep -Seconds 2 } }"

start "" "http://127.0.0.1:3680"
node --watch server/index.js
pause
