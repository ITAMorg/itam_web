import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:go_router/go_router.dart';
import '../notifiers/asset_notifier.dart';
import '../../../asset_types/presentation/notifiers/asset_type_notifier.dart';
import '../../../suppliers/presentation/notifiers/supplier_notifier.dart';
import '../../../sectors/presentation/notifiers/location_notifier.dart';
import '../../domain/entities/asset.dart';

// Providers locaux pour les filtres
final _searchProvider = StateProvider<String>((ref) => '');
final _statusFilterProvider = StateProvider<String?>((ref) => null);
final _typeFilterProvider = StateProvider<int?>((ref) => null);
final _supplierFilterProvider = StateProvider<int?>((ref) => null);
final _locationFilterProvider = StateProvider<int?>((ref) => null);

const _kStatuses = [
  ('IN_SERVICE', 'En service', Color(0xFF16A34A)),
  ('BROKEN', 'En panne', Color(0xFFDC2626)),
  ('MAINTENANCE', 'Maintenance', Color(0xFFEA580C)),
  ('IN_STOCK', 'En stock', Color(0xFF475569)),
];

class AssetsPage extends ConsumerWidget {
  const AssetsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final assetsState = ref.watch(assetNotifierProvider);
    final assetTypes = ref.watch(assetTypeNotifierProvider).valueOrNull ?? [];
    final suppliers = ref.watch(supplierNotifierProvider).valueOrNull ?? [];
    final locations = ref.watch(locationNotifierProvider).valueOrNull ?? [];

