CREATE DATABASE QLHEHE;
USE QuanLyNhanVien;

CREATE TABLE chucvu (
    macv CHAR(10) PRIMARY KEY,
    tencv NVARCHAR(50),
    hsphucap FLOAT
);

CREATE TABLE nhanvien (
    manv CHAR(10) PRIMARY KEY,
    holot NVARCHAR(50),
    tennv NVARCHAR(50),
    phai NVARCHAR(5),
    ngaysinh DATE,
    macv CHAR(10),
    FOREIGN KEY (macv) REFERENCES chucvu(macv)
);

CREATE TABLE quatrinhluong (
    manv CHAR(10),
    ngaybd DATE,
    hsluong FLOAT,
    ghichu NVARCHAR(100),
    PRIMARY KEY (manv, ngaybd),
    FOREIGN KEY (manv) REFERENCES nhanvien(manv)
);
