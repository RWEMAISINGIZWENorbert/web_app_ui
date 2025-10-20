import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../src/design/colors.dart';
import '../widgets/header_nav.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final pages = [
      _BackgroundPage(
        imagePath: 'assets/1.jpg',
        baseColor: const Color(0xFF1A1230),
        content: _PageContent(
          eyebrow: '01/Intro',
          title: 'Visite',
          body:
              "Journey to new frontiers. Journey to Noto Nature Park. Away from the manic energy of Japan's famous metropolis lies the ancient hamlet of Noto.",
          alignRight: false,
          cta: 'Start the Journey',
        ),
        animatedOverlay: const _BirdsOverlay(),
      ),
      _BackgroundPage(
        imagePath: 'assets/2.jpg',
        baseColor: const Color(0xFF0E0C26),
        content: _PageContent(
          eyebrow: '02/Experience',
          title: 'Tranquility',
          body:
              'Surprising and captivating in equal measure. Soaring peaks, lakes and endless waterfalls combine to form habitats for a biodiverse range of species.',
          alignRight: true,
          cta: 'Learn more',
        ),
        animatedOverlay: const _LightRaysOverlay(),
      ),
      _BackgroundPage(
        imagePath: 'assets/3.jpg',
        baseColor: const Color(0xFF0B0E1F),
        content: _PageContent(
          eyebrow: '03/Habitat',
          title: 'Biodiversity',
          body:
              "Noto is a region like no other. Forests and waterfalls combine to form diverse habitats—quiet, resilient and alive.",
          alignRight: false,
          cta: 'Discover',
        ),
      ),
    ];

    return Scaffold(
      backgroundColor: AppColors.blackPurple,
      body: Stack(
        children: [
          PageView(
            scrollDirection: Axis.vertical,
            children: pages,
          ),
          // Header overlay
          SafeArea(
            child: const HeaderNav(),
          ),
          // Optional footer credit overlay (minimal)
          Positioned(
            left: 0,
            right: 0,
            bottom: 16,
            child: Center(
              child: Text(
                '© Notosan – demo clone',
                style: GoogleFonts.inter(
                  color: Colors.white.withOpacity(.55),
                  fontSize: 12,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// Birds animation overlay for page 1
class _BirdsOverlay extends StatefulWidget {
  const _BirdsOverlay();
  @override
  State<_BirdsOverlay> createState() => _BirdsOverlayState();
}

class _BirdsOverlayState extends State<_BirdsOverlay>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(vsync: this, duration: const Duration(seconds: 10))
      ..repeat();
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _ctrl,
      builder: (context, _) {
        return CustomPaint(
          painter: _BirdsPainter(progress: _ctrl.value, color: Colors.white.withOpacity(.9)),
        );
      },
    );
  }
}

class _BirdsPainter extends CustomPainter {
  final double progress;
  final Color color;
  _BirdsPainter({required this.progress, required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;
    for (int i = 0; i < 10; i++) {
      final p = (progress + i * .08) % 1.0;
      final x = size.width * (0.05 + p * .9);
      final y = size.height * (0.22 + (i.isEven ? 0.02 : -0.02));
      // simple V-shaped wings
      final path = Path()
        ..moveTo(x, y)
        ..relativeLineTo(10, -6)
        ..moveTo(x, y)
        ..relativeLineTo(-10, -6);
      canvas.drawPath(path, paint);
    }
  }

  @override
  bool shouldRepaint(covariant _BirdsPainter oldDelegate) =>
      oldDelegate.progress != progress || oldDelegate.color != color;
}

// Light rays overlay for page 2
class _LightRaysOverlay extends StatefulWidget {
  const _LightRaysOverlay();
  @override
  State<_LightRaysOverlay> createState() => _LightRaysOverlayState();
}

class _LightRaysOverlayState extends State<_LightRaysOverlay>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(vsync: this, duration: const Duration(seconds: 6))
      ..repeat(reverse: true);
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _ctrl,
      builder: (context, _) {
        return CustomPaint(
          painter: _RaysPainter(progress: _ctrl.value),
        );
      },
    );
  }
}

class _RaysPainter extends CustomPainter {
  final double progress;
  _RaysPainter({required this.progress});

  @override
  void paint(Canvas canvas, Size size) {
    final shader = LinearGradient(
      colors: [
        Colors.white.withOpacity(0.0),
        Colors.white.withOpacity(0.25),
        Colors.white.withOpacity(0.0),
      ],
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
    ).createShader(Rect.fromLTWH(0, 0, size.width, size.height));

    final paint = Paint()
      ..shader = shader
      ..style = PaintingStyle.fill;

    final rayWidth = size.width * 0.12;
    final offset = progress * rayWidth;
    for (int i = -1; i < 6; i++) {
      final x = i * rayWidth + offset;
      final path = Path()
        ..moveTo(x, 0)
        ..lineTo(x + rayWidth * .5, 0)
        ..lineTo(x + rayWidth, size.height)
        ..lineTo(x + rayWidth * .5, size.height)
        ..close();
      canvas.drawPath(path, paint);
    }
  }

  @override
  bool shouldRepaint(covariant _RaysPainter oldDelegate) =>
      oldDelegate.progress != progress;
}

class _PageContent {
  final String eyebrow;
  final String title;
  final String body;
  final String cta;
  final bool alignRight;
  _PageContent({
    required this.eyebrow,
    required this.title,
    required this.body,
    required this.cta,
    required this.alignRight,
  });
}

class _BackgroundPage extends StatelessWidget {
  final String imagePath;
  final Color baseColor;
  final _PageContent content;
  final Widget? animatedOverlay;
  const _BackgroundPage({required this.imagePath, required this.baseColor, required this.content, this.animatedOverlay});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final w = size.width;
    final isDesktop = w >= 1100;
    final isTablet = w >= 800 && w < 1100;
    final isMobile = w < 800;
    return Container(
      color: baseColor,
      child: Stack(
        fit: StackFit.expand,
        children: [
          // Fullscreen background image
          Positioned.fill(
            child: Image.asset(
              imagePath,
              fit: BoxFit.cover,
              filterQuality: FilterQuality.high,
            ),
          ),
          // Optional animated overlay layer (birds, rays, etc.)
          if (animatedOverlay != null)
            Positioned.fill(child: IgnorePointer(child: animatedOverlay!)),
          // Subtle top-to-bottom vignette to aid readability (optional)
          Positioned.fill(
            child: IgnorePointer(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.black.withOpacity(0.15),
                      Colors.transparent,
                      Colors.black.withOpacity(0.28),
                    ],
                  ),
                ),
              ),
            ),
          ),
          // Overlay text
          Align(
            alignment: content.alignRight ? Alignment.centerRight : Alignment.centerLeft,
            child: Padding(
              padding: EdgeInsets.fromLTRB(
                isDesktop ? 96 : isTablet ? 48 : 16,
                isDesktop ? 96 : isTablet ? 64 : 40,
                isDesktop ? 96 : isTablet ? 48 : 16,
                isMobile ? 40 : 64,
              ),
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  maxWidth: isDesktop ? 760 : isTablet ? 640 : 520,
                ),
                child: _TitleBlock(content: content),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _TitleBlock extends StatelessWidget {
  final _PageContent content;
  const _TitleBlock({required this.content});

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.of(context).size.width;
    final bool isDesktop = w >= 1100;
    final bool isTablet = w >= 800 && w < 1100;
    final double titleSize = isDesktop ? 96 : isTablet ? 72 : 44;
    final double bodySize = isDesktop ? 15 : isTablet ? 14 : 13.5;
    final double eyebrowSize = isDesktop ? 13 : isTablet ? 12.5 : 12;
    final double dividerWidth = isDesktop ? 120 : isTablet ? 100 : 84;
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment:
          content.alignRight ? CrossAxisAlignment.end : CrossAxisAlignment.start,
      children: [
        Text(
          content.eyebrow,
          style: GoogleFonts.inter(
            color: Colors.white.withOpacity(.85),
            fontSize: eyebrowSize,
            letterSpacing: .3,
            fontWeight: FontWeight.w500,
          ),
          textAlign: content.alignRight ? TextAlign.right : TextAlign.left,
        ),
        const SizedBox(height: 10),
        Text(
          content.title,
          style: GoogleFonts.playfairDisplay(
            color: Colors.white,
            fontSize: titleSize,
            height: 0.98,
            fontWeight: FontWeight.w700,
            letterSpacing: 1.5,
          ),
          textAlign: content.alignRight ? TextAlign.right : TextAlign.left,
        ),
        const SizedBox(height: 12),
        Container(width: dividerWidth, height: 2, color: Colors.white.withOpacity(.5)),
        const SizedBox(height: 14),
        Text(
          content.body,
          style: GoogleFonts.inter(
            color: Colors.white.withOpacity(.92),
            height: 1.6,
            fontSize: bodySize,
          ),
          textAlign: content.alignRight ? TextAlign.right : TextAlign.left,
        ),
        const SizedBox(height: 18),
        Row(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment:
              content.alignRight ? MainAxisAlignment.end : MainAxisAlignment.start,
          children: [
            FilledButton(
              style: FilledButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: AppColors.blackPurple,
                padding: EdgeInsets.symmetric(
                  horizontal: isDesktop ? 18 : isTablet ? 16 : 14,
                  vertical: isDesktop ? 12 : isTablet ? 11 : 10,
                ),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
              ),
              onPressed: () {},
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    content.cta,
                    style: GoogleFonts.inter(
                      fontWeight: FontWeight.w600,
                      fontSize: isDesktop ? 14 : isTablet ? 13.5 : 13,
                    ),
                  ),
                  const SizedBox(width: 10),
                  const Icon(Icons.arrow_right_alt_rounded),
                ],
              ),
            ),
          ],
        )
      ],
    );
  }
}
