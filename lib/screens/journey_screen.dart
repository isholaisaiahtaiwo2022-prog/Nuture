import 'package:flutter/material.dart';
import 'package:nuture/screens/onboarding_screen.dart';
import 'package:nuture/theme/nurture_theme.dart';
import 'package:nuture/widgets/nurture_image_slot.dart';
import 'package:nuture/widgets/nurture_top_bar.dart';

class JourneyScreen extends StatefulWidget {
  const JourneyScreen({
    super.key,
    required this.stage,
    required this.currentWeek,
    required this.onOpenYouTab,
    required this.onOpenCareTab,
  });

  final CareStage stage;
  final int currentWeek;
  final VoidCallback onOpenYouTab;
  final VoidCallback onOpenCareTab;

  @override
  State<JourneyScreen> createState() => _JourneyScreenState();
}

class _JourneyScreenState extends State<JourneyScreen> {
  late int _viewingWeek;

  @override
  void initState() {
    super.initState();
    _viewingWeek = widget.currentWeek;
  }

  @override
  void didUpdateWidget(covariant JourneyScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.currentWeek != widget.currentWeek ||
        oldWidget.stage != widget.stage) {
      _viewingWeek = widget.currentWeek;
    }
  }

  _WeekCopy _copyForWeek(int week, CareStage stage) {
    if (stage == CareStage.newborn) {
      return _WeekCopy(
        sizeBadge: 'Newborn stage',
        headline: 'Settling into gentle rhythms',
        summary:
            'Feeding, skin-to-skin contact, and responsive soothing help your baby feel safe and supported.',
        developmentTitle: 'Early feeding & bonding cues',
        developmentBody:
            'Watch for gentle hunger cues like rooting or hand-to-mouth movements before crying begins.',
        momentBody:
            'Take slow breaths when holding your baby and accept help with meals or rest whenever offered.',
        nextWeekPreview: 'Follow-up postnatal & immunisation check',
      );
    }

    const comparisons = {
      12: ('A lime', 'Tiny reflexes & early movement', 'Your baby is moving gently even before you feel kicks.'),
      16: ('An avocado', 'Listening & stretching', 'Muscles are strengthening and tiny facial expressions appear.'),
      20: ('A banana', 'Halfway milestone', 'Movements become clearer as sleep and wake cycles form.'),
      24: ('An ear of corn', 'Growing beautifully', 'Facial features are becoming more defined as growth continues.'),
      28: ('An eggplant', 'Opening eyes & responding', 'Your baby responds to familiar voices and gentle light.'),
      32: ('A coconut', 'Gaining healthy weight', 'Practising breathing movements and settling into a cosy space.'),
      36: ('A pawpaw (papaya)', 'Preparing for birth', 'Lungs continue maturing while you prepare your hospital bag.'),
    };

    final exact = comparisons[week];
    final badge = exact?.$1 ?? 'Week $week milestone';
    final headline = exact?.$2 ?? 'Growing week by week';
    final summary = exact?.$3 ??
        'Facial features, movement, and organ systems continue developing steadily at this stage.';

    return _WeekCopy(
      sizeBadge: badge,
      headline: headline,
      summary: summary,
      developmentTitle: 'Little changes this week',
      developmentBody:
          'Movement and familiar sounds become part of your baby\'s growing world.',
      momentBody:
          'Rest a hand on your bump and notice any gentle patterns in movement.',
      nextWeekPreview: 'Practising tiny breaths · Preview week ${week < 40 ? week + 1 : 40}',
    );
  }

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final maxWeek = widget.stage == CareStage.pregnancy ? 40 : 24;
    final copy = _copyForWeek(_viewingWeek, widget.stage);

    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 110),
      children: [
        NurtureTopBar(
          title: 'Nurture',
          stageLabel: widget.stage == CareStage.pregnancy
              ? 'Pregnancy · Week ${widget.currentWeek}'
              : 'Newborn · Week ${widget.currentWeek}',
          onStageTap: widget.onOpenYouTab,
          onNotificationTap: widget.onOpenCareTab,
        ),
        const SizedBox(height: 18),
        Text("BABY'S JOURNEY", style: Theme.of(context).textTheme.labelSmall),
        const SizedBox(height: 4),
        Text(
          'Week by week, wonder by wonder.',
          style: Theme.of(context).textTheme.headlineMedium,
        ),
        const SizedBox(height: 4),
        Text(
          'Follow each small change and preview the weeks ahead.',
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: palette.mutedText,
              ),
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            IconButton.filledTonal(
              onPressed: _viewingWeek > 1
                  ? () => setState(() => _viewingWeek--)
                  : null,
              icon: const Icon(Icons.chevron_left_rounded),
            ),
            Expanded(
              child: Center(
                child: Text(
                  'Week $_viewingWeek of $maxWeek',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
              ),
            ),
            IconButton.filledTonal(
              onPressed: _viewingWeek < maxWeek
                  ? () => setState(() => _viewingWeek++)
                  : null,
              icon: const Icon(Icons.chevron_right_rounded),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [palette.peachTint, palette.lavenderTint],
            ),
            borderRadius: BorderRadius.circular(28),
            border: Border.all(color: palette.cardBorder),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('YOU ARE', style: Theme.of(context).textTheme.labelSmall),
                      Text(
                        '$_viewingWeek weeks',
                        style: Theme.of(context).textTheme.headlineMedium,
                      ),
                    ],
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: palette.cardSurface.withValues(alpha: 0.8),
                      borderRadius: BorderRadius.circular(18),
                    ),
                    child: Text(
                      copy.sizeBadge,
                      style: const TextStyle(
                        fontSize: 12.5,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              NurtureImageSlot(
                assetPath: widget.stage == CareStage.pregnancy
                    ? 'assets/images/journey_week_$_viewingWeek.png'
                    : 'assets/images/newborn_week_$_viewingWeek.png',
                placeholderTitle:
                    'Illustrative Stage Visual (Week $_viewingWeek)',
                placeholderIcon: Icons.auto_awesome_outlined,
                width: double.infinity,
                height: 210,
                borderRadius: 22,
                fit: BoxFit.contain,
              ),
              const SizedBox(height: 10),
              Center(
                child: Text(
                  'General educational illustration — not a medical scan',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: palette.mutedText,
                        fontSize: 11.5,
                      ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),
        _JourneyInfoCard(
          background: palette.cardSurface,
          eyebrow: 'THIS WEEK',
          title: copy.headline,
          body: copy.summary,
        ),
        const SizedBox(height: 12),
        _JourneyInfoCard(
          background: palette.cardSurface,
          eyebrow: '01 DEVELOPMENT',
          title: copy.developmentTitle,
          body: copy.developmentBody,
        ),
        const SizedBox(height: 12),
        _JourneyInfoCard(
          background: palette.peachTint,
          eyebrow: 'A MOMENT FOR YOU',
          title: 'Pause and connect',
          body: copy.momentBody,
          icon: Icons.favorite_outline_rounded,
        ),
        const SizedBox(height: 12),
        _JourneyInfoCard(
          background: palette.yellowTint,
          eyebrow: 'NEXT STAGE',
          title: copy.nextWeekPreview,
          body: 'Tap the arrow above anytime to explore earlier or upcoming weeks.',
          onTap: _viewingWeek < maxWeek
              ? () => setState(() => _viewingWeek++)
              : null,
        ),
      ],
    );
  }
}

