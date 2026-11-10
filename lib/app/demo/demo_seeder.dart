import 'dart:io';

import 'package:decimal/decimal.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import '../../features/facturacion/domain/concepto.dart';
import '../../features/facturacion/domain/facturacion_repository.dart';
import '../../features/mediciones/data/photo_storage.dart';
import '../../features/mediciones/domain/lectura_repository.dart';
import '../../features/servicios/domain/servicio_repository.dart';
import '../../features/servicios/domain/unidad.dart';
import '../di/providers.dart';

class DemoSeeder {
  DemoSeeder({
    required this.servicios,
    required this.lecturas,
    required this.fotos,
    required this.facturacion,
  });

  final ServicioRepository servicios;
  final LecturaRepository lecturas;
  final PhotoStorage fotos;
  final FacturacionRepository facturacion;

  static const String _assetMedidor = 'assets/demo/medidor.png';

  Future<void> cargar() async {
    final rutaFoto = await _prepararFoto();
    try {
      final luz = await _crearServicio(
        nombre: 'Luz',
        unidad: Unidad.kwh,
        contrato: '12345-2026',
      );
      if (luz != null) {
        await _registrar(luz, DateTime(2026, 9, 30), '44555');
        await _registrar(luz, DateTime(2026, 10, 31), '44842');
        await _registrar(luz, DateTime(2026, 11, 1), '44850');
        await _registrar(luz, DateTime(2026, 11, 5), '44892');
        await _registrar(luz, DateTime(2026, 11, 9), '44935');
        await _registrar(luz, DateTime(2026, 11, 13), '44970');
        await _registrar(luz, DateTime(2026, 11, 13), '44978');
        await _registrar(luz, DateTime(2026, 11, 17), '45020');
        await _registrar(luz, DateTime(2026, 11, 21), '45063');
        await _registrar(luz, DateTime(2026, 11, 25), '45106');
        await _registrar(
          luz,
          DateTime(2026, 11, 29),
          '45151',
          rutaFoto: rutaFoto,
        );
        await _crearConceptosLuz(luz);
      }

      final agua = await _crearServicio(
        nombre: 'Agua',
        unidad: Unidad.m3,
        contrato: '88421',
      );
      if (agua != null) {
        await _registrar(agua, DateTime(2026, 9, 30), '1216');
        await _registrar(agua, DateTime(2026, 10, 31), '1238');
        await _registrar(agua, DateTime(2026, 11, 1), '1240');
        await _registrar(agua, DateTime(2026, 11, 6), '1244');
        await _registrar(agua, DateTime(2026, 11, 12), '1249');
        await _registrar(agua, DateTime(2026, 11, 18), '1253');
        await _registrar(agua, DateTime(2026, 11, 24), '1258');
        await _registrar(agua, DateTime(2026, 11, 29), '1262');
        await _crearConceptosAgua(agua);
      }

      final gas = await _crearServicio(nombre: 'Gas', unidad: Unidad.m3);
      if (gas != null) {
        await _registrar(gas, DateTime(2026, 9, 30), '3380');
        await _registrar(gas, DateTime(2026, 10, 31), '3410');
        await _registrar(gas, DateTime(2026, 11, 2), '3415');
        await _registrar(gas, DateTime(2026, 11, 9), '3421');
        await _registrar(gas, DateTime(2026, 11, 16), '3427');
        await _registrar(gas, DateTime(2026, 11, 23), '3433');
        await _registrar(gas, DateTime(2026, 11, 29), '3438');
        await _crearConceptoConsumo(gas, valor: '1800');
      }

      final pipeta = await _crearServicio(
        nombre: 'Gas pipeta',
        unidad: Unidad.kg,
      );
      if (pipeta != null) {
        await servicios.cambiarActivo(pipeta, activo: false);
      }
    } finally {
      if (rutaFoto != null) {
        await _borrarTemporal();
      }
    }
  }

