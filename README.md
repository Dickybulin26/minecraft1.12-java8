# 🎮 Panduan Pemula: Menjalankan Minecraft 1.12.2 (MCP 940)

Selamat datang di lingkungan pengembangan Minecraft! Dokumen ini dirancang untuk membantu Anda menjalankan Minecraft dari source code dengan cepat dan mudah.

---

## 🛠️ Prasyarat (Wajib)

Sebelum memulai, pastikan komputer Anda sudah terinstall komponen berikut:

1.  **Java Development Kit (JDK) 8 (1.8)**: 
    *   Minecraft 1.12.2 **hanya** berjalan dengan Java 8.
    *   Pastikan `JAVA_HOME` sudah diarahkan ke folder instalasi JDK 8 Anda.
    *   Cek dengan perintah: `java -version` di Command Prompt. Harus muncul `1.8.x`.
2.  **Python 2.7 (Opsional)**: 
    *   MCP biasanya sudah menyertakan runtime Python sendiri di folder `runtime/bin/python`, jadi Anda mungkin tidak perlu menginstalnya secara terpisah.

---

## 🚀 Cara Menjalankan Minecraft (Langkah Cepat)

Ikuti urutan ini jika Anda baru pertama kali mengunduh project ini:

### 1. Kompilasi Source Code
Buka folder project dan cari file bernama `recompile.bat`. 
*   **Double-click `recompile.bat`**.
*   Tunggu hingga proses selesai. Ini akan mengubah kode di folder `src` menjadi file yang bisa dijalankan di folder `bin`.
*   *Catatan: Jika ada error "Java not found", pastikan JDK 8 sudah terinstall dengan benar.*

### 2. Menjalankan Game (Client)
Setelah kompilasi selesai tanpa error:
*   **Double-click `startclient.bat`**.
*   Minecraft 1.12.2 akan terbuka dalam mode pengembangan.

### 3. Menjalankan Server (Opsional)
Jika Anda ingin mencoba fitur multiplayer:
*   **Double-click `startserver.bat`**.
*   Server akan berjalan di Command Prompt. Anda bisa bergabung dari Client menggunakan IP `localhost`.

---

## 💻 Pengembangan dengan IntelliJ IDEA

Jika Anda ingin mengubah kode (modding/hacking), gunakan IntelliJ IDEA:

1.  Buka IntelliJ IDEA.
2.  Pilih **File -> Open** dan arahkan ke folder project ini.
3.  Tunggu IDEA memuat project.
4.  Jika diminta memilih JDK, pilih **JDK 1.8**.
5.  **Konfigurasi VM Options**:
    Jika muncul error `lwjgl` saat menjalankan dari IDEA, tambahkan ini di **Run/Debug Configurations -> VM Options**:
    ```text
    -Djava.library.path=jars/versions/1.12.2/1.12.2-natives
    ```
6.  Gunakan folder `eclipse` sebagai workspace jika Anda lebih suka Eclipse.

---

## ❓ Masalah yang Sering Muncul (Troubleshooting)

| Masalah | Solusi |
| :--- | :--- |
| **"Java is not recognized..."** | Pastikan Java 8 terinstall dan path `bin` Java ada di Environment Variables Windows. |
| **Error `lwjgl64` di IDEA** | Ikuti langkah **VM Options** di bagian Pengembangan di atas. |
| **Game Crash saat Start** | Cek folder `logs/` untuk melihat detail error. Pastikan folder `jars` sudah lengkap (biasanya sudah disertakan). |
| **Tidak ada suara/musik** | Ini normal di lingkungan MCP karena aset suara seringkali harus diunduh manual ke folder `jars/assets`. |

---

## 📂 Struktur Folder Penting

*   `src/`: Tempat semua kode sumber Minecraft berada. Edit kode di sini!
*   `jars/`: Berisi file asli Minecraft dan asetnya.
*   `recompile.bat`: Digunakan setelah Anda mengubah kode di `src`.
*   `startclient.bat`: Digunakan untuk mencoba hasil perubahan Anda.

---

# Credits

> [!NOTE]
>
> MCP 940 Original: [MrIvan2015](https://github.com/MrIvan2015/MCP940)
> Project this repo based on: [WangTingZheng](https://github.com/WangTingZheng/mcp940)

> [!NOTE]
>
> MCP 940: [mcp940.zip](http://www.modcoderpack.com/)
> Optifine SRC Version [1.12 HD U A4]: [optifinesource.co.uk](https://optifinesource.co.uk/downloads/1-12.html)
> vecmath-1.5.2.jar: [mvnrepository](https://mvnrepository.com/artifact/javax.vecmath/vecmath/1.5.2)
> eventapi.zip: [bitbucket.org](https://bitbucket.org/DarkMagician6/eventapi/downloads/)

---
> [!TIP]
> **Tips Modding:** Mulailah dengan mencari file `EntityPlayer.java` atau `GuiIngame.java` untuk melihat bagaimana Minecraft bekerja!

Selamat berkreasi! 🚀

---

# Licence

> [!NOTE]
>
> This project is FREE TO USE & MODIFY


## Disclaimer

> [!IMPORTANT]
> This project is for educational purposes only. It is not affiliated with Mojang or Microsoft. The original game code belongs to Mojang and is subject to their terms of service.
