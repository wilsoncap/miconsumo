# Mi Consumo

App Android offline-first para registrar el consumo diario de los servicios del
hogar (luz, agua y gas) y compararlo con lo que cobra la empresa proveedora.

Es una libreta de evidencia doméstica: nada se elimina, las lecturas no se
editan (corregir es agregar una lectura nueva) y las fotos del medidor nunca se
sobrescriben.

## Estado

Implementado:

- Mis servicios (crear, editar, activar/desactivar sin borrar).
- Mediciones por servicio, con corrección y lecturas reemplazadas.
- Registro de lectura con fecha, validaciones, aviso de lectura menor y foto
  opcional en almacenamiento privado.
- Consumo mensual con gráfica de barras, promedio, comparación con el mes
  anterior y aviso de consumo negativo.
- Visor de foto.
- Conceptos de facturación con valores append-only, historial y activación.
- Fechas de corte con ajuste por domingos y festivos colombianos.
- Cálculo de factura con conceptos fijos, por consumo y porcentaje; cierre de
  período congelado y comparación contra el valor facturado.
- Compartir como protesta con la hoja nativa de Android, sin subir nada.
- Menú de acciones por servicio: editar, mediciones, consumo, facturación y
  compartir.
- Datos de ejemplo opcionales desde el estado vacío o desde el menú superior de
  Mis servicios, sin borrar datos existentes.
- Estados de carga, vacío, error y avisos.
- Tema Material 3 claro y oscuro, textos en español de Colombia (`es_CO`).

## Arquitectura

- Flutter + Material 3.
- Riverpod para estado e inyección de dependencias.
- Drift para persistencia local (`schemaVersion = 3`).
- go_router para navegación jerárquica.
- Dominio en Dart puro, sin Flutter, Drift ni go_router.
- `intl` + ARB para localización; `decimal` para consumo y dinero (sin `double`).
- `fl_chart` para la gráfica de consumo; `image_picker` para las fotos.
- `share_plus` para la hoja nativa de compartir.

Estructura principal:

```text
lib/
├── app/          # app, router, base de datos y DI
├── core/         # tema, widgets compartidos, utilidades y errores
├── features/
│   ├── servicios/
│   └── mediciones/
└── l10n/         # ARB y traducciones generadas
```

## Ejecutar

```bash
flutter pub get
dart run build_runner build
flutter gen-l10n
flutter run
```

## Puertas de calidad

```bash
dart format --set-exit-if-changed .
dart analyze
flutter test
```

Las pruebas cubren dominio, festivos, cálculo de factura, repositorios Drift,
ViewModels, widgets, goldens y pureza del dominio.

## Supuestos

- La app arranca vacía. El botón **Cargar datos de ejemplo** agrega el set de
  noviembre de 2026 del prompt sin borrar nada existente.
- Un solo hogar por instalación, sin login, nube ni analítica.
- La unidad no se puede cambiar cuando el servicio ya tiene lecturas.
- El promedio diario se calcula sobre los días transcurridos del mes hasta la
  última lectura.
- Si un mes solo contiene la primera lectura histórica, se muestra un estado
  informativo de “sin consumo” en lugar de una gráfica vacía.
- El porcentaje de un concepto se calcula sobre el valor absoluto del concepto
  base, y luego se aplica el signo del concepto porcentual.
- Un período cerrado guarda consumo, subtotal, total y detalle; no se recalcula.
- Los conceptos y sus valores nunca se eliminan: se desactivan o se agrega un
  valor nuevo con fecha efectiva.