  Future<void> _crearConceptosLuz(int servicioId) async {
    if (await facturacion.existeNombreConcepto(servicioId, 'Consumo')) {
      return;
    }
    final consumoId = await facturacion.crearConceptoConValor(
      servicioId: servicioId,
      nombre: 'Consumo',
      base: BaseConcepto.consumo,
      signo: SignoConcepto.suma,
      valor: Decimal.parse('650'),
      fechaEfectiva: DateTime(2026, 9, 1),
    );
    await facturacion.crearConceptoConValor(
      servicioId: servicioId,
      nombre: 'Alumbrado público',
      base: BaseConcepto.porcentaje,
      signo: SignoConcepto.suma,
      valor: Decimal.fromInt(20),
      fechaEfectiva: DateTime(2026, 9, 1),
      conceptoBaseId: consumoId,
    );
    await facturacion.crearConceptoConValor(
      servicioId: servicioId,
      nombre: 'Aseo',
      base: BaseConcepto.fijo,
      signo: SignoConcepto.suma,
      valor: Decimal.fromInt(12000),
      fechaEfectiva: DateTime(2026, 9, 1),
    );
  }

  Future<void> _crearConceptosAgua(int servicioId) async {
    if (await facturacion.existeNombreConcepto(servicioId, 'Consumo')) {
      return;
    }
    await _crearConceptoConsumo(servicioId, valor: '2500');
    await facturacion.crearConceptoConValor(
      servicioId: servicioId,
      nombre: 'Aseo',
      base: BaseConcepto.fijo,
      signo: SignoConcepto.suma,
      valor: Decimal.fromInt(12000),
      fechaEfectiva: DateTime(2026, 9, 1),
    );
  }

  Future<void> _crearConceptoConsumo(
    int servicioId, {
    required String valor,
  }) async {
    if (await facturacion.existeNombreConcepto(servicioId, 'Consumo')) {
      return;
    }
    await facturacion.crearConceptoConValor(
      servicioId: servicioId,
      nombre: 'Consumo',
      base: BaseConcepto.consumo,
      signo: SignoConcepto.suma,
      valor: Decimal.parse(valor),
      fechaEfectiva: DateTime(2026, 9, 1),
    );
  }

  Future<int?> _crearServicio({
    required String nombre,
    required Unidad unidad,
    String? contrato,
  }) async {
    if (await servicios.existeNombre(nombre)) return null;
    return servicios.crearServicio(
      nombre: nombre,
      unidad: unidad,
      etiquetaContrato: contrato,
    );
  }

  Future<void> _registrar(
    int servicioId,
    DateTime fecha,
    String valor, {
    String? rutaFoto,
  }) {
    return lecturas.registrarLectura(
      servicioId: servicioId,
      fecha: fecha,
      valor: Decimal.parse(valor),
      rutaFoto: rutaFoto,
    );
  }

  Future<String?> _prepararFoto() async {
    try {
      final datos = await rootBundle.load(_assetMedidor);
      final temporal = await getTemporaryDirectory();
      final archivo = File(p.join(temporal.path, 'medidor_demo.png'));
      await archivo.writeAsBytes(datos.buffer.asUint8List(), flush: true);
      _temporal = archivo;
      return await fotos.guardarDesde(archivo.path);
    } catch (_) {
      return null;
    }
  }

  File? _temporal;

  Future<void> _borrarTemporal() async {
    try {
      await _temporal?.delete();
    } catch (_) {
      // El archivo temporal puede haber sido limpiado por el sistema.
    }
    _temporal = null;
  }
}

final demoSeederProvider = Provider<DemoSeeder>(
  (ref) => DemoSeeder(
    servicios: ref.watch(servicioRepositoryProvider),
    lecturas: ref.watch(lecturaRepositoryProvider),
    fotos: ref.watch(photoStorageProvider),
    facturacion: ref.watch(facturacionRepositoryProvider),
  ),
);
