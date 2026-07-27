import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../core/api/ribaat_api.dart';
import '../../theme/ribaat_theme.dart';

class StudentDashboardPage extends StatefulWidget {
  const StudentDashboardPage({super.key});

  @override
  State<StudentDashboardPage> createState() => _StudentDashboardPageState();
}

class _StudentDashboardPageState extends State<StudentDashboardPage> {
  late Future<StudentDashboardData> _dashboardFuture;

  @override
  void initState() {
    super.initState();
    _dashboardFuture = _loadDashboard();
  }

  Future<StudentDashboardData> _loadDashboard() {
    return context.read<RibaatApiDataSource>().studentDashboard();
  }

  void _reload() {
    setState(() {
      _dashboardFuture = _loadDashboard();
    });
  }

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
        child: FutureBuilder<StudentDashboardData>(
          future: _dashboardFuture,
          builder: (context, snapshot) {
            if (snapshot.connectionState != ConnectionState.done) {
              return const Center(child: CircularProgressIndicator());
            }
            if (snapshot.hasError) {
              return _DashboardMessage(onRetry: _reload);
            }
            final data = snapshot.data;
            if (data == null) {
              return _DashboardMessage(onRetry: _reload);
            }
            return LayoutBuilder(
              builder: (context, constraints) {
                final isWide = constraints.maxWidth >= 900;
                return SingleChildScrollView(
                  padding:
                      EdgeInsets.all(isWide ? tokens.space8 : tokens.space5),
                  child: Center(
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 1180),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          _WelcomePanel(isWide: isWide, data: data),
                          SizedBox(height: tokens.space6),
                          if (isWide)
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(
                                  flex: 5,
                                  child: _TrackPanel(steps: data.trackSteps),
                                ),
                                const SizedBox(width: 24),
                                Expanded(
                                  flex: 7,
                                  child: _CoursesPanel(
                                    courses: data.enrolledCourses,
                                  ),
                                ),
                              ],
                            )
                          else ...[
                            _TrackPanel(steps: data.trackSteps),
                            SizedBox(height: tokens.space6),
                            _CoursesPanel(courses: data.enrolledCourses),
                          ],
                          SizedBox(height: tokens.space6),
                          _RecommendedPanel(
                            courses: data.recommendedCourses,
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }
}

class _WelcomePanel extends StatelessWidget {
  const _WelcomePanel({required this.isWide, required this.data});

  final bool isWide;
  final StudentDashboardData data;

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
              'مرحباً ${data.studentName}',
              style: theme.textTheme.headlineMedium?.copyWith(
                color: RibaatTheme.paper0,
              ),
            ),
            SizedBox(height: tokens.space2),
            Text(
              '${data.inProgressCount} دورات قيد الدراسة - ${data.completedCount} مكتملة - ${data.certificatesCount} شهادة',
              style: theme.textTheme.bodyLarge?.copyWith(
                color: RibaatTheme.paper0.withValues(alpha: 0.88),
              ),
            ),
            SizedBox(height: tokens.space5),
            FilledButton.icon(
              onPressed: data.enrolledCourses.isEmpty
                  ? () => context.go('/courses')
                  : () {
                      final course = data.enrolledCourses.first;
                      final lessonId = course.firstLessonId ?? 'first';
                      context.go('/courses/${course.slug}/lessons/$lessonId');
                    },
              icon: const Icon(Icons.play_arrow_rounded),
              label: Text(
                data.enrolledCourses.isEmpty
                    ? 'تصفح الدورات'
                    : 'متابعة الدراسة',
              ),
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
  const _TrackPanel({required this.steps});

  final List<TrackStepData> steps;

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
            if (steps.isEmpty)
              Text('لا توجد مسارات مسجلة حالياً',
                  style: theme.textTheme.bodyMedium)
            else
              for (final step in steps) _TrackStepTile(step: step),
          ],
        ),
      ),
    );
  }
}

class _TrackStepTile extends StatelessWidget {
  const _TrackStepTile({required this.step});

  final TrackStepData step;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final tokens = RibaatThemeTokens.of(context);

    return Padding(
      padding: EdgeInsets.only(bottom: tokens.space3),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(_iconForState(step.state), color: tokens.green700, size: 22),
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

  IconData _iconForState(String state) {
    return switch (state) {
      'completed' || 'earned' => Icons.check_circle_outline,
      'current' => Icons.play_circle_outline,
      'locked' => Icons.lock_outline,
      _ => Icons.radio_button_unchecked,
    };
  }
}

class _CoursesPanel extends StatelessWidget {
  const _CoursesPanel({required this.courses});

  final List<DashboardCourse> courses;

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
                if (courses.isEmpty) {
                  return Text(
                    'لا توجد دورات مسجلة حالياً',
                    style: theme.textTheme.bodyMedium,
                  );
                }
                return GridView.builder(
                  itemCount: courses.length,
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
                      course: courses[index],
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

  final DashboardCourse course;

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
  const _RecommendedPanel({required this.courses});

  final List<CourseSummary> courses;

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
                    courses.isEmpty
                        ? 'لا توجد توصيات حالياً.'
                        : courses.map((course) => course.title).join(' - '),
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

class _DashboardMessage extends StatelessWidget {
  const _DashboardMessage({required this.onRetry});

  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final tokens = RibaatThemeTokens.of(context);

    return Center(
      child: Padding(
        padding: EdgeInsets.all(tokens.space6),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.dashboard_outlined, size: 48, color: tokens.green700),
            SizedBox(height: tokens.space3),
            Text('تعذر تحميل لوحة الطالب', style: theme.textTheme.titleLarge),
            SizedBox(height: tokens.space2),
            const Text('تحقق من تشغيل الخادم ثم أعد المحاولة.'),
            SizedBox(height: tokens.space4),
            FilledButton(
              onPressed: onRetry,
              child: const Text('إعادة المحاولة'),
            ),
          ],
        ),
      ),
    );
  }
}
