/// Datos ficticios del perfil. Inmutable: editar crea otra instancia.
/// La contraseña de prueba solo vive en memoria; nunca se muestra en la tarjeta.
class Persona {
  const Persona({
    required this.nombre,
    required this.apellido,
    required this.email,
    required this.fechaNacimiento,
    this.password = '',
  });

  final String nombre;
  final String apellido;
  final String email;
  final DateTime fechaNacimiento;
  final String password;

  String get nombreCompleto => '$nombre $apellido';

  Persona copyWith({
    String? nombre,
    String? apellido,
    String? email,
    DateTime? fechaNacimiento,
    String? password,
  }) {
    return Persona(
      nombre: nombre ?? this.nombre,
      apellido: apellido ?? this.apellido,
      email: email ?? this.email,
      fechaNacimiento: fechaNacimiento ?? this.fechaNacimiento,
      password: password ?? this.password,
    );
  }
}
