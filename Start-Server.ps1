# Diary Web - Start Local Server
# Script PowerShell untuk jalankan server lokal

# Tampilkan header
Write-Host ""
Write-Host "======================================" -ForegroundColor Cyan
Write-Host "  DIARY WEB - Local Server Setup" -ForegroundColor Yellow
Write-Host "======================================" -ForegroundColor Cyan
Write-Host ""

# Pindah ke folder script ini berada
$scriptPath = Split-Path -Parent $MyInvocation.MyCommand.Path
Set-Location $scriptPath

Write-Host "📁 Folder: $scriptPath" -ForegroundColor Green
Write-Host ""
Write-Host "🔍 Mencari runtime yang tersedia..." -ForegroundColor Yellow
Write-Host ""

# Check Node.js
$nodeExists = $null -ne (Get-Command node -ErrorAction SilentlyContinue)
$pythonExists = $null -ne (Get-Command python -ErrorAction SilentlyContinue)
$python3Exists = $null -ne (Get-Command python3 -ErrorAction SilentlyContinue)

if ($nodeExists) {
    Write-Host "✅ Node.js ditemukan!" -ForegroundColor Green
    Write-Host ""
    Write-Host "Menginstall http-server (jika belum)..." -ForegroundColor Yellow
    npm install -g http-server | Out-Null
    Write-Host "✅ http-server siap!" -ForegroundColor Green
    Write-Host ""
    Write-Host "🚀 Menjalankan server di port 8000..." -ForegroundColor Cyan
    Write-Host ""
    Write-Host "📱 Akses dari HP:" -ForegroundColor Yellow
    
    # Get IP Address
    $ipaddr = (Get-NetIPAddress -AddressFamily IPv4 -PrefixLength 24 | 
               Where-Object {$_.IPAddress -match "192.168|10\.|172\.16"} | 
               Select-Object -First 1).IPAddress
    
    if ($ipaddr) {
        Write-Host "  http://$($ipaddr):8000" -ForegroundColor Cyan
    }
    Write-Host "  atau: http://localhost:8000" -ForegroundColor Cyan
    Write-Host ""
    http-server -p 8000
    exit
}

if ($pythonExists) {
    Write-Host "✅ Python ditemukan!" -ForegroundColor Green
    Write-Host ""
    Write-Host "🚀 Menjalankan server di port 8000..." -ForegroundColor Cyan
    Write-Host ""
    Write-Host "📱 Akses dari HP:" -ForegroundColor Yellow
    
    # Get IP Address
    $ipaddr = (Get-NetIPAddress -AddressFamily IPv4 -PrefixLength 24 | 
               Where-Object {$_.IPAddress -match "192.168|10\.|172\.16"} | 
               Select-Object -First 1).IPAddress
    
    if ($ipaddr) {
        Write-Host "  http://$($ipaddr):8000" -ForegroundColor Cyan
    }
    Write-Host "  atau: http://localhost:8000" -ForegroundColor Cyan
    Write-Host ""
    python -m http.server 8000
    exit
}

if ($python3Exists) {
    Write-Host "✅ Python3 ditemukan!" -ForegroundColor Green
    Write-Host ""
    Write-Host "🚀 Menjalankan server di port 8000..." -ForegroundColor Cyan
    Write-Host ""
    Write-Host "📱 Akses dari HP:" -ForegroundColor Yellow
    
    # Get IP Address
    $ipaddr = (Get-NetIPAddress -AddressFamily IPv4 -PrefixLength 24 | 
               Where-Object {$_.IPAddress -match "192.168|10\.|172\.16"} | 
               Select-Object -First 1).IPAddress
    
    if ($ipaddr) {
        Write-Host "  http://$($ipaddr):8000" -ForegroundColor Cyan
    }
    Write-Host "  atau: http://localhost:8000" -ForegroundColor Cyan
    Write-Host ""
    python3 -m http.server 8000
    exit
}

# Jika tidak ada yang ditemukan
Write-Host "❌ Tidak ada runtime yang ditemukan!" -ForegroundColor Red
Write-Host ""
Write-Host "SOLUSI:" -ForegroundColor Yellow
Write-Host "1. Install Python dari: https://www.python.org/downloads/" -ForegroundColor Cyan
Write-Host "   (Sekilas perhatian: check 'Add Python to PATH')" -ForegroundColor Gray
Write-Host ""
Write-Host "2. ATAU install Node.js dari: https://nodejs.org/" -ForegroundColor Cyan
Write-Host ""
Write-Host "3. Setelah install, jalankan script ini lagi" -ForegroundColor Cyan
Write-Host ""
Read-Host "Tekan Enter untuk keluar"
