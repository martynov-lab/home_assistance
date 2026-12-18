import 'package:flutter/material.dart';

import 'package:home_assistance/theme/theme.dart';

/// Scrollable page body limited to the content width, with optional
/// pull-to-refresh.
class AppPage extends StatelessWidget {
  const AppPage({
    super.key,
    required this.title,
    required this.children,
    this.trailing,
    this.onRefresh,
  });

  final String title;
  final List<Widget> children;

  /// Widget at the end of the title row.
  final Widget? trailing;
  final Future<void> Function()? onRefresh;

  @override
  Widget build(BuildContext context) {
    final list = ListView(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.s4,
        AppSpacing.s4,
        AppSpacing.s4,
        AppSpacing.s8,
      ),
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                title,
                style: AppText.h1.copyWith(color: context.colors.text),
              ),
            ),
            ?trailing,
          ],
        ),
        const SizedBox(height: AppSpacing.s5),
        ...children,
      ],
    );
    final refresh = onRefresh;
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(
              maxWidth: AppBreakpoints.maxContent,
            ),
            child: refresh == null
                ? list
                : RefreshIndicator(onRefresh: refresh, child: list),
          ),
        ),
      ),
    );
  }
}
