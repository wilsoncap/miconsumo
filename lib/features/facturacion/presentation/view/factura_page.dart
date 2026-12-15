import 'package:decimal/decimal.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/di/providers.dart';
import '../../../../core/ui/theme/app_theme.dart';
import '../../../../core/ui/widgets/comunes.dart';
import '../../../../core/ui/widgets/selector_mes.dart';
import '../../../../core/utils/fechas.dart';
import '../../../../core/utils/numeros.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../mediciones/presentation/providers.dart';
import '../../../servicios/presentation/providers.dart';
import '../../domain/calculo_factura.dart';
import '../../domain/concepto.dart';
import '../providers.dart';
import '../state/factura_state.dart';
import 'facturacion_formato.dart';

class FacturaPage extends ConsumerWidget {
  const FacturaPage({super.key, required this.servicioId});

  final int servicioId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final dataAsync = ref.watch(facturaProvider(servicioId));

    return Scaffold(
      appBar: AppBar(title: Text(l10n.calculoFactura)),
      body: dataAsync.when(
        loading: () => const EstadoCargando(),
        error: (error, stackTrace) => EstadoError(
          onReintentar: () {
            ref.invalidate(servicioProvider(servicioId));
            ref.invalidate(lecturasProvider(servicioId));
            ref.invalidate(configuracionCorteProvider(servicioId));
            ref.invalidate(facturaProvider(servicioId));
          },
        ),
        data: (data) {
          final puedeAvanzar = !DateTime(
            data.mes.year,
            data.mes.month + 1,
          ).isAfter(primerDiaMes(DateTime.now()));

          if (!data.tieneLecturas) {
            return ContenidoPage(
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(8, 8, 8, 0),
                    child: SelectorMes(
                      mes: data.mes,
                      puedeAvanzar: puedeAvanzar,
                      onAnterior: () => ref
                          .read(mesFacturaProvider(servicioId).notifier)
                          .irAnterior(),
                      onSiguiente: () => ref
                          .read(mesFacturaProvider(servicioId).notifier)
                          .irSiguiente(),
                    ),
                  ),
                  Expanded(
                    child: EstadoVacio(
                      icono: Icons.receipt_long_outlined,
                      titulo: l10n.periodoSinLecturasTitulo,
                      mensaje: l10n.periodoSinLecturasMensaje,
                      accionTexto: l10n.registrarLectura,
                      onAccion: () => context.push(
                        '/servicios/$servicioId/mediciones/nueva',
                      ),
                    ),
                  ),
                ],
              ),
            );
          }

