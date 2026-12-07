import 'package:flutter/material.dart';
import 'package:nuture/theme/nurture_theme.dart';
import 'package:nuture/widgets/nurture_image_slot.dart';

enum CareStage { pregnancy, newborn }

class OnboardingResult {
  const OnboardingResult({
    required this.name,
    required this.stage,
    required this.week,
  });

  final String name;
  final CareStage stage;
  final int week;
}

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key, required this.onComplete});

  final ValueChanged<OnboardingResult> onComplete;

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  double _dragOffset = 0;

  void _openStageSetupSheet() {
    CareStage selectedStage = CareStage.pregnancy;
    int selectedWeek = 24;
    final nameController = TextEditingController(text: 'Maya');

    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (sheetContext) {
        final palette = sheetContext.palette;
        return StatefulBuilder(
          builder: (context, setModalState) {
            final maxWeeks = selectedStage == CareStage.pregnancy ? 40 : 24;
            if (selectedWeek > maxWeeks) selectedWeek = maxWeeks;

            return Container(
              padding: EdgeInsets.fromLTRB(
                24,
                16,
                24,
                24 + MediaQuery.of(context).viewInsets.bottom,
              ),
              decoration: BoxDecoration(
                color: palette.cardSurface,
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(28),
                ),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: Container(
                      width: 40,
                      height: 4,
                      decoration: BoxDecoration(
                        color: palette.cardBorder,
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                  ),
                  const SizedBox(height: 18),
                  Text(
                    'Personalise your space',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Saved only on your phone. Nurture offers educational guidance and never replaces clinic care.',
                    style: Theme.of(
                      context,
                    ).textTheme.bodyMedium?.copyWith(color: palette.mutedText),
                  ),
                  const SizedBox(height: 16),
                  TextField(
                    controller: nameController,
                    textCapitalization: TextCapitalization.words,
                    decoration: InputDecoration(
                      labelText: 'First name or nickname (optional)',
                      filled: true,
                      fillColor: palette.backgroundTop,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(16),
                        borderSide: BorderSide(color: palette.cardBorder),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(16),
                        borderSide: BorderSide(color: palette.cardBorder),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: _StageOptionChip(
                          label: 'Pregnancy',
                          icon: Icons.pregnant_woman_rounded,
                          selected: selectedStage == CareStage.pregnancy,
                          onTap: () => setModalState(() {
                            selectedStage = CareStage.pregnancy;
                            selectedWeek = 24;
                          }),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _StageOptionChip(
                          label: 'Newborn Care',
                          icon: Icons.child_care_rounded,
                          selected: selectedStage == CareStage.newborn,
                          onTap: () => setModalState(() {
                            selectedStage = CareStage.newborn;
                            selectedWeek = 3;
                          }),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        selectedStage == CareStage.pregnancy
                            ? 'Pregnancy week'
                            : 'Baby age (weeks)',
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 5,
                        ),
                        decoration: BoxDecoration(
                          color: palette.yellowTint,
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: Text(
                          'Week $selectedWeek',
                          style: const TextStyle(fontWeight: FontWeight.w700),
                        ),
                      ),
                    ],
                  ),
                  Slider(
                    value: selectedWeek.toDouble(),
                    min: 1,
                    max: maxWeeks.toDouble(),
                    divisions: maxWeeks - 1,
                    activeColor: palette.amberAccent,
                    onChanged: (value) => setModalState(() {
                      selectedWeek = value.round();
                    }),
                  ),
                  const SizedBox(height: 12),
                  SizedBox(
                    width: double.infinity,
                    height: 54,
                    child: FilledButton(
                      style: FilledButton.styleFrom(
                        backgroundColor: palette.amberAccent,
                        foregroundColor: palette.amberAccentText,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(28),
                        ),
                      ),
                      onPressed: () {
                        final cleanName = nameController.text.trim().isEmpty
                            ? 'Mama'
                            : nameController.text.trim();
                        Navigator.of(sheetContext).pop();
                        widget.onComplete(
                          OnboardingResult(
                            name: cleanName,
                            stage: selectedStage,
                            week: selectedWeek,
                          ),
                        );
                      },
                      child: const Text(
                        'Enter Nurture',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: isDark
                ? [const Color(0xFF1A1E1B), const Color(0xFF241C21)]
                : [
                    const Color(0xFFEFF6F0),
                    const Color(0xFFF6F2F8),
                    const Color(0xFFF7E7EA),
                  ],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(24, 24, 24, 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 8),
                Text(
                  'Welcome to\nSafe & Gentle\nMaternal Care',
                  style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                    fontSize: 34,
                    height: 1.15,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  'Trusted pregnancy & newborn guidance built for Nigerian mothers and families.',
                  style: Theme.of(
                    context,
                  ).textTheme.bodyLarge?.copyWith(color: palette.mutedText),
                ),
                const SizedBox(height: 18),
                Expanded(
                  child: Center(
                    child: NurtureImageSlot(
                      assetPath: 'assets/images/onboarding_hero.png',
                      placeholderTitle: 'Hero Photo (Mother & Baby)',
                      placeholderIcon: Icons.favorite_outline_rounded,
                      width: double.infinity,
                      height: double.infinity,
                      borderRadius: 32,
                      fit: BoxFit.contain,
                      tintColor: isDark
                          ? palette.peachTint.withValues(alpha: 0.4)
                          : Colors.white.withValues(alpha: 0.35),
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                _GetStartedSliderButton(
                  dragOffset: _dragOffset,
                  onDragUpdate: (delta, maxSlide) {
                    setState(() {
                      _dragOffset = (_dragOffset + delta).clamp(0.0, maxSlide);
                    });
                  },
                  onDragEnd: (maxSlide) {
                    if (_dragOffset >= maxSlide * 0.65) {
                      setState(() => _dragOffset = 0);
                      _openStageSetupSheet();
                    } else {
                      setState(() => _dragOffset = 0);
                    }
                  },
                  onTap: _openStageSetupSheet,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _GetStartedSliderButton extends StatelessWidget {
  const _GetStartedSliderButton({
    required this.dragOffset,
    required this.onDragUpdate,
    required this.onDragEnd,
    required this.onTap,
  });

  final double dragOffset;
  final void Function(double delta, double maxSlide) onDragUpdate;
  final void Function(double maxSlide) onDragEnd;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;

    return LayoutBuilder(
      builder: (context, constraints) {
        const pillHeight = 68.0;
        const knobSize = 52.0;
        const horizontalPadding = 6.0;
        final maxSlide =
            (constraints.maxWidth - knobSize - horizontalPadding * 2).clamp(
              0.0,
              400.0,
            );

        return Semantics(
          button: true,
          label: 'Get Started',
          child: GestureDetector(
            onTap: onTap,
            onHorizontalDragUpdate: (details) =>
                onDragUpdate(details.delta.dx, maxSlide),
            onHorizontalDragEnd: (_) => onDragEnd(maxSlide),
            child: Container(
              height: pillHeight,
              padding: const EdgeInsets.all(horizontalPadding),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    palette.cardSurface,
                    palette.yellowTint.withValues(alpha: 0.85),
                  ],
                ),
                borderRadius: BorderRadius.circular(36),
                border: Border.all(color: palette.cardBorder),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.06),
                    blurRadius: 18,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const SizedBox(width: 24),
                      Text(
                        'Get Started',
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                    ],
                  ),
                  Positioned(
                    right: 16,
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.chevron_right_rounded,
                          size: 18,
                          color: palette.amberAccent.withValues(alpha: 0.45),
                        ),
                        Icon(
                          Icons.chevron_right_rounded,
                          size: 18,
                          color: palette.amberAccent.withValues(alpha: 0.7),
                        ),
                        Icon(
                          Icons.chevron_right_rounded,
                          size: 18,
                          color: palette.amberAccent,
                        ),
                      ],
                    ),
                  ),
                  Positioned(
                    left: dragOffset,
                    child: Container(
                      width: knobSize,
                      height: knobSize,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [
                            palette.amberAccent,
                            const Color(0xFFE8A61C),
                          ],
                        ),
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: palette.amberAccent.withValues(alpha: 0.35),
                            blurRadius: 10,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: const Icon(
                        Icons.chevron_right_rounded,
                        color: Colors.white,
                        size: 28,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

class _StageOptionChip extends StatelessWidget {
  const _StageOptionChip({
    required this.label,
    required this.icon,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final IconData icon;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(18),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 12),
        decoration: BoxDecoration(
          color: selected ? palette.yellowTint : palette.backgroundTop,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(
            color: selected ? palette.amberAccent : palette.cardBorder,
            width: selected ? 1.5 : 1,
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 18),
            const SizedBox(width: 8),
            Flexible(
              child: Text(
                label,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
