import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../notifiers/supplier_notifier.dart';
import '../../domain/entities/supplier.dart';

final _searchProvider = StateProvider<String>((ref) => '');

class SuppliersPage extends ConsumerWidget {
  const SuppliersPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final suppliersState = ref.watch(supplierNotifierProvider);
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
                    'Fournisseurs',
                    style: GoogleFonts.syne(
                      fontSize: 24,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 4),
                  suppliersState.when(
                    data: (suppliers) => Text(
                      '${suppliers.length} fournisseur${suppliers.length > 1 ? 's' : ''}',
                      style: const TextStyle(color: Color(0xFF888888), fontSize: 13),
                    ),
                    loading: () => const SizedBox.shrink(),
                    error: (_, __) => const SizedBox.shrink(),
                  ),
                ],
              ),
              ElevatedButton.icon(
                onPressed: () => _showSupplierDialog(context, ref),
                icon: const Icon(LucideIcons.plus, size: 16),
                label: const Text('Nouveau fournisseur'),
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
            child: suppliersState.when(
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (e, _) => Center(
                child: Text(e.toString(), style: const TextStyle(color: Colors.redAccent)),
              ),
              data: (suppliers) {
                final filtered = suppliers.where((s) {
                  return search.isEmpty ||
                      s.name.toLowerCase().contains(search.toLowerCase());
                }).toList();

                if (filtered.isEmpty) {
                  return const Center(
                    child: Text('Aucun fournisseur trouvé',
                        style: TextStyle(color: Color(0xFF888888))),
                  );
                }

                return _SupplierTable(suppliers: filtered);
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _SupplierTable extends ConsumerWidget {
  final List<Supplier> suppliers;
  const _SupplierTable({required this.suppliers});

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
                Expanded(flex: 3, child: _TableHeader('Email')),
                Expanded(flex: 2, child: _TableHeader('Téléphone')),
                Expanded(flex: 3, child: _TableHeader('Adresse')),
                SizedBox(width: 80, child: _TableHeader('Actions')),
              ],
            ),
          ),
          const Divider(color: Color(0xFF3D3D3D), height: 1),

          // Rows
          Expanded(
            child: ListView.separated(
              itemCount: suppliers.length,
              separatorBuilder: (_, __) =>
                  const Divider(color: Color(0xFF3D3D3D), height: 1),
              itemBuilder: (context, index) =>
                  _SupplierRow(supplier: suppliers[index]),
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

class _SupplierRow extends ConsumerWidget {
  final Supplier supplier;
  const _SupplierRow({required this.supplier});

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
                  child: const Icon(LucideIcons.truck, size: 15, color: Color(0xFF1D4ED8)),
                ),
                const SizedBox(width: 12),
                Text(
                  supplier.name,
                  style: const TextStyle(
                      color: Colors.white, fontSize: 13, fontWeight: FontWeight.w500),
                ),
              ],
            ),
          ),

          // Email
          Expanded(
            flex: 3,
            child: Text(
              supplier.contactEmail ?? '—',
              style: const TextStyle(color: Color(0xFF888888), fontSize: 13),
            ),
          ),

          // Téléphone
          Expanded(
            flex: 2,
            child: Text(
              supplier.contactPhone ?? '—',
              style: const TextStyle(color: Color(0xFF888888), fontSize: 13),
            ),
          ),

          // Adresse
          Expanded(
            flex: 3,
            child: Text(
              supplier.address ?? '—',
              style: const TextStyle(color: Color(0xFF888888), fontSize: 13),
              overflow: TextOverflow.ellipsis,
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
                  onPressed: () => _showSupplierDialog(context, ref, supplier: supplier),
                ),
                IconButton(
                  icon: const Icon(LucideIcons.trash2, size: 15, color: Color(0xFF888888)),
                  tooltip: 'Supprimer',
                  onPressed: () => _showDeleteDialog(context, ref, supplier),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

void _showSupplierDialog(BuildContext context, WidgetRef ref, {Supplier? supplier}) {
  final isEdit = supplier != null;
  final nameCtrl = TextEditingController(text: supplier?.name);
  final emailCtrl = TextEditingController(text: supplier?.contactEmail);
  final phoneCtrl = TextEditingController(text: supplier?.contactPhone);
  final addressCtrl = TextEditingController(text: supplier?.address);
  final formKey = GlobalKey<FormState>();

  showDialog(
    context: context,
    builder: (ctx) => AlertDialog(
      backgroundColor: const Color(0xFF2D2D2D),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      title: Text(
        isEdit ? 'Modifier le fournisseur' : 'Nouveau fournisseur',
        style: GoogleFonts.syne(color: Colors.white, fontWeight: FontWeight.w700),
      ),
      content: SizedBox(
        width: 420,
        child: Form(
          key: formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _DialogField(ctrl: nameCtrl, label: 'Nom', hint: 'Dell Technologies', required: true),
              const SizedBox(height: 16),
              _DialogField(ctrl: emailCtrl, label: 'Email de contact', hint: 'contact@dell.com'),
              const SizedBox(height: 16),
              _DialogField(ctrl: phoneCtrl, label: 'Téléphone', hint: '+33 1 23 45 67 89'),
              const SizedBox(height: 16),
              _DialogField(ctrl: addressCtrl, label: 'Adresse', hint: '1 rue de la Paix, Paris'),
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
                await ref.read(supplierNotifierProvider.notifier).updateSupplier(
                      supplier.id,
                      name: nameCtrl.text.trim(),
                      contactEmail: emailCtrl.text.trim().isEmpty ? null : emailCtrl.text.trim(),
                      contactPhone: phoneCtrl.text.trim().isEmpty ? null : phoneCtrl.text.trim(),
                      address: addressCtrl.text.trim().isEmpty ? null : addressCtrl.text.trim(),
                    );
              } else {
                await ref.read(supplierNotifierProvider.notifier).createSupplier(
                      name: nameCtrl.text.trim(),
                      contactEmail: emailCtrl.text.trim().isEmpty ? null : emailCtrl.text.trim(),
                      contactPhone: phoneCtrl.text.trim().isEmpty ? null : phoneCtrl.text.trim(),
                      address: addressCtrl.text.trim().isEmpty ? null : addressCtrl.text.trim(),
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

void _showDeleteDialog(BuildContext context, WidgetRef ref, Supplier supplier) {
  showDialog(
    context: context,
    builder: (ctx) => AlertDialog(
      backgroundColor: const Color(0xFF2D2D2D),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      title: Text(
        'Supprimer le fournisseur',
        style: GoogleFonts.syne(color: Colors.white, fontWeight: FontWeight.w700),
      ),
      content: Text(
        'Êtes-vous sûr de vouloir supprimer "${supplier.name}" ? Cette action est irréversible.',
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
            await ref.read(supplierNotifierProvider.notifier).deleteSupplier(supplier.id);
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