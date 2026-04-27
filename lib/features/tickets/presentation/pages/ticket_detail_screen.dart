import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../notifiers/ticket_detail_notifier.dart';
import '../../../users/presentation/notifiers/user_notifier.dart';
import '../../domain/entities/ticket.dart';
import '../../../assets/presentation/notifiers/asset_notifier.dart';

const _kStatuses = [
  ('OPEN', 'Ouvert', Color(0xFF1D4ED8)),
  ('IN_PROGRESS', 'En cours', Color(0xFFEA580C)),
  ('RESOLVED', 'Résolu', Color(0xFF16A34A)),
  ('CLOSED', 'Fermé', Color(0xFF475569)),
];

const _kPriorities = [
  ('LOW', 'Faible', Color(0xFF475569)),
  ('MEDIUM', 'Moyen', Color(0xFF1D4ED8)),
  ('HIGH', 'Élevé', Color(0xFFDC2626)),
];

const _kTypes = [
  ('INCIDENT', 'Incident'),
  ('REQUEST', 'Demande'),
];

String _formatDate(DateTime date) {
  return '${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}/${date.year} ${date.hour.toString().padLeft(2, '0')}:${date.minute.toString().padLeft(2, '0')}';
}

class TicketDetailPage extends ConsumerWidget {
  final int ticketId;
  const TicketDetailPage({super.key, required this.ticketId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ticketState = ref.watch(ticketDetailNotifierProvider(ticketId));

    return Scaffold(
      backgroundColor: const Color(0xFF222222),
      body: ticketState.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(
          child: Text(e.toString(), style: const TextStyle(color: Colors.redAccent)),
        ),
        data: (ticket) => _TicketDetailContent(ticket: ticket, ticketId: ticketId),
      ),
    );
  }
}

class _TicketDetailContent extends ConsumerWidget {
  final Ticket ticket;
  final int ticketId;
  const _TicketDetailContent({required this.ticket, required this.ticketId});
  
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final users = ref.watch(userNotifierProvider).valueOrNull ?? [];
    final technicians = users.where((u) => u.role == 'TECHNICIAN' || u.role == 'ADMIN').toList();
    final assets = ref.watch(assetNotifierProvider).valueOrNull ?? [];

    final statusInfo = _kStatuses.firstWhere(
      (s) => s.$1 == ticket.status,
      orElse: () => ('', ticket.status, const Color(0xFF888888)),
    );
    final priorityInfo = _kPriorities.firstWhere(
      (p) => p.$1 == ticket.priority,
      orElse: () => ('', ticket.priority, const Color(0xFF888888)),
    );

