# 2521 Learning Backend PHP

Backend API untuk website 2521 Learning Project (Queez) menggunakan PHP dan MySQL.

## Instalasi

### 1. Install XAMPP atau WAMP
Download dan install XAMPP atau WAMP Server.

### 2. Setup Database
1. Buka phpMyAdmin (http://localhost/phpmyadmin)
2. Buat database baru dengan nama: `2521_learning`
3. Import file `database.sql` ke database tersebut

### 3. Setup Backend Files
1. Copy folder `backend` ke dalam folder `htdocs` (XAMPP) atau `www` (WAMP)
2. Rename folder menjadi `2521-learning-api`
3. Lokasi final: `C:/xampp/htdocs/2521-learning-api/`

### 4. Konfigurasi Database
Buka file `config/database.php` dan sesuaikan kredensial:

```php
private $host = "localhost";
private $db_name = "2521_learning";
private $username = "root";
private $password = "";  // Kosongkan jika tidak ada password
```

### 5. Test API
Buka browser dan akses:
- http://localhost/2521-learning-api/api/auth/login.php

Jika tidak ada error, backend sudah siap!

## Struktur Folder

```
backend/
├── config/
│   └── database.php           # Koneksi database
├── middleware/
│   └── auth.php              # Authentication middleware
├── utils/
│   └── response.php          # Helper functions
├── api/
│   ├── auth/
│   │   ├── login.php        # Login endpoint
│   │   ├── register.php     # Register endpoint
│   │   └── logout.php       # Logout endpoint
│   ├── student/
│   │   ├── dashboard.php    # Student dashboard data
│   │   ├── quizzes.php      # List quiz
│   │   └── submit-quiz.php  # Submit quiz answers
│   ├── teacher/
│   │   ├── dashboard.php    # Teacher dashboard data
│   │   ├── students.php     # List students
│   │   └── create-quiz.php  # Create new quiz
│   └── gamification/
│       └── leaderboard.php  # Leaderboard data
├── database.sql             # Database structure
├── .htaccess               # Apache config
└── README.md               # This file
```

## Testing dengan Postman

### 1. Register
**POST** `http://localhost/2521-learning-api/api/auth/register.php`

Body (JSON):
```json
{
    "name": "John Doe",
    "email": "john@test.com",
    "password": "password123",
    "role": "student"
}
```

### 2. Login
**POST** `http://localhost/2521-learning-api/api/auth/login.php`

Body (JSON):
```json
{
    "email": "john@test.com",
    "password": "password123"
}
```

Response akan memberikan token yang perlu disimpan.

### 3. Student Dashboard
**GET** `http://localhost/2521-learning-api/api/student/dashboard.php`

Headers:
```
Authorization: Bearer {token_dari_login}
```

## Akun Demo

Sudah tersedia akun demo:

**Guru:**
- Email: guru@queez.com
- Password: teacher123

**Murid:**
- Email: murid@queez.com
- Password: student123

## Koneksi dengan Frontend React

Buka file `/services/api.ts` di frontend React dan ubah `API_BASE_URL`:

```typescript
const API_BASE_URL = 'http://localhost/2521-learning-api';
```

Setelah itu, frontend akan terhubung dengan backend PHP Anda!

## Troubleshooting

### Error: Connection refused
- Pastikan Apache di XAMPP/WAMP sudah running
- Cek port Apache (default: 80)

### Error: Database connection failed
- Pastikan MySQL di XAMPP/WAMP sudah running
- Cek kredensial di `config/database.php`
- Pastikan database `2521_learning` sudah dibuat

### Error: CORS
- Pastikan file `.htaccess` sudah ada di root folder backend
- Pastikan mod_rewrite dan mod_headers Apache sudah enabled

### Error: 404 Not Found
- Cek path API sudah benar
- Pastikan folder backend di `htdocs` atau `www`

## Notes

- Token disimpan di tabel `user_sessions` dengan expiry 7 hari
- Password di-hash menggunakan `password_hash()` PHP
- Gunakan HTTPS di production untuk keamanan
- Implementasi JWT direkomendasikan untuk production

## Contact

Jika ada pertanyaan atau masalah, silakan hubungi tim support.
