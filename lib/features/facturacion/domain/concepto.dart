import 'package:decimal/decimal.dart';

enum BaseConcepto {
  fijo('fijo'),
  consumo('consumo'),
  porcentaje('porcentaje');

  const BaseConcepto(this.valorDb);

  final String valorDb;

  static BaseConcepto desdeDb(String valor) {
    return BaseConcepto.values.firstWhere(
      (base) => base.valorDb == valor,
      orElse: () => throw ArgumentError('Base de concepto desconocida: $valor'),
    );
  }
}

enum SignoConcepto {
  suma('suma'),
  resta('resta');

  const SignoConcepto(this.valorDb);

  final String valorDb;

  static SignoConcepto desdeDb(String valor) {
    return SignoConcepto.values.firstWhere(
      (signo) => signo.valorDb == valor,
      orElse: () => throw ArgumentError('Signo desconocido: $valor'),
    );
  }
}

class Concepto {
  const Concepto({
    required this.id,
    required this.servicioId,
    required this.nombre,
    required this.nombreNormalizado,
    required this.base,
    required this.signo,
    required this.activo,
    required this.orden,
    required this.creadoEn,
    required this.actualizadoEn,
    this.conceptoBaseId,
  });

  final int id;
  final int servicioId;
  final String nombre;
  final String nombreNormalizado;
  final BaseConcepto base;
  final SignoConcepto signo;
  final int? conceptoBaseId;
  final bool activo;
  final int orden;
  final DateTime creadoEn;
  final DateTime actualizadoEn;

  bool get esPorcentaje => base == BaseConcepto.porcentaje;
}

class ValorConcepto {
  const ValorConcepto({
    required this.id,
    required this.conceptoId,
    required this.valor,
    required this.fechaEfectiva,
    required this.creadoEn,
  });

  final int id;
  final int conceptoId;
  final Decimal valor;
  final DateTime fechaEfectiva;
  final DateTime creadoEn;
}

class ConceptoConValor {
  const ConceptoConValor({required this.concepto, this.valorVigente});

  final Concepto concepto;
  final ValorConcepto? valorVigente;
}
