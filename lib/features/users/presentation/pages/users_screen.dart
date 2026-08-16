import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../notifiers/user_notifier.dart';
import '../../domain/entities/user.dart';

// Providers locaux pour recherche et filtre
final _searchProvider = StateProvider<String>((ref) => '');
final _roleFilterProvider = StateProvider<String?>((ref) => null);

class UsersPage extends ConsumerWidget {
  const UsersPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final usersState = ref.watch(userNotifierProvider);
    final search = ref.watch(_searchProvider);
    final roleFilter = ref.watch(_roleFilterProvider);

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
                    'Utilisateurs',
                    style: GoogleFonts.syne(
                      fontSize: 24,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 4),
                  usersState.when(
                    data: (users) => Text(
                      '${users.length} utilisateur${users.length > 1 ? 's' : ''}',
                      style: const TextStyle(color: Color(0xFF888888), fontSize: 13),
                    ),
                    loading: () => const SizedBox.shrink(),
                    error: (_, __) => const SizedBox.shrink(),
                  ),
                ],
              ),
              ElevatedButton.icon(
                onPressed: () => _showUserDialog(context, ref),
                icon: const Icon(LucideIcons.userPlus, size: 16),
                label: const Text('Nouvel utilisateur'),
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size(0, 44),
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),

          // Barre recherche + filtres
          Row(
            children: [
              Expanded(
                child: TextFormField(
                  style: const TextStyle(color: Colors.white, fontSize: 14),
                  decoration: const InputDecoration(
                    hintText: 'Rechercher par nom ou email...',
                    prefixIcon: Icon(LucideIcons.search, size: 16, color: Color(0xFF888888)),
                    contentPadding: EdgeInsets.symmetric(vertical: 12),
                  ),
                  onChanged: (v) => ref.read(_searchProvider.notifier).state = v,
                ),
              ),
              const SizedBox(width: 12),
              _RoleFilterDropdown(),
            ],
          ),
          const SizedBox(height: 24),

          // Liste
          Expanded(
            child: usersState.when(
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (e, _) => Center(
                child: Text(e.toString(), style: const TextStyle(color: Colors.redAccent)),
              ),
              data: (users) {
                final filtered = users.where((u) {
                  final matchSearch = search.isEmpty ||
                      u.fullName.toLowerCase().contains(search.toLowerCase()) ||
                      u.email.toLowerCase().contains(search.toLowerCase());
                  final matchRole = roleFilter == null || u.role == roleFilter;
                  return matchSearch && matchRole;
                }).toList();

                if (filtered.isEmpty) {
                  return const Center(
                    child: Text('Aucun utilisateur trouvé', style: TextStyle(color: Color(0xFF888888))),
                  );
                }

                return _UserTable(users: filtered);
              },
            ),
          ),
        ],
      ),
    );
  }
}

// Dropdown filtre rôle
class _RoleFilterDropdown extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selected = ref.watch(_roleFilterProvider);
    final roles = ['ADMIN', 'TECHNICIAN', 'USER'];

    return Container(
      height: 46,
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: const Color(0xFF343434),
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: const Color(0xFFB2B2B2).withValues(alpha: 0.5)),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String?>(
          value: selected,
          hint: const Text('Tous les rôles', style: TextStyle(color: Color(0xFF888888), fontSize: 13)),
          dropdownColor: const Color(0xFF343434),
          style: const TextStyle(color: Colors.white, fontSize: 13),
          icon: const Icon(LucideIcons.chevronsUpDown, size: 14, color: Color(0xFF888888)),
          items: [
            const DropdownMenuItem(value: null, child: Text('Tous les rôles')),
            ...roles.map((r) => DropdownMenuItem(value: r, child: Text(r))),
          ],
          onChanged: (v) => ref.read(_roleFilterProvider.notifier).state = v,
        ),
      ),
    );
  }
}

