# metadata

## sources.tsv
Sumber data: nama, URL, lisensi, tanggal unduh, dan folder tujuan.

## checksums.sha256
Checksum SHA-256 data mentah. Cek dengan `sha256sum -c metadata/checksums.sha256`.

## data/raw/sentiment_analysis.csv

| Kolom | Arti |
|---|---|
| Year | Tahun tweet |
| Month | Bulan tweet |
| Day | Tanggal tweet |
| Time of Tweet | Waktu tweet (mis. morning, noon, night) |
| text | Isi teks |
| sentiment | Label sentimen |
| Platform | Platform asal (mis. Twitter, Facebook) |

Catatan: sebagian nilai Platform diawali spasi. Data mentah dibiarkan apa adanya.
