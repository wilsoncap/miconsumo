import 'package:material_ui/material_ui.dart';

import '../../../core/utils/fechas.dart';
import '../../../l10n/app_localizations.dart';

class SelectorMes extends StatelessWidget {
  const SelectorMes({
    super.key,
    required this.mes,
    required this.puedeAvanzar,
    required this.onAnterior,
    required this.onSiguiente,
  });

  final DateTime mes;
  final bool puedeAvanzar;
  final VoidCallback onAnterior;
  final VoidCallback onSiguiente;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Row(
      children: [
        Semantics(
          button: true,
          label: l10n.mesAnterior,
          child: IconButton(
            tooltip: l10n.mesAnterior,
            onPressed: onAnterior,
            icon: const Icon(Icons.chevron_left),
          ),
        ),
        Expanded(
          child: Text(
            formatearMes(mes),
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.titleMedium,
          ),
        ),
        Semantics(
          button: true,
          enabled: puedeAvanzar,
          label: l10n.mesSiguiente,
          child: IconButton(
            tooltip: l10n.mesSiguiente,
            onPressed: puedeAvanzar ? onSiguiente : null,
            icon: const Icon(Icons.chevron_right),
          ),
        ),
      ],
    );
  }
}
