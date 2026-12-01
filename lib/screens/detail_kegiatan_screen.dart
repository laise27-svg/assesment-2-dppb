import 'package:flutter/material.dart';
import 'package:jadwal_kegiatan_organisasi/models/kegiatan.dart';
import 'package:jadwal_kegiatan_organisasi/models/peserta.dart';
import 'package:jadwal_kegiatan_organisasi/widgets/custom_button.dart';
import 'package:intl/intl.dart';

class DetailKegiatanScreen extends StatefulWidget {
  static const routeName = '/detail-kegiatan';

  const DetailKegiatanScreen({Key? key}) : super(key: key);

  @override
  State<DetailKegiatanScreen> createState() => _DetailKegiatanScreenState();
}

class _DetailKegiatanScreenState extends State<DetailKegiatanScreen> {
  Kegiatan? _kegiatan;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_kegiatan == null) {
      _kegiatan = ModalRoute.of(context)!.settings.arguments as Kegiatan;
    }
  }

  void _addPeserta(Peserta newPeserta) {
    setState(() {
      _kegiatan!.peserta.add(newPeserta);
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('${newPeserta.nama} berhasil didaftarkan!')),
    );
  }

  void _removePeserta(String pesertaId) {
    setState(() {
      _kegiatan!.peserta.removeWhere((p) => p.id == pesertaId);
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Peserta berhasil dihapus!')),
    );
  }

  void _navigateToFormPendaftaran(BuildContext context) async {
    final result = await Navigator.pushNamed(
      context,
      '/form-pendaftaran',
      arguments: _kegiatan!.id, // Pass activity ID to form for context
    );

    if (result != null && result is Peserta) {
      _addPeserta(result);
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_kegiatan == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Detail Kegiatan')),
        body: const Center(child: Text('Kegiatan tidak ditemukan!')),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(_kegiatan!.nama),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              _kegiatan!.nama,
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 8),
            Text(
              _kegiatan!.deskripsi,
              style: Theme.of(context).textTheme.bodyLarge,
            ),
            const SizedBox(height: 16),
            _buildDetailRow(
              icon: Icons.calendar_today,
              label: 'Tanggal',
              value: DateFormat('EEEE, d MMMM yyyy').format(_kegiatan!.tanggal),
            ),
            _buildDetailRow(
              icon: Icons.access_time,
              label: 'Waktu',
              value: _kegiatan!.waktu,
            ),
            _buildDetailRow(
              icon: Icons.location_on,
              label: 'Lokasi',
              value: _kegiatan!.lokasi,
            ),
            const Divider(height: 30),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Daftar Peserta (${_kegiatan!.peserta.length})',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                CustomButton(
                  text: 'Tambah Peserta',
                  onPressed: () => _navigateToFormPendaftaran(context),
                  color: Colors.green,
                  textColor: Colors.white,
                ),
              ],
            ),
            const SizedBox(height: 10),
            if (_kegiatan!.peserta.isEmpty)
              const Text('Belum ada peserta terdaftar.')
            else
              ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: _kegiatan!.peserta.length,
                itemBuilder: (ctx, i) {
                  final peserta = _kegiatan!.peserta[i];
                  return Card(
                    margin: const EdgeInsets.symmetric(vertical: 4.0),
                    child: ListTile(
                      title: Text(peserta.nama),
                      subtitle: Text(peserta.email),
                      trailing: IconButton(
                        icon: const Icon(Icons.delete, color: Colors.red),
                        onPressed: () {
                          showDialog(
                            context: context,
                            builder: (ctx) => AlertDialog(
                              title: const Text('Hapus Peserta'),
                              content: Text('Apakah Anda yakin ingin menghapus ${peserta.nama} dari kegiatan ini?'),
                              actions: [
                                TextButton(
                                  child: const Text('Batal'),
                                  onPressed: () => Navigator.of(ctx).pop(),
                                ),
                                TextButton(
                                  child: const Text('Hapus'),
                                  onPressed: () {
                                    Navigator.of(ctx).pop();
                                    _removePeserta(peserta.id);
                                  },
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                    ),
                  );
                },
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailRow({required IconData icon, required String label, required String value}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        children: [
          Icon(icon, color: Theme.of(context).primaryColor, size: 20),
          const SizedBox(width: 10),
          Text(
            '$label: ',
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
          Expanded(child: Text(value)),
        ],
      ),
    );
  }
}
