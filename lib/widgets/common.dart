import 'package:flutter/material.dart';
import '../theme.dart';
import '../models/models.dart';

class EtchLogo extends StatelessWidget {
  const EtchLogo({super.key, this.light = false, this.size = 28});
  final bool light;
  final double size;

  @override
  Widget build(BuildContext context) {
    final color = light ? Colors.white : EtchColors.ink;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: size,
          height: size,
          decoration: BoxDecoration(
            color: light ? Colors.white.withValues(alpha: 0.12) : EtchColors.tealSoft,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: light ? Colors.white24 : EtchColors.line),
          ),
          child: Icon(Icons.auto_awesome, size: size * 0.58, color: light ? EtchColors.teal : EtchColors.tealDeep),
        ),
        const SizedBox(width: 10),
        Text(
          'etch',
          style: TextStyle(
            fontSize: size * 0.9,
            fontWeight: FontWeight.w800,
            letterSpacing: -0.8,
            color: color,
            height: 1,
          ),
        ),
      ],
    );
  }
}

class Pill extends StatelessWidget {
  const Pill({super.key, required this.label, this.icon, this.dark = false, this.tone});
  final String label;
  final IconData? icon;
  final bool dark;
  final Color? tone;

  @override
  Widget build(BuildContext context) {
    final bg = tone ?? (dark ? Colors.white.withValues(alpha: 0.1) : EtchColors.tealSoft);
    final fg = dark ? Colors.white : EtchColors.tealDeep;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
      decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(999)),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[Icon(icon, size: 14, color: fg), const SizedBox(width: 6)],
          Text(label, style: TextStyle(color: fg, fontSize: 12, fontWeight: FontWeight.w700)),
        ],
      ),
    );
  }
}

class PrimaryButton extends StatelessWidget {
  const PrimaryButton({super.key, required this.label, required this.onPressed, this.icon, this.invert = false, this.expand = false});
  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;
  final bool invert;
  final bool expand;

  @override
  Widget build(BuildContext context) {
    final child = ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: invert ? Colors.white : EtchColors.ink,
        foregroundColor: invert ? EtchColors.ink : Colors.white,
        disabledBackgroundColor: EtchColors.line,
        elevation: 0,
        padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 16),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      ),
      child: Row(
        mainAxisSize: expand ? MainAxisSize.max : MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(label, style: const TextStyle(fontWeight: FontWeight.w700)),
          if (icon != null) ...[const SizedBox(width: 10), Icon(icon, size: 18)],
        ],
      ),
    );
    return expand ? SizedBox(width: double.infinity, child: child) : child;
  }
}

class GhostButton extends StatelessWidget {
  const GhostButton({super.key, required this.label, required this.onPressed, this.icon, this.expand = false});
  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;
  final bool expand;

  @override
  Widget build(BuildContext context) {
    final child = OutlinedButton(
      onPressed: onPressed,
      style: OutlinedButton.styleFrom(
        foregroundColor: EtchColors.ink,
        side: const BorderSide(color: EtchColors.line),
        padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 16),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        backgroundColor: Colors.white,
      ),
      child: Row(
        mainAxisSize: expand ? MainAxisSize.max : MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(label, style: const TextStyle(fontWeight: FontWeight.w700)),
          if (icon != null) ...[const SizedBox(width: 10), Icon(icon, size: 18)],
        ],
      ),
    );
    return expand ? SizedBox(width: double.infinity, child: child) : child;
  }
}

class SectionHeading extends StatelessWidget {
  const SectionHeading({
    super.key,
    required this.eyebrow,
    required this.title,
    this.subtitle,
    this.action,
  });
  final String eyebrow;
  final String title;
  final String? subtitle;
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(eyebrow.toUpperCase(), style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w800, letterSpacing: 1.6, color: EtchColors.tealDeep)),
        const SizedBox(height: 10),
        Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Expanded(child: Text(title, style: Theme.of(context).textTheme.displayMedium)),
            if (action != null) ...[const SizedBox(width: 16), action!],
          ],
        ),
        if (subtitle != null) ...[
          const SizedBox(height: 12),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 640),
            child: Text(subtitle!, style: Theme.of(context).textTheme.bodyLarge),
          ),
        ],
      ],
    );
  }
}

class TutorialCover extends StatelessWidget {
  const TutorialCover({super.key, required this.tutorial, this.height = 170, this.radius = 20});
  final Tutorial tutorial;
  final double height;
  final double radius;

