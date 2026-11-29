# PIKUL Qualitative Workbench v0.2 — Tablet Edition

## Status
Ini adalah prototipe PWA offline-first untuk Xiaomi Pad 8 / Android. Antarmuka bilingual Indonesia–Inggris dan dioptimalkan untuk layar sentuh, dengan orientasi landscape maupun portrait.

## Fitur yang sudah berfungsi
- Beberapa proyek riset tersimpan terpisah di IndexedDB.
- Ubah nama proyek, buka proyek, hapus proyek.
- Impor berkas TXT, CSV, HTML/HTM dan membaca teksnya.
- Impor PDF, DOCX, XLSX/XLS sebagai lampiran dengan placeholder ekstraksi teks.
- Metadata dokumen: aktor, lokasi, periode, jenis sumber.
- Codebook bertingkat (kode induk dan anak).
- Pilih teks pada dokumen, tetapkan kode, tambahkan memo analitis.
- Simpan temuan melalui 10 kerangka analisis yang dapat digunakan ulang.
- Perbandingan frekuensi kode per dokumen.
- Ekspor backup JSON dan matriks coding CSV.
- Service worker untuk cache aplikasi dan penggunaan offline setelah instalasi awal.

## Batasan penting v0.2
**Ekstraksi teks PDF/DOCX/XLSX belum diaktifkan.** Berkas tersebut dicatat sebagai lampiran, tetapi agar dapat dikoding, ekstrak teksnya terlebih dahulu ke TXT atau gunakan paket parser lokal pada pengembangan berikutnya. OCR PDF hasil pemindaian juga belum tersedia. Jangan menganggap file attachment-only sudah terbaca oleh mesin analisis.
- Belum ada ekspor DOCX/XLSX/PDF.
- Belum ada sinkronisasi antarperangkat. Pindahkan data dengan backup JSON.
- Data disimpan dalam browser profile perangkat. Jangan hapus data situs/browser sebelum membuat backup.
- Backup JSON berisi teks hasil ekstraksi dan metadata, bukan file asli biner.
- Prototipe ini bukan instrumen riset tervalidasi; keputusan coding dan interpretasi harus diperiksa analis.

## Cara menggunakan di Xiaomi Pad 8

PWA perlu disajikan melalui HTTPS atau localhost agar service worker dapat bekerja. Cara termudah adalah host folder `app` di server HTTPS tepercaya yang Anda kendalikan. Setelah aplikasi dibuka dan cache awal selesai:
1. Buka alamat aplikasi di Chrome atau browser Android yang mendukung PWA.
2. Pilih menu browser → **Add to Home screen / Install app** (label dapat berbeda).
3. Jalankan dari ikon PIKUL Workbench.
4. Buka sekali saat online agar file aplikasi tersimpan di cache.
5. Setelah itu, uji dengan mematikan koneksi internet.
6. Buat backup JSON secara berkala melalui menu Reports & backup.

Untuk uji lokal di komputer:
1. Pastikan Python 3 terpasang.
2. Dari folder `app`, jalankan `python3 -m http.server 8000`.
3. Buka `http://localhost:8000` di komputer. Untuk akses dari tablet pada jaringan Wi-Fi yang sama, gunakan IP lokal komputer, tetapi service worker umumnya mensyaratkan HTTPS kecuali localhost. Gunakan HTTPS untuk instalasi PWA di tablet.

## Catatan privasi dan keamanan
Aplikasi tidak mengirim data ke server pihak ketiga. Jika di-host agar dapat di-install, server hanya menyajikan file aplikasi statis; data riset tetap berada di penyimpanan browser tablet. Namun, siapa pun yang memiliki akses ke tablet dan profil browser dapat berpotensi mengakses data. Gunakan kunci perangkat, profil pengguna terpisah, dan backup yang disimpan secara aman. Enkripsi backup belum tersedia.

## Struktur
- `index.html` — UI
- `styles.css` — responsive tablet interface
- `app.js` — JavaScript, IndexedDB, import, coding, frameworks, export
- `sw.js` — offline application shell cache
- `manifest.webmanifest` — PWA metadata
