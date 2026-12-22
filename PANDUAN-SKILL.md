# Panduan pendamping skripsi FTMM

**Mulai dengan satu masalah.** Pilih salah satu contoh di bawah. Berikan hanya bagian naskah yang dibutuhkan. Hilangkan identitas responden, tanda tangan dan informasi rahasia. Gunakan salinan privat untuk naskah sendiri.

## Latihan 5 menit dengan data bawaan

1. Buka folder proyek di Codex. Ketik `$paper-review-skill Periksa rata-rata di Bab V menggunakan lampiran.typ. Jangan ubah berkas.`
2. Bandingkan jawaban dengan perhitungan sendiri. Waktu pagi 3 dan 5 menit menghasilkan rata-rata 4 menit. Waktu siang 5 dan 7 menit menghasilkan 6 menit. Rata-rata seluruh pengguna adalah (3 + 5 + 5 + 7) / 4 = 5 menit. Data ini simulasi. Empat pengamatan belum menjelaskan penyebab selisih.
3. Coba `$ftmm-pustaka Audit Bab II secara lokal. Gunakan tahun acuan 2026.` Contoh asli hanya mengutip Little (1961). Hasilnya 0 dari 1 sumber terbit pada 2022–2026. Pertahankan rujukan dasar yang relevan dan cari penelitian terbaru untuk pembanding.
4. Coba `$academic-writing-skill Bandingkan isi kedua abstrak di pendahulu.typ.` Keduanya masih berisi petunjuk. Asisten perlu menunjukkan unsur yang belum tersedia tanpa mengarang hasil.

## Pilih sesuai tahap

| Tahap | Petunjuk yang bisa dibaca langsung | Hasil yang perlu kamu periksa |
| --- | --- | --- |
| Ide dan bimbingan | [ftmm-skripsi](.agents/skills/ftmm-skripsi/SKILL.md) | Apakah setiap pertanyaan punya data dan metode yang layak? |
| Bab II | [ftmm-pustaka](.agents/skills/ftmm-pustaka/SKILL.md) | Apakah isi artikel mendukung klaim? DOI hanya membantu mengenali artikel. |
| Revisi bahasa | [academic-writing-skill](.agents/skills/academic-writing-skill/SKILL.md) | Apakah angka, makna, satuan dan tingkat kepastian tetap sama? |
| Telaah artikel atau skripsi | [paper-review-skill](.agents/skills/paper-review-skill/SKILL.md) | Adakah lokasi bukti dan cara menguji setiap temuan? |
| Sebelum cetak | [ftmm-typst](.agents/skills/ftmm-typst/SKILL.md) | Bagian PDF mana yang benar-benar diperiksa? |

Untuk menelaah satu artikel, sebutkan nama berkas dan pertanyaan riset. Contoh pesan yang bisa dipakai ialah `$paper-review-skill Baca artikel.pdf. Apakah cara mengukur waktu tunggu cocok untuk Bab III? Cantumkan halaman dan batas penerapannya.` Sediakan berkas yang boleh diakses terlebih dahulu.

## Pemeriksaan tanpa AI

Buka terminal di folder yang berisi `main.typ`. Dengan Python 3.9 atau lebih baru, jalankan perintah berikut. Di Windows, ganti `python` dengan `py` bila perlu.

```sh
python .agents/skills/ftmm-typst/scripts/cek.py
```

Skrip hanya membaca berkas lokal. Tidak perlu paket tambahan, jaringan, atau kunci API. Pada template asli, 13 catatan memang diharapkan. Mulai dari `data.typ`, lalu cari teks contoh di lokasi yang disebutkan. Angka setelah nama berkas menunjukkan baris.

Kode keluar 1 berarti ada catatan atau direktori kerja keliru. Kode 0 berarti pemeriksaan sederhana tidak menemukan masalah. Skrip mengikuti nama berkas bawaan dan mengenali pola seperti `@little1961` atau `<waktu>`. Label dinamis, berkas tambahan dan sintaks kompleks perlu diperiksa sendiri. Kompilasi dan tinjau PDF sesuai [README](README.md#mulai-menulis).

## Batas penggunaan

- Ketentuan orisinalitas FTMM 2025 memuat klausul tentang bantuan AI. Konfirmasikan batas penggunaan kepada prodi sebelum memakai asisten. Jika bantuan AI tidak diizinkan, gunakan daftar periksa manual. Jangan menyalin jawaban sebagai karya sendiri atau menandatangani pernyataan yang tidak sesuai fakta.
- Pencarian daring bergantung pada alat asisten. Tanpa akses, minta daftar kueri dan gunakan portal perpustakaan. Jika sudah tersedia, paper-search-mcp dapat membantu pencarian. Tidak ada server yang dipasang otomatis. Jangan simpan kredensial di proyek.
- Untuk salinan lama, salin folder `.agents/skills` dari template ini ke proyekmu. Jika ada nama skill yang sama, bandingkan isinya sebelum menggabungkan. Tidak perlu menimpa berkas bab atau data mahasiswa.

## Asal pendekatan

Petunjuk ditulis khusus untuk struktur template FTMM 2025. Rujukan berikut membantu menentukan cakupan. Aturan kampus lain tidak dijadikan persyaratan FTMM.

- [ITS-Typst/skills](https://github.com/ITS-Typst/skills) untuk pembagian tugas struktur bab, bahasa dan sitasi.
- [nothinx/naskah-id](https://github.com/nothinx/naskah-id) untuk penyuntingan bahasa Indonesia yang menjaga maksud penulis.
- [HKUSTDial/Supervisor-Skills](https://github.com/HKUSTDial/Supervisor-Skills) untuk evaluasi ide, metode dan telaah sebelum pengumpulan.
- [matkumatmat/very-deep-search](https://github.com/matkumatmat/very-deep-search) untuk pemisahan pencarian kandidat dan verifikasi bukti.
- [openags/paper-search-mcp](https://github.com/openags/paper-search-mcp) sebagai pilihan alat pencarian lintas sumber.

Dua nama `academic-writing-skill` dan `paper-review-skill` merujuk pada adaptasi lokal di proyek ini. Kelima skill dapat dibaca secara mandiri tanpa mengunduh repositori rujukan.
