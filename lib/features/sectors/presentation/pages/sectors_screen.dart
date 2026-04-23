import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../notifiers/location_notifier.dart';
import '../../domain/entities/location.dart';

final _searchProvider = StateProvider<String>((ref) => '');

class SectorsPage extends ConsumerWidget {
  const SectorsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final locationsState = ref.watch(locationNotifierProvider);
    final search = ref.watch(_searchProvider);

    return Padding(
      padding: const EdgeInsets.all(32),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // En-tête
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Secteurs',
                    style: GoogleFonts.syne(
                      fontSize: 24,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 4),
                  locationsState.when(
                    data: (locations) => Text(
                      '${locations.length} secteur${locations.length > 1 ? 's' : ''}',
                      style: const TextStyle(color: Color(0xFF888888), fontSize: 13),
                    ),
                    loading: () => const SizedBox.shrink(),
                    error: (_, __) => const SizedBox.shrink(),
                  ),
                ],
              ),
              ElevatedButton.icon(
                onPressed: () => _showLocationDialog(context, ref),
                icon: const Icon(LucideIcons.plus, size: 16),
                label: const Text('Nouveau secteur'),
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size(0, 44),
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),

          // Barre de recherche
          TextFormField(
            style: const TextStyle(color: Colors.white, fontSize: 14),
            decoration: const InputDecoration(
              hintText: 'Rechercher par nom ou bâtiment...',
              prefixIcon: Icon(LucideIcons.search, size: 16, color: Color(0xFF888888)),
              contentPadding: EdgeInsets.symmetric(vertical: 12),
            ),
            onChanged: (v) => ref.read(_searchProvider.notifier).state = v,
          ),
          const SizedBox(height: 24),

          // Liste
          Expanded(
            child: locationsState.when(
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (e, _) => Center(
                child: Text(e.toString(), style: const TextStyle(color: Colors.redAccent)),
              ),
              data: (locations) {
                final filtered = locations.where((l) {
                  return search.isEmpty ||
                      l.name.toLowerCase().contains(search.toLowerCase()) ||
                      l.building.toLowerCase().contains(search.toLowerCase());
                }).toList();

                if (filtered.isEmpty) {
                  return const Center(
                    child: Text('Aucun secteur trouvé', style: TextStyle(color: Color(0xFF888888))),
                  );
                }

                return _LocationTable(locations: filtered);
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _LocationTable extends ConsumerWidget {
  final List<Location> locations;
  const _LocationTable({required this.locations});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF2D2D2D),
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: const Color(0xFF3D3D3D)),
      ),
      child: Column(
        children: [
          // Header
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
            child: Row(
              children: const [
                Expanded(flex: 3, child: _TableHeader('Nom')),
                Expanded(flex: 3, child: _TableHeader('Bâtiment')),
                Expanded(flex: 2, child: _TableHeader('Étage')),
                SizedBox(width: 80, child: _TableHeader('Actions')),
              ],
            ),
          ),
          const Divider(color: Color(0xFF3D3D3D), height: 1),

          // Rows
          Expanded(
            child: ListView.separated(
              itemCount: locations.length,
              separatorBuilder: (_, __) => const Divider(color: Color(0xFF3D3D3D), height: 1),
              itemBuilder: (context, index) => _LocationRow(location: locations[index]),
            ),
          ),
        ],
      ),
    );
  }
}

class _TableHeader extends StatelessWidget {
  final String text;
  const _TableHeader(this.text);

  @override
  Widget build(BuildContext context) {
    return Text(
      text.toUpperCase(),
      style: const TextStyle(
        color: Color(0xFF888888),
        fontSize: 11,
        fontWeight: FontWeight.w600,
        letterSpacing: 0.8,
      ),
    );
  }
}

