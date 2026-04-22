import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../../../auth/presentation/notifiers/auth_notifier.dart';

final sidebarCollapsedProvider = StateProvider<bool>((ref) => false);

class DashboardShell extends ConsumerWidget {
  final Widget child;
  const DashboardShell({super.key, required this.child});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isCollapsed = ref.watch(sidebarCollapsedProvider);

    return Scaffold(
      body: Stack(
        children: [
          // Layout principal
          Row(
            children: [
              const _Sidebar(),
              const VerticalDivider(width: 1, color: Color(0xFF3D3D3D)),
              Expanded(child: child),
            ],
          ),

          if (!isCollapsed)
            Positioned(
              left: 231,
              top: 0,
              right: 0,
              bottom: 0,
              child: GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: () {
                  ref.read(sidebarCollapsedProvider.notifier).state = true;
                },
                child: const SizedBox.expand(),
              ),
            ),
        ],
      ),
    );
  }
}

class _Sidebar extends ConsumerWidget {
  const _Sidebar();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isCollapsed = ref.watch(sidebarCollapsedProvider);
    final location = GoRouterState.of(context).matchedLocation;
    final user = ref.watch(authNotifierProvider).valueOrNull;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      curve: Curves.easeInOut,
      width: isCollapsed ? 64 : 230,
      color: const Color(0xFF252525),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            height: 72,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Row(
                mainAxisAlignment: isCollapsed
                    ? MainAxisAlignment.center
                    : MainAxisAlignment.spaceBetween,
                children: [
                  if (!isCollapsed) ...[
                    Row(
                      children: [
                        _LogoIcon(),
                        const SizedBox(width: 10),
                        Text(
                          'ITAM',
                          style: GoogleFonts.syne(
                            fontSize: 20,
                            fontWeight: FontWeight.w800,
                            color: Colors.white,
                            letterSpacing: 1.5,
                          ),
                        ),
                      ],
                    ),
                    _ToggleButton(isCollapsed: isCollapsed),
                  ] else
                    _LogoIcon(),
                ],
              ),
            ),
          ),

          if (isCollapsed)
            Padding(
              padding: const EdgeInsets.only(bottom: 4),
              child: Center(child: _ToggleButton(isCollapsed: isCollapsed)),
            ),

          const Divider(color: Color(0xFF3D3D3D), height: 1),
          const SizedBox(height: 12),

          // Navigation
          _NavItem(
            icon: LucideIcons.barChart2,
            label: 'Rapports',
            path: '/reports',
            isSelected: location.startsWith('/reports'),
            isCollapsed: isCollapsed,
          ),
          _NavItem(
            icon: LucideIcons.monitor,
            label: 'Assets',
            path: '/assets',
            isSelected: location.startsWith('/assets'),
            isCollapsed: isCollapsed,
          ),
          _NavItem(
            icon: LucideIcons.clipboardList,
            label: 'Tickets',
            path: '/tickets',
            isSelected: location.startsWith('/tickets'),
            isCollapsed: isCollapsed,
          ),
          _NavItem(
            icon: LucideIcons.users,
            label: 'Utilisateurs',
            path: '/users',
            isSelected: location.startsWith('/users'),
            isCollapsed: isCollapsed,
          ),
          _NavItem(
            icon: LucideIcons.building2,
            label: 'Secteurs',
            path: '/sectors',
            isSelected: location.startsWith('/sectors'),
            isCollapsed: isCollapsed,
          ),
          _NavItem(
            icon: LucideIcons.tag,
            label: 'Types d\'assets',
            path: '/asset-types',
            isSelected: location.startsWith('/asset-types'),
            isCollapsed: isCollapsed,
          ),
          _NavItem(
            icon: LucideIcons.truck,
            label: 'Fournisseurs',
            path: '/suppliers',
            isSelected: location.startsWith('/suppliers'),
            isCollapsed: isCollapsed,
          ),

          const Spacer(),
          const Divider(color: Color(0xFF3D3D3D), height: 1),

          Padding(
            padding: const EdgeInsets.all(12),
            child: isCollapsed
                ? Column(
                    children: [
                      CircleAvatar(
                        radius: 16,
                        backgroundColor:
                            const Color(0xFF1D4ED8).withValues(alpha: 0.2),
                        child: Text(
                          user?.name.isNotEmpty == true
                              ? user!.name[0].toUpperCase()
                              : 'A',
                          style: const TextStyle(
                            color: Color(0xFF1D4ED8),
                            fontSize: 13,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                      const SizedBox(height: 8),
                      IconButton(
                        icon: const Icon(
                          LucideIcons.logOut,
                          size: 17,
                          color: Color(0xFF888888),
                        ),
                        tooltip: 'Déconnexion',
                        onPressed: () =>
                            ref.read(authNotifierProvider.notifier).logout(),
                      ),
                    ],
                  )
                : Row(
                    children: [
                      CircleAvatar(
                        radius: 16,
                        backgroundColor:
                            const Color(0xFF1D4ED8).withValues(alpha: 0.2),
                        child: Text(
                          user?.name.isNotEmpty == true
                              ? user!.name[0].toUpperCase()
                              : 'A',
                          style: const TextStyle(
                            color: Color(0xFF1D4ED8),
                            fontSize: 13,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              user?.name ?? '',
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                              ),
                              overflow: TextOverflow.ellipsis,
                            ),
                            Text(
                              user?.role ?? '',
                              style: const TextStyle(
                                color: Color(0xFF888888),
                                fontSize: 11,
                              ),
                            ),
                          ],
                        ),
                      ),
                      IconButton(
                        icon: const Icon(
                          LucideIcons.logOut,
                          size: 17,
                          color: Color(0xFF888888),
                        ),
                        tooltip: 'Déconnexion',
                        onPressed: () =>
                            ref.read(authNotifierProvider.notifier).logout(),
                      ),
                    ],
                  ),
          ),
        ],
      ),
    );
  }
}

