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
