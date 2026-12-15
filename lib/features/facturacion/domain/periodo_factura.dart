import 'package:decimal/decimal.dart';

enum EstadoPeriodo {
  abierto('abierto'),
  cerrado('cerrado');

  const EstadoPeriodo(this.valorDb);

  final String valorDb;

  static EstadoPeriodo desdeDb(String valor) {
    return EstadoPeriodo.values.firstWhere(
      (estado) => estado.valorDb == valor,
      orElse: () =>
          throw ArgumentError('Estado de período desconocido: $valor'),
    );
  }
}

class PeriodoFactura {
  const PeriodoFactura({
    required this.id,
    required this.servicioId,
    required this.mes,
    required this.estado,
    required this.creadoEn,
    required this.actualizadoEn,
    this.consumo,
    this.subtotal,
    this.total,
    this.valorFacturado,
    this.detalle,
    this.fechaCorte,
    this.congeladoEn,
  });

  final int id;
  final int servicioId;
  final DateTime mes;
  final EstadoPeriodo estado;
  final Decimal? consumo;
  final Decimal? subtotal;
  final Decimal? total;
  final Decimal? valorFacturado;
  final String? detalle;
  final DateTime? fechaCorte;
  final DateTime? congeladoEn;
  final DateTime creadoEn;
  final DateTime actualizadoEn;

  bool get cerrado => estado == EstadoPeriodo.cerrado;

  Decimal? get diferenciaContraFactura {
    if (total == null || valorFacturado == null) return null;
    return total! - valorFacturado!;
  }
}
