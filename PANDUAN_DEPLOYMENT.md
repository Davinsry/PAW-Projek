# Panduan Deployment ke VPS (Bahasa Indonesia)

Dokumen ini menjelaskan langkah-langkah yang telah disiapkan untuk men-publish website Anda ke VPS.

## 1. Apa yang Telah Saya Siapkan?
Saya telah membuat beberapa file otomatisasi agar Anda tidak perlu copy-paste file satu per satu:

1.  **`deploy.ps1`**: Script utama (untuk dijalankan di Windows Anda). Script ini akan:
    *   Membangun (build) aplikasi React Frontend.
    *   Mengompres (zip) frontend dan backend.
    *   Mengirim file ke VPS.
    *   Memerintahkan VPS untuk menginstall aplikasi secara otomatis.
2.  **`setup_vps.sh`**: Script untuk VPS. Ini akan menginstall program dasar seperti Node.js, Nginx, dan PM2 di server React/Node Anda.
3.  **`install_app.sh`**: Script untuk VPS. Ini akan mengekstrak file zip dan menjalankan server backend.
4.  **`nginx.conf`**: Contoh konfigurasi untuk Nginx agar website bisa dibuka oleh publik.

## 2. Cara Melakukan Deployment (Otomatis)
Cukup jalankan satu perintah ini di **PowerShell** (Terminal di VS Code):

```powershell
.\deploy.ps1
```

> **Catatan Penting:**
> *   Anda mungkin akan diminta memasukkan **password VPS** beberapa kali (saat kirim file dan saat login).
> *   Tunggu sampai proses selesai.

## 3. Apa yang Dilakukan Script Tersebut?
Saat Anda menjalankan perintah di atas, inilah yang terjadi di belakang layar:
1.  **Build Frontend**: Mengubah kode React menjadi HTML/JS siap pakai (folder `build`).
2.  **Upload File**: File `frontend.zip`, `backend.zip`, dan script dikirim ke folder `/home/davin/app` di VPS.
3.  **Fix Line Endings**: Script otomatis memperbaiki format text (karena Windows dan Linux beda format baris) agar tidak error.
4.  **Install & Start**:
    *   Di VPS, backend di-unzip dan `npm install` dijalankan.
    *   Backend dijalankan menggunakan **PM2** (agar tetap hidup walau terminal ditutup).

## 4. Langkah Terakhir: Setting Domain/Web Server (Manual)
Setelah script selesai, aplikasi sudah jalan di port 3001 (Backend). Agar bisa diakses user tanpa ketik port, kita perlu setting **Nginx**.

1.  **Login ke VPS Manual**:
    ```bash
    ssh davin@43.157.207.164
    ```
2.  **Edit Config Nginx**:
    Copy kode dari file `nginx.conf` yang ada di laptop Anda. Lalu di VPS ketik:
    ```bash
    sudo nano /etc/nginx/sites-available/default
    ```
    *   Hapus semua isinya, lalu **Paste** kode dari `nginx.conf`.
    *   Simpan (Tekan `Ctrl+O`, `Enter`, lalu `Ctrl+X`).
3.  **Restart Nginx**:
    ```bash
    sudo service nginx restart
    ```

## 5. Cek Website
Buka browser dan akses IP VPS Anda: `http://43.157.207.164`

---

## Troubleshooting (Jika Gagal)
Jika cara otomatis gagal, Anda bisa lakukan manual:
1.  Zip folder `build` di frontend.
2.  Zip folder backend (jangan ikutkan node_modules).
3.  Upload manual pake WinSCP atau FileZilla ke `/home/davin/app`.
4.  Remote SSH, unzip, dan jalankan `npm install` serta `node server.js`.
