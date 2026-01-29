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
