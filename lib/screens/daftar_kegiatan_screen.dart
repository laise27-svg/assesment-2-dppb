import 'package:flutter/material.dart';
import 'package:jadwal_kegiatan_organisasi/models/kegiatan.dart';
import 'package:jadwal_kegiatan_organisasi/utils/dummy_data.dart';
import 'package:jadwal_kegiatan_organisasi/widgets/custom_card.dart';
import 'package:intl/intl.dart';

class DaftarKegiatanScreen extends StatefulWidget {
  static const routeName = '/daftar-kegiatan';

  const DaftarKegiatanScreen({Key? key}) : super(key: key);

  @override
  State<DaftarKegiatanScreen> createState() => _DaftarKegiatanScreenState();
}

class _DaftarKegiatanScreenState extends State<DaftarKegiatanScreen> {
  List<Kegiatan> _kegiatanList = dummyKegiatan;

  // Requirement 2: Map to group by day
  Map<String, List<Kegiatan>> get _groupedKegiatan {
    Map<String, List<Kegiatan>> grouped = {};
    for (var kegiatan in _kegiatanList) {
      String day = DateFormat('EEEE, d MMM yyyy').format(kegiatan.tanggal);
      if (!grouped.containsKey(day)) {
        grouped[day] = [];
      }
      grouped[day]!.add(kegiatan);
    }
    return grouped;
  }

  void _removeKegiatan(String id) {
    setState(() {
      final removedItem = _kegiatanList.firstWhere((item) => item.id == id);
      final index = _kegiatanList.indexOf(removedItem);
      _kegiatanList.removeAt(index);

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('${removedItem.nama} dihapus'),
          action: SnackBarAction(
            label: 'BATAL',
            onPressed: () {
              setState(() {
                _kegiatanList.insert(index, removedItem);
              });
            },
          ),
        ),
      );
    });
  }

  void _navigateToAddKegiatan() async {
    final result = await Navigator.pushNamed(context, '/form-pendaftaran');
    if (result != null && result is Kegiatan) {
      setState(() {
        _kegiatanList.add(result);
      });
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Kegiatan berhasil ditambahkan')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final groupedData = _groupedKegiatan;
    final days = groupedData.keys.toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Daftar Kegiatan'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              showDialog(
                context: context,
                builder: (ctx) => AlertDialog(
                  title: const Text('Logout'),
                  content: const Text('Apakah Anda yakin ingin logout?'),
                  actions: [
                    TextButton(
                      child: const Text('Batal'),
                      onPressed: () => Navigator.of(ctx).pop(),
                    ),
                    TextButton(
                      child: const Text('Ya'),
                      onPressed: () {
                        Navigator.of(ctx).pop();
                        Navigator.pushReplacementNamed(context, '/');
                      },
                    ),
                  ],
                ),
              );
            },
          )
        ],
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          if (constraints.maxWidth >= 600) {
            // Adaptive Layout: Grid for >= 600px
            return GridView.builder(
              padding: const EdgeInsets.all(8.0),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 3,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
              ),
              itemCount: _kegiatanList.length,
              itemBuilder: (ctx, index) {
                final kegiatan = _kegiatanList[index];
                return _buildKegiatanItem(kegiatan);
              },
            );
          } else {
            // Adaptive Layout: List for < 600px
            return ListView.builder(
              itemCount: days.length,
              itemBuilder: (ctx, index) {
                String day = days[index];
                List<Kegiatan> kegiatanPerDay = groupedData[day]!;
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
                      child: Text(
                        day,
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
                      ),
                    ),
                    ...kegiatanPerDay.map((kegiatan) => _buildKegiatanItem(kegiatan)).toList(),
                  ],
                );
              },
            );
          }
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _navigateToAddKegiatan,
        child: const Icon(Icons.add),
      ),
    );
  }

  Widget _buildKegiatanItem(Kegiatan kegiatan) {
    return CustomCard(
      onTap: () {
        Navigator.pushNamed(
          context,
          '/detail-kegiatan',
          arguments: kegiatan,
        );
      },
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  kegiatan.nama,
                  style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                Text('${kegiatan.waktu} @ ${kegiatan.lokasi}'),
                Text(
                  'Peserta: ${kegiatan.peserta.length}',
                  style: TextStyle(color: Colors.grey[600]),
                ),
              ],
            ),
          ),
          IconButton(
            icon: const Icon(Icons.delete, color: Colors.red),
            onPressed: () {
              showDialog(
                context: context,
                builder: (ctx) => AlertDialog(
                  title: const Text('Hapus Kegiatan'),
                  content: Text('Apakah Anda yakin ingin menghapus "${kegiatan.nama}"?'),
                  actions: [
                    TextButton(
                      child: const Text('Batal'),
                      onPressed: () => Navigator.of(ctx).pop(),
                    ),
                    TextButton(
                      child: const Text('Hapus'),
                      onPressed: () {
                        Navigator.of(ctx).pop();
                        _removeKegiatan(kegiatan.id);
                      },
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
