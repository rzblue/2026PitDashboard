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
