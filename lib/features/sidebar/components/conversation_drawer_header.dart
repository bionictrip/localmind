import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:localmind/core/providers/app_providers.dart';
import 'package:localmind/core/theme/colors.dart';

import '../../../l10n/app_localizations.dart';

class ConversationDrawerHeader extends ConsumerWidget {
  const ConversationDrawerHeader({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final isRtl = Directionality.of(context) == TextDirection.rtl;

    return Container(
      padding: const EdgeInsets.only(left: 16, right: 8, top: 8, bottom: 4),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(borderRadius: BorderRadius.circular(8)),
            child: Image.asset(
              'assets/images/logo.webp',
              width: 24,
              height: 24,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              l10n.app_name,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: isDark
                    ? AppColors.darkPrimaryText
                    : AppColors.lightPrimaryText,
              ),
              overflow: TextOverflow.ellipsis,
            ),
          ),
          ShadResponsiveBuilder(
            builder: (context, breakpoint) {
              final isDesktop =
                  breakpoint >= ShadTheme.of(context).breakpoints.md;
              final isDrawerOpen =
                  Scaffold.maybeOf(context)?.isDrawerOpen ?? false;

              if (!isDesktop && !isDrawerOpen) return const SizedBox.shrink();

              if (isDesktop && isDrawerOpen) {
                return IconButton(
                  icon: HugeIcon(
                    icon: isRtl
                        ? HugeIcons.strokeRoundedSidebarLeft
                        : HugeIcons.strokeRoundedSidebarRight,
                    size: 20,
                    color: isDark ? Colors.white70 : Colors.black87,
                  ),
                  tooltip: 'Pin sidebar',
                  onPressed: () {
                    Scaffold.maybeOf(context)?.closeDrawer();
                    ref
                        .read(sidebarCollapsedProvider.notifier)
                        .setCollapsed(false);
                  },
                );
              }

              return IconButton(
                icon: HugeIcon(
                  icon: isDesktop
                      ? (isRtl
                            ? HugeIcons.strokeRoundedSidebarRight
                            : HugeIcons.strokeRoundedSidebarLeft)
                      : HugeIcons.strokeRoundedCancel01,
                  size: 20,
                  color: isDark ? Colors.white70 : Colors.black87,
                ),
                tooltip: isDesktop ? 'Collapse sidebar' : 'Close drawer',
                onPressed: () {
                  if (isDesktop) {
                    ref
                        .read(sidebarCollapsedProvider.notifier)
                        .setCollapsed(true);
                  }
                  if (isDrawerOpen) {
                    Navigator.of(context).pop();
                  }
                },
              );
            },
          ),
        ],
      ),
    );
  }
}
