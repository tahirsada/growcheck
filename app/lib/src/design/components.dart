import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'theme.dart';
import 'tokens.dart';

/// Shared building blocks. Screens compose these instead of styling widgets one by one.

/// A white surface with a hairline border; optionally tappable.
class SurfaceCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry padding;
  final VoidCallback? onTap;
  final Color color;
  final Color borderColor;
  final double radius;
  final List<BoxShadow> shadow;
  const SurfaceCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(Space.lg),
    this.onTap,
    this.color = AppColors.surface,
    this.borderColor = AppColors.border,
    this.radius = Radii.lg,
    this.shadow = Elevations.none,
  });

  @override
  Widget build(BuildContext context) {
    final br = BorderRadius.circular(radius);
    return DecoratedBox(
      decoration: BoxDecoration(borderRadius: br, boxShadow: shadow),
      child: Material(
        color: color,
        shape: RoundedRectangleBorder(
          borderRadius: br,
          side: borderColor == Colors.transparent ? BorderSide.none : BorderSide(color: borderColor),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Padding(padding: padding, child: child),
        ),
      ),
    );
  }
}

/// A rounded square holding an icon, used to anchor rows and cards.
class IconBadge extends StatelessWidget {
  final IconData icon;
  final Color color;
  final Color background;
  final double size;
  const IconBadge(this.icon, {super.key, this.color = AppColors.primary, this.background = AppColors.mint, this.size = 44});
  @override
  Widget build(BuildContext context) => Container(
    width: size,
    height: size,
    decoration: BoxDecoration(color: background, borderRadius: BorderRadius.circular(size * 0.32)),
    child: Icon(icon, color: color, size: size * 0.52),
  );
}

/// Section title with an optional trailing action.
class SectionHeader extends StatelessWidget {
  final String title;
  final String? actionLabel;
  final VoidCallback? onAction;
  final EdgeInsetsGeometry padding;
  const SectionHeader(
    this.title, {
    super.key,
    this.actionLabel,
    this.onAction,
    this.padding = const EdgeInsets.fromLTRB(Space.xs, Space.xl, Space.xs, Space.md),
  });
  @override
  Widget build(BuildContext context) => Padding(
    padding: padding,
    child: Row(
      children: [
        Expanded(
          child: Semantics(header: true, child: Text(title, style: context.type.section)),
        ),
        if (actionLabel != null) TextButton(onPressed: onAction, child: Text(actionLabel!)),
      ],
    ),
  );
}

enum BannerTone { info, warm, caution }

/// Inline message with icon. Used for privacy, disclaimers and important notices.
class InfoBanner extends StatelessWidget {
  final IconData icon;
  final String? title;
  final String body;
  final BannerTone tone;
  const InfoBanner({super.key, required this.icon, this.title, required this.body, this.tone = BannerTone.info});
  @override
  Widget build(BuildContext context) {
    final (bg, fg, border) = switch (tone) {
      BannerTone.info => (AppColors.mintSoft, AppColors.primary, AppColors.mint),
      BannerTone.warm => (AppColors.accentSoft, AppColors.accentText, const Color(0xFFF2DFC2)),
      BannerTone.caution => (const Color(0xFFFCEFE6), AppColors.caution, const Color(0xFFF1D3BE)),
    };
    final t = context.type;
    return Container(
      padding: const EdgeInsets.all(Space.lg),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(Radii.lg),
        border: Border.all(color: border),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 2),
            child: Icon(icon, color: fg, size: IconSizes.md),
          ),
          const SizedBox(width: Space.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (title != null) ...[Text(title!, style: t.bodyStrong.copyWith(color: AppColors.text)), const SizedBox(height: Space.xxs)],
                Text(body, style: t.body.copyWith(color: AppColors.text, fontSize: 14)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Small rounded label (age range, duration, zone, badges).
class Pill extends StatelessWidget {
  final String text;
  final IconData? icon;
  final Color color;
  final Color background;
  const Pill(this.text, {super.key, this.icon, this.color = AppColors.deep, this.background = AppColors.surface});
  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: Space.sm + 2, vertical: Space.xs + 1),
    decoration: BoxDecoration(color: background, borderRadius: BorderRadius.circular(Radii.pill)),
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (icon != null) ...[Icon(icon, size: 16, color: color), const SizedBox(width: Space.xs + 2)],
        Flexible(
          child: Text(text, style: context.type.label.copyWith(color: color)),
        ),
      ],
    ),
  );
}

