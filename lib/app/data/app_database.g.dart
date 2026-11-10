// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $ServiciosTable extends Servicios
    with TableInfo<$ServiciosTable, ServicioRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ServiciosTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _nombreMeta = const VerificationMeta('nombre');
  @override
  late final GeneratedColumn<String> nombre = GeneratedColumn<String>(
    'nombre',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 60,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nombreNormalizadoMeta = const VerificationMeta(
    'nombreNormalizado',
  );
  @override
  late final GeneratedColumn<String> nombreNormalizado =
      GeneratedColumn<String>(
        'nombre_normalizado',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
        defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
      );
  static const VerificationMeta _unidadMeta = const VerificationMeta('unidad');
  @override
  late final GeneratedColumn<String> unidad = GeneratedColumn<String>(
    'unidad',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _etiquetaContratoMeta = const VerificationMeta(
    'etiquetaContrato',
  );
  @override
  late final GeneratedColumn<String> etiquetaContrato = GeneratedColumn<String>(
    'etiqueta_contrato',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _activoMeta = const VerificationMeta('activo');
  @override
  late final GeneratedColumn<bool> activo = GeneratedColumn<bool>(
    'activo',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("activo" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _creadoEnMeta = const VerificationMeta(
    'creadoEn',
  );
  @override
  late final GeneratedColumn<DateTime> creadoEn = GeneratedColumn<DateTime>(
    'creado_en',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _actualizadoEnMeta = const VerificationMeta(
    'actualizadoEn',
  );
  @override
  late final GeneratedColumn<DateTime> actualizadoEn =
      GeneratedColumn<DateTime>(
        'actualizado_en',
        aliasedName,
        false,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: true,
      );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    nombre,
    nombreNormalizado,
    unidad,
    etiquetaContrato,
    activo,
    creadoEn,
    actualizadoEn,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'servicios';
  @override
  VerificationContext validateIntegrity(
    Insertable<ServicioRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('nombre')) {
      context.handle(
        _nombreMeta,
        nombre.isAcceptableOrUnknown(data['nombre']!, _nombreMeta),
      );
    } else if (isInserting) {
      context.missing(_nombreMeta);
    }
    if (data.containsKey('nombre_normalizado')) {
      context.handle(
        _nombreNormalizadoMeta,
        nombreNormalizado.isAcceptableOrUnknown(
          data['nombre_normalizado']!,
          _nombreNormalizadoMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_nombreNormalizadoMeta);
    }
    if (data.containsKey('unidad')) {
      context.handle(
        _unidadMeta,
        unidad.isAcceptableOrUnknown(data['unidad']!, _unidadMeta),
      );
    } else if (isInserting) {
      context.missing(_unidadMeta);
    }
    if (data.containsKey('etiqueta_contrato')) {
      context.handle(
        _etiquetaContratoMeta,
        etiquetaContrato.isAcceptableOrUnknown(
          data['etiqueta_contrato']!,
          _etiquetaContratoMeta,
        ),
      );
    }
    if (data.containsKey('activo')) {
      context.handle(
        _activoMeta,
        activo.isAcceptableOrUnknown(data['activo']!, _activoMeta),
      );
    }
    if (data.containsKey('creado_en')) {
      context.handle(
        _creadoEnMeta,
        creadoEn.isAcceptableOrUnknown(data['creado_en']!, _creadoEnMeta),
      );
    } else if (isInserting) {
      context.missing(_creadoEnMeta);
    }
    if (data.containsKey('actualizado_en')) {
      context.handle(
        _actualizadoEnMeta,
        actualizadoEn.isAcceptableOrUnknown(
          data['actualizado_en']!,
          _actualizadoEnMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_actualizadoEnMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ServicioRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ServicioRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      nombre: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nombre'],
      )!,
      nombreNormalizado: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nombre_normalizado'],
      )!,
      unidad: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}unidad'],
      )!,
      etiquetaContrato: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}etiqueta_contrato'],
      ),
      activo: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}activo'],
      )!,
      creadoEn: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}creado_en'],
      )!,
      actualizadoEn: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}actualizado_en'],
      )!,
    );
  }

  @override
  $ServiciosTable createAlias(String alias) {
    return $ServiciosTable(attachedDatabase, alias);
  }
}

class ServicioRow extends DataClass implements Insertable<ServicioRow> {
  final int id;
  final String nombre;
  final String nombreNormalizado;
  final String unidad;
  final String? etiquetaContrato;
  final bool activo;
  final DateTime creadoEn;
  final DateTime actualizadoEn;
  const ServicioRow({
    required this.id,
    required this.nombre,
    required this.nombreNormalizado,
    required this.unidad,
    this.etiquetaContrato,
    required this.activo,
    required this.creadoEn,
    required this.actualizadoEn,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['nombre'] = Variable<String>(nombre);
    map['nombre_normalizado'] = Variable<String>(nombreNormalizado);
    map['unidad'] = Variable<String>(unidad);
    if (!nullToAbsent || etiquetaContrato != null) {
      map['etiqueta_contrato'] = Variable<String>(etiquetaContrato);
    }
    map['activo'] = Variable<bool>(activo);
    map['creado_en'] = Variable<DateTime>(creadoEn);
    map['actualizado_en'] = Variable<DateTime>(actualizadoEn);
    return map;
  }

  ServiciosCompanion toCompanion(bool nullToAbsent) {
    return ServiciosCompanion(
      id: Value(id),
      nombre: Value(nombre),
      nombreNormalizado: Value(nombreNormalizado),
      unidad: Value(unidad),
      etiquetaContrato: etiquetaContrato == null && nullToAbsent
          ? const Value.absent()
          : Value(etiquetaContrato),
      activo: Value(activo),
      creadoEn: Value(creadoEn),
      actualizadoEn: Value(actualizadoEn),
    );
  }

  factory ServicioRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ServicioRow(
      id: serializer.fromJson<int>(json['id']),
      nombre: serializer.fromJson<String>(json['nombre']),
      nombreNormalizado: serializer.fromJson<String>(json['nombreNormalizado']),
      unidad: serializer.fromJson<String>(json['unidad']),
      etiquetaContrato: serializer.fromJson<String?>(json['etiquetaContrato']),
      activo: serializer.fromJson<bool>(json['activo']),
      creadoEn: serializer.fromJson<DateTime>(json['creadoEn']),
      actualizadoEn: serializer.fromJson<DateTime>(json['actualizadoEn']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'nombre': serializer.toJson<String>(nombre),
      'nombreNormalizado': serializer.toJson<String>(nombreNormalizado),
      'unidad': serializer.toJson<String>(unidad),
      'etiquetaContrato': serializer.toJson<String?>(etiquetaContrato),
      'activo': serializer.toJson<bool>(activo),
      'creadoEn': serializer.toJson<DateTime>(creadoEn),
      'actualizadoEn': serializer.toJson<DateTime>(actualizadoEn),
    };
  }

  ServicioRow copyWith({
    int? id,
    String? nombre,
    String? nombreNormalizado,
    String? unidad,
    Value<String?> etiquetaContrato = const Value.absent(),
    bool? activo,
    DateTime? creadoEn,
    DateTime? actualizadoEn,
  }) => ServicioRow(
    id: id ?? this.id,
    nombre: nombre ?? this.nombre,
    nombreNormalizado: nombreNormalizado ?? this.nombreNormalizado,
    unidad: unidad ?? this.unidad,
    etiquetaContrato: etiquetaContrato.present
        ? etiquetaContrato.value
        : this.etiquetaContrato,
    activo: activo ?? this.activo,
    creadoEn: creadoEn ?? this.creadoEn,
    actualizadoEn: actualizadoEn ?? this.actualizadoEn,
  );
  ServicioRow copyWithCompanion(ServiciosCompanion data) {
    return ServicioRow(
      id: data.id.present ? data.id.value : this.id,
      nombre: data.nombre.present ? data.nombre.value : this.nombre,
      nombreNormalizado: data.nombreNormalizado.present
          ? data.nombreNormalizado.value
          : this.nombreNormalizado,
      unidad: data.unidad.present ? data.unidad.value : this.unidad,
      etiquetaContrato: data.etiquetaContrato.present
          ? data.etiquetaContrato.value
          : this.etiquetaContrato,
      activo: data.activo.present ? data.activo.value : this.activo,
      creadoEn: data.creadoEn.present ? data.creadoEn.value : this.creadoEn,
      actualizadoEn: data.actualizadoEn.present
          ? data.actualizadoEn.value
          : this.actualizadoEn,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ServicioRow(')
          ..write('id: $id, ')
          ..write('nombre: $nombre, ')
          ..write('nombreNormalizado: $nombreNormalizado, ')
          ..write('unidad: $unidad, ')
          ..write('etiquetaContrato: $etiquetaContrato, ')
          ..write('activo: $activo, ')
          ..write('creadoEn: $creadoEn, ')
          ..write('actualizadoEn: $actualizadoEn')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    nombre,
    nombreNormalizado,
    unidad,
    etiquetaContrato,
    activo,
    creadoEn,
    actualizadoEn,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ServicioRow &&
          other.id == this.id &&
          other.nombre == this.nombre &&
          other.nombreNormalizado == this.nombreNormalizado &&
          other.unidad == this.unidad &&
          other.etiquetaContrato == this.etiquetaContrato &&
          other.activo == this.activo &&
          other.creadoEn == this.creadoEn &&
          other.actualizadoEn == this.actualizadoEn);
}

class ServiciosCompanion extends UpdateCompanion<ServicioRow> {
  final Value<int> id;
  final Value<String> nombre;
  final Value<String> nombreNormalizado;
  final Value<String> unidad;
  final Value<String?> etiquetaContrato;
  final Value<bool> activo;
  final Value<DateTime> creadoEn;
  final Value<DateTime> actualizadoEn;
  const ServiciosCompanion({
    this.id = const Value.absent(),
    this.nombre = const Value.absent(),
    this.nombreNormalizado = const Value.absent(),
    this.unidad = const Value.absent(),
    this.etiquetaContrato = const Value.absent(),
    this.activo = const Value.absent(),
    this.creadoEn = const Value.absent(),
    this.actualizadoEn = const Value.absent(),
  });
  ServiciosCompanion.insert({
    this.id = const Value.absent(),
    required String nombre,
    required String nombreNormalizado,
    required String unidad,
    this.etiquetaContrato = const Value.absent(),
    this.activo = const Value.absent(),
    required DateTime creadoEn,
    required DateTime actualizadoEn,
  }) : nombre = Value(nombre),
       nombreNormalizado = Value(nombreNormalizado),
       unidad = Value(unidad),
       creadoEn = Value(creadoEn),
       actualizadoEn = Value(actualizadoEn);
  static Insertable<ServicioRow> custom({
    Expression<int>? id,
    Expression<String>? nombre,
    Expression<String>? nombreNormalizado,
    Expression<String>? unidad,
    Expression<String>? etiquetaContrato,
    Expression<bool>? activo,
    Expression<DateTime>? creadoEn,
    Expression<DateTime>? actualizadoEn,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (nombre != null) 'nombre': nombre,
      if (nombreNormalizado != null) 'nombre_normalizado': nombreNormalizado,
      if (unidad != null) 'unidad': unidad,
      if (etiquetaContrato != null) 'etiqueta_contrato': etiquetaContrato,
      if (activo != null) 'activo': activo,
      if (creadoEn != null) 'creado_en': creadoEn,
      if (actualizadoEn != null) 'actualizado_en': actualizadoEn,
    });
  }

  ServiciosCompanion copyWith({
    Value<int>? id,
    Value<String>? nombre,
    Value<String>? nombreNormalizado,
    Value<String>? unidad,
    Value<String?>? etiquetaContrato,
    Value<bool>? activo,
    Value<DateTime>? creadoEn,
    Value<DateTime>? actualizadoEn,
  }) {
    return ServiciosCompanion(
      id: id ?? this.id,
      nombre: nombre ?? this.nombre,
      nombreNormalizado: nombreNormalizado ?? this.nombreNormalizado,
      unidad: unidad ?? this.unidad,
      etiquetaContrato: etiquetaContrato ?? this.etiquetaContrato,
      activo: activo ?? this.activo,
      creadoEn: creadoEn ?? this.creadoEn,
      actualizadoEn: actualizadoEn ?? this.actualizadoEn,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (nombre.present) {
      map['nombre'] = Variable<String>(nombre.value);
    }
    if (nombreNormalizado.present) {
      map['nombre_normalizado'] = Variable<String>(nombreNormalizado.value);
    }
    if (unidad.present) {
      map['unidad'] = Variable<String>(unidad.value);
    }
    if (etiquetaContrato.present) {
      map['etiqueta_contrato'] = Variable<String>(etiquetaContrato.value);
    }
    if (activo.present) {
      map['activo'] = Variable<bool>(activo.value);
    }
    if (creadoEn.present) {
      map['creado_en'] = Variable<DateTime>(creadoEn.value);
    }
    if (actualizadoEn.present) {
      map['actualizado_en'] = Variable<DateTime>(actualizadoEn.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ServiciosCompanion(')
          ..write('id: $id, ')
          ..write('nombre: $nombre, ')
          ..write('nombreNormalizado: $nombreNormalizado, ')
          ..write('unidad: $unidad, ')
          ..write('etiquetaContrato: $etiquetaContrato, ')
          ..write('activo: $activo, ')
          ..write('creadoEn: $creadoEn, ')
          ..write('actualizadoEn: $actualizadoEn')
          ..write(')'))
        .toString();
  }
}

class $LecturasTable extends Lecturas
    with TableInfo<$LecturasTable, LecturaRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LecturasTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _servicioIdMeta = const VerificationMeta(
    'servicioId',
  );
  @override
  late final GeneratedColumn<int> servicioId = GeneratedColumn<int>(
    'servicio_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES servicios (id)',
    ),
  );
  static const VerificationMeta _fechaMeta = const VerificationMeta('fecha');
  @override
  late final GeneratedColumn<DateTime> fecha = GeneratedColumn<DateTime>(
    'fecha',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _valorMeta = const VerificationMeta('valor');
  @override
  late final GeneratedColumn<String> valor = GeneratedColumn<String>(
    'valor',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _rutaFotoMeta = const VerificationMeta(
    'rutaFoto',
  );
  @override
  late final GeneratedColumn<String> rutaFoto = GeneratedColumn<String>(
    'ruta_foto',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _estadoMeta = const VerificationMeta('estado');
  @override
  late final GeneratedColumn<String> estado = GeneratedColumn<String>(
    'estado',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('vigente'),
  );
  static const VerificationMeta _reemplazaAMeta = const VerificationMeta(
    'reemplazaA',
  );
  @override
  late final GeneratedColumn<int> reemplazaA = GeneratedColumn<int>(
    'reemplaza_a',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _creadaEnMeta = const VerificationMeta(
    'creadaEn',
  );
  @override
  late final GeneratedColumn<DateTime> creadaEn = GeneratedColumn<DateTime>(
    'creada_en',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    servicioId,
    fecha,
    valor,
    rutaFoto,
    estado,
    reemplazaA,
    creadaEn,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'lecturas';
  @override
  VerificationContext validateIntegrity(
    Insertable<LecturaRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('servicio_id')) {
      context.handle(
        _servicioIdMeta,
        servicioId.isAcceptableOrUnknown(data['servicio_id']!, _servicioIdMeta),
      );
    } else if (isInserting) {
      context.missing(_servicioIdMeta);
    }
    if (data.containsKey('fecha')) {
      context.handle(
        _fechaMeta,
        fecha.isAcceptableOrUnknown(data['fecha']!, _fechaMeta),
      );
    } else if (isInserting) {
      context.missing(_fechaMeta);
    }
    if (data.containsKey('valor')) {
      context.handle(
        _valorMeta,
        valor.isAcceptableOrUnknown(data['valor']!, _valorMeta),
      );
    } else if (isInserting) {
      context.missing(_valorMeta);
    }
    if (data.containsKey('ruta_foto')) {
      context.handle(
        _rutaFotoMeta,
        rutaFoto.isAcceptableOrUnknown(data['ruta_foto']!, _rutaFotoMeta),
      );
    }
    if (data.containsKey('estado')) {
      context.handle(
        _estadoMeta,
        estado.isAcceptableOrUnknown(data['estado']!, _estadoMeta),
      );
    }
    if (data.containsKey('reemplaza_a')) {
      context.handle(
        _reemplazaAMeta,
        reemplazaA.isAcceptableOrUnknown(data['reemplaza_a']!, _reemplazaAMeta),
      );
    }
    if (data.containsKey('creada_en')) {
      context.handle(
        _creadaEnMeta,
        creadaEn.isAcceptableOrUnknown(data['creada_en']!, _creadaEnMeta),
      );
    } else if (isInserting) {
      context.missing(_creadaEnMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  LecturaRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LecturaRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      servicioId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}servicio_id'],
      )!,
      fecha: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}fecha'],
      )!,
      valor: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}valor'],
      )!,
      rutaFoto: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}ruta_foto'],
      ),
      estado: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}estado'],
      )!,
      reemplazaA: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}reemplaza_a'],
      ),
      creadaEn: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}creada_en'],
      )!,
    );
  }

  @override
  $LecturasTable createAlias(String alias) {
    return $LecturasTable(attachedDatabase, alias);
  }
}

