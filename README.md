# xTab

A web application project with CI/CD pipelines for GitHub Actions and Azure Pipelines.

---

## Features

- Cross-platform development support (Windows, macOS, Linux)
- GitHub Actions CI/CD workflows
- Azure Pipelines configuration
- Static website deployment to GitHub Pages
- Azure Static Web Apps integration

---

## Development Environment

### Prerequisites

- **Git** - [Download](https://git-scm.com/downloads)
- **Node.js 18+** (optional, for JavaScript projects) - [Download](https://nodejs.org/)
- **Python 3.9+** (optional, for Python projects) - [Download](https://www.python.org/downloads/)
- **.NET 6.0+** (optional, for .NET projects) - [Download](https://dotnet.microsoft.com/download)

### Quick Start

#### Linux/macOS

```bash
# Clone the repository
git clone https://github.com/AmVa456/xtab.git
cd xtab

# Run the setup script
chmod +x scripts/setup-dev.sh
./scripts/setup-dev.sh
```

#### Windows (PowerShell)

```powershell
# Clone the repository
git clone https://github.com/AmVa456/xtab.git
cd xtab

# Run the setup script
powershell -ExecutionPolicy Bypass -File scripts/setup-dev.ps1
```

### Using Make (Linux/macOS)

```bash
make setup    # Set up development environment
make test     # Run tests
make lint     # Run linting
make build    # Build the project
make clean    # Clean build artifacts
```

### Windows Users Without Make

If you don't have `make` installed on Windows, you can:
1. Use the PowerShell setup script: `.\scripts\setup-dev.ps1`
2. Run npm commands directly if this is a Node.js project
3. Install make via: `winget install GnuWin32.Make`

---

## Running CI Locally

### YAML Linting

```bash
# Install yamllint
pip install yamllint

# Lint workflow files
yamllint -c .yamllint .github/workflows/
yamllint -c .yamllint azure-pipelines.yml
```

### GitHub Actions (via act)

You can test GitHub Actions locally using [act](https://github.com/nektos/act):

```bash
# Install act
brew install act  # macOS
# or see https://github.com/nektos/act#installation

# Run workflows locally
act push
```

---

## Triggering Azure Pipelines

Azure Pipelines is configured to trigger automatically on:
- Push to `main` or `master` branches
- Push to `feature/*` branches
- Pull requests to `main` or `master`

To manually trigger:
1. Go to your Azure DevOps project
2. Navigate to Pipelines
3. Select the xTab pipeline
4. Click "Run pipeline"

---

## Project Structure

```
.
├── .github/workflows/    # GitHub Actions CI/CD workflows
├── .vscode/              # VS Code configuration
├── app/                  # Application source files
├── media/                # Media assets
├── scripts/              # Development setup scripts
├── src/                  # Source files
├── .env.example          # Environment variables template
├── .yamllint             # YAML linter configuration
├── azure-pipelines.yml   # Azure Pipelines configuration
├── index.html            # Main HTML file
├── Makefile              # Make targets for common tasks
└── styles.css            # Stylesheet
```

---

## CI/CD Workflows

### GitHub Actions

- **ci.yml** - Main CI workflow that runs on push and PR
  - Cross-platform builds (Linux, Windows, macOS)
  - Conditional steps based on detected project type
  - YAML linting validation

- **azure-compat-check.yml** - Azure Pipelines compatibility check
  - Validates YAML syntax
  - Checks for GitHub-specific syntax in Azure files

### Azure Pipelines

- **azure-pipelines.yml** - Azure Pipelines CI configuration
  - Multi-stage pipeline (Validate → Build)
  - Cross-platform jobs (Linux, Windows, macOS)
  - Caching for package managers

---

## Contributing

See [CONTRIBUTING.md](CONTRIBUTING.md) for guidelines on how to contribute.

---

## License

MIT

---

## Author

Amee Vargas