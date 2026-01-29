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
