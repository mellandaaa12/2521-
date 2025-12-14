# 🔍 Cara Mengecek Akun Default di Supabase

## ⚠️ PENTING: 2 Pilihan Penyimpanan Data

Anda sudah import SQL migration dan punya tabel PostgreSQL di Table Editor. Sistem support **2 metode penyimpanan**:

### **1. PostgreSQL Tables** ⭐ (Recommended jika sudah import SQL)
- Data tersimpan di tabel: `users`, `teachers`, `students`, `courses`, `quizzes`, dll
- Relational database yang proper
- Mudah di-query dengan SQL

### **2. KV Store** (Alternatif)
- Data tersimpan di tabel: `kv_store_4f5152ab`
- Format key-value pairs
- Lebih flexible tapi tidak relational

**Karena Anda sudah punya tabel PostgreSQL, gunakan metode PostgreSQL!**

---

## 📍 Dimana Data Tersimpan? (PostgreSQL Method)

### 1. **Supabase Authentication (Login Credentials)**

**Lokasi:** Supabase Dashboard → **Authentication** → **Users**

Di sini Anda akan melihat akun yang berhasil dibuat:
- ✅ Email: `guru@queez.com` (Teacher)
- ✅ Email: `murid@queez.com` (Student)

**Cara cek:**
1. Login ke Supabase Dashboard
2. Pilih project Queez
3. Klik menu **Authentication** di sidebar kiri
4. Klik **Users**
5. Lihat daftar users yang terdaftar

---

### 2. **PostgreSQL Tables (Profile & Data Detail)**

**Lokasi:** Supabase Dashboard → **Table Editor** → Pilih tabel

Data tersimpan di tabel-tabel terpisah:

| Tabel | Isi Data |
|-------|----------|
| `users` | Profile user (nama, email, role, institusi) |
| `teachers` | Data guru (bio, school_name, total_students) |
| `students` | Data murid (total_points, level) |
| `courses` | Data course/kelas |
| `quizzes` | Data quiz |
| `quiz_questions` | Soal-soal quiz |
| `assignments` | Data tugas |
| `course_enrollments` | Data enrollment murid ke course |
| `quiz_submissions` | Data submit quiz |
| `notifications` | Data notifikasi |

**Cara cek:**
1. Login ke Supabase Dashboard
2. Pilih project Queez
3. Klik menu **Table Editor** di sidebar kiri
4. Pilih tabel **users**
5. Lihat data guru dan murid

---

## 🚀 Cara Cek Menggunakan Tool Built-in

### Metode 1: Halaman Check Accounts (Recommended)

1. **Buka halaman check:**
   ```
   https://your-app-url.com/check-accounts
   ```

2. **Klik tombol "🔍 Cek Akun"**
   - Akan menampilkan status akun guru dan murid
   - Menunjukkan apakah akun sudah dibuat atau belum
   - Menampilkan User ID jika akun sudah ada

3. **Jika akun belum ada, klik "🌱 Buat Akun Default"**
   - Sistem akan membuat akun secara manual
   - Tunggu beberapa detik
   - Akun akan langsung tersedia

---

### Metode 2: Menggunakan API Endpoint

#### A. Health Check
```bash
GET https://[project-id].supabase.co/functions/v1/make-server-4f5152ab/health
Authorization: Bearer [anon-key]
```

**Response:**
```json
{
  "status": "ok",
  "message": "Queez Learning API Server (KV Store) is running",
  "timestamp": "2024-01-01T10:00:00.000Z"
}
```

#### B. Check Accounts Status
```bash
GET https://[project-id].supabase.co/functions/v1/make-server-4f5152ab/check-accounts
Authorization: Bearer [anon-key]
```

**Response:**
```json
{
  "success": true,
  "data": {
    "teacher": {
      "email": "guru@queez.com",
      "exists": true,
      "data": {
        "id": "abc123...",
        "name": "Guru Queez"
      }
    },
    "student": {
      "email": "murid@queez.com",
      "exists": true,
      "data": {
        "id": "xyz789...",
        "name": "Murid Queez"
      }
    },
    "storage": "KV Store (kv_store_4f5152ab table)",
    "note": "Data tersimpan di KV Store, bukan tabel users terpisah"
  }
}
```

