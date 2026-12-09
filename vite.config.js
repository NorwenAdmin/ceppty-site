import { defineConfig } from 'vite'
import vue from '@vitejs/plugin-vue'

export default defineConfig({
  plugins: [vue()],
  // Pages are prerendered to plain HTML (`/privacy/index.html` …):
  // nginx serves the files, Vue hydrates them in the browser (D-290).
  ssgOptions: { dirStyle: 'nested', formatting: 'none' },
})
