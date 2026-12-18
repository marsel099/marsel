# LOGIKA SMART KONTRAK LANJUTAN (Struct, Mapping, Events, dan Error Handling (Require/Revert))

### A. Tujuan Praktikum
1. Mahasiswa mampu memahami dan menerapkan Event pada Solidity untuk mencatat riwayat transaksi secara efisien.
2. Mahasiswa mampu menggunakan Require untuk membangun sistem kontrol akses (Access Control) yang aman.
3. Mahasiswa mampu mengimplementasikan logika pemindahan hak milik (Transfer Ownership) atas suatu aset digital.
4. Mahasiswa mulai merancang dan menulis kode Smart Contract (Versi 1) sesuai dengan studi kasus proyek kelompok masing-masing.


### B. Persiapan Lingkungan Kerja (Remix IDE)
1. Buka kembali browser dan akses https://remix.ethereum.org/
2. Buka file SupplyChainKopi.sol yang telah dikerjakan pada minggu sebelumnya, atau buat file baru bernama SupplyChainLanjutan.sol.

### C. Langkah Kerja Praktikum
Hari ini kita akan meng- upgrade sistem Rantai Pasok Kopi kita. Kita akan menambahkan fitur agar Petani bisa mengirimkan (mentransfer kepemilikan) kopi tersebut ke Distributor, dan mencatat setiap perubahannya ke dalam Log Event.

#### Tahap 1: Mendefinisikan Events (Notifikasi Sistem)
Data yang ditaruh di blockchain membutuhkan biaya (Gas Fee). Untuk menghemat biaya, kita tidak menyimpan seluruh riwayat perubahan di dalam Variabel, melainkan memancarkannya sebagai Event. Nantinya, Event ini akan dibaca oleh Frontend (Streamlit/Web3) sebagai notifikasi real-time.

<img width="1463" height="717" alt="image" src="https://github.com/user-attachments/assets/bc03c732-2a43-46e2-83d9-0e2fe47ea806" />

#### Tahap 2: Memicu (Emit) Event pada Fungsi
Sekarang kita ubah fungsi daftarPanenBaru dan updateStatus yang sudah ada agar memancarkan (emit) pengumuman setiap kali fungsi tersebut sukses dijalankan.

<img width="1440" height="702" alt="image" src="https://github.com/user-attachments/assets/767b4e0f-1e8c-41fb-aa46-b26c1c412f36" />

#### Tahap 3: Membangun Logika Transfer Kepemilikan
Ini adalah jantung dari Smart Contract logistik/rantai pasok. Barang harus bisa berpindah tangan.

<img width="1917" height="931" alt="image" src="https://github.com/user-attachments/assets/b2582d43-4c35-4c5e-a3c7-086f1c1029f4" />



#### Tahap 4: Compile & Pengujian Logs di Remix

1. Buka Remix dan Login
2. Sesuaikan file SuplayChainKopi.sol dengan modul
3. Membuat event untuk status berubah dan kepemilikan berpindah (tahap1)
4. Membuat pemicu / emit untuk event event tersebut pada setiap perubahan status (tahap2)
5. Membuat funcition update status dan transfer kopi (tahap3)

6. Uji coba konsep 
    - Daftar panen baru
    <img width="1342" height="670" alt="image" src="https://github.com/user-attachments/assets/8918a9f9-e20b-48da-b299-4987313387b2" />
    
    - Transfer akun 1 (petani) ke akun 2 (distributor)
    <img width="1341" height="647" alt="image" src="https://github.com/user-attachments/assets/fd466c36-01bd-43ac-acb3-44e69505ee17" />

    - Transfer akun gagal akun 1 (petani) ke akun 2 (distributor)
    <img width="1340" height="647" alt="image" src="https://github.com/user-attachments/assets/d270823e-9b5f-45e0-a46e-d9c76702b173" />

    - Transfer kopi dari akun 2 (distributor) ke akun 1 (petani)
    <img width="1341" height="647" alt="image" src="https://github.com/user-attachments/assets/9b4c133f-139b-4685-ba82-6a09cebbb2af" />


