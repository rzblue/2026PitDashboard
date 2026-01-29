import { useConnectionStore } from '@store/connectionStore';
import { StatusIndicator } from './StatusIndicator';
import { Wifi, WifiOff } from 'lucide-react';

export function ConnectionStatus() {
  const { status, isConnecting, connect, disconnect } = useConnectionStore();

  return (
    <div className="bg-gray-800 rounded-lg p-6 border border-gray-700">
      <div className="flex items-center justify-between mb-4">
        <h2 className="text-xl font-semibold flex items-center gap-2">
          {status.connected ? (
            <Wifi className="w-6 h-6 text-green-500" />
          ) : (
            <WifiOff className="w-6 h-6 text-gray-500" />
          )}
          Connection Status
        </h2>
        
        <button
          onClick={() => (status.connected ? disconnect() : connect())}
          disabled={isConnecting}
          className="px-4 py-2 bg-blue-600 hover:bg-blue-700 disabled:bg-gray-600 rounded-lg transition-colors"
        >
          {isConnecting ? 'Connecting...' : status.connected ? 'Disconnect' : 'Connect'}
        </button>
      </div>

      <div className="grid grid-cols-2 gap-4">
        <div>
          <span className="text-gray-400 text-sm">Robot Address</span>
          <p className="font-mono">{status.robot_address || 'N/A'}</p>
        </div>
        
        <div>
          <span className="text-gray-400 text-sm">Team Number</span>
          <p className="font-mono">{status.team_number || 'N/A'}</p>
        </div>
        
        <div className="flex items-center gap-2">
          <StatusIndicator status={status.nt4_connected ? 'normal' : 'critical'} />
          <span>NetworkTables</span>
        </div>
        
        <div className="flex items-center gap-2">
          <StatusIndicator status={status.ftp_connected ? 'normal' : 'critical'} />
          <span>FTP Server</span>
        </div>
      </div>
    </div>
  );
}
