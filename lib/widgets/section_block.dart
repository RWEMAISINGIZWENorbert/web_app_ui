import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../src/design/colors.dart';

class SectionBlock extends StatelessWidget {
  final String eyebrow;
  final String title;
  final String body;
  final bool alignRight; // if true: content right, art left (placeholder)

  const SectionBlock({
    super.key,
    required this.eyebrow,
    required this.title,
    required this.body,
    required this.alignRight,
  });

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isWide = size.width >= 1100;

    final content = Expanded(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: isWide ? 64 : 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(eyebrow,
                style: GoogleFonts.inter(
                    color: AppColors.pale.withOpacity(.7),
                    fontWeight: FontWeight.w500,
                    letterSpacing: 0.3)),
            const SizedBox(height: 12),
            Text(title,
                style: GoogleFonts.playfairDisplay(
                  color: AppColors.pale,
                  fontSize: isWide ? 84 : 56,
                  height: 1.0,
                  fontWeight: FontWeight.w700,
                )),
            const SizedBox(height: 12),
            Container(
              width: 120,
              height: 2,
              color: AppColors.pale.withOpacity(.35),
            ),
            const SizedBox(height: 16),
            Text(
              body,
              style: GoogleFonts.inter(
                color: AppColors.pale.withOpacity(.92),
                height: 1.6,
                fontSize: 14,
              ),
            ),
            const SizedBox(height: 24),
            Row(
              children: [
                Container(width: 36, height: 2, color: AppColors.pale.withOpacity(.75)),
                const SizedBox(width: 12),
                Text('Learn more',
                    style: GoogleFonts.inter(
                        color: AppColors.pale,
                        fontWeight: FontWeight.w600)),
              ],
            )
          ],
        ),
      ),
    );

    final art = Expanded(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: isWide ? 64 : 24, vertical: 24),
        child: AspectRatio(
          aspectRatio: 4 / 3,
          child: DecoratedBox(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(24),
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  AppColors.midPurple.withOpacity(.35),
                  AppColors.plum.withOpacity(.2),
                ],
              ),
            ),
            child: const SizedBox.expand(), // placeholder for illustration layer
          ),
        ),
      ),
    );

    return Padding(
      padding: EdgeInsets.symmetric(vertical: isWide ? 96 : 56),
      child: SizedBox(
        height: isWide ? 640 : null,
        child: isWide
            ? Row(children: alignRight ? [art, content] : [content, art])
            : Column(children: [content, art]),
      ),
    );
  }
}