class _LogoIcon extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 34,
      height: 34,
      decoration: BoxDecoration(
        color: const Color(0xFF1D4ED8),
        borderRadius: BorderRadius.circular(10),
      ),
      child: const Icon(
        LucideIcons.layoutDashboard,
        color: Colors.white,
        size: 17,
      ),
    );
  }
}

class _ToggleButton extends ConsumerWidget {
  final bool isCollapsed;
  const _ToggleButton({required this.isCollapsed});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return IconButton(
      icon: Icon(
        isCollapsed ? LucideIcons.chevronsRight : LucideIcons.chevronsLeft,
        size: 17,
        color: const Color(0xFF888888),
      ),
      tooltip: isCollapsed ? 'Agrandir' : 'Réduire',
      onPressed: () => ref
          .read(sidebarCollapsedProvider.notifier)
          .update((state) => !state),
    );
  }
}

class _NavItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final String path;
  final bool isSelected;
  final bool isCollapsed;

  const _NavItem({
    required this.icon,
    required this.label,
    required this.path,
    required this.isSelected,
    required this.isCollapsed,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      child: Tooltip(
        message: isCollapsed ? label : '',
        preferBelow: false,
        child: Material(
          color: isSelected
              ? const Color(0xFF1D4ED8).withValues(alpha: 0.15)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(10),
          child: InkWell(
            borderRadius: BorderRadius.circular(10),
            onTap: () => context.go(path),
            child: Padding(
              padding: EdgeInsets.symmetric(
                horizontal: isCollapsed ? 0 : 12,
                vertical: 10,
              ),
              child: Row(
                mainAxisAlignment: isCollapsed
                    ? MainAxisAlignment.center
                    : MainAxisAlignment.start,
                children: [
                  Icon(
                    icon,
                    size: 18,
                    color: isSelected
                        ? const Color(0xFF1D4ED8)
                        : const Color(0xFF888888),
                  ),
                  if (!isCollapsed) ...[
                    const SizedBox(width: 12),
                    Text(
                      label,
                      style: TextStyle(
                        color: isSelected
                            ? const Color(0xFF1D4ED8)
                            : const Color(0xFFB2B2B2),
                        fontSize: 14,
                        fontWeight:
                            isSelected ? FontWeight.w600 : FontWeight.normal,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}