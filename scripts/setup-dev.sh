#!/bin/bash
# Cross-platform Developer Setup Script (POSIX)
# This script checks for required tooling and sets up the development environment.
#
# Usage: ./scripts/setup-dev.sh
#
# Supported platforms: Linux, macOS, Windows (Git Bash/WSL)

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

echo "============================================"
echo "  Development Environment Setup Script"
echo "============================================"
echo ""

# Function to check if a command exists
check_command() {
    local cmd=$1
    local install_hint=$2
    if command -v "$cmd" &> /dev/null; then
        local version
        version=$($cmd --version 2>&1 | head -1)
        echo -e "${GREEN}✓${NC} $cmd is installed: $version"
        return 0
    else
        echo -e "${RED}✗${NC} $cmd is not installed."
        echo -e "  ${YELLOW}Install hint:${NC} $install_hint"
        return 1
    fi
}

# Track missing tools
MISSING_TOOLS=0

echo "Checking required tools..."
echo ""

# Check Git
check_command "git" "https://git-scm.com/downloads" || MISSING_TOOLS=$((MISSING_TOOLS + 1))

# Check Node.js (optional - only if package.json exists)
if [ -f "package.json" ]; then
    echo ""
    echo "Node.js project detected..."
    check_command "node" "https://nodejs.org/ or use nvm: curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/v0.39.0/install.sh | bash" || MISSING_TOOLS=$((MISSING_TOOLS + 1))
    check_command "npm" "Comes with Node.js" || MISSING_TOOLS=$((MISSING_TOOLS + 1))
fi

# Check Python (optional - only if requirements.txt exists)
if [ -f "requirements.txt" ] || [ -f "Pipfile" ] || [ -f "pyproject.toml" ]; then
    echo ""
    echo "Python project detected..."
    check_command "python3" "https://www.python.org/downloads/ or use pyenv" || {
        check_command "python" "https://www.python.org/downloads/" || MISSING_TOOLS=$((MISSING_TOOLS + 1))
    }
    check_command "pip3" "Comes with Python 3" || {
        check_command "pip" "python -m ensurepip" || MISSING_TOOLS=$((MISSING_TOOLS + 1))
    }
fi

# Check .NET (optional - only if *.sln or *.csproj exists)
if ls *.sln 1> /dev/null 2>&1 || find . -name "*.csproj" -type f 2>/dev/null | grep -q .; then
    echo ""
    echo ".NET project detected..."
    check_command "dotnet" "https://dotnet.microsoft.com/download" || MISSING_TOOLS=$((MISSING_TOOLS + 1))
fi

# Check Docker (optional)
echo ""
echo "Checking optional tools..."
check_command "docker" "https://docs.docker.com/get-docker/" || echo "  (Docker is optional)"

echo ""
echo "============================================"

if [ $MISSING_TOOLS -gt 0 ]; then
    echo -e "${YELLOW}Warning:${NC} $MISSING_TOOLS required tool(s) are missing."
    echo "Please install the missing tools before continuing."
    echo ""
fi

# Setup .env file
echo ""
echo "Setting up environment files..."

if [ -f ".env.example" ] && [ ! -f ".env" ]; then
    cp .env.example .env
    chmod 600 .env
    echo -e "${GREEN}✓${NC} Created .env from .env.example"
elif [ -f ".env" ]; then
    echo -e "${GREEN}✓${NC} .env already exists"
else
    echo -e "${YELLOW}!${NC} No .env.example found, skipping .env creation"
fi

# Install dependencies based on project type
echo ""
echo "Installing dependencies..."

if [ -f "package.json" ]; then
    if [ -f "package-lock.json" ]; then
        echo "Installing Node.js dependencies with npm ci..."
        npm ci || npm install
    else
        echo "Installing Node.js dependencies with npm install..."
        npm install
    fi
    echo -e "${GREEN}✓${NC} Node.js dependencies installed"
fi

if [ -f "requirements.txt" ]; then
    echo "Installing Python dependencies..."
    pip3 install -r requirements.txt || pip install -r requirements.txt
    echo -e "${GREEN}✓${NC} Python dependencies installed"
fi

if [ -f "Pipfile" ]; then
    echo "Installing Python dependencies with pipenv..."
    pip3 install pipenv || pip install pipenv
    pipenv install
    echo -e "${GREEN}✓${NC} Python dependencies installed"
fi

if ls *.sln 1> /dev/null 2>&1; then
    echo "Restoring .NET dependencies..."
    dotnet restore
    echo -e "${GREEN}✓${NC} .NET dependencies restored"
fi

echo ""
echo "============================================"
echo -e "${GREEN}  Setup complete!${NC}"
echo "============================================"
echo ""
echo "Next steps:"
echo "  1. Review/update .env with your configuration"
echo "  2. Run 'make test' or 'npm test' to verify setup"
echo "  3. Run 'make build' or 'npm run build' to build the project"
echo ""
