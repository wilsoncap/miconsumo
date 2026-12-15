class ConfiguracionCorte {
  const ConfiguracionCorte({
    required this.servicioId,
    required this.diaCorte,
    required this.ajustarFestivos,
    required this.creadoEn,
    required this.actualizadoEn,
  });

  final int servicioId;
  final int diaCorte;
  final bool ajustarFestivos;
  final DateTime creadoEn;
  final DateTime actualizadoEn;

  factory ConfiguracionCorte.inicial(int servicioId) {
    final ahora = DateTime.now();
    return ConfiguracionCorte(
      servicioId: servicioId,
      diaCorte: 15,
      ajustarFestivos: true,
      creadoEn: ahora,
      actualizadoEn: ahora,
    );
  }
}
