# LAPORAN PRAKTIKUM
PEMBUATAN APLIKASI CURRICULUM VITAE (CV) DIGITAL BERBASIS STREAMLIT
Disusun Oleh:

Nama: Marsel
NIM: 2530801105
Program Studi: Informatika
Instansi: UIN Syekh Nurjati Cirebon

## BAB I: PENDAHULUAN
## 1.1 Latar Belakang
Di era digitalisasi saat ini, penyajian profil profesional dan riwayat hidup (Curriculum Vitae) perlu dibuat lebih interaktif, mudah diakses, dan menarik. Penggunaan CV static berbasis dokumen cetak atau PDF seringkali kurang fleksibel dalam menampilkan pembaruan data secara langsung (real-time).

Dengan memanfaatkan bahasa pemrograman Python dan kerangka kerja (framework) Streamlit, pembuat aplikasi dapat merancang antarmuka berbasis web secara cepat tanpa harus menguasai teknologi front-end yang kompleks. Aplikasi CV Digital ini dibuat untuk memudahkan mahasiswa dalam mengelola, mengedit, dan membagikan informasi profil diri, pengalaman organisasi, keahlian teknis, serta kontak secara dinamis.

## 1.2 Tujuan
Mengimplementasikan komponen-komponen dasar Streamlit untuk membangun aplikasi web interaktif.
Menampilkan profil diri, pengalaman organisasi, serta indikator keahlian teknis secara visual.
Menyediakan fitur manipulasi data secara langsung melalui kontrol sidebar (input text, slider, file uploader, dan checkbox).
Menyediakan fitur pengunduhan ringkasan CV dalam format teks.
BAB II: STRUKTUR DAN PENJELASAN KODE
Aplikasi dibuat menggunakan file Python tunggal yang mengimpor pustaka streamlit. Berikut adalah penjelasan dari komponen-komponen utama pada kode:

### 2.1 Konfigurasi Halaman & Sidebar
st.set_page_config(): Mengatur judul tab peramban menjadi "CV Digital Mahasiswa" dan menggunakan ikon topi toga (🎓).
st.sidebar: Digunakan sebagai tempat panel kontrol input pengguna, sehingga tampilan utama tidak tertutup oleh formulir pengisian data.

### 2.2 Komponen Input Data
Input Teks (st.sidebar.text_input): Mengambil input singkat seperti Nama Lengkap dan NIM.
Pilihan Jurusan (st.sidebar.selectbox): Menyediakan pilihan menu drop-down untuk menentukan program studi.
Area Teks Multi-baris (st.sidebar.text_area): Digunakan untuk mengisi deskripsi biografi singkat serta riwayat pengalaman organisasi.
Unggah Foto (st.sidebar.file_uploader): Memungkinkan pengguna mengunggah berkas foto profil berformat JPG, JPEG, atau PNG.

### 2.3 Tata Letak dan Logika Tampilan
Layout Kolom (st.columns): Membagi area atas menjadi 2 kolom (rasio 2:1) untuk memisahkan teks profil di sebelah kiri dan foto profil di sebelah kanan.
Kondisional Sertifikasi/Magang (st.sidebar.checkbox): Menampilkan blok informasi tambahan secara dinamis jika pengguna mencentang opsi pengalaman magang/sertifikasi.
Slider Kemahiran (st.sidebar.slider) & Progress Bar (st.progress): Menghubungkan nilai persentase keahlian teknis (Python, Web Dev, Database) dari slider ke tampilan visual berupa garis progres.

### 2.4 Fitur Kontak & Ekspor Data
Expander (st.expander): Menyembunyikan dan menampilkan detail kontak (Email & GitHub) agar antarmuka tetap bersih.
Tombol Unduh (st.download_button): Menghasilkan berkas .txt yang berisi rangkuman data CV untuk diunduh langsung oleh pengguna.
# 1. CV Marsel
![alt text](image.png)
