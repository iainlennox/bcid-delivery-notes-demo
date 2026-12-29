# Setup Guide for Delivery Notes

This guide will help you set up your local development environment for the **Delivery Notes** Business Central extension.

## Prerequisites

### Required Software
1. **Visual Studio Code** - [Download here](https://code.visualstudio.com/)
2. **AL Language Extension** - Install from VS Code marketplace
3. **Business Central Environment** - One of the following:
   - Local Docker container with BC
   - BC SaaS Sandbox environment
   - On-premise BC Server

## Setup Steps

### Option 1: Standard AL Development (Recommended)

This is the standard way to develop Business Central AL extensions.

1. **Clone the repository**:
   ```bash
   git clone <repository-url>
   cd bcid-delivery-notes-demo
   ```

2. **Open in VS Code**:
   ```bash
   code .
   ```

3. **Install AL Language Extension** (if not already installed):
   - Open Extensions (Ctrl+Shift+X)
   - Search for "AL Language"
   - Install the official Microsoft AL extension

4. **Download Symbols**:
   - Open Command Palette (Ctrl+Shift+P)
   - Run: `AL: Download Symbols`
   - This downloads Base Application and System Application symbols to `.alpackages/`
   - Takes a few minutes depending on BC version

5. **Configure Environment** (if needed):
   - The template includes `.vscode/launch.json` with default configurations
   - Update if needed for your environment (see Environment Configuration below)

6. **Compile and Run**:
   - Press **F5** to compile and publish to BC
   - Or Command Palette → `AL: Publish`

### Option 2: Docker Container Setup

If you want to develop against a local BC Docker container:

1. **Install Docker Desktop**: [Download here](https://www.docker.com/products/docker-desktop)

2. **Install BcContainerHelper**:
   ```powershell
   Install-Module BcContainerHelper -Force
   ```

3. **Create BC Container**:
   ```powershell
   $credential = Get-Credential
   New-BcContainer `
       -accept_eula `
       -containerName "bcserver" `
       -auth NavUserPassword `
       -credential $credential `
       -artifactUrl (Get-BcArtifactUrl -type Sandbox -country us -select Latest)
   ```

4. **Update launch.json** with container details
5. **Download symbols** (AL: Download Symbols)
6. **Press F5** to compile

### About AL-Go for GitHub

**Important**: AL-Go is a **GitHub Actions framework** for CI/CD, not a VS Code extension or command.

If your template includes workflows (`.github/workflows/`):
- AL-Go provides automated builds, validation, and releases via GitHub Actions
- It runs in GitHub, not locally
- You still need to set up local development using Option 1 or 2 above

Learn more: [AL-Go for GitHub](https://github.com/microsoft/AL-Go)

### Option 3: Manual Setup

If you prefer not to use AL-Go, you can set up manually:

1. **Clone and Open**:
   ```bash
   git clone <repository-url>
   cd bcid-delivery-notes-demo
   code .
   ```

2. **Configure VS Code Settings**:
   The repository includes `.vscode/launch.json` and `.vscode/settings.json`.

   **Update `.vscode/launch.json`** with your environment details:
   - For **Local Server**: Update `server`, `serverInstance`, and `port`
   - For **SaaS Sandbox**: Update `environmentName` and ensure you have authentication configured

3. **Download Symbols**:
   - Command Palette (Ctrl+Shift+P)
   - Run: `AL: Download Symbols`
   - This downloads Microsoft dependencies to `.alpackages/`

4. **Update Authentication** (if using SaaS):
   - Command Palette → `AL: Sign in to Business Central`
   - Follow authentication prompts

5. **Compile**:
   - Press **F5** or Ctrl+Shift+B
   - Extension will compile and publish to your BC environment

## Environment Configuration

### For Docker Container (BcContainerHelper)

1. **Install Docker Desktop**: [Download here](https://www.docker.com/products/docker-desktop)

2. **Install BcContainerHelper**:
   ```powershell
   Install-Module BcContainerHelper -Force
   ```

3. **Create BC Container**:
   ```powershell
   $containerName = "bcserver"
   $credential = Get-Credential
   New-BcContainer `
       -accept_eula `
       -containerName $containerName `
       -auth NavUserPassword `
       -credential $credential `
       -artifactUrl (Get-BcArtifactUrl -type Sandbox -country us -select Latest)
   ```

4. **Update launch.json** with container details

### For SaaS Sandbox

1. **Create Sandbox**: Log into [Business Central Admin Center](https://businesscentral.dynamics.com/)
2. **Create Environment**: Environments → New → Sandbox
3. **Configure launch.json**:
   - Use "Microsoft cloud sandbox" configuration
   - Set `environmentName` to your sandbox name

### For On-Premise Server

1. **Ensure BC Server is accessible**
2. **Update launch.json**:
   - Set `server` to your BC server address
   - Set `serverInstance` to your instance name
   - Configure `authentication` (Windows/NavUserPassword/AAD)

## Development Workflow

1. **Create/Edit AL Files**: Add objects in appropriate folders (`Codeunit/`, `Page/`, etc.)
2. **Use Object IDs**: Ensure all object IDs are within range: **50100 - 50199**
3. **Compile**: Press F5 or Ctrl+Shift+B
4. **Test**: Extension publishes to your BC environment
5. **Commit Changes**: Use Git to commit and push changes

## Troubleshooting

### Symbols Download Fails
- **Check**: Internet connection
- **Verify**: `app.json` dependencies are correct
- **Try**: Delete `.alpackages/` folder and re-download

### Compilation Errors
- **Verify**: All object IDs are within range 50100-50199
- **Check**: No duplicate object IDs
- **Ensure**: All dependencies listed in `app.json` are downloaded

### Launch Fails
- **Verify**: BC environment is running and accessible
- **Check**: `launch.json` configuration matches your environment
- **Test**: Try logging into BC web client directly

### Authentication Issues (SaaS)
- Run: `AL: Clear Credentials Cache`
- Run: `AL: Sign in to Business Central` again
- Ensure account has permissions for the environment

## Additional Resources

- [AL Language Documentation](https://docs.microsoft.com/en-us/dynamics365/business-central/dev-itpro/developer/devenv-dev-overview)
- [AL-Go for GitHub](https://github.com/microsoft/AL-Go)
- [BcContainerHelper Documentation](https://www.powershellgallery.com/packages/BcContainerHelper)
- [Business Central Developer Docs](https://docs.microsoft.com/en-us/dynamics365/business-central/dev-itpro/)

## Object Range Information

**Assigned Range**: 50100 - 50199

All objects (Tables, Pages, Reports, Codeunits, etc.) must use IDs within this range.

## Support

For questions or issues:
- Contact: Contoso Ltd
- Project: Delivery Notes
- Customer: Contoso Ltd
- Environment: Production

---

**Generated**: 2026-12-29
**System**: BCIDApp Template System