class LecturaRow extends DataClass implements Insertable<LecturaRow> {
  final int id;
  final int servicioId;
  final DateTime fecha;
  final String valor;
  final String? rutaFoto;
  final String estado;
  final int? reemplazaA;
  final DateTime creadaEn;
  const LecturaRow({
    required this.id,
    required this.servicioId,
    required this.fecha,
    required this.valor,
    this.rutaFoto,
    required this.estado,
    this.reemplazaA,
    required this.creadaEn,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['servicio_id'] = Variable<int>(servicioId);
    map['fecha'] = Variable<DateTime>(fecha);
    map['valor'] = Variable<String>(valor);
    if (!nullToAbsent || rutaFoto != null) {
      map['ruta_foto'] = Variable<String>(rutaFoto);
    }
    map['estado'] = Variable<String>(estado);
    if (!nullToAbsent || reemplazaA != null) {
      map['reemplaza_a'] = Variable<int>(reemplazaA);
    }
    map['creada_en'] = Variable<DateTime>(creadaEn);
    return map;
  }

  LecturasCompanion toCompanion(bool nullToAbsent) {
    return LecturasCompanion(
      id: Value(id),
      servicioId: Value(servicioId),
      fecha: Value(fecha),
      valor: Value(valor),
      rutaFoto: rutaFoto == null && nullToAbsent
          ? const Value.absent()
          : Value(rutaFoto),
      estado: Value(estado),
      reemplazaA: reemplazaA == null && nullToAbsent
          ? const Value.absent()
          : Value(reemplazaA),
      creadaEn: Value(creadaEn),
    );
  }

  factory LecturaRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LecturaRow(
      id: serializer.fromJson<int>(json['id']),
      servicioId: serializer.fromJson<int>(json['servicioId']),
      fecha: serializer.fromJson<DateTime>(json['fecha']),
      valor: serializer.fromJson<String>(json['valor']),
      rutaFoto: serializer.fromJson<String?>(json['rutaFoto']),
      estado: serializer.fromJson<String>(json['estado']),
      reemplazaA: serializer.fromJson<int?>(json['reemplazaA']),
      creadaEn: serializer.fromJson<DateTime>(json['creadaEn']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'servicioId': serializer.toJson<int>(servicioId),
      'fecha': serializer.toJson<DateTime>(fecha),
      'valor': serializer.toJson<String>(valor),
      'rutaFoto': serializer.toJson<String?>(rutaFoto),
      'estado': serializer.toJson<String>(estado),
      'reemplazaA': serializer.toJson<int?>(reemplazaA),
      'creadaEn': serializer.toJson<DateTime>(creadaEn),
    };
  }

  LecturaRow copyWith({
    int? id,
    int? servicioId,
    DateTime? fecha,
    String? valor,
    Value<String?> rutaFoto = const Value.absent(),
    String? estado,
    Value<int?> reemplazaA = const Value.absent(),
    DateTime? creadaEn,
  }) => LecturaRow(
    id: id ?? this.id,
    servicioId: servicioId ?? this.servicioId,
    fecha: fecha ?? this.fecha,
    valor: valor ?? this.valor,
    rutaFoto: rutaFoto.present ? rutaFoto.value : this.rutaFoto,
    estado: estado ?? this.estado,
    reemplazaA: reemplazaA.present ? reemplazaA.value : this.reemplazaA,
    creadaEn: creadaEn ?? this.creadaEn,
  );
  LecturaRow copyWithCompanion(LecturasCompanion data) {
    return LecturaRow(
      id: data.id.present ? data.id.value : this.id,
      servicioId: data.servicioId.present
          ? data.servicioId.value
          : this.servicioId,
      fecha: data.fecha.present ? data.fecha.value : this.fecha,
      valor: data.valor.present ? data.valor.value : this.valor,
      rutaFoto: data.rutaFoto.present ? data.rutaFoto.value : this.rutaFoto,
      estado: data.estado.present ? data.estado.value : this.estado,
      reemplazaA: data.reemplazaA.present
          ? data.reemplazaA.value
          : this.reemplazaA,
      creadaEn: data.creadaEn.present ? data.creadaEn.value : this.creadaEn,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LecturaRow(')
          ..write('id: $id, ')
          ..write('servicioId: $servicioId, ')
          ..write('fecha: $fecha, ')
          ..write('valor: $valor, ')
          ..write('rutaFoto: $rutaFoto, ')
          ..write('estado: $estado, ')
          ..write('reemplazaA: $reemplazaA, ')
          ..write('creadaEn: $creadaEn')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    servicioId,
    fecha,
    valor,
    rutaFoto,
    estado,
    reemplazaA,
    creadaEn,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LecturaRow &&
          other.id == this.id &&
          other.servicioId == this.servicioId &&
          other.fecha == this.fecha &&
          other.valor == this.valor &&
          other.rutaFoto == this.rutaFoto &&
          other.estado == this.estado &&
          other.reemplazaA == this.reemplazaA &&
          other.creadaEn == this.creadaEn);
}

class LecturasCompanion extends UpdateCompanion<LecturaRow> {
  final Value<int> id;
  final Value<int> servicioId;
  final Value<DateTime> fecha;
  final Value<String> valor;
  final Value<String?> rutaFoto;
  final Value<String> estado;
  final Value<int?> reemplazaA;
  final Value<DateTime> creadaEn;
  const LecturasCompanion({
    this.id = const Value.absent(),
    this.servicioId = const Value.absent(),
    this.fecha = const Value.absent(),
    this.valor = const Value.absent(),
    this.rutaFoto = const Value.absent(),
    this.estado = const Value.absent(),
    this.reemplazaA = const Value.absent(),
    this.creadaEn = const Value.absent(),
  });
  LecturasCompanion.insert({
    this.id = const Value.absent(),
    required int servicioId,
    required DateTime fecha,
    required String valor,
    this.rutaFoto = const Value.absent(),
    this.estado = const Value.absent(),
    this.reemplazaA = const Value.absent(),
    required DateTime creadaEn,
  }) : servicioId = Value(servicioId),
       fecha = Value(fecha),
       valor = Value(valor),
       creadaEn = Value(creadaEn);
  static Insertable<LecturaRow> custom({
    Expression<int>? id,
    Expression<int>? servicioId,
    Expression<DateTime>? fecha,
    Expression<String>? valor,
    Expression<String>? rutaFoto,
    Expression<String>? estado,
    Expression<int>? reemplazaA,
    Expression<DateTime>? creadaEn,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (servicioId != null) 'servicio_id': servicioId,
      if (fecha != null) 'fecha': fecha,
      if (valor != null) 'valor': valor,
      if (rutaFoto != null) 'ruta_foto': rutaFoto,
      if (estado != null) 'estado': estado,
      if (reemplazaA != null) 'reemplaza_a': reemplazaA,
      if (creadaEn != null) 'creada_en': creadaEn,
    });
  }

  LecturasCompanion copyWith({
    Value<int>? id,
    Value<int>? servicioId,
    Value<DateTime>? fecha,
    Value<String>? valor,
    Value<String?>? rutaFoto,
    Value<String>? estado,
    Value<int?>? reemplazaA,
    Value<DateTime>? creadaEn,
  }) {
    return LecturasCompanion(
      id: id ?? this.id,
      servicioId: servicioId ?? this.servicioId,
      fecha: fecha ?? this.fecha,
      valor: valor ?? this.valor,
      rutaFoto: rutaFoto ?? this.rutaFoto,
      estado: estado ?? this.estado,
      reemplazaA: reemplazaA ?? this.reemplazaA,
      creadaEn: creadaEn ?? this.creadaEn,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (servicioId.present) {
      map['servicio_id'] = Variable<int>(servicioId.value);
    }
    if (fecha.present) {
      map['fecha'] = Variable<DateTime>(fecha.value);
    }
    if (valor.present) {
      map['valor'] = Variable<String>(valor.value);
    }
    if (rutaFoto.present) {
      map['ruta_foto'] = Variable<String>(rutaFoto.value);
    }
    if (estado.present) {
      map['estado'] = Variable<String>(estado.value);
    }
    if (reemplazaA.present) {
      map['reemplaza_a'] = Variable<int>(reemplazaA.value);
    }
    if (creadaEn.present) {
      map['creada_en'] = Variable<DateTime>(creadaEn.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LecturasCompanion(')
          ..write('id: $id, ')
          ..write('servicioId: $servicioId, ')
          ..write('fecha: $fecha, ')
          ..write('valor: $valor, ')
          ..write('rutaFoto: $rutaFoto, ')
          ..write('estado: $estado, ')
          ..write('reemplazaA: $reemplazaA, ')
          ..write('creadaEn: $creadaEn')
          ..write(')'))
        .toString();
  }
}

class $ConceptosTable extends Conceptos
    with TableInfo<$ConceptosTable, ConceptoRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ConceptosTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _servicioIdMeta = const VerificationMeta(
    'servicioId',
  );
  @override
  late final GeneratedColumn<int> servicioId = GeneratedColumn<int>(
    'servicio_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES servicios (id)',
    ),
  );
  static const VerificationMeta _nombreMeta = const VerificationMeta('nombre');
  @override
  late final GeneratedColumn<String> nombre = GeneratedColumn<String>(
    'nombre',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nombreNormalizadoMeta = const VerificationMeta(
    'nombreNormalizado',
  );
  @override
  late final GeneratedColumn<String> nombreNormalizado =
      GeneratedColumn<String>(
        'nombre_normalizado',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _baseMeta = const VerificationMeta('base');
  @override
  late final GeneratedColumn<String> base = GeneratedColumn<String>(
    'base',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _signoMeta = const VerificationMeta('signo');
  @override
  late final GeneratedColumn<String> signo = GeneratedColumn<String>(
    'signo',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _conceptoBaseIdMeta = const VerificationMeta(
    'conceptoBaseId',
  );
  @override
  late final GeneratedColumn<int> conceptoBaseId = GeneratedColumn<int>(
    'concepto_base_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _activoMeta = const VerificationMeta('activo');
  @override
  late final GeneratedColumn<bool> activo = GeneratedColumn<bool>(
    'activo',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("activo" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _ordenMeta = const VerificationMeta('orden');
  @override
  late final GeneratedColumn<int> orden = GeneratedColumn<int>(
    'orden',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _creadoEnMeta = const VerificationMeta(
    'creadoEn',
  );
  @override
  late final GeneratedColumn<DateTime> creadoEn = GeneratedColumn<DateTime>(
    'creado_en',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _actualizadoEnMeta = const VerificationMeta(
    'actualizadoEn',
  );
  @override
  late final GeneratedColumn<DateTime> actualizadoEn =
      GeneratedColumn<DateTime>(
        'actualizado_en',
        aliasedName,
        false,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: true,
      );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    servicioId,
    nombre,
    nombreNormalizado,
    base,
    signo,
    conceptoBaseId,
    activo,
    orden,
    creadoEn,
    actualizadoEn,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'conceptos';
  @override
  VerificationContext validateIntegrity(
    Insertable<ConceptoRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('servicio_id')) {
      context.handle(
        _servicioIdMeta,
        servicioId.isAcceptableOrUnknown(data['servicio_id']!, _servicioIdMeta),
      );
    } else if (isInserting) {
      context.missing(_servicioIdMeta);
    }
    if (data.containsKey('nombre')) {
      context.handle(
        _nombreMeta,
        nombre.isAcceptableOrUnknown(data['nombre']!, _nombreMeta),
      );
    } else if (isInserting) {
      context.missing(_nombreMeta);
    }
    if (data.containsKey('nombre_normalizado')) {
      context.handle(
        _nombreNormalizadoMeta,
        nombreNormalizado.isAcceptableOrUnknown(
          data['nombre_normalizado']!,
          _nombreNormalizadoMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_nombreNormalizadoMeta);
    }
    if (data.containsKey('base')) {
      context.handle(
        _baseMeta,
        base.isAcceptableOrUnknown(data['base']!, _baseMeta),
      );
    } else if (isInserting) {
      context.missing(_baseMeta);
    }
    if (data.containsKey('signo')) {
      context.handle(
        _signoMeta,
        signo.isAcceptableOrUnknown(data['signo']!, _signoMeta),
      );
    } else if (isInserting) {
      context.missing(_signoMeta);
    }
    if (data.containsKey('concepto_base_id')) {
      context.handle(
        _conceptoBaseIdMeta,
        conceptoBaseId.isAcceptableOrUnknown(
          data['concepto_base_id']!,
          _conceptoBaseIdMeta,
        ),
      );
    }
    if (data.containsKey('activo')) {
      context.handle(
        _activoMeta,
        activo.isAcceptableOrUnknown(data['activo']!, _activoMeta),
      );
    }
    if (data.containsKey('orden')) {
      context.handle(
        _ordenMeta,
        orden.isAcceptableOrUnknown(data['orden']!, _ordenMeta),
      );
    }
    if (data.containsKey('creado_en')) {
      context.handle(
        _creadoEnMeta,
        creadoEn.isAcceptableOrUnknown(data['creado_en']!, _creadoEnMeta),
      );
    } else if (isInserting) {
      context.missing(_creadoEnMeta);
    }
    if (data.containsKey('actualizado_en')) {
      context.handle(
        _actualizadoEnMeta,
        actualizadoEn.isAcceptableOrUnknown(
          data['actualizado_en']!,
          _actualizadoEnMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_actualizadoEnMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {servicioId, nombreNormalizado},
  ];
  @override
  ConceptoRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ConceptoRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      servicioId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}servicio_id'],
      )!,
      nombre: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nombre'],
      )!,
      nombreNormalizado: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nombre_normalizado'],
      )!,
      base: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}base'],
      )!,
      signo: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}signo'],
      )!,
      conceptoBaseId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}concepto_base_id'],
      ),
      activo: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}activo'],
      )!,
      orden: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}orden'],
      )!,
      creadoEn: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}creado_en'],
      )!,
      actualizadoEn: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}actualizado_en'],
      )!,
    );
  }

  @override
  $ConceptosTable createAlias(String alias) {
    return $ConceptosTable(attachedDatabase, alias);
  }
}

