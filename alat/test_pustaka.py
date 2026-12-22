"""Jalankan python -m unittest discover -s alat tanpa akses jaringan."""
import unittest
from unittest.mock import patch
import pustaka


class UjiPustaka(unittest.TestCase):
    def setUp(self):
        self.cross = {"DOI": "10.1234/ABC", "title": ["<i>Data</i> &amp; waktu"],
                      "issued": {"date-parts": [[2025]]}}
        self.open = {"doi": "https://doi.org/10.1234/abc", "title": "Data & waktu",
                     "publication_year": 2025}

    def respons(self, url):
        if url.startswith(pustaka.CROSS):
            return {"message": {"items": [self.cross]}}
        return {"results": [self.open]}

    def test_gabung(self):
        with patch.object(pustaka, "ambil", self.respons):
            hasil = pustaka.cari("antrean")["hasil"]
        self.assertEqual(len(hasil), 1)
        self.assertEqual(len(hasil[0]["rekaman"]), 2)
        self.assertEqual(hasil[0]["status"], "DOI, judul, tahun cocok")
        self.assertEqual(hasil[0]["isi"], "belum ditelaah")

    def test_tahun_berbeda(self):
        self.open["publication_year"] = 2024
        with patch.object(pustaka, "ambil", self.respons):
            self.assertIn("perbedaan", pustaka.cari("antrean")["hasil"][0]["status"])

    def test_tanpa_doi(self):
        del self.open["doi"], self.cross["DOI"]
        with patch.object(pustaka, "ambil", self.respons):
            hasil = pustaka.cari("antrean")["hasil"]
        self.assertEqual(len(hasil), 2)
        self.assertTrue(all(x["status"] == "tanpa DOI" for x in hasil))

    def test_satu_indeks_gagal(self):
        def akses(url):
            if url.startswith(pustaka.OPEN):
                raise TimeoutError("tidak merespons")
            return self.respons(url)
        with patch.object(pustaka, "ambil", akses):
            log = pustaka.cari("antrean")
        self.assertIn("OpenAlex", log["galat"])
        self.assertEqual(log["hasil"][0]["status"], "belum terkonfirmasi")

    def test_batas(self):
        with self.assertRaises(ValueError):
            pustaka.cari("antrean", 11)
        with self.assertRaises(ValueError):
            pustaka.cari(" ")