    return SingleChildScrollView(
      padding: const EdgeInsets.all(32),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Top bar
          Row(
            children: [
              IconButton(
                icon: const Icon(LucideIcons.arrowLeft, color: Colors.white),
                onPressed: () => context.pop(),
              ),
              const SizedBox(width: 8),
              Text(
                'Fiche ticket',
                style: GoogleFonts.syne(
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                ),
              ),
            ],
          ),
          const SizedBox(height: 32),

          // Header card
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: const Color(0xFF2D2D2D),
              borderRadius: BorderRadius.circular(15),
              border: Border.all(color: const Color(0xFF3D3D3D)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            ticket.reference,
                            style: const TextStyle(
                              color: Color(0xFF1D4ED8),
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              fontFamily: 'monospace',
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            ticket.title,
                            style: GoogleFonts.syne(
                              fontSize: 22,
                              fontWeight: FontWeight.w700,
                              color: Colors.white,
                            ),
                          ),
                          if (ticket.description != null) ...[
                            const SizedBox(height: 8),
                            Text(
                              ticket.description!,
                              style: const TextStyle(color: Color(0xFF888888), fontSize: 14, height: 1.5),
                            ),
                          ],
                        ],
                      ),
                    ),
                    const SizedBox(width: 20),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        // Priorité
                        PopupMenuButton<String>(
                          onSelected: (value) => ref
                              .read(ticketDetailNotifierProvider(ticketId).notifier)
                              .updatePriority(value),
                          color: const Color(0xFF2D2D2D),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                            side: const BorderSide(color: Color(0xFF3D3D3D)),
                          ),
                          itemBuilder: (ctx) => _kPriorities.map((p) {
                            final isSelected = ticket.priority == p.$1;
                            return PopupMenuItem<String>(
                              value: p.$1,
                              child: Row(
                                children: [
                                  Container(
                                    width: 8,
                                    height: 8,
                                    decoration: BoxDecoration(color: p.$3, shape: BoxShape.circle),
                                  ),
                                  const SizedBox(width: 8),
                                  Text(
                                    p.$2,
                                    style: TextStyle(
                                      color: isSelected ? p.$3 : Colors.white,
                                      fontWeight: isSelected ? FontWeight.w700 : FontWeight.normal,
                                      fontSize: 13,
                                    ),
                                  ),
                                  if (isSelected) ...[
                                    const Spacer(),
                                    Icon(Icons.check, size: 14, color: p.$3),
                                  ],
                                ],
                              ),
                            );
                          }).toList(),
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                            decoration: BoxDecoration(
                              color: priorityInfo.$3,
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  priorityInfo.$2,
                                  style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w700),
                                ),
                                const SizedBox(width: 4),
                                const Icon(Icons.keyboard_arrow_down, color: Colors.white, size: 14),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          _kTypes.firstWhere((t) => t.$1 == ticket.type, orElse: () => ('', ticket.type)).$2,
                          style: const TextStyle(color: Color(0xFF888888), fontSize: 12),
                        ),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 20),

                // Statut + date
                Row(
                  children: [
                    PopupMenuButton<String>(
                      onSelected: (value) => ref
                          .read(ticketDetailNotifierProvider(ticketId).notifier)
                          .updateStatus(value),
                      color: const Color(0xFF2D2D2D),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                        side: const BorderSide(color: Color(0xFF3D3D3D)),
                      ),
                      itemBuilder: (ctx) => _kStatuses.map((s) {
                        final isSelected = ticket.status == s.$1;
                        return PopupMenuItem<String>(
                          value: s.$1,
                          child: Row(
                            children: [
                              Container(
                                width: 8,
                                height: 8,
                                decoration: BoxDecoration(color: s.$3, shape: BoxShape.circle),
                              ),
                              const SizedBox(width: 8),
                              Text(
                                s.$2,
                                style: TextStyle(
                                  color: isSelected ? s.$3 : Colors.white,
                                  fontWeight: isSelected ? FontWeight.w700 : FontWeight.normal,
                                  fontSize: 13,
                                ),
                              ),
                              if (isSelected) ...[
                                const Spacer(),
                                Icon(Icons.check, size: 14, color: s.$3),
                              ],
                            ],
                          ),
                        );
                      }).toList(),
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                        decoration: BoxDecoration(
                          color: statusInfo.$3.withValues(alpha: 0.15),
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(color: statusInfo.$3.withValues(alpha: 0.4)),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              statusInfo.$2,
                              style: TextStyle(
                                color: statusInfo.$3,
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            const SizedBox(width: 4),
                            Icon(Icons.keyboard_arrow_down, color: statusInfo.$3, size: 14),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Text(
                      'Ouvert le ${_formatDate(ticket.createdAt)}',
                      style: const TextStyle(color: Color(0xFF888888), fontSize: 12),
                    ),
                    if (ticket.resolvedAt != null) ...[
                      const SizedBox(width: 12),
                      Text(
                        'Résolu le ${_formatDate(ticket.resolvedAt!)}',
                        style: const TextStyle(color: Color(0xFF16A34A), fontSize: 12),
                      ),
                    ],
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),

          // Deux colonnes
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Colonne gauche
              Expanded(
                child: Column(
                  children: [
                    // Matériel concerné
                    _SectionCard(
                      title: 'MATÉRIEL CONCERNÉ',
                      icon: LucideIcons.monitor,
                      child: Row(
                        children: [
                          Expanded(
                            child: ticket.asset != null
                                ? _AssetCard(asset: ticket.asset!)
                                : const Text('Aucun asset associé',
                                    style: TextStyle(color: Color(0xFF888888), fontSize: 13)),
                          ),
                          TextButton(
                            onPressed: () => _showChangeAssetDialog(context, ref, ticket, assets, ticketId),
                            child: const Text('Changer', style: TextStyle(color: Color(0xFF1D4ED8), fontSize: 13)),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),

                    // Technicien assigné
                    _SectionCard(
                      title: 'TECHNICIEN ASSIGNÉ',
                      icon: LucideIcons.userCheck,
                      child: _AssigneeCard(
                        ticket: ticket,
                        technicians: technicians,
                        ticketId: ticketId,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 20),

              // Colonne droite — Actions/commentaires
              Expanded(
                child: _SectionCard(
                  title: 'ACTIONS',
                  icon: LucideIcons.messageSquare,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (ticket.comments == null || ticket.comments!.isEmpty)
                        const Padding(
                          padding: EdgeInsets.only(bottom: 16),
                          child: Text('Aucune action pour ce ticket',
                              style: TextStyle(color: Color(0xFF888888), fontSize: 13)),
                        )
                      else
                        ...ticket.comments!.map((c) => _CommentRow(comment: c)),
                      // Bouton ajouter action
                      ElevatedButton.icon(
                        onPressed: () => _showAddCommentDialog(context, ref, ticketId),
                        icon: const Icon(LucideIcons.plus, size: 14),
                        label: const Text('Ajouter une action'),
                        style: ElevatedButton.styleFrom(
                          minimumSize: const Size(double.infinity, 42),
                          backgroundColor: const Color(0xFF343434),
                          foregroundColor: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _SectionCard extends StatelessWidget {
  final String title;
  final IconData icon;
  final Widget child;

  const _SectionCard({
    required this.title,
    required this.icon,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFF2D2D2D),
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: const Color(0xFF3D3D3D)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, size: 14, color: const Color(0xFF888888)),
              const SizedBox(width: 8),
              Text(
                title,
                style: const TextStyle(
                  color: Color(0xFF888888),
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 0.8,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          const Divider(color: Color(0xFF3D3D3D), height: 1),
          const SizedBox(height: 16),
          child,
        ],
      ),
    );
  }
}

class _AssetCard extends StatelessWidget {
  final TicketAsset asset;
  const _AssetCard({required this.asset});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: const Color(0xFF1D4ED8),
            borderRadius: BorderRadius.circular(10),
          ),
          child: const Icon(Icons.devices, color: Colors.white, size: 20),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                asset.name,
                style: const TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.w600),
              ),
              if (asset.brand != null || asset.model != null)
                Text(
                  [asset.brand, asset.model].whereType<String>().join(' · '),
                  style: const TextStyle(color: Color(0xFF888888), fontSize: 12),
                ),
            ],
          ),
        ),
      ],
    );
  }
}

class _AssigneeCard extends ConsumerWidget {
  final Ticket ticket;
  final List technicians;
  final int ticketId;

  const _AssigneeCard({
    required this.ticket,
    required this.technicians,
    required this.ticketId,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Row(
      children: [
        CircleAvatar(
          radius: 18,
          backgroundColor: const Color(0xFF1D4ED8).withValues(alpha: 0.2),
          child: Text(
            ticket.assignee != null ? ticket.assignee!.firstName[0].toUpperCase() : '?',
            style: const TextStyle(color: Color(0xFF1D4ED8), fontWeight: FontWeight.w700),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                ticket.assignee?.fullName ?? 'Non assigné',
                style: const TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.w600),
              ),
              if (ticket.assignee != null)
                Text(
                  ticket.assignee!.email,
                  style: const TextStyle(color: Color(0xFF888888), fontSize: 12),
                ),
            ],
          ),
        ),
        TextButton(
          onPressed: () => _showReassignDialog(context, ref, ticket, technicians, ticketId),
          child: const Text('Réassigner', style: TextStyle(color: Color(0xFF1D4ED8), fontSize: 13)),
        ),
      ],
    );
  }
}

void _showReassignDialog(
  BuildContext context,
  WidgetRef ref,
  Ticket ticket,
  List technicians,
  int ticketId,
) {
  int? selectedId = ticket.assignee?.id;

  showDialog(
    context: context,
    builder: (ctx) => StatefulBuilder(
      builder: (ctx, setState) => AlertDialog(
        backgroundColor: const Color(0xFF2D2D2D),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Text(
          'Réassigner le ticket',
          style: GoogleFonts.syne(color: Colors.white, fontWeight: FontWeight.w700),
        ),
        content: SizedBox(
          width: 360,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            decoration: BoxDecoration(
              color: const Color(0xFF343434),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: const Color(0xFF444444)),
            ),
            child: DropdownButtonHideUnderline(
              child: DropdownButton<int?>(
                value: selectedId,
                isExpanded: true,
                dropdownColor: const Color(0xFF343434),
                style: const TextStyle(color: Colors.white, fontSize: 14),
                items: [
                  const DropdownMenuItem(value: null, child: Text('Non assigné')),
                  ...technicians.map<DropdownMenuItem<int>>((u) =>
                    DropdownMenuItem(value: u.id as int, child: Text(u.fullName as String)),
                  ),
                ],
                onChanged: (v) => setState(() => selectedId = v),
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
              await ref
                  .read(ticketDetailNotifierProvider(ticketId).notifier)
                  .updateAssignee(selectedId);
              if (ctx.mounted) Navigator.pop(ctx);
            },
            child: const Text('Confirmer'),
          ),
        ],
      ),
    ),
  );
}

