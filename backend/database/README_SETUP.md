# 🚀 SETUP DATABASE - 2521 LEARNING PROJECT (QUEEZ)

## 📋 LANGKAH-LANGKAH SETUP

### 1️⃣ **Buka phpMyAdmin**
- URL: `http://localhost/phpmyadmin`
- Login dengan username/password MySQL Anda

### 2️⃣ **Pilih Database**
- Pilih database: `queez_db` (atau nama database yang sudah Anda buat)
- Jika belum ada, buat dulu dengan:
  ```sql
  CREATE DATABASE queez_db CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
  ```

### 3️⃣ **Import File SQL**
1. Klik tab **"Import"** di phpMyAdmin
2. Klik **"Choose File"** dan pilih: `COMPLETE_SETUP.sql`
3. Klik **"Go"** untuk execute
4. Tunggu hingga muncul pesan sukses

### 4️⃣ **Verifikasi Data**
Setelah import berhasil, Anda akan melihat output verifikasi seperti:

```
✅ VERIFICATION: DEMO DATA CREATED

=== 1. USERS ===
- Yoon Jaehyuk (yoon.jaehyuk@student.com) - student
- Mellanda Kurniawati (mellanda.kurniawati@teacher.com) - teacher

=== 2. COURSES (MELLANDA) ===
- Kimia Dasar (KIM001)
- Kimia Organik (KIM002)

=== 3. ENROLLMENTS (YOON) ===
- Yoon enrolled in both courses

=== 4. ASSIGNMENTS (WITH DEADLINES) ===
- Tugas: Tabel Periodik (Deadline: 2024-11-12) - DUE TODAY / OVERDUE
- Tugas: Reaksi Organik (Deadline: 2024-11-12) - DUE TODAY / OVERDUE
```

## 🔑 LOGIN CREDENTIALS

### 👨‍🎓 **STUDENT ACCOUNT (YOON JAEHYUK)**
- **Email**: `yoon.jaehyuk@student.com`
- **Password**: `queez2521`
- **Dashboard**: `http://localhost:3000/student/dashboard`

### 👩‍🏫 **TEACHER ACCOUNT (MELLANDA KURNIAWATI)**
- **Email**: `mellanda.kurniawati@teacher.com`
- **Password**: `queez2521`
- **Dashboard**: `http://localhost:3000/teacher/dashboard`

## 📊 DATA YANG DIBUAT

### **Relationship:**
```
Mellanda Kurniawati (Teacher)
    └── Courses:
        ├── Kimia Dasar (KIM001)
        │   ├── Quiz: Struktur Atom (10 questions)
        │   ├── Quiz: Ikatan Kimia (8 questions)
        │   └── Assignment: Tabel Periodik (Deadline: 12 Nov 2024)
        │
        └── Kimia Organik (KIM002)
            ├── Quiz: Hidrokarbon (12 questions)
            └── Assignment: Reaksi Organik (Deadline: 12 Nov 2024)

Yoon Jaehyuk (Student)
    ├── Enrolled in: Kimia Dasar, Kimia Organik
    ├── Completed Quiz: Struktur Atom (Score: 85/100)
    ├── Completed Quiz: Ikatan Kimia (Score: 92/100)
    ├── Total Points: 250
    ├── Level: 3
    └── Notifications: 4 notifications
```

## 🗓️ FITUR CALENDAR

Calendar di dashboard siswa akan menampilkan:
- **Tanggal 12 November 2024**: Warna MERAH (ada 2 deadline)
  - Hover untuk melihat detail: "Tugas: Tabel Periodik - Kimia Dasar - ⚠️ OVERDUE HARI INI"
  - "Tugas: Reaksi Organik - Kimia Organik - ⚠️ OVERDUE HARI INI"

## 🔍 TROUBLESHOOTING

### ❌ Error: "Duplicate entry"
Sudah ada data sebelumnya. File SQL menggunakan `ON DUPLICATE KEY UPDATE` jadi aman dijalankan berulang kali.

### ❌ Error: "Table doesn't exist"
Jalankan dulu file `database_update.sql` atau `database.sql` untuk membuat semua tabel.

### ❌ Error: "course_id cannot be NULL"
File `COMPLETE_SETUP.sql` sudah fix ini dengan `ALTER TABLE assignments MODIFY COLUMN course_id INT NOT NULL`.

## 📁 FILE STRUCTURE

```
/backend/database/
├── COMPLETE_SETUP.sql        ← JALANKAN FILE INI!
├── demo_yoon_mellanda.sql    ← Alternative (tanpa ALTER TABLE)
└── README_SETUP.md           ← You are here
```

## ✅ CHECKLIST SETELAH SETUP

- [ ] Database `queez_db` created
- [ ] File `COMPLETE_SETUP.sql` imported successfully
- [ ] Login student berhasil: `yoon.jaehyuk@student.com`
- [ ] Login teacher berhasil: `mellanda.kurniawati@teacher.com`
- [ ] Dashboard student menampilkan 2 courses (Kimia Dasar, Kimia Organik)
- [ ] Calendar menampilkan deadline tanggal 12 November (warna merah)
- [ ] Notifications muncul di sidebar kanan
- [ ] Console browser menampilkan: `✅ Dashboard Data:` dan `📅 Calendar Deadlines:`

## 🎉 DONE!

Jika semua checklist ✅, maka setup berhasil! 🚀

**Happy Learning with Queez! 🎓**
