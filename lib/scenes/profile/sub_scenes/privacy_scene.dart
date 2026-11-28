import 'package:carteira_design_system/carteira_design_system.dart';
import 'package:flutter/material.dart';

/// Screen for managing privacy, data security and biometric access settings.
class PrivacyScene extends StatefulWidget {
  const PrivacyScene({super.key});

  static Route<void> route() => MaterialPageRoute(builder: (_) => const PrivacyScene());

  @override
  State<PrivacyScene> createState() => _PrivacySceneState();
}

class _PrivacySceneState extends State<PrivacyScene> {
  bool _biometricsEnabled = false;
  bool _hideBalancesOnInit = false;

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
            title: 'Privacidade e segurança',
            onBack: () => Navigator.of(context).pop(),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.screen),
              children: [
                const Gap.sm(),
                const AlertBanner(
                  message: 'Gerencie a proteção de acesso e as permissões de privacidade dos seus dados.',
                ),
                const Gap.lg(),
                const SectionHeader(title: 'SEGURANÇA DO APLICATIVO'),
                Card(
                  child: Column(
                    children: [
                      SwitchListTile(
                        value: _biometricsEnabled,
                        onChanged: (val) => setState(() => _biometricsEnabled = val),
                        title: Text(
                          'Autenticação biométrica',
                          style: AppTypography.titleSmall.copyWith(
                            fontWeight: FontWeight.bold,
                            color: theme.colorScheme.onSurface,
                          ),
                        ),
                        subtitle: Text(
                          'Exigir biometria ou Face ID ao abrir o app',
                          style: AppTypography.bodySmall.copyWith(color: semantic.muted),
                        ),
                      ),
                      const EmptyDivider(),
                      SwitchListTile(
                        value: _hideBalancesOnInit,
                        onChanged: (val) => setState(() => _hideBalancesOnInit = val),
                        title: Text(
                          'Ocultar saldos por padrão',
                          style: AppTypography.titleSmall.copyWith(
                            fontWeight: FontWeight.bold,
                            color: theme.colorScheme.onSurface,
                          ),
                        ),
                        subtitle: Text(
                          'Iniciar o app com valores ocultos',
                          style: AppTypography.bodySmall.copyWith(color: semantic.muted),
                        ),
                      ),
                    ],
                  ),
                ),
                const Gap.lg(),
                const SectionHeader(title: 'DIREITOS E DADOS (LGPD)'),
                Card(
                  child: Column(
                    children: [
                      PreferenceTile(
                        title: 'Exportar meus dados',
                        subtitle: 'Baixar arquivo completo em formato JSON',
                        icon: Icons.download_rounded,
                        onTap: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Download do arquivo de dados iniciado'),
                              duration: Duration(seconds: 1),
                            ),
                          );
                        },
                      ),
                      const EmptyDivider(),
                      PreferenceTile(
                        title: 'Excluir minha conta',
                        subtitle: 'Remover dados pessoais permanentemente',
                        icon: Icons.delete_outline_rounded,
                        onTap: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Solicitação de exclusão enviada'),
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