          return ContenidoPage(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
              children: [
                SelectorMes(
                  mes: data.mes,
                  puedeAvanzar: puedeAvanzar,
                  onAnterior: () => ref
                      .read(mesFacturaProvider(servicioId).notifier)
                      .irAnterior(),
                  onSiguiente: () => ref
                      .read(mesFacturaProvider(servicioId).notifier)
                      .irSiguiente(),
                ),
                const SizedBox(height: 8),
                if (data.cerrado)
                  _ContenidoCerrado(
                    key: ValueKey('cerrado-${data.mes.year}-${data.mes.month}'),
                    data: data,
                  )
                else
                  _ContenidoAbierto(
                    key: ValueKey('abierto-${data.mes.year}-${data.mes.month}'),
                    data: data,
                  ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _ContenidoCerrado extends StatelessWidget {
  const _ContenidoCerrado({super.key, required this.data});

  final FacturaPageData data;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colores = Theme.of(context).colorScheme;
    final unidad = data.servicio.unidad.simbolo;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(Icons.lock_outline, color: colores.primary),
                    const SizedBox(width: 8),
                    Text(
                      l10n.periodoCerrado,
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                  ],
                ),
                if (data.periodo?.congeladoEn != null) ...[
                  const SizedBox(height: 4),
                  Text(
                    l10n.periodoCerradoMensaje(
                      formatearFechaLarga(data.periodo!.congeladoEn!),
                    ),
                    style: Theme.of(context).textTheme.bodySmall
                        ?.copyWith(color: colores.onSurfaceVariant),
                  ),
                ],
                const SizedBox(height: 16),
                _FilaTotal(
                  etiqueta: l10n.consumoPeriodo,
                  valor: data.consumo == null
                      ? '—'
                      : '${formatearDecimal(data.consumo!)} $unidad',
                ),
                _FilaTotal(
                  etiqueta: l10n.subtotal,
                  valor: data.subtotal == null
                      ? '—'
                      : r'$ ' +
                            formatearDecimal(data.subtotal!, maxDecimales: 2),
                ),
                const Divider(),
                _FilaTotal(
                  etiqueta: l10n.total,
                  valor: data.total == null
                      ? '—'
                      : formatearMoneda(data.total!),
                  destacado: true,
                ),
                if (data.valorFacturado != null) ...[
                  const SizedBox(height: 8),
                  _FilaComparacion(
                    etiqueta: l10n.facturado,
                    valor:
                        r'$ ' +
                        formatearDecimal(data.valorFacturado!, maxDecimales: 2),
                  ),
                  if (data.diferenciaContraFactura != null)
                    _FilaComparacion(
                      etiqueta: l10n.diferencia,
                      valor: formatearMonto(data.diferenciaContraFactura!),
                      color: data.diferenciaContraFactura! < Decimal.zero
                          ? colores.advertencia
                          : colores.mejora,
                      destacado: true,
                    ),
                ],
              ],
            ),
          ),
        ),
        if (data.detalle.isNotEmpty) ...[
          const SizedBox(height: 24),
          Text(
            l10n.conceptosAplicados,
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 8),
          Card(
            child: Column(
              children: [
                for (var i = 0; i < data.detalle.length; i++) ...[
                  _FilaDetalle(detalle: data.detalle[i], unidad: unidad),
                  if (i < data.detalle.length - 1) const Divider(height: 1),
                ],
              ],
            ),
          ),
        ],
      ],
    );
  }
}

class _FilaDetalle extends StatelessWidget {
  const _FilaDetalle({required this.detalle, required this.unidad});

  final DetalleConceptoFactura detalle;
  final String unidad;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colores = Theme.of(context).colorScheme;
    final esSuma = detalle.signo == SignoConcepto.suma;
    final error = _mensajeError(l10n);

    return Padding(
      padding: const EdgeInsets.all(12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 28,
            height: 28,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: esSuma ? colores.primaryContainer : colores.errorContainer,
              borderRadius: BorderRadius.circular(6),
            ),
            child: Text(
              signoTexto(detalle.signo),
              style: Theme.of(context).textTheme.labelLarge?.copyWith(
                color: esSuma
                    ? colores.onPrimaryContainer
                    : colores.onErrorContainer,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        detalle.nombre,
                        style: Theme.of(context).textTheme.bodyLarge,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      formatearMonto(detalle.monto),
                      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        fontWeight: FontWeight.w600,
                        color: detalle.monto == null
                            ? colores.onSurfaceVariant
                            : colores.onSurface,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 2),
                Text(
                  _descripcion(l10n),
                  style: Theme.of(context).textTheme.bodySmall
                      ?.copyWith(color: colores.onSurfaceVariant),
                ),
                if (error != null) ...[
                  const SizedBox(height: 4),
                  Text(
                    error,
                    style: Theme.of(context).textTheme.bodySmall
                        ?.copyWith(color: colores.error),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }

  String _descripcion(AppLocalizations l10n) {
    final base = etiquetaBase(l10n, detalle.base);
    final valor = detalle.valor;
    if (valor == null) return base;
    final formateado = formatearDecimal(valor, maxDecimales: 2);
    return switch (detalle.base) {
      BaseConcepto.fijo =>
        '$base · '
            r'$ '
            '$formateado',
      BaseConcepto.consumo =>
        '$base · '
            r'$ '
            '$formateado / $unidad',
      BaseConcepto.porcentaje => '$base · $formateado %',
    };
  }

  String? _mensajeError(AppLocalizations l10n) {
    return switch (detalle.error) {
      ErrorCalculoConcepto.sinValor => l10n.conceptoSinValorAviso(
        detalle.nombre,
      ),
      ErrorCalculoConcepto.ciclo => l10n.conceptoCicloAviso(detalle.nombre),
      ErrorCalculoConcepto.baseInvalida => l10n.conceptoBaseInvalidoAviso(
        detalle.nombre,
      ),
      ErrorCalculoConcepto.porcentajeFueraDeRango =>
        l10n.conceptoPorcentajeInvalidoAviso(detalle.nombre),
      null => null,
    };
  }
}

class _FilaTotal extends StatelessWidget {
  const _FilaTotal({
    required this.etiqueta,
    required this.valor,
    this.destacado = false,
  });

  final String etiqueta;
  final String valor;
  final bool destacado;

  @override
  Widget build(BuildContext context) {
    final estilo = destacado
        ? Theme.of(context).textTheme.titleLarge
        : Theme.of(context).textTheme.bodyLarge;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Expanded(child: Text(etiqueta, style: estilo)),
          Text(
            valor,
            style: estilo?.copyWith(
              fontWeight: FontWeight.w600,
              fontFeatures: const [FontFeature.tabularFigures()],
            ),
          ),
        ],
      ),
    );
  }
}

