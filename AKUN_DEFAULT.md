# 🔐 AKUN DEFAULT QUEEZ LEARNING PLATFORM

## 📌 Informasi Penting

Saat project ini pertama kali dijalankan, sistem akan **otomatis membuat 2 akun default** yang tersimpan permanent di **Supabase Auth** dan **KV Store Database**.

Akun ini **BUKAN demo** yang bisa dihapus, melainkan **akun permanent default** yang sudah tersedia di sistem.

---

## 👥 Akun Default yang Tersedia

### 👨‍🏫 AKUN GURU (Teacher)
```
Email: guru@queez.com
Password: queez2521
Nama: Guru Queez
Institusi: SMA Negeri 1 Jakarta
Mata Pelajaran: Kimia
```

**Fitur yang tersedia:**
- Dashboard guru dengan statistik lengkap
- 2 Course default (Kimia Dasar & Kimia Organik)
- 3 Quiz yang sudah siap digunakan
- Manajemen students
- Buat quiz baru
- Buat assignment
- Lihat leaderboard

---

### 👨‍🎓 AKUN MURID (Student)
```
Email: murid@queez.com
Password: queez2521
Nama: Murid Queez
Institusi: SMA Negeri 1 Jakarta
Kelas: X
```

**Fitur yang tersedia:**
- Dashboard murid dengan progress tracking
- Sudah enrolled di 2 course (Kimia Dasar & Kimia Organik)
- Bisa mengerjakan quiz yang tersedia
- Sistem poin dan gamifikasi
- Leaderboard ranking
- Calendar assignment

---

## 🚀 Cara Kerja Auto-Setup

1. **Saat pertama kali dijalankan:**
   - Backend server akan mengecek apakah akun `guru@queez.com` sudah ada
   - Jika belum ada, sistem otomatis membuat:
     - 1 akun guru di Supabase Auth + KV Store
     - 1 akun murid di Supabase Auth + KV Store
     - 2 course default
     - 3 quiz dengan 5 soal
     - 2 assignment sample

2. **Setup hanya berjalan sekali:**
   - Setelah akun dibuat, sistem tidak akan membuat lagi
   - Akun tersimpan permanent di database Supabase Anda

3. **Data disimpan di:**
   - **Supabase Auth**: Username, password, authentication
   - **KV Store Database**: Profile data, courses, quizzes, submissions, dll

---

## 📦 Apa yang Dibuat Otomatis?

### ✅ Akun & Profile
- 1 Teacher account (guru@queez.com)
- 1 Student account (murid@queez.com)
- Teacher profile dengan bio
- Student profile dengan poin system

### ✅ Courses
1. **Kimia Dasar** (KIM001)
   - Deskripsi: Konsep dasar kimia
   - 2 quiz
   
2. **Kimia Organik** (KIM002)
   - Deskripsi: Senyawa karbon
   - 1 quiz

### ✅ Quizzes & Questions
1. **Quiz Kimia Dasar - Atom dan Molekul** (5 soal)
2. **Quiz Kimia Dasar - Tabel Periodik** (5 soal)
3. **Quiz Kimia Organik - Hidrokarbon** (5 soal)

### ✅ Assignments
1. Laporan Praktikum - Reaksi Kimia (due: besok)
2. Essay - Senyawa Organik (due: minggu depan)

### ✅ Enrollment
- Murid sudah ter-enroll di kedua course

---

## 🔄 Reset Akun Default

Jika ingin mereset akun default:

1. **Hapus dari Supabase Dashboard:**
   - Buka Supabase Dashboard → Authentication
   - Hapus user `guru@queez.com` dan `murid@queez.com`

2. **Restart aplikasi:**
   - Server akan otomatis membuat ulang akun default
   - Semua data akan di-reset ke kondisi awal

---

## 🎯 Gunakan untuk Production

Akun default ini cocok untuk:
- ✅ Development & testing
- ✅ Demo kepada client
- ✅ Onboarding user baru
- ✅ Training & tutorial

**PENTING:** Untuk production, sebaiknya:
- Ganti password default
- Atau buat akun admin baru
- Hapus akun default jika tidak diperlukan

---

## 📱 Login Pertama Kali

1. Buka website Queez Learning
2. Klik tombol "Masuk"
3. Pilih role (Guru atau Murid)
4. Masukkan email & password dari list di atas
5. Dashboard akan langsung terbuka dengan data default

---

## 💡 Catatan Teknis

- **Auto-seed** berjalan saat endpoint pertama kali diakses
- Menggunakan `ensureDemoData()` di server
- Check email `guru@queez.com` untuk menentukan sudah setup atau belum
- Semua data disimpan di KV Store dengan key pattern yang terstruktur
- Password di-hash otomatis oleh Supabase Auth

---

## 🆘 Troubleshooting

**Q: Akun tidak bisa login?**
A: Pastikan server sudah berjalan dan auto-seed sudah selesai (check console logs)

**Q: Data tidak muncul di dashboard?**
A: Refresh halaman atau check API endpoint /teacher/dashboard-stats

**Q: Ingin menambah akun default lagi?**
A: Edit file `/supabase/functions/server/seed-kv.tsx`

---

## 📞 Support

Untuk pertanyaan lebih lanjut, silakan hubungi developer atau check dokumentasi lengkap di repository.

**Happy Learning! 🎓✨**
