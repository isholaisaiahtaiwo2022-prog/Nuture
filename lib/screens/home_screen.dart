import 'package:flutter/material.dart';
import 'package:nuture/screens/onboarding_screen.dart';
import 'package:nuture/theme/nurture_theme.dart';
import 'package:nuture/widgets/nurture_image_slot.dart';
import 'package:nuture/widgets/nurture_top_bar.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({
    super.key,
    required this.userName,
    required this.stage,
    required this.week,
    required this.waterGlasses,
    required this.supplementDone,
    required this.onIncrementWater,
    required this.onToggleSupplement,
    required this.onExploreJourney,
    required this.onOpenCareTab,
    required this.onOpenYouTab,
    required this.onShowUrgentCare,
  });

  final String userName;
  final CareStage stage;
  final int week;
  final int waterGlasses;
  final bool supplementDone;
  final VoidCallback onIncrementWater;
  final VoidCallback onToggleSupplement;
  final VoidCallback onExploreJourney;
  final VoidCallback onOpenCareTab;
  final VoidCallback onOpenYouTab;
  final VoidCallback onShowUrgentCare;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final stageLabel = stage == CareStage.pregnancy
        ? 'Pregnancy · Week $week'
        : 'Newborn · Week $week';

    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 110),
      children: [
        NurtureTopBar(
          title: 'Nurture',
          stageLabel: stageLabel,
          onStageTap: onOpenYouTab,
          onNotificationTap: onOpenCareTab,
        ),
        const SizedBox(height: 18),
        _GreetingHeroCard(
          userName: userName,
          stage: stage,
          week: week,
          onExploreJourney: onExploreJourney,
        ),
        const SizedBox(height: 14),
        _UrgentCareBanner(onTap: onShowUrgentCare),
        const SizedBox(height: 22),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('YOUR DAY', style: Theme.of(context).textTheme.labelSmall),
                const SizedBox(height: 2),
                Text(
                  'A gentle look ahead',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
              ],
            ),
            TextButton(
              onPressed: onOpenCareTab,
              child: const Text('View all'),
            ),
          ],
        ),
        const SizedBox(height: 10),
        _DayScheduleCard(
          tint: palette.peachTint,
          icon: Icons.calendar_today_rounded,
          eyebrow: 'NEXT APPOINTMENT',
          title: stage == CareStage.pregnancy
              ? 'Midwife ANC check-in'
              : 'Postnatal & immunisation check',
          subtitle: 'Friday · 10:30 AM',
          trailing: Icon(Icons.chevron_right_rounded, color: palette.mutedText),
          onTap: onOpenCareTab,
        ),
        const SizedBox(height: 10),
        Row(
          children: [
            Expanded(
              child: _CompactDayTile(
                tint: palette.yellowTint,
                icon: Icons.wb_sunny_outlined,
                eyebrow: 'DAILY CARE',
                title: 'Morning supplements',
                subtitle: supplementDone ? 'Logged today' : 'Tap to check off',
                checked: supplementDone,
                onTap: onToggleSupplement,
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: _CompactDayTile(
                tint: palette.lavenderTint,
                icon: Icons.water_drop_outlined,
                eyebrow: 'HYDRATION',
                title: '$waterGlasses / 8 glasses',
                subtitle: 'Tap to log a glass',
                checked: waterGlasses >= 8,
                onTap: onIncrementWater,
              ),
            ),
          ],
        ),
        const SizedBox(height: 24),
        Text('QUICK CARE', style: Theme.of(context).textTheme.labelSmall),
        const SizedBox(height: 2),
        Text(
          'Everything close at hand',
          style: Theme.of(context).textTheme.titleLarge,
        ),
        const SizedBox(height: 12),
        GridView.count(
          crossAxisCount: 2,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          mainAxisSpacing: 12,
          crossAxisSpacing: 12,
          childAspectRatio: 1.25,
          children: [
            _QuickCareTile(
              tint: palette.peachTint,
              icon: Icons.edit_note_rounded,
              title: 'Log symptoms',
              subtitle: 'Note how you feel',
              onTap: onOpenCareTab,
            ),
            _QuickCareTile(
              tint: palette.yellowTint,
              icon: Icons.event_available_rounded,
              title: 'Appointments',
              subtitle: 'Plan your clinic visit',
              onTap: onOpenCareTab,
            ),
            _QuickCareTile(
              tint: palette.lavenderTint,
              icon: Icons.spa_outlined,
              title: 'Wellbeing',
              subtitle: 'Rest and reflect',
              onTap: onOpenCareTab,
            ),
            _QuickCareTile(
              tint: palette.mintTint,
              icon: Icons.child_friendly_outlined,
              title: stage == CareStage.pregnancy
                  ? 'Newborn prep'
                  : 'Newborn guide',
              subtitle: 'Feel ready, gently',
              onTap: onExploreJourney,
            ),
          ],
        ),
      ],
    );
  }
}

class _GreetingHeroCard extends StatelessWidget {
  const _GreetingHeroCard({
    required this.userName,
    required this.stage,
    required this.week,
    required this.onExploreJourney,
  });

