# Contributing to xTab

Thank you for your interest in contributing to xTab! This document provides guidelines and instructions for contributing.

## Getting Started

### Prerequisites

Before you begin, ensure you have the following installed:

- **Git** - [Download](https://git-scm.com/downloads)
- **Node.js 18+** (if working with JavaScript) - [Download](https://nodejs.org/)
- **Python 3.9+** (if working with Python) - [Download](https://www.python.org/downloads/)
- **.NET 6.0+** (if working with .NET) - [Download](https://dotnet.microsoft.com/download)

### Development Environment Setup

#### Linux/macOS

```bash
# Clone the repository
git clone https://github.com/AmVa456/xtab.git
cd xtab

# Run setup script
chmod +x scripts/setup-dev.sh
./scripts/setup-dev.sh
```

#### Windows (PowerShell)

```powershell
# Clone the repository
git clone https://github.com/AmVa456/xtab.git
cd xtab

# Run setup script
powershell -ExecutionPolicy Bypass -File scripts/setup-dev.ps1
```

## Development Workflow

### 1. Create a Branch

```bash
git checkout -b feature/your-feature-name
# or
git checkout -b fix/your-bug-fix
```

### 2. Make Your Changes

- Follow existing code style and conventions
- Add tests for new functionality
- Update documentation as needed

### 3. Test Your Changes

```bash
# Using make (Linux/macOS)
make test
make lint

# Or directly
npm test        # For Node.js projects
npm run lint    # For Node.js projects

# Python projects
python -m pytest
python -m flake8 .

# .NET projects
dotnet test
```

### 4. Commit Your Changes

Write clear, descriptive commit messages:

```bash
git add .
git commit -m "feat: add new feature X"
# or
git commit -m "fix: resolve issue with Y"
```

**Commit Message Convention:**
- `feat:` - New feature
- `fix:` - Bug fix
- `docs:` - Documentation changes
- `style:` - Code style changes (formatting, etc.)
- `refactor:` - Code refactoring
- `test:` - Adding or updating tests
- `chore:` - Maintenance tasks
- `ci:` - CI/CD changes

### 5. Push and Create Pull Request

```bash
git push origin feature/your-feature-name
```

Then create a Pull Request on GitHub.

## Developer Checklist

Before submitting a PR, ensure:

- [ ] **Tests pass** - Run `make test` or appropriate test command
- [ ] **Linting passes** - Run `make lint` or appropriate lint command
- [ ] **Code is formatted** - Use your editor's format-on-save feature
- [ ] **Documentation is updated** - Update README or other docs if needed
- [ ] **Commit messages are clear** - Follow the commit message convention
- [ ] **Branch is up to date** - Rebase on main if needed

## Code Style Guidelines

### JavaScript/TypeScript
- Use ESLint and Prettier
- 2-space indentation
- Semicolons required

### Python
- Follow PEP 8
- Use flake8 for linting
- 4-space indentation

### HTML/CSS
- Use 2-space indentation
- Use semantic HTML elements
- Keep CSS organized and modular

### YAML (Workflows)
- Use 2-space indentation
- Run yamllint before committing workflow changes

## Running CI Locally

You can run CI checks locally before pushing:

```bash
# Lint YAML files
pip install yamllint
yamllint -c .yamllint .github/workflows/
yamllint -c .yamllint azure-pipelines.yml

# Run full setup and tests
make setup
make lint
make test
```

## Triggering Azure Pipelines

If you have access to Azure DevOps:

1. Push changes to `main`, `master`, or a feature branch
2. Azure Pipelines will automatically trigger
3. Check the Azure DevOps project for build status

## Questions?

If you have questions, please:
1. Check existing issues and discussions
2. Create a new issue if your question isn't answered
3. Reach out to the maintainers

## License

By contributing, you agree that your contributions will be licensed under the project's MIT License.
