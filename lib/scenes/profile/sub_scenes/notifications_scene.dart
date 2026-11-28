import 'package:carteira_design_system/carteira_design_system.dart';
import 'package:flutter/material.dart';

/// Screen for managing application notifications and reminder settings.
class NotificationsScene extends StatefulWidget {
  const NotificationsScene({super.key});

  static Route<void> route() => MaterialPageRoute(builder: (_) => const NotificationsScene());

  @override
  State<NotificationsScene> createState() => _NotificationsSceneState();
}

class _NotificationsSceneState extends State<NotificationsScene> {
  bool _remindersEnabled = true;
  bool _weeklySummaryEnabled = true;
  bool _aiInsightsEnabled = true;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final semantic = context.semanticColors;

    return AppScaffold(
      showAppBar: false,
      padded: false,
      body: Column(
        children: [
          HeaderReturn(
            title: 'Notificações',
            onBack: () => Navigator.of(context).pop(),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.screen),
              children: [
                const Gap.sm(),
                const AlertBanner(
                  message: 'Escolha os alertas e lembretes que deseja receber no seu dispositivo.',
                ),
                const Gap.lg(),
                const SectionHeader(title: 'PREFERÊNCIAS DE ALERTAS'),
                Card(
                  child: Column(
                    children: [
                      SwitchListTile(
                        value: _remindersEnabled,
                        onChanged: (val) => setState(() => _remindersEnabled = val),
                        title: Text(
                          'Lembretes de lançamentos',
                          style: AppTypography.titleSmall.copyWith(
                            fontWeight: FontWeight.bold,
                            color: theme.colorScheme.onSurface,
                          ),
                        ),
                        subtitle: Text(
                          'Avisos diários para registrar despesas',
                          style: AppTypography.bodySmall.copyWith(color: semantic.muted),
                        ),
                      ),
                      const EmptyDivider(),
                      SwitchListTile(
                        value: _weeklySummaryEnabled,
                        onChanged: (val) => setState(() => _weeklySummaryEnabled = val),
                        title: Text(
                          'Resumo semanal de gastos',
                          style: AppTypography.titleSmall.copyWith(
                            fontWeight: FontWeight.bold,
                            color: theme.colorScheme.onSurface,
                          ),
                        ),
                        subtitle: Text(
                          'Relatório consolidado no fim de semana',
                          style: AppTypography.bodySmall.copyWith(color: semantic.muted),
                        ),
                      ),
                      const EmptyDivider(),
                      SwitchListTile(
                        value: _aiInsightsEnabled,
                        onChanged: (val) => setState(() => _aiInsightsEnabled = val),
                        title: Text(
                          'Insights da IA BetterCash',
                          style: AppTypography.titleSmall.copyWith(
                            fontWeight: FontWeight.bold,
                            color: theme.colorScheme.onSurface,
                          ),
                        ),
                        subtitle: Text(
                          'Sugestões automáticas de economia',
                          style: AppTypography.bodySmall.copyWith(color: semantic.muted),
                        ),
                      ),
                    ],
                  ),
                ),
                const Gap.xxl(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
