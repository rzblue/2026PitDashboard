#!/bin/bash

# FRC Pit Dashboard - Project Setup Script
# This script creates the complete initial file structure

set -e  # Exit on error

echo "🚀 Setting up FRC Pit Dashboard..."

# Create directory structure
echo "📁 Creating directory structure..."
mkdir -p src/components
mkdir -p src/hooks
mkdir -p src/store
mkdir -p src/types
mkdir -p src/utils
mkdir -p src/styles
mkdir -p src-tauri/src/commands
mkdir -p src-tauri/src/config
mkdir -p src-tauri/src/nt4
mkdir -p src-tauri/src/ftp
mkdir -p src-tauri/src/discovery
mkdir -p src-tauri/icons
mkdir -p config-examples
mkdir -p docs
mkdir -p .github/workflows

echo "📝 Creating configuration files..."

# package.json
cat > package.json << 'EOF'
{
  "name": "frc-pit-dashboard",
  "version": "0.1.0",
  "description": "Diagnostic dashboard for FRC pit crews",
  "type": "module",
  "scripts": {
    "dev": "vite",
    "build": "tsc && vite build",
    "preview": "vite preview",
    "tauri": "tauri",
    "tauri:dev": "tauri dev",
    "tauri:build": "tauri build",
    "lint": "eslint src --ext ts,tsx",
    "format": "prettier --write \"src/**/*.{ts,tsx,css}\""
  },
  "dependencies": {
    "react": "^18.2.0",
    "react-dom": "^18.2.0",
    "@tauri-apps/api": "^1.5.3",
    "zustand": "^4.5.0",
    "lucide-react": "^0.344.0",
    "recharts": "^2.10.0",
    "js-yaml": "^4.1.0",
    "clsx": "^2.1.0"
  },
  "devDependencies": {
    "@tauri-apps/cli": "^1.5.9",
    "@types/react": "^18.2.55",
    "@types/react-dom": "^18.2.19",
    "@types/js-yaml": "^4.0.9",
    "@typescript-eslint/eslint-plugin": "^6.21.0",
    "@typescript-eslint/parser": "^6.21.0",
    "@vitejs/plugin-react": "^4.2.1",
    "autoprefixer": "^10.4.17",
    "eslint": "^8.56.0",
    "eslint-plugin-react": "^7.33.2",
    "postcss": "^8.4.35",
    "prettier": "^3.2.5",
    "tailwindcss": "^3.4.1",
    "typescript": "^5.3.3",
    "vite": "^5.1.0"
  }
}
EOF

# tsconfig.json
cat > tsconfig.json << 'EOF'
{
  "compilerOptions": {
    "target": "ES2020",
    "useDefineForClassFields": true,
    "lib": ["ES2020", "DOM", "DOM.Iterable"],
    "module": "ESNext",
    "skipLibCheck": true,
    "moduleResolution": "bundler",
    "allowImportingTsExtensions": true,
    "resolveJsonModule": true,
    "isolatedModules": true,
    "noEmit": true,
    "jsx": "react-jsx",
    "strict": true,
    "noUnusedLocals": true,
    "noUnusedParameters": true,
    "noFallthroughCasesInSwitch": true,
    "baseUrl": ".",
    "paths": {
      "@/*": ["./src/*"],
      "@components/*": ["./src/components/*"],
      "@hooks/*": ["./src/hooks/*"],
      "@store/*": ["./src/store/*"],
      "@types/*": ["./src/types/*"],
      "@utils/*": ["./src/utils/*"]
    }
  },
  "include": ["src"],
  "references": [{ "path": "./tsconfig.node.json" }]
}
EOF

# tsconfig.node.json
cat > tsconfig.node.json << 'EOF'
{
  "compilerOptions": {
    "composite": true,
    "skipLibCheck": true,
    "module": "ESNext",
    "moduleResolution": "bundler",
    "allowSyntheticDefaultImports": true
  },
  "include": ["vite.config.ts"]
}
EOF

# vite.config.ts
cat > vite.config.ts << 'EOF'
import { defineConfig } from 'vite';
import react from '@vitejs/plugin-react';
import path from 'path';

export default defineConfig({
  plugins: [react()],
  
  resolve: {
    alias: {
      '@': path.resolve(__dirname, './src'),
      '@components': path.resolve(__dirname, './src/components'),
      '@hooks': path.resolve(__dirname, './src/hooks'),
      '@store': path.resolve(__dirname, './src/store'),
      '@types': path.resolve(__dirname, './src/types'),
      '@utils': path.resolve(__dirname, './src/utils'),
    },
  },

  server: {
    port: 1420,
    strictPort: true,
  },

  base: './',

  build: {
    target: process.env.TAURI_PLATFORM === 'windows' ? 'chrome105' : 'safari13',
    minify: !process.env.TAURI_DEBUG ? 'esbuild' : false,
    sourcemap: !!process.env.TAURI_DEBUG,
  },
});
EOF

