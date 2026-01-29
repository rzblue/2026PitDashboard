/** @type {import('tailwindcss').Config} */
export default {
  content: [
    "./index.html",
    "./src/**/*.{js,ts,jsx,tsx}",
  ],
  theme: {
    extend: {
      colors: {
        'status-critical': '#ef4444',
        'status-warning': '#f59e0b',
        'status-normal': '#10b981',
        'status-unknown': '#6b7280',
      },
    },
  },
  plugins: [],
}
