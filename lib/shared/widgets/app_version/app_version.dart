import 'package:flutter/material.dart';
import 'package:medi_note/core/extensions/ext.dart';
import 'package:medi_note/shared/utils/app_info.dart';

class AppVersion extends StatelessWidget {
  const AppVersion({super.key});

  @override
  Widget build(BuildContext context) {
    final media = MediaQuery.of(context);
    final isTablet = media.size.width > 600;
    final padding = EdgeInsets.only(
      right: isTablet ? 24 : 16,
      bottom: isTablet ? 16 : 8,
    );

    return Padding(
      padding: padding,
      child: Align(
        alignment: Alignment.bottomRight,
        child: FutureBuilder<String>(
          future: AppInfo().getReleaseVersion(),
          builder: (context, snapshot) {
            final version = snapshot.data ?? 'v?.?.?';
            final text = context.l10n.version(version); // e.g. "Version 1.2.0"

            return Text(
              text,
              style: Theme.of(context).textTheme.labelSmall?.copyWith(
                fontSize: isTablet ? 14 : 12,
                fontWeight: FontWeight.w500,
                color: Theme.of(
                  context,
                ).colorScheme.onSurface.withValues(alpha: 0.6),
              ),
            );
          },
        ),
      ),
    );
  }
}
