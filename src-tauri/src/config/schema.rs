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