class ConceptoRow extends DataClass implements Insertable<ConceptoRow> {
  final int id;
  final int servicioId;
  final String nombre;
  final String nombreNormalizado;
  final String base;
  final String signo;
  final int? conceptoBaseId;
  final bool activo;
  final int orden;
  final DateTime creadoEn;
  final DateTime actualizadoEn;
  const ConceptoRow({
    required this.id,
    required this.servicioId,
    required this.nombre,
    required this.nombreNormalizado,
    required this.base,
    required this.signo,
    this.conceptoBaseId,
    required this.activo,
    required this.orden,
    required this.creadoEn,
    required this.actualizadoEn,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['servicio_id'] = Variable<int>(servicioId);
    map['nombre'] = Variable<String>(nombre);
    map['nombre_normalizado'] = Variable<String>(nombreNormalizado);
    map['base'] = Variable<String>(base);
    map['signo'] = Variable<String>(signo);
    if (!nullToAbsent || conceptoBaseId != null) {
      map['concepto_base_id'] = Variable<int>(conceptoBaseId);
    }
    map['activo'] = Variable<bool>(activo);
    map['orden'] = Variable<int>(orden);
    map['creado_en'] = Variable<DateTime>(creadoEn);
    map['actualizado_en'] = Variable<DateTime>(actualizadoEn);
    return map;
  }

  ConceptosCompanion toCompanion(bool nullToAbsent) {
    return ConceptosCompanion(
      id: Value(id),
      servicioId: Value(servicioId),
      nombre: Value(nombre),
      nombreNormalizado: Value(nombreNormalizado),
      base: Value(base),
      signo: Value(signo),
      conceptoBaseId: conceptoBaseId == null && nullToAbsent
          ? const Value.absent()
          : Value(conceptoBaseId),
      activo: Value(activo),
      orden: Value(orden),
      creadoEn: Value(creadoEn),
      actualizadoEn: Value(actualizadoEn),
    );
  }

  factory ConceptoRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ConceptoRow(
      id: serializer.fromJson<int>(json['id']),
      servicioId: serializer.fromJson<int>(json['servicioId']),
      nombre: serializer.fromJson<String>(json['nombre']),
      nombreNormalizado: serializer.fromJson<String>(json['nombreNormalizado']),
      base: serializer.fromJson<String>(json['base']),
      signo: serializer.fromJson<String>(json['signo']),
      conceptoBaseId: serializer.fromJson<int?>(json['conceptoBaseId']),
      activo: serializer.fromJson<bool>(json['activo']),
      orden: serializer.fromJson<int>(json['orden']),
      creadoEn: serializer.fromJson<DateTime>(json['creadoEn']),
      actualizadoEn: serializer.fromJson<DateTime>(json['actualizadoEn']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'servicioId': serializer.toJson<int>(servicioId),
      'nombre': serializer.toJson<String>(nombre),
      'nombreNormalizado': serializer.toJson<String>(nombreNormalizado),
      'base': serializer.toJson<String>(base),
      'signo': serializer.toJson<String>(signo),
      'conceptoBaseId': serializer.toJson<int?>(conceptoBaseId),
      'activo': serializer.toJson<bool>(activo),
      'orden': serializer.toJson<int>(orden),
      'creadoEn': serializer.toJson<DateTime>(creadoEn),
      'actualizadoEn': serializer.toJson<DateTime>(actualizadoEn),
    };
  }

  ConceptoRow copyWith({
    int? id,
    int? servicioId,
    String? nombre,
    String? nombreNormalizado,
    String? base,
    String? signo,
    Value<int?> conceptoBaseId = const Value.absent(),
    bool? activo,
    int? orden,
    DateTime? creadoEn,
    DateTime? actualizadoEn,
  }) => ConceptoRow(
    id: id ?? this.id,
    servicioId: servicioId ?? this.servicioId,
    nombre: nombre ?? this.nombre,
    nombreNormalizado: nombreNormalizado ?? this.nombreNormalizado,
    base: base ?? this.base,
    signo: signo ?? this.signo,
    conceptoBaseId: conceptoBaseId.present
        ? conceptoBaseId.value
        : this.conceptoBaseId,
    activo: activo ?? this.activo,
    orden: orden ?? this.orden,
    creadoEn: creadoEn ?? this.creadoEn,
    actualizadoEn: actualizadoEn ?? this.actualizadoEn,
  );
  ConceptoRow copyWithCompanion(ConceptosCompanion data) {
    return ConceptoRow(
      id: data.id.present ? data.id.value : this.id,
      servicioId: data.servicioId.present
          ? data.servicioId.value
          : this.servicioId,
      nombre: data.nombre.present ? data.nombre.value : this.nombre,
      nombreNormalizado: data.nombreNormalizado.present
          ? data.nombreNormalizado.value
          : this.nombreNormalizado,
      base: data.base.present ? data.base.value : this.base,
      signo: data.signo.present ? data.signo.value : this.signo,
      conceptoBaseId: data.conceptoBaseId.present
          ? data.conceptoBaseId.value
          : this.conceptoBaseId,
      activo: data.activo.present ? data.activo.value : this.activo,
      orden: data.orden.present ? data.orden.value : this.orden,
      creadoEn: data.creadoEn.present ? data.creadoEn.value : this.creadoEn,
      actualizadoEn: data.actualizadoEn.present
          ? data.actualizadoEn.value
          : this.actualizadoEn,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ConceptoRow(')
          ..write('id: $id, ')
          ..write('servicioId: $servicioId, ')
          ..write('nombre: $nombre, ')
          ..write('nombreNormalizado: $nombreNormalizado, ')
          ..write('base: $base, ')
          ..write('signo: $signo, ')
          ..write('conceptoBaseId: $conceptoBaseId, ')
          ..write('activo: $activo, ')
          ..write('orden: $orden, ')
          ..write('creadoEn: $creadoEn, ')
          ..write('actualizadoEn: $actualizadoEn')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    servicioId,
    nombre,
    nombreNormalizado,
    base,
    signo,
    conceptoBaseId,
    activo,
    orden,
    creadoEn,
    actualizadoEn,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ConceptoRow &&
          other.id == this.id &&
          other.servicioId == this.servicioId &&
          other.nombre == this.nombre &&
          other.nombreNormalizado == this.nombreNormalizado &&
          other.base == this.base &&
          other.signo == this.signo &&
          other.conceptoBaseId == this.conceptoBaseId &&
          other.activo == this.activo &&
          other.orden == this.orden &&
          other.creadoEn == this.creadoEn &&
          other.actualizadoEn == this.actualizadoEn);
}

class ConceptosCompanion extends UpdateCompanion<ConceptoRow> {
  final Value<int> id;
  final Value<int> servicioId;
  final Value<String> nombre;
  final Value<String> nombreNormalizado;
  final Value<String> base;
  final Value<String> signo;
  final Value<int?> conceptoBaseId;
  final Value<bool> activo;
  final Value<int> orden;
  final Value<DateTime> creadoEn;
  final Value<DateTime> actualizadoEn;
  const ConceptosCompanion({
    this.id = const Value.absent(),
    this.servicioId = const Value.absent(),
    this.nombre = const Value.absent(),
    this.nombreNormalizado = const Value.absent(),
    this.base = const Value.absent(),
    this.signo = const Value.absent(),
    this.conceptoBaseId = const Value.absent(),
    this.activo = const Value.absent(),
    this.orden = const Value.absent(),
    this.creadoEn = const Value.absent(),
    this.actualizadoEn = const Value.absent(),
  });
  ConceptosCompanion.insert({
    this.id = const Value.absent(),
    required int servicioId,
    required String nombre,
    required String nombreNormalizado,
    required String base,
    required String signo,
    this.conceptoBaseId = const Value.absent(),
    this.activo = const Value.absent(),
    this.orden = const Value.absent(),
    required DateTime creadoEn,
    required DateTime actualizadoEn,
  }) : servicioId = Value(servicioId),
       nombre = Value(nombre),
       nombreNormalizado = Value(nombreNormalizado),
       base = Value(base),
       signo = Value(signo),
       creadoEn = Value(creadoEn),
       actualizadoEn = Value(actualizadoEn);
  static Insertable<ConceptoRow> custom({
    Expression<int>? id,
    Expression<int>? servicioId,
    Expression<String>? nombre,
    Expression<String>? nombreNormalizado,
    Expression<String>? base,
    Expression<String>? signo,
    Expression<int>? conceptoBaseId,
    Expression<bool>? activo,
    Expression<int>? orden,
    Expression<DateTime>? creadoEn,
    Expression<DateTime>? actualizadoEn,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (servicioId != null) 'servicio_id': servicioId,
      if (nombre != null) 'nombre': nombre,
      if (nombreNormalizado != null) 'nombre_normalizado': nombreNormalizado,
      if (base != null) 'base': base,
      if (signo != null) 'signo': signo,
      if (conceptoBaseId != null) 'concepto_base_id': conceptoBaseId,
      if (activo != null) 'activo': activo,
      if (orden != null) 'orden': orden,
      if (creadoEn != null) 'creado_en': creadoEn,
      if (actualizadoEn != null) 'actualizado_en': actualizadoEn,
    });
  }

  ConceptosCompanion copyWith({
    Value<int>? id,
    Value<int>? servicioId,
    Value<String>? nombre,
    Value<String>? nombreNormalizado,
    Value<String>? base,
    Value<String>? signo,
    Value<int?>? conceptoBaseId,
    Value<bool>? activo,
    Value<int>? orden,
    Value<DateTime>? creadoEn,
    Value<DateTime>? actualizadoEn,
  }) {
    return ConceptosCompanion(
      id: id ?? this.id,
      servicioId: servicioId ?? this.servicioId,
      nombre: nombre ?? this.nombre,
      nombreNormalizado: nombreNormalizado ?? this.nombreNormalizado,
      base: base ?? this.base,
      signo: signo ?? this.signo,
      conceptoBaseId: conceptoBaseId ?? this.conceptoBaseId,
      activo: activo ?? this.activo,
      orden: orden ?? this.orden,
      creadoEn: creadoEn ?? this.creadoEn,
      actualizadoEn: actualizadoEn ?? this.actualizadoEn,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (servicioId.present) {
      map['servicio_id'] = Variable<int>(servicioId.value);
    }
    if (nombre.present) {
      map['nombre'] = Variable<String>(nombre.value);
    }
    if (nombreNormalizado.present) {
      map['nombre_normalizado'] = Variable<String>(nombreNormalizado.value);
    }
    if (base.present) {
      map['base'] = Variable<String>(base.value);
    }
    if (signo.present) {
      map['signo'] = Variable<String>(signo.value);
    }
    if (conceptoBaseId.present) {
      map['concepto_base_id'] = Variable<int>(conceptoBaseId.value);
    }
    if (activo.present) {
      map['activo'] = Variable<bool>(activo.value);
    }
    if (orden.present) {
      map['orden'] = Variable<int>(orden.value);
    }
    if (creadoEn.present) {
      map['creado_en'] = Variable<DateTime>(creadoEn.value);
    }
    if (actualizadoEn.present) {
      map['actualizado_en'] = Variable<DateTime>(actualizadoEn.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ConceptosCompanion(')
          ..write('id: $id, ')
          ..write('servicioId: $servicioId, ')
          ..write('nombre: $nombre, ')
          ..write('nombreNormalizado: $nombreNormalizado, ')
          ..write('base: $base, ')
          ..write('signo: $signo, ')
          ..write('conceptoBaseId: $conceptoBaseId, ')
          ..write('activo: $activo, ')
          ..write('orden: $orden, ')
          ..write('creadoEn: $creadoEn, ')
          ..write('actualizadoEn: $actualizadoEn')
          ..write(')'))
        .toString();
  }
}

class $ValoresConceptoTable extends ValoresConcepto
    with TableInfo<$ValoresConceptoTable, ValorConceptoRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ValoresConceptoTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _conceptoIdMeta = const VerificationMeta(
    'conceptoId',
  );
  @override
  late final GeneratedColumn<int> conceptoId = GeneratedColumn<int>(
    'concepto_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES conceptos (id)',
    ),
  );
  static const VerificationMeta _valorMeta = const VerificationMeta('valor');
  @override
  late final GeneratedColumn<String> valor = GeneratedColumn<String>(
    'valor',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _fechaEfectivaMeta = const VerificationMeta(
    'fechaEfectiva',
  );
  @override
  late final GeneratedColumn<DateTime> fechaEfectiva =
      GeneratedColumn<DateTime>(
        'fecha_efectiva',
        aliasedName,
        false,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _creadoEnMeta = const VerificationMeta(
    'creadoEn',
  );
  @override
  late final GeneratedColumn<DateTime> creadoEn = GeneratedColumn<DateTime>(
    'creado_en',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    conceptoId,
    valor,
    fechaEfectiva,
    creadoEn,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'valores_concepto';
  @override
  VerificationContext validateIntegrity(
    Insertable<ValorConceptoRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('concepto_id')) {
      context.handle(
        _conceptoIdMeta,
        conceptoId.isAcceptableOrUnknown(data['concepto_id']!, _conceptoIdMeta),
      );
    } else if (isInserting) {
      context.missing(_conceptoIdMeta);
    }
    if (data.containsKey('valor')) {
      context.handle(
        _valorMeta,
        valor.isAcceptableOrUnknown(data['valor']!, _valorMeta),
      );
    } else if (isInserting) {
      context.missing(_valorMeta);
    }
    if (data.containsKey('fecha_efectiva')) {
      context.handle(
        _fechaEfectivaMeta,
        fechaEfectiva.isAcceptableOrUnknown(
          data['fecha_efectiva']!,
          _fechaEfectivaMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_fechaEfectivaMeta);
    }
    if (data.containsKey('creado_en')) {
      context.handle(
        _creadoEnMeta,
        creadoEn.isAcceptableOrUnknown(data['creado_en']!, _creadoEnMeta),
      );
    } else if (isInserting) {
      context.missing(_creadoEnMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ValorConceptoRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ValorConceptoRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      conceptoId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}concepto_id'],
      )!,
      valor: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}valor'],
      )!,
      fechaEfectiva: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}fecha_efectiva'],
      )!,
      creadoEn: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}creado_en'],
      )!,
    );
  }

  @override
  $ValoresConceptoTable createAlias(String alias) {
    return $ValoresConceptoTable(attachedDatabase, alias);
  }
}

