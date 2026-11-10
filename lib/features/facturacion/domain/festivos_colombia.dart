/// Festivos colombianos y ajuste de la fecha de corte.
class FestivosColombia {
  const FestivosColombia._();

  static final Map<int, Set<String>> _cache = {};

  static bool esFestivo(DateTime fecha) {
    return _festivosDe(fecha.year).contains(_clave(fecha));
  }

  static Set<DateTime> festivosDe(int anio) {
    final festivos = <DateTime>[];
    void agregar(DateTime fecha) =>
        festivos.add(DateTime(fecha.year, fecha.month, fecha.day));

    // Festivos de fecha fija.
    agregar(DateTime(anio, 1, 1));
    agregar(DateTime(anio, 5, 1));
    agregar(DateTime(anio, 7, 20));
    agregar(DateTime(anio, 8, 7));
    agregar(DateTime(anio, 11, 11));
    agregar(DateTime(anio, 12, 8));
    agregar(DateTime(anio, 12, 25));

    // Semana Santa.
    final pascua = _pascua(anio);
    agregar(pascua.subtract(const Duration(days: 3))); // Jueves Santo
    agregar(pascua.subtract(const Duration(days: 2))); // Viernes Santo

    // Festivos trasladados al lunes siguiente (Ley Emiliani).
    agregar(_siguienteLunes(DateTime(anio, 1, 6)));
    agregar(_siguienteLunes(DateTime(anio, 3, 19)));
    agregar(_siguienteLunes(DateTime(anio, 6, 29)));
    agregar(_siguienteLunes(DateTime(anio, 8, 15)));
    agregar(_siguienteLunes(DateTime(anio, 10, 12)));
    agregar(_siguienteLunes(DateTime(anio, 11, 1)));

    // Ascensión, Corpus Christi y Sagrado Corazón (ya caen en lunes).
    agregar(pascua.add(const Duration(days: 43)));
    agregar(pascua.add(const Duration(days: 64)));
    agregar(pascua.add(const Duration(days: 71)));

    return festivos.toSet();
  }

  static DateTime siguienteDiaHabil(DateTime fecha) {
    var actual = DateTime(fecha.year, fecha.month, fecha.day);
    while (actual.weekday == DateTime.saturday ||
        actual.weekday == DateTime.sunday ||
        esFestivo(actual)) {
      actual = actual.add(const Duration(days: 1));
    }
    return actual;
  }

  static DateTime fechaCorteDelMes(
    DateTime mes, {
    required int diaCorte,
    required bool ajustarFestivos,
  }) {
    final ultimoDia = DateTime(mes.year, mes.month + 1, 0).day;
    final dia = diaCorte.clamp(1, ultimoDia);
    final base = DateTime(mes.year, mes.month, dia);
    return ajustarFestivos ? siguienteDiaHabil(base) : base;
  }

  static DateTime _siguienteLunes(DateTime fecha) {
    var actual = DateTime(fecha.year, fecha.month, fecha.day);
    while (actual.weekday != DateTime.monday) {
      actual = actual.add(const Duration(days: 1));
    }
    return actual;
  }

  static Set<String> _festivosDe(int anio) {
    return _cache.putIfAbsent(anio, () => festivosDe(anio).map(_clave).toSet());
  }

  static String _clave(DateTime fecha) =>
      '${fecha.year}-${fecha.month}-${fecha.day}';

  /// Algoritmo gregoriano de Meeus/Jones/Butcher.
  static DateTime _pascua(int anio) {
    final a = anio % 19;
    final b = anio ~/ 100;
    final c = anio % 100;
    final d = b ~/ 4;
    final e = b % 4;
    final f = (b + 8) ~/ 25;
    final g = (b - f + 1) ~/ 3;
    final h = (19 * a + b - d - g + 15) % 30;
    final i = c ~/ 4;
    final k = c % 4;
    final l = (32 + 2 * e + 2 * i - h - k) % 7;
    final m = (a + 11 * h + 22 * l) ~/ 451;
    final mes = (h + l - 7 * m + 114) ~/ 31;
    final dia = ((h + l - 7 * m + 114) % 31) + 1;
    return DateTime(anio, mes, dia);
  }
}