/// A full answer tile for questionnaire options: large target, clear selected state.
class AnswerTile extends StatelessWidget {
  final String label;
  final bool selected;
  final bool multi;
  final VoidCallback onTap;
  const AnswerTile({super.key, required this.label, required this.selected, required this.onTap, this.multi = false});
  @override
  Widget build(BuildContext context) {
    final reduce = MediaQuery.of(context).disableAnimations;
    final fg = selected ? Colors.white : AppColors.deep;
    return Semantics(
      selected: selected,
      button: true,
      inMutuallyExclusiveGroup: !multi,
      child: PopOnSelect(
        active: selected,
        child: AnimatedContainer(
          duration: reduce ? Duration.zero : Motion.fast,
          constraints: const BoxConstraints(minHeight: kTouchTarget),
          decoration: BoxDecoration(
            color: selected ? AppColors.primary : AppColors.surface,
            borderRadius: BorderRadius.circular(Radii.md),
            border: Border.all(color: selected ? AppColors.primary : AppColors.borderStrong, width: 1.2),
          ),
          child: Material(
            type: MaterialType.transparency,
            child: InkWell(
              borderRadius: BorderRadius.circular(Radii.md),
              onTap: () {
                HapticFeedback.selectionClick();
                onTap();
              },
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: Space.md, vertical: Space.sm),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      multi
                          ? (selected ? Icons.check_box_rounded : Icons.check_box_outline_blank_rounded)
                          : (selected ? Icons.check_circle_rounded : Icons.radio_button_unchecked_rounded),
                      size: 20,
                      color: selected ? Colors.white : AppColors.borderStrong,
                    ),
                    const SizedBox(width: Space.sm),
                    Flexible(
                      child: Text(
                        label,
                        style: context.type.body.copyWith(fontSize: 16, fontWeight: FontWeight.w600, color: fg),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Segmented progress: one segment per step, filled up to [value] (0..count).
class SegmentedProgress extends StatelessWidget {
  final int count;
  final double value;
  final double height;
  const SegmentedProgress({super.key, required this.count, required this.value, this.height = 6});
  @override
  Widget build(BuildContext context) => TweenAnimationBuilder<double>(
    // Starts at [value]; later changes glide to the new value.
    tween: Tween(begin: value, end: value),
    duration: MediaQuery.of(context).disableAnimations ? Duration.zero : Motion.slow,
    curve: Curves.easeOutCubic,
    builder: (context, v, _) => Row(
      children: [
        for (var i = 0; i < count; i++) ...[
          if (i > 0) const SizedBox(width: Space.xs),
          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(height),
              child: LinearProgressIndicator(value: (v - i).clamp(0.0, 1.0), minHeight: height, backgroundColor: AppColors.mint, color: AppColors.primary),
            ),
          ),
        ],
      ],
    ),
  );
}

/// Page dots for onboarding.
class StepDots extends StatelessWidget {
  final int count, index;
  const StepDots({super.key, required this.count, required this.index});
  @override
  Widget build(BuildContext context) {
    final reduce = MediaQuery.of(context).disableAnimations;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        for (var i = 0; i < count; i++)
          AnimatedContainer(
            duration: reduce ? Duration.zero : Motion.normal,
            margin: const EdgeInsets.symmetric(horizontal: 3),
            width: i == index ? 24 : 8,
            height: 8,
            decoration: BoxDecoration(color: i == index ? AppColors.primary : AppColors.borderStrong, borderRadius: BorderRadius.circular(4)),
          ),
      ],
    );
  }
}

/// Decorative illustration from assets/illustrations (hidden from screen readers).
class Illustration extends StatelessWidget {
  final String name;
  final double? height;
  const Illustration(this.name, {super.key, this.height});
  @override
  Widget build(BuildContext context) => ExcludeSemantics(
    child: Image.asset('assets/illustrations/$name.png', height: height, fit: BoxFit.contain, filterQuality: FilterQuality.medium),
  );
}

/// Calm empty state with an icon, message and optional action.
class EmptyState extends StatelessWidget {
  final IconData icon;
  final String title, body;
  final String? actionLabel;
  final VoidCallback? onAction;
  const EmptyState({super.key, required this.icon, required this.title, required this.body, this.actionLabel, this.onAction});
  @override
  Widget build(BuildContext context) => Center(
    child: SingleChildScrollView(
      padding: const EdgeInsets.all(Space.xxl),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 96,
            height: 96,
            decoration: const BoxDecoration(color: AppColors.mint, shape: BoxShape.circle),
            child: Icon(icon, size: IconSizes.xl, color: AppColors.primary),
          ),
          const SizedBox(height: Space.xl),
          Text(title, textAlign: TextAlign.center, style: context.type.section),
          const SizedBox(height: Space.sm),
          Text(
            body,
            textAlign: TextAlign.center,
            style: context.type.body.copyWith(color: AppColors.textMuted),
          ),
          if (actionLabel != null) ...[
            const SizedBox(height: Space.xl),
            FilledButton.icon(onPressed: onAction, icon: const Icon(Icons.arrow_forward_rounded), label: Text(actionLabel!)),
          ],
        ],
      ),
    ),
  );
}

