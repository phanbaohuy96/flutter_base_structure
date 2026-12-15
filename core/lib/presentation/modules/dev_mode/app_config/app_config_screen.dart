import 'package:material_ui/material_ui.dart';

import '../../../../core.dart';

class AppConfigScreen extends StatefulWidget {
  static const String routeName = '/app-config';

  const AppConfigScreen({
    super.key,
    required this.localDataManager,
  });

  final CoreAppPreferenceData localDataManager;

  @override
  State<AppConfigScreen> createState() => _AppConfigScreenState();
}

class _AppConfigScreenState extends State<AppConfigScreen> {
  final _baseDomainCtrl = InputContainerController();

  CoreAppPreferenceData get _localDataManager => widget.localDataManager;

  @override
  void initState() {
    _baseDomainCtrl.text =
        _localDataManager.domainReplacement ??
        Config.instance.appConfig.baseApiLayer;
    super.initState();
  }

  @override
  void dispose() {
    _baseDomainCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ScreenForm(
      title: 'App Config',
      bottomNavigationBar: _buildFooter(context),
      bgColor: themeColor.surface,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: InputContainer(
                controller: _baseDomainCtrl,
                title: 'Base Domain',
                helperText:
                    '''Enter the base domain for API requests, you can set it to empty string to use default value''',
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFooter(BuildContext context) {
    return FooterWidget(
      child: Row(
        children: [
          Expanded(
            child: ThemeButton.outline(
              onPressed: () {
                _localDataManager.setDomainReplacement(null);
                Navigator.of(context).pop();
              },
              title: 'Reset',
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: ThemeButton.primary(
              onPressed: () async {
                final saved = await _localDataManager.setDomainReplacement(
                  _baseDomainCtrl.text,
                );
                if (saved == false && context.mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Invalid base domain')),
                  );
                  return;
                }
                if (context.mounted) {
                  Navigator.of(context).pop();
                }
              },
              title: 'Save',
            ),
          ),
        ],
      ),
    );
  }
}
