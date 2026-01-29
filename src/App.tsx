import { useEffect } from 'react';
import { ConnectionStatus } from '@components/ConnectionStatus';
import { DiagnosticSection } from '@components/DiagnosticSection';
import { ActivityLog } from '@components/ActivityLog';
import { LogDownloader } from '@components/LogDownloader';
import { useConnectionStore } from '@store/connectionStore';
import './styles/globals.css';

function App() {
  const { refreshStatus } = useConnectionStore();

  useEffect(() => {
    const interval = setInterval(() => {
      refreshStatus();
    }, 2000);

    return () => clearInterval(interval);
  }, [refreshStatus]);

  return (
    <div className="min-h-screen bg-gray-900 text-white">
      <header className="bg-gray-800 border-b border-gray-700 px-6 py-4">
        <h1 className="text-2xl font-bold">FRC Pit Dashboard</h1>
      </header>

      <main className="container mx-auto px-6 py-6">
        <div className="grid grid-cols-1 lg:grid-cols-3 gap-6">
          <div className="lg:col-span-2 space-y-6">
            <ConnectionStatus />
            <DiagnosticSection />
          </div>

          <div className="space-y-6">
            <LogDownloader />
            <ActivityLog />
          </div>
        </div>
      </main>
    </div>
  );
}

export default App;