# tailwind.config.js
cat > tailwind.config.js << 'EOF'
/** @type {import('tailwindcss').Config} */
export default {
  content: [
    "./index.html",
    "./src/**/*.{js,ts,jsx,tsx}",
  ],
  theme: {
    extend: {
      colors: {
        'status-critical': '#ef4444',
        'status-warning': '#f59e0b',
        'status-normal': '#10b981',
        'status-unknown': '#6b7280',
      },
    },
  },
  plugins: [],
}
EOF

# postcss.config.js
cat > postcss.config.js << 'EOF'
export default {
  plugins: {
    tailwindcss: {},
    autoprefixer: {},
  },
}
EOF

# .prettierrc
cat > .prettierrc << 'EOF'
{
  "semi": true,
  "trailingComma": "es5",
  "singleQuote": true,
  "printWidth": 100,
  "tabWidth": 2
}
EOF

# .eslintrc.cjs
cat > .eslintrc.cjs << 'EOF'
module.exports = {
  root: true,
  env: { browser: true, es2020: true },
  extends: [
    'eslint:recommended',
    'plugin:@typescript-eslint/recommended',
    'plugin:react/recommended',
    'plugin:react/jsx-runtime',
  ],
  ignorePatterns: ['dist', '.eslintrc.cjs'],
  parser: '@typescript-eslint/parser',
  plugins: ['react'],
  rules: {
    '@typescript-eslint/no-unused-vars': ['warn', { argsIgnorePattern: '^_' }],
  },
  settings: {
    react: {
      version: 'detect',
    },
  },
};
EOF

# .gitignore
cat > .gitignore << 'EOF'
# Logs
logs
*.log
npm-debug.log*
yarn-debug.log*
yarn-error.log*
pnpm-debug.log*
lerna-debug.log*

node_modules
dist
dist-ssr
*.local

