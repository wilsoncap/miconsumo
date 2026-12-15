import 'package:decimal/decimal.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../app/di/providers.dart';
import '../../../../core/ui/widgets/comunes.dart';
import '../../../../core/utils/fechas.dart';
import '../../../../core/utils/numeros.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../servicios/domain/servicio.dart';
import '../../../servicios/presentation/providers.dart';
import '../../domain/concepto.dart';
import '../providers.dart';
import 'facturacion_formato.dart';

class ConceptoDetallePage extends ConsumerWidget {
  const ConceptoDetallePage({
    super.key,
    required this.servicioId,
    required this.conceptoId,
  });

  final int servicioId;
  final int conceptoId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final conceptoAsync = ref.watch(conceptoProvider(conceptoId));
    final valoresAsync = ref.watch(valoresConceptoProvider(conceptoId));
    final servicioAsync = ref.watch(servicioProvider(servicioId));

    final cargando =
        conceptoAsync.isLoading ||
        valoresAsync.isLoading ||
        servicioAsync.isLoading;
    final error =
        conceptoAsync.hasError ||
        valoresAsync.hasError ||
        servicioAsync.hasError;
    final concepto = conceptoAsync.value;
    final servicio = servicioAsync.value;

    return Scaffold(
      appBar: AppBar(
        title: Text(concepto?.nombre ?? l10n.conceptosFacturacion),
      ),
      body: cargando
          ? const EstadoCargando()
          : error || concepto == null || servicio == null
          ? EstadoError(
              onReintentar: () {
                ref.invalidate(conceptoProvider(conceptoId));
                ref.invalidate(valoresConceptoProvider(conceptoId));
                ref.invalidate(servicioProvider(servicioId));
              },
            )
          : _Contenido(
              servicio: servicio,
              concepto: concepto,
              valores: valoresAsync.value ?? const [],
            ),
      floatingActionButton: concepto != null && servicio != null
          ? FloatingActionButton.extended(
              onPressed: () => _agregarValor(context, ref, concepto),
              icon: const Icon(Icons.add),
              label: Text(l10n.agregarValor),
            )
          : null,
    );
  }

  Future<void> _agregarValor(
    BuildContext context,
    WidgetRef ref,
    Concepto concepto,
  ) async {
    final guardado = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => _AgregarValorDialog(concepto: concepto),
    );
    if (guardado == true && context.mounted) {
      final l10n = AppLocalizations.of(context);
      ref.invalidate(conceptoProvider(concepto.id));
      ref.invalidate(valoresConceptoProvider(concepto.id));
      ref.invalidate(conceptosConValorProvider(concepto.servicioId));
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(l10n.valorAgregado)));
    }
  }
}

class _Contenido extends ConsumerWidget {
  const _Contenido({
    required this.servicio,
    required this.concepto,
    required this.valores,
  });

  final Servicio servicio;
  final Concepto concepto;
  final List<ValorConcepto> valores;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final colores = Theme.of(context).colorScheme;
    final hoy = soloFecha(DateTime.now());
    ValorConcepto? vigente;
    for (final valor in valores) {
      if (!valor.fechaEfectiva.isAfter(hoy)) {
        vigente = valor;
        break;
      }
    }
    final conceptosAsync = ref.watch(
      conceptosConValorProvider(concepto.servicioId),
    );
    final base = _nombreBase(
      l10n,
      conceptosAsync.value ?? const <ConceptoConValor>[],
    );

    return ContenidoPage(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 96),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      _Signo(signo: concepto.signo),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              base,
                              style: Theme.of(context).textTheme.bodyLarge,
                            ),
                            Text(
                              l10n.historialValores,
                              style: Theme.of(context).textTheme.bodySmall
                                  ?.copyWith(color: colores.onSurfaceVariant),
                            ),
                          ],
                        ),
                      ),
                      Semantics(
                        label: concepto.activo
                            ? l10n.desactivar
                            : l10n.reactivar,
                        child: Switch(
                          value: concepto.activo,
                          onChanged: (valor) =>
                              _cambiarActivo(context, ref, valor),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Text(
                    l10n.valorConcepto,
                    style: Theme.of(context).textTheme.labelMedium
                        ?.copyWith(color: colores.onSurfaceVariant),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    descripcionValorConcepto(
                      l10n,
                      concepto,
                      vigente?.valor,
                      servicio.unidad.simbolo,
                    ),
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.w600,
                      fontFeatures: const [FontFeature.tabularFigures()],
                    ),
                  ),
                  if (vigente != null) ...[
                    const SizedBox(height: 4),
                    Text(
                      l10n.valorVigenteDesde(
                        formatearFechaLarga(vigente.fechaEfectiva),
                      ),
                      style: Theme.of(context).textTheme.bodySmall
                          ?.copyWith(color: colores.onSurfaceVariant),
                    ),
                  ],
                ],
              ),
            ),
          ),
          const SizedBox(height: 24),
          Text(
            l10n.historialValores,
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 8),
          if (valores.isEmpty)
            Text(
              l10n.historialVacio,
              style: Theme.of(context).textTheme.bodyMedium
                  ?.copyWith(color: colores.onSurfaceVariant),
            )
          else
            for (final valor in valores) ...[
              _FilaValor(
                concepto: concepto,
                valor: valor,
                unidad: servicio.unidad.simbolo,
                esVigente: valor.id == vigente?.id,
              ),
              const SizedBox(height: 8),
            ],
        ],
      ),
    );
  }

  String _nombreBase(AppLocalizations l10n, List<ConceptoConValor> todos) {
    if (concepto.base != BaseConcepto.porcentaje) {
      return descripcionBaseConcepto(l10n, concepto);
    }
    for (final item in todos) {
      if (item.concepto.id == concepto.conceptoBaseId) {
        return descripcionBaseConcepto(
          l10n,
          concepto,
          nombreConceptoBase: item.concepto.nombre,
        );
      }
    }
    return descripcionBaseConcepto(l10n, concepto);
  }

  Future<void> _cambiarActivo(
    BuildContext context,
    WidgetRef ref,
    bool activo,
  ) async {
    final l10n = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context);
    try {
      await ref
          .read(facturacionRepositoryProvider)
          .cambiarActivoConcepto(concepto.id, activo: activo);
      ref.invalidate(conceptoProvider(concepto.id));
      ref.invalidate(conceptosConValorProvider(concepto.servicioId));
    } catch (_) {
      messenger.showSnackBar(SnackBar(content: Text(l10n.errorCarga)));
    }
  }
}

