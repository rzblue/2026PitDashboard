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
