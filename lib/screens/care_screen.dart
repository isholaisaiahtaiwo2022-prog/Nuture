import 'package:flutter/material.dart';
import 'package:nuture/screens/onboarding_screen.dart';
import 'package:nuture/theme/nurture_theme.dart';
import 'package:nuture/widgets/nurture_top_bar.dart';

class CareReminderItem {
  CareReminderItem({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.tint,
    this.done = false,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final Color tint;
  bool done;
}

class CareScreen extends StatefulWidget {
  const CareScreen({
    super.key,
    required this.stage,
    required this.week,
    required this.onOpenYouTab,
  });

  final CareStage stage;
  final int week;
  final VoidCallback onOpenYouTab;

  @override
  State<CareScreen> createState() => _CareScreenState();
}

class _CareScreenState extends State<CareScreen> {
  final List<double> _weeklyRhythm = [0.62, 0.85, 0.45, 0.72, 0.92, 0.58, 0.40];
  final List<String> _symptomNotes = [];
  final List<bool> _reminderStates = [false, false, false];

  void _openAddNoteSheet() {
    final controller = TextEditingController();
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (sheetContext) {
        final palette = sheetContext.palette;
        return Container(
          padding: EdgeInsets.fromLTRB(
            24,
            18,
            24,
            24 + MediaQuery.of(sheetContext).viewInsets.bottom,
          ),
          decoration: BoxDecoration(
            color: palette.cardSurface,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Add a personal check-in',
                style: Theme.of(sheetContext).textTheme.titleLarge,
              ),
              const SizedBox(height: 6),
              Text(
                'Keep questions or notes ready for your next midwife or clinic visit.',
                style: Theme.of(sheetContext).textTheme.bodyMedium?.copyWith(
                      color: palette.mutedText,
                    ),
              ),
              const SizedBox(height: 14),
              TextField(
                controller: controller,
                maxLines: 3,
                decoration: InputDecoration(
                  hintText: 'e.g., Mild ankle swelling in the evening — ask midwife',
                  filled: true,
                  fillColor: palette.backgroundTop,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: BorderSide(color: palette.cardBorder),
                  ),
                ),
              ),
              const SizedBox(height: 14),
              SizedBox(
                width: double.infinity,
                height: 50,
                child: FilledButton(
                  style: FilledButton.styleFrom(
                    backgroundColor: palette.amberAccent,
                    foregroundColor: palette.amberAccentText,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(24),
                    ),
                  ),
                  onPressed: () {
                    final text = controller.text.trim();
                    if (text.isNotEmpty) {
                      setState(() => _symptomNotes.insert(0, text));
                    }
                    Navigator.of(sheetContext).pop();
                  },
                  child: const Text(
                    'Save note locally',
                    style: TextStyle(fontWeight: FontWeight.w700),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final stageLabel = widget.stage == CareStage.pregnancy
        ? 'Pregnancy · Week ${widget.week}'
        : 'Newborn · Week ${widget.week}';

    final reminders = [
      CareReminderItem(
        title: widget.stage == CareStage.pregnancy
            ? 'Prenatal supplement'
            : 'Postnatal check-in',
        subtitle: 'Morning · with breakfast',
        icon: Icons.wb_sunny_outlined,
        tint: palette.yellowTint,
        done: _reminderStates[0],
      ),
      CareReminderItem(
        title: 'Hydration check-in',
        subtitle: 'Log at your own pace',
        icon: Icons.water_drop_outlined,
        tint: palette.lavenderTint,
        done: _reminderStates[1],
      ),
      CareReminderItem(
        title: 'Evening reflection',
        subtitle: 'A quiet moment for you',
        icon: Icons.nights_stay_outlined,
        tint: palette.peachTint,
        done: _reminderStates[2],
      ),
    ];

    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 110),
      children: [
        NurtureTopBar(
          title: 'Nurture',
          stageLabel: stageLabel,
          onStageTap: widget.onOpenYouTab,
          onNotificationTap: () {},
        ),
        const SizedBox(height: 18),
        Text(
          'Your wellbeing, simply organised.',
          style: Theme.of(context).textTheme.headlineMedium,
        ),
        const SizedBox(height: 4),
        Text(
          'A calm overview of the care details you choose to track.',
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: palette.mutedText,
              ),
        ),
        const SizedBox(height: 18),
        Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: palette.cardSurface,
            borderRadius: BorderRadius.circular(26),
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
                      Text('THIS WEEK', style: Theme.of(context).textTheme.labelSmall),
                      Text(
                        'Your care rhythm',
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                    ],
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
                    decoration: BoxDecoration(
                      color: palette.backgroundTop,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: palette.cardBorder),
                    ),
                    child: Text(
                      'Week ${widget.week}',
                      style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              SizedBox(
                height: 120,
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: List.generate(7, (index) {
                    const days = ['M', 'T', 'W', 'T', 'F', 'S', 'S'];
                    final isToday = index == 4;
                    return Column(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Container(
                          width: 24,
                          height: 86 * _weeklyRhythm[index],
                          decoration: BoxDecoration(
                            color: isToday
                                ? palette.amberAccent
                                : palette.peachGradientEnd,
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          days[index],
                          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                color: palette.mutedText,
                                fontWeight:
                                    isToday ? FontWeight.w700 : FontWeight.w500,
                              ),
                        ),
                      ],
                    );
                  }),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: palette.peachTint,
                  borderRadius: BorderRadius.circular(22),
                  border: Border.all(color: palette.cardBorder),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Icon(Icons.calendar_today_outlined, size: 20),
                    const SizedBox(height: 12),
                    Text('APPOINTMENTS', style: Theme.of(context).textTheme.labelSmall),
                    const SizedBox(height: 2),
                    Text(
                      '1 upcoming',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Material(
                color: palette.lavenderTint,
                borderRadius: BorderRadius.circular(22),
                child: InkWell(
                  onTap: _openAddNoteSheet,
                  borderRadius: BorderRadius.circular(22),
                  child: Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(22),
                      border: Border.all(color: palette.cardBorder),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Icon(Icons.favorite_border_rounded, size: 20),
                        const SizedBox(height: 12),
                        Text('SYMPTOM NOTES', style: Theme.of(context).textTheme.labelSmall),
                        const SizedBox(height: 2),
                        Text(
                          _symptomNotes.isEmpty
                              ? 'Add a check-in'
                              : '${_symptomNotes.length} saved',
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
        if (_symptomNotes.isNotEmpty) ...[
          const SizedBox(height: 14),
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: palette.cardSurface,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: palette.cardBorder),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('RECENT NOTES', style: Theme.of(context).textTheme.labelSmall),
                const SizedBox(height: 6),
                for (final note in _symptomNotes.take(3))
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 4),
                    child: Text('• $note', style: Theme.of(context).textTheme.bodyMedium),
                  ),
              ],
            ),
          ),
        ],
        const SizedBox(height: 20),
        Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: palette.cardSurface,
            borderRadius: BorderRadius.circular(26),
            border: Border.all(color: palette.cardBorder),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('TODAY', style: Theme.of(context).textTheme.labelSmall),
              const SizedBox(height: 2),
              Text(
                'Care reminders',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 12),
              ...List.generate(reminders.length, (index) {
                final item = reminders[index];
                return Padding(
                  padding: EdgeInsets.only(bottom: index == reminders.length - 1 ? 0 : 10),
                  child: Material(
                    color: palette.backgroundTop,
                    borderRadius: BorderRadius.circular(18),
                    child: InkWell(
                      borderRadius: BorderRadius.circular(18),
                      onTap: () => setState(() {
                        _reminderStates[index] = !_reminderStates[index];
                      }),
                      child: Padding(
                        padding: const EdgeInsets.all(12),
                        child: Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                color: item.tint,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Icon(item.icon, size: 18),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    item.title,
                                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                          fontSize: 15,
                                          decoration: item.done
                                              ? TextDecoration.lineThrough
                                              : null,
                                        ),
                                  ),
                                  Text(
                                    item.subtitle,
                                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                          color: palette.mutedText,
                                        ),
                                  ),
                                ],
                              ),
                            ),
                            Icon(
                              item.done
                                  ? Icons.check_circle_rounded
                                  : Icons.radio_button_unchecked_rounded,
                              color: item.done
                                  ? palette.amberAccent
                                  : palette.cardBorder,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                );
              }),
            ],
          ),
        ),
      ],
    );
  }
}



