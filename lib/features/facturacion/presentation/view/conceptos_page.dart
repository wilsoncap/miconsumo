import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/di/providers.dart';
import '../../../../core/ui/widgets/comunes.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../servicios/domain/servicio.dart';
import '../../../servicios/presentation/providers.dart';
import '../../domain/concepto.dart';
import '../providers.dart';
import 'facturacion_formato.dart';

class ConceptosPage extends ConsumerWidget {
  const ConceptosPage({super.key, required this.servicioId});

  final int servicioId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final servicioAsync = ref.watch(servicioProvider(servicioId));
    final conceptosAsync = ref.watch(conceptosConValorProvider(servicioId));

    final cargando = servicioAsync.isLoading || conceptosAsync.isLoading;
    final error = servicioAsync.hasError || conceptosAsync.hasError;
    final servicio = servicioAsync.value;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.conceptosFacturacion)),
      body: cargando
          ? const EstadoCargando()
          : error || servicio == null
          ? EstadoError(
              onReintentar: () {
                ref.invalidate(servicioProvider(servicioId));
                ref.invalidate(conceptosConValorProvider(servicioId));
              },
            )
          : _Contenido(
              servicio: servicio,
              conceptos: conceptosAsync.value ?? const [],
            ),
      floatingActionButton: (conceptosAsync.value ?? const []).isEmpty
          ? null
          : FloatingActionButton.extended(
              onPressed: () =>
                  context.push('/servicios/$servicioId/conceptos/nuevo'),
              icon: const Icon(Icons.add),
              label: Text(l10n.agregarConcepto),
            ),
    );
  }
}

class _Contenido extends StatelessWidget {
  const _Contenido({required this.servicio, required this.conceptos});

  final Servicio servicio;
  final List<ConceptoConValor> conceptos;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    if (conceptos.isEmpty) {
      return EstadoVacio(
        icono: Icons.receipt_long_outlined,
        titulo: l10n.conceptosVacioTitulo,
        mensaje: l10n.conceptosVacioMensaje,
        accionTexto: l10n.agregarConcepto,
        onAccion: () =>
            context.push('/servicios/${servicio.id}/conceptos/nuevo'),
      );
    }

    return ContenidoPage(
      child: ListView.separated(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 96),
        itemCount: conceptos.length,
        separatorBuilder: (context, index) => const SizedBox(height: 8),
        itemBuilder: (context, index) => _FilaConcepto(
          servicio: servicio,
          item: conceptos[index],
          todos: conceptos,
        ),
      ),
    );
  }
}

class _FilaConcepto extends ConsumerWidget {
  const _FilaConcepto({
    required this.servicio,
    required this.item,
    required this.todos,
  });

  final Servicio servicio;
  final ConceptoConValor item;
  final List<ConceptoConValor> todos;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final colores = Theme.of(context).colorScheme;
    final concepto = item.concepto;
    final inactivo = !concepto.activo;
    final nombreBase = _nombreBase(concepto.conceptoBaseId);

    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () =>
            context.push('/servicios/${servicio.id}/conceptos/${concepto.id}'),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 8, 12),
          child: Row(
            children: [
              _SignoConcepto(signo: concepto.signo),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      concepto.nombre,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        color: inactivo
                            ? colores.onSurfaceVariant
                            : colores.onSurface,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      descripcionBaseConcepto(
                        l10n,
                        concepto,
                        nombreConceptoBase: nombreBase,
                      ),
                      style: Theme.of(context).textTheme.bodySmall
                          ?.copyWith(color: colores.onSurfaceVariant),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      descripcionValorConcepto(
                        l10n,
                        concepto,
                        item.valorVigente?.valor,
                        servicio.unidad.simbolo,
                      ),
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: colores.onSurface,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    if (inactivo)
                      Text(
                        l10n.conceptoInactivo,
                        style: Theme.of(context).textTheme.labelSmall
                            ?.copyWith(color: colores.onSurfaceVariant),
                      ),
                  ],
                ),
              ),
              Semantics(
                label: concepto.activo ? l10n.desactivar : l10n.reactivar,
                child: Switch(
                  value: concepto.activo,
                  onChanged: (valor) => _cambiarActivo(context, ref, valor),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  String? _nombreBase(int? id) {
    if (id == null) return null;
    for (final item in todos) {
      if (item.concepto.id == id) return item.concepto.nombre;
    }
    return null;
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
          .cambiarActivoConcepto(item.concepto.id, activo: activo);
    } catch (_) {
      messenger.showSnackBar(SnackBar(content: Text(l10n.errorCarga)));
    }
  }
}

class _SignoConcepto extends StatelessWidget {
  const _SignoConcepto({required this.signo});

  final SignoConcepto signo;

  @override
  Widget build(BuildContext context) {
    final colores = Theme.of(context).colorScheme;
    final esSuma = signo == SignoConcepto.suma;
    return Container(
      width: 32,
      height: 32,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: esSuma ? colores.primaryContainer : colores.errorContainer,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        signoTexto(signo),
        style: Theme.of(context).textTheme.titleMedium?.copyWith(
          color: esSuma ? colores.onPrimaryContainer : colores.onErrorContainer,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}
