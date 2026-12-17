import 'package:flutter/material.dart';

import '../models/persona.dart';

/// Stateless: muestra los datos recibidos
class ProfileCard extends StatelessWidget {
  const ProfileCard({super.key, required this.persona});

  final Persona persona;

  @override
  Widget build(BuildContext context) {
    final fecha = MaterialLocalizations.of(context)
        .formatMediumDate(persona.fechaNacimiento);
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const CircleAvatar(radius: 28, child: Icon(Icons.person, size: 32)),
            const SizedBox(height: 16),
            Text(
              persona.nombreCompleto,
              key: const ValueKey('profile-name'),
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 8),
            Text(persona.email, key: const ValueKey('profile-email')),
            const SizedBox(height: 8),
            Text(
              'Fecha de nacimiento: $fecha',
              key: const ValueKey('profile-birthdate'),
            ),
          ],
        ),
      ),
    );
  }
}
