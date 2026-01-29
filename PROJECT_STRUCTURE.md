# FRC Pit Dashboard - File Structure

```
frc-pit-dashboard/
├── .github/
│   └── workflows/
│       ├── ci.yml
│       └── release.yml
├── src/                          # React frontend
│   ├── components/
│   │   ├── ConnectionStatus.tsx
│   │   ├── DiagnosticSection.tsx
│   │   ├── DiagnosticItem.tsx
│   │   ├── ActivityLog.tsx
│   │   ├── LogDownloader.tsx
│   │   ├── StatusIndicator.tsx
│   │   ├── Sparkline.tsx
│   │   └── SettingsPanel.tsx
│   ├── hooks/
│   │   ├── useNT4Connection.ts
│   │   ├── useConfig.ts
│   │   └── useLogDownloader.ts
│   ├── store/
│   │   ├── connectionStore.ts
│   │   ├── telemetryStore.ts
│   │   ├── logStore.ts
│   │   └── activityStore.ts
│   ├── types/
│   │   ├── config.ts
│   │   ├── telemetry.ts
│   │   └── events.ts
│   ├── utils/
│   │   ├── thresholds.ts
│   │   └── formatters.ts
│   ├── styles/
│   │   └── globals.css
│   ├── App.tsx
│   ├── main.tsx
│   └── vite-env.d.ts
├── src-tauri/                    # Rust backend
│   ├── src/
│   │   ├── main.rs
│   │   ├── commands/
│   │   │   ├── mod.rs
│   │   │   ├── connection.rs
│   │   │   ├── config.rs
│   │   │   └── logs.rs
│   │   ├── nt4/
│   │   │   ├── mod.rs
│   │   │   ├── client.rs
│   │   │   ├── subscription.rs
│   │   │   └── types.rs
│   │   ├── ftp/
│   │   │   ├── mod.rs
│   │   │   ├── downloader.rs
│   │   │   ├── deduplicator.rs
│   │   │   └── conflict_resolver.rs
���   │   ├── config/
│   │   │   ├── mod.rs
│   │   │   ├── loader.rs
│   │   │   ├── validator.rs
│   │   │   └── schema.rs
│   │   ├── discovery/
│   │   │   ├── mod.rs
│   │   │   └── robot_finder.rs
│   │   └── types.rs
│   ├── Cargo.toml
│   ├── tauri.conf.json
│   └── build.rs
├── config-examples/
│   ├── basic.yaml
│   ├── advanced.yaml
│   ├── competition.yaml
│   └── practice-robot.yaml
├── docs/
│   ├── user-guide.md
│   ├── configuration.md
│   ├── development.md
│   └── architecture.md
├── .gitignore
├── package.json
├── tsconfig.json
├── vite.config.ts
├── tailwind.config.js
├── postcss.config.js
├── README.md
└── LICENSE
```
