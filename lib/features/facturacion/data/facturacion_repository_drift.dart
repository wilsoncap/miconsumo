import 'package:decimal/decimal.dart';
import 'package:drift/drift.dart';

import '../../../app/data/app_database.dart';
import '../../../core/error/errores.dart';
import '../../../core/utils/fechas.dart';
import '../../../core/utils/texto.dart';
import '../domain/concepto.dart';
import '../domain/configuracion_corte.dart';
import '../domain/facturacion_repository.dart';
import '../domain/periodo_factura.dart';

class FacturacionRepositoryDrift implements FacturacionRepository {
  FacturacionRepositoryDrift(this._db);

  final AppDatabase _db;

  @override
  Stream<List<ConceptoConValor>> observarConceptosConValor(
    int servicioId,
    DateTime fecha,
  ) {
    final valor = _db.alias(_db.valoresConcepto, 'valor_vigente');
    final consulta = _db.select(_db.conceptos).join([
      leftOuterJoin(
        valor,
        valor.conceptoId.equalsExp(_db.conceptos.id) &
            valor.fechaEfectiva.isSmallerOrEqualValue(fecha),
      ),
    ])..where(_db.conceptos.servicioId.equals(servicioId));
    return consulta.watch().map((filas) => _agruparConceptos(filas, valor));
  }

  @override
  Future<List<ConceptoConValor>> obtenerConceptosConValor(
    int servicioId,
    DateTime fecha,
  ) async {
    final valor = _db.alias(_db.valoresConcepto, 'valor_vigente');
    final consulta = _db.select(_db.conceptos).join([
      leftOuterJoin(
        valor,
        valor.conceptoId.equalsExp(_db.conceptos.id) &
            valor.fechaEfectiva.isSmallerOrEqualValue(fecha),
      ),
    ])..where(_db.conceptos.servicioId.equals(servicioId));
    final filas = await consulta.get();
    return _agruparConceptos(filas, valor);
  }

  List<ConceptoConValor> _agruparConceptos(
    List<TypedResult> filas,
    TableInfo<ValoresConcepto, ValorConceptoRow> valor,
  ) {
    final porConcepto = <int, ConceptoConValor>{};
    for (final fila in filas) {
      final concepto = _conceptoDesdeRow(fila.readTable(_db.conceptos));
      final valorRow = fila.readTableOrNull(valor);
      final valorDominio = valorRow == null ? null : _valorDesdeRow(valorRow);
      final actual = porConcepto[concepto.id];
      if (actual == null) {
        porConcepto[concepto.id] = ConceptoConValor(
          concepto: concepto,
          valorVigente: valorDominio,
        );
        continue;
      }
      final actualValor = actual.valorVigente;
      if (valorDominio != null &&
          (actualValor == null ||
              valorDominio.fechaEfectiva.isAfter(actualValor.fechaEfectiva) ||
              (valorDominio.fechaEfectiva == actualValor.fechaEfectiva &&
                  valorDominio.id > actualValor.id))) {
        porConcepto[concepto.id] = ConceptoConValor(
          concepto: concepto,
          valorVigente: valorDominio,
        );
      }
    }

    final lista = porConcepto.values.toList()
      ..sort((a, b) {
        final porOrden = a.concepto.orden.compareTo(b.concepto.orden);
        return porOrden != 0
            ? porOrden
            : a.concepto.id.compareTo(b.concepto.id);
      });
    return lista;
  }

  @override
  Future<Concepto?> obtenerConcepto(int id) async {
    final fila = await (_db.select(
      _db.conceptos,
    )..where((tabla) => tabla.id.equals(id))).getSingleOrNull();
    return fila == null ? null : _conceptoDesdeRow(fila);
  }

  @override
  Future<bool> existeNombreConcepto(
    int servicioId,
    String nombre, {
    int? excluirId,
  }) async {
    final consulta = _db.select(_db.conceptos)
      ..where(
        (tabla) =>
            tabla.servicioId.equals(servicioId) &
            tabla.nombreNormalizado.equals(normalizarNombre(nombre)),
      );
    if (excluirId != null) {
      consulta.where((tabla) => tabla.id.equals(excluirId).not());
    }
    return (await consulta.getSingleOrNull()) != null;
  }

