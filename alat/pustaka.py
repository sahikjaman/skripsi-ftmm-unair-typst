"""Penelusuran metadata publik. Hanya kueri dan DOI dikirim ke layanan luar."""
import argparse
import html
import json
import re
from concurrent.futures import ThreadPoolExecutor
from datetime import datetime, timezone
from pathlib import Path
from urllib.parse import quote, urlencode
from urllib.request import Request, urlopen

CROSS = "https://api.crossref.org/works"
OPEN = "https://api.openalex.org/works"


def ambil(url):
    req = Request(url, headers={"User-Agent": "FTMM-Pustaka/2.0 (academic metadata)"})
    with urlopen(req, timeout=12) as r:
        return json.load(r)


def normal(teks):
    return re.sub(r"[\W_]+", "", teks.casefold())


def entri(x, sumber):
    if sumber == "Crossref":
        judul = (x.get("title") or [""])[0]
        tahun = x.get("issued", {}).get("date-parts", [[None]])[0][0]
        doi = x.get("DOI")
        url = x.get("URL")
    else:
        judul, tahun = x.get("title"), x.get("publication_year")
        doi, url = x.get("doi"), x.get("id")
    doi = re.sub(r"^https?://(dx\.)?doi\.org/", "", (doi or "").strip().lower())
    judul = " ".join(html.unescape(re.sub(r"</?[a-zA-Z][^>]*>", "", judul or "")).split())
    return dict(judul=judul, tahun=tahun, doi=doi, url=url, sumber=sumber)


def cari(kueri, batas=5):
    if not kueri.strip() or not 1 <= batas <= 10:
        raise ValueError("Isi kueri dan pilih 1–10 hasil per indeks.")
    log = {"waktu": datetime.now(timezone.utc).isoformat(), "kueri": kueri,
           "batas_per_indeks": batas, "galat": {}, "hasil": []}
    urls = {"Crossref": CROSS + "?" + urlencode({"query.bibliographic": kueri, "rows": batas}),
            "OpenAlex": OPEN + "?" + urlencode({"search": kueri, "per-page": batas})}
    kelompok = {}
    with ThreadPoolExecutor(max_workers=2) as pool:
        jobs = {k: pool.submit(ambil, url) for k, url in urls.items()}
        for k, job in jobs.items():
            try:
                data = job.result()
                items = data["message"]["items"] if k == "Crossref" else data["results"]
                for item in items:
                    e = entri(item, k)
                    # Tanpa DOI, pertahankan masing-masing versi untuk telaah.
                    kelompok.setdefault(e["doi"] or len(kelompok), []).append(e)
            except (OSError, ValueError, KeyError, TypeError, IndexError) as exc:
                log["galat"][k] = str(exc)

    def verifikasi(grup):
        a = grup[0]
        hasil = {"rekaman": grup, "status": "tanpa DOI", "isi": "belum ditelaah"}
        if not re.fullmatch(r"10\.\d{4,9}/\S+", a["doi"]):
            if a["doi"]:
                hasil["status"] = "format DOI meragukan"
            return hasil
        if len({x["sumber"] for x in grup}) == 1:
            doi = quote(a["doi"], safe="/")
            try:
                if a["sumber"] == "OpenAlex":
                    grup.append(entri(ambil(CROSS + "/" + doi)["message"], "Crossref"))
                else:
                    grup.append(entri(ambil(OPEN + "/https://doi.org/" + doi), "OpenAlex"))
            except (OSError, ValueError, KeyError, TypeError, IndexError) as exc:
                hasil.update(status="belum terkonfirmasi", galat=str(exc))
                return hasil
        cocok = normal(a["judul"]) and a["tahun"] and all(
            x["doi"] == a["doi"] and normal(x["judul"]) == normal(a["judul"])
            and x["tahun"] == a["tahun"] for x in grup)
        hasil["status"] = "DOI, judul, tahun cocok" if cocok else "periksa perbedaan metadata"
        return hasil

    with ThreadPoolExecutor(max_workers=2) as pool:
        log["hasil"] = list(pool.map(verifikasi, kelompok.values()))
    return log


if __name__ == "__main__":
    p = argparse.ArgumentParser()
    p.add_argument("kueri")
    p.add_argument("--batas", type=int, choices=range(1, 11), default=3)
    args = p.parse_args()
    log = cari(args.kueri, args.batas)
    folder = Path("bukti-lokal")
    folder.mkdir(exist_ok=True)
    path = folder / (datetime.now().strftime("%Y%m%d-%H%M%S-%f") + ".json")
    with path.open("x", encoding="utf-8") as f:
        json.dump(log, f, ensure_ascii=False, indent=2)
    for k, err in log["galat"].items():
        print(k, err)
    for item in log["hasil"]:
        print(item["status"], "-", item["rekaman"][0]["judul"])
    print("Catatan lokal", path)
    raise SystemExit(0 if log["hasil"] else 1)
