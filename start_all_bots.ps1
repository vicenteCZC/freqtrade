# Freqtrade Startup Script

Write-Host "=========================================="
Write-Host "Freqtrade Multi-Bot Starter"
Write-Host "=========================================="

$PythonExec = ".\.venv\Scripts\python.exe"

if (-not (Test-Path $PythonExec)) {
    Write-Host "Error: Virtual environment not found at .venv"
    exit 1
}

# 1. Spot Bot (NFI) - Port 8080
Write-Host "Starting Spot Bot (NFI) on port 8080..."
Start-Process $PythonExec -ArgumentList "-m freqtrade trade --config user_data/config-spot.json --strategy NostalgiaForInfinityX7 --db-url sqlite:///tradesv3.dryrun.spot.sqlite --logfile user_data/logs/freqtrade-spot.log" -WindowStyle Minimized

# 2. Futures Bot (NFI) - Port 8081
Write-Host "Starting Futures Bot (NFI) on port 8081..."
Start-Process $PythonExec -ArgumentList "-m freqtrade trade --config user_data/config-futures.json --strategy NostalgiaForInfinityX7 --db-url sqlite:///tradesv3.dryrun.futures.sqlite --logfile user_data/logs/freqtrade-futures.log" -WindowStyle Minimized

# 3. Cluc Bot (Spot) - Port 8082
Write-Host "Starting Cluc Bot (Spot) on port 8082..."
Start-Process $PythonExec -ArgumentList "-m freqtrade trade --config user_data/config-cluc.json --strategy ClucMay72018 --db-url sqlite:///tradesv3.dryrun.cluc.sqlite --logfile user_data/logs/freqtrade-cluc.log" -WindowStyle Minimized

# 4. Dashboard FreqAgent con Orquestador AI - Port 8888
Write-Host "Starting AI Orchestrator on port 8888..."
Start-Process $PythonExec -ArgumentList "user_data/freqagent/orchestrator.py" -WindowStyle Minimized

Write-Host "All bots and dashboard have been launched!"
Write-Host "Links:"
Write-Host " - Spot:      http://127.0.0.1:8080"
Write-Host " - Futures:   http://127.0.0.1:8081"
Write-Host " - Cluc:      http://127.0.0.1:8082"
Write-Host " - FreqAgent: http://127.0.0.1:8888"
