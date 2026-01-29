import type { StatusLevel } from '@types/telemetry';
import { clsx } from 'clsx';

interface StatusIndicatorProps {
  status: StatusLevel;
  size?: 'sm' | 'md' | 'lg';
}

export function StatusIndicator({ status, size = 'md' }: StatusIndicatorProps) {
  const sizeClasses = {
    sm: 'w-2 h-2',
    md: 'w-3 h-3',
    lg: 'w-4 h-4',
  };

  const colorClasses = {
    critical: 'bg-status-critical',
    warning: 'bg-status-warning',
    normal: 'bg-status-normal',
    unknown: 'bg-status-unknown',
  };

  return (
    <div
      className={clsx(
        'rounded-full',
        sizeClasses[size],
        colorClasses[status],
        status === 'critical' && 'animate-pulse'
      )}
      title={status}
    />
  );
}
