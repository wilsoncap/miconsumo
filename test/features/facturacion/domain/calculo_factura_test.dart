import 'package:decimal/decimal.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:miconsumo/features/facturacion/domain/calculo_factura.dart';
import 'package:miconsumo/features/facturacion/domain/concepto.dart';

Concepto concepto({
  required int id,
  required String nombre,
  required BaseConcepto base,
  SignoConcepto signo = SignoConcepto.suma,
  int? conceptoBaseId,
  bool activo = true,
  int orden = 0,
}) {
  final ahora = DateTime(2026, 10, 1);
  return Concepto(
    id: id,
    servicioId: 1,
    nombre: nombre,
    nombreNormalizado: nombre.toLowerCase(),
    base: base,
    signo: signo,
    conceptoBaseId: conceptoBaseId,
    activo: activo,
    orden: orden,
    creadoEn: ahora,
    actualizadoEn: ahora,
  );
}

ValorConcepto valor(int id, int conceptoId, String valor) {
  return ValorConcepto(
    id: id,
    conceptoId: conceptoId,
    valor: Decimal.parse(valor),
    fechaEfectiva: DateTime(2026, 10, 1),
    creadoEn: DateTime(2026, 10, 1),
  );
}

void main() {
  test('calcula conceptos fijos, por consumo y porcentaje', () {
    final conceptos = [
      concepto(id: 1, nombre: 'Energía', base: BaseConcepto.consumo),
      concepto(id: 2, nombre: 'Aseo', base: BaseConcepto.fijo, orden: 1),
      concepto(
        id: 3,
        nombre: 'Alumbrado',
        base: BaseConcepto.porcentaje,
        conceptoBaseId: 1,
        orden: 2,
      ),
    ];
    final valores = {
      1: valor(1, 1, '500.5'),
      2: valor(2, 2, '10000'),
      3: valor(3, 3, '20'),
    };

    final resultado = CalculadoraFactura.calcular(
      mes: DateTime(2026, 11),
      fechaCorte: DateTime(2026, 11, 16),
      consumo: Decimal.fromInt(100),
      conceptos: conceptos,
      valoresVigentes: valores,
    );

    expect(resultado.completo, isTrue);
    expect(resultado.hayConceptos, isTrue);
    expect(resultado.subtotal, Decimal.parse('70060'));
    expect(resultado.total, Decimal.parse('70060'));
    expect(resultado.detalle[0].monto, Decimal.parse('50050'));
    expect(resultado.detalle[1].monto, Decimal.parse('10000'));
    expect(resultado.detalle[2].monto, Decimal.parse('10010'));
  });

  test('aplica el signo de resta', () {
    final conceptos = [
      concepto(id: 1, nombre: 'Energía', base: BaseConcepto.consumo),
      concepto(
        id: 2,
        nombre: 'Alumbrado',
        base: BaseConcepto.porcentaje,
        signo: SignoConcepto.resta,
        conceptoBaseId: 1,
        orden: 1,
      ),
    ];
    final valores = {1: valor(1, 1, '500.5'), 2: valor(2, 2, '20')};

    final resultado = CalculadoraFactura.calcular(
      mes: DateTime(2026, 11),
      fechaCorte: DateTime(2026, 11, 16),
      consumo: Decimal.fromInt(100),
      conceptos: conceptos,
      valoresVigentes: valores,
    );

    expect(resultado.subtotal, Decimal.parse('40040'));
    expect(resultado.total, Decimal.parse('40040'));
  });

  test('marca los conceptos sin valor vigente', () {
    final conceptos = [
      concepto(id: 1, nombre: 'Aseo', base: BaseConcepto.fijo),
      concepto(id: 2, nombre: 'Energía', base: BaseConcepto.consumo),
    ];

    final resultado = CalculadoraFactura.calcular(
      mes: DateTime(2026, 11),
      fechaCorte: DateTime(2026, 11, 16),
      consumo: Decimal.fromInt(100),
      conceptos: conceptos,
      valoresVigentes: {1: valor(1, 1, '5000')},
    );

    expect(resultado.completo, isFalse);
    expect(resultado.hayConceptos, isTrue);
    expect(resultado.detalle[1].error, ErrorCalculoConcepto.sinValor);
    expect(resultado.total, Decimal.parse('5000'));
  });

  test('detecta referencias circulares', () {
    final conceptos = [
      concepto(
        id: 1,
        nombre: 'A',
        base: BaseConcepto.porcentaje,
        conceptoBaseId: 2,
      ),
      concepto(
        id: 2,
        nombre: 'B',
        base: BaseConcepto.porcentaje,
        conceptoBaseId: 1,
        orden: 1,
      ),
    ];
    final valores = {1: valor(1, 1, '10'), 2: valor(2, 2, '10')};

    final resultado = CalculadoraFactura.calcular(
      mes: DateTime(2026, 11),
      fechaCorte: DateTime(2026, 11, 16),
      consumo: Decimal.zero,
      conceptos: conceptos,
      valoresVigentes: valores,
    );

    expect(resultado.completo, isFalse);
    expect(
      resultado.detalle.any(
        (detalle) => detalle.error == ErrorCalculoConcepto.ciclo,
      ),
      isTrue,
    );
  });

  test('redondea el total una sola vez al final', () {
    final conceptos = [
      concepto(id: 1, nombre: 'A', base: BaseConcepto.fijo),
      concepto(id: 2, nombre: 'B', base: BaseConcepto.fijo, orden: 1),
    ];
    final valores = {1: valor(1, 1, '0.5'), 2: valor(2, 2, '0.4')};

    final resultado = CalculadoraFactura.calcular(
      mes: DateTime(2026, 11),
      fechaCorte: DateTime(2026, 11, 16),
      consumo: Decimal.zero,
      conceptos: conceptos,
      valoresVigentes: valores,
    );

    expect(resultado.subtotal, Decimal.parse('0.9'));
    expect(resultado.total, Decimal.one);
  });

  test('marca porcentajes fuera de rango', () {
    final conceptos = [
      concepto(id: 1, nombre: 'A', base: BaseConcepto.fijo),
      concepto(
        id: 2,
        nombre: 'B',
        base: BaseConcepto.porcentaje,
        conceptoBaseId: 1,
        orden: 1,
      ),
    ];
    final valores = {1: valor(1, 1, '100'), 2: valor(2, 2, '120')};

    final resultado = CalculadoraFactura.calcular(
      mes: DateTime(2026, 11),
      fechaCorte: DateTime(2026, 11, 16),
      consumo: Decimal.zero,
      conceptos: conceptos,
      valoresVigentes: valores,
    );

    expect(
      resultado.detalle[1].error,
      ErrorCalculoConcepto.porcentajeFueraDeRango,
    );
  });
}
