# Planner Tugas Kuliah

Tugas Rutin 7 — Pemrograman Mobile

## Identitas

- **Nama:** Zevan Irfandi Surbakti
- **NIM:** 4241250021
- **Kelas:** PSIK24C

## Deskripsi

Planner Tugas Kuliah adalah aplikasi Flutter untuk mencatat tugas, mengatur tenggat, menandai tugas yang selesai, dan melihat ringkasan progres. Aplikasi ini dijalankan dan ditampilkan melalui Chrome, tanpa perangkat atau emulator Android.

## Fitur

- Melihat daftar tugas beserta kategori dan tenggat.
- Menambahkan tugas dengan validasi nama, pilihan kategori, dan tanggal tenggat.
- Memfilter tugas berdasarkan status: semua, belum selesai, atau selesai.
- Menandai tugas selesai dan menghapus tugas.
- Melihat statistik tugas, progres keseluruhan, dan jumlah tugas per kategori.
- Navigasi antara halaman daftar, tambah tugas, dan statistik.

## Tangkapan Layar

Belum ada file tangkapan layar di proyek ini. Setelah mengambil screenshot setiap halaman dari Chrome, simpan sebagai:
<img width="1910" height="901" alt="image" src="https://github.com/user-attachments/assets/cdb74d7b-2478-47e5-ad50-88da9e1673d7" />
<img width="1913" height="908" alt="image" src="https://github.com/user-attachments/assets/97b78dba-a468-4f0d-9902-1331971b9a1f" />
<img width="1912" height="897" alt="image" src="https://github.com/user-attachments/assets/4b035dc8-1ca2-4aaf-b882-8ba462ccb334" />


## Pengelolaan State

| State | Jenis | Lokasi | Alasan |
|---|---|---|---|
| Daftar tugas, status selesai, dan penghapusan | Bersama (app state) | `TaskStore` (`ChangeNotifier`), disediakan melalui Provider | Data digunakan oleh halaman daftar dan statistik. |
| Filter semua/belum selesai/selesai | Lokal (ephemeral) | `_TaskListPageState` (`setState`) | Filter hanya digunakan di halaman daftar. |
| Isi form, kategori, dan tanggal terpilih | Lokal (ephemeral) | `_AddTaskPageState` | Nilai hanya digunakan saat menambahkan tugas. |

`TaskStore` memberi tahu widget yang mendengarkan ketika data berubah. Halaman daftar dan statistik menggunakan `context.watch` untuk membangun ulang UI berdasarkan state; callback aksi menggunakan `context.read` untuk memanggil operasi tanpa berlangganan perubahan.

Controller nama tugas dibuat di `initState()` dan dibuang di `dispose()`. Pemilihan tanggal menggunakan `showDatePicker`, lalu memeriksa `mounted` sebelum memperbarui state. Navigasi halaman dikelola dengan `go_router`.

## Menjalankan Aplikasi di Chrome

Pastikan Flutter dan Google Chrome tersedia, lalu jalankan dari folder proyek:

```powershell
flutter pub get
flutter run -d chrome
```

## Pengujian

Jalankan unit test dengan:

```powershell
flutter test
```

Hasil pengujian terakhir: **3 test lulus**.

## Pernyataan Penggunaan AI

Proyek ini dikerjakan dengan bantuan AI (Copilot SDK di VS Code) untuk memahami materi dan membantu implementasi. Aplikasi dijalankan di Chrome, dan unit test dijalankan menggunakan `flutter test`.
