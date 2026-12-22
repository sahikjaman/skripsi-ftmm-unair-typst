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
- Pencarian daring bergantung pada alat asisten. Tanpa akses, minta daftar kueri dan gunakan portal perpustakaan. Tidak ada server yang dipasang otomatis. Jangan simpan kredensial di proyek.
- Untuk salinan lama, salin folder `.agents/skills` dari template ini ke proyekmu. Jika ada nama skill yang sama, bandingkan isinya sebelum menggabungkan. Tidak perlu menimpa berkas bab atau data mahasiswa.

## Gunakan satu koordinator

Ketik `$ftmm Saya ingin meneliti prediksi banjir. Saya memiliki data curah hujan bulanan. Apa yang harus saya periksa dulu?` Asisten perlu memeriksa ketersediaan catatan kejadian banjir, lokasi, periode dan kapan prediksi dibuat sebelum menyarankan model. Jika proyek dibuka pada aplikasi yang membaca AGENTS.md, pertanyaan biasa juga dapat dipakai. Pemilihan skill bergantung pada dukungan aplikasi.

| Kapan digunakan | Contoh pesan |
| --- | --- |
| [Kelayakan Ide](.agents/skills/research-idea-evaluator/SKILL.md) | `$research-idea-evaluator Bandingkan dua ide berdasarkan data saya.` |
| [Penelusuran Mendalam](.agents/skills/deep-literature-search/SKILL.md) | `$deep-literature-search Telusuri literatur waktu tunggu dari dua indeks dan catat buktinya.` |
| [Rancangan Penelitian](.agents/skills/research-methodology/SKILL.md) | `$research-methodology Uji rancangan Bab III dan potensi bias.` |
| [Celah Penelitian](.agents/skills/research-gap-analysis/SKILL.md) | `$research-gap-analysis Periksa apakah celah Bab II didukung bukti.` |
| [Visualisasi Ilmiah](.agents/skills/scientific-visualization/SKILL.md) | `$scientific-visualization Nilai visual yang tepat untuk hasil Bab IV.` |
| [Integritas Sitasi](.agents/skills/citation-integrity/SKILL.md) | `$citation-integrity Uji apakah setiap kutipan mendukung klaim.` |
| [Latihan Sidang](.agents/skills/thesis-defense/SKILL.md) | `$thesis-defense Mulai latihan sidang satu pertanyaan per giliran.` |

## Pencarian artikel

**Tanpa instalasi tambahan** gunakan Python 3.9+ di folder proyek dan koneksi internet.

```sh
python alat/pustaka.py "Little proof queuing formula" --batas 3
```

Gunakan hanya kata kunci publik. Alat mengirim kueri dan DOI ke Crossref dan OpenAlex. Batas 1?10 berlaku per indeks. Hasil digabung berdasarkan DOI, lalu judul dan tahun diperiksa silang. Satu indeks dapat gagal karena jaringan atau pembatasan layanan. Lihat kolom `galat` dan status setiap rekaman sebelum menarik kesimpulan.

Setiap pemanggilan terminal membuat catatan JSON baru di `bukti-lokal/` yang diabaikan Git. Catatan mencakup waktu, kueri, rekaman dan status metadata. Buka publikasi asli untuk memeriksa penulis, isi dan status koreksi. Salin baris berikut ke catatan lokal untuk setiap artikel yang sudah dibaca.

| DOI atau URL | Halaman atau tabel | Klaim | Bukti pendukung dan batasan | Keputusan |
| --- | --- | --- | --- | --- |
| ? | ? | ? | ? | Terima, tolak atau periksa lagi |

### Pilihan untuk Codex dengan MCP

MCP memungkinkan asisten memanggil alat pencarian. Langkah ini opsional. Dengan Python 3.11, uv dan Codex CLI di folder proyek, jalankan perintah PowerShell berikut untuk mendaftarkan alat pada akun lokal. Gunakan hanya pada salinan kode tepercaya. Pendaftaran berlaku lintas proyek pada klien tersebut.

```powershell
$server = (Resolve-Path ./alat/server.py).Path
codex mcp add ftmm-pustaka -- uv run --no-project --python 3.11 --with mcp==2.4.0 python $server
```

Mulai sesi baru dan minta asisten memanggil `cari_pustaka` dengan kata kunci publik. Mode MCP mengembalikan hasil ke percakapan tanpa membuat berkas. Untuk menyimpan bukti otomatis gunakan cara terminal. Untuk melepas pendaftaran jalankan `codex mcp remove ftmm-pustaka`. Jika aplikasi tidak mendukung MCP, semua skill tetap bisa dibaca manual.