class ValorConceptoRow extends DataClass
    implements Insertable<ValorConceptoRow> {
  final int id;
  final int conceptoId;
  final String valor;
  final DateTime fechaEfectiva;
  final DateTime creadoEn;
  const ValorConceptoRow({
    required this.id,
    required this.conceptoId,
    required this.valor,
    required this.fechaEfectiva,
    required this.creadoEn,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['concepto_id'] = Variable<int>(conceptoId);
    map['valor'] = Variable<String>(valor);
    map['fecha_efectiva'] = Variable<DateTime>(fechaEfectiva);
    map['creado_en'] = Variable<DateTime>(creadoEn);
    return map;
  }

  ValoresConceptoCompanion toCompanion(bool nullToAbsent) {
    return ValoresConceptoCompanion(
      id: Value(id),
      conceptoId: Value(conceptoId),
      valor: Value(valor),
      fechaEfectiva: Value(fechaEfectiva),
      creadoEn: Value(creadoEn),
    );
  }

  factory ValorConceptoRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ValorConceptoRow(
      id: serializer.fromJson<int>(json['id']),
      conceptoId: serializer.fromJson<int>(json['conceptoId']),
      valor: serializer.fromJson<String>(json['valor']),
      fechaEfectiva: serializer.fromJson<DateTime>(json['fechaEfectiva']),
      creadoEn: serializer.fromJson<DateTime>(json['creadoEn']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'conceptoId': serializer.toJson<int>(conceptoId),
      'valor': serializer.toJson<String>(valor),
      'fechaEfectiva': serializer.toJson<DateTime>(fechaEfectiva),
      'creadoEn': serializer.toJson<DateTime>(creadoEn),
    };
  }

  ValorConceptoRow copyWith({
    int? id,
    int? conceptoId,
    String? valor,
    DateTime? fechaEfectiva,
    DateTime? creadoEn,
  }) => ValorConceptoRow(
    id: id ?? this.id,
    conceptoId: conceptoId ?? this.conceptoId,
    valor: valor ?? this.valor,
    fechaEfectiva: fechaEfectiva ?? this.fechaEfectiva,
    creadoEn: creadoEn ?? this.creadoEn,
  );
  ValorConceptoRow copyWithCompanion(ValoresConceptoCompanion data) {
    return ValorConceptoRow(
      id: data.id.present ? data.id.value : this.id,
      conceptoId: data.conceptoId.present
          ? data.conceptoId.value
          : this.conceptoId,
      valor: data.valor.present ? data.valor.value : this.valor,
      fechaEfectiva: data.fechaEfectiva.present
          ? data.fechaEfectiva.value
          : this.fechaEfectiva,
      creadoEn: data.creadoEn.present ? data.creadoEn.value : this.creadoEn,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ValorConceptoRow(')
          ..write('id: $id, ')
          ..write('conceptoId: $conceptoId, ')
          ..write('valor: $valor, ')
          ..write('fechaEfectiva: $fechaEfectiva, ')
          ..write('creadoEn: $creadoEn')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, conceptoId, valor, fechaEfectiva, creadoEn);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ValorConceptoRow &&
          other.id == this.id &&
          other.conceptoId == this.conceptoId &&
          other.valor == this.valor &&
          other.fechaEfectiva == this.fechaEfectiva &&
          other.creadoEn == this.creadoEn);
}

class ValoresConceptoCompanion extends UpdateCompanion<ValorConceptoRow> {
  final Value<int> id;
  final Value<int> conceptoId;
  final Value<String> valor;
  final Value<DateTime> fechaEfectiva;
  final Value<DateTime> creadoEn;
  const ValoresConceptoCompanion({
    this.id = const Value.absent(),
    this.conceptoId = const Value.absent(),
    this.valor = const Value.absent(),
    this.fechaEfectiva = const Value.absent(),
    this.creadoEn = const Value.absent(),
  });
  ValoresConceptoCompanion.insert({
    this.id = const Value.absent(),
    required int conceptoId,
    required String valor,
    required DateTime fechaEfectiva,
    required DateTime creadoEn,
  }) : conceptoId = Value(conceptoId),
       valor = Value(valor),
       fechaEfectiva = Value(fechaEfectiva),
       creadoEn = Value(creadoEn);
  static Insertable<ValorConceptoRow> custom({
    Expression<int>? id,
    Expression<int>? conceptoId,
    Expression<String>? valor,
    Expression<DateTime>? fechaEfectiva,
    Expression<DateTime>? creadoEn,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (conceptoId != null) 'concepto_id': conceptoId,
      if (valor != null) 'valor': valor,
      if (fechaEfectiva != null) 'fecha_efectiva': fechaEfectiva,
      if (creadoEn != null) 'creado_en': creadoEn,
    });
  }

  ValoresConceptoCompanion copyWith({
    Value<int>? id,
    Value<int>? conceptoId,
    Value<String>? valor,
    Value<DateTime>? fechaEfectiva,
    Value<DateTime>? creadoEn,
  }) {
    return ValoresConceptoCompanion(
      id: id ?? this.id,
      conceptoId: conceptoId ?? this.conceptoId,
      valor: valor ?? this.valor,
      fechaEfectiva: fechaEfectiva ?? this.fechaEfectiva,
      creadoEn: creadoEn ?? this.creadoEn,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (conceptoId.present) {
      map['concepto_id'] = Variable<int>(conceptoId.value);
    }
    if (valor.present) {
      map['valor'] = Variable<String>(valor.value);
    }
    if (fechaEfectiva.present) {
      map['fecha_efectiva'] = Variable<DateTime>(fechaEfectiva.value);
    }
    if (creadoEn.present) {
      map['creado_en'] = Variable<DateTime>(creadoEn.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ValoresConceptoCompanion(')
          ..write('id: $id, ')
          ..write('conceptoId: $conceptoId, ')
          ..write('valor: $valor, ')
          ..write('fechaEfectiva: $fechaEfectiva, ')
          ..write('creadoEn: $creadoEn')
          ..write(')'))
        .toString();
  }
}

class $PeriodosFacturaTable extends PeriodosFactura
    with TableInfo<$PeriodosFacturaTable, PeriodoFacturaRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PeriodosFacturaTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _servicioIdMeta = const VerificationMeta(
    'servicioId',
  );
  @override
  late final GeneratedColumn<int> servicioId = GeneratedColumn<int>(
    'servicio_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES servicios (id)',
    ),
  );
  static const VerificationMeta _anioMeta = const VerificationMeta('anio');
  @override
  late final GeneratedColumn<int> anio = GeneratedColumn<int>(
    'anio',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _mesMeta = const VerificationMeta('mes');
  @override
  late final GeneratedColumn<int> mes = GeneratedColumn<int>(
    'mes',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _estadoMeta = const VerificationMeta('estado');
  @override
  late final GeneratedColumn<String> estado = GeneratedColumn<String>(
    'estado',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('abierto'),
  );
  static const VerificationMeta _consumoMeta = const VerificationMeta(
    'consumo',
  );
  @override
  late final GeneratedColumn<String> consumo = GeneratedColumn<String>(
    'consumo',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _subtotalMeta = const VerificationMeta(
    'subtotal',
  );
  @override
  late final GeneratedColumn<String> subtotal = GeneratedColumn<String>(
    'subtotal',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _totalMeta = const VerificationMeta('total');
  @override
  late final GeneratedColumn<String> total = GeneratedColumn<String>(
    'total',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _valorFacturadoMeta = const VerificationMeta(
    'valorFacturado',
  );
  @override
  late final GeneratedColumn<String> valorFacturado = GeneratedColumn<String>(
    'valor_facturado',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _detalleMeta = const VerificationMeta(
    'detalle',
  );
  @override
  late final GeneratedColumn<String> detalle = GeneratedColumn<String>(
    'detalle',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _fechaCorteMeta = const VerificationMeta(
    'fechaCorte',
  );
  @override
  late final GeneratedColumn<DateTime> fechaCorte = GeneratedColumn<DateTime>(
    'fecha_corte',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _congeladoEnMeta = const VerificationMeta(
    'congeladoEn',
  );
  @override
  late final GeneratedColumn<DateTime> congeladoEn = GeneratedColumn<DateTime>(
    'congelado_en',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _creadoEnMeta = const VerificationMeta(
    'creadoEn',
  );
  @override
  late final GeneratedColumn<DateTime> creadoEn = GeneratedColumn<DateTime>(
    'creado_en',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _actualizadoEnMeta = const VerificationMeta(
    'actualizadoEn',
  );
  @override
  late final GeneratedColumn<DateTime> actualizadoEn =
      GeneratedColumn<DateTime>(
        'actualizado_en',
        aliasedName,
        false,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: true,
      );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    servicioId,
    anio,
    mes,
    estado,
    consumo,
    subtotal,
    total,
    valorFacturado,
    detalle,
    fechaCorte,
    congeladoEn,
    creadoEn,
    actualizadoEn,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'periodos_factura';
  @override
  VerificationContext validateIntegrity(
    Insertable<PeriodoFacturaRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('servicio_id')) {
      context.handle(
        _servicioIdMeta,
        servicioId.isAcceptableOrUnknown(data['servicio_id']!, _servicioIdMeta),
      );
    } else if (isInserting) {
      context.missing(_servicioIdMeta);
    }
    if (data.containsKey('anio')) {
      context.handle(
        _anioMeta,
        anio.isAcceptableOrUnknown(data['anio']!, _anioMeta),
      );
    } else if (isInserting) {
      context.missing(_anioMeta);
    }
    if (data.containsKey('mes')) {
      context.handle(
        _mesMeta,
        mes.isAcceptableOrUnknown(data['mes']!, _mesMeta),
      );
    } else if (isInserting) {
      context.missing(_mesMeta);
    }
    if (data.containsKey('estado')) {
      context.handle(
        _estadoMeta,
        estado.isAcceptableOrUnknown(data['estado']!, _estadoMeta),
      );
    }
    if (data.containsKey('consumo')) {
      context.handle(
        _consumoMeta,
        consumo.isAcceptableOrUnknown(data['consumo']!, _consumoMeta),
      );
    }
    if (data.containsKey('subtotal')) {
      context.handle(
        _subtotalMeta,
        subtotal.isAcceptableOrUnknown(data['subtotal']!, _subtotalMeta),
      );
    }
    if (data.containsKey('total')) {
      context.handle(
        _totalMeta,
        total.isAcceptableOrUnknown(data['total']!, _totalMeta),
      );
    }
    if (data.containsKey('valor_facturado')) {
      context.handle(
        _valorFacturadoMeta,
        valorFacturado.isAcceptableOrUnknown(
          data['valor_facturado']!,
          _valorFacturadoMeta,
        ),
      );
    }
    if (data.containsKey('detalle')) {
      context.handle(
        _detalleMeta,
        detalle.isAcceptableOrUnknown(data['detalle']!, _detalleMeta),
      );
    }
    if (data.containsKey('fecha_corte')) {
      context.handle(
        _fechaCorteMeta,
        fechaCorte.isAcceptableOrUnknown(data['fecha_corte']!, _fechaCorteMeta),
      );
    }
    if (data.containsKey('congelado_en')) {
      context.handle(
        _congeladoEnMeta,
        congeladoEn.isAcceptableOrUnknown(
          data['congelado_en']!,
          _congeladoEnMeta,
        ),
      );
    }
    if (data.containsKey('creado_en')) {
      context.handle(
        _creadoEnMeta,
        creadoEn.isAcceptableOrUnknown(data['creado_en']!, _creadoEnMeta),
      );
    } else if (isInserting) {
      context.missing(_creadoEnMeta);
    }
    if (data.containsKey('actualizado_en')) {
      context.handle(
        _actualizadoEnMeta,
        actualizadoEn.isAcceptableOrUnknown(
          data['actualizado_en']!,
          _actualizadoEnMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_actualizadoEnMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {servicioId, anio, mes},
  ];
  @override
  PeriodoFacturaRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PeriodoFacturaRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      servicioId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}servicio_id'],
      )!,
      anio: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}anio'],
      )!,
      mes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}mes'],
      )!,
      estado: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}estado'],
      )!,
      consumo: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}consumo'],
      ),
      subtotal: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}subtotal'],
      ),
      total: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}total'],
      ),
      valorFacturado: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}valor_facturado'],
      ),
      detalle: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}detalle'],
      ),
      fechaCorte: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}fecha_corte'],
      ),
      congeladoEn: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}congelado_en'],
      ),
      creadoEn: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}creado_en'],
      )!,
      actualizadoEn: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}actualizado_en'],
      )!,
    );
  }

  @override
  $PeriodosFacturaTable createAlias(String alias) {
    return $PeriodosFacturaTable(attachedDatabase, alias);
  }
}

