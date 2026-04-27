import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../notifiers/asset_detail_notifier.dart';
import '../../domain/entities/asset.dart';

const _kStatuses = [
  ('IN_SERVICE', 'En service', Color(0xFF16A34A)),
  ('BROKEN', 'En panne', Color(0xFFDC2626)),
  ('MAINTENANCE', 'Maintenance', Color(0xFFEA580C)),
  ('IN_STOCK', 'En stock', Color(0xFF475569)),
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

IconData _iconFromKey(String key) {
  return _kIcons.firstWhere(
    (e) => e.$2 == key,
    orElse: () => _kIcons.first,
  ).$1;
}

class AssetDetailPage extends ConsumerWidget {
  final int assetId;
  const AssetDetailPage({super.key, required this.assetId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final assetState = ref.watch(assetDetailNotifierProvider(assetId));

    return Scaffold(
      backgroundColor: const Color(0xFF222222),
      body: assetState.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(
          child: Text(e.toString(), style: const TextStyle(color: Colors.redAccent)),
        ),
        data: (asset) => _AssetDetailContent(asset: asset),
      ),
    );
  }
}

class _AssetDetailContent extends StatelessWidget {
  final Asset asset;
  const _AssetDetailContent({required this.asset});

  @override
  Widget build(BuildContext context) {
    final typeColor = Color(int.parse('FF${asset.type.colorKey}', radix: 16));
    final statusInfo = _kStatuses.firstWhere(
      (s) => s.$1 == asset.status,
      orElse: () => ('', asset.status, const Color(0xFF888888)),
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
                'Détail de l\'asset',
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
            child: Row(
              children: [
                Container(
                  width: 64,
                  height: 64,
                  decoration: BoxDecoration(
                    color: typeColor,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Icon(_iconFromKey(asset.type.iconKey), color: Colors.white, size: 30),
                ),
                const SizedBox(width: 20),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        asset.name,
                        style: GoogleFonts.syne(
                          fontSize: 22,
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                        ),
                      ),
                      if (asset.brand != null || asset.model != null)
                        Text(
                          [asset.brand, asset.model].whereType<String>().join(' · '),
                          style: const TextStyle(color: Color(0xFF888888), fontSize: 14),
                        ),
                      const SizedBox(height: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                        decoration: BoxDecoration(
                          color: statusInfo.$3.withValues(alpha: 0.15),
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(color: statusInfo.$3.withValues(alpha: 0.4)),
                        ),
                        child: Text(
                          statusInfo.$2,
                          style: TextStyle(color: statusInfo.$3, fontSize: 12, fontWeight: FontWeight.w600),
                        ),
                      ),
                    ],
                  ),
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
                    // Infos générales
                    _SectionCard(
                      title: 'Informations générales',
                      icon: LucideIcons.info,
                      children: [
                        _InfoRow(label: 'Type', value: asset.type.name),
                        _InfoRow(label: 'Marque', value: asset.brand ?? '—'),
                        _InfoRow(label: 'Modèle', value: asset.model ?? '—'),
                        _InfoRow(label: 'N° de série', value: asset.serialNumber ?? '—'),
                        _InfoRow(label: 'Fournisseur', value: asset.supplier?.name ?? '—'), // ← déplacé ici
                      ],
                    ),
                    const SizedBox(height: 20),

                    // Affectation
                    _SectionCard(
                      title: 'Affectation',
                      icon: LucideIcons.mapPin,
                      children: [
                        _InfoRow(label: 'Secteur', value: asset.location?.name ?? '—'),
                        _InfoRow(label: 'Bâtiment', value: asset.location?.building ?? '—'),
                        _InfoRow(
                          label: 'Étage',
                          value: asset.location != null ? 'Étage ${asset.location!.floor}' : '—',
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),

                    // Dates
                    _SectionCard(
                      title: 'Dates',
                      icon: LucideIcons.calendar,
                      children: [
                        _InfoRow(
                          label: 'Date d\'achat',
                          value: _formatDate(asset.purchaseDate),
                        ),
                        _InfoRow(
                          label: 'Fin de garantie',
                          value: asset.warrantyEnd != null ? _formatDate(asset.warrantyEnd!) : '—',
                        ),
                        _InfoRow(
                          label: 'Créé le',
                          value: _formatDate(asset.createdAt),
                        ),
                        _InfoRow(
                          label: 'Mis à jour le',
                          value: _formatDate(asset.updatedAt),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 20),

              // Colonne droite
              Expanded(
                child: Column(
                  children: [
                    // Tickets
                    _SectionCard(
                      title: '10 derniers tickets',
                      icon: LucideIcons.clipboardList,
                      children: asset.tickets?.isEmpty ?? true
                          ? [
                              const Padding(
                                padding: EdgeInsets.symmetric(vertical: 8),
                                child: Text('Aucun ticket', style: TextStyle(color: Color(0xFF888888), fontSize: 13)),
                              ),
                            ]
                          : asset.tickets!.map((t) => _TicketRow(ticket: t)).toList(),
                    ),
                    const SizedBox(height: 20),

                    // Historique
                    _SectionCard(
                      title: 'Historique',
                      icon: LucideIcons.history,
                      children: asset.history?.isEmpty ?? true
                          ? [
                              const Padding(
                                padding: EdgeInsets.symmetric(vertical: 8),
                                child: Text('Aucun événement', style: TextStyle(color: Color(0xFF888888), fontSize: 13)),
                              ),
                            ]
                          : asset.history!.map((h) => _HistoryRow(event: h)).toList(),
                    ),
                  ],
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
  final List<Widget> children;

  const _SectionCard({
    required this.title,
    required this.icon,
    required this.children,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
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
              Icon(icon, size: 15, color: const Color(0xFF1D4ED8)),
              const SizedBox(width: 8),
              Text(
                title,
                style: GoogleFonts.syne(
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          const Divider(color: Color(0xFF3D3D3D), height: 1),
          const SizedBox(height: 12),
          ...children,
        ],
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final String label;
  final String value;

  const _InfoRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 120,
            child: Text(
              label,
              style: const TextStyle(color: Color(0xFF888888), fontSize: 13),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(color: Colors.white, fontSize: 13, fontWeight: FontWeight.w500),
            ),
          ),
        ],
      ),
    );
  }
}

class _TicketRow extends StatelessWidget {
  final dynamic ticket;
  const _TicketRow({required this.ticket});

  @override
  Widget build(BuildContext context) {
    final statusColor = switch (ticket['status'] as String) {
      'OPEN' => const Color(0xFF1D4ED8),
      'IN_PROGRESS' => const Color(0xFFEA580C),
      'RESOLVED' => const Color(0xFF16A34A),
      'CLOSED' => const Color(0xFF475569),
      _ => const Color(0xFF888888),
    };

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Container(
            width: 8,
            height: 8,
            decoration: BoxDecoration(color: statusColor, shape: BoxShape.circle),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  ticket['title'] as String,
                  style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w500),
                  overflow: TextOverflow.ellipsis,
                ),
                Text(
                  ticket['reference'] as String,
                  style: const TextStyle(color: Color(0xFF888888), fontSize: 11),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
            decoration: BoxDecoration(
              color: statusColor.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              ticket['status'] as String,
              style: TextStyle(color: statusColor, fontSize: 10, fontWeight: FontWeight.w600),
            ),
          ),
        ],
      ),
    );
  }
}

class _HistoryRow extends StatelessWidget {
  final dynamic event;
  const _HistoryRow({required this.event});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 8,
            height: 8,
            margin: const EdgeInsets.only(top: 4),
            decoration: const BoxDecoration(
              color: Color(0xFF1D4ED8),
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  event['event'] as String,
                  style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w600),
                ),
                if (event['note'] != null)
                  Text(
                    event['note'] as String,
                    style: const TextStyle(color: Color(0xFF888888), fontSize: 11),
                  ),
                Text(
                  _formatDate(DateTime.parse(event['createdAt'] as String)),
                  style: const TextStyle(color: Color(0xFF444444), fontSize: 10),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

String _formatDate(DateTime date) {
  return '${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}/${date.year}';
}