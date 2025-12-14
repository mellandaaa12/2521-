# 🚀 Panduan Lengkap Setup Ngrok untuk 2521 Learning

## 📋 File yang Sudah Diperbarui

### ✅ `vite.config.ts` (sudah diupdate)
```typescript
server: {
  host: '0.0.0.0',
  port: 5173,
  cors: true,
  allowedHosts: [
    'your-ngrok-url.ngrok-free.app', // GANTI: Ganti dengan URL ngrok Anda (contoh: abc123.ngrok-free.app)
    'localhost'
  ],
  // ... headers lainnya
}
```

### ✅ `.env.example` (sudah dibuat)
```
# Supabase Configuration
# Copy this file to .env and fill in your actual values

# Your Supabase Project URL (dari Supabase Dashboard → Settings → API)
VITE_SUPABASE_URL=https://your-project-id.supabase.co

# Your Supabase Anon/Public Key (dari Supabase Dashboard → Settings → API)
VITE_SUPABASE_ANON_KEY=your-supabase-anon-key-here
```

### ✅ `src/services/api.ts` (sudah ditambahkan helper)
```typescript
/**
 * Helper untuk mendapatkan base URL API
 * Mudah diganti antara localhost dan ngrok
 */
export const getApiBaseUrl = (): string => {
  // Untuk development lokal (ganti ke ngrok URL saat testing)
  // return 'http://localhost:3000'; // Jika ada backend lokal

  // Saat ini hanya menggunakan Supabase (cloud)
  return '';
};
```

---

## 🚀 LANGKAH KERJA TERMINAL

### **Terminal 1: Jalankan Frontend**
```bash
# Install dependencies (jika belum)
npm install

# Jalankan Vite dev server
npm run dev
```
Server akan berjalan di: `http://localhost:5173`

### **Terminal 2: Setup Ngrok**
```bash
# Install ngrok (jika belum ada)
# Download dari: https://ngrok.com/download

# Jalankan tunnel ke port 5173
ngrok http 5173

# Atau dengan custom subdomain (lebih mudah diingat)
ngrok http 5173 --subdomain=queez-app
```

**Contoh output ngrok:**
```
ngrok by @inconshreveable

Session Status                online
Account                       your-email@example.com (Plan: Free)
Version                       3.3.1
Region                        Asia Pacific (ap)
Latency                       45ms
Web Interface                 http://127.0.0.1:4040
Forwarding                    http://abc123.ngrok-free.app -> http://localhost:5173
```

**URL ngrok Anda:** `https://abc123.ngrok-free.app`

---

## 🔧 PENGATURAN SUPABASE DASHBOARD

### **Langkah 1: Buka Supabase Dashboard**
1. Pergi ke: https://app.supabase.com
2. Pilih project **2521 Learning** Anda

### **Langkah 2: Update Authentication → URL Configuration**

**Menu:** Authentication → URL Configuration

**Site URL:**
```
https://abc123.ngrok-free.app
```
*(Ganti `abc123.ngrok-free.app` dengan URL ngrok Anda)*

**Redirect URLs (klik "Add URL" untuk setiap entry):**
```
https://abc123.ngrok-free.app
https://abc123.ngrok-free.app/auth/callback
https://abc123.ngrok-free.app/
```
*(Ganti semua `abc123.ngrok-free.app` dengan URL ngrok Anda)*

### **Langkah 3: Update Settings → API**

**Menu:** Settings → API

**Allowed Origins (CORS) - klik "Add Origin" untuk setiap entry:**
```
https://abc123.ngrok-free.app
https://*.ngrok-free.app
https://*.ngrok.io
```
*(Ganti `abc123.ngrok-free.app` dengan URL ngrok Anda)*

### **Langkah 4: Jika Menggunakan OAuth Providers**

**Menu:** Authentication → Providers

Untuk setiap provider yang aktif (Google, GitHub, dll):
- **Redirect URL:** `https://abc123.ngrok-free.app/auth/callback`
*(Ganti dengan URL ngrok Anda)*

---

## 📝 UPDATE FILE LOKAL

### **Update `vite.config.ts`**
Edit file `vite.config.ts`, ganti placeholder dengan URL ngrok Anda:

```typescript
allowedHosts: [
  'abc123.ngrok-free.app', // GANTI: Masukkan URL ngrok Anda di sini
  'localhost'
],
```

### **Setup Environment Variables**
1. Copy `.env.example` ke `.env`:
```bash
cp .env.example .env
```

2. Edit `.env` dan isi dengan credentials Supabase Anda:
```
VITE_SUPABASE_URL=https://your-actual-project-id.supabase.co
VITE_SUPABASE_ANON_KEY=your-actual-anon-key-here
```

---

## 🧪 TESTING

### **1. Buka Browser**
- Pergi ke URL ngrok: `https://abc123.ngrok-free.app`
- UI harus muncul normal

### **2. Test Login/Register**
- Coba login dengan akun yang sudah ada
- Coba register akun baru
- Jika ada error CORS di console, cek ulang pengaturan Supabase

### **3. Test Fetch Data**
- Login sebagai teacher/student
- Cek dashboard, materials, quizzes
- Pastikan data ter-load dari Supabase

### **4. Test Upload Files**
- Coba upload gambar/PDF untuk materials
- Pastikan file tersimpan di Supabase Storage

---

## 🔍 TROUBLESHOOTING

### **Jika Login Gagal:**
- ✅ Cek console browser untuk error CORS
- ✅ Pastikan URL di Supabase Dashboard sudah benar
- ✅ Restart Vite dev server setelah update `vite.config.ts`

### **Jika Data Tidak Muncul:**
- ✅ Cek network tab di DevTools
- ✅ Pastikan `.env` sudah benar
- ✅ Cek RLS policies di Supabase

### **Jika Upload Gagal:**
- ✅ Pastikan Storage bucket sudah dibuat
- ✅ Cek CORS settings untuk Storage

---

## 📋 CHECKLIST FINAL

- [ ] `.env` sudah diisi dengan Supabase credentials
- [ ] Vite dev server running (`npm run dev`)
- [ ] Ngrok tunnel aktif dan URL didapat
- [ ] `vite.config.ts` updated dengan URL ngrok
- [ ] Supabase Dashboard: Site URL & Redirect URLs updated
- [ ] Supabase Dashboard: Allowed Origins updated
- [ ] Browser cache cleared (`Ctrl+Shift+R`)
- [ ] Test login, fetch data, upload files

---

## 🎯 HASIL AKHIR

Setelah semua setup selesai, aplikasi **2521 Learning** akan berfungsi penuh ketika diakses via URL ngrok dari device mana saja, dengan semua fitur:
- ✅ Login/Register via Supabase Auth
- ✅ Fetch data dari Supabase Database
- ✅ Upload files ke Supabase Storage
- ✅ Real-time features (jika ada)

**URL untuk testing:** `https://your-ngrok-url.ngrok-free.app`
