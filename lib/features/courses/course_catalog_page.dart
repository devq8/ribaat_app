import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../theme/ribaat_theme.dart';

class CourseCatalogPage extends StatelessWidget {
  const CourseCatalogPage({super.key});

  static const _courses = [
    _CatalogCourse(
      id: 'sample-course',
      title: 'متن الورقات في أصول الفقه',
      instructor: 'عبد العزيز العيدان',
      category: 'أصول الفقه',
      level: 'مبتدئ',
      lessons: 8,
      duration: '05:40:00',
    ),
    _CatalogCourse(
      id: 'forty-hadith',
      title: 'الأربعين النووية',
      instructor: 'أنس اليتامى',
      category: 'حديث',
      level: 'مبتدئ',
      lessons: 11,
      duration: '06:20:00',
    ),
    _CatalogCourse(
      id: 'sirah-intro',
      title: 'مقدمة في السيرة',
      instructor: 'أنس اليتامى',
      category: 'سيرة',
      level: 'تمهيدي',
      lessons: 6,
      duration: '03:15:00',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final tokens = RibaatThemeTokens.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('الدورات'),
        actions: [
          TextButton.icon(
            onPressed: () => context.go('/login'),
            icon: const Icon(Icons.login),
            label: const Text('تسجيل الدخول'),
          ),
        ],
      ),
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverPadding(
              padding: EdgeInsets.fromLTRB(
                tokens.space5,
                tokens.space5,
                tokens.space5,
                tokens.space3,
              ),
              sliver: SliverToBoxAdapter(
                child: Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 980),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Text('استعراض الدورات',
                            style: theme.textTheme.headlineMedium),
                        SizedBox(height: tokens.space2),
                        Text(
                          'يمكن للزائر تصفح الدورات، وتحتاج مشاهدة الدروس إلى تسجيل الدخول.',
                          style: theme.textTheme.bodyMedium,
                        ),
                        SizedBox(height: tokens.space5),
                        TextField(
                          textInputAction: TextInputAction.search,
                          decoration: InputDecoration(
                            prefixIcon: const Icon(Icons.search),
                            hintText: 'ابحث باسم الدورة أو المدرس',
                            suffixIcon: IconButton(
                              onPressed: () {},
                              tooltip: 'خيارات التصفية',
                              icon: const Icon(Icons.tune),
                            ),
                          ),
                        ),
                        SizedBox(height: tokens.space4),
                        Wrap(
                          spacing: tokens.space2,
                          runSpacing: tokens.space2,
                          children: const [
                            _FilterChip(label: 'الكل', selected: true),
                            _FilterChip(label: 'الفقه'),
                            _FilterChip(label: 'الحديث'),
                            _FilterChip(label: 'السيرة'),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            SliverPadding(
              padding: EdgeInsets.fromLTRB(
                tokens.space5,
                tokens.space3,
                tokens.space5,
                tokens.space8,
              ),
              sliver: SliverLayoutBuilder(
                builder: (context, constraints) {
                  final width = constraints.crossAxisExtent;
                  final columns = width >= 920
                      ? 3
                      : width >= 620
                          ? 2
                          : 1;
                  return SliverGrid(
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: columns,
                      crossAxisSpacing: tokens.space4,
                      mainAxisSpacing: tokens.space4,
                      childAspectRatio: columns == 1 ? 2.05 : 1.18,
                    ),
                    delegate: SliverChildBuilderDelegate(
                      (context, index) => _CatalogCourseCard(
                        course: _courses[index],
                      ),
                      childCount: _courses.length,
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _FilterChip extends StatelessWidget {
  const _FilterChip({required this.label, this.selected = false});

  final String label;
  final bool selected;

  @override
  Widget build(BuildContext context) {
    return ChoiceChip(
      label: Text(label),
      selected: selected,
      onSelected: (_) {},
    );
  }
}

class _CatalogCourseCard extends StatelessWidget {
  const _CatalogCourseCard({required this.course});

  final _CatalogCourse course;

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
            Badge(
              label: Text(course.category),
              backgroundColor: tokens.brown100,
              textColor: tokens.brown700,
            ),
            SizedBox(height: tokens.space4),
            Text(course.title, style: theme.textTheme.titleLarge),
            SizedBox(height: tokens.space1),
            Text('د. ${course.instructor}', style: theme.textTheme.bodyMedium),
            const Spacer(),
            Text(
              '${course.lessons} دروس - ${course.duration} - ${course.level}',
              style: theme.textTheme.bodySmall,
            ),
            SizedBox(height: tokens.space4),
            Row(
              children: [
                Expanded(
                  child: FilledButton.icon(
                    onPressed: () => context.go(
                      '/courses/${course.id}/lessons/sample-lesson',
                    ),
                    icon: const Icon(Icons.play_arrow_rounded),
                    label: const Text('مشاهدة درس'),
                  ),
                ),
                SizedBox(width: tokens.space3),
                IconButton.outlined(
                  onPressed: () {},
                  tooltip: 'تفاصيل الدورة',
                  icon: const Icon(Icons.info_outline),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _CatalogCourse {
  const _CatalogCourse({
    required this.id,
    required this.title,
    required this.instructor,
    required this.category,
    required this.level,
    required this.lessons,
    required this.duration,
  });

  final String id;
  final String title;
  final String instructor;
  final String category;
  final String level;
  final int lessons;
  final String duration;
}
