Tugas 1
DELIMITER //
BEGIN
    DECLARE v_status VARCHAR(50);
    
    IF p_stok = 0 THEN
        SET v_status = 'Habis';
    ELSEIF p_stok >= 1 AND p_stok <= 5 THEN
        SET v_status = 'Hampir Habis';
    ELSEIF p_stok >= 6 AND p_stok <= 20 THEN
        SET v_status = 'Tersedia';
    ELSEIF p_stok >= 21 AND p_stok <= 30 THEN
        SET v_status = 'Stok Aman';
    END IF;
    
    SELECT p_stok AS Stok, v_status AS Status;
END
DELIMITER ;

Tugas 2
-- Membuat tabel
CREATE TABLE produk (
id_produk INT AUTO_INCREMENT PRIMARY KEY,    nama_produk VARCHAR(100), stok INT);
-- Mengisi data contoh
INSERT INTO produk (nama_produk, stok) VALUES ('Laptop', 10), ('Mouse', 3), ('Keyboard', 0), ('Monitor', 25), ('Printer', 4),(‘HP’,17),;
-- Query menampilkan status
SELECT nama_produk, stok,
CASE 
WHEN stok = 0 THEN 'Habis'
WHEN stok BETWEEN 1 AND 5 THEN
'Hampir Habis'
WHEN stok BETWEEN 6 AND 20 THEN 'Tersedia'
ELSE 'Stok Aman'
END AS status_stok
FROM produk;

Tugas 3
DELIMITER //
BEGIN
    DECLARE v_persen_diskon INT;
    DECLARE v_jumlah_diskon DECIMAL(12,2);
    DECLARE v_total_bayar DECIMAL(12,2);

    IF p_total_belanja >= 1000000 THEN SET v_persen_diskon = 15;
    ELSEIF p_total_belanja >= 500000 THEN SET v_persen_diskon = 10;
    ELSEIF p_total_belanja >= 250000 THEN SET v_persen_diskon = 5;
    ELSE SET v_persen_diskon = 0;
    END IF;

    SET v_jumlah_diskon = p_total_belanja * (v_persen_diskon / 100);
    SET v_total_bayar = p_total_belanja - v_jumlah_diskon;

    SELECT p_total_belanja AS Total_Belanja, 
           v_persen_diskon AS Persen_Diskon, 
           v_jumlah_diskon AS Jumlah_Diskon, 
           v_total_bayar AS Total_Bayar;
END
DELIMITER ;

Kuiz
DELIMITER //
BEGIN
    DECLARE v_predikat VARCHAR(50);
    DECLARE v_status VARCHAR(20);

    -- Menentukan Predikat
    CASE 
        WHEN p_nilai >= 90 THEN SET v_predikat = 'Sangat Memuaskan';
        WHEN p_nilai >= 80 THEN SET v_predikat = 'Memuaskan';
        WHEN p_nilai >= 70 THEN SET v_predikat = 'Baik';
        WHEN p_nilai >= 60 THEN SET v_predikat = 'Cukup';
        WHEN p_nilai >= 50 THEN SET v_predikat = 'Kurang';
        ELSE SET v_predikat = 'Mengecewakan';
    END CASE;

    -- Menentukan Status Kelulusan
    IF p_nilai >= 70 THEN
        SET v_status = 'Lulus';
    ELSE
        SET v_status = 'Tidak Lulus';
    END IF;

    SELECT p_nilai AS Nilai, v_predikat AS Predikat, v_status AS Status;
END
DELIMITER ;
