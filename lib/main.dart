import 'package:flutter/material.dart';
import 'package:jadwal_kegiatan_organisasi/screens/daftar_kegiatan_screen.dart';
import 'package:jadwal_kegiatan_organisasi/screens/detail_kegiatan_screen.dart';
import 'package:jadwal_kegiatan_organisasi/screens/form_pendaftaran_screen.dart';
import 'package:jadwal_kegiatan_organisasi/screens/login_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Jadwal Kegiatan Organisasi',
      theme: ThemeData(
        primarySwatch: Colors.blueGrey,
        visualDensity: VisualDensity.adaptivePlatformDensity,
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.blueGrey,
          foregroundColor: Colors.white,
        ),
        floatingActionButtonTheme: const FloatingActionButtonThemeData(
          backgroundColor: Colors.blueGrey,
          foregroundColor: Colors.white,
        ),
      ),
      initialRoute: LoginScreen.routeName,
      routes: {
        LoginScreen.routeName: (ctx) => const LoginScreen(),
        DaftarKegiatanScreen.routeName: (ctx) => const DaftarKegiatanScreen(),
        DetailKegiatanScreen.routeName: (ctx) => const DetailKegiatanScreen(),
        FormPendaftaranScreen.routeName: (ctx) => const FormPendaftaranScreen(),
      },
    );
  }
}
