import 'package:flutter/material.dart';

import '../routes/app_routes.dart';
import '../themes/app_spacing.dart';
import '../widgets/traffic_report_illustration.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  static const _steps = <_OnboardingStep>[
    _OnboardingStep(
      title: 'Spot a signal problem',
      description:
          'Notice a traffic light that is out, stuck, or damaged? Start with what you can safely observe.',
      illustration: TrafficIllustrationKind.signal,
      eyebrow: '01  ·  NOTICE',
    ),
    _OnboardingStep(
      title: 'Pinpoint the location',
      description:
          'Add the intersection and a few clear details. A useful location helps people understand exactly where the issue is.',
      illustration: TrafficIllustrationKind.location,
      eyebrow: '02  ·  DESCRIBE',
    ),
    _OnboardingStep(
      title: 'Follow the progress',
      description:
          'Keep your report details together and check for updates as the issue moves toward resolution.',
      illustration: TrafficIllustrationKind.progress,
      eyebrow: '03  ·  FOLLOW',
    ),
  ];

  late final PageController _pageController;
  int _currentPage = 0;

  bool get _isLastPage => _currentPage == _steps.length - 1;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _skip() {
    Navigator.of(context).pushNamedAndRemoveUntil(
      AppRoutes.home,
      (route) => false,
    );
  }

  Future<void> _continue() async {
    if (_isLastPage) {
      _skip();
      return;
    }

    await _pageController.nextPage(
      duration: const Duration(milliseconds: 420),
      curve: Curves.easeInOutCubic,
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.large),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 760),
              child: Column(
                children: [
                  Row(
                    children: [
                      Text(
                        'How it works',
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      const Spacer(),
                      TextButton(
                        onPressed: _skip,
                        child: const Text('Skip'),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.small),
                  Expanded(
                    child: PageView.builder(
                      controller: _pageController,
                      itemCount: _steps.length,
                      onPageChanged: (index) {
                        setState(() => _currentPage = index);
                      },
                      itemBuilder: (context, index) {
                        return _OnboardingPage(step: _steps[index]);
                      },
                    ),
                  ),
                  const SizedBox(height: AppSpacing.medium),
                  Row(
                    children: [
                      for (var index = 0; index < _steps.length; index++)
                        AnimatedContainer(
                          duration: const Duration(milliseconds: 220),
                          curve: Curves.easeOut,
                          width: index == _currentPage ? 24 : 8,
                          height: 8,
                          margin: const EdgeInsets.only(right: AppSpacing.small),
                          decoration: BoxDecoration(
                            color: index == _currentPage
                                ? colors.primary
                                : colors.outlineVariant,
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                      const Spacer(),
                      IconButton(
                        tooltip: 'Previous page',
                        onPressed: _currentPage == 0
                            ? null
                            : () => _pageController.previousPage(
                                  duration: const Duration(milliseconds: 420),
                                  curve: Curves.easeInOutCubic,
                                ),
                        icon: const Icon(Icons.arrow_back_rounded),
                      ),
                      const SizedBox(width: AppSpacing.small),
                      FilledButton.icon(
                        onPressed: _continue,
                        icon: Icon(
                          _isLastPage
                              ? Icons.check_rounded
                              : Icons.arrow_forward_rounded,
                        ),
                        label: Text(_isLastPage ? 'Continue' : 'Next'),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.small),
                  Text(
                    'Frontend preview · No reports are sent',
                    style: Theme.of(context).textTheme.labelSmall?.copyWith(
                          color: colors.onSurfaceVariant,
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

class _OnboardingPage extends StatelessWidget {
  const _OnboardingPage({required this.step});

  final _OnboardingStep step;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return LayoutBuilder(
      builder: (context, constraints) {
        final illustrationHeight =
            constraints.maxHeight < 520 ? 170.0 : 225.0;

        return SingleChildScrollView(
          padding: const EdgeInsets.symmetric(vertical: AppSpacing.small),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TrafficReportIllustration(
                kind: step.illustration,
                height: illustrationHeight,
              ),
              const SizedBox(height: AppSpacing.large),
              Text(
                step.eyebrow,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.labelMedium?.copyWith(
                      color: colors.secondary,
                      letterSpacing: 1.1,
                    ),
              ),
              const SizedBox(height: AppSpacing.small),
              Text(
                step.title,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              const SizedBox(height: AppSpacing.small),
              Text(
                step.description,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      color: colors.onSurfaceVariant,
                      height: 1.5,
                    ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _OnboardingStep {
  const _OnboardingStep({
    required this.title,
    required this.description,
    required this.illustration,
    required this.eyebrow,
  });

  final String title;
  final String description;
  final TrafficIllustrationKind illustration;
  final String eyebrow;
}