  @override
  Future<int> crearConceptoConValor({
    required int servicioId,
    required String nombre,
    required BaseConcepto base,
    required SignoConcepto signo,
    required Decimal valor,
    required DateTime fechaEfectiva,
    int? conceptoBaseId,
  }) {
    return _db.transaction(() async {
      final nombreLimpio = nombre.trim();
      if (nombreLimpio.isEmpty) {
        throw const ValorConceptoInvalidoException();
      }
      final normalizado = normalizarNombre(nombreLimpio);
      final existente =
          await (_db.select(_db.conceptos)..where(
                (tabla) =>
                    tabla.servicioId.equals(servicioId) &
                    tabla.nombreNormalizado.equals(normalizado),
              ))
              .getSingleOrNull();
      if (existente != null) {
        throw const NombreDuplicadoException();
      }

      if (valor < Decimal.zero) {
        throw const ValorConceptoInvalidoException();
      }
      if (base == BaseConcepto.porcentaje) {
        if (valor > Decimal.fromInt(100)) {
          throw const ValorConceptoInvalidoException();
        }
        if (conceptoBaseId == null || conceptoBaseId == 0) {
          throw const ConceptoBaseInvalidoException();
        }
        final baseConcepto =
            await (_db.select(_db.conceptos)..where(
                  (tabla) =>
                      tabla.id.equals(conceptoBaseId) &
                      tabla.servicioId.equals(servicioId),
                ))
                .getSingleOrNull();
        if (baseConcepto == null) {
          throw const ConceptoBaseInvalidoException();
        }
      }

      final consultaOrden = _db.selectOnly(_db.conceptos)
        ..addColumns([_db.conceptos.orden.max()])
        ..where(_db.conceptos.servicioId.equals(servicioId));
      final filaOrden = await consultaOrden.getSingle();
      final maxOrden = filaOrden.read(_db.conceptos.orden.max()) ?? 0;
      final ahora = DateTime.now();

      final conceptoId = await _db
          .into(_db.conceptos)
          .insert(
            ConceptosCompanion.insert(
              servicioId: servicioId,
              nombre: nombreLimpio,
              nombreNormalizado: normalizado,
              base: base.name,
              signo: signo.name,
              conceptoBaseId: Value(
                base == BaseConcepto.porcentaje ? conceptoBaseId : null,
              ),
              orden: Value(maxOrden + 1),
              creadoEn: ahora,
              actualizadoEn: ahora,
            ),
          );

      await _db
          .into(_db.valoresConcepto)
          .insert(
            ValoresConceptoCompanion.insert(
              conceptoId: conceptoId,
              valor: valor.toString(),
              fechaEfectiva: soloFecha(fechaEfectiva),
              creadoEn: ahora,
            ),
          );

      return conceptoId;
    });
  }

  @override
  Future<void> cambiarActivoConcepto(int id, {required bool activo}) async {
    await (_db.update(
      _db.conceptos,
    )..where((tabla) => tabla.id.equals(id))).write(
      ConceptosCompanion(
        activo: Value(activo),
        actualizadoEn: Value(DateTime.now()),
      ),
    );
  }

  @override
  Stream<List<ValorConcepto>> observarValores(int conceptoId) {
    final consulta = _db.select(_db.valoresConcepto)
      ..where((tabla) => tabla.conceptoId.equals(conceptoId))
      ..orderBy([
        (tabla) => OrderingTerm(
          expression: tabla.fechaEfectiva,
          mode: OrderingMode.desc,
        ),
        (tabla) => OrderingTerm(expression: tabla.id, mode: OrderingMode.desc),
      ]);
    return consulta.watch().map(
      (filas) => filas.map(_valorDesdeRow).toList(growable: false),
    );
  }

  @override
  Future<List<ValorConcepto>> obtenerValores(int conceptoId) async {
    final consulta = _db.select(_db.valoresConcepto)
      ..where((tabla) => tabla.conceptoId.equals(conceptoId))
      ..orderBy([
        (tabla) => OrderingTerm(
          expression: tabla.fechaEfectiva,
          mode: OrderingMode.desc,
        ),
        (tabla) => OrderingTerm(expression: tabla.id, mode: OrderingMode.desc),
      ]);
    final filas = await consulta.get();
    return filas.map(_valorDesdeRow).toList(growable: false);
  }

  @override
  Future<ValorConcepto?> valorVigente(int conceptoId, DateTime fecha) async {
    final consulta = _db.select(_db.valoresConcepto)
      ..where(
        (tabla) =>
            tabla.conceptoId.equals(conceptoId) &
            tabla.fechaEfectiva.isSmallerOrEqualValue(fecha),
      )
      ..orderBy([
        (tabla) => OrderingTerm(
          expression: tabla.fechaEfectiva,
          mode: OrderingMode.desc,
        ),
        (tabla) => OrderingTerm(expression: tabla.id, mode: OrderingMode.desc),
      ])
      ..limit(1);
    final fila = await consulta.getSingleOrNull();
    return fila == null ? null : _valorDesdeRow(fila);
  }

