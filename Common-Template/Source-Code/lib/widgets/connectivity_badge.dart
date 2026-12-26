import 'package:material_ui/material_ui.dart';

import '../core/theme/app_colors.dart';

/// Compact indicator clearly distinguishing offline-ready features from those
/// that require an internet connection (such as external RBI/bank websites).
class ConnectivityBadge extends StatelessWidget {
  const ConnectivityBadge({
    super.key,
    required this.requiresInternet,
  });

  final bool requiresInternet;

  @override
  Widget build(BuildContext context) {
    final bg = requiresInternet
        ? AppColors.warningContainer
        : AppColors.successContainer;
    final fg = requiresInternet ? AppColors.warning : AppColors.success;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: fg.withValues(alpha: 0.25)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            requiresInternet
                ? Icons.public_rounded
                : Icons.offline_pin_rounded,
            size: 12,
            color: fg,
          ),
          const SizedBox(width: 4),
          Text(
            requiresInternet ? 'Requires Internet' : 'Offline Ready',
            style: TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.w700,
              color: fg,
            ),
          ),
        ],
      ),
    );
  }
}
