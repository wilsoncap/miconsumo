import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/ui/widgets/comunes.dart';
import '../../../../core/utils/fechas.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../servicios/domain/servicio.dart';
import '../../../servicios/presentation/providers.dart';
import '../../domain/concepto.dart';
import '../providers.dart';
import '../state/concepto_form_state.dart';
import '../viewmodel/concepto_form_viewmodel.dart';

class ConceptoFormPage extends ConsumerWidget {
  const ConceptoFormPage({super.key, required this.servicioId});

  final int servicioId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final servicioAsync = ref.watch(servicioProvider(servicioId));

    return Scaffold(
      appBar: AppBar(title: Text(l10n.nuevoConcepto)),
      body: servicioAsync.when(
        loading: () => const EstadoCargando(),
        error: (error, stackTrace) => EstadoError(
          onReintentar: () => ref.invalidate(servicioProvider(servicioId)),
        ),
        data: (servicio) {
          if (servicio == null) {
            return EstadoError(
              onReintentar: () => ref.invalidate(servicioProvider(servicioId)),
            );
          }
          return _FormularioConcepto(servicio: servicio);
        },
      ),
      bottomNavigationBar: servicioAsync.hasValue && servicioAsync.value != null
          ? _BotonGuardarConcepto(servicioId: servicioId)
          : null,
    );
  }
}

class _FormularioConcepto extends ConsumerStatefulWidget {
  const _FormularioConcepto({required this.servicio});

  final Servicio servicio;

  @override
  ConsumerState<_FormularioConcepto> createState() =>
      _FormularioConceptoState();
}

class _FormularioConceptoState extends ConsumerState<_FormularioConcepto> {
  late final TextEditingController _nombre;
  late final TextEditingController _valor;

  @override
  void initState() {
    super.initState();
    final estado = ref.read(conceptoFormViewModelProvider(widget.servicio.id));
    _nombre = TextEditingController(text: estado.nombre);
    _valor = TextEditingController(text: estado.valorTexto);
  }

