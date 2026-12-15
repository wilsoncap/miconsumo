import '../../domain/concepto.dart';

enum ErrorNombreConcepto { vacio, duplicado }

enum ErrorValorConcepto { invalido, porcentajeRango, baseRequerida }

class ConceptoFormState {
  const ConceptoFormState({
    required this.nombre,
    required this.base,
    required this.signo,
    required this.valorTexto,
    required this.fechaEfectiva,
    this.conceptoBaseId,
    this.errorNombre,
    this.errorValor,
    this.errorGeneral = false,
    this.guardando = false,
  });

  final String nombre;
  final BaseConcepto base;
  final SignoConcepto signo;
  final String valorTexto;
  final DateTime fechaEfectiva;
  final int? conceptoBaseId;
  final ErrorNombreConcepto? errorNombre;
  final ErrorValorConcepto? errorValor;
  final bool errorGeneral;
  final bool guardando;

  ConceptoFormState copyWith({
    String? nombre,
    BaseConcepto? base,
    SignoConcepto? signo,
    String? valorTexto,
    DateTime? fechaEfectiva,
    int? conceptoBaseId,
    bool limpiarConceptoBase = false,
    ErrorNombreConcepto? errorNombre,
    bool limpiarErrorNombre = false,
    ErrorValorConcepto? errorValor,
    bool limpiarErrorValor = false,
    bool? errorGeneral,
    bool? guardando,
  }) {
    return ConceptoFormState(
      nombre: nombre ?? this.nombre,
      base: base ?? this.base,
      signo: signo ?? this.signo,
      valorTexto: valorTexto ?? this.valorTexto,
      fechaEfectiva: fechaEfectiva ?? this.fechaEfectiva,
      conceptoBaseId: limpiarConceptoBase
          ? null
          : conceptoBaseId ?? this.conceptoBaseId,
      errorNombre: limpiarErrorNombre ? null : errorNombre ?? this.errorNombre,
      errorValor: limpiarErrorValor ? null : errorValor ?? this.errorValor,
      errorGeneral: errorGeneral ?? this.errorGeneral,
      guardando: guardando ?? this.guardando,
    );
  }
}
