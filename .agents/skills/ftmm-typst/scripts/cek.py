"""Pemeriksaan awal template FTMM. Hanya membaca berkas lokal."""
import re
import sys
from collections import Counter
from pathlib import Path


def cek(root):
    masalah = []
    def baca(path):
        try:
            return (root / path).read_text(encoding="utf-8-sig")
        except (OSError, UnicodeError):
            masalah.append(f"{path} tidak dapat dibaca sebagai UTF-8")
            return ""

    data = baca("data.typ")
    for field, contoh in {
        "nama": "Nama Lengkap Mahasiswa", "nim": "00000000000",
        "judul": "Evaluasi Waktu Tunggu pada Sistem Antrean Laboratorium",
        "tanggal": "DD Bulan YYYY", "sidang": "DD Bulan YYYY",
    }.items():
        m = re.search(r'(?m)^\s*' + field + r':\s*"([^"]*)"', data)
        if not m or not m[1].strip() or m[1] == contoh:
            masalah.append(f"data.typ — periksa {field}")
        elif field == "judul" and len(m[1].split()) > 20:
            masalah.append("data.typ — judul melebihi 20 kata")
    for key in ("logo", "watermark"):
        if re.search(r"(?m)^\s*" + key + r":\s*none\b", data):
            masalah.append(f"data.typ — {key} belum dipasang untuk cetak")
    if "Nama Pembimbing" in data or "Nama Koordinator" in data:
        masalah.append("data.typ — periksa nama dosen dan NIP")

    bib = baca("pustaka.bib")
    keys = Counter(re.findall(r'(?m)^\s*@\w+\s*[{(]\s*([^,\s]+)\s*,', bib))
    labels = Counter()
    refs = []
    paths = ["main.typ", "awal.typ", "pendahulu.typ", "lampiran.typ"]
    paths += [f"bab/{i:02}.typ" for i in range(1, 6)]
    for path in paths:
        for no, raw in enumerate(baca(path).splitlines(), 1):
            line = re.split(r"(?<!:)//", raw, 1)[0]
            labels.update(re.findall(r"<([\w.:-]+)>", line))
            for ref in re.findall(r"(?<![\w\\])@([\w.:-]+)", line):
                refs.append((path, no, ref.rstrip(".:")))
            if any(s in line for s in ("Tulis abstrak 150", "Write a 150", "data simulasi", "Jelaskan masalah yang ditemukan")):
                masalah.append(f"{path}:{no} — cek kemungkinan teks contoh")
    for key, n in (keys + labels).items():
        if n > 1:
            masalah.append(f"Kunci atau label ganda — {key}")
    for path, no, ref in refs:
        if ref not in labels and ref not in keys:
            masalah.append(f"{path}:{no} — rujukan @{ref} belum ditemukan")
    return masalah


if __name__ == "__main__":
    root = Path.cwd()
    if not (root / "main.typ").is_file():
        sys.exit("Jalankan dari folder yang berisi main.typ.")
    hasil = cek(root)
    for item in hasil:
        print("-", item)
    print(f"{len(hasil)} hal perlu ditinjau. Tetap kompilasi dan periksa PDF.")
    sys.exit(int(bool(hasil)))