#### C. Force Create Accounts (Manual Trigger)
```bash
POST https://[project-id].supabase.co/functions/v1/make-server-4f5152ab/force-seed
Authorization: Bearer [anon-key]
Content-Type: application/json
```

**Response:**
```json
{
  "success": true,
  "message": "Default accounts created successfully",
  "credentials": {
    "teacher": "guru@queez.com / queez2521",
    "student": "murid@queez.com / queez2521"
  }
}
```

---

## 🔄 Auto-Seed: Kapan Akun Otomatis Dibuat?

Sistem akan **otomatis membuat akun** saat:

1. ✅ Endpoint `/auth/login` dipanggil pertama kali
2. ✅ Endpoint `/auth/register` dipanggil pertama kali
3. ✅ Halaman login dibuka (trigger auto-seed)
4. ✅ Halaman register dibuka (trigger auto-seed)

**Syarat:** Akun `guru@queez.com` belum ada di database

---

## 🐛 Troubleshooting

### ❓ Kenapa akun tidak muncul di tabel `users`?

**Jawab:** Karena tidak ada tabel `users` terpisah. Sistem menggunakan **KV Store** dengan tabel `kv_store_4f5152ab`. Data disimpan dalam format key-value.

---

### ❓ Cara melihat data user di KV Store?

**Langkah:**
1. Buka Supabase Dashboard → Table Editor → `kv_store_4f5152ab`
2. Filter kolom `key` dengan pattern: `user:email:guru@queez.com`
3. Lihat kolom `value` untuk melihat user ID
4. Cari key `user:{userId}` untuk melihat detail profile

---

### ❓ Akun tidak bisa login padahal sudah dibuat?

**Solusi:**
1. Cek di **Authentication → Users** (harus ada)
2. Cek di **Table Editor → kv_store_4f5152ab** (key `user:email:guru@queez.com` harus ada)
3. Jika salah satu tidak ada, gunakan force-seed API
4. Coba logout dan login lagi

---

### ❓ Bagaimana cara reset semua data?

**Langkah:**
1. **Hapus dari Authentication:**
   - Supabase Dashboard → Authentication → Users
   - Hapus user `guru@queez.com` dan `murid@queez.com`

2. **Hapus dari KV Store:**
   - Table Editor → kv_store_4f5152ab
   - Hapus semua row yang key-nya dimulai dengan:
     - `user:email:guru@queez.com`
     - `user:email:murid@queez.com`
     - `user:{userId}` (cari berdasarkan userId dari langkah 1)
     - `teacher:{userId}`
     - `student:{userId}`

3. **Trigger auto-seed lagi:**
   - Refresh aplikasi atau
   - Panggil force-seed API atau
   - Buka halaman login

---

## 📊 Struktur Data di KV Store

```
kv_store_4f5152ab
├── user:email:guru@queez.com → "abc123-user-id"
├── user:abc123-user-id → { id, name, email, role: "teacher", ... }
├── teacher:abc123-user-id → { user_id, bio, school_name, ... }
├── teacher:abc123-user-id:courses → ["course-1", "course-2"]
├── course:course-1 → { id, title, description, ... }
├── quiz:quiz-1 → { id, title, ... }
└── ...
```

**Key point:** Tidak ada relasi foreign key seperti PostgreSQL. Semua data tersimpan flat dengan references menggunakan ID.

---

## 💡 Tips

1. ✅ Gunakan `/check-accounts` untuk debug dengan cepat
2. ✅ Check console browser untuk melihat API calls
3. ✅ Check console server logs di Supabase Functions
4. ✅ Simpan user ID untuk query data terkait
5. ✅ Jangan hapus key-value secara manual kecuali untuk reset

---

## 📞 Support

Jika masih ada masalah:
1. Check browser console (F12)
2. Check Supabase Functions logs
3. Check table kv_store_4f5152ab di Table Editor
4. Check Authentication Users

**Dokumentasi lengkap:** Lihat file `AKUN_DEFAULT.md`

---

**Happy Learning! 🎓✨**