class _WeekCopy {
  const _WeekCopy({
    required this.sizeBadge,
    required this.headline,
    required this.summary,
    required this.developmentTitle,
    required this.developmentBody,
    required this.momentBody,
    required this.nextWeekPreview, 
  });

  final String sizeBadge;
  final String headline;
  final String summary;
  final String developmentTitle;
  final String developmentBody;
  final String momentBody;
  final String nextWeekPreview;
}

class _JourneyInfoCard extends StatelessWidget {
  const _JourneyInfoCard({
    required this.background,
    required this.eyebrow,
    required this.title,
    required this.body,
    this.icon,
    this.onTap,
  });

  final Color background;
  final String eyebrow;
  final String title;
  final String body;
  final IconData? icon;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    return Material(
      color: background,
      borderRadius: BorderRadius.circular(24),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(24),
        child: Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: palette.cardBorder),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  if (icon != null) ...[
                    Icon(icon, size: 16, color: palette.mutedText),
                    const SizedBox(width: 6),
                  ],
                  Text(eyebrow, style: Theme.of(context).textTheme.labelSmall),
                ],
              ),
              const SizedBox(height: 6),
              Text(title, style: Theme.of(context).textTheme.titleMedium),
              const SizedBox(height: 4),
              Text(
                body,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: palette.mutedText,
                    ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