  @override
  void dispose() {
    _nombre.dispose();
    _valor.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colores = Theme.of(context).colorScheme;
    final estado = ref.watch(conceptoFormViewModelProvider(widget.servicio.id));
    final conceptos = ref
        .watch(conceptosConValorProvider(widget.servicio.id))
        .value
        ?.where((item) => item.concepto.activo)
        .toList(growable: false);
    final unidad = widget.servicio.unidad.simbolo;

    return ContenidoPage(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 32),
        children: [
          TextField(
            controller: _nombre,
            maxLength: 60,
            textCapitalization: TextCapitalization.sentences,
            decoration: InputDecoration(
              labelText: l10n.nombreConcepto,
              helperText: l10n.nombreConceptoAyuda,
              errorText: _errorNombre(l10n, estado.errorNombre),
            ),
            onChanged: ref
                .read(
                  conceptoFormViewModelProvider(widget.servicio.id).notifier,
                )
                .actualizarNombre,
          ),
          const SizedBox(height: 16),
          Text(
            l10n.baseCalculo,
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final base in BaseConcepto.values)
                ChoiceChip(
                  label: Text(_etiquetaBase(l10n, base)),
                  selected: estado.base == base,
                  onSelected: (_) => ref
                      .read(
                        conceptoFormViewModelProvider(widget.servicio.id)
                            .notifier,
                      )
                      .actualizarBase(base),
                ),
            ],
          ),
          if (estado.base == BaseConcepto.porcentaje) ...[
            const SizedBox(height: 16),
            InputDecorator(
              decoration: InputDecoration(
                labelText: l10n.conceptoBase,
                errorText: estado.errorValor == ErrorValorConcepto.baseRequerida
                    ? l10n.conceptoBaseRequeridoError
                    : null,
              ),
              child: DropdownButtonHideUnderline(
                child: DropdownButton<int>(
                  isExpanded: true,
                  value: estado.conceptoBaseId,
                  hint: Text(
                    conceptos == null || conceptos.isEmpty
                        ? l10n.sinConceptosActivos
                        : l10n.conceptoBase,
                  ),
                  items: [
                    for (final item in conceptos ?? const <ConceptoConValor>[])
                      DropdownMenuItem(
                        value: item.concepto.id,
                        child: Text(item.concepto.nombre),
                      ),
                  ],
                  onChanged: (valor) => ref
                      .read(
                        conceptoFormViewModelProvider(widget.servicio.id)
                            .notifier,
                      )
                      .actualizarConceptoBase(valor),
                ),
              ),
            ),
          ],
          const SizedBox(height: 16),
          Text(l10n.signo, style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 8),
          SegmentedButton<SignoConcepto>(
            segments: [
              ButtonSegment(
                value: SignoConcepto.suma,
                label: Text(l10n.signoSuma),
                icon: const Icon(Icons.add),
              ),
              ButtonSegment(
                value: SignoConcepto.resta,
                label: Text(l10n.signoResta),
                icon: const Icon(Icons.remove),
              ),
            ],
            selected: {estado.signo},
            onSelectionChanged: (seleccion) => ref
                .read(
                  conceptoFormViewModelProvider(widget.servicio.id).notifier,
                )
                .actualizarSigno(seleccion.first),
          ),
          const SizedBox(height: 16),
          TextField(
            controller: _valor,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            inputFormatters: [
              FilteringTextInputFormatter.allow(RegExp(r'[0-9.,]')),
            ],
            decoration: InputDecoration(
              labelText: l10n.valorConcepto,
              helperText: _ayudaValor(l10n, estado.base, unidad),
              prefixText: estado.base == BaseConcepto.porcentaje ? null : r'$ ',
              suffixText: estado.base == BaseConcepto.porcentaje ? '%' : null,
              errorText: _errorValor(l10n, estado.errorValor),
            ),
            onChanged: ref
                .read(
                  conceptoFormViewModelProvider(widget.servicio.id).notifier,
                )
                .actualizarValor,
          ),
          const SizedBox(height: 16),
          OutlinedButton.icon(
            onPressed: () => _elegirFecha(context),
            icon: const Icon(Icons.event),
            label: Text(
              l10n.fechaEfectivaCon(formatearFechaLarga(estado.fechaEfectiva)),
            ),
          ),
          if (estado.errorGeneral) ...[
            const SizedBox(height: 16),
            Text(
              l10n.errorCarga,
              style: Theme.of(context).textTheme.bodyMedium
                  ?.copyWith(color: colores.error),
            ),
          ],
        ],
      ),
    );
  }

  String _etiquetaBase(AppLocalizations l10n, BaseConcepto base) {
    return switch (base) {
      BaseConcepto.fijo => l10n.baseFijo,
      BaseConcepto.consumo => l10n.baseConsumo,
      BaseConcepto.porcentaje => l10n.basePorcentaje,
    };
  }

  String _ayudaValor(AppLocalizations l10n, BaseConcepto base, String unidad) {
    return switch (base) {
      BaseConcepto.fijo => l10n.valorAyudaFijo,
      BaseConcepto.consumo => l10n.valorAyudaConsumo(unidad),
      BaseConcepto.porcentaje => l10n.valorAyudaPorcentaje,
    };
  }

  String? _errorNombre(AppLocalizations l10n, ErrorNombreConcepto? error) {
    return switch (error) {
      ErrorNombreConcepto.vacio => l10n.nombreConceptoVacioError,
      ErrorNombreConcepto.duplicado => l10n.nombreConceptoDuplicadoError,
      null => null,
    };
  }

  String? _errorValor(AppLocalizations l10n, ErrorValorConcepto? error) {
    return switch (error) {
      ErrorValorConcepto.invalido => l10n.valorConceptoInvalido,
      ErrorValorConcepto.porcentajeRango => l10n.porcentajeRangoError,
      ErrorValorConcepto.baseRequerida => null,
      null => null,
    };
  }

  Future<void> _elegirFecha(BuildContext context) async {
    final estado = ref.read(conceptoFormViewModelProvider(widget.servicio.id));
    final fecha = await showDatePicker(
      context: context,
      initialDate: estado.fechaEfectiva,
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
      locale: const Locale('es', 'CO'),
    );
    if (fecha != null && mounted) {
      ref
          .read(conceptoFormViewModelProvider(widget.servicio.id).notifier)
          .actualizarFecha(fecha);
    }
  }
}

class _BotonGuardarConcepto extends ConsumerWidget {
  const _BotonGuardarConcepto({required this.servicioId});

  final int servicioId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final estado = ref.watch(conceptoFormViewModelProvider(servicioId));

    return SafeArea(
      top: false,
      child: Center(
        heightFactor: 1,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 720),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
            child: SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: estado.guardando
                    ? null
                    : () => _guardar(context, ref),
                child: estado.guardando
                    ? const SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : Text(l10n.guardarConcepto),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _guardar(BuildContext context, WidgetRef ref) async {
    final l10n = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context);
    final router = GoRouter.of(context);
    final guardado = await ref
        .read(conceptoFormViewModelProvider(servicioId).notifier)
        .guardar();
    if (!context.mounted) return;
    if (guardado) {
      ref.invalidate(conceptosConValorProvider(servicioId));
      router.pop();
    } else {
      final estado = ref.read(conceptoFormViewModelProvider(servicioId));
      if (estado.errorGeneral) {
        messenger.showSnackBar(SnackBar(content: Text(l10n.errorCarga)));
      }
    }
  }
}