class PeriodoFacturaRow extends DataClass
    implements Insertable<PeriodoFacturaRow> {
  final int id;
  final int servicioId;
  final int anio;
  final int mes;
  final String estado;
  final String? consumo;
  final String? subtotal;
  final String? total;
  final String? valorFacturado;
  final String? detalle;
  final DateTime? fechaCorte;
  final DateTime? congeladoEn;
  final DateTime creadoEn;
  final DateTime actualizadoEn;
  const PeriodoFacturaRow({
    required this.id,
    required this.servicioId,
    required this.anio,
    required this.mes,
    required this.estado,
    this.consumo,
    this.subtotal,
    this.total,
    this.valorFacturado,
    this.detalle,
    this.fechaCorte,
    this.congeladoEn,
    required this.creadoEn,
    required this.actualizadoEn,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['servicio_id'] = Variable<int>(servicioId);
    map['anio'] = Variable<int>(anio);
    map['mes'] = Variable<int>(mes);
    map['estado'] = Variable<String>(estado);
    if (!nullToAbsent || consumo != null) {
      map['consumo'] = Variable<String>(consumo);
    }
    if (!nullToAbsent || subtotal != null) {
      map['subtotal'] = Variable<String>(subtotal);
    }
    if (!nullToAbsent || total != null) {
      map['total'] = Variable<String>(total);
    }
    if (!nullToAbsent || valorFacturado != null) {
      map['valor_facturado'] = Variable<String>(valorFacturado);
    }
    if (!nullToAbsent || detalle != null) {
      map['detalle'] = Variable<String>(detalle);
    }
    if (!nullToAbsent || fechaCorte != null) {
      map['fecha_corte'] = Variable<DateTime>(fechaCorte);
    }
    if (!nullToAbsent || congeladoEn != null) {
      map['congelado_en'] = Variable<DateTime>(congeladoEn);
    }
    map['creado_en'] = Variable<DateTime>(creadoEn);
    map['actualizado_en'] = Variable<DateTime>(actualizadoEn);
    return map;
  }

  PeriodosFacturaCompanion toCompanion(bool nullToAbsent) {
    return PeriodosFacturaCompanion(
      id: Value(id),
      servicioId: Value(servicioId),
      anio: Value(anio),
      mes: Value(mes),
      estado: Value(estado),
      consumo: consumo == null && nullToAbsent
          ? const Value.absent()
          : Value(consumo),
      subtotal: subtotal == null && nullToAbsent
          ? const Value.absent()
          : Value(subtotal),
      total: total == null && nullToAbsent
          ? const Value.absent()
          : Value(total),
      valorFacturado: valorFacturado == null && nullToAbsent
          ? const Value.absent()
          : Value(valorFacturado),
      detalle: detalle == null && nullToAbsent
          ? const Value.absent()
          : Value(detalle),
      fechaCorte: fechaCorte == null && nullToAbsent
          ? const Value.absent()
          : Value(fechaCorte),
      congeladoEn: congeladoEn == null && nullToAbsent
          ? const Value.absent()
          : Value(congeladoEn),
      creadoEn: Value(creadoEn),
      actualizadoEn: Value(actualizadoEn),
    );
  }

  factory PeriodoFacturaRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PeriodoFacturaRow(
      id: serializer.fromJson<int>(json['id']),
      servicioId: serializer.fromJson<int>(json['servicioId']),
      anio: serializer.fromJson<int>(json['anio']),
      mes: serializer.fromJson<int>(json['mes']),
      estado: serializer.fromJson<String>(json['estado']),
      consumo: serializer.fromJson<String?>(json['consumo']),
      subtotal: serializer.fromJson<String?>(json['subtotal']),
      total: serializer.fromJson<String?>(json['total']),
      valorFacturado: serializer.fromJson<String?>(json['valorFacturado']),
      detalle: serializer.fromJson<String?>(json['detalle']),
      fechaCorte: serializer.fromJson<DateTime?>(json['fechaCorte']),
      congeladoEn: serializer.fromJson<DateTime?>(json['congeladoEn']),
      creadoEn: serializer.fromJson<DateTime>(json['creadoEn']),
      actualizadoEn: serializer.fromJson<DateTime>(json['actualizadoEn']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'servicioId': serializer.toJson<int>(servicioId),
      'anio': serializer.toJson<int>(anio),
      'mes': serializer.toJson<int>(mes),
      'estado': serializer.toJson<String>(estado),
      'consumo': serializer.toJson<String?>(consumo),
      'subtotal': serializer.toJson<String?>(subtotal),
      'total': serializer.toJson<String?>(total),
      'valorFacturado': serializer.toJson<String?>(valorFacturado),
      'detalle': serializer.toJson<String?>(detalle),
      'fechaCorte': serializer.toJson<DateTime?>(fechaCorte),
      'congeladoEn': serializer.toJson<DateTime?>(congeladoEn),
      'creadoEn': serializer.toJson<DateTime>(creadoEn),
      'actualizadoEn': serializer.toJson<DateTime>(actualizadoEn),
    };
  }

  PeriodoFacturaRow copyWith({
    int? id,
    int? servicioId,
    int? anio,
    int? mes,
    String? estado,
    Value<String?> consumo = const Value.absent(),
    Value<String?> subtotal = const Value.absent(),
    Value<String?> total = const Value.absent(),
    Value<String?> valorFacturado = const Value.absent(),
    Value<String?> detalle = const Value.absent(),
    Value<DateTime?> fechaCorte = const Value.absent(),
    Value<DateTime?> congeladoEn = const Value.absent(),
    DateTime? creadoEn,
    DateTime? actualizadoEn,
  }) => PeriodoFacturaRow(
    id: id ?? this.id,
    servicioId: servicioId ?? this.servicioId,
    anio: anio ?? this.anio,
    mes: mes ?? this.mes,
    estado: estado ?? this.estado,
    consumo: consumo.present ? consumo.value : this.consumo,
    subtotal: subtotal.present ? subtotal.value : this.subtotal,
    total: total.present ? total.value : this.total,
    valorFacturado: valorFacturado.present
        ? valorFacturado.value
        : this.valorFacturado,
    detalle: detalle.present ? detalle.value : this.detalle,
    fechaCorte: fechaCorte.present ? fechaCorte.value : this.fechaCorte,
    congeladoEn: congeladoEn.present ? congeladoEn.value : this.congeladoEn,
    creadoEn: creadoEn ?? this.creadoEn,
    actualizadoEn: actualizadoEn ?? this.actualizadoEn,
  );
  PeriodoFacturaRow copyWithCompanion(PeriodosFacturaCompanion data) {
    return PeriodoFacturaRow(
      id: data.id.present ? data.id.value : this.id,
      servicioId: data.servicioId.present
          ? data.servicioId.value
          : this.servicioId,
      anio: data.anio.present ? data.anio.value : this.anio,
      mes: data.mes.present ? data.mes.value : this.mes,
      estado: data.estado.present ? data.estado.value : this.estado,
      consumo: data.consumo.present ? data.consumo.value : this.consumo,
      subtotal: data.subtotal.present ? data.subtotal.value : this.subtotal,
      total: data.total.present ? data.total.value : this.total,
      valorFacturado: data.valorFacturado.present
          ? data.valorFacturado.value
          : this.valorFacturado,
      detalle: data.detalle.present ? data.detalle.value : this.detalle,
      fechaCorte: data.fechaCorte.present
          ? data.fechaCorte.value
          : this.fechaCorte,
      congeladoEn: data.congeladoEn.present
          ? data.congeladoEn.value
          : this.congeladoEn,
      creadoEn: data.creadoEn.present ? data.creadoEn.value : this.creadoEn,
      actualizadoEn: data.actualizadoEn.present
          ? data.actualizadoEn.value
          : this.actualizadoEn,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PeriodoFacturaRow(')
          ..write('id: $id, ')
          ..write('servicioId: $servicioId, ')
          ..write('anio: $anio, ')
          ..write('mes: $mes, ')
          ..write('estado: $estado, ')
          ..write('consumo: $consumo, ')
          ..write('subtotal: $subtotal, ')
          ..write('total: $total, ')
          ..write('valorFacturado: $valorFacturado, ')
          ..write('detalle: $detalle, ')
          ..write('fechaCorte: $fechaCorte, ')
          ..write('congeladoEn: $congeladoEn, ')
          ..write('creadoEn: $creadoEn, ')
          ..write('actualizadoEn: $actualizadoEn')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    servicioId,
    anio,
    mes,
    estado,
    consumo,
    subtotal,
    total,
    valorFacturado,
    detalle,
    fechaCorte,
    congeladoEn,
    creadoEn,
    actualizadoEn,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PeriodoFacturaRow &&
          other.id == this.id &&
          other.servicioId == this.servicioId &&
          other.anio == this.anio &&
          other.mes == this.mes &&
          other.estado == this.estado &&
          other.consumo == this.consumo &&
          other.subtotal == this.subtotal &&
          other.total == this.total &&
          other.valorFacturado == this.valorFacturado &&
          other.detalle == this.detalle &&
          other.fechaCorte == this.fechaCorte &&
          other.congeladoEn == this.congeladoEn &&
          other.creadoEn == this.creadoEn &&
          other.actualizadoEn == this.actualizadoEn);
}

class PeriodosFacturaCompanion extends UpdateCompanion<PeriodoFacturaRow> {
  final Value<int> id;
  final Value<int> servicioId;
  final Value<int> anio;
  final Value<int> mes;
  final Value<String> estado;
  final Value<String?> consumo;
  final Value<String?> subtotal;
  final Value<String?> total;
  final Value<String?> valorFacturado;
  final Value<String?> detalle;
  final Value<DateTime?> fechaCorte;
  final Value<DateTime?> congeladoEn;
  final Value<DateTime> creadoEn;
  final Value<DateTime> actualizadoEn;
  const PeriodosFacturaCompanion({
    this.id = const Value.absent(),
    this.servicioId = const Value.absent(),
    this.anio = const Value.absent(),
    this.mes = const Value.absent(),
    this.estado = const Value.absent(),
    this.consumo = const Value.absent(),
    this.subtotal = const Value.absent(),
    this.total = const Value.absent(),
    this.valorFacturado = const Value.absent(),
    this.detalle = const Value.absent(),
    this.fechaCorte = const Value.absent(),
    this.congeladoEn = const Value.absent(),
    this.creadoEn = const Value.absent(),
    this.actualizadoEn = const Value.absent(),
  });
  PeriodosFacturaCompanion.insert({
    this.id = const Value.absent(),
    required int servicioId,
    required int anio,
    required int mes,
    this.estado = const Value.absent(),
    this.consumo = const Value.absent(),
    this.subtotal = const Value.absent(),
    this.total = const Value.absent(),
    this.valorFacturado = const Value.absent(),
    this.detalle = const Value.absent(),
    this.fechaCorte = const Value.absent(),
    this.congeladoEn = const Value.absent(),
    required DateTime creadoEn,
    required DateTime actualizadoEn,
  }) : servicioId = Value(servicioId),
       anio = Value(anio),
       mes = Value(mes),
       creadoEn = Value(creadoEn),
       actualizadoEn = Value(actualizadoEn);
  static Insertable<PeriodoFacturaRow> custom({
    Expression<int>? id,
    Expression<int>? servicioId,
    Expression<int>? anio,
    Expression<int>? mes,
    Expression<String>? estado,
    Expression<String>? consumo,
    Expression<String>? subtotal,
    Expression<String>? total,
    Expression<String>? valorFacturado,
    Expression<String>? detalle,
    Expression<DateTime>? fechaCorte,
    Expression<DateTime>? congeladoEn,
    Expression<DateTime>? creadoEn,
    Expression<DateTime>? actualizadoEn,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (servicioId != null) 'servicio_id': servicioId,
      if (anio != null) 'anio': anio,
      if (mes != null) 'mes': mes,
      if (estado != null) 'estado': estado,
      if (consumo != null) 'consumo': consumo,
      if (subtotal != null) 'subtotal': subtotal,
      if (total != null) 'total': total,
      if (valorFacturado != null) 'valor_facturado': valorFacturado,
      if (detalle != null) 'detalle': detalle,
      if (fechaCorte != null) 'fecha_corte': fechaCorte,
      if (congeladoEn != null) 'congelado_en': congeladoEn,
      if (creadoEn != null) 'creado_en': creadoEn,
      if (actualizadoEn != null) 'actualizado_en': actualizadoEn,
    });
  }

  PeriodosFacturaCompanion copyWith({
    Value<int>? id,
    Value<int>? servicioId,
    Value<int>? anio,
    Value<int>? mes,
    Value<String>? estado,
    Value<String?>? consumo,
    Value<String?>? subtotal,
    Value<String?>? total,
    Value<String?>? valorFacturado,
    Value<String?>? detalle,
    Value<DateTime?>? fechaCorte,
    Value<DateTime?>? congeladoEn,
    Value<DateTime>? creadoEn,
    Value<DateTime>? actualizadoEn,
  }) {
    return PeriodosFacturaCompanion(
      id: id ?? this.id,
      servicioId: servicioId ?? this.servicioId,
      anio: anio ?? this.anio,
      mes: mes ?? this.mes,
      estado: estado ?? this.estado,
      consumo: consumo ?? this.consumo,
      subtotal: subtotal ?? this.subtotal,
      total: total ?? this.total,
      valorFacturado: valorFacturado ?? this.valorFacturado,
      detalle: detalle ?? this.detalle,
      fechaCorte: fechaCorte ?? this.fechaCorte,
      congeladoEn: congeladoEn ?? this.congeladoEn,
      creadoEn: creadoEn ?? this.creadoEn,
      actualizadoEn: actualizadoEn ?? this.actualizadoEn,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (servicioId.present) {
      map['servicio_id'] = Variable<int>(servicioId.value);
    }
    if (anio.present) {
      map['anio'] = Variable<int>(anio.value);
    }
    if (mes.present) {
      map['mes'] = Variable<int>(mes.value);
    }
    if (estado.present) {
      map['estado'] = Variable<String>(estado.value);
    }
    if (consumo.present) {
      map['consumo'] = Variable<String>(consumo.value);
    }
    if (subtotal.present) {
      map['subtotal'] = Variable<String>(subtotal.value);
    }
    if (total.present) {
      map['total'] = Variable<String>(total.value);
    }
    if (valorFacturado.present) {
      map['valor_facturado'] = Variable<String>(valorFacturado.value);
    }
    if (detalle.present) {
      map['detalle'] = Variable<String>(detalle.value);
    }
    if (fechaCorte.present) {
      map['fecha_corte'] = Variable<DateTime>(fechaCorte.value);
    }
    if (congeladoEn.present) {
      map['congelado_en'] = Variable<DateTime>(congeladoEn.value);
    }
    if (creadoEn.present) {
      map['creado_en'] = Variable<DateTime>(creadoEn.value);
    }
    if (actualizadoEn.present) {
      map['actualizado_en'] = Variable<DateTime>(actualizadoEn.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PeriodosFacturaCompanion(')
          ..write('id: $id, ')
          ..write('servicioId: $servicioId, ')
          ..write('anio: $anio, ')
          ..write('mes: $mes, ')
          ..write('estado: $estado, ')
          ..write('consumo: $consumo, ')
          ..write('subtotal: $subtotal, ')
          ..write('total: $total, ')
          ..write('valorFacturado: $valorFacturado, ')
          ..write('detalle: $detalle, ')
          ..write('fechaCorte: $fechaCorte, ')
          ..write('congeladoEn: $congeladoEn, ')
          ..write('creadoEn: $creadoEn, ')
          ..write('actualizadoEn: $actualizadoEn')
          ..write(')'))
        .toString();
  }
}

class $ConfiguracionesCorteTable extends ConfiguracionesCorte
    with TableInfo<$ConfiguracionesCorteTable, ConfiguracionCorteRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ConfiguracionesCorteTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _servicioIdMeta = const VerificationMeta(
    'servicioId',
  );
  @override
  late final GeneratedColumn<int> servicioId = GeneratedColumn<int>(
    'servicio_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES servicios (id)',
    ),
  );
  static const VerificationMeta _diaCorteMeta = const VerificationMeta(
    'diaCorte',
  );
  @override
  late final GeneratedColumn<int> diaCorte = GeneratedColumn<int>(
    'dia_corte',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(15),
  );
  static const VerificationMeta _ajustarFestivosMeta = const VerificationMeta(
    'ajustarFestivos',
  );
  @override
  late final GeneratedColumn<bool> ajustarFestivos = GeneratedColumn<bool>(
    'ajustar_festivos',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("ajustar_festivos" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _creadoEnMeta = const VerificationMeta(
    'creadoEn',
  );
  @override
  late final GeneratedColumn<DateTime> creadoEn = GeneratedColumn<DateTime>(
    'creado_en',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _actualizadoEnMeta = const VerificationMeta(
    'actualizadoEn',
  );
  @override
  late final GeneratedColumn<DateTime> actualizadoEn =
      GeneratedColumn<DateTime>(
        'actualizado_en',
        aliasedName,
        false,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: true,
      );
  @override
  List<GeneratedColumn> get $columns => [
    servicioId,
    diaCorte,
    ajustarFestivos,
    creadoEn,
    actualizadoEn,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'configuraciones_corte';
  @override
  VerificationContext validateIntegrity(
    Insertable<ConfiguracionCorteRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('servicio_id')) {
      context.handle(
        _servicioIdMeta,
        servicioId.isAcceptableOrUnknown(data['servicio_id']!, _servicioIdMeta),
      );
    }
    if (data.containsKey('dia_corte')) {
      context.handle(
        _diaCorteMeta,
        diaCorte.isAcceptableOrUnknown(data['dia_corte']!, _diaCorteMeta),
      );
    }
    if (data.containsKey('ajustar_festivos')) {
      context.handle(
        _ajustarFestivosMeta,
        ajustarFestivos.isAcceptableOrUnknown(
          data['ajustar_festivos']!,
          _ajustarFestivosMeta,
        ),
      );
    }
    if (data.containsKey('creado_en')) {
      context.handle(
        _creadoEnMeta,
        creadoEn.isAcceptableOrUnknown(data['creado_en']!, _creadoEnMeta),
      );
    } else if (isInserting) {
      context.missing(_creadoEnMeta);
    }
    if (data.containsKey('actualizado_en')) {
      context.handle(
        _actualizadoEnMeta,
        actualizadoEn.isAcceptableOrUnknown(
          data['actualizado_en']!,
          _actualizadoEnMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_actualizadoEnMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {servicioId};
  @override
  ConfiguracionCorteRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ConfiguracionCorteRow(
      servicioId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}servicio_id'],
      )!,
      diaCorte: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}dia_corte'],
      )!,
      ajustarFestivos: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}ajustar_festivos'],
      )!,
      creadoEn: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}creado_en'],
      )!,
      actualizadoEn: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}actualizado_en'],
      )!,
    );
  }

  @override
  $ConfiguracionesCorteTable createAlias(String alias) {
    return $ConfiguracionesCorteTable(attachedDatabase, alias);
  }
}

