import 'dart:convert';

import 'package:decimal/decimal.dart';

import 'concepto.dart';

enum ErrorCalculoConcepto {
  sinValor,
  ciclo,
  baseInvalida,
  porcentajeFueraDeRango,
}

class ConceptoCalculado {
  const ConceptoCalculado({
    required this.concepto,
    required this.valor,
    required this.monto,
    this.error,
  });

  final Concepto concepto;
  final ValorConcepto? valor;
  final Decimal? monto;
  final ErrorCalculoConcepto? error;

  bool get valido => monto != null && error == null;

  DetalleConceptoFactura get detalle => DetalleConceptoFactura(
    conceptoId: concepto.id,
    nombre: concepto.nombre,
    base: concepto.base,
    signo: concepto.signo,
    valor: valor?.valor,
    monto: monto,
    error: error,
  );
}

class DetalleConceptoFactura {
  const DetalleConceptoFactura({
    required this.conceptoId,
    required this.nombre,
    required this.base,
    required this.signo,
    this.valor,
    this.monto,
    this.error,
  });

  final int conceptoId;
  final String nombre;
  final BaseConcepto base;
  final SignoConcepto signo;
  final Decimal? valor;
  final Decimal? monto;
  final ErrorCalculoConcepto? error;

  Map<String, Object?> toJson() {
    return {
      'conceptoId': conceptoId,
      'nombre': nombre,
      'base': base.name,
      'signo': signo.name,
      'valor': valor?.toString(),
      'monto': monto?.toString(),
      'error': error?.name,
    };
  }

  factory DetalleConceptoFactura.fromJson(Map<String, Object?> json) {
    return DetalleConceptoFactura(
      conceptoId: (json['conceptoId'] as num?)?.toInt() ?? 0,
      nombre: json['nombre'] as String? ?? '',
      base: BaseConcepto.desdeDb(json['base'] as String? ?? 'fijo'),
      signo: SignoConcepto.desdeDb(json['signo'] as String? ?? 'suma'),
      valor: Decimal.tryParse(json['valor'] as String? ?? ''),
      monto: Decimal.tryParse(json['monto'] as String? ?? ''),
      error: _errorDesde(json['error'] as String?),
    );
  }

  static List<DetalleConceptoFactura> listaDesdeJson(String? json) {
    if (json == null || json.isEmpty) return const [];
    final datos = jsonDecode(json) as List<dynamic>;
    return datos
        .map(
          (item) => DetalleConceptoFactura.fromJson(
            (item as Map).cast<String, Object?>(),
          ),
        )
        .toList(growable: false);
  }

  static String listaToJson(Iterable<DetalleConceptoFactura> detalle) {
    return jsonEncode(detalle.map((item) => item.toJson()).toList());
  }

  static ErrorCalculoConcepto? _errorDesde(String? valor) {
    if (valor == null) return null;
    for (final error in ErrorCalculoConcepto.values) {
      if (error.name == valor) return error;
    }
    return null;
  }
}

class ResultadoFactura {
  const ResultadoFactura({
    required this.mes,
    required this.fechaCorte,
    required this.consumo,
    required this.conceptos,
    required this.subtotal,
    required this.total,
    required this.completo,
    required this.hayConceptos,
  });

  final DateTime mes;
  final DateTime fechaCorte;
  final Decimal consumo;
  final List<ConceptoCalculado> conceptos;
  final Decimal subtotal;
  final Decimal total;
  final bool completo;
  final bool hayConceptos;

  List<DetalleConceptoFactura> get detalle =>
      conceptos.map((concepto) => concepto.detalle).toList(growable: false);

  String get detalleJson => jsonEncode(
    detalle.map((concepto) => concepto.toJson()).toList(growable: false),
  );

  Decimal? diferenciaContra(Decimal? valorFacturado) {
    if (valorFacturado == null) return null;
    return total - valorFacturado;
  }
}

class CalculadoraFactura {
  const CalculadoraFactura._();

  static ResultadoFactura calcular({
    required DateTime mes,
    required DateTime fechaCorte,
    required Decimal consumo,
    required List<Concepto> conceptos,
    required Map<int, ValorConcepto?> valoresVigentes,
  }) {
    final porId = {for (final concepto in conceptos) concepto.id: concepto};
    final activos = conceptos.where((concepto) => concepto.activo).toList()
      ..sort((a, b) {
        final porOrden = a.orden.compareTo(b.orden);
        return porOrden != 0 ? porOrden : a.id.compareTo(b.id);
      });

    final memo = <int, ConceptoCalculado>{};
    final enProceso = <int>{};

    ConceptoCalculado resolver(Concepto concepto) {
      final existente = memo[concepto.id];
      if (existente != null) return existente;

      if (enProceso.contains(concepto.id)) {
        final error = ConceptoCalculado(
          concepto: concepto,
          valor: null,
          monto: null,
          error: ErrorCalculoConcepto.ciclo,
        );
        memo[concepto.id] = error;
        return error;
      }

      final valor = valoresVigentes[concepto.id];
      if (valor == null) {
        final error = ConceptoCalculado(
          concepto: concepto,
          valor: null,
          monto: null,
          error: ErrorCalculoConcepto.sinValor,
        );
        memo[concepto.id] = error;
        return error;
      }

      enProceso.add(concepto.id);
      Decimal? monto;
      ErrorCalculoConcepto? error;

      switch (concepto.base) {
        case BaseConcepto.fijo:
          monto = valor.valor;
        case BaseConcepto.consumo:
          monto = valor.valor * consumo;
        case BaseConcepto.porcentaje:
          if (valor.valor < Decimal.zero ||
              valor.valor > Decimal.fromInt(100)) {
            error = ErrorCalculoConcepto.porcentajeFueraDeRango;
            break;
          }
          final baseId = concepto.conceptoBaseId;
          final base = baseId == null ? null : porId[baseId];
          if (base == null || !base.activo) {
            error = ErrorCalculoConcepto.baseInvalida;
            break;
          }
          final calculoBase = resolver(base);
          if (calculoBase.monto == null) {
            error = calculoBase.error ?? ErrorCalculoConcepto.baseInvalida;
            break;
          }
          monto =
              (calculoBase.monto!.abs() * valor.valor / Decimal.fromInt(100))
                  .toDecimal(scaleOnInfinitePrecision: 6);
      }

      enProceso.remove(concepto.id);

      if (monto != null && concepto.signo == SignoConcepto.resta) {
        monto = -monto;
      }

      final calculado = ConceptoCalculado(
        concepto: concepto,
        valor: valor,
        monto: monto,
        error: error,
      );
      memo[concepto.id] = calculado;
      return calculado;
    }

    final calculados = activos.map(resolver).toList(growable: false);
    final subtotal = calculados.fold(
      Decimal.zero,
      (suma, concepto) =>
          concepto.monto == null ? suma : suma + concepto.monto!,
    );
    final completo =
        calculados.isNotEmpty &&
        calculados.every((concepto) => concepto.valido);

    return ResultadoFactura(
      mes: DateTime(mes.year, mes.month),
      fechaCorte: fechaCorte,
      consumo: consumo,
      conceptos: calculados,
      subtotal: subtotal,
      total: subtotal.round(scale: 0),
      completo: completo,
      hayConceptos: calculados.isNotEmpty,
    );
  }
}
