# Cross-platform Developer Setup Script (PowerShell)
# This script checks for required tooling and sets up the development environment.
#
# Usage: .\scripts\setup-dev.ps1
#
# Supported platforms: Windows PowerShell, PowerShell Core (cross-platform)

$ErrorActionPreference = "Continue"

Write-Host "============================================" -ForegroundColor Cyan
Write-Host "  Development Environment Setup Script" -ForegroundColor Cyan
Write-Host "============================================" -ForegroundColor Cyan
Write-Host ""

# Function to check if a command exists
function Test-CommandExists {
    param (
        [string]$Command,
        [string]$InstallHint
    )
    
    try {
        $result = Get-Command $Command -ErrorAction Stop
        $version = & $Command --version 2>&1 | Select-Object -First 1
        Write-Host "✓ $Command is installed: $version" -ForegroundColor Green
        return $true
    }
    catch {
        Write-Host "✗ $Command is not installed." -ForegroundColor Red
        Write-Host "  Install hint: $InstallHint" -ForegroundColor Yellow
        return $false
    }
}

# Track missing tools
$missingTools = 0

Write-Host "Checking required tools..." -ForegroundColor White
Write-Host ""

# Check Git
if (-not (Test-CommandExists "git" "https://git-scm.com/downloads or winget install Git.Git")) {
    $missingTools++
}

# Check Node.js (optional - only if package.json exists)
if (Test-Path "package.json") {
    Write-Host ""
    Write-Host "Node.js project detected..." -ForegroundColor White
    if (-not (Test-CommandExists "node" "https://nodejs.org/ or winget install OpenJS.NodeJS.LTS")) {
        $missingTools++
    }
    if (-not (Test-CommandExists "npm" "Comes with Node.js")) {
        $missingTools++
    }
}

# Check Python (optional - only if requirements.txt exists)
if ((Test-Path "requirements.txt") -or (Test-Path "Pipfile") -or (Test-Path "pyproject.toml")) {
    Write-Host ""
    Write-Host "Python project detected..." -ForegroundColor White
    if (-not (Test-CommandExists "python" "https://www.python.org/downloads/ or winget install Python.Python.3.10")) {
        $missingTools++
    }
    if (-not (Test-CommandExists "pip" "Comes with Python")) {
        $missingTools++
    }
}

# Check .NET (optional - only if *.sln or *.csproj exists)
$slnFiles = Get-ChildItem -Path . -Filter "*.sln" -Recurse -ErrorAction SilentlyContinue
$csprojFiles = Get-ChildItem -Path . -Filter "*.csproj" -Recurse -ErrorAction SilentlyContinue
if ($slnFiles -or $csprojFiles) {
    Write-Host ""
    Write-Host ".NET project detected..." -ForegroundColor White
    if (-not (Test-CommandExists "dotnet" "https://dotnet.microsoft.com/download or winget install Microsoft.DotNet.SDK.6")) {
        $missingTools++
    }
}

# Check Docker (optional)
Write-Host ""
Write-Host "Checking optional tools..." -ForegroundColor White
$dockerExists = Test-CommandExists "docker" "https://docs.docker.com/desktop/windows/install/"
if (-not $dockerExists) {
    Write-Host "  (Docker is optional)" -ForegroundColor Gray
}

Write-Host ""
Write-Host "============================================" -ForegroundColor Cyan

if ($missingTools -gt 0) {
    Write-Host "Warning: $missingTools required tool(s) are missing." -ForegroundColor Yellow
    Write-Host "Please install the missing tools before continuing." -ForegroundColor Yellow
    Write-Host ""
}

# Setup .env file
Write-Host ""
Write-Host "Setting up environment files..." -ForegroundColor White

if ((Test-Path ".env.example") -and (-not (Test-Path ".env"))) {
    Copy-Item ".env.example" ".env"
    Write-Host "✓ Created .env from .env.example" -ForegroundColor Green
}
elseif (Test-Path ".env") {
    Write-Host "✓ .env already exists" -ForegroundColor Green
}
else {
    Write-Host "! No .env.example found, skipping .env creation" -ForegroundColor Yellow
}

# Install dependencies based on project type
Write-Host ""
Write-Host "Installing dependencies..." -ForegroundColor White

if (Test-Path "package.json") {
    if (Test-Path "package-lock.json") {
        Write-Host "Installing Node.js dependencies with npm ci..." -ForegroundColor White
        npm ci
        if ($LASTEXITCODE -ne 0) {
            npm install
        }
    }
    else {
        Write-Host "Installing Node.js dependencies with npm install..." -ForegroundColor White
        npm install
    }
    Write-Host "✓ Node.js dependencies installed" -ForegroundColor Green
}

if (Test-Path "requirements.txt") {
    Write-Host "Installing Python dependencies..." -ForegroundColor White
    pip install -r requirements.txt
    Write-Host "✓ Python dependencies installed" -ForegroundColor Green
}

if (Test-Path "Pipfile") {
    Write-Host "Installing Python dependencies with pipenv..." -ForegroundColor White
    pip install pipenv
    pipenv install
    Write-Host "✓ Python dependencies installed" -ForegroundColor Green
}

$slnFiles = Get-ChildItem -Path . -Filter "*.sln" -ErrorAction SilentlyContinue
if ($slnFiles) {
    Write-Host "Restoring .NET dependencies..." -ForegroundColor White
    dotnet restore
    Write-Host "✓ .NET dependencies restored" -ForegroundColor Green
}

Write-Host ""
Write-Host "============================================" -ForegroundColor Cyan
Write-Host "  Setup complete!" -ForegroundColor Green
Write-Host "============================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "Next steps:" -ForegroundColor White
Write-Host "  1. Review/update .env with your configuration"
Write-Host "  2. Run 'make test' or 'npm test' to verify setup"
Write-Host "  3. Run 'make build' or 'npm run build' to build the project"
Write-Host ""
