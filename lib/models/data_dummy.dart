// FILE: lib/models/data_dummy.dart

class Barang {
  String id;
  String nama;
  String deskripsi;
  int stok;
  String imagePath;
  bool isAsset; 

  Barang({
    required this.id, 
    required this.nama, 
    required this.deskripsi, 
    required this.stok, 
    required this.imagePath,
    this.isAsset = true, 
  });
}

class Transaction {
  String id;
  String borrowerName;
  String itemName;
  String room;
  String status; // "Dipinjam" atau "Dikembalikan"
  String date;
  String timeBorrow;
  String? timeReturn;
  String? ktpPath; // Foto KTP Peminjam
  String? proofPath; // Foto Bukti Pengembalian

  Transaction({
    required this.id,
    required this.borrowerName,
    required this.itemName,
    required this.room,
    required this.status,
    required this.date,
    required this.timeBorrow,
    this.timeReturn,
    this.ktpPath,
    this.proofPath,
  });
}

class DummyDB {
  static List<Barang> items = [
    Barang(
      id: '1', 
      nama: 'Proyektor ViewSonic', 
      deskripsi: '4000 Lumens, Full HD', 
      stok: 5, 
      imagePath: 'assets/images/proyektor.png',
      isAsset: true,
    ),
    Barang(
      id: '2', 
      nama: 'Kabel HDMI', 
      deskripsi: 'Support 4K @120Hz', 
      stok: 4, 
      imagePath: 'assets/images/kabel_hdmi.png',
      isAsset: true,
    ),
    Barang(
      id: '3', 
      nama: 'Spidol Whiteboard', 
      deskripsi: 'Warna Hitam (Snowman)', 
      stok: 2, 
      imagePath: 'assets/images/uin_logo_circle.png', 
      isAsset: true,
    ),
  ];

  static List<Transaction> transactions = [];

  static List<Map<String, String>> users = [
    {
      'identity': 'admin@gmail.com', 
      'pass': 'admin123', 
      'role': 'admin', 
      'name': 'Admin Tata Usaha'
    },
    {
      'identity': '2317020018', 
      'pass': 'mhs123', 
      'role': 'mahasiswa', 
      'name': 'Nabilah Karunia'
    },
  ];
}