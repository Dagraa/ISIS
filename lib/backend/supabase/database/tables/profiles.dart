import '../database.dart';

class ProfilesTable extends SupabaseTable<ProfilesRow> {
  @override
  String get tableName => 'profiles';

  @override
  ProfilesRow createRow(Map<String, dynamic> data) => ProfilesRow(data);
}

class ProfilesRow extends SupabaseDataRow {
  ProfilesRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => ProfilesTable();

  String get id => getField<String>('id')!;
  set id(String value) => setField<String>('id', value);

  String get nombre => getField<String>('nombre')!;
  set nombre(String value) => setField<String>('nombre', value);

  DateTime get fechaNacimiento => getField<DateTime>('fecha_nacimiento')!;
  set fechaNacimiento(DateTime value) =>
      setField<DateTime>('fecha_nacimiento', value);

  String get documento => getField<String>('documento')!;
  set documento(String value) => setField<String>('documento', value);

  String get tipoDocumento => getField<String>('tipo_documento')!;
  set tipoDocumento(String value) => setField<String>('tipo_documento', value);

  String get role => getField<String>('role')!;
  set role(String value) => setField<String>('role', value);

  DateTime? get createdAt => getField<DateTime>('created_at');
  set createdAt(DateTime? value) => setField<DateTime>('created_at', value);

  String? get tipoDiscapacidad => getField<String>('tipo_discapacidad');
  set tipoDiscapacidad(String? value) =>
      setField<String>('tipo_discapacidad', value);
}