/// A settings-style row: icon, title, optional subtitle and trailing widget.
class ListRow extends StatelessWidget {
  final IconData icon;
  final String title;
  final String? subtitle;
  final Widget? trailing;
  final VoidCallback? onTap;
  final Color iconColor;
  final Color iconBackground;
  final Color? titleColor;
  const ListRow({
    super.key,
    required this.icon,
    required this.title,
    this.subtitle,
    this.trailing,
    this.onTap,
    this.iconColor = AppColors.primary,
    this.iconBackground = AppColors.mintSoft,
    this.titleColor,
  });
  @override
  Widget build(BuildContext context) => InkWell(
    onTap: onTap,
    child: ConstrainedBox(
      constraints: const BoxConstraints(minHeight: 64),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: Space.lg, vertical: Space.md),
        child: Row(
          children: [
            IconBadge(icon, color: iconColor, background: iconBackground, size: 40),
            const SizedBox(width: Space.md),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    title,
                    style: context.type.cardTitle.copyWith(fontWeight: FontWeight.w600, color: titleColor),
                  ),
                  if (subtitle != null) Text(subtitle!, style: context.type.caption),
                ],
              ),
            ),
            if (trailing != null) ...[
              const SizedBox(width: Space.sm),
              trailing!,
            ] else if (onTap != null)
              const Icon(Icons.chevron_right_rounded, color: AppColors.textMuted),
          ],
        ),
      ),
    ),
  );
}

/// A group of [ListRow]s in one surface, separated by hairlines.
class RowGroup extends StatelessWidget {
  final List<Widget> children;
  const RowGroup({super.key, required this.children});
  @override
  Widget build(BuildContext context) => SurfaceCard(
    padding: EdgeInsets.zero,
    child: Column(
      children: [
        for (var i = 0; i < children.length; i++) ...[if (i > 0) const Divider(indent: 68), children[i]],
      ],
    ),
  );
}

/// A source reference shown under learn content (always left-to-right).
class SourceLink extends StatelessWidget {
  final String text;
  const SourceLink(this.text, {super.key});
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(top: Space.xs),
    child: Directionality(
      textDirection: TextDirection.ltr,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.only(top: 2),
            child: Icon(Icons.link_rounded, size: 14, color: AppColors.textMuted),
          ),
          const SizedBox(width: Space.xs + 2),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(fontFamily: 'NotoSans', fontSize: 11.5, height: 1.4, color: AppColors.textMuted),
            ),
          ),
        ],
      ),
    ),
  );
}

/// Bullet row with an icon, for lists of reasons, tips and steps.
class BulletRow extends StatelessWidget {
  final String text;
  final IconData icon;
  final Color color;
  const BulletRow(this.text, {super.key, this.icon = Icons.circle, this.color = AppColors.sage});
  @override
  Widget build(BuildContext context) {
    final dot = icon == Icons.circle;
    return Padding(
      padding: const EdgeInsets.only(bottom: Space.sm + 2),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 22,
            child: Padding(
              padding: EdgeInsets.only(top: dot ? 8 : 2),
              child: Icon(icon, size: dot ? 8 : 18, color: color),
            ),
          ),
          const SizedBox(width: Space.sm),
          Expanded(child: Text(text, style: context.type.body)),
        ],
      ),
    );
  }
}

/// Bottom action area with a top hairline; used under questionnaires and forms.
class BottomActionBar extends StatelessWidget {
  final List<Widget> children;
  const BottomActionBar({super.key, required this.children});
  @override
  Widget build(BuildContext context) => DecoratedBox(
    decoration: const BoxDecoration(
      color: AppColors.surface,
      border: Border(top: BorderSide(color: AppColors.border)),
    ),
    child: SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(Space.page, Space.md, Space.page, Space.md),
        child: Row(children: children),
      ),
    ),
  );
}

// ─────────────────────────────── Motion ───────────────────────────────
// Every animation below is skipped when reduce motion is on (MediaQuery.disableAnimations).

