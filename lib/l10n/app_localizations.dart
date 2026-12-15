import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_es.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[Locale('es')];

  /// No description provided for @appTitle.
  ///
  /// In es, this message translates to:
  /// **'Mi Consumo'**
  String get appTitle;

  /// No description provided for @misServicios.
  ///
  /// In es, this message translates to:
  /// **'Mis servicios'**
  String get misServicios;

  /// No description provided for @nuevoServicio.
  ///
  /// In es, this message translates to:
  /// **'Nuevo servicio'**
  String get nuevoServicio;

  /// No description provided for @editarServicio.
  ///
  /// In es, this message translates to:
  /// **'Editar servicio'**
  String get editarServicio;

  /// No description provided for @mediciones.
  ///
  /// In es, this message translates to:
  /// **'Mediciones'**
  String get mediciones;

  /// No description provided for @registrarLectura.
  ///
  /// In es, this message translates to:
  /// **'Registrar lectura'**
  String get registrarLectura;

  /// No description provided for @consumo.
  ///
  /// In es, this message translates to:
  /// **'Consumo'**
  String get consumo;

  /// No description provided for @fotoDelMedidor.
  ///
  /// In es, this message translates to:
  /// **'Foto del medidor'**
  String get fotoDelMedidor;

  /// No description provided for @guardar.
  ///
  /// In es, this message translates to:
  /// **'Guardar'**
  String get guardar;

  /// No description provided for @registrar.
  ///
  /// In es, this message translates to:
  /// **'Registrar'**
  String get registrar;

  /// No description provided for @reintentar.
  ///
  /// In es, this message translates to:
  /// **'Reintentar'**
  String get reintentar;

  /// No description provided for @cancelar.
  ///
  /// In es, this message translates to:
  /// **'Cancelar'**
  String get cancelar;

  /// No description provided for @cerrar.
  ///
  /// In es, this message translates to:
  /// **'Cerrar'**
  String get cerrar;

  /// No description provided for @agregarServicio.
  ///
  /// In es, this message translates to:
  /// **'Agregar servicio'**
  String get agregarServicio;

  /// No description provided for @registrarElPrimero.
  ///
  /// In es, this message translates to:
  /// **'Registrar el primero'**
  String get registrarElPrimero;

  /// No description provided for @registrarLaPrimera.
  ///
  /// In es, this message translates to:
  /// **'Registrar la primera'**
  String get registrarLaPrimera;

  /// No description provided for @registrarOtra.
  ///
  /// In es, this message translates to:
  /// **'Registrar otra'**
  String get registrarOtra;

  /// No description provided for @verMediciones.
  ///
  /// In es, this message translates to:
  /// **'Ver mediciones'**
  String get verMediciones;

  /// No description provided for @verFoto.
  ///
  /// In es, this message translates to:
  /// **'Ver foto'**
  String get verFoto;

  /// No description provided for @tomarFoto.
  ///
  /// In es, this message translates to:
  /// **'Tomar foto'**
  String get tomarFoto;

  /// No description provided for @elegirGaleria.
  ///
  /// In es, this message translates to:
  /// **'Elegir de la galería'**
  String get elegirGaleria;

  /// No description provided for @quitarFoto.
  ///
  /// In es, this message translates to:
  /// **'Quitar la foto'**
  String get quitarFoto;

  /// No description provided for @fotoLista.
  ///
  /// In es, this message translates to:
  /// **'Foto lista para guardar'**
  String get fotoLista;

  /// No description provided for @guardarIgual.
  ///
  /// In es, this message translates to:
  /// **'Guardar igual'**
  String get guardarIgual;

  /// No description provided for @inactivo.
  ///
  /// In es, this message translates to:
  /// **'Inactivo'**
  String get inactivo;

  /// No description provided for @desactivar.
  ///
  /// In es, this message translates to:
  /// **'Desactivar'**
  String get desactivar;

  /// No description provided for @reactivar.
  ///
  /// In es, this message translates to:
  /// **'Reactivar'**
  String get reactivar;

  /// No description provided for @conContrato.
  ///
  /// In es, this message translates to:
  /// **'Con número de contrato'**
  String get conContrato;

  /// No description provided for @conFoto.
  ///
  /// In es, this message translates to:
  /// **'Con foto del medidor'**
  String get conFoto;

  /// No description provided for @sinConsumoAun.
  ///
  /// In es, this message translates to:
  /// **'Sin consumo aún'**
  String get sinConsumoAun;

  /// No description provided for @reemplazada.
  ///
  /// In es, this message translates to:
  /// **'Reemplazada'**
  String get reemplazada;

  /// No description provided for @cargando.
  ///
  /// In es, this message translates to:
  /// **'Cargando…'**
  String get cargando;

  /// No description provided for @errorCarga.
  ///
  /// In es, this message translates to:
  /// **'No pudimos cargar la información. Intenta de nuevo.'**
  String get errorCarga;

  /// No description provided for @serviciosVacioTitulo.
  ///
  /// In es, this message translates to:
  /// **'Todavía no tienes servicios'**
  String get serviciosVacioTitulo;

  /// No description provided for @serviciosVacioMensaje.
  ///
  /// In es, this message translates to:
  /// **'Registra la luz, el agua o el gas para empezar a medir su consumo.'**
  String get serviciosVacioMensaje;

  /// No description provided for @nombreServicio.
  ///
  /// In es, this message translates to:
  /// **'Nombre del servicio'**
  String get nombreServicio;

  /// No description provided for @nombreAyuda.
  ///
  /// In es, this message translates to:
  /// **'Por ejemplo: Luz, Agua, Gas'**
  String get nombreAyuda;

  /// No description provided for @nombreVacioError.
  ///
  /// In es, this message translates to:
  /// **'Escribe un nombre para el servicio.'**
  String get nombreVacioError;

  /// No description provided for @nombreDuplicadoError.
  ///
  /// In es, this message translates to:
  /// **'Ya tienes un servicio con ese nombre.'**
  String get nombreDuplicadoError;

  /// No description provided for @unidadMedida.
  ///
  /// In es, this message translates to:
  /// **'Unidad de medida'**
  String get unidadMedida;

  /// No description provided for @unidadBloqueada.
  ///
  /// In es, this message translates to:
  /// **'No puedes cambiar la unidad porque este servicio ya tiene mediciones registradas.'**
  String get unidadBloqueada;

  /// No description provided for @contratoOpcional.
  ///
  /// In es, this message translates to:
  /// **'Número de contrato (opcional)'**
  String get contratoOpcional;

  /// No description provided for @contratoAyuda.
  ///
  /// In es, this message translates to:
  /// **'Aparece en tu factura. Se queda en este teléfono.'**
  String get contratoAyuda;

  /// No description provided for @servicioInactivoAviso.
  ///
  /// In es, this message translates to:
  /// **'Ese servicio está desactivado, así que no admite lecturas.'**
  String get servicioInactivoAviso;

  /// No description provided for @lecturasVacioTitulo.
  ///
  /// In es, this message translates to:
  /// **'Todavía no hay lecturas'**
  String get lecturasVacioTitulo;

  /// No description provided for @lecturasVacioMensaje.
  ///
  /// In es, this message translates to:
  /// **'Anota el número que muestra tu medidor para empezar a ver tu consumo.'**
  String get lecturasVacioMensaje;

  /// No description provided for @fechaLectura.
  ///
  /// In es, this message translates to:
  /// **'Fecha de la lectura: {fecha}'**
  String fechaLectura(String fecha);

  /// No description provided for @lecturaMedidor.
  ///
  /// In es, this message translates to:
  /// **'Lectura del medidor'**
  String get lecturaMedidor;

  /// No description provided for @lecturaAyuda.
  ///
  /// In es, this message translates to:
  /// **'El número que muestra el contador'**
  String get lecturaAyuda;

  /// No description provided for @fotoOpcionalTitulo.
  ///
  /// In es, this message translates to:
  /// **'Foto del medidor (opcional)'**
  String get fotoOpcionalTitulo;

  /// No description provided for @fotoRefuerza.
  ///
  /// In es, this message translates to:
  /// **'Una foto refuerza tu evidencia.'**
  String get fotoRefuerza;

  /// No description provided for @lecturaMenorTitulo.
  ///
  /// In es, this message translates to:
  /// **'La lectura es menor que la anterior'**
  String get lecturaMenorTitulo;

  /// No description provided for @lecturaMenorMensaje.
  ///
  /// In es, this message translates to:
  /// **'Anotaste {valor} {unidad} y la lectura anterior fue {anterior} {unidad}. Puede pasar si cambiaron el medidor. ¿La guardamos igual?'**
  String lecturaMenorMensaje(String valor, String anterior, String unidad);

  /// No description provided for @fechaFuturaError.
  ///
  /// In es, this message translates to:
  /// **'No puedes registrar una lectura con una fecha futura.'**
  String get fechaFuturaError;

  /// No description provided for @valorInvalidoError.
  ///
  /// In es, this message translates to:
  /// **'Escribe un número válido para la lectura.'**
  String get valorInvalidoError;

  /// No description provided for @correccionAviso.
  ///
  /// In es, this message translates to:
  /// **'Ya hay una lectura para ese día. Al registrar, la anterior quedará como Reemplazada.'**
  String get correccionAviso;

  /// No description provided for @esteMes.
  ///
  /// In es, this message translates to:
  /// **'Este mes'**
  String get esteMes;

  /// No description provided for @mesAnterior.
  ///
  /// In es, this message translates to:
  /// **'Mes anterior'**
  String get mesAnterior;

  /// No description provided for @mesSiguiente.
  ///
  /// In es, this message translates to:
  /// **'Mes siguiente'**
  String get mesSiguiente;

  /// No description provided for @variacion.
  ///
  /// In es, this message translates to:
  /// **'Variación'**
  String get variacion;

  /// No description provided for @promedioDiario.
  ///
  /// In es, this message translates to:
  /// **'Promedio diario'**
  String get promedioDiario;

  /// No description provided for @diaMayorConsumo.
  ///
  /// In es, this message translates to:
  /// **'Día de mayor consumo'**
  String get diaMayorConsumo;

  /// No description provided for @sinComparacion.
  ///
  /// In es, this message translates to:
  /// **'Sin comparación'**
  String get sinComparacion;

  /// No description provided for @consumoNegativoAviso.
  ///
  /// In es, this message translates to:
  /// **'Hay un consumo negativo. Revisa si el medidor se reinició o si corregiste una lectura.'**
  String get consumoNegativoAviso;

  /// No description provided for @consumoSinLecturasTitulo.
  ///
  /// In es, this message translates to:
  /// **'Sin lecturas todavía'**
  String get consumoSinLecturasTitulo;

  /// No description provided for @consumoSinLecturasMensaje.
  ///
  /// In es, this message translates to:
  /// **'Registra la lectura de tu medidor para empezar a ver tu consumo.'**
  String get consumoSinLecturasMensaje;

  /// No description provided for @consumoUnaLecturaTitulo.
  ///
  /// In es, this message translates to:
  /// **'Hace falta una segunda lectura'**
  String get consumoUnaLecturaTitulo;

  /// No description provided for @consumoUnaLecturaMensaje.
  ///
  /// In es, this message translates to:
  /// **'Con una sola lectura no hay consumo que calcular. Registra otra y verás aquí tu consumo en {unidad}.'**
  String consumoUnaLecturaMensaje(String unidad);

  /// No description provided for @consumoMesSinLecturasTitulo.
  ///
  /// In es, this message translates to:
  /// **'Este mes no tiene lecturas'**
  String get consumoMesSinLecturasTitulo;

  /// No description provided for @consumoMesSinLecturasMensaje.
  ///
  /// In es, this message translates to:
  /// **'Registra una lectura para este período o cambia de mes para ver otro consumo.'**
  String get consumoMesSinLecturasMensaje;

  /// No description provided for @consumoMesSinConsumoTitulo.
  ///
  /// In es, this message translates to:
  /// **'Todavía no hay consumo este mes'**
  String get consumoMesSinConsumoTitulo;

  /// No description provided for @consumoMesSinConsumoMensaje.
  ///
  /// In es, this message translates to:
  /// **'La primera lectura del mes no produce consumo. Registra otra lectura para verlo aquí.'**
  String get consumoMesSinConsumoMensaje;

  /// No description provided for @fotoNoDisponible.
  ///
  /// In es, this message translates to:
  /// **'La foto ya no está disponible.'**
  String get fotoNoDisponible;

  /// No description provided for @facturacion.
  ///
  /// In es, this message translates to:
  /// **'Facturación'**
  String get facturacion;

  /// No description provided for @conceptosFacturacion.
  ///
  /// In es, this message translates to:
  /// **'Conceptos de facturación'**
  String get conceptosFacturacion;

  /// No description provided for @conceptosVacioTitulo.
  ///
  /// In es, this message translates to:
  /// **'Todavía no hay conceptos'**
  String get conceptosVacioTitulo;

  /// No description provided for @conceptosVacioMensaje.
  ///
  /// In es, this message translates to:
  /// **'Agrega los cobros de tu factura para calcularla.'**
  String get conceptosVacioMensaje;

  /// No description provided for @agregarConcepto.
  ///
  /// In es, this message translates to:
  /// **'Agregar concepto'**
  String get agregarConcepto;

  /// No description provided for @nuevoConcepto.
  ///
  /// In es, this message translates to:
  /// **'Nuevo concepto'**
  String get nuevoConcepto;

  /// No description provided for @nombreConcepto.
  ///
  /// In es, this message translates to:
  /// **'Nombre del concepto'**
  String get nombreConcepto;

  /// No description provided for @nombreConceptoAyuda.
  ///
  /// In es, this message translates to:
  /// **'Por ejemplo: Consumo, Alumbrado público, Aseo'**
  String get nombreConceptoAyuda;

  /// No description provided for @nombreConceptoVacioError.
  ///
  /// In es, this message translates to:
  /// **'Escribe un nombre para el concepto.'**
  String get nombreConceptoVacioError;

  /// No description provided for @nombreConceptoDuplicadoError.
  ///
  /// In es, this message translates to:
  /// **'Ya tienes un concepto con ese nombre en este servicio.'**
  String get nombreConceptoDuplicadoError;

  /// No description provided for @baseCalculo.
  ///
  /// In es, this message translates to:
  /// **'Base de cálculo'**
  String get baseCalculo;

  /// No description provided for @baseFijo.
  ///
  /// In es, this message translates to:
  /// **'Monto fijo'**
  String get baseFijo;

  /// No description provided for @baseConsumo.
  ///
  /// In es, this message translates to:
  /// **'Por consumo'**
  String get baseConsumo;

  /// No description provided for @basePorcentaje.
  ///
  /// In es, this message translates to:
  /// **'Porcentaje de otro concepto'**
  String get basePorcentaje;

  /// No description provided for @signo.
  ///
  /// In es, this message translates to:
  /// **'Signo'**
  String get signo;

  /// No description provided for @signoSuma.
  ///
  /// In es, this message translates to:
  /// **'Suma'**
  String get signoSuma;

  /// No description provided for @signoResta.
  ///
  /// In es, this message translates to:
  /// **'Resta'**
  String get signoResta;

  /// No description provided for @valorConcepto.
  ///
  /// In es, this message translates to:
  /// **'Valor'**
  String get valorConcepto;

  /// No description provided for @valorAyudaFijo.
  ///
  /// In es, this message translates to:
  /// **'Pesos por período'**
  String get valorAyudaFijo;

  /// No description provided for @valorAyudaConsumo.
  ///
  /// In es, this message translates to:
  /// **'Pesos por {unidad}'**
  String valorAyudaConsumo(String unidad);

  /// No description provided for @valorAyudaPorcentaje.
  ///
  /// In es, this message translates to:
  /// **'Porcentaje entre 0 y 100'**
  String get valorAyudaPorcentaje;

  /// No description provided for @valorConceptoInvalido.
  ///
  /// In es, this message translates to:
  /// **'Escribe un valor válido.'**
  String get valorConceptoInvalido;

  /// No description provided for @porcentajeRangoError.
  ///
  /// In es, this message translates to:
  /// **'El porcentaje debe estar entre 0 y 100.'**
  String get porcentajeRangoError;

  /// No description provided for @conceptoBase.
  ///
  /// In es, this message translates to:
  /// **'Concepto base'**
  String get conceptoBase;

  /// No description provided for @conceptoBaseRequeridoError.
  ///
  /// In es, this message translates to:
  /// **'Elige el concepto del que se calcula el porcentaje.'**
  String get conceptoBaseRequeridoError;

  /// No description provided for @fechaEfectiva.
  ///
  /// In es, this message translates to:
  /// **'Fecha efectiva'**
  String get fechaEfectiva;

  /// No description provided for @fechaEfectivaCon.
  ///
  /// In es, this message translates to:
  /// **'Fecha efectiva: {fecha}'**
  String fechaEfectivaCon(String fecha);

  /// No description provided for @guardarConcepto.
  ///
  /// In es, this message translates to:
  /// **'Guardar concepto'**
  String get guardarConcepto;

  /// No description provided for @conceptoInactivo.
  ///
  /// In es, this message translates to:
  /// **'Inactivo'**
  String get conceptoInactivo;

  /// No description provided for @sinValorVigente.
  ///
  /// In es, this message translates to:
  /// **'Sin valor vigente'**
  String get sinValorVigente;

  /// No description provided for @valorVigenteDesde.
  ///
  /// In es, this message translates to:
  /// **'Valor vigente desde {fecha}'**
  String valorVigenteDesde(String fecha);

  /// No description provided for @historialValores.
  ///
  /// In es, this message translates to:
  /// **'Historial de valores'**
  String get historialValores;

  /// No description provided for @agregarValor.
  ///
  /// In es, this message translates to:
  /// **'Agregar valor'**
  String get agregarValor;

  /// No description provided for @nuevoValor.
  ///
  /// In es, this message translates to:
  /// **'Nuevo valor'**
  String get nuevoValor;

  /// No description provided for @valorAgregado.
  ///
  /// In es, this message translates to:
  /// **'Valor agregado.'**
  String get valorAgregado;

  /// No description provided for @porcentajeDe.
  ///
  /// In es, this message translates to:
  /// **'{valor} % de {concepto}'**
  String porcentajeDe(String valor, String concepto);

  /// No description provided for @conceptoFijoDescripcion.
  ///
  /// In es, this message translates to:
  /// **'Monto fijo'**
  String get conceptoFijoDescripcion;

  /// No description provided for @conceptoConsumoDescripcion.
  ///
  /// In es, this message translates to:
  /// **'Por consumo'**
  String get conceptoConsumoDescripcion;

  /// No description provided for @conceptoPorcentajeDescripcion.
  ///
  /// In es, this message translates to:
  /// **'Porcentaje'**
  String get conceptoPorcentajeDescripcion;

  /// No description provided for @historialVacio.
  ///
  /// In es, this message translates to:
  /// **'Todavía no hay valores registrados.'**
  String get historialVacio;

  /// No description provided for @agregarValorAyuda.
  ///
  /// In es, this message translates to:
  /// **'El valor anterior se conserva en el historial.'**
  String get agregarValorAyuda;

  /// No description provided for @vigente.
  ///
  /// In es, this message translates to:
  /// **'Vigente'**
  String get vigente;

  /// No description provided for @fechasCorte.
  ///
  /// In es, this message translates to:
  /// **'Fechas de corte'**
  String get fechasCorte;

  /// No description provided for @diaCorte.
  ///
  /// In es, this message translates to:
  /// **'Día de corte'**
  String get diaCorte;

  /// No description provided for @diaCorteAyuda.
  ///
  /// In es, this message translates to:
  /// **'Día del mes en que la empresa corta la factura.'**
  String get diaCorteAyuda;

  /// No description provided for @diaCorteInvalido.
  ///
  /// In es, this message translates to:
  /// **'Escribe un día entre 1 y 31.'**
  String get diaCorteInvalido;

  /// No description provided for @ajustarFestivos.
  ///
  /// In es, this message translates to:
  /// **'Ajustar por festivos colombianos'**
  String get ajustarFestivos;

  /// No description provided for @ajustarFestivosAyuda.
  ///
  /// In es, this message translates to:
  /// **'Si el corte cae en domingo o festivo, se corre al siguiente día hábil.'**
  String get ajustarFestivosAyuda;

  /// No description provided for @proximoCorte.
  ///
  /// In es, this message translates to:
  /// **'Próximo corte: {fecha}'**
  String proximoCorte(String fecha);

  /// No description provided for @proximosCortes.
  ///
  /// In es, this message translates to:
  /// **'Próximos cortes'**
  String get proximosCortes;

  /// No description provided for @corteAjustado.
  ///
  /// In es, this message translates to:
  /// **'Ajustado'**
  String get corteAjustado;

  /// No description provided for @guardarConfiguracion.
  ///
  /// In es, this message translates to:
  /// **'Guardar configuración'**
  String get guardarConfiguracion;

  /// No description provided for @configuracionGuardada.
  ///
  /// In es, this message translates to:
  /// **'Configuración guardada.'**
  String get configuracionGuardada;

  /// No description provided for @errorGuardarConfiguracion.
  ///
  /// In es, this message translates to:
  /// **'No pudimos guardar la configuración.'**
  String get errorGuardarConfiguracion;

  /// No description provided for @calculoFactura.
  ///
  /// In es, this message translates to:
  /// **'Cálculo de la factura'**
  String get calculoFactura;

  /// No description provided for @consumoPeriodo.
  ///
  /// In es, this message translates to:
  /// **'Consumo del período'**
  String get consumoPeriodo;

  /// No description provided for @conceptosAplicados.
  ///
  /// In es, this message translates to:
  /// **'Conceptos aplicados'**
  String get conceptosAplicados;

  /// No description provided for @sinConceptosActivos.
  ///
  /// In es, this message translates to:
  /// **'No hay conceptos activos'**
  String get sinConceptosActivos;

  /// No description provided for @sinConceptosActivosMensaje.
  ///
  /// In es, this message translates to:
  /// **'Agrega conceptos de facturación para calcular la factura.'**
  String get sinConceptosActivosMensaje;

  /// No description provided for @faltanValoresAviso.
  ///
  /// In es, this message translates to:
  /// **'Faltan valores para algunos conceptos. Complétalos antes de cerrar el período.'**
  String get faltanValoresAviso;

  /// No description provided for @periodoSinLecturasTitulo.
  ///
  /// In es, this message translates to:
  /// **'El período no tiene lecturas suficientes'**
  String get periodoSinLecturasTitulo;

  /// No description provided for @periodoSinLecturasMensaje.
  ///
  /// In es, this message translates to:
  /// **'Registra lecturas del período para poder calcular la factura.'**
  String get periodoSinLecturasMensaje;

  /// No description provided for @subtotal.
  ///
  /// In es, this message translates to:
  /// **'Subtotal'**
  String get subtotal;

  /// No description provided for @total.
  ///
  /// In es, this message translates to:
  /// **'Total'**
  String get total;

  /// No description provided for @valorFacturado.
  ///
  /// In es, this message translates to:
  /// **'Valor facturado por la empresa (opcional)'**
  String get valorFacturado;

  /// No description provided for @valorFacturadoAyuda.
  ///
  /// In es, this message translates to:
  /// **'Para comparar con tu cálculo.'**
  String get valorFacturadoAyuda;

  /// No description provided for @diferencia.
  ///
  /// In es, this message translates to:
  /// **'Diferencia'**
  String get diferencia;

  /// No description provided for @cerrarPeriodo.
  ///
  /// In es, this message translates to:
  /// **'Cerrar período'**
  String get cerrarPeriodo;

  /// No description provided for @cerrarPeriodoTitulo.
  ///
  /// In es, this message translates to:
  /// **'¿Cerrar este período?'**
  String get cerrarPeriodoTitulo;

  /// No description provided for @cerrarPeriodoMensaje.
  ///
  /// In es, this message translates to:
  /// **'El total quedará congelado y no se recalculará. No podrás reabrirlo.'**
  String get cerrarPeriodoMensaje;

  /// No description provided for @periodoCerrado.
  ///
  /// In es, this message translates to:
  /// **'Período cerrado'**
  String get periodoCerrado;

  /// No description provided for @periodoCerradoMensaje.
  ///
  /// In es, this message translates to:
  /// **'Este período se congeló el {fecha}. No se recalcula.'**
  String periodoCerradoMensaje(String fecha);

  /// No description provided for @periodoAbierto.
  ///
  /// In es, this message translates to:
  /// **'Período abierto'**
  String get periodoAbierto;

  /// No description provided for @facturaEstimada.
  ///
  /// In es, this message translates to:
  /// **'Factura estimada'**
  String get facturaEstimada;

  /// No description provided for @sinValorFacturado.
  ///
  /// In es, this message translates to:
  /// **'Sin valor facturado'**
  String get sinValorFacturado;

  /// No description provided for @valorFacturadoGuardado.
  ///
  /// In es, this message translates to:
  /// **'Valor facturado guardado.'**
  String get valorFacturadoGuardado;

  /// No description provided for @guardarValorFacturado.
  ///
  /// In es, this message translates to:
  /// **'Guardar valor facturado'**
  String get guardarValorFacturado;

  /// No description provided for @conceptoSinValorAviso.
  ///
  /// In es, this message translates to:
  /// **'El concepto “{nombre}” no tiene valor vigente para la fecha de corte.'**
  String conceptoSinValorAviso(String nombre);

  /// No description provided for @conceptoBaseInvalidoAviso.
  ///
  /// In es, this message translates to:
  /// **'El concepto “{nombre}” tiene un concepto base no disponible.'**
  String conceptoBaseInvalidoAviso(String nombre);

  /// No description provided for @conceptoCicloAviso.
  ///
  /// In es, this message translates to:
  /// **'El concepto “{nombre}” tiene una referencia circular.'**
  String conceptoCicloAviso(String nombre);

  /// No description provided for @conceptoPorcentajeInvalidoAviso.
  ///
  /// In es, this message translates to:
  /// **'El concepto “{nombre}” tiene un porcentaje fuera de rango.'**
  String conceptoPorcentajeInvalidoAviso(String nombre);

  /// No description provided for @cerrarPeriodoExito.
  ///
  /// In es, this message translates to:
  /// **'Período cerrado.'**
  String get cerrarPeriodoExito;

  /// No description provided for @errorCerrarPeriodo.
  ///
  /// In es, this message translates to:
  /// **'No pudimos cerrar el período.'**
  String get errorCerrarPeriodo;

  /// No description provided for @fechaCorteFactura.
  ///
  /// In es, this message translates to:
  /// **'Fecha de corte: {fecha}'**
  String fechaCorteFactura(String fecha);

  /// No description provided for @totalFactura.
  ///
  /// In es, this message translates to:
  /// **'Total de la factura'**
  String get totalFactura;

  /// No description provided for @comparacionFactura.
  ///
  /// In es, this message translates to:
  /// **'Comparación con la factura'**
  String get comparacionFactura;

  /// No description provided for @facturado.
  ///
  /// In es, this message translates to:
  /// **'Facturado'**
  String get facturado;

  /// No description provided for @calculo.
  ///
  /// In es, this message translates to:
  /// **'Cálculo'**
  String get calculo;

  /// No description provided for @compartirProtesta.
  ///
  /// In es, this message translates to:
  /// **'Compartir como protesta'**
  String get compartirProtesta;

  /// No description provided for @vistaPreviaEvidencia.
  ///
  /// In es, this message translates to:
  /// **'Vista previa de la evidencia'**
  String get vistaPreviaEvidencia;

  /// No description provided for @compartir.
  ///
  /// In es, this message translates to:
  /// **'Compartir'**
  String get compartir;

  /// No description provided for @evidenciaServicio.
  ///
  /// In es, this message translates to:
  /// **'Servicio'**
  String get evidenciaServicio;

  /// No description provided for @evidenciaContrato.
  ///
  /// In es, this message translates to:
  /// **'Contrato'**
  String get evidenciaContrato;

  /// No description provided for @evidenciaPeriodo.
  ///
  /// In es, this message translates to:
  /// **'Período'**
  String get evidenciaPeriodo;

  /// No description provided for @evidenciaLecturas.
  ///
  /// In es, this message translates to:
  /// **'Lecturas'**
  String get evidenciaLecturas;

  /// No description provided for @evidenciaConsumo.
  ///
  /// In es, this message translates to:
  /// **'Consumo'**
  String get evidenciaConsumo;

  /// No description provided for @evidenciaFactura.
  ///
  /// In es, this message translates to:
  /// **'Factura estimada'**
  String get evidenciaFactura;

  /// No description provided for @evidenciaComparacion.
  ///
  /// In es, this message translates to:
  /// **'Comparación con el mes anterior'**
  String get evidenciaComparacion;

  /// No description provided for @sinContrato.
  ///
  /// In es, this message translates to:
  /// **'Sin contrato'**
  String get sinContrato;

  /// No description provided for @errorCompartir.
  ///
  /// In es, this message translates to:
  /// **'No pudimos abrir el menú de compartir.'**
  String get errorCompartir;

  /// No description provided for @compartirTextoEncabezado.
  ///
  /// In es, this message translates to:
  /// **'Mi Consumo — Evidencia de {servicio}'**
  String compartirTextoEncabezado(String servicio);

  /// No description provided for @compartirTextoContrato.
  ///
  /// In es, this message translates to:
  /// **'Contrato: {contrato}'**
  String compartirTextoContrato(String contrato);

  /// No description provided for @compartirTextoPeriodo.
  ///
  /// In es, this message translates to:
  /// **'Período: {periodo}'**
  String compartirTextoPeriodo(String periodo);

  /// No description provided for @compartirTextoConsumo.
  ///
  /// In es, this message translates to:
  /// **'Consumo: {valor} {unidad}'**
  String compartirTextoConsumo(String valor, String unidad);

  /// No description provided for @compartirTextoFactura.
  ///
  /// In es, this message translates to:
  /// **'Factura estimada: {valor}'**
  String compartirTextoFactura(String valor);

  /// No description provided for @compartirTextoLector.
  ///
  /// In es, this message translates to:
  /// **'Lecturas:'**
  String get compartirTextoLector;

  /// No description provided for @compartirTextoLectura.
  ///
  /// In es, this message translates to:
  /// **'• {fecha}: {valor} {unidad}'**
  String compartirTextoLectura(String fecha, String valor, String unidad);

  /// No description provided for @compartirTextoComparacion.
  ///
  /// In es, this message translates to:
  /// **'Comparación con el mes anterior: {valor}'**
  String compartirTextoComparacion(String valor);

  /// No description provided for @compartirTextoPie.
  ///
  /// In es, this message translates to:
  /// **'Evidencia registrada en Mi Consumo. Los datos no se subieron a Internet.'**
  String get compartirTextoPie;

  /// No description provided for @compartirAviso.
  ///
  /// In es, this message translates to:
  /// **'Se compartirá solo cuando pulses el botón.'**
  String get compartirAviso;

  /// No description provided for @sinLecturasCompartirTitulo.
  ///
  /// In es, this message translates to:
  /// **'No hay lecturas para compartir'**
  String get sinLecturasCompartirTitulo;

  /// No description provided for @sinLecturasCompartirMensaje.
  ///
  /// In es, this message translates to:
  /// **'Registra lecturas del período para crear la evidencia.'**
  String get sinLecturasCompartirMensaje;

  /// No description provided for @evidenciaSinFactura.
  ///
  /// In es, this message translates to:
  /// **'Sin factura calculada'**
  String get evidenciaSinFactura;

  /// No description provided for @cargarDatosEjemplo.
  ///
  /// In es, this message translates to:
  /// **'Cargar datos de ejemplo'**
  String get cargarDatosEjemplo;

  /// No description provided for @datosEjemploConfirmacionTitulo.
  ///
  /// In es, this message translates to:
  /// **'¿Cargar datos de ejemplo?'**
  String get datosEjemploConfirmacionTitulo;

  /// No description provided for @datosEjemploConfirmacionMensaje.
  ///
  /// In es, this message translates to:
  /// **'Se agregarán Luz, Agua, Gas y Gas pipeta con lecturas de noviembre de 2026. No se borrará nada de lo que ya tengas.'**
  String get datosEjemploConfirmacionMensaje;

  /// No description provided for @cargar.
  ///
  /// In es, this message translates to:
  /// **'Cargar'**
  String get cargar;

  /// No description provided for @datosEjemploGuardados.
  ///
  /// In es, this message translates to:
  /// **'Datos de ejemplo cargados.'**
  String get datosEjemploGuardados;

  /// No description provided for @datosEjemploError.
  ///
  /// In es, this message translates to:
  /// **'No pudimos cargar los datos de ejemplo.'**
  String get datosEjemploError;

  /// No description provided for @masAcciones.
  ///
  /// In es, this message translates to:
  /// **'Más acciones'**
  String get masAcciones;

  /// No description provided for @modulosFacturacion.
  ///
  /// In es, this message translates to:
  /// **'Facturación'**
  String get modulosFacturacion;

  /// No description provided for @consumoUnDia.
  ///
  /// In es, this message translates to:
  /// **'{valor} {unidad}'**
  String consumoUnDia(String valor, String unidad);

  /// No description provided for @consumoVariosDias.
  ///
  /// In es, this message translates to:
  /// **'{dias} días · {valor} {unidad}'**
  String consumoVariosDias(int dias, String valor, String unidad);

  /// No description provided for @chartTooltip.
  ///
  /// In es, this message translates to:
  /// **'{fecha}: {valor} {unidad}'**
  String chartTooltip(String fecha, String valor, String unidad);

  /// No description provided for @consumoEtiqueta.
  ///
  /// In es, this message translates to:
  /// **'Consumo de {fecha}: {valor} {unidad}'**
  String consumoEtiqueta(Object fecha, Object unidad, Object valor);
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['es'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'es':
      return AppLocalizationsEs();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
