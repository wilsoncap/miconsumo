// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appTitle => 'Mi Consumo';

  @override
  String get misServicios => 'Mis servicios';

  @override
  String get nuevoServicio => 'Nuevo servicio';

  @override
  String get editarServicio => 'Editar servicio';

  @override
  String get mediciones => 'Mediciones';

  @override
  String get registrarLectura => 'Registrar lectura';

  @override
  String get consumo => 'Consumo';

  @override
  String get fotoDelMedidor => 'Foto del medidor';

  @override
  String get guardar => 'Guardar';

  @override
  String get registrar => 'Registrar';

  @override
  String get reintentar => 'Reintentar';

  @override
  String get cancelar => 'Cancelar';

  @override
  String get cerrar => 'Cerrar';

  @override
  String get agregarServicio => 'Agregar servicio';

  @override
  String get registrarElPrimero => 'Registrar el primero';

  @override
  String get registrarLaPrimera => 'Registrar la primera';

  @override
  String get registrarOtra => 'Registrar otra';

  @override
  String get verMediciones => 'Ver mediciones';

  @override
  String get verFoto => 'Ver foto';

  @override
  String get tomarFoto => 'Tomar foto';

  @override
  String get elegirGaleria => 'Elegir de la galería';

  @override
  String get quitarFoto => 'Quitar la foto';

  @override
  String get fotoLista => 'Foto lista para guardar';

  @override
  String get guardarIgual => 'Guardar igual';

  @override
  String get inactivo => 'Inactivo';

  @override
  String get desactivar => 'Desactivar';

  @override
  String get reactivar => 'Reactivar';

  @override
  String get conContrato => 'Con número de contrato';

  @override
  String get conFoto => 'Con foto del medidor';

  @override
  String get sinConsumoAun => 'Sin consumo aún';

  @override
  String get reemplazada => 'Reemplazada';

  @override
  String get cargando => 'Cargando…';

  @override
  String get errorCarga =>
      'No pudimos cargar la información. Intenta de nuevo.';

  @override
  String get serviciosVacioTitulo => 'Todavía no tienes servicios';

  @override
  String get serviciosVacioMensaje =>
      'Registra la luz, el agua o el gas para empezar a medir su consumo.';

  @override
  String get nombreServicio => 'Nombre del servicio';

  @override
  String get nombreAyuda => 'Por ejemplo: Luz, Agua, Gas';

  @override
  String get nombreVacioError => 'Escribe un nombre para el servicio.';

  @override
  String get nombreDuplicadoError => 'Ya tienes un servicio con ese nombre.';

  @override
  String get unidadMedida => 'Unidad de medida';

  @override
  String get unidadBloqueada =>
      'No puedes cambiar la unidad porque este servicio ya tiene mediciones registradas.';

  @override
  String get contratoOpcional => 'Número de contrato (opcional)';

  @override
  String get contratoAyuda =>
      'Aparece en tu factura. Se queda en este teléfono.';

  @override
  String get servicioInactivoAviso =>
      'Ese servicio está desactivado, así que no admite lecturas.';

  @override
  String get lecturasVacioTitulo => 'Todavía no hay lecturas';

  @override
  String get lecturasVacioMensaje =>
      'Anota el número que muestra tu medidor para empezar a ver tu consumo.';

  @override
  String fechaLectura(String fecha) {
    return 'Fecha de la lectura: $fecha';
  }

  @override
  String get lecturaMedidor => 'Lectura del medidor';

  @override
  String get lecturaAyuda => 'El número que muestra el contador';

  @override
  String get fotoOpcionalTitulo => 'Foto del medidor (opcional)';

  @override
  String get fotoRefuerza => 'Una foto refuerza tu evidencia.';

  @override
  String get lecturaMenorTitulo => 'La lectura es menor que la anterior';

  @override
  String lecturaMenorMensaje(String valor, String anterior, String unidad) {
    return 'Anotaste $valor $unidad y la lectura anterior fue $anterior $unidad. Puede pasar si cambiaron el medidor. ¿La guardamos igual?';
  }

  @override
  String get fechaFuturaError =>
      'No puedes registrar una lectura con una fecha futura.';

  @override
  String get valorInvalidoError => 'Escribe un número válido para la lectura.';

  @override
  String get correccionAviso =>
      'Ya hay una lectura para ese día. Al registrar, la anterior quedará como Reemplazada.';

  @override
  String get esteMes => 'Este mes';

  @override
  String get mesAnterior => 'Mes anterior';

  @override
  String get mesSiguiente => 'Mes siguiente';

  @override
  String get variacion => 'Variación';

  @override
  String get promedioDiario => 'Promedio diario';

  @override
  String get diaMayorConsumo => 'Día de mayor consumo';

  @override
  String get sinComparacion => 'Sin comparación';

  @override
  String get consumoNegativoAviso =>
      'Hay un consumo negativo. Revisa si el medidor se reinició o si corregiste una lectura.';

  @override
  String get consumoSinLecturasTitulo => 'Sin lecturas todavía';

  @override
  String get consumoSinLecturasMensaje =>
      'Registra la lectura de tu medidor para empezar a ver tu consumo.';

  @override
  String get consumoUnaLecturaTitulo => 'Hace falta una segunda lectura';

  @override
  String consumoUnaLecturaMensaje(String unidad) {
    return 'Con una sola lectura no hay consumo que calcular. Registra otra y verás aquí tu consumo en $unidad.';
  }

  @override
  String get consumoMesSinLecturasTitulo => 'Este mes no tiene lecturas';

  @override
  String get consumoMesSinLecturasMensaje =>
      'Registra una lectura para este período o cambia de mes para ver otro consumo.';

  @override
  String get consumoMesSinConsumoTitulo => 'Todavía no hay consumo este mes';

  @override
  String get consumoMesSinConsumoMensaje =>
      'La primera lectura del mes no produce consumo. Registra otra lectura para verlo aquí.';

  @override
  String get fotoNoDisponible => 'La foto ya no está disponible.';

  @override
  String get facturacion => 'Facturación';

  @override
  String get conceptosFacturacion => 'Conceptos de facturación';

  @override
  String get conceptosVacioTitulo => 'Todavía no hay conceptos';

  @override
  String get conceptosVacioMensaje =>
      'Agrega los cobros de tu factura para calcularla.';

  @override
  String get agregarConcepto => 'Agregar concepto';

  @override
  String get nuevoConcepto => 'Nuevo concepto';

  @override
  String get nombreConcepto => 'Nombre del concepto';

  @override
  String get nombreConceptoAyuda =>
      'Por ejemplo: Consumo, Alumbrado público, Aseo';

  @override
  String get nombreConceptoVacioError => 'Escribe un nombre para el concepto.';

  @override
  String get nombreConceptoDuplicadoError =>
      'Ya tienes un concepto con ese nombre en este servicio.';

  @override
  String get baseCalculo => 'Base de cálculo';

  @override
  String get baseFijo => 'Monto fijo';

  @override
  String get baseConsumo => 'Por consumo';

  @override
  String get basePorcentaje => 'Porcentaje de otro concepto';

  @override
  String get signo => 'Signo';

  @override
  String get signoSuma => 'Suma';

  @override
  String get signoResta => 'Resta';

  @override
  String get valorConcepto => 'Valor';

  @override
  String get valorAyudaFijo => 'Pesos por período';

  @override
  String valorAyudaConsumo(String unidad) {
    return 'Pesos por $unidad';
  }

  @override
  String get valorAyudaPorcentaje => 'Porcentaje entre 0 y 100';

  @override
  String get valorConceptoInvalido => 'Escribe un valor válido.';

  @override
  String get porcentajeRangoError => 'El porcentaje debe estar entre 0 y 100.';

  @override
  String get conceptoBase => 'Concepto base';

  @override
  String get conceptoBaseRequeridoError =>
      'Elige el concepto del que se calcula el porcentaje.';

  @override
  String get fechaEfectiva => 'Fecha efectiva';

  @override
  String fechaEfectivaCon(String fecha) {
    return 'Fecha efectiva: $fecha';
  }

  @override
  String get guardarConcepto => 'Guardar concepto';

  @override
  String get conceptoInactivo => 'Inactivo';

  @override
  String get sinValorVigente => 'Sin valor vigente';

  @override
  String valorVigenteDesde(String fecha) {
    return 'Valor vigente desde $fecha';
  }

  @override
  String get historialValores => 'Historial de valores';

  @override
  String get agregarValor => 'Agregar valor';

  @override
  String get nuevoValor => 'Nuevo valor';

  @override
  String get valorAgregado => 'Valor agregado.';

  @override
  String porcentajeDe(String valor, String concepto) {
    return '$valor % de $concepto';
  }

  @override
  String get conceptoFijoDescripcion => 'Monto fijo';

  @override
  String get conceptoConsumoDescripcion => 'Por consumo';

  @override
  String get conceptoPorcentajeDescripcion => 'Porcentaje';

  @override
  String get historialVacio => 'Todavía no hay valores registrados.';

  @override
  String get agregarValorAyuda =>
      'El valor anterior se conserva en el historial.';

  @override
  String get vigente => 'Vigente';

  @override
  String get fechasCorte => 'Fechas de corte';

  @override
  String get diaCorte => 'Día de corte';

  @override
  String get diaCorteAyuda => 'Día del mes en que la empresa corta la factura.';

  @override
  String get diaCorteInvalido => 'Escribe un día entre 1 y 31.';

  @override
  String get ajustarFestivos => 'Ajustar por festivos colombianos';

  @override
  String get ajustarFestivosAyuda =>
      'Si el corte cae en domingo o festivo, se corre al siguiente día hábil.';

  @override
  String proximoCorte(String fecha) {
    return 'Próximo corte: $fecha';
  }

  @override
  String get proximosCortes => 'Próximos cortes';

  @override
  String get corteAjustado => 'Ajustado';

  @override
  String get guardarConfiguracion => 'Guardar configuración';

  @override
  String get configuracionGuardada => 'Configuración guardada.';

  @override
  String get errorGuardarConfiguracion =>
      'No pudimos guardar la configuración.';

  @override
  String get calculoFactura => 'Cálculo de la factura';

  @override
  String get consumoPeriodo => 'Consumo del período';

  @override
  String get conceptosAplicados => 'Conceptos aplicados';

  @override
  String get sinConceptosActivos => 'No hay conceptos activos';

  @override
  String get sinConceptosActivosMensaje =>
      'Agrega conceptos de facturación para calcular la factura.';

  @override
  String get faltanValoresAviso =>
      'Faltan valores para algunos conceptos. Complétalos antes de cerrar el período.';

  @override
  String get periodoSinLecturasTitulo =>
      'El período no tiene lecturas suficientes';

  @override
  String get periodoSinLecturasMensaje =>
      'Registra lecturas del período para poder calcular la factura.';

  @override
  String get subtotal => 'Subtotal';

  @override
  String get total => 'Total';

  @override
  String get valorFacturado => 'Valor facturado por la empresa (opcional)';

  @override
  String get valorFacturadoAyuda => 'Para comparar con tu cálculo.';

  @override
  String get diferencia => 'Diferencia';

  @override
  String get cerrarPeriodo => 'Cerrar período';

  @override
  String get cerrarPeriodoTitulo => '¿Cerrar este período?';

  @override
  String get cerrarPeriodoMensaje =>
      'El total quedará congelado y no se recalculará. No podrás reabrirlo.';

  @override
  String get periodoCerrado => 'Período cerrado';

  @override
  String periodoCerradoMensaje(String fecha) {
    return 'Este período se congeló el $fecha. No se recalcula.';
  }

  @override
  String get periodoAbierto => 'Período abierto';

  @override
  String get facturaEstimada => 'Factura estimada';

  @override
  String get sinValorFacturado => 'Sin valor facturado';

  @override
  String get valorFacturadoGuardado => 'Valor facturado guardado.';

  @override
  String get guardarValorFacturado => 'Guardar valor facturado';

  @override
  String conceptoSinValorAviso(String nombre) {
    return 'El concepto “$nombre” no tiene valor vigente para la fecha de corte.';
  }

  @override
  String conceptoBaseInvalidoAviso(String nombre) {
    return 'El concepto “$nombre” tiene un concepto base no disponible.';
  }

  @override
  String conceptoCicloAviso(String nombre) {
    return 'El concepto “$nombre” tiene una referencia circular.';
  }

  @override
  String conceptoPorcentajeInvalidoAviso(String nombre) {
    return 'El concepto “$nombre” tiene un porcentaje fuera de rango.';
  }

  @override
  String get cerrarPeriodoExito => 'Período cerrado.';

  @override
  String get errorCerrarPeriodo => 'No pudimos cerrar el período.';

  @override
  String fechaCorteFactura(String fecha) {
    return 'Fecha de corte: $fecha';
  }

  @override
  String get totalFactura => 'Total de la factura';

  @override
  String get comparacionFactura => 'Comparación con la factura';

  @override
  String get facturado => 'Facturado';

  @override
  String get calculo => 'Cálculo';

  @override
  String get compartirProtesta => 'Compartir como protesta';

  @override
  String get vistaPreviaEvidencia => 'Vista previa de la evidencia';

  @override
  String get compartir => 'Compartir';

  @override
  String get evidenciaServicio => 'Servicio';

  @override
  String get evidenciaContrato => 'Contrato';

  @override
  String get evidenciaPeriodo => 'Período';

  @override
  String get evidenciaLecturas => 'Lecturas';

  @override
  String get evidenciaConsumo => 'Consumo';

  @override
  String get evidenciaFactura => 'Factura estimada';

  @override
  String get evidenciaComparacion => 'Comparación con el mes anterior';

  @override
  String get sinContrato => 'Sin contrato';

  @override
  String get errorCompartir => 'No pudimos abrir el menú de compartir.';

  @override
  String compartirTextoEncabezado(String servicio) {
    return 'Mi Consumo — Evidencia de $servicio';
  }

  @override
  String compartirTextoContrato(String contrato) {
    return 'Contrato: $contrato';
  }

  @override
  String compartirTextoPeriodo(String periodo) {
    return 'Período: $periodo';
  }

  @override
  String compartirTextoConsumo(String valor, String unidad) {
    return 'Consumo: $valor $unidad';
  }

  @override
  String compartirTextoFactura(String valor) {
    return 'Factura estimada: $valor';
  }

  @override
  String get compartirTextoLector => 'Lecturas:';

  @override
  String compartirTextoLectura(String fecha, String valor, String unidad) {
    return '• $fecha: $valor $unidad';
  }

  @override
  String compartirTextoComparacion(String valor) {
    return 'Comparación con el mes anterior: $valor';
  }

  @override
  String get compartirTextoPie =>
      'Evidencia registrada en Mi Consumo. Los datos no se subieron a Internet.';

  @override
  String get compartirAviso => 'Se compartirá solo cuando pulses el botón.';

  @override
  String get sinLecturasCompartirTitulo => 'No hay lecturas para compartir';

  @override
  String get sinLecturasCompartirMensaje =>
      'Registra lecturas del período para crear la evidencia.';

  @override
  String get evidenciaSinFactura => 'Sin factura calculada';

  @override
  String get cargarDatosEjemplo => 'Cargar datos de ejemplo';

  @override
  String get datosEjemploConfirmacionTitulo => '¿Cargar datos de ejemplo?';

  @override
  String get datosEjemploConfirmacionMensaje =>
      'Se agregarán Luz, Agua, Gas y Gas pipeta con lecturas de noviembre de 2026. No se borrará nada de lo que ya tengas.';

  @override
  String get cargar => 'Cargar';

  @override
  String get datosEjemploGuardados => 'Datos de ejemplo cargados.';

  @override
  String get datosEjemploError => 'No pudimos cargar los datos de ejemplo.';

  @override
  String get masAcciones => 'Más acciones';

  @override
  String get modulosFacturacion => 'Facturación';

  @override
  String consumoUnDia(String valor, String unidad) {
    return '$valor $unidad';
  }

  @override
  String consumoVariosDias(int dias, String valor, String unidad) {
    return '$dias días · $valor $unidad';
  }

  @override
  String chartTooltip(String fecha, String valor, String unidad) {
    return '$fecha: $valor $unidad';
  }

  @override
  String consumoEtiqueta(Object fecha, Object unidad, Object valor) {
    return 'Consumo de $fecha: $valor $unidad';
  }
}
