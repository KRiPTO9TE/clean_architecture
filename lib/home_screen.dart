import 'dart:ui';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      body: Stack(
        children: [
          const _GlassBackground(),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 24, 20, 12),
              child: Column(
                children: [
                  _Header(textTheme: textTheme),
                  const SizedBox(height: 18),
                  const _HighlightCard(),
                  const SizedBox(height: 14),
                  const _QuickActions(),
                  const SizedBox(height: 16),
                  const Expanded(child: _SchedulePanel()),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header({required this.textTheme});

  final TextTheme textTheme;

  @override
  Widget build(BuildContext context) {
    final formattedDate = DateFormat('EEEE, HH:mm', context.locale.toString()).format(DateTime.now());

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              formattedDate,
              style: textTheme.labelMedium?.copyWith(
                color: Colors.white70,
                letterSpacing: 0.4,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              'header.title'.tr(),
              style: textTheme.headlineSmall?.copyWith(
                color: Colors.white,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
         _LanguageSwitcher(),
      ],
    );
  }
}

class _LanguageSwitcher extends StatelessWidget {
  const _LanguageSwitcher();

  @override
  Widget build(BuildContext context) {
    final locale = context.locale;
    final isEnglish = locale.languageCode == 'en';

    return _GlassCard(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      borderRadius: 16,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          _LanguagePill(
            label: 'EN',
            active: isEnglish,
            onTap: () => context.setLocale(const Locale('en', 'US')),
          ),
          const SizedBox(width: 8),
          _LanguagePill(
            label: 'ID',
            active: !isEnglish,
            onTap: () => context.setLocale(const Locale('id', 'ID')),
          ),
        ],
      ),
    );
  }
}

class _LanguagePill extends StatelessWidget {
  const _LanguagePill({
    required this.label,
    required this.active,
    required this.onTap,
  });

  final String label;
  final bool active;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: active ? Colors.white.withOpacity(0.2) : Colors.white.withOpacity(0.08),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: active ? Colors.white : Colors.white24,
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: Colors.white,
            fontWeight: active ? FontWeight.w800 : FontWeight.w600,
            letterSpacing: 0.6,
          ),
        ),
      ),
    );
  }
}

class _HighlightCard extends StatelessWidget {
  const _HighlightCard();

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    const progress = 0.68;

    return _GlassCard(
      padding: const EdgeInsets.all(18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  gradient: const LinearGradient(
                    colors: [_Palette.accentMint, _Palette.accentBlue],
                  ),
                ),
                child: Text(
                  'highlight.tag'.tr(),
                  style: textTheme.labelLarge?.copyWith(
                    color: _Palette.darkText,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              const Spacer(),
              Icon(Icons.waves_rounded, color: Colors.white.withOpacity(0.9)),
            ],
          ),
          const SizedBox(height: 14),
          Text(
            'highlight.title'.tr(),
            style: textTheme.headlineSmall?.copyWith(
              color: Colors.white,
              fontWeight: FontWeight.w700,
              height: 1.1,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            'highlight.subtitle'.tr(),
            style: textTheme.bodyMedium?.copyWith(
              color: Colors.white70,
              height: 1.35,
            ),
          ),
          const SizedBox(height: 16),
          _GlassProgress(value: progress),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'highlight.status'.tr(),
                style: textTheme.labelMedium?.copyWith(color: Colors.white70),
              ),
              Text(
                'highlight.progress'.tr(
                  args: [(progress * 100).round().toString()],
                ),
                style: textTheme.labelMedium?.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _QuickActions extends StatelessWidget {
  const _QuickActions();

  @override
  Widget build(BuildContext context) {
    final actions = [
      _QuickAction(
        icon: Icons.timer_rounded,
        label: 'quick_actions.focus'.tr(),
        tint: _Palette.accentMint,
      ),
      _QuickAction(
        icon: Icons.lightbulb_outline_rounded,
        label: 'quick_actions.idea'.tr(),
        tint: _Palette.accentBlue,
      ),
      _QuickAction(
        icon: Icons.analytics_outlined,
        label: 'quick_actions.report'.tr(),
        tint: _Palette.accentLilac,
      ),
    ];

    return Row(
      children: [
        for (final action in actions) ...[
          Expanded(child: action),
          if (action != actions.last) const SizedBox(width: 12),
        ],
      ],
    );
  }
}

class _QuickAction extends StatelessWidget {
  const _QuickAction({
    required this.icon,
    required this.label,
    required this.tint,
  });

  final IconData icon;
  final String label;
  final Color tint;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return _GlassCard(
      borderRadius: 18,
      padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 12),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: LinearGradient(
                colors: [
                  tint.withOpacity(0.85),
                  Colors.white.withOpacity(0.7),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: Icon(icon, color: _Palette.darkText),
          ),
          const SizedBox(height: 10),
          Text(
            label,
            textAlign: TextAlign.center,
            style: textTheme.labelLarge?.copyWith(
              color: Colors.white,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}

class _SchedulePanel extends StatelessWidget {
  const _SchedulePanel();

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final items = [
      _ScheduleItem(
        time: 'schedule.items.standup.time'.tr(),
        title: 'schedule.items.standup.title'.tr(),
        subtitle: 'schedule.items.standup.subtitle'.tr(),
        accent: _Palette.accentBlue,
      ),
      _ScheduleItem(
        time: 'schedule.items.deep_work.time'.tr(),
        title: 'schedule.items.deep_work.title'.tr(),
        subtitle: 'schedule.items.deep_work.subtitle'.tr(),
        accent: _Palette.accentMint,
      ),
      _ScheduleItem(
        time: 'schedule.items.mentoring.time'.tr(),
        title: 'schedule.items.mentoring.title'.tr(),
        subtitle: 'schedule.items.mentoring.subtitle'.tr(),
        accent: _Palette.accentLilac,
      ),
      _ScheduleItem(
        time: 'schedule.items.review.time'.tr(),
        title: 'schedule.items.review.title'.tr(),
        subtitle: 'schedule.items.review.subtitle'.tr(),
        accent: _Palette.accentBlue,
      ),
    ];

    return _GlassCard(
      padding: const EdgeInsets.all(18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'schedule.title'.tr(),
                style: textTheme.titleMedium?.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.w700,
                ),
              ),
              _GlassBadge(
                icon: Icons.add_rounded,
                label: 'schedule.add'.tr(),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Expanded(
            child: ListView.separated(
              itemBuilder: (context, index) => _ScheduleTile(item: items[index]),
              separatorBuilder: (_, __) => const SizedBox(height: 12),
              itemCount: items.length,
            ),
          ),
        ],
      ),
    );
  }
}

class _ScheduleTile extends StatelessWidget {
  const _ScheduleTile({required this.item});

  final _ScheduleItem item;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return _GlassCard(
      borderRadius: 16,
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      child: Row(
        children: [
          Container(
            height: 42,
            width: 42,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: LinearGradient(
                colors: [
                  item.accent.withOpacity(0.9),
                  Colors.white.withOpacity(0.7),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: const Icon(Icons.schedule_rounded, color: _Palette.darkText),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.title,
                  style: textTheme.titleMedium?.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  item.subtitle,
                  style: textTheme.bodyMedium?.copyWith(color: Colors.white70),
                ),
              ],
            ),
          ),
          _GlassBadge(
            label: item.time,
            icon: Icons.timelapse_rounded,
            tint: item.accent,
          ),
        ],
      ),
    );
  }
}

class _GlassProgress extends StatelessWidget {
  const _GlassProgress({required this.value});

