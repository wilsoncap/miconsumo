import 'package:decimal/decimal.dart';

import 'concepto.dart';
import 'configuracion_corte.dart';
import 'periodo_factura.dart';

abstract interface class FacturacionRepository {
  Stream<List<ConceptoConValor>> observarConceptosConValor(
    int servicioId,
    DateTime fecha,
  );

  Future<List<ConceptoConValor>> obtenerConceptosConValor(
    int servicioId,
    DateTime fecha,
  );

  Future<Concepto?> obtenerConcepto(int id);

  Future<bool> existeNombreConcepto(
    int servicioId,
    String nombre, {
    int? excluirId,
  });

  Future<int> crearConceptoConValor({
    required int servicioId,
    required String nombre,
    required BaseConcepto base,
    required SignoConcepto signo,
    required Decimal valor,
    required DateTime fechaEfectiva,
    int? conceptoBaseId,
  });

  Future<void> cambiarActivoConcepto(int id, {required bool activo});

  Stream<List<ValorConcepto>> observarValores(int conceptoId);

  Future<List<ValorConcepto>> obtenerValores(int conceptoId);

  Future<ValorConcepto?> valorVigente(int conceptoId, DateTime fecha);

  Future<int> agregarValor({
    required int conceptoId,
    required Decimal valor,
    required DateTime fechaEfectiva,
  });

  Future<ConfiguracionCorte> obtenerConfiguracionCorte(int servicioId);

  Future<void> guardarConfiguracionCorte(
    int servicioId, {
    required int diaCorte,
    required bool ajustarFestivos,
  });

  Stream<PeriodoFactura?> observarPeriodo(int servicioId, DateTime mes);

  Future<PeriodoFactura?> obtenerPeriodo(int servicioId, DateTime mes);

  Future<void> guardarValorFacturado(
    int servicioId,
    DateTime mes,
    Decimal? valor,
  );

  Future<void> cerrarPeriodo({
    required int servicioId,
    required DateTime mes,
    required Decimal consumo,
    required Decimal subtotal,
    required Decimal total,
    required String detalle,
    required DateTime fechaCorte,
    Decimal? valorFacturado,
  });

  Future<List<PeriodoFactura>> obtenerPeriodos(int servicioId);
}
