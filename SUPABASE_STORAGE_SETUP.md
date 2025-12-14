# Supabase Storage Setup (materials bucket)

Jika Anda melihat error:

> Terjadi kesalahan: Bucket 'materials' tidak ditemukan. Silakan buat bucket 'materials' di Supabase Dashboard (Storage → New bucket) dan beri akses publik.

Ikuti salah satu cara di bawah ini untuk membuat bucket `materials`.

---

## Opsi A — Manual (Supabase Dashboard)
1. Buka https://app.supabase.com dan pilih project Anda.
2. Di sidebar pilih **Storage**.
3. Klik **New bucket**.
4. Isi Nama bucket: `materials`.
5. Centang **Public** (agar file dapat diakses via public URL).
6. (Optional) Isi `File size limit` → `10485760` (10 MB).
7. Klik **Create**.

Setelah itu coba kembali publish materi di aplikasi.

---

## Opsi B — Jalankan skrip otomatis (butuh Service Role Key)
Gunakan skrip yang disertakan di repo (`scripts/create_supabase_bucket.js`) untuk membuat bucket dari terminal. Skrip ini menggunakan Supabase Admin (service_role) key sehingga *harus dijalankan di mesin yang aman*.

Contoh menjalankan (zsh/mac):

```bash
export SUPABASE_URL="https://<your-project-id>.supabase.co"
export SUPABASE_SERVICE_ROLE_KEY="<your-service-role-key>"
# Opsional: ganti nama bucket
export BUCKET_NAME=materials

# Jalankan skrip
node scripts/create_supabase_bucket.js
```

- Dapatkan `service_role` key di Supabase Dashboard → Settings → API → `Service Role` (jangan commit key ini ke repo).
- Skrip akan memeriksa apakah bucket sudah ada, lalu membuatnya jika belum.

---

## Verifikasi
- Setelah bucket dibuat, upload file kecil via Dashboard atau jalankan fitur Upload di aplikasi.
- Di Supabase Dashboard → Storage → buckets → `materials` Anda akan melihat file yang diunggah.
- Pastikan objek bisa diakses lewat URL publik.

---

## Catatan Keamanan
- `service_role` key memberi hak penuh ke project — hanya gunakan di server yang dipercaya.
- Jangan menaruh `service_role` key di file `.env` yang dikomit atau pada client-side.

---

Jika Anda mau, saya bisa:
- Menjalankan skrip sekarang (minta Anda set env vars di terminal), atau
- Membuat PR kecil agar aplikasi menampilkan instruksi lebih jelas pada error message.
