# Kuis Pertemuan 4 - IK2411037

Repository ini berisi beberapa tugas MySQL yang mencakup penggunaan stored procedure, conditional statements (IF-ELSE, CASE), dan query dasar.

## Daftar Isi

- [Tugas 1: Status Stok Produk](#tugas-1-status-stok-produk)
- [Tugas 2: Tabel Produk dengan Status Stok](#tugas-2-tabel-produk-dengan-status-stok)
- [Tugas 3: Perhitungan Diskon Belanja](#tugas-3-perhitungan-diskon-belanja)
- [Kuiz: Predikat dan Status Kelulusan](#kuiz-predikat-dan-status-kelulusan)

---

## Tugas 1: Status Stok Produk

### Deskripsi
Stored procedure untuk menentukan status stok produk berdasarkan jumlah stok.

### Logika
| Stok | Status |
|------|--------|
| 0 | Habis |
| 1 - 5 | Hampir Habis |
| 6 - 20 | Tersedia |
| 21 - 30 | Stok Aman |

### Cara Penggunaan
```sql
CALL nama_prosedur(p_stok);
```

---

## Tugas 2: Tabel Produk dengan Status Stok

### Deskripsi
Membuat tabel `produk` dan menampilkan data dengan status stok menggunakan CASE statement.

### Struktur Tabel
```sql
CREATE TABLE produk (
    id_produk INT AUTO_INCREMENT PRIMARY KEY,
    nama_produk VARCHAR(100),
    stok INT
);
```

### Data Contoh
| Nama Produk | Stok |
|-------------|------|
| Laptop | 10 |
| Mouse | 3 |
| Keyboard | 0 |
| Monitor | 25 |
| Printer | 4 |
| HP | 17 |

### Query Status Stok
Menggunakan CASE untuk menentukan status:
- **Habis**: stok = 0
- **Hampir Habis**: stok 1-5
- **Tersedia**: stok 6-20
- **Stok Aman**: stok > 20

---

## Tugas 3: Perhitungan Diskon Belanja

### Deskripsi
Stored procedure untuk menghitung diskon berdasarkan total belanja.

### Logika Diskon
| Total Belanja | Diskon |
|---------------|--------|
| ≥ Rp 1.000.000 | 15% |
| ≥ Rp 500.000 | 10% |
| ≥ Rp 250.000 | 5% |
| < Rp 250.000 | 0% |

### Cara Penggunaan
```sql
CALL nama_prosedur(p_total_belanja);
```

### Output
- Total Belanja
- Persen Diskon
- Jumlah Diskon
- Total Bayar

---

## Kuiz: Predikat dan Status Kelulusan

### Deskripsi
Stored procedure untuk menentukan predikat nilai dan status kelulusan mahasiswa.

### Logika Predikat
| Nilai | Predikat |
|-------|----------|
| ≥ 90 | Sangat Memuaskan |
| ≥ 80 | Memuaskan |
| ≥ 70 | Baik |
| ≥ 60 | Cukup |
| ≥ 50 | Kurang |
| < 50 | Mengecewakan |

### Logika Status Kelulusan
| Kondisi | Status |
|---------|--------|
| Nilai ≥ 70 | Lulus |
| Nilai < 70 | Tidak Lulus |

### Cara Penggunaan
```sql
CALL nama_prosedur(p_nilai);
```

---

## Teknologi

- **Database**: MySQL
- **Fitur**: Stored Procedure, IF-ELSE, CASE Statement

---

## Author

- **NIM**: IK2411037
- **Pertemuan**: 4