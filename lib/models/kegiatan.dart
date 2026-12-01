import 'package:jadwal_kegiatan_organisasi/models/peserta.dart';

class Kegiatan {
  String id;
  String nama;
  String deskripsi;
  DateTime tanggal;
  String waktu;
  String lokasi;
  List<Peserta> peserta;

  Kegiatan({
    required this.id,
    required this.nama,
    required this.deskripsi,
    required this.tanggal,
    required this.waktu,
    required this.lokasi,
    List<Peserta>? peserta,
  }) : this.peserta = peserta ?? [];
}
