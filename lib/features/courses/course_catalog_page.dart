import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../core/api/ribaat_api.dart';
import '../../theme/ribaat_theme.dart';

class CourseCatalogPage extends StatefulWidget {
  const CourseCatalogPage({super.key});

  @override
  State<CourseCatalogPage> createState() => _CourseCatalogPageState();
}

class _CourseCatalogPageState extends State<CourseCatalogPage> {
  late Future<List<CourseSummary>> _coursesFuture;

  @override
  void initState() {
    super.initState();
    _coursesFuture = _loadCourses();
  }

  Future<List<CourseSummary>> _loadCourses() {
    return context.read<RibaatApiDataSource>().courses();
  }

  void _reload() {
    setState(() {
      _coursesFuture = _loadCourses();
    });
  }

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
            FutureBuilder<List<CourseSummary>>(
              future: _coursesFuture,
              builder: (context, snapshot) {
                final courses = snapshot.data ?? const <CourseSummary>[];
                if (snapshot.connectionState != ConnectionState.done) {
                  return const SliverFillRemaining(
                    hasScrollBody: false,
                    child: Center(child: CircularProgressIndicator()),
                  );
                }
                if (snapshot.hasError) {
                  return SliverFillRemaining(
                    hasScrollBody: false,
                    child: _CatalogueMessage(
                      icon: Icons.wifi_off_outlined,
                      title: 'تعذر تحميل الدورات',
                      message: 'تحقق من تشغيل الخادم ثم أعد المحاولة.',
                      actionLabel: 'إعادة المحاولة',
                      onPressed: _reload,
                    ),
                  );
                }
                if (courses.isEmpty) {
                  return const SliverFillRemaining(
                    hasScrollBody: false,
                    child: _CatalogueMessage(
                      icon: Icons.menu_book_outlined,
                      title: 'لا توجد دورات حالياً',
                      message: 'ستظهر الدورات هنا عند إضافتها في لوحة الإدارة.',
                    ),
                  );
                }
                return SliverPadding(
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
                            course: courses[index],
                          ),
                          childCount: courses.length,
                        ),
                      );
                    },
                  ),
                );
              },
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

  final CourseSummary course;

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
                      '/courses/${course.slug}/lessons/first',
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

class _CatalogueMessage extends StatelessWidget {
  const _CatalogueMessage({
    required this.icon,
    required this.title,
    required this.message,
    this.actionLabel,
    this.onPressed,
  });

  final IconData icon;
  final String title;
  final String message;
  final String? actionLabel;
  final VoidCallback? onPressed;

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
            Icon(icon, size: 48, color: tokens.green700),
            SizedBox(height: tokens.space3),
            Text(title, style: theme.textTheme.titleLarge),
            SizedBox(height: tokens.space2),
            Text(
              message,
              style: theme.textTheme.bodyMedium,
              textAlign: TextAlign.center,
            ),
            if (actionLabel != null && onPressed != null) ...[
              SizedBox(height: tokens.space4),
              FilledButton(
                onPressed: onPressed,
                child: Text(actionLabel!),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
