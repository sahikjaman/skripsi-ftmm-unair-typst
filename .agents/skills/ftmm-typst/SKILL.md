---
name: ftmm-typst
description: Periksa template Typst FTMM UNAIR, kesalahan kompilasi, sampul, margin, penomoran, daftar otomatis dan kesiapan PDF untuk dicetak.
---

# Periksa naskah dan pembatas

Kerjakan dari direktori main.typ. Baca README.md, data.typ, awal.typ dan format.typ. Gunakan panduan prodi yang diberikan jika lebih baru dan jelaskan perbedaannya. Hindari mencetak NIM atau identitas lengkap dalam laporan.

1. Bila Python 3.9+ tersedia, jalankan python .agents/skills/ftmm-typst/scripts/cek.py dari akar template. Jika skill terpasang di luar proyek, gunakan jalur skrip di samping SKILL.md ini. Kode keluar 1 berarti ada catatan atau folder keliru. Skrip memeriksa pola sederhana pada nama berkas bawaan. Tinjau manual sintaks dinamis, komentar, perubahan struktur dan rujukan yang tidak dikenali. Jangan hapus data simulasi secara otomatis.
2. Jalankan typst fonts dan pastikan Times New Roman tersedia. Kompilasi main.typ dan pembatas.typ ke dua PDF sementara yang berbeda memakai typst compile. Jangan timpa contoh.pdf. Jika CLI tidak tersedia, gunakan modul Python typst bila ada. Bila keduanya absen, jelaskan batas pemeriksaan statis.
3. Baca pesan kompilator dan periksa PDF yang baru dihasilkan. Periksa A4, tepi atas/kiri 4 cm dan bawah/kanan 3 cm, teks 12 pt, judul sampul 14 pt maksimal 20 kata, logo 5,5 cm, tabel dan keterangan 10 pt. Periksa spasi isi 1,5 dan bagian awal terkait serta pustaka satu spasi secara visual. Cek nama panjang, tabel terpotong dan halaman kosong.
4. Sampul opsional tidak dihitung. Judul dan pengesahan dihitung i–ii tanpa nomor terlihat. Periksa iii pada orisinalitas dan 1 pada Bab I. Cocokkan nomor bab Romawi, subbab Arab, tabel, gambar dan persamaan dengan rujukan serta daftar otomatis. Nomor lampiran berdiri sendiri. Pastikan pembatas dicetak terpisah.
5. Laporkan lulus, perlu perbaikan atau belum diperiksa per bagian, dengan bukti lokasi dan langkah perbaikan. Bila diminta memperbaiki, ubah hanya sumber terkait dan ulangi pemeriksaan. Pisahkan pekerjaan cetak fisik dan verifikasi prodi dari hasil kompilasi.

## Uji setelah perubahan

Bila penomoran berubah, bandingkan judul, daftar otomatis dan rujukan untuk objek yang sama. Pada contoh bawaan, cocokkan Persamaan (2.1), Gambar 3.1, Tabel 4.1 dan Lampiran 1. Setelah naskah diisi, turunkan nomor dari urutan objek yang sebenarnya. Periksa pula entri daftar pustaka multibaris, nama pembimbing yang panjang, dan hasil tanpa sampul bila opsi itu dipakai. Jangan menetapkan jumlah halaman contoh sebagai syarat kelulusan.
