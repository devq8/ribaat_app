import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../theme/ribaat_theme.dart';

class StudentDashboardPage extends StatelessWidget {
  const StudentDashboardPage({super.key});

  static const _courses = [
    _DashboardCourse('ثلاثة الأصول', 'عبد العزيز العيدان', 100, '4 من 4 دروس'),
    _DashboardCourse(
        'متن الورقات في أصول الفقه', 'عبد العزيز العيدان', 62, '5 من 8 دروس'),
    _DashboardCourse('الأربعين النووية', 'أنس اليتامى', 18, '2 من 11 درساً'),
    _DashboardCourse('مقدمة في السيرة', 'أنس اليتامى', 0, 'لم تبدأ بعد'),
  ];

  static const _trackSteps = [
    _TrackStep('ثلاثة الأصول', 'مكتملة', Icons.check_circle_outline),
    _TrackStep('القواعد الأربع', 'مكتملة', Icons.check_circle_outline),
    _TrackStep('متن الورقات في أصول الفقه', 'قيد الدراسة - 62%',
        Icons.play_circle_outline),
    _TrackStep('مقدمة في السيرة', 'متاحة للبدء', Icons.radio_button_unchecked),
    _TrackStep(
        'الأربعين النووية', 'مقفلة حتى إتمام المتطلب', Icons.lock_outline),
  ];

  @override
  Widget build(BuildContext context) {
    final tokens = RibaatThemeTokens.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('لوحة الطالب'),
        actions: [
          IconButton(
            onPressed: () => context.go('/courses'),
            tooltip: 'الدورات',
            icon: const Icon(Icons.menu_book_outlined),
          ),
        ],
      ),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final isWide = constraints.maxWidth >= 900;
            return SingleChildScrollView(
              padding: EdgeInsets.all(isWide ? tokens.space8 : tokens.space5),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 1180),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      _WelcomePanel(isWide: isWide),
                      SizedBox(height: tokens.space6),
                      if (isWide)
                        const Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(flex: 5, child: _TrackPanel()),
                            SizedBox(width: 24),
                            Expanded(flex: 7, child: _CoursesPanel()),
                          ],
                        )
                      else ...[
                        const _TrackPanel(),
                        SizedBox(height: tokens.space6),
                        const _CoursesPanel(),
                      ],
                      SizedBox(height: tokens.space6),
                      const _RecommendedPanel(),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class _WelcomePanel extends StatelessWidget {
  const _WelcomePanel({required this.isWide});

  final bool isWide;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final tokens = RibaatThemeTokens.of(context);

    return DecoratedBox(
      decoration: BoxDecoration(
        color: tokens.surfaceBrand,
        borderRadius: BorderRadius.circular(tokens.radiusLarge),
      ),
      child: Padding(
        padding: EdgeInsets.all(isWide ? tokens.space8 : tokens.space5),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'مرحباً ماجد',
              style: theme.textTheme.headlineMedium?.copyWith(
                color: RibaatTheme.paper0,
              ),
            ),
            SizedBox(height: tokens.space2),
            Text(
              '3 دورات قيد الدراسة - دورة مكتملة - شهادة واحدة صادرة',
              style: theme.textTheme.bodyLarge?.copyWith(
                color: RibaatTheme.paper0.withValues(alpha: 0.88),
              ),
            ),
            SizedBox(height: tokens.space5),
            FilledButton.icon(
              onPressed: () =>
                  context.go('/courses/sample-course/lessons/sample-lesson'),
              icon: const Icon(Icons.play_arrow_rounded),
              label: const Text('متابعة الدراسة'),
              style: FilledButton.styleFrom(
                backgroundColor: RibaatTheme.paper0,
                foregroundColor: tokens.green800,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _TrackPanel extends StatelessWidget {
  const _TrackPanel();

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
            Text('المسار الدراسي', style: theme.textTheme.titleLarge),
            SizedBox(height: tokens.space1),
            Text(
              'رباط الحنابلة - المستوى الأول',
              style: theme.textTheme.bodyMedium,
            ),
            SizedBox(height: tokens.space4),
            ClipRRect(
              borderRadius: BorderRadius.circular(999),
              child: const LinearProgressIndicator(value: 0.62, minHeight: 8),
            ),
            SizedBox(height: tokens.space5),
            for (final step in StudentDashboardPage._trackSteps)
              _TrackStepTile(step: step),
          ],
        ),
      ),
    );
  }
}

class _TrackStepTile extends StatelessWidget {
  const _TrackStepTile({required this.step});

  final _TrackStep step;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final tokens = RibaatThemeTokens.of(context);

    return Padding(
      padding: EdgeInsets.only(bottom: tokens.space3),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(step.icon, color: tokens.green700, size: 22),
          SizedBox(width: tokens.space3),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(step.title, style: theme.textTheme.titleSmall),
                Text(step.subtitle, style: theme.textTheme.bodySmall),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _CoursesPanel extends StatelessWidget {
  const _CoursesPanel();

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
            Text('دوراتي', style: theme.textTheme.titleLarge),
            SizedBox(height: tokens.space4),
            LayoutBuilder(
              builder: (context, constraints) {
                final columns = constraints.maxWidth >= 620 ? 2 : 1;
                return GridView.builder(
                  itemCount: StudentDashboardPage._courses.length,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: columns,
                    crossAxisSpacing: tokens.space4,
                    mainAxisSpacing: tokens.space4,
                    childAspectRatio: columns == 1 ? 2.8 : 1.45,
                  ),
                  itemBuilder: (context, index) {
                    return _DashboardCourseCard(
                      course: StudentDashboardPage._courses[index],
                    );
                  },
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _DashboardCourseCard extends StatelessWidget {
  const _DashboardCourseCard({required this.course});

  final _DashboardCourse course;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final tokens = RibaatThemeTokens.of(context);

    return DecoratedBox(
      decoration: BoxDecoration(
        color: tokens.surfaceSunken,
        borderRadius: BorderRadius.circular(tokens.radiusMedium),
        border: Border.all(color: tokens.borderSubtle),
      ),
      child: Padding(
        padding: EdgeInsets.all(tokens.space4),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(course.title, style: theme.textTheme.titleSmall),
            Text('د. ${course.instructor}', style: theme.textTheme.bodySmall),
            const Spacer(),
            LinearProgressIndicator(value: course.progress / 100),
            SizedBox(height: tokens.space2),
            Text(course.meta, style: theme.textTheme.bodySmall),
          ],
        ),
      ),
    );
  }
}

class _RecommendedPanel extends StatelessWidget {
  const _RecommendedPanel();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final tokens = RibaatThemeTokens.of(context);

    return Card(
      child: Padding(
        padding: EdgeInsets.all(tokens.space5),
        child: Row(
          children: [
            Icon(Icons.auto_stories_outlined, color: tokens.brown700),
            SizedBox(width: tokens.space3),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('ماذا تدرس بعد ذلك؟',
                      style: theme.textTheme.titleMedium),
                  Text(
                    'توصيات أولية ستتصل لاحقاً ببيانات التسجيل والمسارات.',
                    style: theme.textTheme.bodySmall,
                  ),
                ],
              ),
            ),
            OutlinedButton(
              onPressed: () => context.go('/courses'),
              child: const Text('تصفح'),
            ),
          ],
        ),
      ),
    );
  }
}

class _DashboardCourse {
  const _DashboardCourse(this.title, this.instructor, this.progress, this.meta);

  final String title;
  final String instructor;
  final int progress;
  final String meta;
}

class _TrackStep {
  const _TrackStep(this.title, this.subtitle, this.icon);

  final String title;
  final String subtitle;
  final IconData icon;
}
