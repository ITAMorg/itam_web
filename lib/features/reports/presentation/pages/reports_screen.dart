import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:fl_chart/fl_chart.dart';
import '../providers/reports_provider.dart';
import '../../domain/entities/technician_stats.dart';

const _kStatusColors = {
  'IN_SERVICE': Color(0xFF16A34A),
  'BROKEN': Color(0xFFDC2626),
  'MAINTENANCE': Color(0xFFEA580C),
  'IN_STOCK': Color(0xFF475569),
};

const _kStatusLabels = {
  'IN_SERVICE': 'En service',
  'BROKEN': 'En panne',
  'MAINTENANCE': 'Maintenance',
  'IN_STOCK': 'En stock',
};

const _kTypeColors = [
  Color(0xFF1D4ED8),
  Color(0xFF7C3AED),
  Color(0xFF0891B2),
  Color(0xFF059669),
  Color(0xFFD97706),
  Color(0xFFDB2777),
  Color(0xFF65A30D),
  Color(0xFF9333EA),
];

const _kPriorityColors = {
  'LOW': Color(0xFF475569),
  'MEDIUM': Color(0xFF1D4ED8),
  'HIGH': Color(0xFFDC2626),
};

const _kPriorityLabels = {
  'LOW': 'Basse',
  'MEDIUM': 'Moyenne',
  'HIGH': 'Haute',
};

const _kTicketStatusColors = {
  'OPEN': Color(0xFF1D4ED8),
  'IN_PROGRESS': Color(0xFFD97706),
  'RESOLVED': Color(0xFF16A34A),
  'CLOSED': Color(0xFF888888),
};

const _kTicketStatusLabels = {
  'OPEN': 'Ouvert',
  'IN_PROGRESS': 'En cours',
  'RESOLVED': 'Résolu',
  'CLOSED': 'Fermé',
};

class ReportsPage extends ConsumerWidget {
  const ReportsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final statsState = ref.watch(dashboardStatsProvider);