  @override
  Widget build(BuildContext context) {
    final palettes = [
      [const Color(0xFF8FB6BE), const Color(0xFFD8E8EA)],
      [const Color(0xFFD8CDB8), const Color(0xFFF3EEE6)],
      [const Color(0xFF4A4A4B), const Color(0xFF7A7A7B)],
      [const Color(0xFF93B79C), const Color(0xFFDCEADF)],
    ];
    final colors = palettes[tutorial.imageTone % palettes.length];
    final dark = tutorial.imageTone == 2;
    return Container(
      height: height,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(radius),
        gradient: LinearGradient(colors: colors, begin: Alignment.topLeft, end: Alignment.bottomRight),
      ),
      child: Stack(
        children: [
          Positioned(right: -20, top: -20, child: _blob(120, Colors.white.withValues(alpha: dark ? 0.08 : 0.35))),
          Positioned(left: 24, bottom: -30, child: _blob(100, Colors.white.withValues(alpha: dark ? 0.06 : 0.25))),
          Positioned(
            left: 20,
            top: 20,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: dark ? 0.14 : 0.75),
                borderRadius: BorderRadius.circular(999),
              ),
              child: Text(
                tutorial.category,
                style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: dark ? Colors.white : EtchColors.ink),
              ),
            ),
          ),
          Center(
            child: Icon(
              _iconFor(tutorial.category),
              size: 54,
              color: dark ? Colors.white.withValues(alpha: 0.9) : EtchColors.ink.withValues(alpha: 0.55),
            ),
          ),
          Positioned(
            right: 16,
            bottom: 16,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              decoration: BoxDecoration(color: Colors.black.withValues(alpha: 0.18), borderRadius: BorderRadius.circular(999)),
              child: Text(tutorial.duration, style: const TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.w700)),
            ),
          ),
        ],
      ),
    );
  }

  Widget _blob(double size, Color color) => Container(width: size, height: size, decoration: BoxDecoration(color: color, shape: BoxShape.circle));

  IconData _iconFor(String category) {
    switch (category) {
      case 'Design':
        return Icons.brush_outlined;
      case 'Development':
        return Icons.code_rounded;
      case 'Business':
        return Icons.trending_up_rounded;
      case 'Mathematics':
        return Icons.calculate_outlined;
      case 'Languages':
        return Icons.translate_rounded;
      case 'Science':
        return Icons.science_outlined;
      default:
        return Icons.school_outlined;
    }
  }
}

String initials(String name) {
  final parts = name.trim().split(RegExp(r'\s+'));
  if (parts.isEmpty) return '?';
  if (parts.length == 1) return parts.first.substring(0, 1).toUpperCase();
  return (parts[0].substring(0, 1) + parts[1].substring(0, 1)).toUpperCase();
}

class Avatar extends StatelessWidget {
  const Avatar({super.key, required this.name, this.size = 44, this.light = false});
  final String name;
  final double size;
  final bool light;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: light ? Colors.white.withValues(alpha: 0.16) : EtchColors.tealSoft,
        border: Border.all(color: light ? Colors.white24 : EtchColors.line),
      ),
      alignment: Alignment.center,
      child: Text(
        initials(name),
        style: TextStyle(fontWeight: FontWeight.w800, fontSize: size * 0.34, color: light ? Colors.white : EtchColors.tealDeep),
      ),
    );
  }
}

class RatingRow extends StatelessWidget {
  const RatingRow({super.key, required this.rating, this.count, this.light = false});
  final double rating;
  final int? count;
  final bool light;

  @override
  Widget build(BuildContext context) {
    final color = light ? Colors.white70 : EtchColors.muted;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        const Icon(Icons.star_rounded, size: 16, color: Color(0xFFE3B455)),
        const SizedBox(width: 4),
        Text(rating.toStringAsFixed(1), style: TextStyle(fontWeight: FontWeight.w700, fontSize: 13, color: light ? Colors.white : EtchColors.ink)),
        if (count != null) ...[
          const SizedBox(width: 4),
          Text('($count)', style: TextStyle(fontSize: 12, color: color)),
        ],
      ],
    );
  }
}

class InfoChip extends StatelessWidget {
  const InfoChip({super.key, required this.icon, required this.label});
  final IconData icon;
  final String label;
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 15, color: EtchColors.muted),
        const SizedBox(width: 6),
        Text(label, style: const TextStyle(fontSize: 12, color: EtchColors.muted, fontWeight: FontWeight.w600)),
      ],
    );
  }
}
