import { create } from 'zustand';
import type { TelemetryUpdate, TelemetryHistory } from '@types/telemetry';

interface TelemetryStore {
  values: Map<string, TelemetryUpdate>;
  history: Map<string, TelemetryHistory>;
  
  updateValue: (update: TelemetryUpdate) => void;
  addHistory: (topic: string, timestamp: number, value: number) => void;
  clearHistory: (topic: string) => void;
}

export const useTelemetryStore = create<TelemetryStore>((set, get) => ({
  values: new Map(),
  history: new Map(),

  updateValue: (update: TelemetryUpdate) => {
    set((state) => {
      const newValues = new Map(state.values);
      newValues.set(update.topic, update);
      return { values: newValues };
    });

    if (typeof update.value === 'number') {
      get().addHistory(update.topic, update.timestamp, update.value);
    }
  },

  addHistory: (topic: string, timestamp: number, value: number) => {
    set((state) => {
      const newHistory = new Map(state.history);
      const existing = newHistory.get(topic) || { topic, values: [] };
      
      existing.values.push({ timestamp, value });
      
      if (existing.values.length > 1000) {
        existing.values = existing.values.slice(-1000);
      }
      
      newHistory.set(topic, existing);
      return { history: newHistory };
    });
  },

  clearHistory: (topic: string) => {
    set((state) => {
      const newHistory = new Map(state.history);
      newHistory.delete(topic);
      return { history: newHistory };
    });
  },
}));
