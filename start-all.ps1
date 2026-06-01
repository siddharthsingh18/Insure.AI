# InsureAI - Start Both Servers
# ================================
# Starts the Python Flask inference server (port 5001)
# and the Node.js Express backend (port 8000) in parallel.

$Root = Split-Path -Parent $MyInvocation.MyCommand.Path
Write-Host ""
Write-Host "=== InsureAI Startup ===" -ForegroundColor Cyan
Write-Host "Project root: $Root" -ForegroundColor Gray
Write-Host ""

# 1. Start Python inference server
Write-Host "[1/2] Starting Python inference server on port 5001..." -ForegroundColor Yellow
$pyScript = Join-Path $Root "backend\src\ml\inference_server.py"
$pyJob = Start-Process -FilePath "python" `
  -ArgumentList @("`"$pyScript`"") `
  -WorkingDirectory $Root `
  -PassThru -NoNewWindow

Write-Host "      PID: $($pyJob.Id)" -ForegroundColor Gray

# Give Flask a moment to load the model
Write-Host "      Waiting for model to load..." -ForegroundColor Gray
Start-Sleep -Seconds 5

# 2. Start Node.js backend
Write-Host "[2/2] Starting Node.js backend on port 8000..." -ForegroundColor Yellow
$nodeJob = Start-Process -FilePath "node" `
  -ArgumentList "src/server.js" `
  -WorkingDirectory "$Root\backend" `
  -PassThru -NoNewWindow

Write-Host "      PID: $($nodeJob.Id)" -ForegroundColor Gray
Write-Host ""
Write-Host "=== Both servers running ===" -ForegroundColor Green
Write-Host "  Python inference : http://localhost:5001/health" -ForegroundColor White
Write-Host "  Node.js backend  : http://localhost:8000/api/health" -ForegroundColor White
Write-Host "  Clause classify  : POST http://localhost:8000/api/clause/classify" -ForegroundColor White
Write-Host ""
Write-Host "Press Ctrl+C to stop both servers..." -ForegroundColor Gray

try {
    Wait-Process -Id $nodeJob.Id
} finally {
    Write-Host "Stopping servers..." -ForegroundColor Red
    Stop-Process -Id $pyJob.Id   -Force -ErrorAction SilentlyContinue
    Stop-Process -Id $nodeJob.Id -Force -ErrorAction SilentlyContinue
}