# Editor directories and files
.vscode/*
!.vscode/extensions.json
.idea
.DS_Store
*.suo
*.ntvs*
*.njsproj
*.sln
*.sw?

# Tauri
src-tauri/target

# Downloaded logs
logs/
*.wpilog
EOF

# index.html
cat > index.html << 'EOF'
<!DOCTYPE html>
<html lang="en">
  <head>
    <meta charset="UTF-8" />
    <link rel="icon" type="image/svg+xml" href="/vite.svg" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>FRC Pit Dashboard</title>
  </head>
  <body>
    <div id="root"></div>
    <script type="module" src="/src/main.tsx"></script>
  </body>
</html>
EOF

echo "📝 Creating Tauri backend files..."

# src-tauri/Cargo.toml
cat > src-tauri/Cargo.toml << 'EOF'
[package]
name = "frc-pit-dashboard"
version = "0.1.0"
description = "Diagnostic dashboard for FRC pit crews"
authors = ["rzblue"]
license = "MIT"
repository = "https://github.com/rzblue/2026PitDashboard"
edition = "2021"

[build-dependencies]
tauri-build = { version = "1.5", features = [] }

[dependencies]
tauri = { version = "1.5", features = ["shell-open"] }
serde = { version = "1.0", features = ["derive"] }
serde_json = "1.0"
serde_yaml = "0.9"
tokio = { version = "1.35", features = ["full"] }
anyhow = "1.0"
thiserror = "1.0"
tracing = "0.1"
tracing-subscriber = { version = "0.3", features = ["env-filter"] }

# FTP client
suppaftp = { version = "5.2", features = ["async-tokio"] }

# File hashing for deduplication
sha2 = "0.10"
hex = "0.4"

# Async utilities
futures = "0.3"
async-trait = "0.1"

# Network discovery
mdns-sd = "0.7"

# WebSocket for NT4
tungstenite = "0.21"
url = "2.5"

[features]
custom-protocol = ["tauri/custom-protocol"]

[profile.release]
panic = "abort"
codegen-units = 1
lto = true
opt-level = "z"
strip = true
EOF

# src-tauri/tauri.conf.json
cat > src-tauri/tauri.conf.json << 'EOF'
{
  "build": {
    "beforeDevCommand": "pnpm dev",
    "beforeBuildCommand": "pnpm build",
    "devPath": "http://localhost:1420",
    "distDir": "../dist",
    "withGlobalTauri": false
  },
  "package": {
    "productName": "FRC Pit Dashboard",
    "version": "0.1.0"
  },
  "tauri": {
    "allowlist": {
      "all": false,
      "shell": {
        "all": false,
        "open": true
      }
    },
    "bundle": {
      "active": true,
      "targets": "all",
      "identifier": "com.frc.pitdashboard",
      "icon": [
        "icons/32x32.png",
        "icons/128x128.png",
        "icons/128x128@2x.png",
        "icons/icon.icns",
        "icons/icon.ico"
      ]
    },
    "security": {
      "csp": null
    },
    "windows": [
      {
        "fullscreen": false,
        "resizable": true,
        "title": "FRC Pit Dashboard",
        "width": 1280,
        "height": 800,
        "minWidth": 800,
        "minHeight": 600
      }
    ]
  }
}
EOF

# src-tauri/build.rs
cat > src-tauri/build.rs << 'EOF'
fn main() {
    tauri_build::build()
}
EOF

# src-tauri/src/main.rs
cat > src-tauri/src/main.rs << 'EOF'
// Prevents additional console window on Windows in release
#![cfg_attr(not(debug_assertions), windows_subsystem = "windows")]

mod commands;
mod config;
mod discovery;
mod ftp;
mod nt4;
mod types;

use tracing_subscriber::{fmt, prelude::*, EnvFilter};

fn main() {
    // Initialize tracing
    tracing_subscriber::registry()
        .with(fmt::layer())
        .with(EnvFilter::from_default_env())
        .init();

    tauri::Builder::default()
        .invoke_handler(tauri::generate_handler![
            commands::connection::connect_to_robot,
            commands::connection::disconnect_from_robot,
            commands::connection::get_connection_status,
            commands::config::load_config,
            commands::config::validate_config,
            commands::logs::start_log_download,
            commands::logs::get_download_status,
            commands::logs::get_log_list,
        ])
        .run(tauri::generate_context!())
        .expect("error while running tauri application");
}
EOF

# src-tauri/src/types.rs
cat > src-tauri/src/types.rs << 'EOF'
use serde::{Deserialize, Serialize};

#[derive(Debug, Clone, Serialize, Deserialize)]
pub struct ConnectionStatus {
    pub connected: bool,
    pub robot_address: Option<String>,
    pub team_number: Option<u32>,
    pub nt4_connected: bool,
    pub ftp_connected: bool,
}

#[derive(Debug, Clone, Serialize, Deserialize)]
pub struct TelemetryUpdate {
    pub topic: String,
    pub value: TelemetryValue,
    pub timestamp: u64,
}

#[derive(Debug, Clone, Serialize, Deserialize)]
#[serde(untagged)]
pub enum TelemetryValue {
    Boolean(bool),
    Integer(i64),
    Float(f64),
    String(String),
    BooleanArray(Vec<bool>),
    IntegerArray(Vec<i64>),
    FloatArray(Vec<f64>),
    StringArray(Vec<String>),
}

#[derive(Debug, Clone, Serialize, Deserialize)]
pub struct LogDownloadStatus {
    pub active_downloads: Vec<ActiveDownload>,
    pub completed_count: usize,
    pub total_size_bytes: u64,
    pub errors: Vec<String>,
}

#[derive(Debug, Clone, Serialize, Deserialize)]
pub struct ActiveDownload {
    pub filename: String,
    pub progress: f32,
    pub size_bytes: u64,
    pub downloaded_bytes: u64,
}

#[derive(Debug, Clone, Serialize, Deserialize)]
pub struct LogFile {
    pub filename: String,
    pub path: String,
    pub size_bytes: u64,
    pub modified_time: String,
    pub hash: String,
}
EOF

# src-tauri/src/commands/mod.rs
cat > src-tauri/src/commands/mod.rs << 'EOF'
pub mod connection;
pub mod config;
pub mod logs;
EOF

# src-tauri/src/commands/connection.rs
cat > src-tauri/src/commands/connection.rs << 'EOF'
use crate::types::ConnectionStatus;

#[tauri::command]
pub async fn connect_to_robot(team_number: Option<u32>) -> Result<ConnectionStatus, String> {
    tracing::info!("Attempting to connect to robot (team: {:?})", team_number);
    
    // TODO: Implement robot discovery and connection
    Ok(ConnectionStatus {
        connected: false,
        robot_address: None,
        team_number,
        nt4_connected: false,
        ftp_connected: false,
    })
}

#[tauri::command]
pub async fn disconnect_from_robot() -> Result<(), String> {
    tracing::info!("Disconnecting from robot");
    // TODO: Implement disconnect logic
    Ok(())
}

#[tauri::command]
pub async fn get_connection_status() -> Result<ConnectionStatus, String> {
    // TODO: Return actual connection status from state
    Ok(ConnectionStatus {
        connected: false,
        robot_address: None,
        team_number: None,
        nt4_connected: false,
        ftp_connected: false,
    })
}
EOF

# src-tauri/src/commands/config.rs
cat > src-tauri/src/commands/config.rs << 'EOF'
use crate::config::DashboardConfig;

#[tauri::command]
pub async fn load_config(path: String) -> Result<DashboardConfig, String> {
    tracing::info!("Loading configuration from: {}", path);
    crate::config::loader::load_config_file(&path)
        .map_err(|e| format!("Failed to load config: {}", e))
}

#[tauri::command]
pub async fn validate_config(config: DashboardConfig) -> Result<Vec<String>, String> {
    tracing::info!("Validating configuration");
    crate::config::validator::validate_config(&config)
        .map_err(|e| format!("Failed to validate config: {}", e))
}
EOF

# src-tauri/src/commands/logs.rs
cat > src-tauri/src/commands/logs.rs << 'EOF'
use crate::types::{LogDownloadStatus, LogFile};

#[tauri::command]
pub async fn start_log_download() -> Result<(), String> {
    tracing::info!("Starting log download");
    // TODO: Implement log download start
    Ok(())
}

#[tauri::command]
pub async fn get_download_status() -> Result<LogDownloadStatus, String> {
    // TODO: Return actual download status
    Ok(LogDownloadStatus {
        active_downloads: vec![],
        completed_count: 0,
        total_size_bytes: 0,
        errors: vec![],
    })
}

#[tauri::command]
pub async fn get_log_list() -> Result<Vec<LogFile>, String> {
    // TODO: Return list of downloaded logs
    Ok(vec![])
}
EOF

# src-tauri/src/config/mod.rs
cat > src-tauri/src/config/mod.rs << 'EOF'
pub mod loader;
pub mod schema;
pub mod validator;

pub use schema::DashboardConfig;
EOF

# src-tauri/src/config/schema.rs
cat > src-tauri/src/config/schema.rs << 'ENDOFFILE'
use serde::{Deserialize, Serialize};
use std::collections::HashMap;

#[derive(Debug, Clone, Serialize, Deserialize)]
pub struct DashboardConfig {
    pub version: String,
    pub robot: RobotConfig,
    pub logs: LogConfig,
    pub sections: Vec<Section>,
}

#[derive(Debug, Clone, Serialize, Deserialize)]
pub struct RobotConfig {
    pub team_number: Option<u32>,
    pub ip_address: Option<String>,
    #[serde(default = "default_nt4_port")]
    pub nt4_port: u16,
}

fn default_nt4_port() -> u16 {
    5810
}

#[derive(Debug, Clone, Serialize, Deserialize)]
pub struct LogConfig {
    #[serde(default = "default_true")]
    pub auto_download: bool,
    #[serde(default = "default_log_path")]
    pub download_path: String,
    #[serde(default = "default_remote_paths")]
    pub remote_paths: Vec<String>,
    #[serde(default = "default_dedup")]
    pub deduplication: DeduplicationMethod,
    #[serde(default = "default_conflict")]
    pub conflict_resolution: ConflictResolution,
}

fn default_true() -> bool {
    true
}

fn default_log_path() -> String {
    "./logs".to_string()
}

fn default_remote_paths() -> Vec<String> {
    vec!["/home/lvuser/logs".to_string()]
}

fn default_dedup() -> DeduplicationMethod {
    DeduplicationMethod::Hash
}

fn default_conflict() -> ConflictResolution {
    ConflictResolution::RenameTimestamp
}

#[derive(Debug, Clone, Serialize, Deserialize)]
#[serde(rename_all = "snake_case")]
pub enum DeduplicationMethod {
    Hash,
    NameAndSize,
    None,
}

#[derive(Debug, Clone, Serialize, Deserialize)]
#[serde(rename_all = "snake_case")]
pub enum ConflictResolution {
    RenameTimestamp,
    RenameIncrement,
    Overwrite,
}

#[derive(Debug, Clone, Serialize, Deserialize)]
pub struct Section {
    pub name: String,
    pub priority: Priority,
    #[serde(default)]
    pub collapsed: bool,
    pub items: Vec<Item>,
}

#[derive(Debug, Clone, Serialize, Deserialize)]
#[serde(rename_all = "lowercase")]
pub enum Priority {
    Critical,
    High,
    Normal,
    Low,
}

#[derive(Debug, Clone, Serialize, Deserialize)]
pub struct Item {
    pub topic: String,
    pub display_name: String,
    #[serde(rename = "type")]
    pub item_type: ItemType,
    pub unit: Option<String>,
    #[serde(default = "default_decimals")]
    pub decimals: u8,
    #[serde(default)]
    pub show_history: bool,
    #[serde(default = "default_history_duration")]
    pub history_duration: u32,
    pub thresholds: Option<Thresholds>,
    pub enum_values: Option<HashMap<String, String>>,
}

fn default_decimals() -> u8 {
    2
}

fn default_history_duration() -> u32 {
    60
}

#[derive(Debug, Clone, Serialize, Deserialize)]
#[serde(rename_all = "lowercase")]
pub enum ItemType {
    Number,
    Boolean,
    String,
    Enum,
}

#[derive(Debug, Clone, Serialize, Deserialize)]
pub struct Thresholds {
    pub critical: Option<String>,
    pub warning: Option<String>,
    pub normal: Option<String>,
}
ENDOFFILE

# src-tauri/src/config/loader.rs
cat > src-tauri/src/config/loader.rs << 'EOF'
use super::schema::DashboardConfig;
use anyhow::{Context, Result};
use std::fs;

pub fn load_config_file(path: &str) -> Result<DashboardConfig> {
    let contents = fs::read_to_string(path)
        .context(format!("Failed to read config file: {}", path))?;
    
    let config: DashboardConfig = serde_yaml::from_str(&contents)
        .context("Failed to parse YAML configuration")?;
    
    Ok(config)
}

pub fn load_default_config() -> Result<DashboardConfig> {
    let default_paths = vec![
        "./config.yaml",
        "./dashboard-config.yaml",
    ];
    
    for path in default_paths {
        if std::path::Path::new(path).exists() {
            return load_config_file(path);
        }
    }
    
    Ok(DashboardConfig {
        version: "1.0".to_string(),
        robot: super::schema::RobotConfig {
            team_number: None,
            ip_address: None,
            nt4_port: 5810,
        },
        logs: super::schema::LogConfig {
            auto_download: true,
            download_path: "./logs".to_string(),
            remote_paths: vec!["/home/lvuser/logs".to_string()],
            deduplication: super::schema::DeduplicationMethod::Hash,
            conflict_resolution: super::schema::ConflictResolution::RenameTimestamp,
        },
        sections: vec![],
    })
}
EOF

# src-tauri/src/config/validator.rs
cat > src-tauri/src/config/validator.rs << 'EOF'
use super::schema::DashboardConfig;
use anyhow::Result;

pub fn validate_config(config: &DashboardConfig) -> Result<Vec<String>> {
    let mut warnings = Vec::new();
    
    if config.version.is_empty() {
        warnings.push("Config version is empty".to_string());
    }
    
    if config.robot.team_number.is_none() && config.robot.ip_address.is_none() {
        warnings.push("Neither team number nor IP address specified - auto-discovery may fail".to_string());
    }
    
    if config.sections.is_empty() {
        warnings.push("No telemetry sections configured".to_string());
    }
    
    for section in &config.sections {
        if section.items.is_empty() {
            warnings.push(format!("Section '{}' has no items", section.name));
        }
        
        for item in &section.items {
            if item.topic.is_empty() {
                warnings.push(format!("Item '{}' has empty topic", item.display_name));
            }
        }
    }
    
    Ok(warnings)
}
EOF

# Placeholder modules
cat > src-tauri/src/nt4/mod.rs << 'EOF'
// TODO: Implement NT4 client
// This module will handle NetworkTables 4 connection and subscriptions
EOF

cat > src-tauri/src/ftp/mod.rs << 'EOF'
// TODO: Implement FTP downloader
// This module will handle log file downloads from the roboRIO
EOF

cat > src-tauri/src/discovery/mod.rs << 'EOF'
// TODO: Implement robot discovery
// This module will handle auto-discovery of robots on the network
EOF

echo "📝 Creating frontend files..."

# src/main.tsx
cat > src/main.tsx << 'EOF'
import React from 'react';
import ReactDOM from 'react-dom/client';
import App from './App';

ReactDOM.createRoot(document.getElementById('root')!).render(
  <React.StrictMode>
    <App />
  </React.StrictMode>
);
EOF

# src/App.tsx
cat > src/App.tsx << 'EOF'
import { useEffect } from 'react';
import { ConnectionStatus } from '@components/ConnectionStatus';
import { DiagnosticSection } from '@components/DiagnosticSection';
import { ActivityLog } from '@components/ActivityLog';
import { LogDownloader } from '@components/LogDownloader';
import { useConnectionStore } from '@store/connectionStore';
import './styles/globals.css';

function App() {
  const { refreshStatus } = useConnectionStore();

  useEffect(() => {
    const interval = setInterval(() => {
      refreshStatus();
    }, 2000);

    return () => clearInterval(interval);
  }, [refreshStatus]);

  return (
    <div className="min-h-screen bg-gray-900 text-white">
      <header className="bg-gray-800 border-b border-gray-700 px-6 py-4">
        <h1 className="text-2xl font-bold">FRC Pit Dashboard</h1>
      </header>

      <main className="container mx-auto px-6 py-6">
        <div className="grid grid-cols-1 lg:grid-cols-3 gap-6">
          <div className="lg:col-span-2 space-y-6">
            <ConnectionStatus />
            <DiagnosticSection />
          </div>

          <div className="space-y-6">
            <LogDownloader />
            <ActivityLog />
          </div>
        </div>
      </main>
    </div>
  );
}

export default App;
EOF

# src/vite-env.d.ts
cat > src/vite-env.d.ts << 'EOF'
/// <reference types="vite/client" />
EOF

# src/styles/globals.css
cat > src/styles/globals.css << 'EOF'
@tailwind base;
@tailwind components;
@tailwind utilities;

body {
  margin: 0;
  padding: 0;
  font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', 'Roboto', 'Oxygen',
    'Ubuntu', 'Cantarell', 'Fira Sans', 'Droid Sans', 'Helvetica Neue',
    sans-serif;
  -webkit-font-smoothing: antialiased;
  -moz-osx-font-smoothing: grayscale;
}

code {
  font-family: source-code-pro, Menlo, Monaco, Consolas, 'Courier New',
    monospace;
}
EOF

# TypeScript types
cat > src/types/config.ts << 'EOF'
export interface DashboardConfig {
  version: string;
  robot: RobotConfig;
  logs: LogConfig;
  sections: Section[];
}

export interface RobotConfig {
  team_number?: number;
  ip_address?: string;
  nt4_port: number;
}

export interface LogConfig {
  auto_download: boolean;
  download_path: string;
  remote_paths: string[];
  deduplication: 'hash' | 'name_and_size' | 'none';
  conflict_resolution: 'rename_timestamp' | 'rename_increment' | 'overwrite';
}

export interface Section {
  name: string;
  priority: 'critical' | 'high' | 'normal' | 'low';
  collapsed: boolean;
  items: Item[];
}

export interface Item {
  topic: string;
  display_name: string;
  type: 'number' | 'boolean' | 'string' | 'enum';
  unit?: string;
  decimals: number;
  show_history: boolean;
  history_duration: number;
  thresholds?: Thresholds;
  enum_values?: Record<string, string>;
}

export interface Thresholds {
  critical?: string;
  warning?: string;
  normal?: string;
}
EOF

cat > src/types/telemetry.ts << 'EOF'
export type TelemetryValue =
  | boolean
  | number
  | string
  | boolean[]
  | number[]
  | string[];

export interface TelemetryUpdate {
  topic: string;
  value: TelemetryValue;
  timestamp: number;
}

export interface TelemetryHistory {
  topic: string;
  values: Array<{
    timestamp: number;
    value: number;
  }>;
}

export type StatusLevel = 'critical' | 'warning' | 'normal' | 'unknown';
EOF

cat > src/types/events.ts << 'EOF'
export interface ActivityEvent {
  id: string;
  timestamp: number;
  type: 'connection' | 'download' | 'error' | 'warning' | 'info';
  message: string;
}

export interface ConnectionStatus {
  connected: boolean;
  robot_address?: string;
  team_number?: number;
  nt4_connected: boolean;
  ftp_connected: boolean;
}

export interface LogDownloadStatus {
  active_downloads: ActiveDownload[];
  completed_count: number;
  total_size_bytes: number;
  errors: string[];
}

export interface ActiveDownload {
  filename: string;
  progress: number;
  size_bytes: number;
  downloaded_bytes: number;
}
EOF

# Zustand stores
cat > src/store/connectionStore.ts << 'EOF'
import { create } from 'zustand';
import { invoke } from '@tauri-apps/api';
import type { ConnectionStatus } from '@types/events';

interface ConnectionStore {
  status: ConnectionStatus;
  isConnecting: boolean;
  error: string | null;
  
  connect: (teamNumber?: number) => Promise<void>;
  disconnect: () => Promise<void>;
  refreshStatus: () => Promise<void>;
}

export const useConnectionStore = create<ConnectionStore>((set) => ({
  status: {
    connected: false,
    nt4_connected: false,
    ftp_connected: false,
  },
  isConnecting: false,
  error: null,

  connect: async (teamNumber?: number) => {
    set({ isConnecting: true, error: null });
    try {
      const status = await invoke<ConnectionStatus>('connect_to_robot', { teamNumber });
      set({ status, isConnecting: false });
    } catch (error) {
      set({ error: String(error), isConnecting: false });
    }
  },

  disconnect: async () => {
    try {
      await invoke('disconnect_from_robot');
      set({
        status: {
          connected: false,
          nt4_connected: false,
          ftp_connected: false,
        },
      });
    } catch (error) {
      set({ error: String(error) });
    }
  },

  refreshStatus: async () => {
    try {
      const status = await invoke<ConnectionStatus>('get_connection_status');
      set({ status });
    } catch (error) {
      console.error('Failed to refresh connection status:', error);
    }
  },
}));
EOF

cat > src/store/telemetryStore.ts << 'EOF'
import { create } from 'zustand';
import type { TelemetryUpdate, TelemetryHistory } from '@types/telemetry';

interface TelemetryStore {
  values: Map<string, TelemetryUpdate>;
  history: Map<string, TelemetryHistory>;
  
  updateValue: (update: TelemetryUpdate) => void;
  addHistory: (topic: string, timestamp: number, value: number) => void;
  clearHistory: (topic: string) => void;
}

export const useTelemetryStore = create<TelemetryStore>((set, get) => ({
  values: new Map(),
  history: new Map(),

  updateValue: (update: TelemetryUpdate) => {
    set((state) => {
      const newValues = new Map(state.values);
      newValues.set(update.topic, update);
      return { values: newValues };
    });

    if (typeof update.value === 'number') {
      get().addHistory(update.topic, update.timestamp, update.value);
    }
  },

  addHistory: (topic: string, timestamp: number, value: number) => {
    set((state) => {
      const newHistory = new Map(state.history);
      const existing = newHistory.get(topic) || { topic, values: [] };
      
      existing.values.push({ timestamp, value });
      
      if (existing.values.length > 1000) {
        existing.values = existing.values.slice(-1000);
      }
      
      newHistory.set(topic, existing);
      return { history: newHistory };
    });
  },

  clearHistory: (topic: string) => {
    set((state) => {
      const newHistory = new Map(state.history);
      newHistory.delete(topic);
      return { history: newHistory };
    });
  },
}));
EOF

cat > src/store/activityStore.ts << 'EOF'
import { create } from 'zustand';
import type { ActivityEvent } from '@types/events';

interface ActivityStore {
  events: ActivityEvent[];
  addEvent: (type: ActivityEvent['type'], message: string) => void;
  clearEvents: () => void;
}

export const useActivityStore = create<ActivityStore>((set) => ({
  events: [],

  addEvent: (type, message) => {
    const event: ActivityEvent = {
      id: crypto.randomUUID(),
      timestamp: Date.now(),
      type,
      message,
    };
    
    set((state) => ({
      events: [event, ...state.events].slice(0, 100),
    }));
  },

  clearEvents: () => set({ events: [] }),
}));
EOF

# React components
cat > src/components/ConnectionStatus.tsx << 'EOF'
import { useConnectionStore } from '@store/connectionStore';
import { StatusIndicator } from './StatusIndicator';
import { Wifi, WifiOff } from 'lucide-react';

export function ConnectionStatus() {
  const { status, isConnecting, connect, disconnect } = useConnectionStore();

  return (
    <div className="bg-gray-800 rounded-lg p-6 border border-gray-700">
      <div className="flex items-center justify-between mb-4">
        <h2 className="text-xl font-semibold flex items-center gap-2">
          {status.connected ? (
            <Wifi className="w-6 h-6 text-green-500" />
          ) : (
            <WifiOff className="w-6 h-6 text-gray-500" />
          )}
          Connection Status
        </h2>
        
        <button
          onClick={() => (status.connected ? disconnect() : connect())}
          disabled={isConnecting}
          className="px-4 py-2 bg-blue-600 hover:bg-blue-700 disabled:bg-gray-600 rounded-lg transition-colors"
        >
          {isConnecting ? 'Connecting...' : status.connected ? 'Disconnect' : 'Connect'}
        </button>
      </div>

      <div className="grid grid-cols-2 gap-4">
        <div>
          <span className="text-gray-400 text-sm">Robot Address</span>
          <p className="font-mono">{status.robot_address || 'N/A'}</p>
        </div>
        
        <div>
          <span className="text-gray-400 text-sm">Team Number</span>
          <p className="font-mono">{status.team_number || 'N/A'}</p>
        </div>
        
        <div className="flex items-center gap-2">
          <StatusIndicator status={status.nt4_connected ? 'normal' : 'critical'} />
          <span>NetworkTables</span>
        </div>
        
        <div className="flex items-center gap-2">
          <StatusIndicator status={status.ftp_connected ? 'normal' : 'critical'} />
          <span>FTP Server</span>
        </div>
      </div>
    </div>
  );
}
EOF

cat > src/components/StatusIndicator.tsx << 'EOF'
import type { StatusLevel } from '@types/telemetry';
import { clsx } from 'clsx';

interface StatusIndicatorProps {
  status: StatusLevel;
  size?: 'sm' | 'md' | 'lg';
}

export function StatusIndicator({ status, size = 'md' }: StatusIndicatorProps) {
  const sizeClasses = {
    sm: 'w-2 h-2',
    md: 'w-3 h-3',
    lg: 'w-4 h-4',
  };

  const colorClasses = {
    critical: 'bg-status-critical',
    warning: 'bg-status-warning',
    normal: 'bg-status-normal',
    unknown: 'bg-status-unknown',
  };

  return (
    <div
      className={clsx(
        'rounded-full',
        sizeClasses[size],
        colorClasses[status],
        status === 'critical' && 'animate-pulse'
      )}
      title={status}
    />
  );
}
EOF

cat > src/components/DiagnosticSection.tsx << 'EOF'
export function DiagnosticSection() {
  return (
    <div className="bg-gray-800 rounded-lg p-6 border border-gray-700">
      <h2 className="text-xl font-semibold mb-4">Diagnostics</h2>
      <p className="text-gray-400">Diagnostic data will appear here once connected to robot.</p>
    </div>
  );
}
EOF

cat > src/components/ActivityLog.tsx << 'EOF'
import { useActivityStore } from '@store/activityStore';
import { Clock } from 'lucide-react';

export function ActivityLog() {
  const { events } = useActivityStore();

  return (
    <div className="bg-gray-800 rounded-lg p-6 border border-gray-700">
      <h2 className="text-xl font-semibold mb-4">Activity Log</h2>
      <div className="space-y-2 max-h-96 overflow-y-auto">
        {events.length === 0 ? (
          <p className="text-gray-400 text-sm">No recent activity</p>
        ) : (
          events.map((event) => (
            <div key={event.id} className="flex items-start gap-2 text-sm">
              <Clock className="w-4 h-4 text-gray-400 mt-0.5 flex-shrink-0" />
              <div>
                <span className="text-gray-400">
                  {new Date(event.timestamp).toLocaleTimeString()}
                </span>
                <p className="text-white">{event.message}</p>
              </div>
            </div>
          ))
        )}
      </div>
    </div>
  );
}
EOF

cat > src/components/LogDownloader.tsx << 'EOF'
export function LogDownloader() {
  return (
    <div className="bg-gray-800 rounded-lg p-6 border border-gray-700">
      <h2 className="text-xl font-semibold mb-4">Log Downloads</h2>
      <p className="text-gray-400 text-sm">No active downloads</p>
    </div>
  );
}
EOF

echo "📝 Creating example configuration..."

cat > config-examples/basic.yaml << 'EOF'
dashboard_config:
  version: "1.0"
  
  robot:
    team_number: 4567
    nt4_port: 5810
  
  logs:
    auto_download: true
    download_path: "./logs"
    remote_paths:
      - "/home/lvuser/logs"
    deduplication: "hash"
    conflict_resolution: "rename_timestamp"
  
  sections:
    - name: "Power System"
      priority: critical
      collapsed: false
      items:
        - topic: "/robot/battery/voltage"
          display_name: "Battery Voltage"
          type: number
          unit: "V"
          decimals: 2
          show_history: true
          history_duration: 60
          thresholds:
            critical: "< 11.5"
            warning: "< 12.0"
            normal: ">= 12.0"
        
        - topic: "/robot/battery/current"
          display_name: "Total Current"
          type: number
          unit: "A"
          decimals: 1
          show_history: true
          thresholds:
            warning: "> 100"
    
    - name: "Communication"
      priority: high
      collapsed: false
      items:
        - topic: "/robot/can/utilization"
          display_name: "CAN Utilization"
          type: number
          unit: "%"
          decimals: 1
          thresholds:
            critical: "> 90"
            warning: "> 70"
EOF

echo "📝 Creating README..."

cat > README.md << 'EOF'
# FRC Pit Dashboard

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

## Development

See the full project structure and development guide in the repository.

### Project Structure

- `src/` - React frontend (TypeScript)
- `src-tauri/` - Rust backend
- `config-examples/` - Example configuration files

## License

MIT License

## Contributing

Contributions welcome! Please open an issue or PR.
EOF

echo "✅ Setup complete!"
echo ""
echo "Next steps:"
echo "1. Run: pnpm install"
echo "2. Run: pnpm tauri:dev"
echo ""
echo "🚀 Happy coding!"
