# SELISIH: Guyub di tiga bentuk layar

| Bentuk layar | Lebar | Yang terlihat | Sesuai rancangan? | Yang tidak bisa diuji di bentuk ini |
|---|---|---|---|---|
| Chrome sempit | 390 | Daftar satu kolom, detail di halaman baru | Ya | Sentuhan jari, kamera |
| Chrome 700 | 700 | Satu kolom selebar maksimum 600 di tengah, detail di halaman baru | Ya | Sentuhan jari, rotasi layar sungguhan |
| Chrome lebar | 1280 | Dua panel: daftar di kiri, detail kartu terpilih di kanan; "Pindah ke ..." mengubah status di daftar; Selesai mengosongkan panel | Ya | Sentuhan jari, kamera |
| Windows / Android | - | Tidak bisa dijalankan (tulis alasannya, misalnya Visual Studio "Desktop development with C++" belum terpasang) | - | Jari besar, sinyal lemah, baterai, sensor sungguhan (diuji di Pertemuan 13) |

## B2: Mengapa tanda kartu terpilih bertahan sesudah muat ulang?

Karena PapanModel menyimpan kode kartu (String), bukan objek ItemBacklog, sehingga saat muat() mengganti semua objek, kode tetap sama dan item.kode == kodeTerpilih tetap benar untuk kartu baru yang berkode sama.
