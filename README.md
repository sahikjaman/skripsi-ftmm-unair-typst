# Template skripsi FTMM Universitas Airlangga • Typst

Template komunitas untuk skripsi sarjana Fakultas Teknologi Maju dan Multidisiplin, Universitas Airlangga. Acuan penyusunan ialah *Panduan Proposal dan Skripsi FTMM 2025*, bagian 5–6 dan lampiran 10–17. Ini bukan terbitan resmi fakultas. Konfirmasikan edisi dan formulir yang berlaku kepada program studi sebelum mengumpulkan naskah.

[Lihat PDF contoh](contoh.pdf) · [Unduh ZIP](https://github.com/sahikjaman/skripsi-ftmm-unair-typst/archive/refs/heads/main.zip)

## Baru pertama kali memakai template?

Untuk menulis tanpa AI, langsung ikuti [langkah penyiapan](#mulai-menulis). Untuk pendampingan, buka **folder yang berisi `main.typ`** sebagai proyek di Codex. Ada 12 skill khusus dan satu koordinator di [`.agents/skills`](.agents/skills). Skill berisi petunjuk kerja untuk asisten AI. Typst tetap bisa membuat PDF tanpa skill.

Mulai dengan menyalin pesan ini ke percakapan proyek.

> $ftmm Saya baru punya topik tentang waktu tunggu laboratorium dan data jam kedatangan. Data apa yang masih kurang? Beri saya satu tugas untuk hari ini.

Asisten seharusnya menanyakan waktu mulai layanan. Jam kedatangan saja belum cukup untuk menghitung waktu tunggu. Ganti topik dan data contoh sesuai penelitianmu.

| Saya ingin… | Contoh pesan yang bisa disalin |
| --- | --- |
| Menyiapkan bimbingan | `$ftmm-skripsi Petakan rumusan masalah Bab I ke metode Bab III. Buat dua pertanyaan untuk dosen.` |
| Mencari referensi | `$ftmm-pustaka Cari tiga studi waktu tunggu laboratorium. Pisahkan sumber yang baru dibaca abstraknya.` |
| Memeriksa tulisan | `$academic-writing-skill Tandai kalimat ambigu di bab/01.typ. Berikan alasan tanpa mengubah berkas.` |
| Menguji kesimpulan | `$paper-review-skill Cocokkan Bab V dengan tabel Bab IV dan data lampiran. Tunjukkan hitungannya.` |
| Memeriksa format | `$ftmm-typst Periksa main.typ dan pembatas.typ sebelum dicetak. Urutkan masalah dari yang paling penting.` |

Jika skill belum muncul, buka sesi baru di folder proyek dan pastikan folder tersembunyi `.agents` ikut tersalin. Pada asisten lain yang bisa membaca berkas, gunakan pesan seperti “Baca .agents/skills/paper-review-skill/SKILL.md lalu telaah Bab IV saya.” Di editor Typst saja, buka berkas tersebut sebagai daftar periksa. [Panduan lengkap dan contoh hasil](PANDUAN-SKILL.md).

Gunakan bahasa sehari-hari bila belum hafal nama skill. [Koordinator proyek](AGENTS.md) memandu pemilihan langkah. Untuk pencarian artikel, tersedia [alat Python dan server MCP opsional](PANDUAN-SKILL.md#pencarian-artikel).

## Mulai menulis

1. Klik **Use this template** dan buat repositori **privat**, atau unduh dan ekstrak ZIP. Hindari mengunggah NIM, tanda tangan, dan data penelitian ke repositori publik.
2. Gunakan Typst lokal atau unggah isi folder ke proyek di [Typst](https://typst.app/). Pilih `main.typ` sebagai berkas utama. Template diuji dengan Typst 0.15.2 tanpa paket eksternal.
3. Pastikan **Times New Roman** tersedia, termasuk tebal dan miring. Untuk kompilasi lokal, cek dengan `typst fonts`. Jika font tidak tersedia, sediakan font berlisensi yang sesuai. Font pengganti dapat mengubah tata letak.
4. Isi `data.typ`. Batasi judul hingga 20 kata. Periksa gelar, departemen, nama dosen, NIP, tanggal, dan nama untuk sitasi. Gunakan `sampul: false` untuk mulai langsung dari halaman judul.
5. Tambahkan logo resmi yang diizinkan sebagai `logo.png` di direktori utama. Ubah `logo: none` menjadi `logo: "logo.png"`. Untuk tanda air, siapkan gambar kuning keemasan transparan dan atur `watermark: "watermark.png"`. Aset institusi tidak disertakan.
6. Ganti **seluruh** petunjuk dan data simulasi dengan karya sendiri. Periksa kebenaran pernyataan orisinalitas, termasuk klausul bantuan AI, sebelum menandatangani. Tanyakan kepada prodi bila ragu.

Kompilasi dari direktori utama dengan Typst CLI.

```sh
typst compile main.typ skripsi.pdf
typst compile pembatas.typ pembatas.pdf
```

Gunakan `typst watch main.typ skripsi.pdf` untuk melihat perubahan selama menulis. Berkas `contoh.pdf` hanya pratinjau statis.

## Berkas yang perlu diedit

| Berkas | Isi |
| --- | --- |
| `data.typ` | Identitas, judul dua bahasa, program studi, dosen dan aset |
| `pendahulu.typ` | Pernyataan, ketentuan penggunaan, kata pengantar, abstrak dan abstract |
| `bab/01.typ` sampai `bab/05.typ` | Pendahuluan, tinjauan pustaka, metode, hasil dan pembahasan, kesimpulan dan saran |
| `pustaka.bib` | Referensi BibTeX dengan gaya APA edisi ke-7 |
| `lampiran.typ` | Tambahkan satu pemanggilan `#lampiran[Judul][Isi]` per lampiran pendek |
| `pembatas.typ` | Tujuh lembar terpisah. Sesuaikan jika nama bab berubah |
| `main.typ`, `awal.typ`, `format.typ` | Urutan dokumen, sampul dan pengesahan, aturan tata letak |

## Menulis dengan Typst

Gunakan satu tanda `=` untuk bab, `==` untuk subbab, dan `===` untuk sub-subbab. Daftar isi memuat tiga tingkat. Gunakan `_istilah asing_` untuk huruf miring dan `+` untuk rincian berhuruf. Untuk rincian berikutnya, atur `#set enum(numbering: "(1)")` dalam lingkup yang sesuai.

```typ
== Pengumpulan Data
Alur pengumpulan data disajikan pada @alur-data.
Setiap tahap diperiksa sebelum data dianalisis.

#figure(
  image("alur.png", width: 80%),
  caption: [Diagram pengumpulan data],
) <alur-data>
```

Tambahkan gambar sendiri sebelum memakai contoh ini. Gambar lokal diabaikan Git secara bawaan. Gunakan label unik untuk setiap objek. Lihat contoh persamaan dan kutipan `@little1961` di Bab II, diagram tanpa aset di Bab III, serta tabel di Bab IV. Hanya referensi yang dikutip akan muncul di daftar pustaka.

## Pemeriksaan sebelum cetak

- Periksa kertas A4, margin atas dan kiri 4 cm, bawah dan kanan 3 cm, teks 12 pt, tabel dan keterangan 10 pt. Jarak baris Typst didekati dengan pengaturan *leading*. Bandingkan dengan contoh prodi saat mengganti font.
- Sampul depan berwarna `#741B47` dengan tulisan putih. Halaman judul dan pengesahan dihitung sebagai i dan ii tanpa nomor tercetak. Bab I dimulai dari 1.
- Batasi kata pengantar satu halaman. Tulis setiap abstrak 150–250 kata tanpa kutipan dan maksimal lima kata kunci. Pastikan 80% pustaka tinjauan berasal dari lima tahun terakhir.
- Tinjau pemenggalan paragraf, nama dosen yang panjang, persamaan, metadata pustaka, dan rujukan silang. Pecah tabel atau lampiran panjang secara manual. Beri tanda “(bersambung)” dan “(sambungan)” pada tabel yang terpotong.
- Cetak satu sisi pada HVS A4 80 gsm. Cetak pembatas di kertas lavender secara terpisah agar nomor halaman tetap. Koordinasikan punggung dan belakang sampul, cetak timbul, tanda air, serta penjilidan dengan percetakan.

## Penggunaan kembali

Kode dan dokumentasi asli tersedia dengan [lisensi MIT](LICENSE). Lisensi ini tidak mencakup logo, teks formulir institusi, atau materi pihak ketiga. Untuk menyarankan perubahan, sertakan bagian dan tahun panduan yang dirujuk tanpa menyertakan data pribadi.
