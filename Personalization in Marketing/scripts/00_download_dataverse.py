"""Download the replication packet from Harvard Dataverse (doi:10.7910/DVN/KJRWWM)
into data/raw/dataverse_KJRWWM/, then verify checksums.

Uses the public Dataverse access API, which returns every file as one ZIP.
Original-format files are requested so the .sav files keep their SPSS labels.

If personalization.sav.gz is already in the folder (it is committed to the
repository because the .sav is 76 MB), the script just decompresses it.

Note: this script could not be tested in the original build environment,
where dataverse.harvard.edu was blocked. The files there were downloaded by hand.

Usage: python3 scripts/00_download_dataverse.py
"""
from pathlib import Path
import gzip
import hashlib
import io
import shutil
import sys
import urllib.request
import zipfile

ROOT = Path(__file__).resolve().parents[1]
RAW = ROOT / "data" / "raw" / "dataverse_KJRWWM"
RAW.mkdir(parents=True, exist_ok=True)
DOI = "doi:10.7910/DVN/KJRWWM"
URL = f"https://dataverse.harvard.edu/api/access/dataset/:persistentId/?persistentId={DOI}&format=original"

sav = RAW / "personalization.sav"
gz = RAW / "personalization.sav.gz"

if not sav.exists() and gz.exists():
    with gzip.open(gz, "rb") as fin, open(sav, "wb") as fout:
        shutil.copyfileobj(fin, fout)
    print("Decompressed personalization.sav.gz")

if not sav.exists():
    print("Downloading", URL)
    try:
        with urllib.request.urlopen(URL, timeout=300) as resp:
            data = resp.read()
    except Exception as e:  # network errors, 403, etc.
        sys.exit(f"Download failed ({e}). Download the ZIP by hand from https://doi.org/10.7910/DVN/KJRWWM "
                 f"and unzip it into {RAW}.")
    with zipfile.ZipFile(io.BytesIO(data)) as z:
        for name in z.namelist():
            if name.endswith("/") or name.startswith("MANIFEST"):
                continue
            target = RAW / Path(name).name
            target.write_bytes(z.read(name))
            print("  saved", target.name)

sums = RAW / "SHA256SUMS.txt"
if sums.exists():
    bad = 0
    for line in sums.read_text().splitlines():
        digest, name = line.split(maxsplit=1)
        f = RAW / name.strip()
        if not f.exists():
            print("  missing", name); bad += 1; continue
        if hashlib.sha256(f.read_bytes()).hexdigest() != digest:
            print("  checksum differs:", name, "(a newer Dataverse version?)"); bad += 1
    print("Checksums OK" if not bad else f"{bad} file(s) missing or different")
