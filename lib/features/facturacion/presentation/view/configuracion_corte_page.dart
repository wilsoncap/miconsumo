import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../app/di/providers.dart';
import '../../../../core/ui/widgets/comunes.dart';
import '../../../../core/utils/fechas.dart';
import '../../../../l10n/app_localizations.dart';
import '../../domain/configuracion_corte.dart';
import '../../domain/festivos_colombia.dart';
import '../providers.dart';

class ConfiguracionCortePage extends ConsumerWidget {
  const ConfiguracionCortePage({super.key, required this.servicioId});

  final int servicioId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final configuracionAsync = ref.watch(
      configuracionCorteProvider(servicioId),
    );

    return Scaffold(
      appBar: AppBar(title: Text(l10n.fechasCorte)),
      body: configuracionAsync.when(
        loading: () => const EstadoCargando(),
        error: (error, stackTrace) => EstadoError(
          onReintentar: () =>
              ref.invalidate(configuracionCorteProvider(servicioId)),
        ),
        data: (configuracion) => _FormularioCorte(
          servicioId: servicioId,
          configuracion: configuracion,
        ),
      ),
    );
  }
}

class _FormularioCorte extends ConsumerStatefulWidget {
  const _FormularioCorte({
    required this.servicioId,
    required this.configuracion,
  });

  final int servicioId;
  final ConfiguracionCorte configuracion;

  @override
  ConsumerState<_FormularioCorte> createState() => _FormularioCorteState();
}

class _FormularioCorteState extends ConsumerState<_FormularioCorte> {
  late final TextEditingController _dia;
  late bool _ajustarFestivos;
  String? _errorDia;
  bool _guardando = false;

  @override
  void initState() {
    super.initState();
    _dia = TextEditingController(text: '${widget.configuracion.diaCorte}');
    _ajustarFestivos = widget.configuracion.ajustarFestivos;
  }

  @override
  void dispose() {
    _dia.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colores = Theme.of(context).colorScheme;
    final dia = int.tryParse(_dia.text) ?? widget.configuracion.diaCorte;
    final cortes = _proximosCortes(dia.clamp(1, 31), _ajustarFestivos);

    return ContenidoPage(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 32),
        children: [
          Text(
            l10n.diaCorteAyuda,
            style: Theme.of(context).textTheme.bodyMedium
                ?.copyWith(color: colores.onSurfaceVariant),
          ),
          const SizedBox(height: 16),
          TextField(
            controller: _dia,
            keyboardType: TextInputType.number,
            inputFormatters: [
              FilteringTextInputFormatter.digitsOnly,
              LengthLimitingTextInputFormatter(2),
            ],
            decoration: InputDecoration(
              labelText: l10n.diaCorte,
              helperText: l10n.diaCorteAyuda,
              errorText: _errorDia,
            ),
            onChanged: (_) => setState(() => _errorDia = null),
          ),
          const SizedBox(height: 8),
          SwitchListTile.adaptive(
            contentPadding: EdgeInsets.zero,
            title: Text(l10n.ajustarFestivos),
            subtitle: Text(l10n.ajustarFestivosAyuda),
            value: _ajustarFestivos,
            onChanged: (valor) => setState(() => _ajustarFestivos = valor),
          ),
          const SizedBox(height: 16),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l10n.proximoCorte(formatearFechaLarga(cortes.first.fecha)),
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    l10n.ajustarFestivosAyuda,
                    style: Theme.of(context).textTheme.bodySmall
                        ?.copyWith(color: colores.onSurfaceVariant),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    l10n.proximosCortes,
                    style: Theme.of(context).textTheme.labelLarge,
                  ),
                  const SizedBox(height: 8),
                  for (final corte in cortes)
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 4),
                      child: Row(
                        children: [
                          Icon(
                            corte.ajustado
                                ? Icons.event_available
                                : Icons.event,
                            size: 20,
                            color: colores.onSurfaceVariant,
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              formatearFechaLarga(corte.fecha),
                              style: Theme.of(context).textTheme.bodyMedium,
                            ),
                          ),
                          if (corte.ajustado)
                            Text(
                              l10n.corteAjustado,
                              style: Theme.of(context).textTheme.labelSmall
                                  ?.copyWith(color: colores.onSurfaceVariant),
                            ),
                        ],
                      ),
                    ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 24),
          SizedBox(
            width: double.infinity,
            child: FilledButton(
              onPressed: _guardando ? null : _guardar,
              child: _guardando
                  ? const SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : Text(l10n.guardarConfiguracion),
            ),
          ),
        ],
      ),
    );
  }

  List<_CortePreview> _proximosCortes(int dia, bool ajustar) {
    final hoy = soloFecha(DateTime.now());
    final cortes = <_CortePreview>[];
    var mes = primerDiaMes(hoy);
    while (cortes.length < 6) {
      final fecha = FestivosColombia.fechaCorteDelMes(
        mes,
        diaCorte: dia,
        ajustarFestivos: ajustar,
      );
      if (!fecha.isBefore(hoy)) {
        final sinAjuste = FestivosColombia.fechaCorteDelMes(
          mes,
          diaCorte: dia,
          ajustarFestivos: false,
        );
        cortes.add(_CortePreview(fecha, sinAjuste != fecha));
      }
      mes = DateTime(mes.year, mes.month + 1);
    }
    return cortes;
  }

  Future<void> _guardar() async {
    final l10n = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context);
    final dia = int.tryParse(_dia.text);
    if (dia == null || dia < 1 || dia > 31) {
      setState(() => _errorDia = l10n.diaCorteInvalido);
      return;
    }
    setState(() => _guardando = true);
    try {
      await ref
          .read(facturacionRepositoryProvider)
          .guardarConfiguracionCorte(
            widget.servicioId,
            diaCorte: dia,
            ajustarFestivos: _ajustarFestivos,
          );
      ref.invalidate(configuracionCorteProvider(widget.servicioId));
      messenger.showSnackBar(
        SnackBar(content: Text(l10n.configuracionGuardada)),
      );
    } catch (_) {
      messenger.showSnackBar(
        SnackBar(content: Text(l10n.errorGuardarConfiguracion)),
      );
    } finally {
      if (mounted) setState(() => _guardando = false);
    }
  }
}

class _CortePreview {
  const _CortePreview(this.fecha, this.ajustado);

  final DateTime fecha;
  final bool ajustado;
}
