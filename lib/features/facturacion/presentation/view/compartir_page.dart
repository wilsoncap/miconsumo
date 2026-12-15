import 'package:decimal/decimal.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:share_plus/share_plus.dart';

import '../../../../app/di/providers.dart';
import '../../../../core/ui/theme/app_theme.dart';
import '../../../../core/ui/widgets/comunes.dart';
import '../../../../core/ui/widgets/selector_mes.dart';
import '../../../../core/utils/fechas.dart';
import '../../../../core/utils/numeros.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../mediciones/domain/calculo_consumo.dart';
import '../../../mediciones/domain/lectura.dart';
import '../../../mediciones/presentation/view/miniatura_foto.dart';
import '../providers.dart';
import '../state/factura_state.dart';

class CompartirPage extends ConsumerWidget {
  const CompartirPage({super.key, required this.servicioId});

  final int servicioId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final dataAsync = ref.watch(facturaProvider(servicioId));

    return Scaffold(
      appBar: AppBar(title: Text(l10n.compartirProtesta)),
      body: dataAsync.when(
        loading: () => const EstadoCargando(),
        error: (error, stackTrace) => EstadoError(
          onReintentar: () => ref.invalidate(facturaProvider(servicioId)),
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
                      icono: Icons.share_outlined,
                      titulo: l10n.sinLecturasCompartirTitulo,
                      mensaje: l10n.sinLecturasCompartirMensaje,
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

          return _VistaEvidencia(
            data: data,
            servicioId: servicioId,
            puedeAvanzar: puedeAvanzar,
          );
        },
      ),
    );
  }
}

class _VistaEvidencia extends ConsumerStatefulWidget {
  const _VistaEvidencia({
    required this.data,
    required this.servicioId,
    required this.puedeAvanzar,
  });

  final FacturaPageData data;
  final int servicioId;
  final bool puedeAvanzar;

  @override
  ConsumerState<_VistaEvidencia> createState() => _VistaEvidenciaState();
}

class _VistaEvidenciaState extends ConsumerState<_VistaEvidencia> {
  bool _compartiendo = false;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final data = widget.data;
    final unidad = data.servicio.unidad.simbolo;
    final colores = Theme.of(context).colorScheme;
    final variacion = data.resumen?.variacionPorcentaje;

