import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../core/api/ribaat_api.dart';
import '../../theme/ribaat_theme.dart';

class LessonPlayerPage extends StatefulWidget {
  const LessonPlayerPage({
    super.key,
    required this.courseId,
    required this.lessonId,
  });

  final String courseId;
  final String lessonId;

  @override
  State<LessonPlayerPage> createState() => _LessonPlayerPageState();
}

class _LessonPlayerPageState extends State<LessonPlayerPage> {
  late Future<LessonDetail> _lessonFuture;

  @override
  void initState() {
    super.initState();
    _lessonFuture = _loadLesson();
  }

  @override
  void didUpdateWidget(LessonPlayerPage oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.courseId != widget.courseId ||
        oldWidget.lessonId != widget.lessonId) {
      _lessonFuture = _loadLesson();
    }
  }

  Future<LessonDetail> _loadLesson() {
    return context.read<RibaatApiDataSource>().lesson(
          courseSlug: widget.courseId,
          lessonId: widget.lessonId,
        );
  }

  void _reload() {
    setState(() {
      _lessonFuture = _loadLesson();
    });
  }

  Future<void> _markComplete(LessonDetail detail) async {
    await context.read<RibaatApiDataSource>().markLessonComplete(
          courseSlug: widget.courseId,
          lessonId: detail.lesson.id,
        );
    _reload();
  }

  @override
  Widget build(BuildContext context) {
    final tokens = RibaatThemeTokens.of(context);

    return FutureBuilder<LessonDetail>(
      future: _lessonFuture,
      builder: (context, snapshot) {
        final detail = snapshot.data;
        return Scaffold(
          appBar: AppBar(
            title: Text(detail?.lesson.title ?? 'مشغل الدرس'),
            leading: IconButton(
              onPressed: () => context.go('/courses'),
              tooltip: 'العودة',
              icon: const Icon(Icons.arrow_forward),
            ),
          ),
          body: SafeArea(
            child: _LessonBody(
              snapshot: snapshot,
              courseId: widget.courseId,
              lessonId: widget.lessonId,
              onRetry: _reload,
            ),
          ),
          bottomNavigationBar: detail == null
              ? null
              : SafeArea(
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
                            onPressed: detail.previousLessonId == null
                                ? null
                                : () => context.go(
                                      '/courses/${widget.courseId}/lessons/${detail.previousLessonId}',
                                    ),
                            icon: const Icon(Icons.navigate_next),
                            label: const Text('السابق'),
                          ),
                        ),
                        SizedBox(width: tokens.space3),
                        Expanded(
                          child: FilledButton.icon(
                            onPressed: () => _markComplete(detail),
                            icon: const Icon(Icons.check_circle_outline),
                            label: const Text('إتمام الدرس'),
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

class _LessonBody extends StatelessWidget {
  const _LessonBody({
    required this.snapshot,
    required this.courseId,
    required this.lessonId,
    required this.onRetry,
  });

  final AsyncSnapshot<LessonDetail> snapshot;
  final String courseId;
  final String lessonId;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final tokens = RibaatThemeTokens.of(context);

    if (snapshot.connectionState != ConnectionState.done) {
      return const Center(child: CircularProgressIndicator());
    }
    if (snapshot.hasError) {
      return _LessonMessage(
        title: 'تعذر تحميل الدرس',
        message: 'تحقق من تشغيل الخادم أو بيانات الدرس ثم أعد المحاولة.',
        onRetry: onRetry,
      );
    }

    final detail = snapshot.data;
    if (detail == null) {
      return _LessonMessage(
        title: 'لا توجد بيانات',
        message: 'لا يحتوي هذا الدرس على بيانات قابلة للعرض حالياً.',
        onRetry: onRetry,
      );
    }

    return SingleChildScrollView(
      padding: EdgeInsets.all(tokens.space5),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1180),
          child: LayoutBuilder(
            builder: (context, constraints) {
              final isWide = constraints.maxWidth >= 920;
              final details = _LessonDetails(detail: detail);
              if (isWide) {
                return Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(flex: 7, child: _PlayerPanel(detail: detail)),
                    SizedBox(width: tokens.space5),
                    Expanded(flex: 3, child: details),
                  ],
                );
              }
              return Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  _PlayerPanel(detail: detail),
                  SizedBox(height: tokens.space5),
                  details,
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}

class _PlayerPanel extends StatelessWidget {
  const _PlayerPanel({required this.detail});

  final LessonDetail detail;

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
                  const Icon(
                    Icons.play_circle_fill,
                    size: 72,
                    color: RibaatTheme.paper0,
                  ),
                  SizedBox(height: tokens.space2),
                  Text(
                    detail.media.source.isEmpty
                        ? 'مصدر الدرس'
                        : detail.media.source,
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
        Text(detail.course.title, style: theme.textTheme.headlineSmall),
        SizedBox(height: tokens.space1),
        Text(
          detail.lesson.title,
          style: theme.textTheme.bodyMedium,
        ),
        if (detail.media.embedUrl.isNotEmpty ||
            detail.media.url.isNotEmpty) ...[
          SizedBox(height: tokens.space3),
          SelectableText(
            detail.media.embedUrl.isNotEmpty
                ? detail.media.embedUrl
                : detail.media.url,
            style: theme.textTheme.bodySmall,
          ),
        ],
      ],
    );
  }
}

class _LessonDetails extends StatelessWidget {
  const _LessonDetails({required this.detail});

  final LessonDetail detail;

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
            _MetaLine(label: 'الدورة', value: detail.course.slug),
            _MetaLine(label: 'الدرس', value: detail.lesson.id),
            SizedBox(height: tokens.space4),
            ClipRRect(
              borderRadius: BorderRadius.circular(999),
              child: LinearProgressIndicator(
                value: detail.lessons.isEmpty
                    ? 0
                    : detail.completedCount / detail.lessons.length,
                minHeight: 8,
              ),
            ),
            SizedBox(height: tokens.space3),
            Text(
              '${detail.completedCount} من ${detail.lessons.length} دروس مكتملة',
              style: theme.textTheme.bodySmall,
            ),
            SizedBox(height: tokens.space5),
            Text('قائمة الدروس', style: theme.textTheme.titleMedium),
            SizedBox(height: tokens.space2),
            for (final lesson in detail.lessons)
              ListTile(
                dense: true,
                contentPadding: EdgeInsets.zero,
                leading: Icon(
                  lesson.isCompleted
                      ? Icons.check_circle_outline
                      : Icons.play_arrow_rounded,
                ),
                title: Text(lesson.title),
                onTap: () => context.go(
                  '/courses/${detail.course.slug}/lessons/${lesson.id}',
                ),
              ),
            if (detail.resources.isNotEmpty) ...[
              SizedBox(height: tokens.space4),
              Text('المرفقات', style: theme.textTheme.titleMedium),
              SizedBox(height: tokens.space2),
              for (final resource in detail.resources)
                ListTile(
                  dense: true,
                  contentPadding: EdgeInsets.zero,
                  leading: const Icon(Icons.attach_file),
                  title: Text(resource.title),
                  subtitle: Text(resource.kind),
                ),
            ],
          ],
        ),
      ),
    );
  }
}

class _LessonMessage extends StatelessWidget {
  const _LessonMessage({
    required this.title,
    required this.message,
    required this.onRetry,
  });

  final String title;
  final String message;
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
            Icon(Icons.video_library_outlined,
                size: 48, color: tokens.green700),
            SizedBox(height: tokens.space3),
            Text(title, style: theme.textTheme.titleLarge),
            SizedBox(height: tokens.space2),
            Text(message, textAlign: TextAlign.center),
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
