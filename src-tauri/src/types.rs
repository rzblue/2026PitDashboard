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
