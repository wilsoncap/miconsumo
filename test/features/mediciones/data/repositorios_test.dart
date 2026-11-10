import 'dart:io';

import 'package:decimal/decimal.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:miconsumo/app/data/app_database.dart';
import 'package:miconsumo/core/error/errores.dart';
import 'package:miconsumo/features/mediciones/data/lectura_repository_drift.dart';
import 'package:miconsumo/features/mediciones/data/photo_storage.dart';
import 'package:miconsumo/features/facturacion/data/facturacion_repository_drift.dart';
import 'package:miconsumo/features/facturacion/domain/concepto.dart';
import 'package:miconsumo/features/facturacion/domain/periodo_factura.dart';
import 'package:miconsumo/features/mediciones/domain/lectura.dart';
import 'package:miconsumo/features/servicios/data/servicio_repository_drift.dart';
import 'package:miconsumo/features/servicios/domain/unidad.dart';

void main() {
  late AppDatabase db;
  late ServicioRepositoryDrift servicios;
  late LecturaRepositoryDrift lecturas;
  late FacturacionRepositoryDrift facturacion;

  setUp(() {
    db = AppDatabase(NativeDatabase.memory());
    servicios = ServicioRepositoryDrift(db);
    lecturas = LecturaRepositoryDrift(db);
    facturacion = FacturacionRepositoryDrift(db);
  });

  tearDown(() async {
    await db.close();
  });

  group('ServicioRepositoryDrift', () {
    test('crea servicios y evita nombres duplicados con acentos', () async {
      final id = await servicios.crearServicio(
        nombre: 'Luz',
        unidad: Unidad.kwh,
        etiquetaContrato: '12345-2026',
      );
      expect(id, isPositive);
      expect(await servicios.obtenerServicio(id), isNotNull);
      expect(
        () => servicios.crearServicio(nombre: 'LÚZ', unidad: Unidad.kwh),
        throwsA(isA<NombreDuplicadoException>()),
      );
    });

    test('bloquea el cambio de unidad cuando ya hay lecturas', () async {
      final id = await servicios.crearServicio(
        nombre: 'Agua',
        unidad: Unidad.m3,
      );
      await lecturas.registrarLectura(
        servicioId: id,
        fecha: DateTime(2026, 11, 1),
        valor: Decimal.parse('100'),
      );

      expect(
        () => servicios.actualizarServicio(
          id: id,
          nombre: 'Agua',
          unidad: Unidad.kg,
        ),
        throwsA(isA<UnidadBloqueadaException>()),
      );
    });

    test('activa y desactiva sin borrar', () async {
      final id = await servicios.crearServicio(
        nombre: 'Gas',
        unidad: Unidad.m3,
      );
      await servicios.cambiarActivo(id, activo: false);
      expect((await servicios.obtenerServicio(id))!.activo, isFalse);
      await servicios.cambiarActivo(id, activo: true);
      expect((await servicios.obtenerServicio(id))!.activo, isTrue);
    });
  });

  group('LecturaRepositoryDrift', () {
    test('corrige una lectura del mismo día y conserva la anterior', () async {
      final servicioId = await servicios.crearServicio(
        nombre: 'Luz',
        unidad: Unidad.kwh,
      );
      final primera = await lecturas.registrarLectura(
        servicioId: servicioId,
        fecha: DateTime(2026, 11, 13),
        valor: Decimal.parse('44970'),
      );
      final segunda = await lecturas.registrarLectura(
        servicioId: servicioId,
        fecha: DateTime(2026, 11, 13),
        valor: Decimal.parse('44978'),
      );

      final todas = await lecturas.obtenerLecturas(servicioId);
      final anterior = todas.firstWhere((lectura) => lectura.id == primera);
      final actual = todas.firstWhere((lectura) => lectura.id == segunda);

      expect(actual.esVigente, isTrue);
      expect(actual.valor, Decimal.parse('44978'));
      expect(actual.reemplazaA, primera);
      expect(anterior.estado, EstadoLectura.reemplazada);
    });

    test('busca la lectura vigente anterior a una fecha', () async {
      final servicioId = await servicios.crearServicio(
        nombre: 'Luz',
        unidad: Unidad.kwh,
      );
      await lecturas.registrarLectura(
        servicioId: servicioId,
        fecha: DateTime(2026, 11, 1),
        valor: Decimal.parse('100'),
      );
      await lecturas.registrarLectura(
        servicioId: servicioId,
        fecha: DateTime(2026, 11, 10),
        valor: Decimal.parse('150'),
      );

      final anterior = await lecturas.lecturaVigenteAntesDe(
        servicioId,
        DateTime(2026, 11, 20),
      );
      expect(anterior?.valor, Decimal.parse('150'));
    });

    test('guarda la ruta de foto y no la pierde al corregir', () async {
      final servicioId = await servicios.crearServicio(
        nombre: 'Luz',
        unidad: Unidad.kwh,
      );
      await lecturas.registrarLectura(
        servicioId: servicioId,
        fecha: DateTime(2026, 11, 29),
        valor: Decimal.parse('45151'),
        rutaFoto: 'fotos_medidor/medidor_1.jpg',
      );
      await lecturas.registrarLectura(
        servicioId: servicioId,
        fecha: DateTime(2026, 11, 29),
        valor: Decimal.parse('45152'),
      );

      final todas = await lecturas.obtenerLecturas(servicioId);
      expect(
        todas.any(
          (lectura) => lectura.rutaFoto == 'fotos_medidor/medidor_1.jpg',
        ),
        isTrue,
      );
    });
  });

  group('FacturacionRepositoryDrift', () {
    test('crea conceptos con valores y detecta duplicados', () async {
      final servicioId = await servicios.crearServicio(
        nombre: 'Luz',
        unidad: Unidad.kwh,
      );
      final conceptoId = await facturacion.crearConceptoConValor(
        servicioId: servicioId,
        nombre: 'Energía',
        base: BaseConcepto.consumo,
        signo: SignoConcepto.suma,
        valor: Decimal.parse('500.5'),
        fechaEfectiva: DateTime(2026, 10, 1),
      );

      expect(conceptoId, isPositive);
      expect(
        await facturacion.existeNombreConcepto(servicioId, 'ENERGÍA'),
        isTrue,
      );
      expect(
        () => facturacion.crearConceptoConValor(
          servicioId: servicioId,
          nombre: 'energia',
          base: BaseConcepto.fijo,
          signo: SignoConcepto.suma,
          valor: Decimal.one,
          fechaEfectiva: DateTime(2026, 10, 1),
        ),
        throwsA(isA<NombreDuplicadoException>()),
      );
    });

    test('valida porcentajes y conceptos base', () async {
      final servicioId = await servicios.crearServicio(
        nombre: 'Luz',
        unidad: Unidad.kwh,
      );
      final otroServicio = await servicios.crearServicio(
        nombre: 'Agua',
        unidad: Unidad.m3,
      );
      final baseId = await facturacion.crearConceptoConValor(
        servicioId: servicioId,
        nombre: 'Consumo',
        base: BaseConcepto.fijo,
        signo: SignoConcepto.suma,
        valor: Decimal.fromInt(100),
        fechaEfectiva: DateTime(2026, 10, 1),
      );
      final baseAjenaId = await facturacion.crearConceptoConValor(
        servicioId: otroServicio,
        nombre: 'Consumo ajeno',
        base: BaseConcepto.fijo,
        signo: SignoConcepto.suma,
        valor: Decimal.fromInt(100),
        fechaEfectiva: DateTime(2026, 10, 1),
      );

      final porcentajeId = await facturacion.crearConceptoConValor(
        servicioId: servicioId,
        nombre: 'Alumbrado',
        base: BaseConcepto.porcentaje,
        signo: SignoConcepto.suma,
        valor: Decimal.fromInt(20),
        fechaEfectiva: DateTime(2026, 10, 1),
        conceptoBaseId: baseId,
      );
      expect(porcentajeId, isPositive);

      expect(
        () => facturacion.crearConceptoConValor(
          servicioId: servicioId,
          nombre: 'Otro porcentaje',
          base: BaseConcepto.porcentaje,
          signo: SignoConcepto.suma,
          valor: Decimal.fromInt(120),
          fechaEfectiva: DateTime(2026, 10, 1),
          conceptoBaseId: baseId,
        ),
        throwsA(isA<ValorConceptoInvalidoException>()),
      );

      expect(
        () => facturacion.crearConceptoConValor(
          servicioId: servicioId,
          nombre: 'Base ajena',
          base: BaseConcepto.porcentaje,
          signo: SignoConcepto.suma,
          valor: Decimal.fromInt(10),
          fechaEfectiva: DateTime(2026, 10, 1),
          conceptoBaseId: baseAjenaId,
        ),
        throwsA(isA<ConceptoBaseInvalidoException>()),
      );
    });

    test('agrega valores sin sobrescribir y consulta el vigente', () async {
      final servicioId = await servicios.crearServicio(
        nombre: 'Luz',
        unidad: Unidad.kwh,
      );
      final conceptoId = await facturacion.crearConceptoConValor(
        servicioId: servicioId,
        nombre: 'Aseo',
        base: BaseConcepto.fijo,
        signo: SignoConcepto.suma,
        valor: Decimal.fromInt(1000),
        fechaEfectiva: DateTime(2026, 10, 1),
      );
      await facturacion.agregarValor(
        conceptoId: conceptoId,
        valor: Decimal.fromInt(1200),
        fechaEfectiva: DateTime(2026, 11, 1),
      );

      final valores = await facturacion.obtenerValores(conceptoId);
      expect(valores, hasLength(2));
      expect(
        (await facturacion.valorVigente(
          conceptoId,
          DateTime(2026, 10, 15),
        ))?.valor,
        Decimal.fromInt(1000),
      );
      expect(
        (await facturacion.valorVigente(
          conceptoId,
          DateTime(2026, 11, 15),
        ))?.valor,
        Decimal.fromInt(1200),
      );

      final conValor = await facturacion.obtenerConceptosConValor(
        servicioId,
        DateTime(2026, 10, 15),
      );
      expect(conValor, hasLength(1));
      expect(conValor.single.valorVigente?.valor, Decimal.fromInt(1000));
      final stream = await facturacion
          .observarConceptosConValor(servicioId, DateTime(2026, 11, 15))
          .first;
      expect(stream.single.valorVigente?.valor, Decimal.fromInt(1200));
    });

    test('guarda configuración de corte y cierra períodos', () async {
      final servicioId = await servicios.crearServicio(
        nombre: 'Luz',
        unidad: Unidad.kwh,
      );
      await facturacion.guardarConfiguracionCorte(
        servicioId,
        diaCorte: 20,
        ajustarFestivos: false,
      );
      final configuracion = await facturacion.obtenerConfiguracionCorte(
        servicioId,
      );
      expect(configuracion.diaCorte, 20);
      expect(configuracion.ajustarFestivos, isFalse);

      await facturacion.guardarValorFacturado(
        servicioId,
        DateTime(2026, 11),
        Decimal.fromInt(50000),
      );
      final abierto = await facturacion.obtenerPeriodo(
        servicioId,
        DateTime(2026, 11),
      );
      expect(abierto?.valorFacturado, Decimal.fromInt(50000));
      expect(abierto?.estado, EstadoPeriodo.abierto);

      await facturacion.cerrarPeriodo(
        servicioId: servicioId,
        mes: DateTime(2026, 11),
        consumo: Decimal.fromInt(100),
        subtotal: Decimal.fromInt(60000),
        total: Decimal.fromInt(60000),
        detalle: '[]',
        fechaCorte: DateTime(2026, 11, 20),
        valorFacturado: Decimal.fromInt(50000),
      );
      final cerrado = await facturacion.obtenerPeriodo(
        servicioId,
        DateTime(2026, 11),
      );
      expect(cerrado?.estado, EstadoPeriodo.cerrado);
      expect(cerrado?.total, Decimal.fromInt(60000));
      expect(cerrado?.congeladoEn, isNotNull);

      await facturacion.guardarValorFacturado(
        servicioId,
        DateTime(2026, 11),
        Decimal.fromInt(99999),
      );
      final sinCambios = await facturacion.obtenerPeriodo(
        servicioId,
        DateTime(2026, 11),
      );
      expect(sinCambios?.valorFacturado, Decimal.fromInt(50000));
    });
  });

  group('AlmacenamientoFotosLocal', () {
    test('copia la foto con un nombre nuevo y nunca sobrescribe', () async {
      final raiz = await Directory.systemTemp.createTemp('miconsumo_fotos_');
      addTearDown(() => raiz.delete(recursive: true));
      final origen = File('${raiz.path}/origen.jpg')..writeAsStringSync('foto');

      final almacenamiento = AlmacenamientoFotosLocal(
        directorioBase: () async => raiz,
      );
      final primera = await almacenamiento.guardarDesde(origen.path);
      final segunda = await almacenamiento.guardarDesde(origen.path);

      expect(primera, isNot(segunda));
      expect(await almacenamiento.existe(primera), isTrue);
      expect(await almacenamiento.existe(segunda), isTrue);
      expect(File('${raiz.path}/$primera').readAsStringSync(), 'foto');
    });
  });
}
