# ✅ CHECKLIST FINAL - PASTIKAN SEMUA LENGKAP!

**Gunakan checklist ini untuk memastikan semua sudah berjalan dengan benar.**

---

## 📋 PART 1: DATABASE SETUP

### Step 1: SQL Scripts

- [ ] Buka Supabase Dashboard (https://supabase.com/dashboard)
- [ ] Login ke project **qejgxkkaqhstkjdbjqyf**
- [ ] Klik **SQL Editor**
- [ ] Run `/DISABLE_RLS_NOW.sql`
  - [ ] Copy semua isi file
  - [ ] Paste ke SQL Editor
  - [ ] Klik Run
  - [ ] Lihat "Success" muncul
- [ ] Run `/CREATE_SUPABASE_STORAGE.sql`
  - [ ] Copy semua isi file
  - [ ] Paste ke SQL Editor
  - [ ] Klik Run
  - [ ] Lihat "Success" muncul

### Step 2: Verify Database

- [ ] Jalankan query verify RLS:
```sql
SELECT tablename, rowsecurity 
FROM pg_tables 
WHERE schemaname = 'public';
```
- [ ] Semua table harusnya `rowsecurity = false`
- [ ] Jalankan query verify storage:
```sql
SELECT * FROM storage.buckets WHERE id = 'files';
```
- [ ] Bucket 'files' harusnya ada

**✅ Database Setup Complete!**

---

## 📋 PART 2: TEACHER FEATURES

### Test 1: Login Guru

- [ ] Buka aplikasi
- [ ] Login dengan:
  - Email: `yoon_mellanda@gmail.com`
  - Password: `password`
- [ ] Berhasil masuk ke dashboard guru

### Test 2: Create Material

- [ ] Klik **"My Class"** di sidebar
- [ ] Pilih salah satu kelas
- [ ] Klik **"Create Material"** atau tombol **"+ Materi"**
- [ ] Isi form:
  - [ ] Judul Materi: `Test Material Integral`
  - [ ] Deskripsi: `Materi pengenalan integral`
  - [ ] Pelajaran: `Matematika`
  - [ ] Spesifik Topik: `Integral Tak Tentu`
  - [ ] Konten Materi: (isi dengan konten apa saja)
  - [ ] (Opsional) Upload file PDF
- [ ] Klik **"Publish Materi"**
- [ ] Pilih kelas tujuan
- [ ] **SUCCESS**: Material berhasil dibuat
- [ ] Material langsung muncul di tab "Materi"

### Test 3: Verify Material di Supabase

- [ ] Buka Supabase Dashboard
- [ ] Klik **"Table Editor"**
- [ ] Pilih table **"materials"**
- [ ] Data material baru ada di table
- [ ] File URL ada (jika upload file)

### Test 4: Create Quiz

- [ ] Di halaman kelas, klik **"Create Quiz"**
- [ ] Pilih **"Multiple Choice"**
- [ ] Isi form:
  - [ ] Judul: `Quiz Matematika Bab 1`
  - [ ] Tenggat: (pilih besok)
  - [ ] Waktu Pengerjaan: Check, isi 30 menit
  - [ ] Soal 1:
    - Pertanyaan: `2 + 2 = ?`
    - Opsi A: `3`
    - Opsi B: `4` ← Centang sebagai benar
    - Opsi C: `5`
    - Opsi D: `6`
- [ ] Klik **"Save"**
- [ ] Pilih kelas tujuan
- [ ] **SUCCESS**: "Quiz berhasil dibuat! Status: Non-aktif"
- [ ] Redirect ke halaman kelas
- [ ] Quiz muncul di tab "Tugas" dengan status "Non-aktif"

### Test 5: Verify Quiz di Supabase

- [ ] Buka Supabase Dashboard → Table Editor
- [ ] Pilih table **"quizzes"**
- [ ] Data quiz baru ada
- [ ] `is_active` = false
- [ ] Pilih table **"questions"**
- [ ] Data soal ada dengan `quiz_id` yang benar

### Test 6: Toggle Quiz Active

- [ ] Di halaman kelas, cari quiz yang baru dibuat
- [ ] Klik tombol **"Aktifkan"** atau toggle
- [ ] Status berubah menjadi **"Aktif"**
- [ ] Refresh halaman
- [ ] Status masih **"Aktif"** (tersimpan)

### Test 7: View Quiz Detail

- [ ] Klik quiz untuk melihat detail
- [ ] Detail quiz muncul
- [ ] Soal-soal tampil dengan benar
- [ ] Opsi jawaban tampil
- [ ] Jawaban yang benar ter-highlight

**✅ Teacher Features Complete!**

---

## 📋 PART 3: STUDENT FEATURES

### Test 8: Login Siswa

- [ ] Logout dari akun guru
- [ ] Login dengan:
  - Email: `siswa1@gmail.com`
  - Password: `password123`
- [ ] Berhasil masuk ke dashboard siswa

### Test 9: View Material

- [ ] Klik **"My Class"** di sidebar
- [ ] Pilih kelas yang sama dengan yang dibuat materinya
- [ ] Klik tab **"Materi"**
- [ ] Material yang dibuat guru **MUNCUL**
- [ ] Klik material untuk detail

### Test 10: Read Material Detail

- [ ] Material detail terbuka
- [ ] Judul sesuai
- [ ] Deskripsi sesuai
- [ ] Konten tampil dengan benar
- [ ] Jika ada file PDF:
  - [ ] File preview muncul
  - [ ] PDF bisa dibaca langsung tanpa download
  - [ ] Tombol download ada dan berfungsi

### Test 11: Do Quiz

- [ ] Klik tab **"Tugas"** atau **"Quiz"**
- [ ] Quiz yang **AKTIF** muncul
- [ ] Quiz yang **NON-AKTIF** TIDAK muncul
- [ ] Klik **"Kerjakan"** pada quiz aktif
- [ ] Halaman quiz terbuka

### Test 12: Quiz Interface

- [ ] Judul quiz sesuai
- [ ] Soal tampil sesuai dengan yang dibuat guru
- [ ] Opsi jawaban tampil
- [ ] Timer countdown berjalan (jika ada waktu)
- [ ] Pilih jawaban
- [ ] Klik **"Submit"**

### Test 13: Quiz Result

- [ ] Score muncul
- [ ] Jawaban yang benar/salah ditampilkan
- [ ] Bisa kembali ke dashboard
- [ ] Quiz masuk ke history

### Test 14: Verify Submission di Supabase

- [ ] Buka Supabase Dashboard → Table Editor
- [ ] Pilih table **"quiz_submissions"**
- [ ] Data submission siswa ada
- [ ] `student_id` benar
- [ ] `quiz_id` benar
- [ ] `score` sesuai
- [ ] `answers` tersimpan sebagai JSON

**✅ Student Features Complete!**

---

## 📋 PART 4: EDGE CASES

### Test 15: Material Without File

- [ ] Login sebagai guru
- [ ] Create material **TANPA** upload file
- [ ] Material berhasil dibuat
- [ ] Student bisa lihat material
- [ ] Tidak ada error "file not found"

### Test 16: Quiz dengan 10 Soal

- [ ] Create quiz dengan banyak soal (minimal 10)
- [ ] Semua soal tersimpan
- [ ] Student bisa lihat semua soal
- [ ] Submit berhasil dengan score yang benar

### Test 17: Multiple Students

- [ ] Login sebagai siswa1
- [ ] Kerjakan quiz
- [ ] Logout, login sebagai siswa2 (`siswa2@gmail.com` / `password123`)
- [ ] Kerjakan quiz yang sama
- [ ] Kedua submission tersimpan terpisah
- [ ] Score masing-masing benar

### Test 18: Inactive Quiz Not Visible

- [ ] Login sebagai guru
- [ ] Toggle quiz menjadi **Non-aktif**
- [ ] Logout, login sebagai siswa
- [ ] Quiz **TIDAK MUNCUL** di daftar tugas
- [ ] Login guru lagi
- [ ] Toggle quiz menjadi **Aktif**
- [ ] Login siswa lagi
- [ ] Quiz **MUNCUL** di daftar tugas

**✅ Edge Cases Complete!**

---

## 📋 PART 5: PERFORMANCE & UX

### Test 19: Load Time

- [ ] Refresh halaman guru dashboard
- [ ] Load time < 3 detik
- [ ] Refresh halaman student dashboard
- [ ] Load time < 3 detik

### Test 20: Error Handling

- [ ] Try create material dengan field kosong
- [ ] Error message muncul
- [ ] Try create quiz tanpa jawaban benar
- [ ] Error message muncul
- [ ] Try submit quiz tanpa jawaban
- [ ] Error message muncul

### Test 21: Responsive (Opsional)

- [ ] Buka di mobile browser (jika sudah responsive)
- [ ] Layout sesuai
- [ ] Semua button bisa diklik
- [ ] Text readable

**✅ Performance & UX Complete!**

---

## 📋 PART 6: FINAL VERIFICATION

### Database Check

- [ ] Buka Supabase Dashboard
- [ ] Table **users**: Data complete
- [ ] Table **classes**: Data complete
- [ ] Table **materials**: Minimal 1 material baru
- [ ] Table **quizzes**: Minimal 1 quiz baru
- [ ] Table **questions**: Questions sesuai quiz
- [ ] Table **quiz_submissions**: Minimal 1 submission baru
- [ ] Storage bucket **files**: File ter-upload (jika ada)

### Console Check

- [ ] Buka Console (F12 → Console)
- [ ] Tidak ada error merah
- [ ] Log "✅ Material created successfully" muncul (jika create material)
- [ ] Log "✅ Quiz created successfully" muncul (jika create quiz)

### LocalStorage Check

- [ ] Buka Application → Local Storage
- [ ] Clear all localStorage
- [ ] Refresh halaman
- [ ] Data masih muncul (load dari Supabase)
- [ ] Tidak ada error

**✅ Final Verification Complete!**

---

## 🎯 FINAL SCORE

**Total Checklist Items**: 100+

**Your Score**: _____ / 100+

**Status**:
- ✅ **100%** = PERFECT! Platform ready to use!
- ✅ **90-99%** = EXCELLENT! Minor issues only
- ⚠️ **80-89%** = GOOD! Need some fixes
- ⚠️ **70-79%** = OK! Need several fixes
- ❌ **<70%** = Need troubleshooting, read `/INSTALASI_LENGKAP_SEKARANG.md`

---

## 📝 NOTES

**If any test fails:**

1. Check console (F12 → Console) for errors
2. Check Supabase Dashboard → Table Editor
3. Read error message carefully
4. Check `/INSTALASI_LENGKAP_SEKARANG.md` troubleshooting section
5. Verify SQL scripts ran successfully

**Common Issues:**

- **Material/Quiz not created** → Run `/DISABLE_RLS_NOW.sql` again
- **File upload error** → Run `/CREATE_SUPABASE_STORAGE.sql` again
- **Data not appearing** → Clear localStorage and refresh
- **PDF not displaying** → Check file URL in Supabase Storage

---

## 🎉 CONGRATULATIONS!

**Jika semua checklist ✅, berarti:**

✅ Database configured correctly  
✅ All features working  
✅ Teacher can create materials & quizzes  
✅ Students can view & do quizzes  
✅ Files upload successfully  
✅ PDF viewer working  
✅ No localStorage dependency  
✅ Full Supabase integration  
✅ **PLATFORM READY FOR PRODUCTION!**

---

**Platform**: Queez Learning  
**Version**: 1.0  
**Status**: Production Ready ✅  
**Last Updated**: 25 November 2025

**HAPPY TEACHING & LEARNING! 🎓**
