import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../notifiers/asset_type_notifier.dart';
import '../../domain/entities/asset_type.dart';

final _searchProvider = StateProvider<String>((ref) => '');

class AssetTypesPage extends ConsumerWidget {
  const AssetTypesPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final assetTypesState = ref.watch(assetTypeNotifierProvider);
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
                    'Types d\'assets',
                    style: GoogleFonts.syne(
                      fontSize: 24,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 4),
                  assetTypesState.when(
                    data: (types) => Text(
                      '${types.length} type${types.length > 1 ? 's' : ''}',
                      style: const TextStyle(color: Color(0xFF888888), fontSize: 13),
                    ),
                    loading: () => const SizedBox.shrink(),
                    error: (_, __) => const SizedBox.shrink(),
                  ),
                ],
              ),
              ElevatedButton.icon(
                onPressed: () => _showAssetTypeDialog(context, ref),
                icon: const Icon(LucideIcons.plus, size: 16),
                label: const Text('Nouveau type'),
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
              hintText: 'Rechercher par nom...',
              prefixIcon: Icon(LucideIcons.search, size: 16, color: Color(0xFF888888)),
              contentPadding: EdgeInsets.symmetric(vertical: 12),
            ),
            onChanged: (v) => ref.read(_searchProvider.notifier).state = v,
          ),
          const SizedBox(height: 24),

          // Liste
          Expanded(
            child: assetTypesState.when(
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (e, _) => Center(
                child: Text(e.toString(),
                    style: const TextStyle(color: Colors.redAccent)),
              ),
              data: (types) {
                final filtered = types.where((t) {
                  return search.isEmpty ||
                      t.name.toLowerCase().contains(search.toLowerCase());
                }).toList();

                if (filtered.isEmpty) {
                  return const Center(
                    child: Text('Aucun type trouvé',
                        style: TextStyle(color: Color(0xFF888888))),
                  );
                }

                return _AssetTypeTable(types: filtered);
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _AssetTypeTable extends ConsumerWidget {
  final List<AssetType> types;
  const _AssetTypeTable({required this.types});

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
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
            child: Row(
              children: const [
                Expanded(flex: 1, child: _TableHeader('Aperçu')),
                Expanded(flex: 4, child: _TableHeader('Nom')),
                Expanded(flex: 2, child: _TableHeader('Icône')),
                Expanded(flex: 2, child: _TableHeader('Couleur')),
                SizedBox(width: 80, child: _TableHeader('Actions')),
              ],
            ),
          ),
          const Divider(color: Color(0xFF3D3D3D), height: 1),
          Expanded(
            child: ListView.separated(
              itemCount: types.length,
              separatorBuilder: (_, __) =>
                  const Divider(color: Color(0xFF3D3D3D), height: 1),
              itemBuilder: (context, index) =>
                  _AssetTypeRow(assetType: types[index]),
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

class _AssetTypeRow extends ConsumerWidget {
  final AssetType assetType;
  const _AssetTypeRow({required this.assetType});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final color = Color(int.parse('FF${assetType.colorKey}', radix: 16));

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
      child: Row(
        children: [
          // Aperçu
          Expanded(
            flex: 1,
            child: Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: color,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(
                _iconFromKey(assetType.iconKey),
                color: Colors.white,
                size: 20,
              ),
            ),
          ),

          // Nom
          Expanded(
            flex: 4,
            child: Text(
              assetType.name,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 13,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),

          // IconKey
          Expanded(
            flex: 2,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: const Color(0xFF343434),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: const Color(0xFF444444)),
              ),
              child: Text(
                assetType.iconKey,
                style: const TextStyle(
                  color: Color(0xFFB2B2B2),
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),

          // ColorKey
          Expanded(
            flex: 2,
            child: Row(
              children: [
                Container(
                  width: 16,
                  height: 16,
                  decoration: BoxDecoration(
                    color: color,
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  '#${assetType.colorKey}',
                  style: const TextStyle(
                    color: Color(0xFFB2B2B2),
                    fontSize: 13,
                  ),
                ),
              ],
            ),
          ),

          // Actions
          SizedBox(
            width: 80,
            child: Row(
              children: [
                IconButton(
                  icon: const Icon(LucideIcons.pencil,
                      size: 15, color: Color(0xFF888888)),
                  tooltip: 'Modifier',
                  onPressed: () =>
                      _showAssetTypeDialog(context, ref, assetType: assetType),
                ),
                IconButton(
                  icon: const Icon(LucideIcons.trash2,
                      size: 15, color: Color(0xFF888888)),
                  tooltip: 'Supprimer',
                  onPressed: () =>
                      _showDeleteDialog(context, ref, assetType),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// Palettes prédéfinies
const _kColors = [
  '1D4ED8', // Bleu
  '7C3AED', // Violet
  'DB2777', // Rose
  'DC2626', // Rouge
  'EA580C', // Orange
  'D97706', // Ambre
  '16A34A', // Vert
  '0891B2', // Cyan
  '475569', // Slate
  '1E293B', // Dark
];

const _kIcons = [
  (Icons.laptop, 'laptop'),
  (Icons.desktop_windows, 'desktop_windows'),
  (Icons.phone_android, 'phone_android'),
  (Icons.tablet, 'tablet'),
  (Icons.monitor, 'monitor'),
  (Icons.print, 'print'),
  (Icons.router, 'router'),
  (Icons.camera_alt, 'camera_alt'),
  (Icons.headphones, 'headphones'),
  (Icons.keyboard, 'keyboard'),
  (Icons.mouse, 'mouse'),
  (Icons.storage, 'storage'),
  (Icons.memory, 'memory'),
  (Icons.devices, 'devices'),
  (Icons.tv, 'tv'),
  (Icons.videocam, 'videocam'),
  (Icons.scanner, 'scanner'),
  (Icons.wifi, 'wifi'),
];

void _showAssetTypeDialog(BuildContext context, WidgetRef ref, {AssetType? assetType}) {
  final isEdit = assetType != null;
  final nameCtrl = TextEditingController(text: assetType?.name);
  final formKey = GlobalKey<FormState>();
  String selectedColor = assetType?.colorKey ?? '1D4ED8';
  String selectedIcon = assetType?.iconKey ?? 'laptop';

  showDialog(
    context: context,
    builder: (ctx) => StatefulBuilder(
      builder: (ctx, setState) {
        final color = Color(int.parse('FF$selectedColor', radix: 16));

        return AlertDialog(
          backgroundColor: const Color(0xFF2D2D2D),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          title: Text(
            isEdit ? 'Modifier le type' : 'Nouveau type d\'asset',
            style: GoogleFonts.syne(color: Colors.white, fontWeight: FontWeight.w700),
          ),
          content: SizedBox(
            width: 460,
            child: Form(
              key: formKey,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Nom
                  const Text('NOM DU TYPE', style: TextStyle(color: Color(0xFF888888), fontSize: 11, fontWeight: FontWeight.w600, letterSpacing: 0.8)),
                  const SizedBox(height: 8),
                  TextFormField(
                    controller: nameCtrl,
                    style: const TextStyle(color: Colors.white, fontSize: 14),
                    decoration: const InputDecoration(hintText: 'Ex: Ordinateur portable'),
                    validator: (v) => v == null || v.isEmpty ? 'Nom requis' : null,
                  ),
                  const SizedBox(height: 20),

                  // Couleur
                  const Text('COULEUR DE FOND D\'ICONE', style: TextStyle(color: Color(0xFF888888), fontSize: 11, fontWeight: FontWeight.w600, letterSpacing: 0.8)),
                  const SizedBox(height: 10),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: _kColors.map((hex) {
                      final c = Color(int.parse('FF$hex', radix: 16));
                      final isSelected = selectedColor == hex;
                      return GestureDetector(
                        onTap: () => setState(() => selectedColor = hex),
                        child: Container(
                          width: 36,
                          height: 36,
                          decoration: BoxDecoration(
                            color: c,
                            borderRadius: BorderRadius.circular(8),
                            border: isSelected
                                ? Border.all(color: Colors.white, width: 2.5)
                                : null,
                          ),
                          child: isSelected
                              ? const Icon(Icons.check, color: Colors.white, size: 18)
                              : null,
                        ),
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 20),

                  // Icône
                  const Text('ICONE', style: TextStyle(color: Color(0xFF888888), fontSize: 11, fontWeight: FontWeight.w600, letterSpacing: 0.8)),
                  const SizedBox(height: 10),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: _kIcons.map((entry) {
                      final (icon, key) = entry;
                      final isSelected = selectedIcon == key;
                      return GestureDetector(
                        onTap: () => setState(() => selectedIcon = key),
                        child: Container(
                          width: 44,
                          height: 44,
                          decoration: BoxDecoration(
                            color: isSelected
                                ? const Color(0xFF1D4ED8).withValues(alpha: 0.2)
                                : const Color(0xFF343434),
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(
                              color: isSelected
                                  ? const Color(0xFF1D4ED8)
                                  : const Color(0xFF444444),
                            ),
                          ),
                          child: Icon(icon, size: 20, color: isSelected ? const Color(0xFF1D4ED8) : const Color(0xFF888888)),
                        ),
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 20),

                  // Aperçu
                  const Text('APERÇU', style: TextStyle(color: Color(0xFF888888), fontSize: 11, fontWeight: FontWeight.w600, letterSpacing: 0.8)),
                  const SizedBox(height: 10),
                  Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: const Color(0xFF343434),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: const Color(0xFF444444)),
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 48,
                          height: 48,
                          decoration: BoxDecoration(
                            color: color,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Icon(
                            _kIcons.firstWhere((e) => e.$2 == selectedIcon, orElse: () => _kIcons.first).$1,
                            color: Colors.white,
                            size: 24,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              nameCtrl.text.isEmpty ? 'Nom type' : nameCtrl.text,
                              style: const TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.w600),
                            ),
                            const Text('Apperçu', style: TextStyle(color: Color(0xFF888888), fontSize: 12)),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              style: TextButton.styleFrom(foregroundColor: Colors.white),
              child: const Text('Annuler'),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(minimumSize: const Size(100, 40)),
              onPressed: () async {
                if (!formKey.currentState!.validate()) return;
                try {
                  if (isEdit) {
                    await ref.read(assetTypeNotifierProvider.notifier).updateAssetType(
                          assetType.id,
                          name: nameCtrl.text.trim(),
                          iconKey: selectedIcon,
                          colorKey: selectedColor,
                        );
                  } else {
                    await ref.read(assetTypeNotifierProvider.notifier).createAssetType(
                          name: nameCtrl.text.trim(),
                          iconKey: selectedIcon,
                          colorKey: selectedColor,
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
        );
      },
    ),
  );
}

void _showDeleteDialog(
    BuildContext context, WidgetRef ref, AssetType assetType) {
  showDialog(
    context: context,
    builder: (ctx) => AlertDialog(
      backgroundColor: const Color(0xFF2D2D2D),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      title: Text(
        'Supprimer le type',
        style:
            GoogleFonts.syne(color: Colors.white, fontWeight: FontWeight.w700),
      ),
      content: Text(
        'Êtes-vous sûr de vouloir supprimer "${assetType.name}" ? Cette action est irréversible.',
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
            await ref
                .read(assetTypeNotifierProvider.notifier)
                .deleteAssetType(assetType.id);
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
  final bool required;

  const _DialogField({
    required this.ctrl,
    required this.label,
    required this.hint,
    this.required = false,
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
          style: const TextStyle(color: Colors.white, fontSize: 14),
          decoration: InputDecoration(hintText: hint),
          validator: required
              ? (v) => v == null || v.isEmpty ? '$label requis' : null
              : null,
        ),
      ],
    );
  }
}

IconData _iconFromKey(String key) {
  return _kIcons.firstWhere(
    (e) => e.$2 == key,
    orElse: () => _kIcons.first,
  ).$1;
}