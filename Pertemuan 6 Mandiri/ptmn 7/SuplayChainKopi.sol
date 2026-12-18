// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract SupplyChainKopi {

    // 1. Enum: Mendefinisikan pilihan status yang kaku (tidak bisa diisi sembarang teks)
    enum StatusKopi { Panen, Diproses, Dikirim, Diterima }

    // 2. Struct: Membuat tipe data bentukan (seperti Object/Dictionary di Python)
    struct Kopi {
        uint256 id;
        string namaPetani;
        uint256 beratKg;
        StatusKopi status;
        address pemilikSaatIni; // Menyimpan alamat dompet (wallet) pemilik
    }

    // 3. State Variables: Data yang akan disimpan permanen di dalam Blockchain
    uint256 public totalKopi = 0;

    // Mapping: Berfungsi seperti kamus (Dictionary) untuk mencari Kopi berdasarkan ID
    mapping(uint256 => Kopi) public daftarKopi;

    //MATERI PERTEMUAN 7 TAHAP 1
    event StatusBerubah(uint256 idKopi, StatusKopi statusBaru, address pelaku);
    event KepemilikanBerpindah(uint256 idKopi, address pemilikLama, address pemilikBaru);


    // 4. Fungsi Tambah Data
    function daftarPanenBaru(string memory _namaPetani, uint256 _beratKg) public {
        // Increment ID Kopi
        totalKopi += 1;

        // Memasukkan data ke dalam mapping
        daftarKopi[totalKopi] = Kopi({
            id: totalKopi,
            namaPetani: _namaPetani,
            beratKg: _beratKg,
            status: StatusKopi.Panen,
            pemilikSaatIni: msg.sender // msg.sender adalah wallet orang yang mengeklik fungsi ini
        });

        // TAMBAHAN MATERI PERTEMUAN 7 TAHAP 2
       // Memicu pengumuman bahwa ada kopi baru berstatus Panen
        emit StatusBerubah(totalKopi, StatusKopi.Panen, msg.sender);
    }
    

    // 5. Fungsi Update Status
    function updateStatus(uint256 _id, StatusKopi _statusBaru) public {
        // Validasi 1: Pastikan ID kopi valid (ada di dalam sistem)
        require(_id > 0 && _id <= totalKopi, "Kopi tidak ditemukan di sistem!");

        // Validasi 2: HANYA pemilik saat ini yang boleh mengubah statusnya!
        // Jika orang lain mencoba, transaksi akan dibatalkan (Revert)
        require(msg.sender == daftarKopi[_id].pemilikSaatIni, "Ditolak: Anda bukan pemilik kopi ini!");

        // Jika lolos validasi, ubah statusnya
        daftarKopi[_id].status = _statusBaru;

        // TAMBAHAN MATERI PERTEMUAN 7 TAHAP 2
        // Memicu pengumuman status berubah
        emit StatusBerubah(_id, _statusBaru, msg.sender);
    }



    // TAMBAHAN MATERI PERTEMUAN 7 TAHAP 3
    function transferKopi(uint256 _id, address _penerimaBaru) public {
        // 1. Validasi Keamanan (Error Handling)
        require(_id > 0 && _id <= totalKopi, "Error: Data kopi tidak valid!");
        require(msg.sender == daftarKopi[_id].pemilikSaatIni, "Akses Ditolak: Hanya pemilik saat ini yang boleh mengirim!");
        require(_penerimaBaru != address(0), "Error: Alamat penerima tidak boleh kosong!"); // Mencegah barang terbuang ke alamat mati[cite: 3]

        // 2. Simpan alamat pemilik lama sementara untuk keperluan log
        address pemilikLama = daftarKopi[_id].pemilikSaatIni;

        // 3. Ubah Kepemilikan & Status
        daftarKopi[_id].pemilikSaatIni = _penerimaBaru;
        daftarKopi[_id].status = StatusKopi.Dikirim;

        // 4. Pancarkan Event
        emit KepemilikanBerpindah(_id, pemilikLama, _penerimaBaru);
        emit StatusBerubah(_id, StatusKopi.Dikirim, msg.sender);
    }
}


