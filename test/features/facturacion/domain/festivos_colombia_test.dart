import 'package:flutter_test/flutter_test.dart';
import 'package:miconsumo/features/facturacion/domain/festivos_colombia.dart';

void main() {
  group('FestivosColombia', () {
    test('reconoce festivos fijos y de Semana Santa', () {
      expect(FestivosColombia.esFestivo(DateTime(2026, 1, 1)), isTrue);
      expect(FestivosColombia.esFestivo(DateTime(2026, 7, 20)), isTrue);
      expect(FestivosColombia.esFestivo(DateTime(2026, 8, 7)), isTrue);
      expect(FestivosColombia.esFestivo(DateTime(2026, 12, 25)), isTrue);
      // Pascua 2026: 5 de abril.
      expect(FestivosColombia.esFestivo(DateTime(2026, 4, 2)), isTrue);
      expect(FestivosColombia.esFestivo(DateTime(2026, 4, 3)), isTrue);
    });

    test('traslada los festivos de Ley Emiliani al lunes', () {
      // Epifanía 2026: martes 6 de enero, se traslada al lunes 12.
      expect(FestivosColombia.esFestivo(DateTime(2026, 1, 6)), isFalse);
      expect(FestivosColombia.esFestivo(DateTime(2026, 1, 12)), isTrue);
      // San Pedro y San Pablo 2026: lunes 29 de junio.
      expect(FestivosColombia.esFestivo(DateTime(2026, 6, 29)), isTrue);
    });

    test('ajusta el corte si cae en domingo o festivo', () {
      final sinAjuste = FestivosColombia.fechaCorteDelMes(
        DateTime(2026, 11),
        diaCorte: 15,
        ajustarFestivos: false,
      );
      final ajustado = FestivosColombia.fechaCorteDelMes(
        DateTime(2026, 11),
        diaCorte: 15,
        ajustarFestivos: true,
      );

      expect(sinAjuste, DateTime(2026, 11, 15));
      expect(ajustado, DateTime(2026, 11, 16));
    });

    test('limita el día de corte al último día del mes', () {
      final corte = FestivosColombia.fechaCorteDelMes(
        DateTime(2026, 11),
        diaCorte: 31,
        ajustarFestivos: false,
      );
      expect(corte, DateTime(2026, 11, 30));
    });
  });
}
