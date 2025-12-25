class Kemeja {
  final int? id;
  final String nama;
  final String deskripsi;
  final double harga;
  final String gambar;
  final String ukuran;
  final String bahan;
  final String warna;
  final String kategori;
  final bool isFromApi;

  Kemeja({
    this.id,
    required this.nama,
    required this.deskripsi,
    required this.harga,
    required this.gambar,
    required this.ukuran,
    required this.bahan,
    required this.warna,
    this.kategori = 'Kemeja',
    this.isFromApi = false,
  });

  // Convert from JSON (API)
  factory Kemeja.fromJson(Map<String, dynamic> json) {
    return Kemeja(
      id: json['id'],
      nama: json['title'] ?? 'Kemeja',
      deskripsi: json['description'] ?? 'Deskripsi tidak tersedia',
      harga: (json['price'] ?? 0).toDouble() * 15000, // Convert USD to IDR
      gambar: json['image'] ?? '',
      ukuran: 'S, M, L, XL',
      bahan: 'Katun Premium',
      warna: json['category'] ?? 'Mixed',
      kategori: json['category'] ?? 'Kemeja',
      isFromApi: true,
    );
  }

  // Convert to Map (Database)
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'nama': nama,
      'deskripsi': deskripsi,
      'harga': harga,
      'gambar': gambar,
      'ukuran': ukuran,
      'bahan': bahan,
      'warna': warna,
      'kategori': kategori,
      'isFromApi': isFromApi ? 1 : 0,
    };
  }

  // Convert from Map (Database)
  factory Kemeja.fromMap(Map<String, dynamic> map) {
    return Kemeja(
      id: map['id'],
      nama: map['nama'],
      deskripsi: map['deskripsi'],
      harga: map['harga'],
      gambar: map['gambar'],
      ukuran: map['ukuran'],
      bahan: map['bahan'],
      warna: map['warna'],
      kategori: map['kategori'] ?? 'Kemeja',
      isFromApi: map['isFromApi'] == 1,
    );
  }

  // Copy with
  Kemeja copyWith({
    int? id,
    String? nama,
    String? deskripsi,
    double? harga,
    String? gambar,
    String? ukuran,
    String? bahan,
    String? warna,
    String? kategori,
    bool? isFromApi,
  }) {
    return Kemeja(
      id: id ?? this.id,
      nama: nama ?? this.nama,
      deskripsi: deskripsi ?? this.deskripsi,
      harga: harga ?? this.harga,
      gambar: gambar ?? this.gambar,
      ukuran: ukuran ?? this.ukuran,
      bahan: bahan ?? this.bahan,
      warna: warna ?? this.warna,
      kategori: kategori ?? this.kategori,
      isFromApi: isFromApi ?? this.isFromApi,
    );
  }
}