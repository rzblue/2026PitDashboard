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