class _FilaComparacion extends StatelessWidget {
  const _FilaComparacion({
    required this.etiqueta,
    required this.valor,
    this.color,
    this.destacado = false,
  });

  final String etiqueta;
  final String valor;
  final Color? color;
  final bool destacado;

  @override
  Widget build(BuildContext context) {
    final estilo = destacado
        ? Theme.of(context).textTheme.titleMedium
        : Theme.of(context).textTheme.bodyMedium;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Expanded(child: Text(etiqueta, style: estilo)),
          Text(
            valor,
            style: estilo?.copyWith(
              color: color,
              fontWeight: FontWeight.w600,
              fontFeatures: const [FontFeature.tabularFigures()],
            ),
          ),
        ],
      ),
    );
  }
}

class _ContenidoAbierto extends ConsumerStatefulWidget {
  const _ContenidoAbierto({super.key, required this.data});

  final FacturaPageData data;

  @override
  ConsumerState<_ContenidoAbierto> createState() => _ContenidoAbiertoState();
}

class _ContenidoAbiertoState extends ConsumerState<_ContenidoAbierto> {
  late final TextEditingController _facturado;
  bool _guardandoValor = false;
  bool _cerrando = false;

  @override
  void initState() {
    super.initState();
    _facturado = TextEditingController(
      text: widget.data.valorFacturado?.toString() ?? '',
    );
  }

