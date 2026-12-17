// StatefulWidget: conserva la Persona y reconstruye la tarjeta con setState
// al volver del formulario. No duplica sus datos en controladores ni mantiene
// recursos externos; al desmontarse, su estado queda disponible para el GC.
import 'package:flutter/material.dart';

import '../models/persona.dart';
import '../routes/app_routes.dart';
import '../widgets/profile_card.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  Persona _persona = Persona(
    nombre: 'Javier',
    apellido: 'Martínez',
    email: 'javiermartinez@*****.cat',
    fechaNacimiento: DateTime(1971, 12, 16),
  );

  Future<void> _editarPerfil() async {
    final actualizada = await Navigator.pushNamed<Persona>(
      context,
      AppRoutes.personal,
      arguments: _persona,
    );
    // Cancelar o volver atrás devuelve null: no modifica el perfil.
    if (!mounted || actualizada == null) return;
    setState(() => _persona = actualizada);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('DevProfile M3')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text('Mi perfil de desarrollo',
              style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 12),
          ProfileCard(persona: _persona),
          const SizedBox(height: 20),
          FilledButton.icon(
            key: const ValueKey('edit-profile'),
            onPressed: _editarPerfil,
            icon: const Icon(Icons.edit),
            label: const Text('Editar perfil'),
          ),
          const SizedBox(height: 12),
          OutlinedButton.icon(
            key: const ValueKey('open-widgets'),
            onPressed: () => Navigator.pushNamed<void>(
              context,
              AppRoutes.widgets,
            ),
            icon: const Icon(Icons.widgets_outlined),
            label: const Text('Explorar widgets'),
          ),
          const SizedBox(height: 20),
          const Text('Datos ficticios de ejemplo. Los cambios solo duran '
              'mientras la aplicación permanece abierta.'),
        ],
      ),
    );
  }
}
