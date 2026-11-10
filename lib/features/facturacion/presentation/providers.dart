import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/di/providers.dart';
import '../../../core/utils/fechas.dart';
import '../../mediciones/domain/calculo_consumo.dart';
import '../../mediciones/presentation/providers.dart';
import '../../servicios/presentation/providers.dart';
import '../domain/calculo_factura.dart';
import '../domain/concepto.dart';
import '../domain/configuracion_corte.dart';
import '../domain/festivos_colombia.dart';
import '../domain/periodo_factura.dart';
import 'state/factura_state.dart';

typedef ConceptoFechaArgs = ({int servicioId, DateTime fecha});
typedef PeriodoArgs = ({int servicioId, DateTime mes});

final conceptosConValorProvider =
    StreamProvider.family<List<ConceptoConValor>, int>((ref, servicioId) {
      final fecha = soloFecha(DateTime.now());
      return ref
          .watch(facturacionRepositoryProvider)
          .observarConceptosConValor(servicioId, fecha);
    });

final conceptosConValorFechaProvider = FutureProvider.autoDispose
    .family<List<ConceptoConValor>, ConceptoFechaArgs>(
      (ref, args) => ref
          .watch(facturacionRepositoryProvider)
          .obtenerConceptosConValor(args.servicioId, args.fecha),
    );

final conceptoProvider = FutureProvider.autoDispose.family<Concepto?, int>(
  (ref, id) => ref.watch(facturacionRepositoryProvider).obtenerConcepto(id),
);

final valoresConceptoProvider = StreamProvider.autoDispose
    .family<List<ValorConcepto>, int>(
      (ref, conceptoId) =>
          ref.watch(facturacionRepositoryProvider).observarValores(conceptoId),
    );

final configuracionCorteProvider = FutureProvider.autoDispose
    .family<ConfiguracionCorte, int>(
      (ref, servicioId) => ref
          .watch(facturacionRepositoryProvider)
          .obtenerConfiguracionCorte(servicioId),
    );

final periodoFacturaProvider = StreamProvider.autoDispose
    .family<PeriodoFactura?, PeriodoArgs>(
      (ref, args) => ref
          .watch(facturacionRepositoryProvider)
          .observarPeriodo(args.servicioId, args.mes),
    );

class MesFacturaViewModel extends Notifier<DateTime> {
  MesFacturaViewModel(this.servicioId);

  final int servicioId;

  @override
  DateTime build() => primerDiaMes(DateTime.now());

  void irAnterior() {
    state = DateTime(state.year, state.month - 1);
  }

  void irSiguiente() {
    final siguiente = DateTime(state.year, state.month + 1);
    if (!siguiente.isAfter(primerDiaMes(DateTime.now()))) {
      state = siguiente;
    }
  }
}

final mesFacturaProvider = NotifierProvider.autoDispose
    .family<MesFacturaViewModel, DateTime, int>(MesFacturaViewModel.new);

final facturaProvider = FutureProvider.autoDispose.family<FacturaPageData, int>(
  (ref, servicioId) async {
    final mes = ref.watch(mesFacturaProvider(servicioId));
    final servicio = await ref.watch(servicioProvider(servicioId).future);
    if (servicio == null) {
      throw StateError('El servicio no existe.');
    }

    final configuracion = await ref.watch(
      configuracionCorteProvider(servicioId).future,
    );
    final periodo = await ref.watch(
      periodoFacturaProvider((servicioId: servicioId, mes: mes)).future,
    );

    final fechaCorte =
        periodo?.fechaCorte ??
        FestivosColombia.fechaCorteDelMes(
          mes,
          diaCorte: configuracion.diaCorte,
          ajustarFestivos: configuracion.ajustarFestivos,
        );

    final lecturas = await ref.watch(lecturasProvider(servicioId).future);
    final vigentes = CalculadoraConsumo.vigentesOrdenadas(lecturas);
    final lecturasDelMes = vigentes
        .where(
          (lectura) =>
              lectura.fecha.year == mes.year &&
              lectura.fecha.month == mes.month,
        )
        .toList(growable: false);
    final tramos = CalculadoraConsumo.tramosPorLectura(lecturas);

    ResumenConsumo? resumen;
    var tieneLecturas = false;
    if (vigentes.length >= 2) {
      final calculado = CalculadoraConsumo.resumenDelMes(
        lecturas: lecturas,
        mes: mes,
        unidad: servicio.unidad,
      );
      if (calculado.tramos.isNotEmpty) {
        resumen = calculado;
        tieneLecturas = true;
      }
    }

    if (periodo?.cerrado == true) {
      final detalle = DetalleConceptoFactura.listaDesdeJson(periodo!.detalle);
      return FacturaPageData(
        servicio: servicio,
        mes: mes,
        fechaCorte: fechaCorte,
        periodo: periodo,
        resumen: resumen,
        cerrado: true,
        tieneLecturas: tieneLecturas,
        hayConceptos: detalle.isNotEmpty,
        completo: detalle.isNotEmpty,
        detalle: detalle,
        lecturasDelMes: lecturasDelMes,
        tramos: tramos,
        consumo: periodo.consumo,
        subtotal: periodo.subtotal,
        total: periodo.total,
      );
    }

    if (!tieneLecturas) {
      return FacturaPageData(
        servicio: servicio,
        mes: mes,
        fechaCorte: fechaCorte,
        periodo: periodo,
        resumen: resumen,
        cerrado: false,
        tieneLecturas: false,
        hayConceptos: false,
        completo: false,
        detalle: const [],
        lecturasDelMes: lecturasDelMes,
        tramos: tramos,
      );
    }

    final conceptosConValor = await ref.watch(
      conceptosConValorFechaProvider((
        servicioId: servicioId,
        fecha: fechaCorte,
      )).future,
    );
    final conceptos = conceptosConValor
        .map((item) => item.concepto)
        .toList(growable: false);
    final valores = {
      for (final item in conceptosConValor) item.concepto.id: item.valorVigente,
    };
    final resultado = CalculadoraFactura.calcular(
      mes: mes,
      fechaCorte: fechaCorte,
      consumo: resumen!.total,
      conceptos: conceptos,
      valoresVigentes: valores,
    );

    return FacturaPageData(
      servicio: servicio,
      mes: mes,
      fechaCorte: fechaCorte,
      periodo: periodo,
      resumen: resumen,
      cerrado: false,
      tieneLecturas: true,
      hayConceptos: resultado.hayConceptos,
      completo: resultado.completo,
      detalle: resultado.detalle,
      lecturasDelMes: lecturasDelMes,
      tramos: tramos,
      consumo: resultado.consumo,
      subtotal: resultado.subtotal,
      total: resultado.total,
    );
  },
);
