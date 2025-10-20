import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../src/design/colors.dart';

class HeaderNav extends StatelessWidget {
  const HeaderNav({super.key});

  @override
  Widget build(BuildContext context) {
    final items = const ['Community', 'About', 'Support', 'Contact'];
    return LayoutBuilder(
      builder: (context, constraints) {
        final w = constraints.maxWidth;
        final isCompact = w < 800; // mobile & small tablet
        final hPad = isCompact ? 16.0 : 48.0;
        final vPad = isCompact ? 12.0 : 24.0;
        if (isCompact) {
          return Padding(
            padding: EdgeInsets.symmetric(horizontal: hPad, vertical: vPad),
            child: Row(
              children: [
                Text('Notosan',
                    style: GoogleFonts.playfairDisplay(
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                      color: AppColors.pale,
                      letterSpacing: .4,
                    )),
                const Spacer(),
                IconButton(
                  tooltip: 'Menu',
                  onPressed: () {
                    showModalBottomSheet(
                      context: context,
                      backgroundColor: const Color(0xFF150F25),
                      shape: const RoundedRectangleBorder(
                        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
                      ),
                      builder: (_) {
                        return SafeArea(
                          child: Padding(
                            padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                ...items.map((e) => ListTile(
                                      title: Text(e,
                                          style: GoogleFonts.inter(
                                            color: AppColors.pale,
                                            fontSize: 16,
                                            fontWeight: FontWeight.w600,
                                          )),
                                      onTap: () => Navigator.pop(context),
                                    )),
                                const SizedBox(height: 8),
                                OutlinedButton(
                                  style: OutlinedButton.styleFrom(
                                    foregroundColor: AppColors.pale,
                                    side: BorderSide(color: AppColors.pale.withOpacity(.7)),
                                    padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
                                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                                  ),
                                  onPressed: () => Navigator.pop(context),
                                  child: Text('Register', style: GoogleFonts.inter(fontWeight: FontWeight.w700)),
                                )
                              ],
                            ),
                          ),
                        );
                      },
                    );
                  },
                  icon: Icon(Icons.menu, color: AppColors.pale.withOpacity(.95)),
                )
              ],
            ),
          );
        }

        // Wide layout
        return Padding(
          padding: EdgeInsets.symmetric(horizontal: hPad, vertical: vPad),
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
      },
    );
  }
}
