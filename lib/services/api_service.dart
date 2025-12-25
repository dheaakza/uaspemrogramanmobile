import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/kemeja.dart';

class ApiService {
  static const String baseUrl = 'https://fakestoreapi.com/products';

  Future<List<Kemeja>> fetchKemeja() async {
    // Langsung return dummy data tanpa API
    return _getDummyData();
  }

  Future<Kemeja> fetchKemejaById(int id) async {
    final data = _getDummyData();
    return data.firstWhere((k) => k.id == id);
  }

  List<Kemeja> _getDummyData() {
    return [
      Kemeja(
        id: 1,
        nama: 'Kemeja Formal Putih Elegan',
        deskripsi: 'Kemeja formal warna putih dengan desain elegan dan modern. Cocok untuk acara resmi, meeting, atau ke kantor. Material berkualitas tinggi yang nyaman dipakai seharian.',
        harga: 275000,
        gambar: 'https://images.unsplash.com/photo-1596755094514-f87e34085b2c?w=500',
        ukuran: 'S, M, L, XL, XXL',
        bahan: 'Katun Jepang Premium',
        warna: 'Putih',
        kategori: 'Formal',
        isFromApi: true,
      ),
      Kemeja(
        id: 2,
        nama: 'Kemeja Casual Pink Trendy',
        deskripsi: 'Kemeja casual warna pink yang cantik dan stylish. Perfect untuk hangout, gathering, atau acara santai. Design modern dengan cutting yang pas.',
        harga: 235000,
        gambar: 'https://images.unsplash.com/photo-1564257631407-a5d0bf4e5ccd?w=500',
        ukuran: 'S, M, L, XL',
        bahan: 'Cotton Combed',
        warna: 'Pink',
        kategori: 'Casual',
        isFromApi: true,
      ),
      Kemeja(
        id: 3,
        nama: 'Kemeja Stripe Blue Navy',
        deskripsi: 'Kemeja dengan motif garis-garis biru navy yang trendy. Kombinasi warna yang elegan dan cocok untuk berbagai acara. Material breathable dan nyaman.',
        harga: 245000,
        gambar: 'https://images.unsplash.com/photo-1600091166971-7f9faad6c1e2?w=500',
        ukuran: 'M, L, XL',
        bahan: 'Katun Stretch',
        warna: 'Biru Navy',
        kategori: 'Smart Casual',
        isFromApi: true,
      ),
      Kemeja(
        id: 4,
        nama: 'Kemeja Floral Garden',
        deskripsi: 'Kemeja dengan motif bunga-bunga yang cantik dan fresh. Design feminine yang cocok untuk tampilan manis dan anggun. Material ringan dan adem.',
        harga: 255000,
        gambar: 'https://images.unsplash.com/photo-1624206112431-537fe0a8f53b?w=500',
        ukuran: 'S, M, L, XL',
        bahan: 'Rayon Premium',
        warna: 'Putih Floral',
        kategori: 'Casual',
        isFromApi: true,
      ),
      Kemeja(
        id: 5,
        nama: 'Kemeja Classic Black',
        deskripsi: 'Kemeja hitam klasik yang timeless dan versatile. Cocok untuk berbagai kesempatan dari formal hingga casual. Warna netral yang mudah di-mix and match.',
        harga: 265000,
        gambar: 'https://images.unsplash.com/photo-1591369822096-ffd140ec948f?w=500',
        ukuran: 'S, M, L, XL, XXL',
        bahan: 'Katun Premium',
        warna: 'Hitam',
        kategori: 'Smart Casual',
        isFromApi: true,
      ),
      Kemeja(
        id: 6,
        nama: 'Kemeja Denim Light Blue',
        deskripsi: 'Kemeja denim warna biru muda yang stylish dan casual. Material denim soft yang nyaman dan tahan lama. Perfect untuk gaya kasual yang chic.',
        harga: 285000,
        gambar: 'https://images.unsplash.com/photo-1578587018452-892bacefd3f2?w=500',
        ukuran: 'M, L, XL',
        bahan: 'Denim Soft Premium',
        warna: 'Biru Muda',
        kategori: 'Casual',
        isFromApi: true,
      ),
      Kemeja(
        id: 7,
        nama: 'Kemeja Office Cream',
        deskripsi: 'Kemeja warna cream yang soft dan elegan untuk office look. Material premium yang tidak mudah kusut. Cocok untuk profesional muda.',
        harga: 260000,
        gambar: 'https://images.unsplash.com/photo-1551028719-00167b16eac5?w=500',
        ukuran: 'S, M, L, XL',
        bahan: 'Polyester Premium',
        warna: 'Cream',
        kategori: 'Office',
        isFromApi: true,
      ),
      Kemeja(
        id: 8,
        nama: 'Kemeja Oversized Grey',
        deskripsi: 'Kemeja oversized abu-abu dengan style modern dan trendy. Cocok untuk tampilan kasual yang chic dan comfortable. Material soft dan ringan.',
        harga: 240000,
        gambar: 'https://images.unsplash.com/photo-1564257631407-a5d0bf4e5ccd?w=500',
        ukuran: 'M, L, XL',
        bahan: 'Cotton Premium',
        warna: 'Abu-abu',
        kategori: 'Casual',
        isFromApi: true,
      ),
    ];
  }
}