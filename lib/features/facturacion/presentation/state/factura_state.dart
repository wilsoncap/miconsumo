import 'package:decimal/decimal.dart';

import '../../../mediciones/domain/calculo_consumo.dart';
import '../../../mediciones/domain/lectura.dart';
import '../../../servicios/domain/servicio.dart';
import '../../domain/calculo_factura.dart';
import '../../domain/periodo_factura.dart';

class FacturaPageData {
  const FacturaPageData({
    required this.servicio,
    required this.mes,
    required this.fechaCorte,
    required this.cerrado,
    required this.tieneLecturas,
    required this.hayConceptos,
    required this.completo,
    required this.detalle,
    required this.lecturasDelMes,
    required this.tramos,
    this.periodo,
    this.resumen,
    this.consumo,
    this.subtotal,
    this.total,
  });

  final Servicio servicio;
  final DateTime mes;
  final DateTime fechaCorte;
  final PeriodoFactura? periodo;
  final ResumenConsumo? resumen;
  final bool cerrado;
  final bool tieneLecturas;
  final bool hayConceptos;
  final bool completo;
  final List<DetalleConceptoFactura> detalle;
  final List<Lectura> lecturasDelMes;
  final Map<int, TramoConsumo> tramos;
  final Decimal? consumo;
  final Decimal? subtotal;
  final Decimal? total;

  Decimal? get valorFacturado => periodo?.valorFacturado;

  Decimal? get diferenciaContraFactura {
    if (total == null || valorFacturado == null) return null;
    return total! - valorFacturado!;
  }
}
