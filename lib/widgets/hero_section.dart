import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../src/design/colors.dart';

class HeroSection extends StatefulWidget {
  const HeroSection({super.key});

  @override
  State<HeroSection> createState() => _HeroSectionState();
}

class _HeroSectionState extends State<HeroSection>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    )..forward();
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isWide = size.width >= 1100;

    return SizedBox(
      height: math.max(640, size.height * 0.82),
      child: Stack(
        children: [
          // Sky gradient placeholder (to be replaced by asset layers later)
          Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    const Color(0xFF2B1E5B),
                    AppColors.blackPurple,
                  ],
                ),
              ),
            ),
          ),

          // Parallax mountain placeholder
          AnimatedBuilder(
            animation: _ctrl,
            builder: (context, _) {
              final t = Curves.easeOut.transform(_ctrl.value);
              return Align(
                alignment: Alignment.bottomCenter,
                child: Transform.translate(
                  offset: Offset(0, (1 - t) * 28),
                  child: Opacity(
                    opacity: t,
                    child: Container(
                      width: isWide ? size.width * .8 : size.width * .92,
                      height: math.max(260, size.height * .38),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(24),
                        gradient: const LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [Color(0xFFF9A34B), Color(0xFF9B3F57)],
                        ),
                      ),
                    ),
                  ),
                ),
              );
            },
          ),

          // Title & CTA
          Align(
            alignment: Alignment.centerLeft,
            child: Padding(
              padding: EdgeInsets.symmetric(
                horizontal: isWide ? 96 : 32,
              ),
              child: ConstrainedBox(
                constraints: BoxConstraints(maxWidth: isWide ? 720 : 560),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(Icons.auto_awesome, color: AppColors.pale.withOpacity(.8)),
                        const SizedBox(width: 10),
                        Text(
                          'Journey to new frontiers. Journey to Noto Nature Park',
                          style: GoogleFonts.inter(
                            color: AppColors.pale.withOpacity(.9),
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 18),
                    AnimatedBuilder(
                      animation: _ctrl,
                      builder: (context, _) {
                        final t = Curves.easeOutCubic.transform(_ctrl.value);
                        return Transform.translate(
                          offset: Offset(0, (1 - t) * 24),
                          child: Opacity(
                            opacity: t,
                            child: Text(
                              'VISITE',
                              textAlign: TextAlign.left,
                              style: GoogleFonts.playfairDisplay(
                                color: AppColors.pale,
                                fontSize: isWide ? 132 : 92,
                                height: 0.95,
                                fontWeight: FontWeight.w700,
                                letterSpacing: 2,
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                    const SizedBox(height: 14),
                    Text(
                      'Away from the manic energy of Japan\'s famous metropolis lies the ancient hamlet of Noto. Surprising and captivating in equal measure.',
                      style: GoogleFonts.inter(
                        color: AppColors.pale.withOpacity(.92),
                        height: 1.5,
                        fontSize: 14,
                      ),
                    ),
                    const SizedBox(height: 22),
                    _CTAButton(
                      onPressed: () {},
                      label: 'Start the Journey',
                    ),
                  ],
                ),
              ),
            ),
          ),

          // Simple animated birds placeholder
          Positioned.fill(
            child: IgnorePointer(
              child: AnimatedBuilder(
                animation: _ctrl,
                builder: (context, _) {
                  final t = Curves.easeInOut.transform(_ctrl.value);
                  return CustomPaint(
                    painter: _BirdsPainter(progress: t, color: AppColors.pale.withOpacity(.9)),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _BirdsPainter extends CustomPainter {
  final double progress;
  final Color color;
  _BirdsPainter({required this.progress, required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = color..style = PaintingStyle.fill;
    for (int i = 0; i < 7; i++) {
      final p = (progress + i * .12) % 1.0;
      final x = size.width * (0.15 + p * .65);
      final y = size.height * (0.28 + math.sin(p * math.pi * 2) * 0.06);
      canvas.drawCircle(Offset(x, y), 2.2, paint);
      canvas.drawCircle(Offset(x + 6, y + 1.2), 1.6, paint);
    }
  }

  @override
  bool shouldRepaint(covariant _BirdsPainter oldDelegate) =>
      oldDelegate.progress != progress || oldDelegate.color != color;
}

class _CTAButton extends StatelessWidget {
  final VoidCallback onPressed;
  final String label;
  const _CTAButton({required this.onPressed, required this.label});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        FilledButton(
          style: FilledButton.styleFrom(
            backgroundColor: Colors.white,
            foregroundColor: AppColors.blackPurple,
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          ),
          onPressed: onPressed,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(label, style: GoogleFonts.inter(fontWeight: FontWeight.w600)),
              const SizedBox(width: 10),
              const Icon(Icons.arrow_right_alt_rounded),
            ],
          ),
        ),
      ],
    );
  }
}
