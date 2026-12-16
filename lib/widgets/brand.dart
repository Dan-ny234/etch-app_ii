import 'package:flutter/material.dart';
import '../theme.dart';

enum EtchLogoVariant { blue, white }

class EtchLogo extends StatelessWidget {
  const EtchLogo({super.key, this.height = 44, this.variant = EtchLogoVariant.blue});
  final double height;
  final EtchLogoVariant variant;

  @override
  Widget build(BuildContext context) {
    final asset = variant == EtchLogoVariant.blue ? 'assets/images/logo.png' : 'assets/images/logo2.png';
    return Image.asset(
      asset,
      height: height,
      fit: BoxFit.contain,
      semanticLabel: 'Etch',
    );
  }
}

class EtchLogoMark extends StatelessWidget {
  const EtchLogoMark({super.key, this.size = 44, this.light = false});
  final double size;
  final bool light;

  @override
  Widget build(BuildContext context) {
    // Use the white variant on colored/dark backgrounds, blue variant on light backgrounds.
    return EtchLogo(height: size, variant: light ? EtchLogoVariant.white : EtchLogoVariant.blue);
  }
}

class EtchWordmark extends StatelessWidget {
  const EtchWordmark({super.key, this.light = false, this.size = 30});
  final bool light;
  final double size;
  @override
  Widget build(BuildContext context) {
    // Wordmark is included in the logo asset; keep as optional fallback if needed.
    return Text(
      'Etch',
      style: TextStyle(
        fontSize: size,
        fontWeight: FontWeight.w900,
        letterSpacing: -0.8,
        color: light ? Colors.white : EtchColors.ink,
      ),
    );
  }
}

class SunsetBackground extends StatelessWidget {
  const SunsetBackground({super.key, required this.child});
  final Widget child;
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(gradient: EtchGradients.sunset),
      child: Stack(
        children: [
          const Positioned(top: -40, right: -20, child: _Glow(size: 180, color: Color(0x33FFFFFF))),
          const Positioned(top: 120, left: -30, child: _Glow(size: 140, color: Color(0x22FFFFFF))),
          const Positioned(bottom: 120, right: 20, child: _Glow(size: 120, color: Color(0x1AFFFFFF))),
          const Positioned(top: 90, right: 28, child: _MathFloat(icon: Icons.functions_rounded, angle: -0.2)),
          const Positioned(top: 180, left: 24, child: _MathFloat(icon: Icons.calculate_outlined, angle: 0.15)),
          const Positioned(bottom: 220, right: 34, child: _MathFloat(icon: Icons.square_foot_rounded, angle: 0.1)),
          const Positioned(bottom: 160, left: 30, child: _MathFloat(icon: Icons.pie_chart_outline_rounded, angle: -0.1)),
          SafeArea(child: child),
        ],
      ),
    );
  }
}

class _Glow extends StatelessWidget {
  const _Glow({required this.size, required this.color});
  final double size;
  final Color color;
  @override
  Widget build(BuildContext context) {
    return Container(width: size, height: size, decoration: BoxDecoration(shape: BoxShape.circle, color: color));
  }
}

class _MathFloat extends StatelessWidget {
  const _MathFloat({required this.icon, required this.angle});
  final IconData icon;
  final double angle;
  @override
  Widget build(BuildContext context) {
    return Transform.rotate(
      angle: angle,
      child: Icon(icon, size: 34, color: Colors.white.withValues(alpha: 0.18)),
    );
  }
}

class PrimaryBtn extends StatelessWidget {
  const PrimaryBtn({super.key, required this.label, required this.onPressed, this.loading = false, this.invert = false});
  final String label;
  final VoidCallback? onPressed;
  final bool loading;
  final bool invert;
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 52,
      child: ElevatedButton(
        onPressed: loading ? null : onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: invert ? Colors.white : EtchColors.blue,
          foregroundColor: invert ? EtchColors.blueDeep : Colors.white,
          elevation: 0,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        ),
        child: loading
            ? const SizedBox(width: 22, height: 22, child: CircularProgressIndicator(strokeWidth: 2))
            : Text(label, style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 16)),
      ),
    );
  }
}

class SecondaryBtn extends StatelessWidget {
  const SecondaryBtn({super.key, required this.label, required this.onPressed, this.light = false});
  final String label;
  final VoidCallback? onPressed;
  final bool light;
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 52,
      child: OutlinedButton(
        onPressed: onPressed,
        style: OutlinedButton.styleFrom(
          foregroundColor: light ? Colors.white : EtchColors.ink,
          side: BorderSide(color: light ? Colors.white70 : EtchColors.line),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        ),
        child: Text(label, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 16)),
      ),
    );
  }
}
