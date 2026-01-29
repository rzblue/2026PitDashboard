import { create } from 'zustand';
import { invoke } from '@tauri-apps/api';
import type { ConnectionStatus } from '@types/events';

interface ConnectionStore {
  status: ConnectionStatus;
  isConnecting: boolean;
  error: string | null;
  
  connect: (teamNumber?: number) => Promise<void>;
  disconnect: () => Promise<void>;
  refreshStatus: () => Promise<void>;
}

export const useConnectionStore = create<ConnectionStore>((set) => ({
  status: {
    connected: false,
    nt4_connected: false,
    ftp_connected: false,
  },
  isConnecting: false,
  error: null,

  connect: async (teamNumber?: number) => {
    set({ isConnecting: true, error: null });
    try {
      const status = await invoke<ConnectionStatus>('connect_to_robot', { teamNumber });
      set({ status, isConnecting: false });
    } catch (error) {
      set({ error: String(error), isConnecting: false });
    }
  },

  disconnect: async () => {
    try {
      await invoke('disconnect_from_robot');
      set({
        status: {
          connected: false,
          nt4_connected: false,
          ftp_connected: false,
        },
      });
    } catch (error) {
      set({ error: String(error) });
    }
  },

  refreshStatus: async () => {
    try {
      const status = await invoke<ConnectionStatus>('get_connection_status');
      set({ status });
    } catch (error) {
      console.error('Failed to refresh connection status:', error);
    }
  },
}));
