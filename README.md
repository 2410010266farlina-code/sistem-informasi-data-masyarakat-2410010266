# Sistem Informasi Data Masyarakat

Aplikasi Sistem Informasi Data Masyarakat merupakan aplikasi desktop berbasis Java yang dikembangkan menggunakan NetBeans IDE dan MariaDB sebagai sistem basis data.

Aplikasi ini dibuat untuk membantu proses pengelolaan dan administrasi data masyarakat agar lebih mudah, terstruktur, dan efisien.

## Fitur Aplikasi

- Pengelolaan data warga
- Pengelolaan data keluarga
- Pengelolaan data mutasi warga
- Pengelolaan data surat
- Sistem login pengguna
- Penyimpanan data menggunakan MariaDB

## Teknologi yang Digunakan

- Java
- NetBeans IDE
- MariaDB
- XAMPP
- JDBC (MariaDB Connector/J)

## Database

Nama database:

`masyarakat_2410010266final`

Database terdiri dari beberapa tabel utama, antara lain:

- `keluarga`
- `warga`
- `mutasi_warga`

## Persyaratan Sistem

- Java Development Kit (JDK)
- NetBeans IDE
- XAMPP
- MariaDB Connector/J

## Cara Menjalankan Aplikasi

1. Clone repository ini ke komputer:

   ```bash
   git clone https://github.com/USERNAME/sistem-informasi-data-masyarakat.git
   ```

2. Jalankan XAMPP.
3. Aktifkan MySQL/MariaDB.
4. Buka phpMyAdmin.
5. Buat database dengan nama `masyarakat_2410010266final`.
6. Import file database SQL yang tersedia.
7. Buka project menggunakan NetBeans IDE.
8. Pastikan library MariaDB Connector/J sudah ditambahkan.
9. Sesuaikan konfigurasi koneksi database jika diperlukan.
10. Jalankan aplikasi melalui NetBeans.

## Konfigurasi Database

Contoh konfigurasi koneksi JDBC:

```java
String url = "jdbc:mariadb://localhost:3306/masyarakat_2410010266final";
String user = "root";
String pass = "";
```

Driver:

```java
org.mariadb.jdbc.Driver
```

Sesuaikan username dan password dengan konfigurasi MariaDB di komputer masing-masing.

## Pengembang

Project ini dikembangkan sebagai aplikasi pengelolaan data masyarakat berbasis Java.

## Lisensi

Project ini dibuat untuk keperluan pembelajaran dan pengembangan aplikasi.
