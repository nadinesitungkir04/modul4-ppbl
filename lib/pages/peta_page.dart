import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class PetaPage extends StatelessWidget {
  const PetaPage({super.key});

  static const lokasiKampus = LatLng(-6.914744, 107.609810);

  static const petaDiaktifkan =
      bool.fromEnvironment('ENABLE_GOOGLE_MAPS');

  static final Set<Marker> markers = {
    const Marker(
      markerId: MarkerId('gedung_kegiatan'),
      position: lokasiKampus,
      infoWindow: InfoWindow(
        title: 'Gedung Seminar Kampus',
      ),
    ),
  };

  bool get platformDidukung =>
      kIsWeb ||
      defaultTargetPlatform == TargetPlatform.android ||
      defaultTargetPlatform == TargetPlatform.iOS;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Lokasi Kegiatan'),
      ),
      body: petaDiaktifkan && platformDidukung
          ? GoogleMap(
              initialCameraPosition: const CameraPosition(
                target: lokasiKampus,
                zoom: 16,
              ),
              markers: markers,
            )
          : Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(
                      Icons.location_on,
                      size: 64,
                      color: Colors.red,
                    ),
                    const SizedBox(height: 12),
                    const Text(
                      'Gedung Seminar Kampus',
                      style: TextStyle(fontSize: 20),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 8),
                    const SelectableText(
                      '-6.914744, 107.609810',
                    ),
                    const SizedBox(height: 12),
                    Text(
                      platformDidukung
                          ? 'Google Maps belum diaktifkan. Tambahkan API key untuk menampilkan peta interaktif.'
                          : 'Peta interaktif tidak tersedia di platform ini.',
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 12),
                    const SelectableText(
                      'https://www.google.com/maps?q=-6.914744,107.609810',
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            ),
    );
  }
}