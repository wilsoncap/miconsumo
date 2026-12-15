import 'package:decimal/decimal.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:miconsumo/features/facturacion/domain/calculo_factura.dart';
import 'package:miconsumo/features/facturacion/domain/concepto.dart';
import 'package:miconsumo/features/facturacion/domain/configuracion_corte.dart';
import 'package:miconsumo/features/facturacion/presentation/providers.dart';
import 'package:miconsumo/features/facturacion/presentation/state/factura_state.dart';
import 'package:miconsumo/features/facturacion/presentation/view/compartir_page.dart';
import 'package:miconsumo/features/facturacion/presentation/view/concepto_detalle_page.dart';
import 'package:miconsumo/features/facturacion/presentation/view/concepto_form_page.dart';
import 'package:miconsumo/features/facturacion/presentation/view/conceptos_page.dart';
import 'package:miconsumo/features/facturacion/presentation/view/configuracion_corte_page.dart';
import 'package:miconsumo/features/facturacion/presentation/view/factura_page.dart';
import 'package:miconsumo/features/mediciones/domain/calculo_consumo.dart';
import 'package:miconsumo/features/servicios/presentation/providers.dart';

import '../../../support/envoltorio.dart';
import '../../../support/fakes.dart';

void main() {
  inicializarFechasEspanol();

  final servicio = servicioDePrueba(nombre: 'Luz');
  final ahora = DateTime(2026, 11, 1);
  final concepto = Concepto(
    id: 1,
    servicioId: 1,
    nombre: 'Aseo',
    nombreNormalizado: 'aseo',
    base: BaseConcepto.fijo,
    signo: SignoConcepto.suma,
    activo: true,
    orden: 1,
    creadoEn: ahora,
    actualizadoEn: ahora,
  );
  final valor = ValorConcepto(
    id: 1,
    conceptoId: 1,
    valor: Decimal.fromInt(10000),
    fechaEfectiva: DateTime(2026, 10, 1),
    creadoEn: ahora,
  );
  final conceptoConValor = ConceptoConValor(
    concepto: concepto,
    valorVigente: valor,
  );
  final detalle = DetalleConceptoFactura(
    conceptoId: 1,
    nombre: 'Aseo',
    base: BaseConcepto.fijo,
    signo: SignoConcepto.suma,
    valor: Decimal.fromInt(10000),
    monto: Decimal.fromInt(10000),
  );
  final data = FacturaPageData(
    servicio: servicio,
    mes: DateTime(2026, 11),
    fechaCorte: DateTime(2026, 11, 16),
    cerrado: false,
    tieneLecturas: true,
    hayConceptos: true,
    completo: true,
    detalle: [detalle],
    lecturasDelMes: [
      lecturaDePrueba(id: 1, fecha: DateTime(2026, 11, 1), valor: '100'),
      lecturaDePrueba(id: 2, fecha: DateTime(2026, 11, 29), valor: '120'),
    ],
    tramos: <int, TramoConsumo>{},
    consumo: Decimal.fromInt(20),
    subtotal: Decimal.fromInt(10000),
    total: Decimal.fromInt(10000),
  );
  final configuracion = ConfiguracionCorte.inicial(1);

  Widget conOverrides({required Widget page, FacturaPageData? factura}) {
    return ProviderScope(
      overrides: [
        servicioProvider.overrideWith((ref, id) => Stream.value(servicio)),
        conceptosConValorProvider.overrideWith(
          (ref, id) => Stream.value([conceptoConValor]),
        ),
        configuracionCorteProvider.overrideWith(
          (ref, id) => Future.value(configuracion),
        ),
        facturaProvider.overrideWith(
          (ref, id) => Future.value(factura ?? data),
        ),
        conceptoProvider.overrideWith((ref, id) => Future.value(concepto)),
        valoresConceptoProvider.overrideWith(
          (ref, id) => Stream.value([valor]),
        ),
      ],
      child: envolverWidget(page),
    );
  }

  testWidgets('lista los conceptos con su valor vigente', (tester) async {
    await tester.pumpWidget(
      conOverrides(page: const ConceptosPage(servicioId: 1)),
    );
    await tester.pumpAndSettle();

    expect(find.text('Conceptos de facturación'), findsOneWidget);
    expect(find.text('Aseo'), findsOneWidget);
    expect(find.text('\$ 10.000'), findsOneWidget);
    expect(find.text('Monto fijo'), findsOneWidget);
    expect(find.byType(Switch), findsOneWidget);
    expect(find.text('Agregar concepto'), findsOneWidget);
  });

  testWidgets('el formulario de concepto muestra base, signo y valor', (
    tester,
  ) async {
    await tester.pumpWidget(
      conOverrides(page: const ConceptoFormPage(servicioId: 1)),
    );
    await tester.pumpAndSettle();

    expect(find.text('Nuevo concepto'), findsOneWidget);
    expect(find.text('Nombre del concepto'), findsOneWidget);
    expect(find.text('Monto fijo'), findsOneWidget);
    expect(find.text('Por consumo'), findsOneWidget);
    expect(find.text('Porcentaje de otro concepto'), findsOneWidget);
    expect(find.text('Suma'), findsOneWidget);
    expect(find.text('Resta'), findsOneWidget);
    expect(find.text('Guardar concepto'), findsOneWidget);
  });

  testWidgets('el detalle muestra el historial de valores', (tester) async {
    await tester.pumpWidget(
      conOverrides(
        page: const ConceptoDetallePage(servicioId: 1, conceptoId: 1),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Aseo'), findsOneWidget);
    expect(find.text('Historial de valores'), findsWidgets);
    expect(find.text('\$ 10.000'), findsWidgets);
    expect(find.text('Agregar valor'), findsOneWidget);
  });

  testWidgets('la configuración de corte muestra el próximo corte', (
    tester,
  ) async {
    await tester.pumpWidget(
      conOverrides(page: const ConfiguracionCortePage(servicioId: 1)),
    );
    await tester.pumpAndSettle();

    expect(find.text('Fechas de corte'), findsOneWidget);
    expect(find.text('Día de corte'), findsOneWidget);
    expect(find.textContaining('Próximo corte:'), findsOneWidget);
    expect(find.text('Próximos cortes'), findsOneWidget);
    await tester.drag(find.byType(ListView), const Offset(0, -500));
    await tester.pumpAndSettle();
    expect(find.text('Guardar configuración'), findsOneWidget);
  });

  testWidgets('la factura muestra consumo, conceptos y total', (tester) async {
    await tester.pumpWidget(
      conOverrides(page: const FacturaPage(servicioId: 1)),
    );
    await tester.pumpAndSettle();

    expect(find.text('Cálculo de la factura'), findsOneWidget);
    expect(find.text('Consumo del período'), findsOneWidget);
    expect(find.text('Conceptos aplicados'), findsOneWidget);
    expect(find.text('Aseo'), findsOneWidget);
    expect(find.text('Subtotal'), findsOneWidget);
    expect(find.text('Total'), findsOneWidget);
    expect(find.text('Cerrar período'), findsOneWidget);
  });

  testWidgets('la vista de compartir muestra la evidencia', (tester) async {
    await tester.pumpWidget(
      conOverrides(page: const CompartirPage(servicioId: 1)),
    );
    await tester.pumpAndSettle();

    expect(find.text('Compartir como protesta'), findsOneWidget);
    expect(find.text('Luz'), findsOneWidget);
    expect(find.text('Consumo'), findsOneWidget);
    expect(find.text('Factura estimada'), findsOneWidget);
    expect(find.text('Compartir'), findsOneWidget);
  });
}