class ConfiguracionCorteRow extends DataClass
    implements Insertable<ConfiguracionCorteRow> {
  final int servicioId;
  final int diaCorte;
  final bool ajustarFestivos;
  final DateTime creadoEn;
  final DateTime actualizadoEn;
  const ConfiguracionCorteRow({
    required this.servicioId,
    required this.diaCorte,
    required this.ajustarFestivos,
    required this.creadoEn,
    required this.actualizadoEn,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['servicio_id'] = Variable<int>(servicioId);
    map['dia_corte'] = Variable<int>(diaCorte);
    map['ajustar_festivos'] = Variable<bool>(ajustarFestivos);
    map['creado_en'] = Variable<DateTime>(creadoEn);
    map['actualizado_en'] = Variable<DateTime>(actualizadoEn);
    return map;
  }

  ConfiguracionesCorteCompanion toCompanion(bool nullToAbsent) {
    return ConfiguracionesCorteCompanion(
      servicioId: Value(servicioId),
      diaCorte: Value(diaCorte),
      ajustarFestivos: Value(ajustarFestivos),
      creadoEn: Value(creadoEn),
      actualizadoEn: Value(actualizadoEn),
    );
  }

  factory ConfiguracionCorteRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ConfiguracionCorteRow(
      servicioId: serializer.fromJson<int>(json['servicioId']),
      diaCorte: serializer.fromJson<int>(json['diaCorte']),
      ajustarFestivos: serializer.fromJson<bool>(json['ajustarFestivos']),
      creadoEn: serializer.fromJson<DateTime>(json['creadoEn']),
      actualizadoEn: serializer.fromJson<DateTime>(json['actualizadoEn']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'servicioId': serializer.toJson<int>(servicioId),
      'diaCorte': serializer.toJson<int>(diaCorte),
      'ajustarFestivos': serializer.toJson<bool>(ajustarFestivos),
      'creadoEn': serializer.toJson<DateTime>(creadoEn),
      'actualizadoEn': serializer.toJson<DateTime>(actualizadoEn),
    };
  }

  ConfiguracionCorteRow copyWith({
    int? servicioId,
    int? diaCorte,
    bool? ajustarFestivos,
    DateTime? creadoEn,
    DateTime? actualizadoEn,
  }) => ConfiguracionCorteRow(
    servicioId: servicioId ?? this.servicioId,
    diaCorte: diaCorte ?? this.diaCorte,
    ajustarFestivos: ajustarFestivos ?? this.ajustarFestivos,
    creadoEn: creadoEn ?? this.creadoEn,
    actualizadoEn: actualizadoEn ?? this.actualizadoEn,
  );
  ConfiguracionCorteRow copyWithCompanion(ConfiguracionesCorteCompanion data) {
    return ConfiguracionCorteRow(
      servicioId: data.servicioId.present
          ? data.servicioId.value
          : this.servicioId,
      diaCorte: data.diaCorte.present ? data.diaCorte.value : this.diaCorte,
      ajustarFestivos: data.ajustarFestivos.present
          ? data.ajustarFestivos.value
          : this.ajustarFestivos,
      creadoEn: data.creadoEn.present ? data.creadoEn.value : this.creadoEn,
      actualizadoEn: data.actualizadoEn.present
          ? data.actualizadoEn.value
          : this.actualizadoEn,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ConfiguracionCorteRow(')
          ..write('servicioId: $servicioId, ')
          ..write('diaCorte: $diaCorte, ')
          ..write('ajustarFestivos: $ajustarFestivos, ')
          ..write('creadoEn: $creadoEn, ')
          ..write('actualizadoEn: $actualizadoEn')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    servicioId,
    diaCorte,
    ajustarFestivos,
    creadoEn,
    actualizadoEn,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ConfiguracionCorteRow &&
          other.servicioId == this.servicioId &&
          other.diaCorte == this.diaCorte &&
          other.ajustarFestivos == this.ajustarFestivos &&
          other.creadoEn == this.creadoEn &&
          other.actualizadoEn == this.actualizadoEn);
}

class ConfiguracionesCorteCompanion
    extends UpdateCompanion<ConfiguracionCorteRow> {
  final Value<int> servicioId;
  final Value<int> diaCorte;
  final Value<bool> ajustarFestivos;
  final Value<DateTime> creadoEn;
  final Value<DateTime> actualizadoEn;
  const ConfiguracionesCorteCompanion({
    this.servicioId = const Value.absent(),
    this.diaCorte = const Value.absent(),
    this.ajustarFestivos = const Value.absent(),
    this.creadoEn = const Value.absent(),
    this.actualizadoEn = const Value.absent(),
  });
  ConfiguracionesCorteCompanion.insert({
    this.servicioId = const Value.absent(),
    this.diaCorte = const Value.absent(),
    this.ajustarFestivos = const Value.absent(),
    required DateTime creadoEn,
    required DateTime actualizadoEn,
  }) : creadoEn = Value(creadoEn),
       actualizadoEn = Value(actualizadoEn);
  static Insertable<ConfiguracionCorteRow> custom({
    Expression<int>? servicioId,
    Expression<int>? diaCorte,
    Expression<bool>? ajustarFestivos,
    Expression<DateTime>? creadoEn,
    Expression<DateTime>? actualizadoEn,
  }) {
    return RawValuesInsertable({
      if (servicioId != null) 'servicio_id': servicioId,
      if (diaCorte != null) 'dia_corte': diaCorte,
      if (ajustarFestivos != null) 'ajustar_festivos': ajustarFestivos,
      if (creadoEn != null) 'creado_en': creadoEn,
      if (actualizadoEn != null) 'actualizado_en': actualizadoEn,
    });
  }

  ConfiguracionesCorteCompanion copyWith({
    Value<int>? servicioId,
    Value<int>? diaCorte,
    Value<bool>? ajustarFestivos,
    Value<DateTime>? creadoEn,
    Value<DateTime>? actualizadoEn,
  }) {
    return ConfiguracionesCorteCompanion(
      servicioId: servicioId ?? this.servicioId,
      diaCorte: diaCorte ?? this.diaCorte,
      ajustarFestivos: ajustarFestivos ?? this.ajustarFestivos,
      creadoEn: creadoEn ?? this.creadoEn,
      actualizadoEn: actualizadoEn ?? this.actualizadoEn,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (servicioId.present) {
      map['servicio_id'] = Variable<int>(servicioId.value);
    }
    if (diaCorte.present) {
      map['dia_corte'] = Variable<int>(diaCorte.value);
    }
    if (ajustarFestivos.present) {
      map['ajustar_festivos'] = Variable<bool>(ajustarFestivos.value);
    }
    if (creadoEn.present) {
      map['creado_en'] = Variable<DateTime>(creadoEn.value);
    }
    if (actualizadoEn.present) {
      map['actualizado_en'] = Variable<DateTime>(actualizadoEn.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ConfiguracionesCorteCompanion(')
          ..write('servicioId: $servicioId, ')
          ..write('diaCorte: $diaCorte, ')
          ..write('ajustarFestivos: $ajustarFestivos, ')
          ..write('creadoEn: $creadoEn, ')
          ..write('actualizadoEn: $actualizadoEn')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $ServiciosTable servicios = $ServiciosTable(this);
  late final $LecturasTable lecturas = $LecturasTable(this);
  late final $ConceptosTable conceptos = $ConceptosTable(this);
  late final $ValoresConceptoTable valoresConcepto = $ValoresConceptoTable(
    this,
  );
  late final $PeriodosFacturaTable periodosFactura = $PeriodosFacturaTable(
    this,
  );
  late final $ConfiguracionesCorteTable configuracionesCorte =
      $ConfiguracionesCorteTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    servicios,
    lecturas,
    conceptos,
    valoresConcepto,
    periodosFactura,
    configuracionesCorte,
  ];
}

typedef $$ServiciosTableCreateCompanionBuilder = ServiciosCompanion Function({
  Value<int> id,
  required String nombre,
  required String nombreNormalizado,
  required String unidad,
  Value<String?> etiquetaContrato,
  Value<bool> activo,
  required DateTime creadoEn,
  required DateTime actualizadoEn,
});
typedef $$ServiciosTableUpdateCompanionBuilder = ServiciosCompanion Function({
  Value<int> id,
  Value<String> nombre,
  Value<String> nombreNormalizado,
  Value<String> unidad,
  Value<String?> etiquetaContrato,
  Value<bool> activo,
  Value<DateTime> creadoEn,
  Value<DateTime> actualizadoEn,
});

final class $$ServiciosTableReferences
    extends BaseReferences<_$AppDatabase, $ServiciosTable, ServicioRow> {
  $$ServiciosTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$LecturasTable, List<LecturaRow>>
  _lecturasRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.lecturas,
    aliasName: 'servicios__id__lecturas__servicio_id',
  );

  $$LecturasTableProcessedTableManager get lecturasRefs {
    final manager = $$LecturasTableTableManager(
      $_db,
      $_db.lecturas,
    ).filter((f) => f.servicioId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_lecturasRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$ConceptosTable, List<ConceptoRow>>
  _conceptosRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.conceptos,
    aliasName: 'servicios__id__conceptos__servicio_id',
  );

  $$ConceptosTableProcessedTableManager get conceptosRefs {
    final manager = $$ConceptosTableTableManager(
      $_db,
      $_db.conceptos,
    ).filter((f) => f.servicioId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_conceptosRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$PeriodosFacturaTable, List<PeriodoFacturaRow>>
  _periodosFacturaRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.periodosFactura,
    aliasName: 'servicios__id__periodos_factura__servicio_id',
  );

  $$PeriodosFacturaTableProcessedTableManager get periodosFacturaRefs {
    final manager = $$PeriodosFacturaTableTableManager(
      $_db,
      $_db.periodosFactura,
    ).filter((f) => f.servicioId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _periodosFacturaRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<
    $ConfiguracionesCorteTable,
    List<ConfiguracionCorteRow>
  >
  _configuracionesCorteRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.configuracionesCorte,
        aliasName: 'servicios__id__configuraciones_corte__servicio_id',
      );

  $$ConfiguracionesCorteTableProcessedTableManager
  get configuracionesCorteRefs {
    final manager = $$ConfiguracionesCorteTableTableManager(
      $_db,
      $_db.configuracionesCorte,
    ).filter((f) => f.servicioId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _configuracionesCorteRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$ServiciosTableFilterComposer
    extends Composer<_$AppDatabase, $ServiciosTable> {
  $$ServiciosTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nombre => $composableBuilder(
    column: $table.nombre,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nombreNormalizado => $composableBuilder(
    column: $table.nombreNormalizado,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get unidad => $composableBuilder(
    column: $table.unidad,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get etiquetaContrato => $composableBuilder(
    column: $table.etiquetaContrato,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get activo => $composableBuilder(
    column: $table.activo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get creadoEn => $composableBuilder(
    column: $table.creadoEn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get actualizadoEn => $composableBuilder(
    column: $table.actualizadoEn,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> lecturasRefs(
    Expression<bool> Function($$LecturasTableFilterComposer f) f,
  ) {
    final $$LecturasTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.lecturas,
      getReferencedColumn: (t) => t.servicioId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LecturasTableFilterComposer(
            $db: $db,
            $table: $db.lecturas,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> conceptosRefs(
    Expression<bool> Function($$ConceptosTableFilterComposer f) f,
  ) {
    final $$ConceptosTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.conceptos,
      getReferencedColumn: (t) => t.servicioId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ConceptosTableFilterComposer(
            $db: $db,
            $table: $db.conceptos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> periodosFacturaRefs(
    Expression<bool> Function($$PeriodosFacturaTableFilterComposer f) f,
  ) {
    final $$PeriodosFacturaTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.periodosFactura,
      getReferencedColumn: (t) => t.servicioId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PeriodosFacturaTableFilterComposer(
            $db: $db,
            $table: $db.periodosFactura,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> configuracionesCorteRefs(
    Expression<bool> Function($$ConfiguracionesCorteTableFilterComposer f) f,
  ) {
    final $$ConfiguracionesCorteTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.configuracionesCorte,
      getReferencedColumn: (t) => t.servicioId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ConfiguracionesCorteTableFilterComposer(
            $db: $db,
            $table: $db.configuracionesCorte,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ServiciosTableOrderingComposer
    extends Composer<_$AppDatabase, $ServiciosTable> {
  $$ServiciosTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nombre => $composableBuilder(
    column: $table.nombre,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nombreNormalizado => $composableBuilder(
    column: $table.nombreNormalizado,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get unidad => $composableBuilder(
    column: $table.unidad,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get etiquetaContrato => $composableBuilder(
    column: $table.etiquetaContrato,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get activo => $composableBuilder(
    column: $table.activo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get creadoEn => $composableBuilder(
    column: $table.creadoEn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get actualizadoEn => $composableBuilder(
    column: $table.actualizadoEn,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ServiciosTableAnnotationComposer
    extends Composer<_$AppDatabase, $ServiciosTable> {
  $$ServiciosTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get nombre =>
      $composableBuilder(column: $table.nombre, builder: (column) => column);

  GeneratedColumn<String> get nombreNormalizado => $composableBuilder(
    column: $table.nombreNormalizado,
    builder: (column) => column,
  );

  GeneratedColumn<String> get unidad =>
      $composableBuilder(column: $table.unidad, builder: (column) => column);

  GeneratedColumn<String> get etiquetaContrato => $composableBuilder(
    column: $table.etiquetaContrato,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get activo =>
      $composableBuilder(column: $table.activo, builder: (column) => column);

  GeneratedColumn<DateTime> get creadoEn =>
      $composableBuilder(column: $table.creadoEn, builder: (column) => column);

  GeneratedColumn<DateTime> get actualizadoEn => $composableBuilder(
    column: $table.actualizadoEn,
    builder: (column) => column,
  );

  Expression<T> lecturasRefs<T extends Object>(
    Expression<T> Function($$LecturasTableAnnotationComposer a) f,
  ) {
    final $$LecturasTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.lecturas,
      getReferencedColumn: (t) => t.servicioId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LecturasTableAnnotationComposer(
            $db: $db,
            $table: $db.lecturas,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> conceptosRefs<T extends Object>(
    Expression<T> Function($$ConceptosTableAnnotationComposer a) f,
  ) {
    final $$ConceptosTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.conceptos,
      getReferencedColumn: (t) => t.servicioId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ConceptosTableAnnotationComposer(
            $db: $db,
            $table: $db.conceptos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> periodosFacturaRefs<T extends Object>(
    Expression<T> Function($$PeriodosFacturaTableAnnotationComposer a) f,
  ) {
    final $$PeriodosFacturaTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.periodosFactura,
      getReferencedColumn: (t) => t.servicioId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PeriodosFacturaTableAnnotationComposer(
            $db: $db,
            $table: $db.periodosFactura,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> configuracionesCorteRefs<T extends Object>(
    Expression<T> Function($$ConfiguracionesCorteTableAnnotationComposer a) f,
  ) {
    final $$ConfiguracionesCorteTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.configuracionesCorte,
          getReferencedColumn: (t) => t.servicioId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ConfiguracionesCorteTableAnnotationComposer(
                $db: $db,
                $table: $db.configuracionesCorte,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$ServiciosTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ServiciosTable,
          ServicioRow,
          $$ServiciosTableFilterComposer,
          $$ServiciosTableOrderingComposer,
          $$ServiciosTableAnnotationComposer,
          $$ServiciosTableCreateCompanionBuilder,
          $$ServiciosTableUpdateCompanionBuilder,
          (ServicioRow, $$ServiciosTableReferences),
          ServicioRow,
          PrefetchHooks Function({
            bool lecturasRefs,
            bool conceptosRefs,
            bool periodosFacturaRefs,
            bool configuracionesCorteRefs,
          })
        > {
  $$ServiciosTableTableManager(_$AppDatabase db, $ServiciosTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ServiciosTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ServiciosTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ServiciosTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> nombre = const Value.absent(),
                Value<String> nombreNormalizado = const Value.absent(),
                Value<String> unidad = const Value.absent(),
                Value<String?> etiquetaContrato = const Value.absent(),
                Value<bool> activo = const Value.absent(),
                Value<DateTime> creadoEn = const Value.absent(),
                Value<DateTime> actualizadoEn = const Value.absent(),
              }) => ServiciosCompanion(
                id: id,
                nombre: nombre,
                nombreNormalizado: nombreNormalizado,
                unidad: unidad,
                etiquetaContrato: etiquetaContrato,
                activo: activo,
                creadoEn: creadoEn,
                actualizadoEn: actualizadoEn,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String nombre,
                required String nombreNormalizado,
                required String unidad,
                Value<String?> etiquetaContrato = const Value.absent(),
                Value<bool> activo = const Value.absent(),
                required DateTime creadoEn,
                required DateTime actualizadoEn,
              }) => ServiciosCompanion.insert(
                id: id,
                nombre: nombre,
                nombreNormalizado: nombreNormalizado,
                unidad: unidad,
                etiquetaContrato: etiquetaContrato,
                activo: activo,
                creadoEn: creadoEn,
                actualizadoEn: actualizadoEn,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ServiciosTable, ServicioRow>(table),
                  $$ServiciosTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                lecturasRefs = false,
                conceptosRefs = false,
                periodosFacturaRefs = false,
                configuracionesCorteRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (lecturasRefs) db.lecturas,
                    if (conceptosRefs) db.conceptos,
                    if (periodosFacturaRefs) db.periodosFactura,
                    if (configuracionesCorteRefs) db.configuracionesCorte,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (lecturasRefs)
                        await $_getPrefetchedData<
                          ServicioRow,
                          $ServiciosTable,
                          LecturaRow
                        >(
                          currentTable: table,
                          referencedTable: $$ServiciosTableReferences
                              ._lecturasRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ServiciosTableReferences(
                                db,
                                table,
                                p0,
                              ).lecturasRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.servicioId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (conceptosRefs)
                        await $_getPrefetchedData<
                          ServicioRow,
                          $ServiciosTable,
                          ConceptoRow
                        >(
                          currentTable: table,
                          referencedTable: $$ServiciosTableReferences
                              ._conceptosRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ServiciosTableReferences(
                                db,
                                table,
                                p0,
                              ).conceptosRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.servicioId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (periodosFacturaRefs)
                        await $_getPrefetchedData<
                          ServicioRow,
                          $ServiciosTable,
                          PeriodoFacturaRow
                        >(
                          currentTable: table,
                          referencedTable: $$ServiciosTableReferences
                              ._periodosFacturaRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ServiciosTableReferences(
                                db,
                                table,
                                p0,
                              ).periodosFacturaRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.servicioId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (configuracionesCorteRefs)
                        await $_getPrefetchedData<
                          ServicioRow,
                          $ServiciosTable,
                          ConfiguracionCorteRow
                        >(
                          currentTable: table,
                          referencedTable: $$ServiciosTableReferences
                              ._configuracionesCorteRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ServiciosTableReferences(
                                db,
                                table,
                                p0,
                              ).configuracionesCorteRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.servicioId == item.id,
                              ),
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$ServiciosTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ServiciosTable,
      ServicioRow,
      $$ServiciosTableFilterComposer,
      $$ServiciosTableOrderingComposer,
      $$ServiciosTableAnnotationComposer,
      $$ServiciosTableCreateCompanionBuilder,
      $$ServiciosTableUpdateCompanionBuilder,
      (ServicioRow, $$ServiciosTableReferences),
      ServicioRow,
      PrefetchHooks Function({
        bool lecturasRefs,
        bool conceptosRefs,
        bool periodosFacturaRefs,
        bool configuracionesCorteRefs,
      })
    >;
typedef $$LecturasTableCreateCompanionBuilder = LecturasCompanion Function({
  Value<int> id,
  required int servicioId,
  required DateTime fecha,
  required String valor,
  Value<String?> rutaFoto,
  Value<String> estado,
  Value<int?> reemplazaA,
  required DateTime creadaEn,
});
typedef $$LecturasTableUpdateCompanionBuilder = LecturasCompanion Function({
  Value<int> id,
  Value<int> servicioId,
  Value<DateTime> fecha,
  Value<String> valor,
  Value<String?> rutaFoto,
  Value<String> estado,
  Value<int?> reemplazaA,
  Value<DateTime> creadaEn,
});

final class $$LecturasTableReferences
    extends BaseReferences<_$AppDatabase, $LecturasTable, LecturaRow> {
  $$LecturasTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $ServiciosTable _servicioIdTable(_$AppDatabase db) =>
      db.servicios.createAlias('lecturas__servicio_id__servicios__id');

  $$ServiciosTableProcessedTableManager get servicioId {
    final $_column = $_itemColumn<int>('servicio_id')!;

    final manager = $$ServiciosTableTableManager(
      $_db,
      $_db.servicios,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_servicioIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$LecturasTableFilterComposer
    extends Composer<_$AppDatabase, $LecturasTable> {
  $$LecturasTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get fecha => $composableBuilder(
    column: $table.fecha,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get valor => $composableBuilder(
    column: $table.valor,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get rutaFoto => $composableBuilder(
    column: $table.rutaFoto,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get estado => $composableBuilder(
    column: $table.estado,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get reemplazaA => $composableBuilder(
    column: $table.reemplazaA,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get creadaEn => $composableBuilder(
    column: $table.creadaEn,
    builder: (column) => ColumnFilters(column),
  );

  $$ServiciosTableFilterComposer get servicioId {
    final $$ServiciosTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.servicioId,
      referencedTable: $db.servicios,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ServiciosTableFilterComposer(
            $db: $db,
            $table: $db.servicios,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$LecturasTableOrderingComposer
    extends Composer<_$AppDatabase, $LecturasTable> {
  $$LecturasTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get fecha => $composableBuilder(
    column: $table.fecha,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get valor => $composableBuilder(
    column: $table.valor,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get rutaFoto => $composableBuilder(
    column: $table.rutaFoto,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get estado => $composableBuilder(
    column: $table.estado,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get reemplazaA => $composableBuilder(
    column: $table.reemplazaA,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get creadaEn => $composableBuilder(
    column: $table.creadaEn,
    builder: (column) => ColumnOrderings(column),
  );

  $$ServiciosTableOrderingComposer get servicioId {
    final $$ServiciosTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.servicioId,
      referencedTable: $db.servicios,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ServiciosTableOrderingComposer(
            $db: $db,
            $table: $db.servicios,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$LecturasTableAnnotationComposer
    extends Composer<_$AppDatabase, $LecturasTable> {
  $$LecturasTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get fecha =>
      $composableBuilder(column: $table.fecha, builder: (column) => column);

  GeneratedColumn<String> get valor =>
      $composableBuilder(column: $table.valor, builder: (column) => column);

  GeneratedColumn<String> get rutaFoto =>
      $composableBuilder(column: $table.rutaFoto, builder: (column) => column);

  GeneratedColumn<String> get estado =>
      $composableBuilder(column: $table.estado, builder: (column) => column);

  GeneratedColumn<int> get reemplazaA => $composableBuilder(
    column: $table.reemplazaA,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get creadaEn =>
      $composableBuilder(column: $table.creadaEn, builder: (column) => column);

  $$ServiciosTableAnnotationComposer get servicioId {
    final $$ServiciosTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.servicioId,
      referencedTable: $db.servicios,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ServiciosTableAnnotationComposer(
            $db: $db,
            $table: $db.servicios,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$LecturasTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $LecturasTable,
          LecturaRow,
          $$LecturasTableFilterComposer,
          $$LecturasTableOrderingComposer,
          $$LecturasTableAnnotationComposer,
          $$LecturasTableCreateCompanionBuilder,
          $$LecturasTableUpdateCompanionBuilder,
          (LecturaRow, $$LecturasTableReferences),
          LecturaRow,
          PrefetchHooks Function({bool servicioId})
        > {
  $$LecturasTableTableManager(_$AppDatabase db, $LecturasTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LecturasTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$LecturasTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$LecturasTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> servicioId = const Value.absent(),
                Value<DateTime> fecha = const Value.absent(),
                Value<String> valor = const Value.absent(),
                Value<String?> rutaFoto = const Value.absent(),
                Value<String> estado = const Value.absent(),
                Value<int?> reemplazaA = const Value.absent(),
                Value<DateTime> creadaEn = const Value.absent(),
              }) => LecturasCompanion(
                id: id,
                servicioId: servicioId,
                fecha: fecha,
                valor: valor,
                rutaFoto: rutaFoto,
                estado: estado,
                reemplazaA: reemplazaA,
                creadaEn: creadaEn,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int servicioId,
                required DateTime fecha,
                required String valor,
                Value<String?> rutaFoto = const Value.absent(),
                Value<String> estado = const Value.absent(),
                Value<int?> reemplazaA = const Value.absent(),
                required DateTime creadaEn,
              }) => LecturasCompanion.insert(
                id: id,
                servicioId: servicioId,
                fecha: fecha,
                valor: valor,
                rutaFoto: rutaFoto,
                estado: estado,
                reemplazaA: reemplazaA,
                creadaEn: creadaEn,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$LecturasTable, LecturaRow>(table),
                  $$LecturasTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({servicioId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (servicioId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.servicioId,
                        referencedTable: $$LecturasTableReferences
                            ._servicioIdTable(db),
                        referencedColumn: $$LecturasTableReferences
                            ._servicioIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$LecturasTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $LecturasTable,
      LecturaRow,
      $$LecturasTableFilterComposer,
      $$LecturasTableOrderingComposer,
      $$LecturasTableAnnotationComposer,
      $$LecturasTableCreateCompanionBuilder,
      $$LecturasTableUpdateCompanionBuilder,
      (LecturaRow, $$LecturasTableReferences),
      LecturaRow,
      PrefetchHooks Function({bool servicioId})
    >;
typedef $$ConceptosTableCreateCompanionBuilder = ConceptosCompanion Function({
  Value<int> id,
  required int servicioId,
  required String nombre,
  required String nombreNormalizado,
  required String base,
  required String signo,
  Value<int?> conceptoBaseId,
  Value<bool> activo,
  Value<int> orden,
  required DateTime creadoEn,
  required DateTime actualizadoEn,
});
typedef $$ConceptosTableUpdateCompanionBuilder = ConceptosCompanion Function({
  Value<int> id,
  Value<int> servicioId,
  Value<String> nombre,
  Value<String> nombreNormalizado,
  Value<String> base,
  Value<String> signo,
  Value<int?> conceptoBaseId,
  Value<bool> activo,
  Value<int> orden,
  Value<DateTime> creadoEn,
  Value<DateTime> actualizadoEn,
});

final class $$ConceptosTableReferences
    extends BaseReferences<_$AppDatabase, $ConceptosTable, ConceptoRow> {
  $$ConceptosTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $ServiciosTable _servicioIdTable(_$AppDatabase db) =>
      db.servicios.createAlias('conceptos__servicio_id__servicios__id');

  $$ServiciosTableProcessedTableManager get servicioId {
    final $_column = $_itemColumn<int>('servicio_id')!;

    final manager = $$ServiciosTableTableManager(
      $_db,
      $_db.servicios,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_servicioIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$ValoresConceptoTable, List<ValorConceptoRow>>
  _valoresConceptoRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.valoresConcepto,
    aliasName: 'conceptos__id__valores_concepto__concepto_id',
  );

  $$ValoresConceptoTableProcessedTableManager get valoresConceptoRefs {
    final manager = $$ValoresConceptoTableTableManager(
      $_db,
      $_db.valoresConcepto,
    ).filter((f) => f.conceptoId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _valoresConceptoRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$ConceptosTableFilterComposer
    extends Composer<_$AppDatabase, $ConceptosTable> {
  $$ConceptosTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nombre => $composableBuilder(
    column: $table.nombre,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nombreNormalizado => $composableBuilder(
    column: $table.nombreNormalizado,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get base => $composableBuilder(
    column: $table.base,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get signo => $composableBuilder(
    column: $table.signo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get conceptoBaseId => $composableBuilder(
    column: $table.conceptoBaseId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get activo => $composableBuilder(
    column: $table.activo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get orden => $composableBuilder(
    column: $table.orden,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get creadoEn => $composableBuilder(
    column: $table.creadoEn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get actualizadoEn => $composableBuilder(
    column: $table.actualizadoEn,
    builder: (column) => ColumnFilters(column),
  );

  $$ServiciosTableFilterComposer get servicioId {
    final $$ServiciosTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.servicioId,
      referencedTable: $db.servicios,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ServiciosTableFilterComposer(
            $db: $db,
            $table: $db.servicios,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> valoresConceptoRefs(
    Expression<bool> Function($$ValoresConceptoTableFilterComposer f) f,
  ) {
    final $$ValoresConceptoTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.valoresConcepto,
      getReferencedColumn: (t) => t.conceptoId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ValoresConceptoTableFilterComposer(
            $db: $db,
            $table: $db.valoresConcepto,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ConceptosTableOrderingComposer
    extends Composer<_$AppDatabase, $ConceptosTable> {
  $$ConceptosTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nombre => $composableBuilder(
    column: $table.nombre,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nombreNormalizado => $composableBuilder(
    column: $table.nombreNormalizado,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get base => $composableBuilder(
    column: $table.base,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get signo => $composableBuilder(
    column: $table.signo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get conceptoBaseId => $composableBuilder(
    column: $table.conceptoBaseId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get activo => $composableBuilder(
    column: $table.activo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get orden => $composableBuilder(
    column: $table.orden,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get creadoEn => $composableBuilder(
    column: $table.creadoEn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get actualizadoEn => $composableBuilder(
    column: $table.actualizadoEn,
    builder: (column) => ColumnOrderings(column),
  );

  $$ServiciosTableOrderingComposer get servicioId {
    final $$ServiciosTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.servicioId,
      referencedTable: $db.servicios,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ServiciosTableOrderingComposer(
            $db: $db,
            $table: $db.servicios,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ConceptosTableAnnotationComposer
    extends Composer<_$AppDatabase, $ConceptosTable> {
  $$ConceptosTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get nombre =>
      $composableBuilder(column: $table.nombre, builder: (column) => column);

  GeneratedColumn<String> get nombreNormalizado => $composableBuilder(
    column: $table.nombreNormalizado,
    builder: (column) => column,
  );

  GeneratedColumn<String> get base =>
      $composableBuilder(column: $table.base, builder: (column) => column);

  GeneratedColumn<String> get signo =>
      $composableBuilder(column: $table.signo, builder: (column) => column);

  GeneratedColumn<int> get conceptoBaseId => $composableBuilder(
    column: $table.conceptoBaseId,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get activo =>
      $composableBuilder(column: $table.activo, builder: (column) => column);

  GeneratedColumn<int> get orden =>
      $composableBuilder(column: $table.orden, builder: (column) => column);

  GeneratedColumn<DateTime> get creadoEn =>
      $composableBuilder(column: $table.creadoEn, builder: (column) => column);

  GeneratedColumn<DateTime> get actualizadoEn => $composableBuilder(
    column: $table.actualizadoEn,
    builder: (column) => column,
  );

  $$ServiciosTableAnnotationComposer get servicioId {
    final $$ServiciosTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.servicioId,
      referencedTable: $db.servicios,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ServiciosTableAnnotationComposer(
            $db: $db,
            $table: $db.servicios,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> valoresConceptoRefs<T extends Object>(
    Expression<T> Function($$ValoresConceptoTableAnnotationComposer a) f,
  ) {
    final $$ValoresConceptoTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.valoresConcepto,
      getReferencedColumn: (t) => t.conceptoId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ValoresConceptoTableAnnotationComposer(
            $db: $db,
            $table: $db.valoresConcepto,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ConceptosTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ConceptosTable,
          ConceptoRow,
          $$ConceptosTableFilterComposer,
          $$ConceptosTableOrderingComposer,
          $$ConceptosTableAnnotationComposer,
          $$ConceptosTableCreateCompanionBuilder,
          $$ConceptosTableUpdateCompanionBuilder,
          (ConceptoRow, $$ConceptosTableReferences),
          ConceptoRow,
          PrefetchHooks Function({bool servicioId, bool valoresConceptoRefs})
        > {
  $$ConceptosTableTableManager(_$AppDatabase db, $ConceptosTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ConceptosTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ConceptosTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ConceptosTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> servicioId = const Value.absent(),
                Value<String> nombre = const Value.absent(),
                Value<String> nombreNormalizado = const Value.absent(),
                Value<String> base = const Value.absent(),
                Value<String> signo = const Value.absent(),
                Value<int?> conceptoBaseId = const Value.absent(),
                Value<bool> activo = const Value.absent(),
                Value<int> orden = const Value.absent(),
                Value<DateTime> creadoEn = const Value.absent(),
                Value<DateTime> actualizadoEn = const Value.absent(),
              }) => ConceptosCompanion(
                id: id,
                servicioId: servicioId,
                nombre: nombre,
                nombreNormalizado: nombreNormalizado,
                base: base,
                signo: signo,
                conceptoBaseId: conceptoBaseId,
                activo: activo,
                orden: orden,
                creadoEn: creadoEn,
                actualizadoEn: actualizadoEn,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int servicioId,
                required String nombre,
                required String nombreNormalizado,
                required String base,
                required String signo,
                Value<int?> conceptoBaseId = const Value.absent(),
                Value<bool> activo = const Value.absent(),
                Value<int> orden = const Value.absent(),
                required DateTime creadoEn,
                required DateTime actualizadoEn,
              }) => ConceptosCompanion.insert(
                id: id,
                servicioId: servicioId,
                nombre: nombre,
                nombreNormalizado: nombreNormalizado,
                base: base,
                signo: signo,
                conceptoBaseId: conceptoBaseId,
                activo: activo,
                orden: orden,
                creadoEn: creadoEn,
                actualizadoEn: actualizadoEn,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ConceptosTable, ConceptoRow>(table),
                  $$ConceptosTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({servicioId = false, valoresConceptoRefs = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (valoresConceptoRefs) db.valoresConcepto,
                  ],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (servicioId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.servicioId,
                            referencedTable: $$ConceptosTableReferences
                                ._servicioIdTable(db),
                            referencedColumn: $$ConceptosTableReferences
                                ._servicioIdTable(db)
                                .id,
                          ) as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (valoresConceptoRefs)
                        await $_getPrefetchedData<
                          ConceptoRow,
                          $ConceptosTable,
                          ValorConceptoRow
                        >(
                          currentTable: table,
                          referencedTable: $$ConceptosTableReferences
                              ._valoresConceptoRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ConceptosTableReferences(
                                db,
                                table,
                                p0,
                              ).valoresConceptoRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.conceptoId == item.id,
                              ),
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$ConceptosTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ConceptosTable,
      ConceptoRow,
      $$ConceptosTableFilterComposer,
      $$ConceptosTableOrderingComposer,
      $$ConceptosTableAnnotationComposer,
      $$ConceptosTableCreateCompanionBuilder,
      $$ConceptosTableUpdateCompanionBuilder,
      (ConceptoRow, $$ConceptosTableReferences),
      ConceptoRow,
      PrefetchHooks Function({bool servicioId, bool valoresConceptoRefs})
    >;
typedef $$ValoresConceptoTableCreateCompanionBuilder =
    ValoresConceptoCompanion Function({
      Value<int> id,
      required int conceptoId,
      required String valor,
      required DateTime fechaEfectiva,
      required DateTime creadoEn,
    });
typedef $$ValoresConceptoTableUpdateCompanionBuilder =
    ValoresConceptoCompanion Function({
      Value<int> id,
      Value<int> conceptoId,
      Value<String> valor,
      Value<DateTime> fechaEfectiva,
      Value<DateTime> creadoEn,
    });

final class $$ValoresConceptoTableReferences
    extends
        BaseReferences<_$AppDatabase, $ValoresConceptoTable, ValorConceptoRow> {
  $$ValoresConceptoTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $ConceptosTable _conceptoIdTable(_$AppDatabase db) =>
      db.conceptos.createAlias('valores_concepto__concepto_id__conceptos__id');

  $$ConceptosTableProcessedTableManager get conceptoId {
    final $_column = $_itemColumn<int>('concepto_id')!;

    final manager = $$ConceptosTableTableManager(
      $_db,
      $_db.conceptos,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_conceptoIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$ValoresConceptoTableFilterComposer
    extends Composer<_$AppDatabase, $ValoresConceptoTable> {
  $$ValoresConceptoTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get valor => $composableBuilder(
    column: $table.valor,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get fechaEfectiva => $composableBuilder(
    column: $table.fechaEfectiva,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get creadoEn => $composableBuilder(
    column: $table.creadoEn,
    builder: (column) => ColumnFilters(column),
  );

  $$ConceptosTableFilterComposer get conceptoId {
    final $$ConceptosTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.conceptoId,
      referencedTable: $db.conceptos,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ConceptosTableFilterComposer(
            $db: $db,
            $table: $db.conceptos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ValoresConceptoTableOrderingComposer
    extends Composer<_$AppDatabase, $ValoresConceptoTable> {
  $$ValoresConceptoTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get valor => $composableBuilder(
    column: $table.valor,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get fechaEfectiva => $composableBuilder(
    column: $table.fechaEfectiva,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get creadoEn => $composableBuilder(
    column: $table.creadoEn,
    builder: (column) => ColumnOrderings(column),
  );

  $$ConceptosTableOrderingComposer get conceptoId {
    final $$ConceptosTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.conceptoId,
      referencedTable: $db.conceptos,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ConceptosTableOrderingComposer(
            $db: $db,
            $table: $db.conceptos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ValoresConceptoTableAnnotationComposer
    extends Composer<_$AppDatabase, $ValoresConceptoTable> {
  $$ValoresConceptoTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get valor =>
      $composableBuilder(column: $table.valor, builder: (column) => column);

  GeneratedColumn<DateTime> get fechaEfectiva => $composableBuilder(
    column: $table.fechaEfectiva,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get creadoEn =>
      $composableBuilder(column: $table.creadoEn, builder: (column) => column);

  $$ConceptosTableAnnotationComposer get conceptoId {
    final $$ConceptosTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.conceptoId,
      referencedTable: $db.conceptos,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ConceptosTableAnnotationComposer(
            $db: $db,
            $table: $db.conceptos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ValoresConceptoTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ValoresConceptoTable,
          ValorConceptoRow,
          $$ValoresConceptoTableFilterComposer,
          $$ValoresConceptoTableOrderingComposer,
          $$ValoresConceptoTableAnnotationComposer,
          $$ValoresConceptoTableCreateCompanionBuilder,
          $$ValoresConceptoTableUpdateCompanionBuilder,
          (ValorConceptoRow, $$ValoresConceptoTableReferences),
          ValorConceptoRow,
          PrefetchHooks Function({bool conceptoId})
        > {
  $$ValoresConceptoTableTableManager(
    _$AppDatabase db,
    $ValoresConceptoTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ValoresConceptoTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ValoresConceptoTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ValoresConceptoTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> conceptoId = const Value.absent(),
                Value<String> valor = const Value.absent(),
                Value<DateTime> fechaEfectiva = const Value.absent(),
                Value<DateTime> creadoEn = const Value.absent(),
              }) => ValoresConceptoCompanion(
                id: id,
                conceptoId: conceptoId,
                valor: valor,
                fechaEfectiva: fechaEfectiva,
                creadoEn: creadoEn,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int conceptoId,
                required String valor,
                required DateTime fechaEfectiva,
                required DateTime creadoEn,
              }) => ValoresConceptoCompanion.insert(
                id: id,
                conceptoId: conceptoId,
                valor: valor,
                fechaEfectiva: fechaEfectiva,
                creadoEn: creadoEn,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ValoresConceptoTable, ValorConceptoRow>(table),
                  $$ValoresConceptoTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({conceptoId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (conceptoId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.conceptoId,
                        referencedTable: $$ValoresConceptoTableReferences
                            ._conceptoIdTable(db),
                        referencedColumn: $$ValoresConceptoTableReferences
                            ._conceptoIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$ValoresConceptoTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ValoresConceptoTable,
      ValorConceptoRow,
      $$ValoresConceptoTableFilterComposer,
      $$ValoresConceptoTableOrderingComposer,
      $$ValoresConceptoTableAnnotationComposer,
      $$ValoresConceptoTableCreateCompanionBuilder,
      $$ValoresConceptoTableUpdateCompanionBuilder,
      (ValorConceptoRow, $$ValoresConceptoTableReferences),
      ValorConceptoRow,
      PrefetchHooks Function({bool conceptoId})
    >;
typedef $$PeriodosFacturaTableCreateCompanionBuilder =
    PeriodosFacturaCompanion Function({
      Value<int> id,
      required int servicioId,
      required int anio,
      required int mes,
      Value<String> estado,
      Value<String?> consumo,
      Value<String?> subtotal,
      Value<String?> total,
      Value<String?> valorFacturado,
      Value<String?> detalle,
      Value<DateTime?> fechaCorte,
      Value<DateTime?> congeladoEn,
      required DateTime creadoEn,
      required DateTime actualizadoEn,
    });
typedef $$PeriodosFacturaTableUpdateCompanionBuilder =
    PeriodosFacturaCompanion Function({
      Value<int> id,
      Value<int> servicioId,
      Value<int> anio,
      Value<int> mes,
      Value<String> estado,
      Value<String?> consumo,
      Value<String?> subtotal,
      Value<String?> total,
      Value<String?> valorFacturado,
      Value<String?> detalle,
      Value<DateTime?> fechaCorte,
      Value<DateTime?> congeladoEn,
      Value<DateTime> creadoEn,
      Value<DateTime> actualizadoEn,
    });

final class $$PeriodosFacturaTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $PeriodosFacturaTable,
          PeriodoFacturaRow
        > {
  $$PeriodosFacturaTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $ServiciosTable _servicioIdTable(_$AppDatabase db) =>
      db.servicios.createAlias('periodos_factura__servicio_id__servicios__id');

  $$ServiciosTableProcessedTableManager get servicioId {
    final $_column = $_itemColumn<int>('servicio_id')!;

    final manager = $$ServiciosTableTableManager(
      $_db,
      $_db.servicios,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_servicioIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$PeriodosFacturaTableFilterComposer
    extends Composer<_$AppDatabase, $PeriodosFacturaTable> {
  $$PeriodosFacturaTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get anio => $composableBuilder(
    column: $table.anio,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get mes => $composableBuilder(
    column: $table.mes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get estado => $composableBuilder(
    column: $table.estado,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get consumo => $composableBuilder(
    column: $table.consumo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get subtotal => $composableBuilder(
    column: $table.subtotal,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get total => $composableBuilder(
    column: $table.total,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get valorFacturado => $composableBuilder(
    column: $table.valorFacturado,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get detalle => $composableBuilder(
    column: $table.detalle,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get fechaCorte => $composableBuilder(
    column: $table.fechaCorte,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get congeladoEn => $composableBuilder(
    column: $table.congeladoEn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get creadoEn => $composableBuilder(
    column: $table.creadoEn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get actualizadoEn => $composableBuilder(
    column: $table.actualizadoEn,
    builder: (column) => ColumnFilters(column),
  );

  $$ServiciosTableFilterComposer get servicioId {
    final $$ServiciosTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.servicioId,
      referencedTable: $db.servicios,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ServiciosTableFilterComposer(
            $db: $db,
            $table: $db.servicios,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PeriodosFacturaTableOrderingComposer
    extends Composer<_$AppDatabase, $PeriodosFacturaTable> {
  $$PeriodosFacturaTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get anio => $composableBuilder(
    column: $table.anio,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get mes => $composableBuilder(
    column: $table.mes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get estado => $composableBuilder(
    column: $table.estado,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get consumo => $composableBuilder(
    column: $table.consumo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get subtotal => $composableBuilder(
    column: $table.subtotal,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get total => $composableBuilder(
    column: $table.total,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get valorFacturado => $composableBuilder(
    column: $table.valorFacturado,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get detalle => $composableBuilder(
    column: $table.detalle,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get fechaCorte => $composableBuilder(
    column: $table.fechaCorte,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get congeladoEn => $composableBuilder(
    column: $table.congeladoEn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get creadoEn => $composableBuilder(
    column: $table.creadoEn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get actualizadoEn => $composableBuilder(
    column: $table.actualizadoEn,
    builder: (column) => ColumnOrderings(column),
  );

  $$ServiciosTableOrderingComposer get servicioId {
    final $$ServiciosTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.servicioId,
      referencedTable: $db.servicios,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ServiciosTableOrderingComposer(
            $db: $db,
            $table: $db.servicios,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PeriodosFacturaTableAnnotationComposer
    extends Composer<_$AppDatabase, $PeriodosFacturaTable> {
  $$PeriodosFacturaTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get anio =>
      $composableBuilder(column: $table.anio, builder: (column) => column);

  GeneratedColumn<int> get mes =>
      $composableBuilder(column: $table.mes, builder: (column) => column);

  GeneratedColumn<String> get estado =>
      $composableBuilder(column: $table.estado, builder: (column) => column);

  GeneratedColumn<String> get consumo =>
      $composableBuilder(column: $table.consumo, builder: (column) => column);

  GeneratedColumn<String> get subtotal =>
      $composableBuilder(column: $table.subtotal, builder: (column) => column);

  GeneratedColumn<String> get total =>
      $composableBuilder(column: $table.total, builder: (column) => column);

  GeneratedColumn<String> get valorFacturado => $composableBuilder(
    column: $table.valorFacturado,
    builder: (column) => column,
  );

  GeneratedColumn<String> get detalle =>
      $composableBuilder(column: $table.detalle, builder: (column) => column);

  GeneratedColumn<DateTime> get fechaCorte => $composableBuilder(
    column: $table.fechaCorte,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get congeladoEn => $composableBuilder(
    column: $table.congeladoEn,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get creadoEn =>
      $composableBuilder(column: $table.creadoEn, builder: (column) => column);

  GeneratedColumn<DateTime> get actualizadoEn => $composableBuilder(
    column: $table.actualizadoEn,
    builder: (column) => column,
  );

  $$ServiciosTableAnnotationComposer get servicioId {
    final $$ServiciosTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.servicioId,
      referencedTable: $db.servicios,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ServiciosTableAnnotationComposer(
            $db: $db,
            $table: $db.servicios,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PeriodosFacturaTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PeriodosFacturaTable,
          PeriodoFacturaRow,
          $$PeriodosFacturaTableFilterComposer,
          $$PeriodosFacturaTableOrderingComposer,
          $$PeriodosFacturaTableAnnotationComposer,
          $$PeriodosFacturaTableCreateCompanionBuilder,
          $$PeriodosFacturaTableUpdateCompanionBuilder,
          (PeriodoFacturaRow, $$PeriodosFacturaTableReferences),
          PeriodoFacturaRow,
          PrefetchHooks Function({bool servicioId})
        > {
  $$PeriodosFacturaTableTableManager(
    _$AppDatabase db,
    $PeriodosFacturaTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PeriodosFacturaTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PeriodosFacturaTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PeriodosFacturaTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> servicioId = const Value.absent(),
                Value<int> anio = const Value.absent(),
                Value<int> mes = const Value.absent(),
                Value<String> estado = const Value.absent(),
                Value<String?> consumo = const Value.absent(),
                Value<String?> subtotal = const Value.absent(),
                Value<String?> total = const Value.absent(),
                Value<String?> valorFacturado = const Value.absent(),
                Value<String?> detalle = const Value.absent(),
                Value<DateTime?> fechaCorte = const Value.absent(),
                Value<DateTime?> congeladoEn = const Value.absent(),
                Value<DateTime> creadoEn = const Value.absent(),
                Value<DateTime> actualizadoEn = const Value.absent(),
              }) => PeriodosFacturaCompanion(
                id: id,
                servicioId: servicioId,
                anio: anio,
                mes: mes,
                estado: estado,
                consumo: consumo,
                subtotal: subtotal,
                total: total,
                valorFacturado: valorFacturado,
                detalle: detalle,
                fechaCorte: fechaCorte,
                congeladoEn: congeladoEn,
                creadoEn: creadoEn,
                actualizadoEn: actualizadoEn,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int servicioId,
                required int anio,
                required int mes,
                Value<String> estado = const Value.absent(),
                Value<String?> consumo = const Value.absent(),
                Value<String?> subtotal = const Value.absent(),
                Value<String?> total = const Value.absent(),
                Value<String?> valorFacturado = const Value.absent(),
                Value<String?> detalle = const Value.absent(),
                Value<DateTime?> fechaCorte = const Value.absent(),
                Value<DateTime?> congeladoEn = const Value.absent(),
                required DateTime creadoEn,
                required DateTime actualizadoEn,
              }) => PeriodosFacturaCompanion.insert(
                id: id,
                servicioId: servicioId,
                anio: anio,
                mes: mes,
                estado: estado,
                consumo: consumo,
                subtotal: subtotal,
                total: total,
                valorFacturado: valorFacturado,
                detalle: detalle,
                fechaCorte: fechaCorte,
                congeladoEn: congeladoEn,
                creadoEn: creadoEn,
                actualizadoEn: actualizadoEn,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$PeriodosFacturaTable, PeriodoFacturaRow>(table),
                  $$PeriodosFacturaTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({servicioId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (servicioId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.servicioId,
                        referencedTable: $$PeriodosFacturaTableReferences
                            ._servicioIdTable(db),
                        referencedColumn: $$PeriodosFacturaTableReferences
                            ._servicioIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$PeriodosFacturaTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PeriodosFacturaTable,
      PeriodoFacturaRow,
      $$PeriodosFacturaTableFilterComposer,
      $$PeriodosFacturaTableOrderingComposer,
      $$PeriodosFacturaTableAnnotationComposer,
      $$PeriodosFacturaTableCreateCompanionBuilder,
      $$PeriodosFacturaTableUpdateCompanionBuilder,
      (PeriodoFacturaRow, $$PeriodosFacturaTableReferences),
      PeriodoFacturaRow,
      PrefetchHooks Function({bool servicioId})
    >;
typedef $$ConfiguracionesCorteTableCreateCompanionBuilder =
    ConfiguracionesCorteCompanion Function({
      Value<int> servicioId,
      Value<int> diaCorte,
      Value<bool> ajustarFestivos,
      required DateTime creadoEn,
      required DateTime actualizadoEn,
    });
typedef $$ConfiguracionesCorteTableUpdateCompanionBuilder =
    ConfiguracionesCorteCompanion Function({
      Value<int> servicioId,
      Value<int> diaCorte,
      Value<bool> ajustarFestivos,
      Value<DateTime> creadoEn,
      Value<DateTime> actualizadoEn,
    });

final class $$ConfiguracionesCorteTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $ConfiguracionesCorteTable,
          ConfiguracionCorteRow
        > {
  $$ConfiguracionesCorteTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $ServiciosTable _servicioIdTable(_$AppDatabase db) => db.servicios
      .createAlias('configuraciones_corte__servicio_id__servicios__id');

  $$ServiciosTableProcessedTableManager get servicioId {
    final $_column = $_itemColumn<int>('servicio_id')!;

    final manager = $$ServiciosTableTableManager(
      $_db,
      $_db.servicios,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_servicioIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$ConfiguracionesCorteTableFilterComposer
    extends Composer<_$AppDatabase, $ConfiguracionesCorteTable> {
  $$ConfiguracionesCorteTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get diaCorte => $composableBuilder(
    column: $table.diaCorte,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get ajustarFestivos => $composableBuilder(
    column: $table.ajustarFestivos,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get creadoEn => $composableBuilder(
    column: $table.creadoEn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get actualizadoEn => $composableBuilder(
    column: $table.actualizadoEn,
    builder: (column) => ColumnFilters(column),
  );

  $$ServiciosTableFilterComposer get servicioId {
    final $$ServiciosTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.servicioId,
      referencedTable: $db.servicios,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ServiciosTableFilterComposer(
            $db: $db,
            $table: $db.servicios,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ConfiguracionesCorteTableOrderingComposer
    extends Composer<_$AppDatabase, $ConfiguracionesCorteTable> {
  $$ConfiguracionesCorteTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get diaCorte => $composableBuilder(
    column: $table.diaCorte,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get ajustarFestivos => $composableBuilder(
    column: $table.ajustarFestivos,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get creadoEn => $composableBuilder(
    column: $table.creadoEn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get actualizadoEn => $composableBuilder(
    column: $table.actualizadoEn,
    builder: (column) => ColumnOrderings(column),
  );

  $$ServiciosTableOrderingComposer get servicioId {
    final $$ServiciosTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.servicioId,
      referencedTable: $db.servicios,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ServiciosTableOrderingComposer(
            $db: $db,
            $table: $db.servicios,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ConfiguracionesCorteTableAnnotationComposer
    extends Composer<_$AppDatabase, $ConfiguracionesCorteTable> {
  $$ConfiguracionesCorteTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get diaCorte =>
      $composableBuilder(column: $table.diaCorte, builder: (column) => column);

  GeneratedColumn<bool> get ajustarFestivos => $composableBuilder(
    column: $table.ajustarFestivos,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get creadoEn =>
      $composableBuilder(column: $table.creadoEn, builder: (column) => column);

  GeneratedColumn<DateTime> get actualizadoEn => $composableBuilder(
    column: $table.actualizadoEn,
    builder: (column) => column,
  );

  $$ServiciosTableAnnotationComposer get servicioId {
    final $$ServiciosTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.servicioId,
      referencedTable: $db.servicios,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ServiciosTableAnnotationComposer(
            $db: $db,
            $table: $db.servicios,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ConfiguracionesCorteTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ConfiguracionesCorteTable,
          ConfiguracionCorteRow,
          $$ConfiguracionesCorteTableFilterComposer,
          $$ConfiguracionesCorteTableOrderingComposer,
          $$ConfiguracionesCorteTableAnnotationComposer,
          $$ConfiguracionesCorteTableCreateCompanionBuilder,
          $$ConfiguracionesCorteTableUpdateCompanionBuilder,
          (ConfiguracionCorteRow, $$ConfiguracionesCorteTableReferences),
          ConfiguracionCorteRow,
          PrefetchHooks Function({bool servicioId})
        > {
  $$ConfiguracionesCorteTableTableManager(
    _$AppDatabase db,
    $ConfiguracionesCorteTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ConfiguracionesCorteTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ConfiguracionesCorteTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$ConfiguracionesCorteTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> servicioId = const Value.absent(),
                Value<int> diaCorte = const Value.absent(),
                Value<bool> ajustarFestivos = const Value.absent(),
                Value<DateTime> creadoEn = const Value.absent(),
                Value<DateTime> actualizadoEn = const Value.absent(),
              }) => ConfiguracionesCorteCompanion(
                servicioId: servicioId,
                diaCorte: diaCorte,
                ajustarFestivos: ajustarFestivos,
                creadoEn: creadoEn,
                actualizadoEn: actualizadoEn,
              ),
          createCompanionCallback:
              ({
                Value<int> servicioId = const Value.absent(),
                Value<int> diaCorte = const Value.absent(),
                Value<bool> ajustarFestivos = const Value.absent(),
                required DateTime creadoEn,
                required DateTime actualizadoEn,
              }) => ConfiguracionesCorteCompanion.insert(
                servicioId: servicioId,
                diaCorte: diaCorte,
                ajustarFestivos: ajustarFestivos,
                creadoEn: creadoEn,
                actualizadoEn: actualizadoEn,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    $ConfiguracionesCorteTable,
                    ConfiguracionCorteRow
                  >(table),
                  $$ConfiguracionesCorteTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({servicioId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (servicioId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.servicioId,
                        referencedTable: $$ConfiguracionesCorteTableReferences
                            ._servicioIdTable(db),
                        referencedColumn: $$ConfiguracionesCorteTableReferences
                            ._servicioIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$ConfiguracionesCorteTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ConfiguracionesCorteTable,
      ConfiguracionCorteRow,
      $$ConfiguracionesCorteTableFilterComposer,
      $$ConfiguracionesCorteTableOrderingComposer,
      $$ConfiguracionesCorteTableAnnotationComposer,
      $$ConfiguracionesCorteTableCreateCompanionBuilder,
      $$ConfiguracionesCorteTableUpdateCompanionBuilder,
      (ConfiguracionCorteRow, $$ConfiguracionesCorteTableReferences),
      ConfiguracionCorteRow,
      PrefetchHooks Function({bool servicioId})
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$ServiciosTableTableManager get servicios =>
      $$ServiciosTableTableManager(_db, _db.servicios);
  $$LecturasTableTableManager get lecturas =>
      $$LecturasTableTableManager(_db, _db.lecturas);
  $$ConceptosTableTableManager get conceptos =>
      $$ConceptosTableTableManager(_db, _db.conceptos);
  $$ValoresConceptoTableTableManager get valoresConcepto =>
      $$ValoresConceptoTableTableManager(_db, _db.valoresConcepto);
  $$PeriodosFacturaTableTableManager get periodosFactura =>
      $$PeriodosFacturaTableTableManager(_db, _db.periodosFactura);
  $$ConfiguracionesCorteTableTableManager get configuracionesCorte =>
      $$ConfiguracionesCorteTableTableManager(_db, _db.configuracionesCorte);
}
