import { create } from 'zustand';
import type { ActivityEvent } from '@types/events';

interface ActivityStore {
  events: ActivityEvent[];
  addEvent: (type: ActivityEvent['type'], message: string) => void;
  clearEvents: () => void;
}

export const useActivityStore = create<ActivityStore>((set) => ({
  events: [],

  addEvent: (type, message) => {
    const event: ActivityEvent = {
      id: crypto.randomUUID(),
      timestamp: Date.now(),
      type,
      message,
    };
    
    set((state) => ({
      events: [event, ...state.events].slice(0, 100),
    }));
  },

  clearEvents: () => set({ events: [] }),
}));