/// Fades and lifts its child in after [delay]. Use [index] to stagger lists.
class FadeSlideIn extends StatefulWidget {
  final Widget child;
  final int index;
  final Duration delay;
  final double offset;
  const FadeSlideIn({super.key, required this.child, this.index = 0, this.delay = Duration.zero, this.offset = 16});
  @override
  State<FadeSlideIn> createState() => _FadeSlideInState();
}

class _FadeSlideInState extends State<FadeSlideIn> with SingleTickerProviderStateMixin {
  late final _c = AnimationController(vsync: this, duration: const Duration(milliseconds: 460));
  late final _a = CurvedAnimation(parent: _c, curve: Curves.easeOutCubic);
  bool _started = false;
  Timer? _wait;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_started) return;
    _started = true;
    if (MediaQuery.of(context).disableAnimations) {
      _c.value = 1;
      return;
    }
    final wait = widget.delay + Duration(milliseconds: 70 * widget.index.clamp(0, 6));
    if (wait == Duration.zero) {
      _c.forward();
    } else {
      _wait = Timer(wait, _c.forward);
    }
  }

  @override
  void dispose() {
    _wait?.cancel();
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => AnimatedBuilder(
    animation: _a,
    child: widget.child,
    builder: (context, child) => Opacity(
      opacity: _a.value,
      child: Transform.translate(offset: Offset(0, widget.offset * (1 - _a.value)), child: child),
    ),
  );
}

/// A gentle, slow float for illustrations.
class FloatingArt extends StatefulWidget {
  final Widget child;
  final double amplitude;
  const FloatingArt({super.key, required this.child, this.amplitude = 6});
  @override
  State<FloatingArt> createState() => _FloatingArtState();
}

class _FloatingArtState extends State<FloatingArt> with SingleTickerProviderStateMixin {
  late final _c = AnimationController(vsync: this, duration: const Duration(milliseconds: 3200));

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (MediaQuery.of(context).disableAnimations) {
      _c.stop();
      _c.value = 0.5;
    } else if (!_c.isAnimating) {
      _c.repeat(reverse: true);
    }
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => AnimatedBuilder(
    animation: _c,
    child: widget.child,
    builder: (context, child) => Transform.translate(offset: Offset(0, widget.amplitude * (Curves.easeInOut.transform(_c.value) * 2 - 1)), child: child),
  );
}

/// A progress bar that fills from zero when it first appears.
class AnimatedBar extends StatelessWidget {
  final double value;
  final double height;
  final Color color;
  final Color background;
  const AnimatedBar({super.key, required this.value, this.height = 6, this.color = AppColors.primary, this.background = AppColors.mint});
  @override
  Widget build(BuildContext context) {
    final reduce = MediaQuery.of(context).disableAnimations;
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: reduce ? value : 0, end: value),
      duration: reduce ? Duration.zero : const Duration(milliseconds: 900),
      curve: Curves.easeOutCubic,
      builder: (context, v, _) => ClipRRect(
        borderRadius: BorderRadius.circular(height),
        child: LinearProgressIndicator(value: v.clamp(0.0, 1.0), minHeight: height, color: color, backgroundColor: background),
      ),
    );
  }
}

/// Counts up to [value] when it first appears.
class CountUp extends StatelessWidget {
  final int value;
  final Widget Function(BuildContext context, int value) builder;
  const CountUp({super.key, required this.value, required this.builder});
  @override
  Widget build(BuildContext context) {
    final reduce = MediaQuery.of(context).disableAnimations;
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: reduce ? value.toDouble() : 0, end: value.toDouble()),
      duration: reduce ? Duration.zero : const Duration(milliseconds: 900),
      curve: Curves.easeOutCubic,
      builder: (context, v, _) => builder(context, v.round()),
    );
  }
}

/// Plays a small "pop" whenever [active] turns true.
class PopOnSelect extends StatelessWidget {
  final bool active;
  final Widget child;
  const PopOnSelect({super.key, required this.active, required this.child});
  @override
  Widget build(BuildContext context) {
    if (MediaQuery.of(context).disableAnimations) return child;
    return TweenAnimationBuilder<double>(
      key: ValueKey(active),
      tween: Tween(begin: active ? 0.94 : 1, end: 1),
      duration: const Duration(milliseconds: 320),
      curve: Curves.easeOutBack,
      builder: (context, s, c) => Transform.scale(scale: s, child: c),
      child: child,
    );
  }
}

/// Wraps each widget in a staggered [FadeSlideIn], for page content.
List<Widget> stagger(List<Widget> children) => [for (final (i, w) in children.indexed) FadeSlideIn(index: i, child: w)];
