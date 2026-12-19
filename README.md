# UAS Praktikum Pemrograman Web Lanjut 2026: Bug Fixing "Mobilku"

**Mobilku** adalah aplikasi jual beli mobil berbasis Laravel 13 dengan tiga sisi pengguna:
**Guest** (tanpa login), **Buyer** (pembeli), dan **Admin**.

Aplikasi di repo ini **sengaja diberi 5 bug/kekurangan**. Tugas Anda adalah memperbaikinya,
mengunggah hasilnya ke repo GitHub privat Anda, lalu men-deploy aplikasinya ke hosting.

> **Acuan sistem yang benar:** https://proyek-uas-ppwl-kelas-a.vercel.app
> Bandingkan aplikasi di komputer Anda dengan situs acuan tersebut.
>
> | Peran | Email | Password |
> |---|---|---|
> | Admin (demo, hanya bisa melihat) | `demo.admin@mobilku.test` | `demo12345` |
> | Buyer (demo, hanya bisa melihat) | `demo.buyer@mobilku.test` | `demo12345` |
>
> Situs acuan dipakai bersama oleh semua peserta, sehingga akun demo **tidak menyimpan perubahan
> apa pun**. Anda tetap bisa membuka semua halaman dan menekan tombol Simpan untuk melihat pesan
> yang muncul, tetapi datanya tidak berubah. Untuk benar-benar menambah, mengedit, atau menghapus
> data, gunakan aplikasi di komputer Anda sendiri.

---

## Daftar Isi

