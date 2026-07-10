CREATE DATABASE peminjaman_alat;

USE peminjaman_alat;


CREATE TABLE users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nama VARCHAR(100),
    email VARCHAR(100) UNIQUE,
    password VARCHAR(255)
);


CREATE TABLE alat (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nama_alat VARCHAR(100),
    kode_alat VARCHAR(50),
    jumlah INT,
    kondisi VARCHAR(50)
);


CREATE TABLE peminjaman (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT,
    alat_id INT,
    jumlah_pinjam INT,
    tanggal_pinjam DATE,
    status VARCHAR(50),

    FOREIGN KEY(user_id) REFERENCES users(id),
    FOREIGN KEY(alat_id) REFERENCES alat(id)
);