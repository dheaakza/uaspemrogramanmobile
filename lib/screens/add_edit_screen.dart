import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/kemeja.dart';
import '../providers/kemeja_provider.dart';

class AddEditScreen extends StatefulWidget {
  final Kemeja? kemeja;

  const AddEditScreen({super.key, this.kemeja});

  @override
  State<AddEditScreen> createState() => _AddEditScreenState();
}

class _AddEditScreenState extends State<AddEditScreen> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _namaController;
  late TextEditingController _deskripsiController;
  late TextEditingController _hargaController;
  late TextEditingController _gambarController;
  late TextEditingController _ukuranController;
  late TextEditingController _bahanController;
  late TextEditingController _warnaController;
  late TextEditingController _kategoriController;

  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _namaController = TextEditingController(text: widget.kemeja?.nama ?? '');
    _deskripsiController = TextEditingController(text: widget.kemeja?.deskripsi ?? '');
    _hargaController = TextEditingController(
      text: widget.kemeja?.harga.toString() ?? '',
    );
    _gambarController = TextEditingController(text: widget.kemeja?.gambar ?? '');
    _ukuranController = TextEditingController(text: widget.kemeja?.ukuran ?? 'S, M, L, XL');
    _bahanController = TextEditingController(text: widget.kemeja?.bahan ?? 'Katun');
    _warnaController = TextEditingController(text: widget.kemeja?.warna ?? 'Putih');
    _kategoriController = TextEditingController(text: widget.kemeja?.kategori ?? 'Kemeja');
  }

  @override
  void dispose() {
    _namaController.dispose();
    _deskripsiController.dispose();
    _hargaController.dispose();
    _gambarController.dispose();
    _ukuranController.dispose();
    _bahanController.dispose();
    _warnaController.dispose();
    _kategoriController.dispose();
    super.dispose();
  }

  Future<void> _saveKemeja() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isLoading = true);

    final kemeja = Kemeja(
      id: widget.kemeja?.id,
      nama: _namaController.text,
      deskripsi: _deskripsiController.text,
      harga: double.parse(_hargaController.text),
      gambar: _gambarController.text,
      ukuran: _ukuranController.text,
      bahan: _bahanController.text,
      warna: _warnaController.text,
      kategori: _kategoriController.text,
      isFromApi: false,
    );

    final provider = context.read<KemejaProvider>();
    final bool success;

    if (widget.kemeja == null) {
      success = await provider.addKemeja(kemeja);
    } else {
      success = await provider.updateKemeja(kemeja);
    }

    setState(() => _isLoading = false);

    if (mounted) {
      if (success) {
        Navigator.pop(context);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              widget.kemeja == null
                  ? 'Kemeja berhasil ditambahkan'
                  : 'Kemeja berhasil diupdate',
            ),
            backgroundColor: Colors.green,
          ),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Gagal menyimpan kemeja'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final isEdit = widget.kemeja != null;

    return Scaffold(
      appBar: AppBar(
        title: Text(isEdit ? 'Edit Kemeja' : 'Tambah Kemeja'),
        backgroundColor: Colors.pink,
        foregroundColor: Colors.white,
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            // Nama
            TextFormField(
              controller: _namaController,
              decoration: const InputDecoration(
                labelText: 'Nama Kemeja',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.label),
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Nama tidak boleh kosong';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),

            // Deskripsi
            TextFormField(
              controller: _deskripsiController,
              decoration: const InputDecoration(
                labelText: 'Deskripsi',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.description),
              ),
              maxLines: 3,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Deskripsi tidak boleh kosong';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),

            // Harga
            TextFormField(
              controller: _hargaController,
              decoration: const InputDecoration(
                labelText: 'Harga (Rp)',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.attach_money),
              ),
              keyboardType: TextInputType.number,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Harga tidak boleh kosong';
                }
                if (double.tryParse(value) == null) {
                  return 'Harga harus berupa angka';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),

            // URL Gambar
            TextFormField(
              controller: _gambarController,
              decoration: const InputDecoration(
                labelText: 'URL Gambar',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.image),
                hintText: 'https://example.com/image.jpg',
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'URL gambar tidak boleh kosong';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),

            // Ukuran
            TextFormField(
              controller: _ukuranController,
              decoration: const InputDecoration(
                labelText: 'Ukuran',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.straighten),
                hintText: 'S, M, L, XL',
              ),
            ),
            const SizedBox(height: 16),

            // Bahan
            TextFormField(
              controller: _bahanController,
              decoration: const InputDecoration(
                labelText: 'Bahan',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.texture),
              ),
            ),
            const SizedBox(height: 16),

            // Warna
            TextFormField(
              controller: _warnaController,
              decoration: const InputDecoration(
                labelText: 'Warna',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.color_lens),
              ),
            ),
            const SizedBox(height: 16),

            // Kategori
            TextFormField(
              controller: _kategoriController,
              decoration: const InputDecoration(
                labelText: 'Kategori',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.category),
              ),
            ),
            const SizedBox(height: 24),

            // Tombol Simpan
            ElevatedButton(
              onPressed: _isLoading ? null : _saveKemeja,
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.all(16),
                backgroundColor: Colors.pink,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: _isLoading
                  ? const SizedBox(
                height: 20,
                width: 20,
                child: CircularProgressIndicator(
                  color: Colors.white,
                  strokeWidth: 2,
                ),
              )
                  : Text(
                isEdit ? 'Update Kemeja' : 'Tambah Kemeja',
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            // Spacing bawah untuk scroll
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }
}