1. [Aturan](#1-aturan)
2. [Langkah 0: Buat Repo Privat](#2-langkah-0-buat-repo-privat)
3. [Langkah 1: Setup Proyek di Komputer](#3-langkah-1-setup-proyek-di-komputer)
4. [Soal Bug Fixing](#4-soal-bug-fixing)
5. [Langkah 2: Push Hasil Perbaikan](#5-langkah-2-push-hasil-perbaikan)
6. [Langkah 3: Deploy](#6-langkah-3-deploy)
7. [Pengumpulan & Penilaian](#7-pengumpulan--penilaian)
8. [Setelah UAS Selesai](#8-setelah-uas-selesai)

---

## 1. Aturan

- Waktu pengerjaan **2 jam**. Jika di awal ada kendala teknis (internet, instalasi, dan
  sejenisnya), waktu dapat diperpanjang **hingga maksimal 3 jam**.
- Dikerjakan **individu** dan bersifat **tertutup**: dilarang membuka modul, catatan,
  dokumentasi, AI, atau mencari jawaban di internet. Internet hanya untuk GitHub, situs acuan,
  dan hosting.
- Repo **wajib privat**.
- Yang dinilai sebagai kode adalah **isi repo GitHub**. Hosting hanya menjadi bukti deploy.

---

## 2. Langkah 0: Buat Repo Privat

1. Login ke https://github.com, lalu klik **New repository**.
2. Isi:
   - Repository name: `uas-ppwl-2026-KELAS-NOURUT` (contoh: kelas A1 nomor urut 1 → `uas-ppwl-2026-a1-1`)
   - Pilih **Private**
   - **Jangan** centang *Add a README file*, `.gitignore`, atau *license* (repo harus kosong)
3. Klik **Create repository**.
4. Buka **Settings → Collaborators → Add people**, lalu undang akun dosen: **`DinarNp`**.

---

## 3. Langkah 1: Setup Proyek di Komputer

### 3.1 Kebutuhan

| Aplikasi | Versi | Cek dengan |
|---|---|---|
| PHP | **8.3 atau lebih baru** | `php -v` |
| Ekstensi PHP | `gd`, `zip`, `intl`, `pdo_sqlite`, `fileinfo` | `php -m` |
| Composer | 2.x | `composer -V` |
| Git | bebas | `git --version` |

### 3.2 Clone & Jalankan

Buka terminal (Command Prompt / PowerShell / Terminal), lalu jalankan:

```bash
git clone https://github.com/DinarNp/uas_ppwl_a_2026.git uas-ppwl-2026
cd uas-ppwl-2026

# Arahkan ke repo privat Anda (ganti USERNAME, KELAS, NOURUT)
git remote set-url origin https://github.com/USERNAME/uas-ppwl-2026-KELAS-NOURUT.git
git push -u origin main
```

> **Push pertama ini wajib dilakukan sebelum Anda mengubah kode apa pun.** Push ini menjadi
> kondisi awal, sehingga setiap perubahan Anda setelahnya dapat terlihat.

Saat push pertama kali, akan muncul jendela **"Sign in with your browser"**. Login ke GitHub
lalu klik **Authorize**. Anda **tidak perlu** membuat token atau SSH key.

Selanjutnya, siapkan dan jalankan proyek Laravel ini di komputer Anda hingga halaman
katalog tampil di browser.

---

## 4. Soal Bug Fixing

Untuk setiap soal:
1. **Reproduksi** dulu masalahnya dengan mengikuti langkah yang diberikan.
2. Bandingkan dengan **situs acuan**.
3. Perbaiki kodenya, lalu uji lagi.

---

### Soal 1: Pesanan Tidak Bisa Dikirim (Upload File)

**Materi:** Form & upload file (Bab 10–11)

**Langkah reproduksi:**
1. Login sebagai **buyer**.
2. Buka salah satu mobil berstatus *Tersedia*, isi No. HP, pilih file KTP (pdf/jpg/png), lalu klik **Kirim Pesanan**.

**Gejala:** Muncul pesan *"File KTP wajib diisi"*, padahal file sudah dipilih.

**Tugas:** Perbaiki agar pesanan beserta file KTP berhasil terkirim dan tampil di menu **Pesanan Saya**.

---

### Soal 2: Halaman Admin Error & Data Pembeli Bocor (Routing, Middleware, Auth)

**Materi:** Routing, nama route (alias), middleware, authentication & role-based access (Bab 2, 7, 8, 9)

**Bagian A: Langkah reproduksi**
1. Login sebagai **admin**.

**Gejala A:** Setelah login, muncul error *Route [admin.dashboard] not defined*, dan halaman
admin tidak dapat dibuka. Login sebagai buyer atau membuka situs sebagai guest tidak bermasalah.

**Bagian B: Langkah reproduksi** (setelah Bagian A diperbaiki)
1. **Logout**, atau buka jendela *incognito*.
2. Buka alamat `http://localhost:8000/admin/orders/export`.

**Gejala B:** File Excel berisi **data seluruh pembeli** (nama, email, No. HP) bisa diunduh
**tanpa login**. Hal yang sama terjadi saat login sebagai buyer.

**Tugas:**
1. Perbaiki agar seluruh halaman admin dapat dibuka oleh admin.
2. Pastikan fitur export **hanya** bisa diakses admin. Uji dengan **tiga kondisi** berikut
   dan pastikan hasilnya sesuai:

| Kondisi | Hasil yang benar |
|---|---|
| Guest (belum login) | Diarahkan ke halaman **Login** |
| Login sebagai buyer | Diarahkan ke **beranda** dengan pesan *"Halaman tersebut khusus admin."* |
| Login sebagai admin | File Excel **terunduh** |

---

### Soal 3: Card Total Nilai Mobil di Dashboard (Fitur Baru)

**Materi:** Eloquent (agregat), format data, Blade (Bab 4–6)

**Kondisi saat ini:** Dashboard admin hanya memiliki 4 card statistik.

**Tugas:** Tambahkan card ke-5 di **Dashboard Admin** dengan ketentuan:
- Judul card: **Total Nilai Mobil Tersedia**
- Nilainya adalah **jumlah harga semua mobil yang berstatus `tersedia`**, bukan seluruh mobil
- Ditampilkan dalam format **Rupiah**, contoh: `Rp 3.363.000.000`
- Tampilan card mengikuti gaya card lain di dashboard (lihat situs acuan)

> Dengan data dari seeder, nilai yang benar adalah **Rp 3.363.000.000**. Ubah status salah satu
> mobil menjadi *Terjual*, lalu pastikan nilai di card ikut berkurang.

---

### Soal 4: Katalog Hanya Menampilkan Sebagian Mobil (Pagination & Grid)

**Materi:** Pagination (Bab 6), Grid Bootstrap

**Langkah reproduksi:** Buka halaman **Katalog** (beranda) sebagai guest.

**Gejala:**
- Seeder membuat **12 mobil**, tetapi hanya sebagian yang tampil dan tidak ada tombol untuk pindah halaman.
- Setiap baris berisi 4 kartu sehingga baris terakhir tidak penuh.

**Tugas:** Ubah tampilan katalog agar sesuai situs acuan:
- **3 kartu per baris** (pada layar laptop/desktop)
- **6 mobil per halaman** (2 baris × 3 kartu)
- Navigasi halaman (pagination) tampil di bawah katalog dan **filter pencarian tetap terbawa**
  saat pindah halaman

---

### Soal 5: Tidak Ada Pesan Setelah Menambah/Mengedit Merek (Flash Message)

**Materi:** Flash message & session (Bab 6)

**Langkah reproduksi:**
1. Login sebagai **admin**, buka **Admin → Merek**.
2. Tambahkan merek baru, lalu edit merek tersebut.

**Gejala:** Data tersimpan, tetapi **tidak muncul pesan apa pun**. Bandingkan dengan menu
**Data Mobil**: setelah menambah atau mengedit mobil, muncul pesan hijau *"berhasil"*.

**Tugas:**
1. Tampilkan pesan **"Merek berhasil ditambahkan."** setelah menambah merek.
2. Tampilkan pesan **"Merek berhasil diperbarui."** setelah mengedit merek.

---

### Soal Bonus (opsional, +5 poin)

Tambahkan filter **Bahan Bakar** (Bensin/Diesel/Hybrid/Listrik) di halaman Katalog, di samping
filter Transmisi. Filter harus bekerja bersama pencarian dan pagination.

---

## 5. Langkah 2: Push Hasil Perbaikan

Setelah selesai memperbaiki, push ke repo privat Anda:

```bash
git add .
git commit -m "jawaban uas"
git push
```

Anda boleh push lebih dari sekali. Yang dinilai adalah kondisi terakhir di repo GitHub.

---

## 6. Langkah 3: Deploy

Pilih **salah satu** hosting. Yang direkomendasikan: **Hostinger** atau **Vercel**.

### Opsi A: Hostinger

**A1. Masukkan kode ke Hostinger (pilih salah satu)**

- **Upload manual (ZIP).** Di komputer, zip folder proyek **tanpa** folder/file berikut:
  `vendor`, `.git`, `.env`, `database/database.sqlite`, `storage/logs`, `public/storage`.
  Di **hPanel → File Manager**, upload ZIP ke folder `domains/NAMA-DOMAIN/laravel`, lalu **Extract**.
- **Git dari hPanel.** Buka **hPanel → Advanced → Git**, hubungkan repo GitHub Anda, lalu
  arahkan ke folder `domains/NAMA-DOMAIN/laravel`.

**A2. Setup Laravel** di **hPanel → Advanced → SSH Access / Terminal**:

```bash
cd ~/domains/NAMA-DOMAIN/laravel
composer install --no-dev --optimize-autoloader
cp .env.example .env
php artisan key:generate
nano .env        # isi bagian di bawah, simpan: Ctrl+O, Enter, Ctrl+X
```

Isi `.env` (data database dari **hPanel → Databases → MySQL**):

```
APP_ENV=production
APP_DEBUG=false
APP_URL=https://NAMA-DOMAIN

DB_CONNECTION=mysql
DB_HOST=localhost
DB_PORT=3306
DB_DATABASE=u123456_mobilku
DB_USERNAME=u123456_mobilku
DB_PASSWORD=password-database-anda
```

Lanjutkan:

```bash
php artisan migrate --seed --force
php artisan storage:link
php artisan config:cache

# Arahkan domain ke folder public Laravel
cd ~/domains/NAMA-DOMAIN
mv public_html public_html_lama
ln -s laravel/public public_html
```

> **Tidak bisa membuka Terminal?** Upload ZIP **beserta** folder `vendor` (±22 MB), buat `.env`
> lewat File Manager, lalu impor `database/mobilku.sql` lewat **phpMyAdmin**.

### Opsi B: Vercel (gratis)

Repo ini sudah berisi `Dockerfile`, `Caddyfile`, dan `vercel.json` (lihat BAB XIV).

1. Login ke https://vercel.com menggunakan akun GitHub.
2. Klik **Add New → Project**, lalu **Import** repo `uas-ppwl-2026-KELAS-NOURUT`.
3. Buka tab **Storage → Create Database → Neon (Postgres)**, pilih region **Singapore**,
   lalu hubungkan ke project.
4. Buka **Settings → Environment Variables**, lalu tambahkan:

| Name | Value |
|---|---|
| `APP_KEY` | hasil `php artisan key:generate --show` di komputer Anda |
| `APP_URL` | `https://NAMA-PROJECT.vercel.app` |
| `APP_ENV` | `production` |
| `APP_DEBUG` | `false` |
| `APP_LOCALE` | `id` |
| `DB_CONNECTION` | `pgsql` |
| `SESSION_DRIVER` | `database` |
| `CACHE_STORE` | `database` |
| `QUEUE_CONNECTION` | `sync` |
| `MAIL_MAILER` | `log` |

5. Klik **Deploy**, tunggu hingga selesai (±3–5 menit).
6. Jalankan migrasi dari komputer Anda ke database Neon. Salin nilai `DATABASE_URL_UNPOOLED`
   dari **Storage → Neon → .env.local**, lalu jalankan di **PowerShell**:

```powershell
$env:DB_CONNECTION="pgsql"
$env:DB_URL="postgresql://...salin-di-sini..."
php artisan migrate --seed --force
```

> Langkah 6 membutuhkan ekstensi PHP `pdo_pgsql` di komputer Anda.
> Pada Vercel, foto yang diunggah setelah deploy **tidak permanen**. Ini wajar dan tidak mengurangi nilai.

### Hosting lain (InfinityFree, dan sebagainya)

Boleh, tetapi **risiko ditanggung sendiri**. Hosting gratis tanpa SSH/Terminal membutuhkan langkah
tambahan: upload folder `vendor`, impor `database/mobilku.sql` lewat phpMyAdmin, dan memindahkan
isi folder `public`.

### Checklist setelah deploy

- [ ] Halaman katalog tampil beserta gambar mobil
- [ ] Login admin & buyer berhasil
- [ ] Kelima perbaikan Anda terlihat di hasil deploy

---

## 7. Pengumpulan & Penilaian

Isi lembar pengumpulan berikut (tautan yang sama juga tersedia di LMS):
https://docs.google.com/spreadsheets/d/1A5ZLZ-ySp79uxGU0HeQe8Yn5rOlwbfutKRQQg39zQAA/edit?gid=0#gid=0

Data yang diisi:
1. Link repo GitHub privat Anda (pastikan dosen sudah di-invite)
2. URL hasil deploy

| Komponen | Bobot |
|---|---|
| Soal 1: Upload file pesanan | 10 |
| Soal 2: Routing, middleware & auth | 20 |
| Soal 3: Card total nilai mobil | 20 |
| Soal 4: Pagination & grid | 20 |
| Soal 5: Flash message | 10 |
| Deploy berjalan & menampilkan hasil perbaikan | 20 |
| **Total** | **100** |
| Soal bonus | +5 |

---

## 8. Setelah UAS Selesai

Jika memakai komputer lab, **hapus login GitHub Anda** agar tidak dipakai orang lain:

- **Windows:** buka **Credential Manager → Windows Credentials**, lalu hapus entri `git:https://github.com`.
- **macOS:** buka **Keychain Access**, cari `github.com`, lalu hapus.
- Logout juga dari GitHub, Vercel, dan Hostinger di browser.

Selamat mengerjakan.
