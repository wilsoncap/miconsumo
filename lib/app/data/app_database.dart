import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

part 'app_database.g.dart';

@DataClassName('ServicioRow')
class Servicios extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get nombre => text().withLength(min: 1, max: 60)();
  TextColumn get nombreNormalizado => text().unique()();
  TextColumn get unidad => text()();
  TextColumn get etiquetaContrato => text().nullable()();
  BoolColumn get activo => boolean().withDefault(const Constant(true))();
  DateTimeColumn get creadoEn => dateTime()();
  DateTimeColumn get actualizadoEn => dateTime()();
}

@DataClassName('LecturaRow')
class Lecturas extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get servicioId => integer().references(Servicios, #id)();
  DateTimeColumn get fecha => dateTime()();
  TextColumn get valor => text()();
  TextColumn get rutaFoto => text().nullable()();
  TextColumn get estado => text().withDefault(const Constant('vigente'))();
  IntColumn get reemplazaA => integer().nullable()();
  DateTimeColumn get creadaEn => dateTime()();
}

@DataClassName('ConceptoRow')
class Conceptos extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get servicioId => integer().references(Servicios, #id)();
  TextColumn get nombre => text()();
  TextColumn get nombreNormalizado => text()();
  TextColumn get base => text()();
  TextColumn get signo => text()();
  IntColumn get conceptoBaseId => integer().nullable()();
  BoolColumn get activo => boolean().withDefault(const Constant(true))();
  IntColumn get orden => integer().withDefault(const Constant(0))();
  DateTimeColumn get creadoEn => dateTime()();
  DateTimeColumn get actualizadoEn => dateTime()();

  @override
  List<Set<Column<Object>>> get uniqueKeys => [
    {servicioId, nombreNormalizado},
  ];
}

@DataClassName('ValorConceptoRow')
class ValoresConcepto extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get conceptoId => integer().references(Conceptos, #id)();
  TextColumn get valor => text()();
  DateTimeColumn get fechaEfectiva => dateTime()();
  DateTimeColumn get creadoEn => dateTime()();
}

@DataClassName('PeriodoFacturaRow')
class PeriodosFactura extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get servicioId => integer().references(Servicios, #id)();
  IntColumn get anio => integer()();
  IntColumn get mes => integer()();
  TextColumn get estado => text().withDefault(const Constant('abierto'))();
  TextColumn get consumo => text().nullable()();
  TextColumn get subtotal => text().nullable()();
  TextColumn get total => text().nullable()();
  TextColumn get valorFacturado => text().nullable()();
  TextColumn get detalle => text().nullable()();
  DateTimeColumn get fechaCorte => dateTime().nullable()();
  DateTimeColumn get congeladoEn => dateTime().nullable()();
  DateTimeColumn get creadoEn => dateTime()();
  DateTimeColumn get actualizadoEn => dateTime()();

  @override
  List<Set<Column<Object>>> get uniqueKeys => [
    {servicioId, anio, mes},
  ];
}

@DataClassName('ConfiguracionCorteRow')
class ConfiguracionesCorte extends Table {
  IntColumn get servicioId => integer().references(Servicios, #id)();
  IntColumn get diaCorte => integer().withDefault(const Constant(15))();
  BoolColumn get ajustarFestivos =>
      boolean().withDefault(const Constant(true))();
  DateTimeColumn get creadoEn => dateTime()();
  DateTimeColumn get actualizadoEn => dateTime()();

  @override
  Set<Column<Object>> get primaryKey => {servicioId};
}

@DriftDatabase(
  tables: [
    Servicios,
    Lecturas,
    Conceptos,
    ValoresConcepto,
    PeriodosFactura,
    ConfiguracionesCorte,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase(super.e);

  @override
  int get schemaVersion => 3;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (migrator) async {
      await migrator.createAll();
    },
    onUpgrade: (migrator, from, to) async {
      // Migración 1 → 2: crear Lecturas; no tocar Servicios.
      // Reversión: DROP TABLE IF EXISTS lecturas;
      if (from < 2) {
        await migrator.createTable(lecturas);
      }
      // Migración 2 → 3: módulo de facturación.
      // Reversión, en orden inverso:
      // DROP TABLE IF EXISTS configuraciones_corte;
      // DROP TABLE IF EXISTS periodos_factura;
      // DROP TABLE IF EXISTS valores_concepto;
      // DROP TABLE IF EXISTS conceptos;
      if (from < 3) {
        await migrator.createTable(conceptos);
        await migrator.createTable(valoresConcepto);
        await migrator.createTable(periodosFactura);
        await migrator.createTable(configuracionesCorte);
      }
    },
    beforeOpen: (details) async {
      await customStatement('PRAGMA foreign_keys = ON');
    },
  );
}

Future<AppDatabase> abrirBaseDeDatos() async {
  final directorio = await getApplicationDocumentsDirectory();
  final archivo = File(p.join(directorio.path, 'miconsumo.sqlite'));
  return AppDatabase(NativeDatabase.createInBackground(archivo));
}