  final double value;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 12,
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.12),
        borderRadius: BorderRadius.circular(12),
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final filledWidth = constraints.maxWidth * value.clamp(0, 1);
          return Stack(
            children: [
              Container(
                width: filledWidth,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  gradient: const LinearGradient(
                    colors: [_Palette.accentMint, _Palette.accentBlue],
                    begin: Alignment.centerLeft,
                    end: Alignment.centerRight,
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _GlassBadge extends StatelessWidget {
  const _GlassBadge({
    required this.label,
    this.icon,
    this.tint,
  });

  final String label;
  final IconData? icon;
  final Color? tint;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return _GlassCard(
      borderRadius: 30,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(
              icon,
              color: tint ?? Colors.white,
              size: 18,
            ),
            const SizedBox(width: 6),
          ],
          Text(
            label,
            style: textTheme.labelLarge?.copyWith(
              color: tint ?? Colors.white,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}

class _GlassBackground extends StatelessWidget {
  const _GlassBackground();

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [_Palette.backgroundDeep, _Palette.backgroundSoft],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Stack(
        children: const [
          Positioned(
            left: -60,
            top: -40,
            child: _GlowCircle(
              diameter: 220,
              colors: [_Palette.accentMint, _Palette.accentBlue],
            ),
          ),
          Positioned(
            right: -40,
            bottom: -30,
            child: _GlowCircle(
              diameter: 200,
              colors: [_Palette.accentLilac, _Palette.accentBlue],
            ),
          ),
        ],
      ),
    );
  }
}

class _GlowCircle extends StatelessWidget {
  const _GlowCircle({required this.diameter, required this.colors});

  final double diameter;
  final List<Color> colors;

  @override
  Widget build(BuildContext context) {
    return ImageFiltered(
      imageFilter: ImageFilter.blur(sigmaX: 60, sigmaY: 60),
      child: Container(
        width: diameter,
        height: diameter,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: RadialGradient(
            colors: [
              colors.first.withOpacity(0.75),
              colors.last.withOpacity(0.15),
            ],
          ),
        ),
      ),
    );
  }
}

class _GlassCard extends StatelessWidget {
  const _GlassCard({
    required this.child,
    this.padding = const EdgeInsets.all(16),
    this.borderRadius = 20,
  });

  final Widget child;
  final EdgeInsets padding;
  final double borderRadius;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(borderRadius),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 18, sigmaY: 18),
        child: Container(
          padding: padding,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(borderRadius),
            gradient: LinearGradient(
              colors: [
                Colors.white.withOpacity(0.16),
                Colors.white.withOpacity(0.07),
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            border: Border.all(
              color: Colors.white.withOpacity(0.35),
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.25),
                blurRadius: 20,
                offset: const Offset(0, 12),
              ),
            ],
          ),
          child: child,
        ),
      ),
    );
  }
}

class _ScheduleItem {
  const _ScheduleItem({
    required this.time,
    required this.title,
    required this.subtitle,
    required this.accent,
  });

  final String time;
  final String title;
  final String subtitle;
  final Color accent;
}

class _Palette {
  static const Color backgroundDeep = Color(0xFF0B1424);
  static const Color backgroundSoft = Color(0xFF12283F);
  static const Color accentMint = Color(0xFF7EF4FF);
  static const Color accentBlue = Color(0xFF6B8CFF);
  static const Color accentLilac = Color(0xFFC1A4FF);
  static const Color darkText = Color(0xFF0E1A2C);
}
