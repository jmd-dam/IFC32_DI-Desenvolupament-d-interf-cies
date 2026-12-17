// StatefulWidget: borrar y reordenar cambian dos listas locales mediante
// setState.

import 'package:flutter/material.dart';

class WidgetScreen extends StatefulWidget {
  const WidgetScreen({super.key});

  @override
  State<WidgetScreen> createState() => _WidgetScreenState();
}

class _WidgetScreenState extends State<WidgetScreen> {
  final _tareas = <String>[
    'Revisar el formulario',
    'Probar la navegación',
    'Preparar el vídeo',
  ];
  final _prioridades = <String>[
    'Diseñar la interfaz',
    'Programar la aplicación',
    'Comprobar el resultado',
  ];

  void _reordenar(int anterior, int nuevo) {
    setState(() {
      // Al bajar, la extracción desplaza una posición el índice de destino.
      if (nuevo > anterior)
        nuevo -= 1;
      final elemento = _prioridades.removeAt(anterior);
      _prioridades.insert(nuevo, elemento);
    });
  }

  void _restablecer() {
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    setState(() {
      _tareas
        ..clear()
        ..addAll([
          'Revisar el formulario',
          'Probar la navegación',
          'Preparar el vídeo',
        ]);
      _prioridades
        ..clear()
        ..addAll([
          'Diseñar la interfaz',
          'Programar la aplicación',
          'Comprobar el resultado',
        ]);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Dismissible')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text('1. Dismissible', style: Theme.of(context).textTheme.titleLarge),
          const Text('Desliza una tarea hacia la izquierda para eliminarla. '
              'Se eliminann  en esta demostración, nunca el perfil.'),
          const SizedBox(height: 8),
          SizedBox(
            height: 184,
            child: _tareas.isEmpty
                ? const Center(child: Text('No quedan tareas.'))
                : ListView(
                    key: const ValueKey('dismiss-list'),
                    children: [
                      for (final tarea in _tareas)
                        Dismissible(
                          key: ValueKey('dismiss-$tarea'),
                          direction: DismissDirection.endToStart,
                          background: Container(
                            color: Theme.of(context).colorScheme.errorContainer,
                            alignment: Alignment.centerRight,
                            padding: const EdgeInsets.only(right: 20),
                            child: const Icon(Icons.delete_outline),
                          ),
                          onDismissed: (_) {
                            setState(() => _tareas.remove(tarea));
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                  content: Text('Tarea eliminada: $tarea')),
                            );
                          },
                          child: ListTile(
                            leading: const Icon(Icons.task_alt),
                            title: Text(tarea),
                          ),
                        ),
                    ],
                  ),
          ),
          const Divider(height: 24),
          Text('2. ReorderableListView',
              style: Theme.of(context).textTheme.titleLarge),
          const Text('Arrastra la "hamburguesa" de la derecha para cambiar el orden '
                    'de las prioridades. Esta lista es independiente de las tareas.'),
          const SizedBox(height: 8),
          SizedBox(
            height: 184,
            child: ReorderableListView(
              key: const ValueKey('reorder-list'),
              buildDefaultDragHandles: false,
              onReorder: _reordenar,
              children: [
                for (var index = 0; index < _prioridades.length; index++)
                  ListTile(
                    key: ValueKey('priority-${_prioridades[index]}'),
                    leading: CircleAvatar(child: Text('${index + 1}')),
                    title: Text(_prioridades[index]),
                    trailing: ReorderableDragStartListener(
                      key: ValueKey('drag-${_prioridades[index]}'),
                      index: index,
                      child: const Padding(
                        padding: EdgeInsets.all(12),
                        child:
                            Icon(Icons.drag_handle, semanticLabel: 'Arrastrar'),
                      ),
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          OutlinedButton.icon(
            key: const ValueKey('reset-widgets'),
            onPressed: _restablecer,
            icon: const Icon(Icons.restart_alt),
            label: const Text('Restablecer demostración'),
          ),
          const Text('Estado local: al salir y volver a entrar, las listas '
              'recuperan sus valores iniciales.'),
        ],
      ),
    );
  }
}
