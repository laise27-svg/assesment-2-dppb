import 'package:flutter/material.dart';
import 'package:jadwal_kegiatan_organisasi/models/kegiatan.dart';
import 'package:jadwal_kegiatan_organisasi/models/peserta.dart';
import 'package:jadwal_kegiatan_organisasi/widgets/custom_button.dart';
import 'package:uuid/uuid.dart'; // For unique IDs
import 'package:intl/intl.dart';

class FormPendaftaranScreen extends StatefulWidget {
  static const routeName = '/form-pendaftaran';

  const FormPendaftaranScreen({Key? key}) : super(key: key);

  @override
  State<FormPendaftaranScreen> createState() => _FormPendaftaranScreenState();
}

class _FormPendaftaranScreenState extends State<FormPendaftaranScreen> {
  final _formKey = GlobalKey<FormState>();
  final _namaController = TextEditingController();
  final _emailController = TextEditingController();
  final _kegiatanNamaController = TextEditingController();
  final _kegiatanDeskripsiController = TextEditingController();
  final _kegiatanWaktuController = TextEditingController();
  final _kegiatanLokasiController = TextEditingController();
  DateTime? _selectedDate;
  String? _kegiatanIdForPeserta; // To know if we are adding peserta to an existing activity

  final Uuid uuid = const Uuid(); // Instantiate Uuid

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final args = ModalRoute.of(context)?.settings.arguments;
    if (args is String) {
      _kegiatanIdForPeserta = args;
    }
  }

  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate ?? DateTime.now(),
      firstDate: DateTime(2023),
      lastDate: DateTime(2030),
    );
    if (picked != null && picked != _selectedDate) {
      setState(() {
        _selectedDate = picked;
      });
    }
  }

  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      if (_kegiatanIdForPeserta != null) {
        // Add Peserta
        final newPeserta = Peserta(
          id: uuid.v4(),
          nama: _namaController.text,
          email: _emailController.text,
        );
        Navigator.pop(context, newPeserta);
      } else {
        // Add Kegiatan
        if (_selectedDate == null) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Tanggal kegiatan tidak boleh kosong!')),
          );
          return;
        }
        final newKegiatan = Kegiatan(
          id: uuid.v4(),
          nama: _kegiatanNamaController.text,
          deskripsi: _kegiatanDeskripsiController.text,
          tanggal: _selectedDate!,
          waktu: _kegiatanWaktuController.text,
          lokasi: _kegiatanLokasiController.text,
        );
        Navigator.pop(context, newKegiatan);
      }
    }
  }

  @override
  void dispose() {
    _namaController.dispose();
    _emailController.dispose();
    _kegiatanNamaController.dispose();
    _kegiatanDeskripsiController.dispose();
    _kegiatanWaktuController.dispose();
    _kegiatanLokasiController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    bool isAddingPeserta = _kegiatanIdForPeserta != null;

    return Scaffold(
      appBar: AppBar(
        title: Text(isAddingPeserta ? 'Daftar Peserta Baru' : 'Tambah Kegiatan Baru'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (isAddingPeserta) ...[
                TextFormField(
                  controller: _namaController,
                  decoration: const InputDecoration(
                    labelText: 'Nama Peserta',
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Nama peserta tidak boleh kosong';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _emailController,
                  decoration: const InputDecoration(
                    labelText: 'Email Peserta',
                    border: OutlineInputBorder(),
                  ),
                  keyboardType: TextInputType.emailAddress,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Email peserta tidak boleh kosong';
                    }
                    if (!value.contains('@') || !value.contains('.')) {
                      return 'Format email tidak valid';
                    }
                    return null;
                  },
                ),
              ] else ...[
                TextFormField(
                  controller: _kegiatanNamaController,
                  decoration: const InputDecoration(
                    labelText: 'Nama Kegiatan',
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Nama kegiatan tidak boleh kosong';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _kegiatanDeskripsiController,
                  decoration: const InputDecoration(
                    labelText: 'Deskripsi Kegiatan',
                    border: OutlineInputBorder(),
                  ),
                  maxLines: 3,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Deskripsi kegiatan tidak boleh kosong';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        _selectedDate == null
                            ? 'Pilih Tanggal'
                            : DateFormat('d MMMM yyyy').format(_selectedDate!),
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.calendar_today),
                      onPressed: () => _selectDate(context),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _kegiatanWaktuController,
                  decoration: const InputDecoration(
                    labelText: 'Waktu Kegiatan (contoh: 09:00 - 11:00)',
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Waktu kegiatan tidak boleh kosong';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _kegiatanLokasiController,
                  decoration: const InputDecoration(
                    labelText: 'Lokasi Kegiatan',
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Lokasi kegiatan tidak boleh kosong';
                    }
                    return null;
                  },
                ),
              ],
              const SizedBox(height: 24),
              CustomButton(
                text: isAddingPeserta ? 'Daftarkan Peserta' : 'Tambah Kegiatan',
                onPressed: _submitForm,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
