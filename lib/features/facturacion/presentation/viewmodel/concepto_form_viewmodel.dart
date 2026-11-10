import 'package:decimal/decimal.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../app/di/providers.dart';
import '../../../../core/error/errores.dart';
import '../../../../core/utils/fechas.dart';
import '../../../../core/utils/numeros.dart';
import '../../domain/concepto.dart';
import '../state/concepto_form_state.dart';

class ConceptoFormViewModel extends Notifier<ConceptoFormState> {
  ConceptoFormViewModel(this.servicioId);

  final int servicioId;

  @override
  ConceptoFormState build() {
    return ConceptoFormState(
      nombre: '',
      base: BaseConcepto.fijo,
      signo: SignoConcepto.suma,
      valorTexto: '',
      fechaEfectiva: soloFecha(DateTime.now()),
    );
  }

  void actualizarNombre(String nombre) {
    state = state.copyWith(nombre: nombre, limpiarErrorNombre: true);
  }

  void actualizarBase(BaseConcepto base) {
    state = state.copyWith(
      base: base,
      limpiarErrorValor: true,
      limpiarConceptoBase: base != BaseConcepto.porcentaje,
    );
  }

  void actualizarSigno(SignoConcepto signo) {
    state = state.copyWith(signo: signo);
  }

  void actualizarValor(String valor) {
    state = state.copyWith(valorTexto: valor, limpiarErrorValor: true);
  }

  void actualizarConceptoBase(int? conceptoBaseId) {
    state = state.copyWith(
      conceptoBaseId: conceptoBaseId,
      limpiarErrorValor: true,
    );
  }

  void actualizarFecha(DateTime fecha) {
    state = state.copyWith(fechaEfectiva: soloFecha(fecha));
  }

  Future<bool> guardar() async {
    final actual = state;
    if (actual.guardando) return false;

    final nombre = actual.nombre.trim();
    if (nombre.isEmpty) {
      state = actual.copyWith(errorNombre: ErrorNombreConcepto.vacio);
      return false;
    }

    final valor = parsearDecimal(actual.valorTexto);
    if (valor == null || valor < Decimal.zero) {
      state = actual.copyWith(errorValor: ErrorValorConcepto.invalido);
      return false;
    }
    if (actual.base == BaseConcepto.porcentaje) {
      if (actual.conceptoBaseId == null) {
        state = actual.copyWith(errorValor: ErrorValorConcepto.baseRequerida);
        return false;
      }
      if (valor > Decimal.fromInt(100)) {
        state = actual.copyWith(errorValor: ErrorValorConcepto.porcentajeRango);
        return false;
      }
    }

    state = actual.copyWith(
      guardando: true,
      limpiarErrorNombre: true,
      limpiarErrorValor: true,
      errorGeneral: false,
    );

    final repositorio = ref.read(facturacionRepositoryProvider);
    try {
      final duplicado = await repositorio.existeNombreConcepto(
        servicioId,
        nombre,
      );
      if (duplicado) {
        state = actual.copyWith(
          guardando: false,
          errorNombre: ErrorNombreConcepto.duplicado,
        );
        return false;
      }

      await repositorio.crearConceptoConValor(
        servicioId: servicioId,
        nombre: nombre,
        base: actual.base,
        signo: actual.signo,
        valor: valor,
        fechaEfectiva: actual.fechaEfectiva,
        conceptoBaseId: actual.base == BaseConcepto.porcentaje
            ? actual.conceptoBaseId
            : null,
      );
      state = actual.copyWith(guardando: false);
      return true;
    } on NombreDuplicadoException {
      state = actual.copyWith(
        guardando: false,
        errorNombre: ErrorNombreConcepto.duplicado,
      );
      return false;
    } on ConceptoBaseInvalidoException {
      state = actual.copyWith(
        guardando: false,
        errorValor: ErrorValorConcepto.baseRequerida,
      );
      return false;
    } on ValorConceptoInvalidoException {
      state = actual.copyWith(
        guardando: false,
        errorValor: ErrorValorConcepto.porcentajeRango,
      );
      return false;
    } catch (_) {
      state = actual.copyWith(guardando: false, errorGeneral: true);
      return false;
    }
  }
}

final conceptoFormViewModelProvider = NotifierProvider.autoDispose
    .family<ConceptoFormViewModel, ConceptoFormState, int>(
      ConceptoFormViewModel.new,
    );
