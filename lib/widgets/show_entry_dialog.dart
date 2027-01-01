import 'package:material_ui/material_ui.dart';

import '../models/vault_models.dart';

/// Muestra una cuenta en grande para que otra persona pueda leerla
/// (por ejemplo, nombre y NIT para el cajero).
///
/// Fondo blanco y texto negro a propósito: es lo más legible a distancia y con
/// luz fuerte. Nunca muestra la contraseña de una suscripción.
Future<void> showEntryLarge(
  BuildContext context, {
  required AccountEntry entry,
  required VoidCallback onCopy,
}) {
  return showDialog<void>(
    context: context,
    builder: (context) => Dialog(
      backgroundColor: Colors.white,
      insetPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 24),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 28, 20, 16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              entry.label,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 30,
                height: 1.2,
                fontWeight: FontWeight.w600,
                color: Colors.black,
              ),
            ),
            const SizedBox(height: 20),
            // Ocupa todo el ancho: un número largo se reduce en vez de partirse.
            SizedBox(
              width: double.infinity,
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(
                  entry.value,
                  maxLines: 1,
                  style: const TextStyle(
                    fontSize: 60,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 2,
                    color: Colors.black,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 28),
            Row(
              children: [
                Expanded(
                  child: TextButton.icon(
                    onPressed: () {
                      Navigator.pop(context);
                      onCopy();
                    },
                    style: TextButton.styleFrom(foregroundColor: Colors.black87),
                    icon: const Icon(Icons.copy_rounded),
                    label: const Text('Copiar'),
                  ),
                ),
                Expanded(
                  child: TextButton.icon(
                    onPressed: () => Navigator.pop(context),
                    style: TextButton.styleFrom(foregroundColor: Colors.black87),
                    icon: const Icon(Icons.close_rounded),
                    label: const Text('Cerrar'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    ),
  );
}
