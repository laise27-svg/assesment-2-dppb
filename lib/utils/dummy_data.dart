import 'package:jadwal_kegiatan_organisasi/models/kegiatan.dart';
import 'package:jadwal_kegiatan_organisasi/models/peserta.dart';

List<Kegiatan> dummyKegiatan = [
  Kegiatan(
    id: 'k1',
    nama: 'Rapat Anggota Tahunan',
    deskripsi: 'Rapat tahunan untuk membahas program kerja dan anggaran organisasi.',
    tanggal: DateTime(2026, 12, 5),
    waktu: '10:00 - 12:00',
    lokasi: 'Ruang Rapat A',
    peserta: [
      Peserta(id: 'p1', nama: 'Alice Smith', email: 'alice@example.com'),
      Peserta(id: 'p2', nama: 'Bob Johnson', email: 'bob@example.com'),
    ],
  ),
  Kegiatan(
    id: 'k2',
    nama: 'Workshop Desain Grafis',
    deskripsi: 'Workshop dasar desain grafis menggunakan Figma.',
    tanggal: DateTime(2026, 12, 10),
    waktu: '14:00 - 17:00',
    lokasi: 'Lab Komputer 1',
    peserta: [
      Peserta(id: 'p3', nama: 'Charlie Brown', email: 'charlie@example.com'),
    ],
  ),
  Kegiatan(
    id: 'k3',
    nama: 'Bakti Sosial',
    deskripsi: 'Kegiatan sosial membantu masyarakat kurang mampu.',
    tanggal: DateTime(2026, 12, 12),
    waktu: '08:00 - 16:00',
    lokasi: 'Desa Maju',
    peserta: [],
  ),
  Kegiatan(
    id: 'k4',
    nama: 'Webinar Pengembangan Diri',
    deskripsi: 'Webinar tentang tips dan trik pengembangan karir.',
    tanggal: DateTime(2026, 12, 5),
    waktu: '19:00 - 21:00',
    lokasi: 'Online (Zoom)',
    peserta: [],
  ),
];
