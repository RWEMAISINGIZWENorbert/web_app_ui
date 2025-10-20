import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../src/design/colors.dart';

class HeaderNav extends StatelessWidget {
  const HeaderNav({super.key});

  @override
  Widget build(BuildContext context) {
    final items = ['Community', 'About', 'Support', 'Contact'];
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 48, vertical: 24),
      child: Row(
        children: [
          Text('Notosan',
              style: GoogleFonts.playfairDisplay(
                fontSize: 24,
                fontWeight: FontWeight.w700,
                color: AppColors.pale,
                letterSpacing: .5,
              )),
          const Spacer(),
          Wrap(
            spacing: 36,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              ...items.map((e) => Text(e,
                  style: GoogleFonts.inter(
                    color: AppColors.pale.withOpacity(.92),
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ))),
              OutlinedButton(
                style: OutlinedButton.styleFrom(
                  foregroundColor: AppColors.pale,
                  side: BorderSide(color: AppColors.pale.withOpacity(.7)),
                  padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
                ),
                onPressed: () {},
                child: Text('Register', style: GoogleFonts.inter(fontWeight: FontWeight.w600)),
              )
            ],
          )
        ],
      ),
    );
  }
}
