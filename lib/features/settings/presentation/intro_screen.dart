import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/router.dart';
import '../../../app/theme/app_theme.dart';
import '../../../core/l10n/app_l10n.dart';
import '../../../core/widgets/app_icons.dart';
import '../../../core/widgets/brand_logo.dart';
import 'settings_l10n.dart';
import 'settings_providers.dart';
import 'widgets/intro_page.dart';
import 'widgets/language_selector.dart';

/// Intro saat aplikasi pertama kali dibuka. Halaman pertama sekaligus
/// tempat memilih bahasa. Selesai atau "Lewati" menandai intro sudah
/// dilihat, lalu pindah ke Beranda.
class IntroScreen extends ConsumerStatefulWidget {
  const IntroScreen({super.key});

  @override
  ConsumerState<IntroScreen> createState() => _IntroScreenState();
}

class _IntroScreenState extends ConsumerState<IntroScreen> {
  static const _pageCount = 4;
  static const _maxWidth = 480.0;

  final _controller = PageController();
  int _page = 0;

  bool get _isLast => _page == _pageCount - 1;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _next() {
    if (_isLast) {
      _finish();
      return;
    }
    _controller.nextPage(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeOutCubic,
    );
  }

  Future<void> _finish() async {
    // Jika gagal disimpan, intro muncul lagi lain kali; tetap lanjut.
    await ref.read(settingsControllerProvider.notifier).completeOnboarding();
    if (mounted) context.go(AppRoutes.home);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final pages = [
      IntroPage(
        visual: const BrandLogo(),
        title: l10n.introWelcomeTitle,
        body: l10n.introWelcomeBody,
        extra: const LanguageSelector(),
      ),
      IntroPage(
        icon: AppIcons.transactions,
        title: l10n.introRecordTitle,
        body: l10n.introRecordBody,
      ),
      IntroPage(
        icon: AppIcons.savings,
        title: l10n.introBudgetTitle,
        body: l10n.introBudgetBody,
      ),
      IntroPage(
        icon: AppIcons.privacy,
        title: l10n.introPrivacyTitle,
        body: l10n.introPrivacyBody,
      ),
    ];
    assert(pages.length == _pageCount, 'Perbarui _pageCount');

    // Latar navy brand (sama dengan splash), apa pun mode terang/gelapnya.
    return Theme(
      data: AppTheme.brand,
      child: Scaffold(
        body: SafeArea(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: _maxWidth),
              // Halaman memenuhi layar supaya kontennya tepat di tengah;
              // tombol "Lewati" dan kontrol bawah melayang di atasnya.
              child: Stack(
                children: [
                  PageView(
                    controller: _controller,
                    onPageChanged: (page) => setState(() => _page = page),
                    children: pages,
                  ),
                  Positioned(
                    top: 0,
                    right: 0,
                    child: Padding(
                      padding: const EdgeInsets.all(8),
                      // Disembunyikan di halaman terakhir (tidak bisa ditekan).
                      child: Visibility(
                        visible: !_isLast,
                        child: TextButton(
                          onPressed: _finish,
                          child: Text(l10n.skip),
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    left: 24,
                    right: 24,
                    bottom: 24,
                    child: Column(
                      children: [
                        _PageDots(
                          count: _pageCount,
                          current: _page,
                          label: l10n.introPage(_page + 1, _pageCount),
                        ),
                        const SizedBox(height: 24),
                        FilledButton(
                          onPressed: _next,
                          style: FilledButton.styleFrom(
                            minimumSize: const Size.fromHeight(52),
                          ),
                          child: Text(_isLast ? l10n.getStarted : l10n.next),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Penanda halaman: titik, halaman aktif berupa pil yang lebih panjang.
class _PageDots extends StatelessWidget {
  const _PageDots({
    required this.count,
    required this.current,
    required this.label,
  });

  final int count;
  final int current;
  final String label;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Semantics(
      label: label,
      child: ExcludeSemantics(
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            for (var i = 0; i < count; i++)
              AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                margin: const EdgeInsets.symmetric(horizontal: 4),
                width: i == current ? 24 : 8,
                height: 8,
                decoration: BoxDecoration(
                  color: i == current ? scheme.primary : scheme.outlineVariant,
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