  final String userName;
  final CareStage stage;
  final int week;
  final VoidCallback onExploreJourney;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [palette.peachTint, palette.peachGradientEnd],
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
              Text(
                'TODAY · WEEK $week',
                style: Theme.of(context).textTheme.labelSmall,
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: palette.cardSurface.withValues(alpha: 0.78),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Text(
                  '$week weeks',
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            'Hello, $userName',
            style: Theme.of(context).textTheme.headlineMedium,
          ),
          const SizedBox(height: 6),
          Text(
            stage == CareStage.pregnancy
                ? 'Your little one is growing steadily. Take a quiet moment to see what is new this week.'
                : 'Every day together brings new moments. Here is your gentle care overview for today.',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: palette.mutedText,
                ),
          ),
          const SizedBox(height: 16),
          NurtureImageSlot(
            assetPath: stage == CareStage.pregnancy
                ? 'assets/images/home_pregnancy_card.png'
                : 'assets/images/home_newborn_card.png',
            placeholderTitle: stage == CareStage.pregnancy
                ? 'Mother / Pregnancy Illustration'
                : 'Mother & Newborn Photo',
            placeholderIcon: Icons.child_care_rounded,
            width: double.infinity,
            height: 155,
            borderRadius: 20,
          ),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            child: FilledButton(
              style: FilledButton.styleFrom(
                backgroundColor: palette.amberAccent,
                foregroundColor: palette.amberAccentText,
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(24),
                ),
              ),
              onPressed: onExploreJourney,
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Explore baby's journey",
                    style: TextStyle(fontWeight: FontWeight.w700),
                  ),
                  SizedBox(width: 6),
                  Icon(Icons.chevron_right_rounded, size: 20),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _UrgentCareBanner extends StatelessWidget {
  const _UrgentCareBanner({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    return Material(
      color: palette.urgentTint,
      borderRadius: BorderRadius.circular(20),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(20),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 13),
          child: Row(
            children: [
              Icon(
                Icons.health_and_safety_outlined,
                color: palette.urgentAccent,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'When to seek urgent care',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontSize: 14.5,
                            color: palette.urgentAccent,
                          ),
                    ),
                    Text(
                      'Review warning signs that need immediate clinic or hospital care.',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: palette.mutedText,
                          ),
                    ),
                  ],
                ),
              ),
              Icon(Icons.chevron_right_rounded, color: palette.urgentAccent),
            ],
          ),
        ),
      ),
    );
  }
}

class _DayScheduleCard extends StatelessWidget {
  const _DayScheduleCard({
    required this.tint,
    required this.icon,
    required this.eyebrow,
    required this.title,
    required this.subtitle,
    required this.trailing,
    required this.onTap,
  });

  final Color tint;
  final IconData icon;
  final String eyebrow;
  final String title;
  final String subtitle;
  final Widget trailing;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    return Material(
      color: palette.cardSurface,
      borderRadius: BorderRadius.circular(22),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(22),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(22),
            border: Border.all(color: palette.cardBorder),
          ),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(11),
                decoration: BoxDecoration(
                  color: tint,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(icon, size: 20),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(eyebrow, style: Theme.of(context).textTheme.labelSmall),
                    const SizedBox(height: 2),
                    Text(title, style: Theme.of(context).textTheme.titleMedium),
                    Text(
                      subtitle,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: palette.mutedText,
                          ),
                    ),
                  ],
                ),
              ),
              trailing,
            ],
          ),
        ),
      ),
    );
  }
}

class _CompactDayTile extends StatelessWidget {
  const _CompactDayTile({
    required this.tint,
    required this.icon,
    required this.eyebrow,
    required this.title,
    required this.subtitle,
    required this.checked,
    required this.onTap,
  });

  final Color tint;
  final IconData icon;
  final String eyebrow;
  final String title;
  final String subtitle;
  final bool checked;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    return Material(
      color: palette.cardSurface,
      borderRadius: BorderRadius.circular(22),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(22),
        child: Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(22),
            border: Border.all(color: palette.cardBorder),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: tint,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(icon, size: 18),
                  ),
                  Icon(
                    checked
                        ? Icons.check_circle_rounded
                        : Icons.radio_button_unchecked_rounded,
                    color: checked ? palette.amberAccent : palette.cardBorder,
                    size: 22,
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Text(eyebrow, style: Theme.of(context).textTheme.labelSmall),
              const SizedBox(height: 3),
              Text(
                title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontSize: 15,
                    ),
              ),
              const SizedBox(height: 2),
              Text(
                subtitle,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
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

class _QuickCareTile extends StatelessWidget {
  const _QuickCareTile({
    required this.tint,
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  final Color tint;
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    return Material(
      color: tint,
      borderRadius: BorderRadius.circular(24),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(24),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: palette.cardSurface.withValues(alpha: 0.78),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(icon, size: 20),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontSize: 15.5,
                        ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: palette.mutedText,
                        ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
