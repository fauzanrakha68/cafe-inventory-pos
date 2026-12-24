# Test Summary Report: Cafe Inventory POS

**Penguji:** Fauzan Rakha Pandya
**Tanggal:** 24 Desember 2026
**Environment:** Windows, lokal (frontend :3000, backend :4000), data demo

## Ruang lingkup
Login, penjualan kasir, dan stock opname.
Tools: Robot Framework + SeleniumLibrary, Postman, Jira.

## Hasil tes otomatis (UI)
| Skenario | Hasil |
|---|---|
| Admin bisa login | Lolos |
| Password salah ditolak | Lolos |
| Kasir menjual satu menu | Lolos |

## Temuan
| ID | Temuan | Jenis | Prioritas |
|---|---|---|---|
| CPQ-1 | Opname mengembalikan stok yang sudah terjual | Bug | High |
| CPQ-2 | Pengiriman ulang penjualan tidak bisa dibedakan dari pesanan baru | Risiko | Medium |
| CPQ-3 | Login tidak membatasi percobaan password salah | Bug | High |

## Belum diuji
Performance, penjualan serentak, pembuangan bahan, purchase order,
laporan, hak akses antar peran, dan jaringan terputus sungguhan.
Tes integrasi backend bawaan proyek tidak termasuk dalam pengujian ini.

## Rekomendasi
Belum layak dipakai di produksi sebelum CPQ-1 dan CPQ-3 diperbaiki
dan diuji ulang. CPQ-2 sebaiknya ditangani sebelum dipakai di jaringan
yang tidak stabil.

## Performance (k6)
POST /sales, 5 pengguna virtual, 50 penjualan, lokal.

| Metrik | Hasil |
|---|---|
| Request berhasil (201) | 50/50 |
| p95 response time | 105 ms (target < 500 ms) |
| Konsistensi stok | Cocok: kopi -900 g, cup -50 |

Catatan: beban ringan dan singkat, tidak mewakili kapasitas produksi.