  @override
  Future<int> agregarValor({
    required int conceptoId,
    required Decimal valor,
    required DateTime fechaEfectiva,
  }) async {
    final concepto = await obtenerConcepto(conceptoId);
    if (concepto == null) {
      throw const ConceptoNoEncontradoException();
    }
    if (valor < Decimal.zero) {
      throw const ValorConceptoInvalidoException();
    }
    if (concepto.esPorcentaje && valor > Decimal.fromInt(100)) {
      throw const ValorConceptoInvalidoException();
    }
    return _db
        .into(_db.valoresConcepto)
        .insert(
          ValoresConceptoCompanion.insert(
            conceptoId: conceptoId,
            valor: valor.toString(),
            fechaEfectiva: soloFecha(fechaEfectiva),
            creadoEn: DateTime.now(),
          ),
        );
  }

  @override
  Future<ConfiguracionCorte> obtenerConfiguracionCorte(int servicioId) async {
    final fila = await (_db.select(
      _db.configuracionesCorte,
    )..where((tabla) => tabla.servicioId.equals(servicioId))).getSingleOrNull();
    if (fila == null) return ConfiguracionCorte.inicial(servicioId);
    return _configuracionDesdeRow(fila);
  }

  @override
  Future<void> guardarConfiguracionCorte(
    int servicioId, {
    required int diaCorte,
    required bool ajustarFestivos,
  }) async {
    if (diaCorte < 1 || diaCorte > 31) {
      throw const ValorConceptoInvalidoException();
    }
    final existente = await (_db.select(
      _db.configuracionesCorte,
    )..where((tabla) => tabla.servicioId.equals(servicioId))).getSingleOrNull();
    final ahora = DateTime.now();
    if (existente == null) {
      await _db
          .into(_db.configuracionesCorte)
          .insert(
            ConfiguracionesCorteCompanion.insert(
              servicioId: Value(servicioId),
              diaCorte: Value(diaCorte),
              ajustarFestivos: Value(ajustarFestivos),
              creadoEn: ahora,
              actualizadoEn: ahora,
            ),
          );
    } else {
      await (_db.update(
        _db.configuracionesCorte,
      )..where((tabla) => tabla.servicioId.equals(servicioId))).write(
        ConfiguracionesCorteCompanion(
          diaCorte: Value(diaCorte),
          ajustarFestivos: Value(ajustarFestivos),
          actualizadoEn: Value(ahora),
        ),
      );
    }
  }

  @override
  Stream<PeriodoFactura?> observarPeriodo(int servicioId, DateTime mes) {
    final consulta = _db.select(_db.periodosFactura)
      ..where(
        (tabla) =>
            tabla.servicioId.equals(servicioId) &
            tabla.anio.equals(mes.year) &
            tabla.mes.equals(mes.month),
      );
    return consulta.watchSingleOrNull().map(
      (fila) => fila == null ? null : _periodoDesdeRow(fila),
    );
  }

  @override
  Future<PeriodoFactura?> obtenerPeriodo(int servicioId, DateTime mes) async {
    final fila =
        await (_db.select(_db.periodosFactura)..where(
              (tabla) =>
                  tabla.servicioId.equals(servicioId) &
                  tabla.anio.equals(mes.year) &
                  tabla.mes.equals(mes.month),
            ))
            .getSingleOrNull();
    return fila == null ? null : _periodoDesdeRow(fila);
  }

  @override
  Future<void> guardarValorFacturado(
    int servicioId,
    DateTime mes,
    Decimal? valor,
  ) async {
    final existente =
        await (_db.select(_db.periodosFactura)..where(
              (tabla) =>
                  tabla.servicioId.equals(servicioId) &
                  tabla.anio.equals(mes.year) &
                  tabla.mes.equals(mes.month),
            ))
            .getSingleOrNull();
    final ahora = DateTime.now();
    if (existente == null) {
      await _db
          .into(_db.periodosFactura)
          .insert(
            PeriodosFacturaCompanion.insert(
              servicioId: servicioId,
              anio: mes.year,
              mes: mes.month,
              valorFacturado: Value(valor?.toString()),
              creadoEn: ahora,
              actualizadoEn: ahora,
            ),
          );
      return;
    }
    if (existente.estado == EstadoPeriodo.cerrado.valorDb) return;
    await (_db.update(
      _db.periodosFactura,
    )..where((tabla) => tabla.id.equals(existente.id))).write(
      PeriodosFacturaCompanion(
        valorFacturado: Value(valor?.toString()),
        actualizadoEn: Value(ahora),
      ),
    );
  }

