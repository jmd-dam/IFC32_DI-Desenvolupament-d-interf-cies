// StatefulWidget: mantiene el borrador del formulario y la fecha elegida sin
// modificar la Persona recibida.
// Los TextEditingController se crean una vez
// en initState y se liberan en dispose

import 'package:flutter/material.dart';

import '../models/persona.dart';

class PersonalScreen extends StatefulWidget {
  const PersonalScreen({super.key, required this.persona});

  final Persona persona;

  @override
  State<PersonalScreen> createState() => _PersonalScreenState();
}

class _PersonalScreenState extends State<PersonalScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nombre;
  late final TextEditingController _apellido;
  late final TextEditingController _email;
  final _password = TextEditingController();
  final _fecha = TextEditingController();
  late DateTime _fechaNacimiento;

  @override
  void initState() { //Crea los widgets al iniciio
    super.initState();
    _nombre = TextEditingController(text: widget.persona.nombre);
    _apellido = TextEditingController(text: widget.persona.apellido);
    _email = TextEditingController(text: widget.persona.email);
    _password.text = widget.persona.password;
    _fechaNacimiento = widget.persona.fechaNacimiento;
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _actualizarTextoFecha();
  }

  void _actualizarTextoFecha() {
    _fecha.text =
        MaterialLocalizations.of(context).formatMediumDate(_fechaNacimiento);
  }

  @override
  void dispose() { //Elimina los controles creados via GC
    _nombre.dispose();
    _apellido.dispose();
    _email.dispose();
    _password.dispose();
    _fecha.dispose();
    super.dispose();
  }

  String? _obligatorio(String? valor) {
    return valor == null || valor.trim().isEmpty
        ? 'Este campo es obligatorio'
        : null;
  }

  Future<void> _elegirFecha() async {
    FocusScope.of(context).unfocus();
    final hoy = DateUtils.dateOnly(DateTime.now());
    final primera = DateTime(1900);
    final inicial = _fechaNacimiento.isBefore(primera)
        ? primera
        : (_fechaNacimiento.isAfter(hoy) ? hoy : _fechaNacimiento);
    final elegida = await showDatePicker(
      context: context,
      locale: const Locale('es'),
      initialDate: inicial,
      firstDate: primera,
      lastDate: hoy,
      helpText: 'Selecciona tu fecha de nacimiento',
      cancelText: 'Cancelar',
      confirmText: 'Aceptar',
    );
    if (!mounted || elegida == null) return;
    setState(() {
      _fechaNacimiento = elegida;
      _actualizarTextoFecha();
    });
  }

  void _guardar() {
    if (!_formKey.currentState!.validate()) return;
    final actualizada = widget.persona.copyWith(
      nombre: _nombre.text.trim(),
      apellido: _apellido.text.trim(),
      email: _email.text.trim(),
      fechaNacimiento: _fechaNacimiento,
      password: _password.text,
    );
    // Credencial solo memoria, sin autenticación real.
    _password.clear();
    Navigator.pop<Persona>(context, actualizada);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Martínez - Editar perfil')),
      body: SafeArea(
        child: Form(
          key: _formKey,
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              TextFormField(
                key: const ValueKey('name-field'),
                controller: _nombre,
                textCapitalization: TextCapitalization.words,
                textInputAction: TextInputAction.next,
                decoration: const InputDecoration(labelText: 'Nombre'),
                validator: _obligatorio,
              ),
              const SizedBox(height: 16),
              TextFormField(
                key: const ValueKey('surname-field'),
                controller: _apellido,
                textCapitalization: TextCapitalization.words,
                textInputAction: TextInputAction.next,
                decoration: const InputDecoration(labelText: 'Apellidos'),
                validator: _obligatorio,
              ),
              const SizedBox(height: 16),
              TextFormField(
                key: const ValueKey('email-field'),
                controller: _email,
                keyboardType: TextInputType.emailAddress,
                textInputAction: TextInputAction.next,
                autocorrect: false,
                decoration:
                    const InputDecoration(labelText: 'Correo electrónico'),
                validator: (valor) {
                  final error = _obligatorio(valor);
                  if (error != null)
                    return error;
                  return RegExp(r'^[^\s@]+@[^\s@]+\.[^\s@]+$')
                          .hasMatch(valor!.trim())
                      ? null
                      : 'Introduce un correo válido';
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                key: const ValueKey('password-field'),
                controller: _password,
                obscureText: true,
                autocorrect: false,
                enableSuggestions: false,
                textInputAction: TextInputAction.done,
                decoration: const InputDecoration(
                  labelText: 'Contraseña',
                  helperText: 'Usa una clave ficticia: solo vive en memoria.',
                  helperMaxLines: 2,
                ),
                validator: _obligatorio,
              ),
              const SizedBox(height: 16),
              TextFormField(
                key: const ValueKey('birthdate-field'),
                controller: _fecha,
                readOnly: true,
                onTap: _elegirFecha,
                decoration: const InputDecoration(
                  labelText: 'Fecha de nacimiento',
                  suffixIcon: Icon(Icons.calendar_today),
                ),
                validator: _obligatorio,
              ),
              const SizedBox(height: 24),
              FilledButton.icon(
                key: const ValueKey('save-profile'),
                onPressed: _guardar,
                icon: const Icon(Icons.save_outlined),
                label: const Text('Guardar y volver'),
              ),
              const SizedBox(height: 8),
              TextButton(
                key: const ValueKey('cancel-profile'),
                onPressed: () => Navigator.pop<Persona>(context),
                child: const Text('Cancelar'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