class _CommentRow extends StatelessWidget {
  final dynamic comment;
  const _CommentRow({required this.comment});

  @override
  Widget build(BuildContext context) {
    final author = comment['author'] as Map<String, dynamic>;
    final firstName = author['firstName'] as String;
    final lastName = author['lastName'] as String;
    final content = comment['content'] as String;
    final createdAt = DateTime.parse(comment['createdAt'] as String);

    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            radius: 16,
            backgroundColor: const Color(0xFF1D4ED8).withValues(alpha: 0.2),
            child: Text(
              firstName[0].toUpperCase(),
              style: const TextStyle(
                color: Color(0xFF1D4ED8),
                fontSize: 12,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      '$firstName $lastName',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Text(
                      _formatDate(createdAt),
                      style: const TextStyle(color: Color(0xFF888888), fontSize: 11),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: const Color(0xFF343434),
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: const Color(0xFF444444)),
                  ),
                  child: Text(
                    content,
                    style: const TextStyle(color: Color(0xFFB2B2B2), fontSize: 13, height: 1.5),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
void _showAddCommentDialog(BuildContext context, WidgetRef ref, int ticketId) {
  final contentCtrl = TextEditingController();

  showDialog(
    context: context,
    builder: (ctx) => AlertDialog(
      backgroundColor: const Color(0xFF2D2D2D),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      title: Text(
        'Ajouter une action',
        style: GoogleFonts.syne(color: Colors.white, fontWeight: FontWeight.w700),
      ),
      content: SizedBox(
        width: 420,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Commentaire', style: TextStyle(color: Color(0xFFB2B2B2), fontSize: 13)),
            const SizedBox(height: 8),
            TextFormField(
              controller: contentCtrl,
              maxLines: 4,
              style: const TextStyle(color: Colors.white, fontSize: 14),
              decoration: const InputDecoration(hintText: 'Décrivez l\'action effectuée...'),
            ),
          ],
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
            if (contentCtrl.text.trim().isEmpty) return;
            await ref
                .read(ticketDetailNotifierProvider(ticketId).notifier)
                .addComment(contentCtrl.text.trim());
            if (ctx.mounted) Navigator.pop(ctx);
          },
          child: const Text('Ajouter'),
        ),
      ],
    ),
  );
}

void _showChangeAssetDialog(
  BuildContext context,
  WidgetRef ref,
  Ticket ticket,
  List assets,
  int ticketId,
) {
  int? selectedAssetId = ticket.asset?.id;

  showDialog(
    context: context,
    builder: (ctx) => StatefulBuilder(
      builder: (ctx, setState) => AlertDialog(
        backgroundColor: const Color(0xFF2D2D2D),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Text(
          'Changer l\'asset',
          style: GoogleFonts.syne(color: Colors.white, fontWeight: FontWeight.w700),
        ),
        content: SizedBox(
          width: 360,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            decoration: BoxDecoration(
              color: const Color(0xFF343434),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: const Color(0xFF444444)),
            ),
            child: DropdownButtonHideUnderline(
              child: DropdownButton<int?>(
                value: selectedAssetId,
                isExpanded: true,
                dropdownColor: const Color(0xFF343434),
                style: const TextStyle(color: Colors.white, fontSize: 14),
                items: [
                  const DropdownMenuItem(value: null, child: Text('Aucun')),
                  ...assets.map<DropdownMenuItem<int>>((a) =>
                    DropdownMenuItem(value: a.id as int, child: Text(a.name as String)),
                  ),
                ],
                onChanged: (v) => setState(() => selectedAssetId = v),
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
              await ref
                  .read(ticketDetailNotifierProvider(ticketId).notifier)
                  .updateAsset(selectedAssetId);
              if (ctx.mounted) Navigator.pop(ctx);
            },
            child: const Text('Confirmer'),
          ),
        ],
      ),
    ),
  );
}