import 'package:carteira_design_system/carteira_design_system.dart';
import 'package:flutter/material.dart';

/// Screen for Help, Support, FAQ and Terms of Service.
class SupportScene extends StatelessWidget {
  const SupportScene({super.key});

  static Route<void> route() => MaterialPageRoute(builder: (_) => const SupportScene());

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      showAppBar: false,
      padded: false,
      body: Column(
        children: [
          HeaderReturn(
            title: 'Ajuda e suporte',
            onBack: () => Navigator.of(context).pop(),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.screen),
              children: [
                const Gap.sm(),
                const AlertBanner(
                  message: 'Canais de atendimento e tira-dúvidas sobre a plataforma BetterCash.',
                ),
                const Gap.lg(),
                const SectionHeader(title: 'ATENDIMENTO'),
                Card(
                  child: Column(
                    children: [
                      PreferenceTile(
                        title: 'Central de Ajuda & FAQ',
                        subtitle: 'Respostas para as dúvidas mais frequentes',
                        icon: Icons.quiz_outlined,
                        onTap: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Abrindo FAQ'),
                              duration: Duration(seconds: 1),
                            ),
                          );
                        },
                      ),
                      const EmptyDivider(),
                      PreferenceTile(
                        title: 'Falar com o Suporte',
                        subtitle: 'Atendimento via e-mail e chat',
                        icon: Icons.support_agent_rounded,
                        onTap: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Iniciando atendimento'),
                              duration: Duration(seconds: 1),
                            ),
                          );
                        },
                      ),
                      const EmptyDivider(),
                      PreferenceTile(
                        title: 'Termos de Uso e Privacidade',
                        subtitle: 'Políticas da plataforma BetterCash',
                        icon: Icons.description_outlined,
                        onTap: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Abrindo Termos de Uso'),
                              duration: Duration(seconds: 1),
                            ),
                          );
                        },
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
