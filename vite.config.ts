
  import { defineConfig } from 'vite';
  import react from '@vitejs/plugin-react-swc';
  import path from 'path';

  export default defineConfig({
    plugins: [react()],
    optimizeDeps: {
      include: ['react', 'react-dom', '@supabase/supabase-js'],
    },
    resolve: {
      alias: {
        '@': path.resolve(__dirname, './src'),
      },
    },
    build: {
      target: 'esnext',
      outDir: 'build',
    },
    server: {
      host: '0.0.0.0',
      port: 5173,
      cors: true,
      // Tambahkan hostname ngrok Anda di bawah agar Vite menerima Host header dari ngrok
      allowedHosts: [
        'margarita-unendurable-levi.ngrok-free.dev',
        'localhost'
      ],
      // HMR: use localhost during local development to avoid binding to external IPs
      hmr: {
        protocol: 'ws',
        host: 'localhost',
        port: 5173,
      },
      headers: {
        'Content-Security-Policy': "default-src 'self' https: 'unsafe-eval' 'unsafe-inline'; script-src 'self' https: 'unsafe-eval' 'unsafe-inline'; style-src 'self' https: 'unsafe-inline'; img-src 'self' https: data: blob:; font-src 'self' https: data: fonts.googleapis.com fonts.gstatic.com; connect-src 'self' https: ws: wss:; worker-src 'self' blob:;",
      },
    },
  });
