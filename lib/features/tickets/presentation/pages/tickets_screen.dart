import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../notifiers/ticket_notifier.dart';
import '../../../users/presentation/notifiers/user_notifier.dart';
import '../../../assets/presentation/notifiers/asset_notifier.dart';
import '../../domain/entities/ticket.dart';

final _searchProvider = StateProvider<String>((ref) => '');
final _statusFilterProvider = StateProvider<String?>((ref) => null);
final _priorityFilterProvider = StateProvider<String?>((ref) => null);
final _assigneeFilterProvider = StateProvider<int?>((ref) => null);

const _kStatuses = [
  ('OPEN', 'Ouvert', Color(0xFF1D4ED8)),
  ('IN_PROGRESS', 'En cours', Color(0xFFEA580C)),
  ('RESOLVED', 'Résolu', Color(0xFF16A34A)),
  ('CLOSED', 'Fermé', Color(0xFF475569)),
];

const _kPriorities = [
  ('LOW', 'Faible', Color(0xFF475569)),
  ('MEDIUM', 'Moyen', Color(0xFF1D4ED8)),
  ('HIGH', 'Élevé', Color(0xFFEA580C)),
  ('CRITICAL', 'Critique', Color(0xFFDC2626)),
];

const _kTypes = [
  ('INCIDENT', 'Incident'),
  ('REQUEST', 'Demande'),
];

class TicketsPage extends ConsumerWidget {
  const TicketsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ticketsState = ref.watch(ticketNotifierProvider);
    final users = ref.watch(userNotifierProvider).valueOrNull ?? [];
    final search = ref.watch(_searchProvider);
    final statusFilter = ref.watch(_statusFilterProvider);
    final priorityFilter = ref.watch(_priorityFilterProvider);
    final assigneeFilter = ref.watch(_assigneeFilterProvider);
    final assets = ref.watch(assetNotifierProvider).valueOrNull ?? [];

