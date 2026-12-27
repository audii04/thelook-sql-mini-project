# Analisis SQL TheLook E-commerce

Project SQL dasar untuk mengeksplorasi produk, pelanggan, dan penjualan TheLook, sebuah toko pakaian online fiktif. Project ini dibuat sebagai mini project Data Analytics Bootcamp.

## Tujuan Project

Membantu tim bisnis memahami:

- produk yang dijual
- pelanggan yang melakukan pemesanan
- kategori produk yang paling berkontribusi terhadap penjualan

## Dataset

Dataset publik di Google BigQuery: `bigquery-public-data.thelook_ecommerce`

| Tabel | Digunakan untuk |
|---|---|
| `products` | Nama produk, kategori, department, merek, dan harga retail |
| `users` | Nama pelanggan |
| `orders` | ID, status, dan tanggal pesanan |
| `order_items` | Harga jual setiap item |

## Pertanyaan Bisnis

| No. | Pertanyaan | Materi SQL |
|---|---|---|
| 1 | Seperti apa karakteristik produk yang dijual? | `SELECT`, `FROM`, `LIMIT` |
| 2 | Produk apa saja yang termasuk premium (harga retail di atas 100)? | `WHERE`, `ORDER BY`, `DESC` |
| 3 | Kategori apa yang memiliki jumlah produk terbanyak? | `COUNT`, `GROUP BY`, `ORDER BY` |
| 4 | Siapa pelanggan yang melakukan pemesanan, dan apa status pesanannya? | `INNER JOIN`, `ON`, alias tabel |
| 5 | Kategori apa yang memiliki total penjualan terbesar? | `JOIN`, `SUM`, `GROUP BY`, `ORDER BY` |

Semua query tersedia di [`thelook_analysis.sql`](thelook_analysis.sql).

## Insight

Insight berikut berdasarkan hasil pertanyaan nomor 3 dan 5.

*Data per 27 Desember 2026. Dataset diperbarui secara berkala, sehingga angka penjualan dapat berubah. Total penjualan mencakup semua item pesanan, termasuk yang dibatalkan dan dikembalikan.*

### Pertanyaan 3: Kategori apa yang memiliki jumlah produk terbanyak?

| Peringkat | Kategori | Jumlah produk |
|---|---|---|
| 1 | Intimates | 2.363 |
| 2 | Jeans | 1.999 |
| 3 | Tops & Tees | 1.868 |
| 4 | Fashion Hoodies & Sweatshirts | 1.866 |
| 5 | Swim | 1.798 |

- **Temuan:** Intimates memiliki produk terbanyak, yaitu 2.363 produk, sekitar 18% lebih banyak daripada Jeans di posisi kedua. Peringkat 3 sampai 8 jumlahnya berdekatan, antara 1.737 dan 1.868 produk.
- **Artinya:** Hanya Intimates yang terlihat menonjol. Jumlah produk di kategori lain dalam 8 besar cukup merata.
- **Rekomendasi:** Tim Product perlu memeriksa apakah penjualan Intimates sebanding dengan banyaknya produk yang ditawarkan.

### Pertanyaan 5: Kategori apa yang memiliki total penjualan terbesar?

| Peringkat | Kategori | Total penjualan |
|---|---|---|
| 1 | Outerwear & Coats | 1.331.488 |
| 2 | Jeans | 1.239.410 |
| 3 | Sweaters | 843.031 |
| 4 | Swim | 649.921 |
| 5 | Fashion Hoodies & Sweatshirts | 649.095 |

- **Temuan:** Outerwear & Coats memiliki total penjualan terbesar, sekitar 1,33 juta, disusul Jeans sekitar 1,24 juta. Sweaters di posisi ketiga tertinggal cukup jauh, sekitar 843 ribu.
- **Artinya:** Masalah stok pada salah satu dari dua kategori teratas akan paling berdampak pada penjualan.
- **Rekomendasi:** Prioritaskan stok dan promosi untuk Outerwear & Coats dan Jeans.

### Hubungan pertanyaan 3 dan 5: Produk terbanyak belum tentu penjualannya terbesar

- **Temuan:** Intimates memiliki produk terbanyak, tetapi tidak masuk 7 besar penjualan. Sebaliknya, Outerwear & Coats tidak masuk 9 besar jumlah produk, tetapi penjualannya terbesar. Jeans berada di posisi kedua pada keduanya.
- **Artinya:** Banyaknya produk tidak menjamin penjualan yang tinggi. Harga yang lebih mahal kemungkinan menjadi alasan tingginya penjualan Outerwear & Coats, tetapi hal ini perlu dianalisis lebih lanjut.
- **Rekomendasi:** Tinjau produk Intimates yang kurang laku sebelum menambah produk baru, dan uji penambahan variasi produk Outerwear & Coats.