// Tableau utilisateurs
class _UserTable extends ConsumerWidget {
  final List<User> users;
  const _UserTable({required this.users});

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
          // Header tableau
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
            child: Row(
              children: const [
                Expanded(flex: 3, child: _TableHeader('Nom')),
                Expanded(flex: 3, child: _TableHeader('Email')),
                Expanded(flex: 2, child: _TableHeader('Rôle')),
                Expanded(flex: 2, child: _TableHeader('Statut')),
                SizedBox(width: 80, child: _TableHeader('Actions')),
              ],
            ),
          ),
          const Divider(color: Color(0xFF3D3D3D), height: 1),

          // Rows
          Expanded(
            child: ListView.separated(
              itemCount: users.length,
              separatorBuilder: (_, __) => const Divider(color: Color(0xFF3D3D3D), height: 1),
              itemBuilder: (context, index) => _UserRow(user: users[index]),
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

// Row utilisateur
class _UserRow extends ConsumerWidget {
  final User user;
  const _UserRow({required this.user});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
      child: Row(
        children: [
          // Nom + avatar
          Expanded(
            flex: 3,
            child: Row(
              children: [
                CircleAvatar(
                  radius: 16,
                  backgroundColor: const Color(0xFF1D4ED8).withValues(alpha: 0.2),
                  child: Text(
                    user.firstName[0].toUpperCase(),
                    style: const TextStyle(
                      color: Color(0xFF1D4ED8),
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Text(
                  user.fullName,
                  style: const TextStyle(color: Colors.white, fontSize: 13, fontWeight: FontWeight.w500),
                ),
              ],
            ),
          ),

          // Email
          Expanded(
            flex: 3,
            child: Text(
              user.email,
              style: const TextStyle(color: Color(0xFF888888), fontSize: 13),
            ),
          ),

          // Rôle
          Expanded(
            flex: 2,
            child: _RoleBadge(role: user.role),
          ),

          // Statut
          Expanded(
            flex: 2,
            child: _StatusBadge(isActive: user.isActive),
          ),

          // Actions
          SizedBox(
            width: 80,
            child: Row(
              children: [
                IconButton(
                  icon: const Icon(LucideIcons.pencil, size: 15, color: Color(0xFF888888)),
                  tooltip: 'Modifier',
                  onPressed: () => _showUserDialog(context, ref, user: user),
                ),
                IconButton(
                  icon: const Icon(LucideIcons.trash2, size: 15, color: Color(0xFF888888)),
                  tooltip: 'Supprimer',
                  onPressed: () => _showDeleteDialog(context, ref, user),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _RoleBadge extends StatelessWidget {
  final String role;
  const _RoleBadge({required this.role});

  @override
  Widget build(BuildContext context) {
    final (color, label) = switch (role) {
      'ADMIN' => (const Color(0xFF1D4ED8), 'Admin'),
      'TECHNICIAN' => (const Color(0xFF7C3AED), 'Technicien'),
      _ => (const Color(0xFF888888), 'Utilisateur'),
    };

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color.withValues(alpha: 0.4)),
      ),
      child: Text(
        label,
        style: TextStyle(color: color, fontSize: 11, fontWeight: FontWeight.w600),
      ),
    );
  }
}

class _StatusBadge extends StatelessWidget {
  final bool isActive;
  const _StatusBadge({required this.isActive});

  @override
  Widget build(BuildContext context) {
    final color = isActive ? const Color(0xFF2E7D32) : const Color(0xFF888888);
    final label = isActive ? 'Actif' : 'Inactif';

    return Row(
      children: [
        Container(
          width: 6,
          height: 6,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: 6),
        Text(label, style: TextStyle(color: color, fontSize: 13)),
      ],
    );
  }
}

// Dialog création / modification
void _showUserDialog(BuildContext context, WidgetRef ref, {User? user}) {
  final isEdit = user != null;
  final emailCtrl = TextEditingController(text: user?.email);
  final firstNameCtrl = TextEditingController(text: user?.firstName);
  final lastNameCtrl = TextEditingController(text: user?.lastName);
  final passwordCtrl = TextEditingController();
  final formKey = GlobalKey<FormState>();
  String selectedRole = user?.role ?? 'USER';
  bool? isActive = user?.isActive;

  showDialog(
    context: context,
    builder: (ctx) => StatefulBuilder(
      builder: (ctx, setState) => AlertDialog(
        backgroundColor: const Color(0xFF2D2D2D),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Text(
          isEdit ? 'Modifier l\'utilisateur' : 'Nouvel utilisateur',
          style: GoogleFonts.syne(color: Colors.white, fontWeight: FontWeight.w700),
        ),
        content: SizedBox(
          width: 420,
          child: Form(
            key: formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  children: [
                    Expanded(child: _DialogField(ctrl: firstNameCtrl, label: 'Prénom', hint: 'Jean')),
                    const SizedBox(width: 12),
                    Expanded(child: _DialogField(ctrl: lastNameCtrl, label: 'Nom', hint: 'Dupont')),
                  ],
                ),
                const SizedBox(height: 16),
                _DialogField(ctrl: emailCtrl, label: 'Email', hint: 'jean@entreprise.com'),
                if (!isEdit) ...[
                  const SizedBox(height: 16),
                  _DialogField(ctrl: passwordCtrl, label: 'Mot de passe', hint: '••••••••', obscure: true),
                ],
                const SizedBox(height: 16),
                // Rôle
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Rôle', style: TextStyle(color: Color(0xFFB2B2B2), fontSize: 13)),
                    const SizedBox(height: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      decoration: BoxDecoration(
                        color: const Color(0xFF343434),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: const Color(0xFF444444)),
                      ),
                      child: DropdownButtonHideUnderline(
                        child: DropdownButton<String>(
                          value: selectedRole,
                          isExpanded: true,
                          dropdownColor: const Color(0xFF343434),
                          style: const TextStyle(color: Colors.white, fontSize: 14),
                          items: ['USER', 'TECHNICIAN', 'ADMIN']
                              .map((r) => DropdownMenuItem(value: r, child: Text(r)))
                              .toList(),
                          onChanged: (v) => setState(() => selectedRole = v!),
                        ),
                      ),
                    ),
                  ],
                ),
                if (isEdit) ...[
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Switch(
                        value: isActive ?? true,
                        activeThumbColor: const Color(0xFF1D4ED8),
                        onChanged: (v) => setState(() => isActive = v),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        isActive == true ? 'Compte actif' : 'Compte inactif',
                        style: const TextStyle(color: Color(0xFFB2B2B2), fontSize: 13),
                      ),
                    ],
                  ),
                ],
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
                  await ref.read(userNotifierProvider.notifier).updateUser(
                        user.id,
                        email: emailCtrl.text.trim(),
                        firstName: firstNameCtrl.text.trim(),
                        lastName: lastNameCtrl.text.trim(),
                        role: selectedRole,
                        isActive: isActive,
                      );
                } else {
                  await ref.read(userNotifierProvider.notifier).createUser(
                        email: emailCtrl.text.trim(),
                        password: passwordCtrl.text,
                        firstName: firstNameCtrl.text.trim(),
                        lastName: lastNameCtrl.text.trim(),
                        role: selectedRole,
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

// Dialog suppression
void _showDeleteDialog(BuildContext context, WidgetRef ref, User user) {
  showDialog(
    context: context,
    builder: (ctx) => AlertDialog(
      backgroundColor: const Color(0xFF2D2D2D),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      title: Text(
        'Supprimer l\'utilisateur',
        style: GoogleFonts.syne(color: Colors.white, fontWeight: FontWeight.w700),
      ),
      content: Text(
        'Êtes-vous sûr de vouloir supprimer ${user.fullName} ? Cette action est irréversible.',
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
            await ref.read(userNotifierProvider.notifier).deleteUser(user.id);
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
  final bool obscure;

  const _DialogField({
    required this.ctrl,
    required this.label,
    required this.hint,
    this.obscure = false,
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
          obscureText: obscure,
          style: const TextStyle(color: Colors.white, fontSize: 14),
          decoration: InputDecoration(hintText: hint),
          validator: (v) => v == null || v.isEmpty ? '$label requis' : null,
        ),
      ],
    );
  }
}