  @override
  Future<void> cerrarPeriodo({
    required int servicioId,
    required DateTime mes,
    required Decimal consumo,
    required Decimal subtotal,
    required Decimal total,
    required String detalle,
    required DateTime fechaCorte,
    Decimal? valorFacturado,
  }) async {
    final existente =
        await (_db.select(_db.periodosFactura)..where(
              (tabla) =>
                  tabla.servicioId.equals(servicioId) &
                  tabla.anio.equals(mes.year) &
                  tabla.mes.equals(mes.month),
            ))
            .getSingleOrNull();
    if (existente?.estado == EstadoPeriodo.cerrado.valorDb) return;

    final ahora = DateTime.now();
    if (existente == null) {
      await _db
          .into(_db.periodosFactura)
          .insert(
            PeriodosFacturaCompanion.insert(
              servicioId: servicioId,
              anio: mes.year,
              mes: mes.month,
              estado: Value(EstadoPeriodo.cerrado.valorDb),
              consumo: Value(consumo.toString()),
              subtotal: Value(subtotal.toString()),
              total: Value(total.toString()),
              valorFacturado: Value(valorFacturado?.toString()),
              detalle: Value(detalle),
              fechaCorte: Value(fechaCorte),
              congeladoEn: Value(ahora),
              creadoEn: ahora,
              actualizadoEn: ahora,
            ),
          );
    } else {
      final valorFinal = valorFacturado?.toString() ?? existente.valorFacturado;
      await (_db.update(
        _db.periodosFactura,
      )..where((tabla) => tabla.id.equals(existente.id))).write(
        PeriodosFacturaCompanion(
          estado: Value(EstadoPeriodo.cerrado.valorDb),
          consumo: Value(consumo.toString()),
          subtotal: Value(subtotal.toString()),
          total: Value(total.toString()),
          valorFacturado: Value(valorFinal),
          detalle: Value(detalle),
          fechaCorte: Value(fechaCorte),
          congeladoEn: Value(ahora),
          actualizadoEn: Value(ahora),
        ),
      );
    }
  }

  @override
  Future<List<PeriodoFactura>> obtenerPeriodos(int servicioId) async {
    final consulta = _db.select(_db.periodosFactura)
      ..where((tabla) => tabla.servicioId.equals(servicioId))
      ..orderBy([
        (tabla) =>
            OrderingTerm(expression: tabla.anio, mode: OrderingMode.desc),
        (tabla) => OrderingTerm(expression: tabla.mes, mode: OrderingMode.desc),
      ]);
    final filas = await consulta.get();
    return filas.map(_periodoDesdeRow).toList(growable: false);
  }

  Concepto _conceptoDesdeRow(ConceptoRow fila) {
    return Concepto(
      id: fila.id,
      servicioId: fila.servicioId,
      nombre: fila.nombre,
      nombreNormalizado: fila.nombreNormalizado,
      base: BaseConcepto.desdeDb(fila.base),
      signo: SignoConcepto.desdeDb(fila.signo),
      conceptoBaseId: fila.conceptoBaseId,
      activo: fila.activo,
      orden: fila.orden,
      creadoEn: fila.creadoEn,
      actualizadoEn: fila.actualizadoEn,
    );
  }

  ValorConcepto _valorDesdeRow(ValorConceptoRow fila) {
    return ValorConcepto(
      id: fila.id,
      conceptoId: fila.conceptoId,
      valor: Decimal.parse(fila.valor),
      fechaEfectiva: soloFecha(fila.fechaEfectiva),
      creadoEn: fila.creadoEn,
    );
  }

  ConfiguracionCorte _configuracionDesdeRow(ConfiguracionCorteRow fila) {
    return ConfiguracionCorte(
      servicioId: fila.servicioId,
      diaCorte: fila.diaCorte,
      ajustarFestivos: fila.ajustarFestivos,
      creadoEn: fila.creadoEn,
      actualizadoEn: fila.actualizadoEn,
    );
  }

  PeriodoFactura _periodoDesdeRow(PeriodoFacturaRow fila) {
    return PeriodoFactura(
      id: fila.id,
      servicioId: fila.servicioId,
      mes: DateTime(fila.anio, fila.mes),
      estado: EstadoPeriodo.desdeDb(fila.estado),
      consumo: _decimalOpcional(fila.consumo),
      subtotal: _decimalOpcional(fila.subtotal),
      total: _decimalOpcional(fila.total),
      valorFacturado: _decimalOpcional(fila.valorFacturado),
      detalle: fila.detalle,
      fechaCorte: fila.fechaCorte,
      congeladoEn: fila.congeladoEn,
      creadoEn: fila.creadoEn,
      actualizadoEn: fila.actualizadoEn,
    );
  }

  Decimal? _decimalOpcional(String? valor) =>
      valor == null ? null : Decimal.tryParse(valor);
}