    return ContenidoPage(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
        children: [
          SelectorMes(
            mes: data.mes,
            puedeAvanzar: widget.puedeAvanzar,
            onAnterior: () => ref
                .read(mesFacturaProvider(widget.servicioId).notifier)
                .irAnterior(),
            onSiguiente: () => ref
                .read(mesFacturaProvider(widget.servicioId).notifier)
                .irSiguiente(),
          ),
          const SizedBox(height: 8),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.receipt_long_outlined, color: colores.primary),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          data.servicio.nombre,
                          style: Theme.of(context).textTheme.titleLarge,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    data.servicio.tieneContrato
                        ? '${l10n.evidenciaContrato}: '
                              '${data.servicio.etiquetaContrato}'
                        : l10n.sinContrato,
                    style: Theme.of(context).textTheme.bodySmall
                        ?.copyWith(color: colores.onSurfaceVariant),
                  ),
                  Text(
                    '${l10n.evidenciaPeriodo}: '
                    '${formatearMes(data.mes)}',
                    style: Theme.of(context).textTheme.bodySmall
                        ?.copyWith(color: colores.onSurfaceVariant),
                  ),
                  const Divider(height: 24),
                  _DatoEvidencia(
                    etiqueta: l10n.evidenciaConsumo,
                    valor: data.consumo == null
                        ? '—'
                        : '${formatearDecimal(data.consumo!)} $unidad',
                  ),
                  const SizedBox(height: 8),
                  _DatoEvidencia(
                    etiqueta: l10n.evidenciaFactura,
                    valor: data.total == null
                        ? l10n.evidenciaSinFactura
                        : formatearMoneda(data.total!),
                  ),
                  const SizedBox(height: 8),
                  _DatoEvidencia(
                    etiqueta: l10n.evidenciaComparacion,
                    valor: variacion == null
                        ? l10n.sinComparacion
                        : formatearPorcentaje(variacion),
                    color: variacion != null && variacion < Decimal.zero
                        ? colores.mejora
                        : null,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    l10n.evidenciaLecturas,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 4),
                  for (final lectura in data.lecturasDelMes)
                    _FilaLecturaEvidencia(
                      lectura: lectura,
                      tramo: data.tramos[lectura.id],
                      unidad: unidad,
                    ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          Text(
            l10n.compartirAviso,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodySmall
                ?.copyWith(color: colores.onSurfaceVariant),
          ),
          const SizedBox(height: 8),
          FilledButton.icon(
            onPressed: _compartiendo ? null : _compartir,
            icon: _compartiendo
                ? const SizedBox(
                    width: 18,
                    height: 18,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Icon(Icons.share_outlined),
            label: Text(l10n.compartir),
          ),
        ],
      ),
    );
  }

  Future<void> _compartir() async {
    final l10n = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context);
    setState(() => _compartiendo = true);
    try {
      final archivos = await _archivos();
      await SharePlus.instance.share(
        ShareParams(
          text: _texto(l10n),
          subject: l10n.compartirProtesta,
          files: archivos.isEmpty ? null : archivos,
        ),
      );
    } catch (_) {
      messenger.showSnackBar(SnackBar(content: Text(l10n.errorCompartir)));
    } finally {
      if (mounted) setState(() => _compartiendo = false);
    }
  }

  Future<List<XFile>> _archivos() async {
    final storage = ref.read(photoStorageProvider);
    final archivos = <XFile>[];
    for (final lectura in widget.data.lecturasDelMes) {
      if (!lectura.tieneFoto) continue;
      final archivo = await storage.resolver(lectura.rutaFoto!);
      if (archivo != null) archivos.add(XFile(archivo.path));
    }
    return archivos;
  }

  String _texto(AppLocalizations l10n) {
    final data = widget.data;
    final unidad = data.servicio.unidad.simbolo;
    final buffer = StringBuffer()
      ..writeln(l10n.compartirTextoEncabezado(data.servicio.nombre))
      ..writeln(
        data.servicio.tieneContrato
            ? l10n.compartirTextoContrato(data.servicio.etiquetaContrato!)
            : l10n.sinContrato,
      )
      ..writeln(l10n.compartirTextoPeriodo(formatearMes(data.mes)));
    if (data.consumo != null) {
      buffer.writeln(
        l10n.compartirTextoConsumo(formatearDecimal(data.consumo!), unidad),
      );
    }
    if (data.total != null) {
      buffer.writeln(l10n.compartirTextoFactura(formatearMoneda(data.total!)));
    }
    final variacion = data.resumen?.variacionPorcentaje;
    if (variacion != null) {
      buffer.writeln(
        l10n.compartirTextoComparacion(formatearPorcentaje(variacion)),
      );
    }
    buffer
      ..writeln()
      ..writeln(l10n.compartirTextoLector);
    for (final lectura in data.lecturasDelMes) {
      buffer.writeln(
        l10n.compartirTextoLectura(
          formatearFechaCorta(lectura.fecha),
          formatearDecimal(lectura.valor),
          unidad,
        ),
      );
    }
    buffer
      ..writeln()
      ..writeln(l10n.compartirTextoPie);
    return buffer.toString().trim();
  }
}

class _DatoEvidencia extends StatelessWidget {
  const _DatoEvidencia({
    required this.etiqueta,
    required this.valor,
    this.color,
  });

  final String etiqueta;
  final String valor;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final colores = Theme.of(context).colorScheme;
    return Row(
      children: [
        Expanded(
          child: Text(
            etiqueta,
            style: Theme.of(context).textTheme.bodyMedium
                ?.copyWith(color: colores.onSurfaceVariant),
          ),
        ),
        Text(
          valor,
          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
            fontWeight: FontWeight.w600,
            color: color,
            fontFeatures: const [FontFeature.tabularFigures()],
          ),
        ),
      ],
    );
  }
}

class _FilaLecturaEvidencia extends StatelessWidget {
  const _FilaLecturaEvidencia({
    required this.lectura,
    required this.tramo,
    required this.unidad,
  });

  final Lectura lectura;
  final TramoConsumo? tramo;
  final String unidad;

  @override
  Widget build(BuildContext context) {
    final colores = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          SizedBox(
            width: 52,
            child: Text(
              formatearFechaCorta(lectura.fecha),
              style: Theme.of(context).textTheme.bodySmall
                  ?.copyWith(color: colores.onSurfaceVariant),
            ),
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${formatearDecimal(lectura.valor)} $unidad',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                    fontFeatures: const [FontFeature.tabularFigures()],
                  ),
                ),
                if (tramo != null)
                  Text(
                    '${formatearDecimal(tramo!.consumo)} $unidad',
                    style: Theme.of(context).textTheme.bodySmall
                        ?.copyWith(color: colores.onSurfaceVariant),
                  ),
              ],
            ),
          ),
          if (lectura.tieneFoto)
            MiniaturaFoto(
              rutaRelativa: lectura.rutaFoto!,
              onTap: () => context.push(
                '/foto?ruta=${Uri.encodeQueryComponent(lectura.rutaFoto!)}',
              ),
              size: 40,
            ),
        ],
      ),
    );
  }
}
