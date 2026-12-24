# GALERYFOTO

## Deskripsi Proyek
Galeryfoto adalah aplikasi berbasis Flutter untuk menampilkan dan mengelola koleksi foto.

## Anggota Kelompok

| No | Nama Anggota | Peran |
| 1 | [A'RAAF MUHAMMAD FIRDAUS AL-MINDAKY] | Repo dan Integrasi |
| 2 | [FAZA FAUZAN ADIMA] | Data dan Halaman Galeri |
| 3 | [NAYLA SEFTY NURKHASANAH] | Form dan Dokumentasi |

## Setup Supabase

Aplikasi GALERYFOTO menggunakan Supabase sebagai database dan penyimpanan gambar.

### 1. Membuat Project Supabase
1. Buka https://supabase.com/dashboard.
2. Login ke akun Supabase.
3. Klik New Project.
4. Buat project dengan nama GALERYFOTO.
5. Tunggu hingga project selesai dibuat.

### 2. Konfigurasi Database
1. Buka project Supabase.
2. Pilih menu SQL Editor.
3. Klik New Query.
4. Buka file `setup.sql` yang tersedia pada proyek.
5. Salin seluruh isi file SQL.
6. Tempelkan ke SQL Editor.
7. Klik Run untuk menjalankan konfigurasi database.

### 3. Konfigurasi yang Dibuat
File `setup.sql` akan membuat:
- Tabel `photos` untuk menyimpan data foto.
- Row Level Security (RLS) dan kebijakan akses tabel.
- Realtime untuk tabel `photos`.
- Storage Bucket bernama `photos`.
- Kebijakan akses untuk upload, melihat, mengubah, dan menghapus gambar.

### 4. Mengatur Koneksi Supabase
1. Salin file template `env.example.json` menjadi `env.json`:
   ```bash
   cp env.example.json env.json
   ```
2. Buka Project Settings pada Supabase.
3. Pilih API Keys.
4. Salin Project URL (`SUPABASE_URL`) dan API Key (`SUPABASE_ANON_KEY`) yang dibutuhkan aplikasi.
5. Masukkan konfigurasi tersebut ke file `env.json`.

### 5. Menjalankan Aplikasi
Buka Terminal pada folder utama proyek dan jalankan:

```bash
flutter pub get
```

Jalankan aplikasi dengan menyertakan file konfigurasi:

```bash
flutter run --dart-define-from-file=env.json
```

Pastikan file `env.json` sudah tersedia secara lokal dan konfigurasi sesuai dengan kode aplikasi.

**Catatan:** Jangan mengunggah kredensial rahasia ke repository GitHub. File `setup.sql` dapat dibagikan bersama proyek, sedangkan `env.json` yang berisi kredensial harus dijaga kerahasiaannya.