    final technicians = users.where((u) =>
        u.role == 'TECHNICIAN' || u.role == 'ADMIN').toList();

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
                    'Tickets',
                    style: GoogleFonts.syne(
                      fontSize: 24,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 4),
                  ticketsState.when(
                    data: (tickets) => Text(
                      '${tickets.length} ticket${tickets.length > 1 ? 's' : ''}',
                      style: const TextStyle(color: Color(0xFF888888), fontSize: 13),
                    ),
                    loading: () => const SizedBox.shrink(),
                    error: (_, __) => const SizedBox.shrink(),
                  ),
                ],
              ),
              ElevatedButton.icon(
                onPressed: () => _showTicketDialog(
                  context, ref,
                  technicians: technicians,
                  assets: assets,
                ),
                icon: const Icon(LucideIcons.plus, size: 16),
                label: const Text('Nouveau ticket'),
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size(0, 44),
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),

          // Filtres
          Row(
            children: [
              Expanded(
                child: TextFormField(
                  style: const TextStyle(color: Colors.white, fontSize: 14),
                  decoration: const InputDecoration(
                    hintText: 'Rechercher par titre ou référence...',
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
              _FilterDropdown<String?>(
                value: priorityFilter,
                hint: 'Priorité',
                items: [
                  const DropdownMenuItem(value: null, child: Text('Toutes les priorités')),
                  ..._kPriorities.map((p) => DropdownMenuItem(value: p.$1, child: Text(p.$2))),
                ],
                onChanged: (v) => ref.read(_priorityFilterProvider.notifier).state = v,
              ),
              const SizedBox(width: 12),
              _FilterDropdown<int?>(
                value: assigneeFilter,
                hint: 'Technicien',
                items: [
                  const DropdownMenuItem(value: null, child: Text('Tous les techniciens')),
                  ...technicians.map((u) => DropdownMenuItem(value: u.id, child: Text(u.fullName))),
                ],
                onChanged: (v) => ref.read(_assigneeFilterProvider.notifier).state = v,
              ),
            ],
          ),
          const SizedBox(height: 24),

          // Liste
          Expanded(
            child: ticketsState.when(
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (e, _) => Center(
                child: Text(e.toString(), style: const TextStyle(color: Colors.redAccent)),
              ),
              data: (tickets) {
                final filtered = tickets.where((t) {
                  final matchSearch = search.isEmpty ||
                      t.title.toLowerCase().contains(search.toLowerCase()) ||
                      t.reference.toLowerCase().contains(search.toLowerCase());
                  final matchStatus = statusFilter == null || t.status == statusFilter;
                  final matchPriority = priorityFilter == null || t.priority == priorityFilter;
                  final matchAssignee = assigneeFilter == null || t.assignee?.id == assigneeFilter;
                  return matchSearch && matchStatus && matchPriority && matchAssignee;
                }).toList()
                  ..sort((a, b) {
                    const statusOrder = ['OPEN', 'IN_PROGRESS', 'ON_HOLD', 'RESOLVED', 'CLOSED'];
                    const priorityOrder = ['CRITICAL', 'HIGH', 'MEDIUM', 'LOW'];
                    final statusCompare = statusOrder.indexOf(a.status).compareTo(statusOrder.indexOf(b.status));
                    if (statusCompare != 0) return statusCompare;
                    return priorityOrder.indexOf(a.priority).compareTo(priorityOrder.indexOf(b.priority));
                  });

                if (filtered.isEmpty) {
                  return const Center(
                    child: Text('Aucun ticket trouvé', style: TextStyle(color: Color(0xFF888888))),
                  );
                }

                return _TicketTable(tickets: filtered, technicians: technicians);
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

class _TicketTable extends ConsumerWidget {
  final List<Ticket> tickets;
  final List technicians;

  const _TicketTable({required this.tickets, required this.technicians});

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
                Expanded(flex: 2, child: _TableHeader('Référence')),
                Expanded(flex: 4, child: _TableHeader('Titre')),
                Expanded(flex: 2, child: _TableHeader('Statut')),
                Expanded(flex: 2, child: _TableHeader('Priorité')),
                Expanded(flex: 2, child: _TableHeader('Assigné à')),
                Expanded(flex: 2, child: _TableHeader('Asset')),
                SizedBox(width: 48, child: _TableHeader('Action')),
              ],
            ),
          ),
          const Divider(color: Color(0xFF3D3D3D), height: 1),
          Expanded(
            child: ListView.separated(
              itemCount: tickets.length,
              separatorBuilder: (_, __) => const Divider(color: Color(0xFF3D3D3D), height: 1),
              itemBuilder: (context, index) => _TicketRow(
                ticket: tickets[index],
                technicians: technicians,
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

class _TicketRow extends ConsumerWidget {
  final Ticket ticket;
  final List technicians;

  const _TicketRow({required this.ticket, required this.technicians});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final statusInfo = _kStatuses.firstWhere(
      (s) => s.$1 == ticket.status,
      orElse: () => ('', ticket.status, const Color(0xFF888888)),
    );
    final priorityInfo = _kPriorities.firstWhere(
      (p) => p.$1 == ticket.priority,
      orElse: () => ('', ticket.priority, const Color(0xFF888888)),
    );

    return InkWell(
      onTap: () => context.push('/tickets/${ticket.id}'),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
        child: Row(
          children: [
            // Référence
            Expanded(
              flex: 2,
              child: Text(
                ticket.reference,
                style: const TextStyle(
                  color: Color(0xFF1D4ED8),
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  fontFamily: 'monospace',
                ),
              ),
            ),

            // Titre + type
            Expanded(
              flex: 4,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    ticket.title,
                    style: const TextStyle(color: Colors.white, fontSize: 13, fontWeight: FontWeight.w500),
                    overflow: TextOverflow.ellipsis,
                  ),
                  Text(
                    _kTypes.firstWhere((t) => t.$1 == ticket.type, orElse: () => ('', ticket.type)).$2,
                    style: const TextStyle(color: Color(0xFF888888), fontSize: 11),
                  ),
                ],
              ),
            ),

            // Statut
            Expanded(
              flex: 2,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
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

            // Priorité
            Expanded(
              flex: 2,
              child: Row(
                children: [
                  Container(
                    width: 8,
                    height: 8,
                    decoration: BoxDecoration(
                      color: priorityInfo.$3,
                      shape: BoxShape.circle,
                    ),
                  ),
                  const SizedBox(width: 6),
                  Text(
                    priorityInfo.$2,
                    style: TextStyle(color: priorityInfo.$3, fontSize: 13),
                  ),
                ],
              ),
            ),

            // Assigné
            Expanded(
              flex: 2,
              child: Text(
                ticket.assignee?.fullName ?? '—',
                style: const TextStyle(color: Color(0xFF888888), fontSize: 13),
                overflow: TextOverflow.ellipsis,
              ),
            ),

            // Asset
            Expanded(
              flex: 2,
              child: Text(
                ticket.asset?.name ?? '—',
                style: const TextStyle(color: Color(0xFF888888), fontSize: 13),
                overflow: TextOverflow.ellipsis,
              ),
            ),

            // Actions
            SizedBox(
              width: 48,
              child: IconButton(
                icon: const Icon(LucideIcons.trash2, size: 15, color: Color(0xFF888888)),
                tooltip: 'Supprimer',
                onPressed: () => _showDeleteDialog(context, ref, ticket),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

void _showTicketDialog(
  BuildContext context,
  WidgetRef ref, {
  Ticket? ticket,
  required List technicians,
  required List assets,
}) {
  final isEdit = ticket != null;
  final titleCtrl = TextEditingController(text: ticket?.title);
  final descCtrl = TextEditingController(text: ticket?.description);
  final formKey = GlobalKey<FormState>();

  String selectedType = ticket?.type ?? 'INCIDENT';
  String selectedPriority = ticket?.priority ?? 'MEDIUM';
  String selectedStatus = ticket?.status ?? 'OPEN';
  int? selectedAssigneeId = ticket?.assignee?.id;
  int? selectedAssetId = ticket?.asset?.id;

  showDialog(
    context: context,
    builder: (ctx) => StatefulBuilder(
      builder: (ctx, setState) => AlertDialog(
        backgroundColor: const Color(0xFF2D2D2D),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Text(
          isEdit ? 'Modifier le ticket' : 'Nouveau ticket',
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
                  // Titre
                  _DialogField(ctrl: titleCtrl, label: 'Titre', hint: 'Écran ne s\'allume plus', required: true),
                  const SizedBox(height: 16),

                  // Description
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('Description', style: TextStyle(color: Color(0xFFB2B2B2), fontSize: 13)),
                      const SizedBox(height: 8),
                      TextFormField(
                        controller: descCtrl,
                        maxLines: 3,
                        style: const TextStyle(color: Colors.white, fontSize: 14),
                        decoration: const InputDecoration(hintText: 'Décrivez le problème...'),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),

                  Row(
                    children: [
                      // Type
                      Expanded(
                        child: _DropdownField<String>(
                          label: 'Type',
                          value: selectedType,
                          items: _kTypes.map((t) =>
                            DropdownMenuItem(value: t.$1, child: Text(t.$2)),
                          ).toList(),
                          onChanged: (v) => setState(() => selectedType = v ?? 'INCIDENT'),
                        ),
                      ),
                      const SizedBox(width: 12),

                      // Priorité
                      Expanded(
                        child: _DropdownField<String>(
                          label: 'Priorité',
                          value: selectedPriority,
                          items: _kPriorities.map((p) =>
                            DropdownMenuItem(value: p.$1, child: Text(p.$2)),
                          ).toList(),
                          onChanged: (v) => setState(() => selectedPriority = v ?? 'MEDIUM'),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),

                  if (isEdit) ...[
                    _DropdownField<String>(
                      label: 'Statut',
                      value: selectedStatus,
                      items: _kStatuses.map((s) =>
                        DropdownMenuItem(value: s.$1, child: Text(s.$2)),
                      ).toList(),
                      onChanged: (v) => setState(() => selectedStatus = v ?? 'OPEN'),
                    ),
                    const SizedBox(height: 16),
                  ],

                  // Assigné
                  _DropdownField<int?>(
                    label: 'Assigné à',
                    value: selectedAssigneeId,
                    items: [
                      const DropdownMenuItem(value: null, child: Text('Non assigné')),
                      ...technicians.map<DropdownMenuItem<int>>((u) =>
                        DropdownMenuItem(value: u.id as int, child: Text(u.fullName as String)),
                      ),
                    ],
                    onChanged: (v) => setState(() => selectedAssigneeId = v),
                  ),

                  // Assets
                  const SizedBox(height: 16),
                  _DropdownField<int?>(
                    label: 'Asset concerné',
                    value: selectedAssetId,
                    items: [
                      const DropdownMenuItem(value: null, child: Text('Aucun')),
                      ...assets.map<DropdownMenuItem<int>>((a) =>
                        DropdownMenuItem(value: a.id as int, child: Text(a.name as String)),
                      ),
                    ],
                    onChanged: (v) => setState(() => selectedAssetId = v),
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
              try {
                if (isEdit) {
                  await ref.read(ticketNotifierProvider.notifier).updateTicket(
                        ticket.id,
                        title: titleCtrl.text.trim(),
                        description: descCtrl.text.trim().isEmpty ? null : descCtrl.text.trim(),
                        status: selectedStatus,
                        priority: selectedPriority,
                        assigneeId: selectedAssigneeId,
                      );
                } else {
                  await ref.read(ticketNotifierProvider.notifier).createTicket(
                        title: titleCtrl.text.trim(),
                        description: descCtrl.text.trim().isEmpty ? null : descCtrl.text.trim(),
                        type: selectedType,
                        priority: selectedPriority,
                        assigneeId: selectedAssigneeId,
                        assetId: selectedAssetId,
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

void _showDeleteDialog(BuildContext context, WidgetRef ref, Ticket ticket) {
  showDialog(
    context: context,
    builder: (ctx) => AlertDialog(
      backgroundColor: const Color(0xFF2D2D2D),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      title: Text(
        'Supprimer le ticket',
        style: GoogleFonts.syne(color: Colors.white, fontWeight: FontWeight.w700),
      ),
      content: Text(
        'Êtes-vous sûr de vouloir supprimer "${ticket.title}" ? Cette action est irréversible.',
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
            await ref.read(ticketNotifierProvider.notifier).deleteTicket(ticket.id);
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