  @override
  void dispose() {
    _facturado.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colores = Theme.of(context).colorScheme;
    final data = widget.data;
    final unidad = data.servicio.unidad.simbolo;
    final facturado = parsearDecimal(_facturado.text);
    final diferencia = data.total == null || facturado == null
        ? null
        : data.total! - facturado;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        TarjetaDato(
          etiqueta: l10n.consumoPeriodo,
          valor: data.consumo == null
              ? '—'
              : '${formatearDecimal(data.consumo!)} $unidad',
          detalle: l10n.fechaCorteFactura(formatearFechaLarga(data.fechaCorte)),
        ),
        const SizedBox(height: 16),
        if (!data.hayConceptos) ...[
          AvisoAdvertencia(mensaje: l10n.sinConceptosActivosMensaje),
          const SizedBox(height: 8),
          OutlinedButton.icon(
            onPressed: () =>
                context.push('/servicios/${data.servicio.id}/conceptos'),
            icon: const Icon(Icons.add),
            label: Text(l10n.agregarConcepto),
          ),
        ] else ...[
          Text(
            l10n.conceptosAplicados,
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 8),
          Card(
            child: Column(
              children: [
                for (var i = 0; i < data.detalle.length; i++) ...[
                  _FilaDetalle(detalle: data.detalle[i], unidad: unidad),
                  if (i < data.detalle.length - 1) const Divider(height: 1),
                ],
              ],
            ),
          ),
          if (!data.completo) ...[
            const SizedBox(height: 12),
            AvisoAdvertencia(mensaje: l10n.faltanValoresAviso),
          ],
          const SizedBox(height: 16),
          _FilaTotal(
            etiqueta: l10n.subtotal,
            valor: data.subtotal == null
                ? '—'
                : r'$ ' + formatearDecimal(data.subtotal!, maxDecimales: 2),
          ),
          const Divider(),
          _FilaTotal(
            etiqueta: l10n.total,
            valor: data.total == null ? '—' : formatearMoneda(data.total!),
            destacado: true,
          ),
        ],
        const SizedBox(height: 24),
        TextField(
          controller: _facturado,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          inputFormatters: [
            FilteringTextInputFormatter.allow(RegExp(r'[0-9.,]')),
          ],
          decoration: InputDecoration(
            labelText: l10n.valorFacturado,
            helperText: l10n.valorFacturadoAyuda,
            prefixText: r'$ ',
            suffixIcon: IconButton(
              tooltip: l10n.guardarValorFacturado,
              onPressed: _guardandoValor ? null : _guardarValorFacturado,
              icon: _guardandoValor
                  ? const SizedBox(
                      width: 18,
                      height: 18,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Icon(Icons.save_outlined),
            ),
          ),
          onSubmitted: (_) => _guardarValorFacturado(),
        ),
        if (diferencia != null && data.hayConceptos) ...[
          const SizedBox(height: 16),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l10n.comparacionFactura,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 8),
                  _FilaComparacion(
                    etiqueta: l10n.calculo,
                    valor: data.total == null
                        ? '—'
                        : formatearMoneda(data.total!),
                  ),
                  _FilaComparacion(
                    etiqueta: l10n.facturado,
                    valor: facturado == null
                        ? '—'
                        : r'$ ' + formatearDecimal(facturado, maxDecimales: 2),
                  ),
                  const Divider(),
                  _FilaComparacion(
                    etiqueta: l10n.diferencia,
                    valor: formatearMonto(diferencia),
                    color: diferencia < Decimal.zero
                        ? colores.advertencia
                        : colores.mejora,
                    destacado: true,
                  ),
                ],
              ),
            ),
          ),
        ],
        const SizedBox(height: 24),
        if (data.hayConceptos && !data.completo)
          Text(
            l10n.faltanValoresAviso,
            style: Theme.of(context).textTheme.bodySmall
                ?.copyWith(color: colores.onSurfaceVariant),
          )
        else if (data.completo)
          FilledButton.icon(
            onPressed: _cerrando ? null : () => _cerrarPeriodo(facturado),
            icon: const Icon(Icons.lock_outline),
            label: Text(l10n.cerrarPeriodo),
          ),
      ],
    );
  }

  Future<void> _guardarValorFacturado() async {
    final l10n = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context);
    final valor = parsearDecimal(_facturado.text);
    setState(() => _guardandoValor = true);
    try {
      await ref
          .read(facturacionRepositoryProvider)
          .guardarValorFacturado(
            widget.data.servicio.id,
            widget.data.mes,
            valor,
          );
      ref.invalidate(facturaProvider(widget.data.servicio.id));
      messenger.showSnackBar(
        SnackBar(content: Text(l10n.valorFacturadoGuardado)),
      );
    } catch (_) {
      messenger.showSnackBar(SnackBar(content: Text(l10n.errorCarga)));
    } finally {
      if (mounted) setState(() => _guardandoValor = false);
    }
  }

  Future<void> _cerrarPeriodo(Decimal? facturado) async {
    final l10n = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context);
    final confirmar = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        icon: const Icon(Icons.lock_outline),
        title: Text(l10n.cerrarPeriodoTitulo),
        content: Text(l10n.cerrarPeriodoMensaje),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(l10n.cancelar),
          ),
          FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: Text(l10n.cerrarPeriodo),
          ),
        ],
      ),
    );
    if (confirmar != true || !mounted) return;

    final data = widget.data;
    setState(() => _cerrando = true);
    try {
      await ref
          .read(facturacionRepositoryProvider)
          .cerrarPeriodo(
            servicioId: data.servicio.id,
            mes: data.mes,
            consumo: data.consumo!,
            subtotal: data.subtotal!,
            total: data.total!,
            detalle: DetalleConceptoFactura.listaToJson(data.detalle),
            fechaCorte: data.fechaCorte,
            valorFacturado: facturado,
          );
      ref.invalidate(facturaProvider(data.servicio.id));
      messenger.showSnackBar(SnackBar(content: Text(l10n.cerrarPeriodoExito)));
    } catch (_) {
      messenger.showSnackBar(SnackBar(content: Text(l10n.errorCerrarPeriodo)));
      if (mounted) setState(() => _cerrando = false);
    }
  }
}
