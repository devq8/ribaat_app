import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../theme/ribaat_theme.dart';

class LessonPlayerPage extends StatelessWidget {
  const LessonPlayerPage({
    super.key,
    required this.courseId,
    required this.lessonId,
  });

  final String courseId;
  final String lessonId;

  @override
  Widget build(BuildContext context) {
    final tokens = RibaatThemeTokens.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('مشغل الدرس'),
        leading: IconButton(
          onPressed: () => context.go('/courses'),
          tooltip: 'العودة',
          icon: const Icon(Icons.arrow_forward),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(tokens.space5),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 1180),
              child: LayoutBuilder(
                builder: (context, constraints) {
                  final isWide = constraints.maxWidth >= 920;
                  final details = _LessonDetails(
                    courseId: courseId,
                    lessonId: lessonId,
                  );
                  if (isWide) {
                    return Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Expanded(flex: 7, child: _PlayerPanel()),
                        SizedBox(width: tokens.space5),
                        Expanded(flex: 3, child: details),
                      ],
                    );
                  }
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const _PlayerPanel(),
                      SizedBox(height: tokens.space5),
                      details,
                    ],
                  );
                },
              ),
            ),
          ),
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: EdgeInsets.fromLTRB(
            tokens.space5,
            tokens.space3,
            tokens.space5,
            tokens.space5,
          ),
          child: Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: null,
                  icon: const Icon(Icons.navigate_next),
                  label: const Text('السابق'),
                ),
              ),
              SizedBox(width: tokens.space3),
              Expanded(
                child: FilledButton.icon(
                  onPressed: null,
                  icon: const Icon(Icons.check_circle_outline),
                  label: const Text('إتمام الدرس'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _PlayerPanel extends StatelessWidget {
  const _PlayerPanel();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final tokens = RibaatThemeTokens.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        AspectRatio(
          aspectRatio: 16 / 9,
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: tokens.ink900,
              borderRadius: BorderRadius.circular(tokens.radiusLarge),
            ),
            child: Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.play_circle_fill,
                    size: 72,
                    color: RibaatTheme.paper0.withValues(alpha: 0.9),
                  ),
                  SizedBox(height: tokens.space2),
                  Text(
                    'مشغل الفيديو',
                    style: theme.textTheme.titleMedium?.copyWith(
                      color: RibaatTheme.paper0,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        SizedBox(height: tokens.space5),
        Text('متن الورقات في أصول الفقه', style: theme.textTheme.headlineSmall),
        SizedBox(height: tokens.space1),
        Text(
          'الدرس التجريبي - سيتم ربط مصدر الفيديو والتقدم بواجهات API لاحقاً.',
          style: theme.textTheme.bodyMedium,
        ),
      ],
    );
  }
}

class _LessonDetails extends StatelessWidget {
  const _LessonDetails({
    required this.courseId,
    required this.lessonId,
  });

  final String courseId;
  final String lessonId;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final tokens = RibaatThemeTokens.of(context);

    return Card(
      child: Padding(
        padding: EdgeInsets.all(tokens.space5),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('تفاصيل الدرس', style: theme.textTheme.titleLarge),
            SizedBox(height: tokens.space3),
            _MetaLine(label: 'الدورة', value: courseId),
            _MetaLine(label: 'الدرس', value: lessonId),
            SizedBox(height: tokens.space4),
            ClipRRect(
              borderRadius: BorderRadius.circular(999),
              child: const LinearProgressIndicator(value: 0.62, minHeight: 8),
            ),
            SizedBox(height: tokens.space3),
            Text('5 من 8 دروس مكتملة', style: theme.textTheme.bodySmall),
            SizedBox(height: tokens.space5),
            Text('قائمة الدروس', style: theme.textTheme.titleMedium),
            SizedBox(height: tokens.space2),
            for (final lesson in const [
              'مقدمة الكتاب',
              'تعريف أصول الفقه',
              'الأحكام الشرعية',
              'الأمر والنهي',
            ])
              ListTile(
                dense: true,
                contentPadding: EdgeInsets.zero,
                leading: const Icon(Icons.play_arrow_rounded),
                title: Text(lesson),
              ),
          ],
        ),
      ),
    );
  }
}

class _MetaLine extends StatelessWidget {
  const _MetaLine({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final tokens = RibaatThemeTokens.of(context);

    return Padding(
      padding: EdgeInsets.only(bottom: tokens.space2),
      child: Row(
        children: [
          Text('$label: ', style: theme.textTheme.labelMedium),
          Expanded(child: Text(value, style: theme.textTheme.bodyMedium)),
        ],
      ),
    );
  }
}
