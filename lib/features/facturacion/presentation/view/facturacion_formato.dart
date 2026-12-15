import 'package:decimal/decimal.dart';

import '../../../../core/utils/numeros.dart';
import '../../../../l10n/app_localizations.dart';
import '../../domain/concepto.dart';

String signoTexto(SignoConcepto signo) =>
    signo == SignoConcepto.suma ? '+' : '−';

String etiquetaBase(AppLocalizations l10n, BaseConcepto base) {
  return switch (base) {
    BaseConcepto.fijo => l10n.baseFijo,
    BaseConcepto.consumo => l10n.baseConsumo,
    BaseConcepto.porcentaje => l10n.basePorcentaje,
  };
}

String descripcionBaseConcepto(
  AppLocalizations l10n,
  Concepto concepto, {
  String? nombreConceptoBase,
}) {
  if (concepto.base == BaseConcepto.porcentaje) {
    final base = l10n.basePorcentaje;
    return nombreConceptoBase == null ? base : '$base: $nombreConceptoBase';
  }
  return switch (concepto.base) {
    BaseConcepto.fijo => l10n.baseFijo,
    BaseConcepto.consumo => l10n.baseConsumo,
    BaseConcepto.porcentaje => l10n.basePorcentaje,
  };
}

String formatearMonto(Decimal? monto) {
  if (monto == null) return '—';
  final texto = r'$ ' + formatearDecimal(monto.abs(), maxDecimales: 2);
  return monto < Decimal.zero ? '−$texto' : texto;
}

String descripcionValorConcepto(
  AppLocalizations l10n,
  Concepto concepto,
  Decimal? valor,
  String unidad,
) {
  if (valor == null) return l10n.sinValorVigente;
  final formateado = formatearDecimal(valor, maxDecimales: 2);
  return switch (concepto.base) {
    BaseConcepto.fijo => '\$ $formateado',
    BaseConcepto.consumo => '\$ $formateado / $unidad',
    BaseConcepto.porcentaje => '$formateado %',
  };
}
