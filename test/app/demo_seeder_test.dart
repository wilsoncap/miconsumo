import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:miconsumo/app/data/app_database.dart';
import 'package:miconsumo/app/demo/demo_seeder.dart';
import 'package:miconsumo/features/facturacion/data/facturacion_repository_drift.dart';
import 'package:miconsumo/features/mediciones/data/lectura_repository_drift.dart';
import 'package:miconsumo/features/mediciones/domain/lectura.dart';
import 'package:miconsumo/features/servicios/data/servicio_repository_drift.dart';

import '../support/fakes.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('carga los servicios y lecturas de ejemplo sin duplicar', () async {
    final db = AppDatabase(NativeDatabase.memory());
    addTearDown(db.close);
    final servicios = ServicioRepositoryDrift(db);
    final lecturas = LecturaRepositoryDrift(db);
    final facturacion = FacturacionRepositoryDrift(db);
    final seeder = DemoSeeder(
      servicios: servicios,
      lecturas: lecturas,
      fotos: FakePhotoStorage(),
      facturacion: facturacion,
    );

    await seeder.cargar();
    await seeder.cargar();

    final lista = await servicios.observarServicios().first;
    expect(lista.map((servicio) => servicio.nombre), [
      'Luz',
      'Agua',
      'Gas',
      'Gas pipeta',
    ]);

    final luz = lista.firstWhere((servicio) => servicio.nombre == 'Luz');
    final lecturasLuz = await lecturas.obtenerLecturas(luz.id);
    expect(lecturasLuz, hasLength(11));
    expect(
      lecturasLuz.where(
        (lectura) => lectura.estado == EstadoLectura.reemplazada,
      ),
      hasLength(1),
    );

    final pipeta = lista.firstWhere(
      (servicio) => servicio.nombre == 'Gas pipeta',
    );
    expect(pipeta.activo, isFalse);

    final conceptosLuz = await facturacion.obtenerConceptosConValor(
      luz.id,
      DateTime(2026, 12),
    );
    expect(conceptosLuz.map((item) => item.concepto.nombre), [
      'Consumo',
      'Alumbrado público',
      'Aseo',
    ]);
  });
}