class _LocationRow extends ConsumerWidget {
  final Location location;
  const _LocationRow({required this.location});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
      child: Row(
        children: [
          // Nom
          Expanded(
            flex: 3,
            child: Row(
              children: [
                Container(
                  width: 32,
                  height: 32,
                  decoration: BoxDecoration(
                    color: const Color(0xFF1D4ED8).withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Icon(LucideIcons.building2, size: 15, color: Color(0xFF1D4ED8)),
                ),
                const SizedBox(width: 12),
                Text(
                  location.name,
                  style: const TextStyle(color: Colors.white, fontSize: 13, fontWeight: FontWeight.w500),
                ),
              ],
            ),
          ),

          // Bâtiment
          Expanded(
            flex: 3,
            child: Text(
              location.building,
              style: const TextStyle(color: Color(0xFF888888), fontSize: 13),
            ),
          ),

          // Étage
          Expanded(
            flex: 2,
            child: Container(
              width: 32,
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: const Color(0xFF343434),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: const Color(0xFF444444)),
              ),
              child: Text(
                'Étage ${location.floor}',
                style: const TextStyle(color: Color(0xFFB2B2B2), fontSize: 11, fontWeight: FontWeight.w600),
              ),
            ),
          ),

          // Actions
          SizedBox(
            width: 80,
            child: Row(
              children: [
                IconButton(
                  icon: const Icon(LucideIcons.pencil, size: 15, color: Color(0xFF888888)),
                  tooltip: 'Modifier',
                  onPressed: () => _showLocationDialog(context, ref, location: location),
                ),
                IconButton(
                  icon: const Icon(LucideIcons.trash2, size: 15, color: Color(0xFF888888)),
                  tooltip: 'Supprimer',
                  onPressed: () => _showDeleteDialog(context, ref, location),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// Dialog création / modification
void _showLocationDialog(BuildContext context, WidgetRef ref, {Location? location}) {
  final isEdit = location != null;
  final nameCtrl = TextEditingController(text: location?.name);
  final buildingCtrl = TextEditingController(text: location?.building);
  final floorCtrl = TextEditingController(text: location?.floor.toString() ?? '0');
  final formKey = GlobalKey<FormState>();

  showDialog(
    context: context,
    builder: (ctx) => AlertDialog(
      backgroundColor: const Color(0xFF2D2D2D),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      title: Text(
        isEdit ? 'Modifier le secteur' : 'Nouveau secteur',
        style: GoogleFonts.syne(color: Colors.white, fontWeight: FontWeight.w700),
      ),
      content: SizedBox(
        width: 420,
        child: Form(
          key: formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _DialogField(ctrl: nameCtrl, label: 'Nom', hint: 'Salle informatique'),
              const SizedBox(height: 16),
              _DialogField(ctrl: buildingCtrl, label: 'Bâtiment', hint: 'Bâtiment A'),
              const SizedBox(height: 16),
              _DialogField(
                ctrl: floorCtrl,
                label: 'Étage',
                hint: '0',
                isNumber: true,
              ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(ctx),
          child: const Text('Annuler'),
        ),
        ElevatedButton(
          style: ElevatedButton.styleFrom(minimumSize: const Size(100, 40)),
          onPressed: () async {
            if (!formKey.currentState!.validate()) return;
            try {
              if (isEdit) {
                await ref.read(locationNotifierProvider.notifier).updateLocation(
                      location.id,
                      name: nameCtrl.text.trim(),
                      building: buildingCtrl.text.trim(),
                      floor: int.tryParse(floorCtrl.text) ?? 0,
                    );
              } else {
                await ref.read(locationNotifierProvider.notifier).createLocation(
                      name: nameCtrl.text.trim(),
                      building: buildingCtrl.text.trim(),
                      floor: int.tryParse(floorCtrl.text) ?? 0,
                    );
              }
              if (ctx.mounted) Navigator.pop(ctx);
            } catch (e) {
              if (ctx.mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(e.toString()),
                    backgroundColor: Colors.redAccent,
                    behavior: SnackBarBehavior.floating,
                  ),
                );
              }
            }
          },
          child: Text(isEdit ? 'Modifier' : 'Créer'),
        ),
      ],
    ),
  );
}

// Dialog suppression
void _showDeleteDialog(BuildContext context, WidgetRef ref, Location location) {
  showDialog(
    context: context,
    builder: (ctx) => AlertDialog(
      backgroundColor: const Color(0xFF2D2D2D),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      title: Text(
        'Supprimer le secteur',
        style: GoogleFonts.syne(color: Colors.white, fontWeight: FontWeight.w700),
      ),
      content: Text(
        'Êtes-vous sûr de vouloir supprimer "${location.name}" ? Cette action est irréversible.',
        style: const TextStyle(color: Color(0xFF888888), fontSize: 14),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(ctx),
          child: const Text('Annuler'),
        ),
        ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.redAccent,
            minimumSize: const Size(100, 40),
          ),
          onPressed: () async {
            await ref.read(locationNotifierProvider.notifier).deleteLocation(location.id);
            if (ctx.mounted) Navigator.pop(ctx);
          },
          child: const Text('Supprimer'),
        ),
      ],
    ),
  );
}

class _DialogField extends StatelessWidget {
  final TextEditingController ctrl;
  final String label;
  final String hint;
  final bool isNumber;

  const _DialogField({
    required this.ctrl,
    required this.label,
    required this.hint,
    this.isNumber = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(color: Color(0xFFB2B2B2), fontSize: 13)),
        const SizedBox(height: 8),
        TextFormField(
          controller: ctrl,
          keyboardType: isNumber ? TextInputType.number : TextInputType.text,
          style: const TextStyle(color: Colors.white, fontSize: 14),
          decoration: InputDecoration(hintText: hint),
          validator: (v) {
            if (v == null || v.isEmpty) return '$label requis';
            if (isNumber && int.tryParse(v) == null) return 'Nombre entier requis';
            return null;
          },
        ),
      ],
    );
  }
}