class _FilaValor extends StatelessWidget {
  const _FilaValor({
    required this.concepto,
    required this.valor,
    required this.unidad,
    required this.esVigente,
  });

  final Concepto concepto;
  final ValorConcepto valor;
  final String unidad;
  final bool esVigente;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colores = Theme.of(context).colorScheme;
    return Card(
      child: ListTile(
        leading: Icon(
          esVigente ? Icons.check_circle_outline : Icons.history,
          color: esVigente ? colores.primary : colores.onSurfaceVariant,
        ),
        title: Text(
          descripcionValorConcepto(l10n, concepto, valor.valor, unidad),
        ),
        subtitle: Text(formatearFechaLarga(valor.fechaEfectiva)),
        trailing: esVigente
            ? Chip(
                label: Text(l10n.vigente),
                visualDensity: VisualDensity.compact,
              )
            : null,
      ),
    );
  }
}

class _Signo extends StatelessWidget {
  const _Signo({required this.signo});

  final SignoConcepto signo;

  @override
  Widget build(BuildContext context) {
    final colores = Theme.of(context).colorScheme;
    final esSuma = signo == SignoConcepto.suma;
    return Container(
      width: 40,
      height: 40,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: esSuma ? colores.primaryContainer : colores.errorContainer,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        signoTexto(signo),
        style: Theme.of(context).textTheme.titleLarge?.copyWith(
          color: esSuma ? colores.onPrimaryContainer : colores.onErrorContainer,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}

class _AgregarValorDialog extends ConsumerStatefulWidget {
  const _AgregarValorDialog({required this.concepto});

  final Concepto concepto;

  @override
  ConsumerState<_AgregarValorDialog> createState() =>
      _AgregarValorDialogState();
}

class _AgregarValorDialogState extends ConsumerState<_AgregarValorDialog> {
  final TextEditingController _valor = TextEditingController();
  DateTime _fecha = soloFecha(DateTime.now());
  String? _error;
  bool _guardando = false;

  @override
  void dispose() {
    _valor.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final esPorcentaje = widget.concepto.esPorcentaje;

    return AlertDialog(
      title: Text(l10n.nuevoValor),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextField(
            controller: _valor,
            autofocus: true,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            inputFormatters: [
              FilteringTextInputFormatter.allow(RegExp(r'[0-9.,]')),
            ],
            decoration: InputDecoration(
              labelText: l10n.valorConcepto,
              helperText: esPorcentaje
                  ? l10n.valorAyudaPorcentaje
                  : l10n.agregarValorAyuda,
              prefixText: esPorcentaje ? null : r'$ ',
              suffixText: esPorcentaje ? '%' : null,
              errorText: _error,
            ),
          ),
          const SizedBox(height: 12),
          OutlinedButton.icon(
            onPressed: _elegirFecha,
            icon: const Icon(Icons.event),
            label: Text(l10n.fechaEfectivaCon(formatearFechaLarga(_fecha))),
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: _guardando ? null : () => Navigator.of(context).pop(false),
          child: Text(l10n.cancelar),
        ),
        FilledButton(
          onPressed: _guardando ? null : _guardar,
          child: _guardando
              ? const SizedBox(
                  width: 18,
                  height: 18,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
              : Text(l10n.agregarValor),
        ),
      ],
    );
  }

  Future<void> _elegirFecha() async {
    final fecha = await showDatePicker(
      context: context,
      initialDate: _fecha,
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
      locale: const Locale('es', 'CO'),
    );
    if (fecha != null && mounted) {
      setState(() => _fecha = fecha);
    }
  }

  Future<void> _guardar() async {
    final l10n = AppLocalizations.of(context);
    final valor = parsearDecimal(_valor.text);
    if (valor == null || valor < Decimal.zero) {
      setState(() => _error = l10n.valorConceptoInvalido);
      return;
    }
    if (widget.concepto.esPorcentaje && valor > Decimal.fromInt(100)) {
      setState(() => _error = l10n.porcentajeRangoError);
      return;
    }
    setState(() {
      _guardando = true;
      _error = null;
    });
    try {
      await ref
          .read(facturacionRepositoryProvider)
          .agregarValor(
            conceptoId: widget.concepto.id,
            valor: valor,
            fechaEfectiva: _fecha,
          );
      if (mounted) Navigator.of(context).pop(true);
    } catch (_) {
      if (mounted) {
        setState(() {
          _guardando = false;
          _error = l10n.errorCarga;
        });
      }
    }
  }
}
