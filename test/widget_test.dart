import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';

import 'package:form_pendaftaran_707012400104/main.dart';
import 'package:form_pendaftaran_707012400104/model/pendaftar_model.dart';
import 'package:form_pendaftaran_707012400104/pages/formulir_page.dart';

void main() {
  testWidgets('Formulir dapat dikirim dan menambah data pendaftar', (tester) async {
    await tester.binding.setSurfaceSize(const Size(430, 950));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();

    expect(find.text('Formulir Pendaftaran'), findsOneWidget);

    final tombol = find.widgetWithText(ElevatedButton, 'Kirim Pendaftaran');
    await tester.ensureVisible(tombol);
    expect(tester.widget<ElevatedButton>(tombol).onPressed, isNull);

    await tester.tap(find.byType(CheckboxListTile));
    await tester.tap(find.text('Sesi Pagi'));
    await tester.enterText(find.byType(TextField).at(0), 'Nadine');
    await tester.enterText(find.byType(TextField).at(1), 'nadine@example.com');
    await tester.pump();
    await tester.ensureVisible(tombol);

    expect(tester.widget<ElevatedButton>(tombol).onPressed, isNotNull);
    await tester.tap(tombol);
    await tester.pump();
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();

    expect(find.text('Pendaftaran berhasil dikirim'), findsOneWidget);
    final model = tester.element(find.byType(FormulirPage)).read<PendaftarModel>();
    expect(model.daftar.length, 1);
    expect(model.jumlahSesi('Pagi'), 1);
    expect(model.daftar.single.nama, 'Nadine');
    expect(tester.widget<ElevatedButton>(tombol).onPressed, isNull);
  });

  testWidgets('Detail dan route tidak dikenal dapat dibuka', (tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();

    await tester.tap(find.text('Seminar Teknologi Mobile'));
    await tester.pumpAndSettle();
    expect(find.text('Detail Kegiatan'), findsOneWidget);

    final context = tester.element(find.byType(Scaffold).last);
    Navigator.of(context).pushNamed('/route-tidak-ada');
    await tester.pumpAndSettle();
    expect(find.text('Route Tidak Ditemukan'), findsOneWidget);
  });
}