    return SingleChildScrollView(
      padding: const EdgeInsets.all(32),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // En-tête
          Text(
            'Rapports',
            style: GoogleFonts.syne(
              fontSize: 24,
              fontWeight: FontWeight.w700,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 4),
          const Text(
            'Vue d\'ensemble du parc informatique',
            style: TextStyle(color: Color(0xFF888888), fontSize: 13),
          ),
          const SizedBox(height: 32),

          // KPI Cards
          statsState.when(
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (e, _) => Center(
              child: Text(e.toString(),
                  style: const TextStyle(color: Colors.redAccent)),
            ),
            data: (stats) => Row(
              children: [
                Expanded(
                  child: _KpiCard(
                    label: 'Assets total',
                    value: stats.totalAssets,
                    icon: LucideIcons.monitor,
                    iconColor: const Color(0xFF1D4ED8),
                    backgroundColor: const Color(0xFF1D4ED8),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: _KpiCard(
                    label: 'Tickets ouverts',
                    value: stats.openTickets,
                    icon: LucideIcons.ticket,
                    iconColor: const Color(0xFF16A34A),
                    backgroundColor: const Color(0xFF16A34A),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: _KpiCard(
                    label: 'Assets en panne',
                    value: stats.brokenAssets,
                    icon: LucideIcons.alertTriangle,
                    iconColor: const Color(0xFFDC2626),
                    backgroundColor: const Color(0xFFDC2626),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: _KpiCard(
                    label: 'Tickets priorité haute',
                    value: stats.highOpenTickets,
                    icon: LucideIcons.flame,
                    iconColor: const Color(0xFFEA580C),
                    backgroundColor: const Color(0xFFEA580C),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 32),

          // Section Assets
          _SectionPanel(
            title: 'Assets',
            icon: LucideIcons.monitor,
            child: ref.watch(assetStatsProvider).when(
              loading: () => const Center(
                child: Padding(
                  padding: EdgeInsets.all(40),
                  child: CircularProgressIndicator(),
                ),
              ),
              error: (e, _) => Center(
                child: Padding(
                  padding: const EdgeInsets.all(40),
                  child: Text(e.toString(),
                      style: const TextStyle(color: Colors.redAccent)),
                ),
              ),
              data: (assetStats) => Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Camembert statuts
                  Expanded(
                    child: _ChartCard(
                      title: 'Répartition par statut',
                      child: _StatusPieChart(data: assetStats.byStatus),
                    ),
                  ),
                  const SizedBox(width: 16),
                  // Camembert types
                  Expanded(
                    child: _ChartCard(
                      title: 'Répartition par type',
                      child: _TypePieChart(data: assetStats.byType),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 24),
          // Section Tickets
          _SectionPanel(
            title: 'Tickets',
            icon: LucideIcons.ticket,
            child: ref.watch(ticketStatsProvider).when(
              loading: () => const Center(
                child: Padding(
                  padding: EdgeInsets.all(40),
                  child: CircularProgressIndicator(),
                ),
              ),
              error: (e, _) => Center(
                child: Padding(
                  padding: const EdgeInsets.all(40),
                  child: Text(e.toString(),
                      style: const TextStyle(color: Colors.redAccent)),
                ),
              ),
              data: (ticketStats) => Column(
                children: [
                  // Mini KPIs tickets
                  Row(
                    children: [
                      Expanded(
                        child: _MiniKpiCard(
                          label: 'Ouverts ce mois',
                          value: ticketStats.openThisMonth,
                          color: const Color(0xFF1D4ED8),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: _MiniKpiCard(
                          label: 'Résolus ce mois',
                          value: ticketStats.resolvedThisMonth,
                          color: const Color(0xFF16A34A),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: _MiniKpiCard(
                          label: 'Non assignés',
                          value: ticketStats.unassigned,
                          color: const Color(0xFFEA580C),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),

                  // Camembert + liste HIGH
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Camembert priorités
                      Expanded(
                        child: _ChartCard(
                          title: 'Répartition par priorité (ce mois)',
                          child: _PriorityPieChart(data: ticketStats.byPriority),
                        ),
                      ),
                      const SizedBox(width: 16),
                      // Liste tickets HIGH
                      Expanded(
                        child: _ChartCard(
                          title: 'Tickets haute priorité ouverts',
                          child: _HighTicketList(tickets: ticketStats.highOpenTickets),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 24),
          // Section Techniciens
          _SectionPanel(
            title: 'Techniciens',
            icon: LucideIcons.users,
            child: ref.watch(technicianStatsProvider).when(
              loading: () => const Center(
                child: Padding(
                  padding: EdgeInsets.all(40),
                  child: CircularProgressIndicator(),
                ),
              ),
              error: (e, _) => Center(
                child: Padding(
                  padding: const EdgeInsets.all(40),
                  child: Text(e.toString(),
                      style: const TextStyle(color: Colors.redAccent)),
                ),
              ),
              data: (technicians) => _TechnicianList(technicians: technicians),
            ),
          ),
        ],
      ),
    );
  }
}

// ─── Section Panel ────────────────────────────────────────────────────────────

class _SectionPanel extends StatelessWidget {
  final String title;
  final IconData icon;
  final Widget child;

  const _SectionPanel({
    required this.title,
    required this.icon,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF2D2D2D),
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: const Color(0xFF3D3D3D)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(24, 20, 24, 16),
            child: Row(
              children: [
                Icon(icon, size: 18, color: const Color(0xFF1D4ED8)),
                const SizedBox(width: 10),
                Text(
                  title,
                  style: GoogleFonts.syne(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          ),
          const Divider(color: Color(0xFF3D3D3D), height: 1),
          Padding(
            padding: const EdgeInsets.all(24),
            child: child,
          ),
        ],
      ),
    );
  }
}

// ─── Chart Card ───────────────────────────────────────────────────────────────

class _ChartCard extends StatelessWidget {
  final String title;
  final Widget child;

  const _ChartCard({required this.title, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFF343434),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFF3D3D3D)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              color: Color(0xFFB2B2B2),
              fontSize: 13,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 24),
          child,
        ],
      ),
    );
  }
}

// ─── Status Pie Chart ─────────────────────────────────────────────────────────

class _StatusPieChart extends StatefulWidget {
  final List data;

  const _StatusPieChart({required this.data});

  @override
  State<_StatusPieChart> createState() => _StatusPieChartState();
}

class _StatusPieChartState extends State<_StatusPieChart> {
  int? _touchedIndex;

  @override
  Widget build(BuildContext context) {
    final total = widget.data.fold<int>(0, (sum, e) => sum + (e.count as int));

    return Row(
      children: [
        SizedBox(
          height: 160,
          width: 160,
          child: PieChart(
            PieChartData(
              pieTouchData: PieTouchData(
                touchCallback: (event, response) {
                  setState(() {
                    if (response?.touchedSection != null) {
                      _touchedIndex =
                          response!.touchedSection!.touchedSectionIndex;
                    } else {
                      _touchedIndex = null;
                    }
                  });
                },
              ),
              sectionsSpace: 2,
              centerSpaceRadius: 40,
              sections: widget.data.asMap().entries.map((entry) {
                final i = entry.key;
                final e = entry.value;
                final color = _kStatusColors[e.status] ?? const Color(0xFF888888);
                final isTouched = _touchedIndex == i;
                return PieChartSectionData(
                  value: e.count.toDouble(),
                  color: color,
                  radius: isTouched ? 50 : 42,
                  title: '',
                );
              }).toList(),
            ),
          ),
        ),
        const SizedBox(width: 24),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: widget.data.map((e) {
              final color = _kStatusColors[e.status] ?? const Color(0xFF888888);
              final label = _kStatusLabels[e.status] ?? e.status;
              final pct = total > 0 ? (e.count / total * 100).round() : 0;
              return Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Row(
                  children: [
                    Container(
                      width: 10,
                      height: 10,
                      decoration: BoxDecoration(
                        color: color,
                        borderRadius: BorderRadius.circular(3),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        label,
                        style: const TextStyle(
                            color: Color(0xFFB2B2B2), fontSize: 12),
                      ),
                    ),
                    Text(
                      '${e.count} ($pct%)',
                      style: const TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                          fontWeight: FontWeight.w600),
                    ),
                  ],
                ),
              );
            }).toList(),
          ),
        ),
      ],
    );
  }
}

// ─── Type Pie Chart ───────────────────────────────────────────────────────────

class _TypePieChart extends StatefulWidget {
  final List data;

  const _TypePieChart({required this.data});

  @override
  State<_TypePieChart> createState() => _TypePieChartState();
}

class _TypePieChartState extends State<_TypePieChart> {
  int? _touchedIndex;

  @override
  Widget build(BuildContext context) {
    final total = widget.data.fold<int>(0, (sum, e) => sum + (e.count as int));

    return Row(
      children: [
        SizedBox(
          height: 160,
          width: 160,
          child: PieChart(
            PieChartData(
              pieTouchData: PieTouchData(
                touchCallback: (event, response) {
                  setState(() {
                    if (response?.touchedSection != null) {
                      _touchedIndex =
                          response!.touchedSection!.touchedSectionIndex;
                    } else {
                      _touchedIndex = null;
                    }
                  });
                },
              ),
              sectionsSpace: 2,
              centerSpaceRadius: 40,
              sections: widget.data.asMap().entries.map((entry) {
                final i = entry.key;
                final e = entry.value;
                final color = _kTypeColors[i % _kTypeColors.length];
                final isTouched = _touchedIndex == i;
                return PieChartSectionData(
                  value: e.count.toDouble(),
                  color: color,
                  radius: isTouched ? 50 : 42,
                  title: '',
                );
              }).toList(),
            ),
          ),
        ),
        const SizedBox(width: 24),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: widget.data.asMap().entries.map((entry) {
              final i = entry.key;
              final e = entry.value;
              final color = _kTypeColors[i % _kTypeColors.length];
              final pct = total > 0 ? (e.count / total * 100).round() : 0;
              return Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Row(
                  children: [
                    Container(
                      width: 10,
                      height: 10,
                      decoration: BoxDecoration(
                        color: color,
                        borderRadius: BorderRadius.circular(3),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        e.typeName,
                        style: const TextStyle(
                            color: Color(0xFFB2B2B2), fontSize: 12),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    Text(
                      '${e.count} ($pct%)',
                      style: const TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                          fontWeight: FontWeight.w600),
                    ),
                  ],
                ),
              );
            }).toList(),
          ),
        ),
      ],
    );
  }
}

// ─── KPI Card ─────────────────────────────────────────────────────────────────

class _KpiCard extends StatelessWidget {
  final String label;
  final int value;
  final IconData icon;
  final Color iconColor;
  final Color backgroundColor;

  const _KpiCard({
    required this.label,
    required this.value,
    required this.icon,
    required this.iconColor,
    required this.backgroundColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: const Color(0xFF2D2D2D),
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: const Color(0xFF3D3D3D)),
      ),
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: backgroundColor.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: iconColor, size: 22),
          ),
          const SizedBox(width: 16),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                value.toString(),
                style: GoogleFonts.syne(
                  fontSize: 28,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                label,
                style: const TextStyle(color: Color(0xFF888888), fontSize: 12),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// ─── Mini KPI Card ────────────────────────────────────────────────────────────

class _MiniKpiCard extends StatelessWidget {
  final String label;
  final int value;
  final Color color;

  const _MiniKpiCard({
    required this.label,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withValues(alpha: 0.3)),
      ),
      child: Row(
        children: [
          Container(
            width: 4,
            height: 36,
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(width: 14),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                value.toString(),
                style: GoogleFonts.syne(
                  fontSize: 22,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                ),
              ),
              Text(
                label,
                style: const TextStyle(
                  color: Color(0xFF888888),
                  fontSize: 11,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// ─── Priority Pie Chart ───────────────────────────────────────────────────────

class _PriorityPieChart extends StatefulWidget {
  final List data;

  const _PriorityPieChart({required this.data});

  @override
  State<_PriorityPieChart> createState() => _PriorityPieChartState();
}

class _PriorityPieChartState extends State<_PriorityPieChart> {
  int? _touchedIndex;

  @override
  Widget build(BuildContext context) {
    if (widget.data.isEmpty) {
      return const Center(
        child: Padding(
          padding: EdgeInsets.all(24),
          child: Text(
            'Aucun ticket ce mois',
            style: TextStyle(color: Color(0xFF888888), fontSize: 13),
          ),
        ),
      );
    }

    final total = widget.data.fold<int>(0, (sum, e) => sum + (e.count as int));

    return Row(
      children: [
        SizedBox(
          height: 160,
          width: 160,
          child: PieChart(
            PieChartData(
              pieTouchData: PieTouchData(
                touchCallback: (event, response) {
                  setState(() {
                    _touchedIndex = response?.touchedSection?.touchedSectionIndex;
                  });
                },
              ),
              sectionsSpace: 2,
              centerSpaceRadius: 40,
              sections: widget.data.asMap().entries.map((entry) {
                final i = entry.key;
                final e = entry.value;
                final color = _kPriorityColors[e.priority] ?? const Color(0xFF888888);
                final isTouched = _touchedIndex == i;
                return PieChartSectionData(
                  value: e.count.toDouble(),
                  color: color,
                  radius: isTouched ? 50 : 42,
                  title: '',
                );
              }).toList(),
            ),
          ),
        ),
        const SizedBox(width: 24),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: widget.data.map((e) {
              final color = _kPriorityColors[e.priority] ?? const Color(0xFF888888);
              final label = _kPriorityLabels[e.priority] ?? e.priority;
              final pct = total > 0 ? (e.count / total * 100).round() : 0;
              return Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Row(
                  children: [
                    Container(
                      width: 10,
                      height: 10,
                      decoration: BoxDecoration(
                        color: color,
                        borderRadius: BorderRadius.circular(3),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        label,
                        style: const TextStyle(
                            color: Color(0xFFB2B2B2), fontSize: 12),
                      ),
                    ),
                    Text(
                      '${e.count} ($pct%)',
                      style: const TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                          fontWeight: FontWeight.w600),
                    ),
                  ],
                ),
              );
            }).toList(),
          ),
        ),
      ],
    );
  }
}

// ─── High Ticket List ─────────────────────────────────────────────────────────

class _HighTicketList extends StatelessWidget {
  final List tickets;

  const _HighTicketList({required this.tickets});

  @override
  Widget build(BuildContext context) {
    if (tickets.isEmpty) {
      return const Center(
        child: Padding(
          padding: EdgeInsets.all(24),
          child: Text(
            'Aucun ticket haute priorité ouvert',
            style: TextStyle(color: Color(0xFF888888), fontSize: 13),
          ),
        ),
      );
    }

    return Column(
      children: tickets.map((t) {
        final statusColor = _kTicketStatusColors[t.status] ?? const Color(0xFF888888);
        final statusLabel = _kTicketStatusLabels[t.status] ?? t.status;

        return Container(
          margin: const EdgeInsets.only(bottom: 10),
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          decoration: BoxDecoration(
            color: const Color(0xFF2D2D2D),
            borderRadius: BorderRadius.circular(10),
            border: Border(
              left: BorderSide(color: const Color(0xFFEA580C), width: 3),
            ),
          ),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      t.title,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        Text(
                          t.reference,
                          style: const TextStyle(
                              color: Color(0xFF888888), fontSize: 11),
                        ),
                        if (t.assetName != null) ...[
                          const Text(' · ',
                              style: TextStyle(
                                  color: Color(0xFF888888), fontSize: 11)),
                          Text(
                            t.assetName!,
                            style: const TextStyle(
                                color: Color(0xFF888888), fontSize: 11),
                          ),
                        ],
                        const Text(' · ',
                            style: TextStyle(
                                color: Color(0xFF888888), fontSize: 11)),
                        Text(
                          t.assigneeName,
                          style: const TextStyle(
                              color: Color(0xFF888888), fontSize: 11),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: statusColor.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(20),
                  border:
                      Border.all(color: statusColor.withValues(alpha: 0.4)),
                ),
                child: Text(
                  statusLabel,
                  style: TextStyle(
                      color: statusColor,
                      fontSize: 11,
                      fontWeight: FontWeight.w600),
                ),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }
}

// ─── Technician List ──────────────────────────────────────────────────────────

class _TechnicianList extends StatelessWidget {
  final List<TechnicianStat> technicians;

  const _TechnicianList({required this.technicians});

  @override
  Widget build(BuildContext context) {
    if (technicians.isEmpty) {
      return const Center(
        child: Padding(
          padding: EdgeInsets.all(24),
          child: Text(
            'Aucun technicien actif',
            style: TextStyle(color: Color(0xFF888888), fontSize: 13),
          ),
        ),
      );
    }

    return Column(
      children: technicians.map((tech) => _TechnicianRow(tech: tech)).toList(),
    );
  }
}

class _TechnicianRow extends StatelessWidget {
  final TechnicianStat tech;

  const _TechnicianRow({required this.tech});

  @override
  Widget build(BuildContext context) {
    final initials = '${tech.firstName[0]}${tech.lastName[0]}'.toUpperCase();
    final rate = tech.resolutionRate;
    final color = rate >= 0.75
        ? const Color(0xFF16A34A)
        : rate >= 0.4
            ? const Color(0xFFEA580C)
            : const Color(0xFFDC2626);

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: const Color(0xFF2D2D2D),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFF3D3D3D)),
      ),
      child: Row(
        children: [
          // Avatar
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: const Color(0xFF1D4ED8).withValues(alpha: 0.2),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Center(
              child: Text(
                initials,
                style: const TextStyle(
                  color: Color(0xFF1D4ED8),
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
          const SizedBox(width: 14),

          // Nom
          SizedBox(
            width: 160,
            child: Text(
              tech.fullName,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          const SizedBox(width: 24),

          // Barre de progression
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      '${tech.resolvedThisMonth} résolu${tech.resolvedThisMonth > 1 ? 's' : ''} / ${tech.assignedThisMonth} assigné${tech.assignedThisMonth > 1 ? 's' : ''} ce mois',
                      style: const TextStyle(
                        color: Color(0xFF888888),
                        fontSize: 11,
                      ),
                    ),
                    Text(
                      '${(rate * 100).round()}%',
                      style: TextStyle(
                        color: color,
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                ClipRRect(
                  borderRadius: BorderRadius.circular(4),
                  child: LinearProgressIndicator(
                    value: rate,
                    minHeight: 6,
                    backgroundColor: const Color(0xFF3D3D3D),
                    valueColor: AlwaysStoppedAnimation<Color>(color),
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