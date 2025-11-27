# Backend Node.js untuk App Mobile

Backend ini menyediakan fitur:
- User Authentication (Register, Login, Logout)
- Pengiriman dan penyimpanan data sensor (suhu, kelembapan)
- Menampilkan data sensor terbaru
- Status kenyamanan dan rekomendasi
- Prediksi suhu dan kelembapan
- Dashboard data sensor dan notifikasi

## Cara Menjalankan
1. Install dependencies:
   ```bash
   npm install
   ```
2. Jalankan MongoDB di lokal (default: mongodb://localhost:27017/app_mobile)
3. Jalankan server:
   ```bash
   npm run dev
   ```

## Endpoint Utama
- POST `/users/register` — Registrasi
- POST `/users/login` — Login
- POST `/users/logout` — Logout
- POST `/api/sensor-data` — Kirim data sensor
- GET `/api/latest-sensor-data` — Data sensor terbaru
- GET `/api/comfort-status` — Status kenyamanan
- GET `/api/forecast` — Prediksi
- GET `/dashboard` — Dashboard
- GET `/` — Halaman utama
