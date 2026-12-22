---
name: deep-literature-search
description: Penelusuran literatur bertahap lintas indeks, pelacakan sitasi, deduplikasi dan verifikasi bukti untuk tinjauan pustaka.
---

# Penelusuran Mendalam

1. Tulis pertanyaan, rentang waktu, syarat inklusi dan eksklusi, serta dua kueri dengan sinonim alternatif. Pisahkan kata kunci topik dari nama, isi draf dan data rahasia. Baca bagian pencarian dalam PANDUAN-SKILL.md.

2. Jalankan python alat/pustaka.py "kata kunci publik" --batas 3 untuk tiap kueri atau gunakan cari_pustaka melalui MCP. Jika pengguna meminta kerja multiagen dan alat tersedia, bagi pencarian menurut kueri lalu minta pemeriksa independen mencocokkan rekaman dengan penerbit. Kirim hanya kata kunci publik. Jika tidak, lakukan tahap yang sama berurutan dan laporkan mode sebenarnya.

3. Gabungkan berdasarkan DOI normal. Untuk judul mirip tanpa DOI, cocokkan penulis, tahun dan versi secara manual. Telusuri daftar pustaka artikel terkuat dan artikel yang mengutipnya. Catat berapa hasil ditemukan, digabung, ditolak beserta alasan dan diterima. Hentikan sesuai batas yang diminta atau dua putaran tanpa studi relevan baru. Jangan menyatakan pencarian menyeluruh jika indeks gagal.

4. Periksa penulis, tahun, judul, status koreksi, lalu baca metode dan hasil di sumber primer. Gunakan bukti-lokal/ untuk matriks berisi kueri, tanggal, DOI atau URL, bagian atau halaman, klaim, bukti berlawanan dan status akses. Pisahkan kecocokan metadata dari dukungan isi. Tanpa jaringan siapkan protokol saja.