    final search = ref.watch(_searchProvider);
    final statusFilter = ref.watch(_statusFilterProvider);
    final typeFilter = ref.watch(_typeFilterProvider);
    final supplierFilter = ref.watch(_supplierFilterProvider);
    final locationFilter = ref.watch(_locationFilterProvider);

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
                    'Assets',
                    style: GoogleFonts.syne(
                      fontSize: 24,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 4),
                  assetsState.when(
                    data: (assets) => Text(
                      '${assets.length} asset${assets.length > 1 ? 's' : ''}',
                      style: const TextStyle(color: Color(0xFF888888), fontSize: 13),
                    ),
                    loading: () => const SizedBox.shrink(),
                    error: (_, __) => const SizedBox.shrink(),
                  ),
                ],
              ),
              ElevatedButton.icon(
                onPressed: () => _showAssetDialog(
                  context, ref,
                  assetTypes: assetTypes,
                  suppliers: suppliers,
                  locations: locations,
                ),
                icon: const Icon(LucideIcons.plus, size: 16),
                label: const Text('Nouvel asset'),
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size(0, 44),
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),

          // Recherche + filtres
          Row(
            children: [
              Expanded(
                child: TextFormField(
                  style: const TextStyle(color: Colors.white, fontSize: 14),
                  decoration: const InputDecoration(
                    hintText: 'Rechercher par nom, marque, modèle, n° série...',
                    prefixIcon: Icon(LucideIcons.search, size: 16, color: Color(0xFF888888)),
                    contentPadding: EdgeInsets.symmetric(vertical: 12),
                  ),
                  onChanged: (v) => ref.read(_searchProvider.notifier).state = v,
                ),
              ),
              const SizedBox(width: 12),
              _FilterDropdown<String?>(
                value: statusFilter,
                hint: 'Statut',
                items: [
                  const DropdownMenuItem(value: null, child: Text('Tous les statuts')),
                  ..._kStatuses.map((s) => DropdownMenuItem(value: s.$1, child: Text(s.$2))),
                ],
                onChanged: (v) => ref.read(_statusFilterProvider.notifier).state = v,
              ),
              const SizedBox(width: 12),
              _FilterDropdown<int?>(
                value: typeFilter,
                hint: 'Type',
                items: [
                  const DropdownMenuItem(value: null, child: Text('Tous les types')),
                  ...assetTypes.map((t) => DropdownMenuItem(value: t.id, child: Text(t.name))),
                ],
                onChanged: (v) => ref.read(_typeFilterProvider.notifier).state = v,
              ),
              const SizedBox(width: 12),
              _FilterDropdown<int?>(
                value: supplierFilter,
                hint: 'Fournisseur',
                items: [
                  const DropdownMenuItem(value: null, child: Text('Tous les fournisseurs')),
                  ...suppliers.map((s) => DropdownMenuItem(value: s.id, child: Text(s.name))),
                ],
                onChanged: (v) => ref.read(_supplierFilterProvider.notifier).state = v,
              ),
              const SizedBox(width: 12),
              _FilterDropdown<int?>(
                value: locationFilter,
                hint: 'Secteur',
                items: [
                  const DropdownMenuItem(value: null, child: Text('Tous les secteurs')),
                  ...locations.map((l) => DropdownMenuItem(value: l.id, child: Text(l.name))),
                ],
                onChanged: (v) => ref.read(_locationFilterProvider.notifier).state = v,
              ),
            ],
          ),
          const SizedBox(height: 24),

          // Liste
          Expanded(
            child: assetsState.when(
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (e, _) => Center(
                child: Text(e.toString(), style: const TextStyle(color: Colors.redAccent)),
              ),
              data: (assets) {
                final filtered = assets.where((a) {
                  final matchSearch = search.isEmpty ||
                      a.name.toLowerCase().contains(search.toLowerCase()) ||
                      (a.brand?.toLowerCase().contains(search.toLowerCase()) ?? false) ||
                      (a.model?.toLowerCase().contains(search.toLowerCase()) ?? false) ||
                      (a.serialNumber?.toLowerCase().contains(search.toLowerCase()) ?? false);
                  final matchStatus = statusFilter == null || a.status == statusFilter;
                  final matchType = typeFilter == null || a.type.id == typeFilter;
                  final matchSupplier = supplierFilter == null || a.supplier?.id == supplierFilter;
                  final matchLocation = locationFilter == null || a.location?.id == locationFilter;
                  return matchSearch && matchStatus && matchType && matchSupplier && matchLocation;
                }).toList();

                if (filtered.isEmpty) {
                  return const Center(
                    child: Text('Aucun asset trouvé', style: TextStyle(color: Color(0xFF888888))),
                  );
                }

                return _AssetTable(
                  assets: filtered,
                  assetTypes: assetTypes,
                  suppliers: suppliers,
                  locations: locations,
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _FilterDropdown<T> extends StatelessWidget {
  final T value;
  final String hint;
  final List<DropdownMenuItem<T>> items;
  final ValueChanged<T?> onChanged;

  const _FilterDropdown({
    required this.value,
    required this.hint,
    required this.items,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 46,
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: const Color(0xFF343434),
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: const Color(0xFFB2B2B2).withValues(alpha: 0.5)),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<T>(
          value: value,
          hint: Text(hint, style: const TextStyle(color: Color(0xFF888888), fontSize: 13)),
          dropdownColor: const Color(0xFF343434),
          style: const TextStyle(color: Colors.white, fontSize: 13),
          icon: const Icon(LucideIcons.chevronsUpDown, size: 14, color: Color(0xFF888888)),
          items: items,
          onChanged: onChanged,
        ),
      ),
    );
  }
}

class _AssetTable extends ConsumerWidget {
  final List<Asset> assets;
  final List assetTypes;
  final List suppliers;
  final List locations;

  const _AssetTable({
    required this.assets,
    required this.assetTypes,
    required this.suppliers,
    required this.locations,
  });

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
                SizedBox(width: 44, child: _TableHeader('')),
                SizedBox(width: 12),
                Expanded(flex: 3, child: _TableHeader('Nom')),
                Expanded(flex: 2, child: _TableHeader('Statut')),
                Expanded(flex: 2, child: _TableHeader('Type')),
                Expanded(flex: 2, child: _TableHeader('Secteur')),
                Expanded(flex: 2, child: _TableHeader('Fournisseur')),
                SizedBox(width: 80, child: _TableHeader('Actions')),
              ],
            ),
          ),
          const Divider(color: Color(0xFF3D3D3D), height: 1),
          Expanded(
            child: ListView.separated(
              itemCount: assets.length,
              separatorBuilder: (_, __) => const Divider(color: Color(0xFF3D3D3D), height: 1),
              itemBuilder: (context, index) => _AssetRow(
                asset: assets[index],
                assetTypes: assetTypes,
                suppliers: suppliers,
                locations: locations,
              ),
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

class _AssetRow extends ConsumerWidget {
  final Asset asset;
  final List assetTypes;
  final List suppliers;
  final List locations;

  const _AssetRow({
    required this.asset,
    required this.assetTypes,
    required this.suppliers,
    required this.locations,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final typeColor = Color(int.parse('FF${asset.type.colorKey}', radix: 16));
    final statusInfo = _kStatuses.firstWhere(
      (s) => s.$1 == asset.status,
      orElse: () => ('', asset.status, const Color(0xFF888888)),
    );

    return InkWell(
      onTap: () => context.push('/assets/${asset.id}'),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        child: Row(
          children: [
          // Icône type
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: typeColor,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(
                _iconFromKey(asset.type.iconKey),
                color: Colors.white,
                size: 20,
              ),
            ),
            const SizedBox(width: 12),

            // Nom + modèle
            Expanded(
              flex: 3,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    asset.name,
                    style: const TextStyle(color: Colors.white, fontSize: 13, fontWeight: FontWeight.w500),
                  ),
                  if (asset.brand != null || asset.model != null)
                    Text(
                      [asset.brand, asset.model].whereType<String>().join(' '),
                      style: const TextStyle(color: Color(0xFF888888), fontSize: 11),
                    ),
                ],
              ),
            ),

            // Statut
            Expanded(
              flex: 2,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: statusInfo.$3.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: statusInfo.$3.withValues(alpha: 0.4)),
                ),
                child: Text(
                  statusInfo.$2,
                  style: TextStyle(color: statusInfo.$3, fontSize: 11, fontWeight: FontWeight.w600),
                ),
              ),
            ),

            // Type
            Expanded(
              flex: 2,
              child: Text(
                asset.type.name,
                style: const TextStyle(color: Color(0xFFB2B2B2), fontSize: 13),
              ),
            ),

            // Secteur
            Expanded(
              flex: 2,
              child: Text(
                asset.location?.name ?? '—',
                style: const TextStyle(color: Color(0xFF888888), fontSize: 13),
              ),
            ),

            // Fournisseur
            Expanded(
              flex: 2,
              child: Text(
                asset.supplier?.name ?? '—',
                style: const TextStyle(color: Color(0xFF888888), fontSize: 13),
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
                    onPressed: () => _showAssetDialog(
                      context, ref,
                      asset: asset,
                      assetTypes: assetTypes,
                      suppliers: suppliers,
                      locations: locations,
                    ),
                  ),
                  IconButton(
                    icon: const Icon(LucideIcons.trash2, size: 15, color: Color(0xFF888888)),
                    tooltip: 'Supprimer',
                    onPressed: () => _showDeleteDialog(context, ref, asset),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Dialog création / modification
void _showAssetDialog(
  BuildContext context,
  WidgetRef ref, {
  Asset? asset,
  required List assetTypes,
  required List suppliers,
  required List locations,
}) {
  final isEdit = asset != null;
  final nameCtrl = TextEditingController(text: asset?.name);
  final serialCtrl = TextEditingController(text: asset?.serialNumber);
  final brandCtrl = TextEditingController(text: asset?.brand);
  final modelCtrl = TextEditingController(text: asset?.model);
  final formKey = GlobalKey<FormState>();

  int? selectedTypeId = asset?.type.id ?? (assetTypes.isNotEmpty ? assetTypes.first.id as int : null);
  String selectedStatus = asset?.status ?? 'IN_STOCK';
  int? selectedSupplierId = asset?.supplier?.id;
  int? selectedLocationId = asset?.location?.id;

  showDialog(
    context: context,
    builder: (ctx) => StatefulBuilder(
      builder: (ctx, setState) => AlertDialog(
        backgroundColor: const Color(0xFF2D2D2D),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Text(
          isEdit ? 'Modifier l\'asset' : 'Nouvel asset',
          style: GoogleFonts.syne(color: Colors.white, fontWeight: FontWeight.w700),
        ),
        content: SizedBox(
          width: 500,
          child: Form(
            key: formKey,
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Nom
                  _DialogField(ctrl: nameCtrl, label: 'Nom', hint: 'MacBook Pro 14"', required: true),
                  const SizedBox(height: 16),

                  Row(
                    children: [
                      Expanded(child: _DialogField(ctrl: brandCtrl, label: 'Marque', hint: 'Apple')),
                      const SizedBox(width: 12),
                      Expanded(child: _DialogField(ctrl: modelCtrl, label: 'Modèle', hint: 'MacBook Pro')),
                    ],
                  ),
                  const SizedBox(height: 16),

                  _DialogField(ctrl: serialCtrl, label: 'Numéro de série', hint: 'SN-XXXX-XXXX'),
                  const SizedBox(height: 16),

                  // Type
                  _DropdownField(
                    label: 'Type d\'asset',
                    value: selectedTypeId,
                    items: assetTypes.map<DropdownMenuItem<int>>((t) =>
                      DropdownMenuItem(value: t.id as int, child: Text(t.name as String)),
                    ).toList(),
                    onChanged: (v) => setState(() => selectedTypeId = v),
                  ),
                  const SizedBox(height: 16),

                  // Statut
                  _DropdownField<String>(
                    label: 'Statut',
                    value: selectedStatus,
                    items: _kStatuses.map((s) =>
                      DropdownMenuItem(value: s.$1, child: Text(s.$2)),
                    ).toList(),
                    onChanged: (v) => setState(() => selectedStatus = v ?? 'IN_STOCK'),
                  ),
                  const SizedBox(height: 16),

                  // Fournisseur
                  _DropdownField<int?>(
                    label: 'Fournisseur',
                    value: selectedSupplierId,
                    items: [
                      const DropdownMenuItem(value: null, child: Text('Aucun')),
                      ...suppliers.map<DropdownMenuItem<int>>((s) =>
                        DropdownMenuItem(value: s.id as int, child: Text(s.name as String)),
                      ),
                    ],
                    onChanged: (v) => setState(() => selectedSupplierId = v),
                  ),
                  const SizedBox(height: 16),

                  // Secteur
                  _DropdownField<int?>(
                    label: 'Secteur',
                    value: selectedLocationId,
                    items: [
                      const DropdownMenuItem(value: null, child: Text('Aucun')),
                      ...locations.map<DropdownMenuItem<int>>((l) =>
                        DropdownMenuItem(value: l.id as int, child: Text(l.name as String)),
                      ),
                    ],
                    onChanged: (v) => setState(() => selectedLocationId = v),
                  ),
                ],
              ),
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
              if (selectedTypeId == null) return;
              try {
                if (isEdit) {
                  await ref.read(assetNotifierProvider.notifier).updateAsset(
                        asset.id,
                        name: nameCtrl.text.trim(),
                        serialNumber: serialCtrl.text.trim().isEmpty ? null : serialCtrl.text.trim(),
                        brand: brandCtrl.text.trim().isEmpty ? null : brandCtrl.text.trim(),
                        model: modelCtrl.text.trim().isEmpty ? null : modelCtrl.text.trim(),
                        status: selectedStatus,
                        typeId: selectedTypeId,
                        supplierId: selectedSupplierId,
                        locationId: selectedLocationId,
                      );
                } else {
                  await ref.read(assetNotifierProvider.notifier).createAsset(
                        name: nameCtrl.text.trim(),
                        serialNumber: serialCtrl.text.trim().isEmpty ? null : serialCtrl.text.trim(),
                        brand: brandCtrl.text.trim().isEmpty ? null : brandCtrl.text.trim(),
                        model: modelCtrl.text.trim().isEmpty ? null : modelCtrl.text.trim(),
                        status: selectedStatus,
                        typeId: selectedTypeId!,
                        supplierId: selectedSupplierId,
                        locationId: selectedLocationId,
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
    ),
  );
}

void _showDeleteDialog(BuildContext context, WidgetRef ref, Asset asset) {
  showDialog(
    context: context,
    builder: (ctx) => AlertDialog(
      backgroundColor: const Color(0xFF2D2D2D),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      title: Text(
        'Supprimer l\'asset',
        style: GoogleFonts.syne(color: Colors.white, fontWeight: FontWeight.w700),
      ),
      content: Text(
        'Êtes-vous sûr de vouloir supprimer "${asset.name}" ? Cette action est irréversible.',
        style: const TextStyle(color: Color(0xFF888888), fontSize: 14),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(ctx),
          style: TextButton.styleFrom(foregroundColor: Colors.white),
          child: const Text('Annuler'),
        ),
        ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.redAccent,
            minimumSize: const Size(100, 40),
          ),
          onPressed: () async {
            await ref.read(assetNotifierProvider.notifier).deleteAsset(asset.id);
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
          validator: required ? (v) => v == null || v.isEmpty ? '$label requis' : null : null,
        ),
      ],
    );
  }
}

class _DropdownField<T> extends StatelessWidget {
  final String label;
  final T value;
  final List<DropdownMenuItem<T>> items;
  final ValueChanged<T?> onChanged;

  const _DropdownField({
    required this.label,
    required this.value,
    required this.items,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(color: Color(0xFFB2B2B2), fontSize: 13)),
        const SizedBox(height: 8),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          decoration: BoxDecoration(
            color: const Color(0xFF343434),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: const Color(0xFF444444)),
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<T>(
              value: value,
              isExpanded: true,
              dropdownColor: const Color(0xFF343434),
              style: const TextStyle(color: Colors.white, fontSize: 14),
              items: items,
              onChanged: onChanged,
            ),
          ),
        ),
      ],
    );
  }
}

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

IconData _iconFromKey(String key) {
  return _kIcons.firstWhere(
    (e) => e.$2 == key,
    orElse: () => _kIcons.first,
  ).$1;
}