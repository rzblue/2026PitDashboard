# FRC Pit Dashboard

## This is an LLM usage experiment, don't use this

A diagnostic dashboard for FRC pit crews to quickly assess robot health and automatically download logs.

## Features

- 🔌 **Auto-Connect**: Automatically discovers and connects to robot
- 📊 **Real-time Diagnostics**: Display key telemetry data via NetworkTables 4
- 📥 **Automatic Log Downloads**: Background FTP download with deduplication
- ⚙️ **Configurable**: YAML-based configuration, no coding required
- 🎨 **Pit Crew Friendly**: Clear visual indicators, "just works" experience

## Quick Start

### Prerequisites

- Node.js 18+ and pnpm (or npm)
- Rust 1.70+
- For development: Git

### Installation

```bash
# Install dependencies
pnpm install

# Run in development mode
pnpm tauri:dev

# Build for production
pnpm tauri:build
```

### Configuration

1. Copy `config-examples/basic.yaml` to `config.yaml`
2. Edit your team number and desired telemetry topics
3. Connect ethernet cable to robot
4. Launch the dashboard!
