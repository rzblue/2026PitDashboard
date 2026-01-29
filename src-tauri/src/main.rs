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
