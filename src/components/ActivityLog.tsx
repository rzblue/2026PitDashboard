import { useActivityStore } from '@store/activityStore';
import { Clock } from 'lucide-react';

export function ActivityLog() {
  const { events } = useActivityStore();

  return (
    <div className="bg-gray-800 rounded-lg p-6 border border-gray-700">
      <h2 className="text-xl font-semibold mb-4">Activity Log</h2>
      <div className="space-y-2 max-h-96 overflow-y-auto">
        {events.length === 0 ? (
          <p className="text-gray-400 text-sm">No recent activity</p>
        ) : (
          events.map((event) => (
            <div key={event.id} className="flex items-start gap-2 text-sm">
              <Clock className="w-4 h-4 text-gray-400 mt-0.5 flex-shrink-0" />
              <div>
                <span className="text-gray-400">
                  {new Date(event.timestamp).toLocaleTimeString()}
                </span>
                <p className="text-white">{event.message}</p>
              </div>
            </div>
          ))
        )}
      </div>
    </div>
  );
}
