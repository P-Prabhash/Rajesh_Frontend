import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/theme/app_colors.dart';

class JewelleryMenuItem extends StatefulWidget {
  final String title;
  final String iconSvgPath;
  final bool isSelected;
  final bool isCollapsed;
  final VoidCallback onTap;

  const JewelleryMenuItem({
    super.key,
    required this.title,
    required this.iconSvgPath,
    required this.isSelected,
    this.isCollapsed = false,
    required this.onTap,
  });

  @override
  State<JewelleryMenuItem> createState() => _JewelleryMenuItemState();
}

class _JewelleryMenuItemState extends State<JewelleryMenuItem> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final showCompact = widget.isCollapsed || constraints.maxWidth < 100;

        return MouseRegion(
          onEnter: (_) => setState(() => _isHovered = true),
          onExit: (_) => setState(() => _isHovered = false),
          child: Container(
            margin: EdgeInsets.symmetric(
              horizontal: showCompact ? 6 : 12,
              vertical: 3,
            ),
            child: Material(
              color: widget.isSelected
                  ? AppColors.primary
                  : (_isHovered ? const Color(0x33D6A443) : Colors.transparent),
              borderRadius: BorderRadius.circular(10),
              child: InkWell(
                onTap: widget.onTap,
                borderRadius: BorderRadius.circular(10),
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: showCompact ? 8 : 14,
                    vertical: 11,
                  ),
                  child: showCompact
                      ? Center(
                          child: SvgPicture.asset(
                            widget.iconSvgPath,
                            width: 20,
                            height: 20,
                            colorFilter: ColorFilter.mode(
                              widget.isSelected ? Colors.white : AppColors.primaryLight,
                              BlendMode.srcIn,
                            ),
                          ),
                        )
                      : Row(
                          children: [
                            SvgPicture.asset(
                              widget.iconSvgPath,
                              width: 20,
                              height: 20,
                              colorFilter: ColorFilter.mode(
                                widget.isSelected ? Colors.white : AppColors.primaryLight,
                                BlendMode.srcIn,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Text(
                                widget.title,
                                style: GoogleFonts.poppins(
                                  fontSize: 13.5,
                                  color: widget.isSelected ? Colors.white : AppColors.textLight,
                                  fontWeight: widget.isSelected
                                      ? FontWeight.bold
                                      : FontWeight.w500,
                                ),
                                overflow: TextOverflow.ellipsis,
                                maxLines: 1,
                              ),
                            ),
                            if (widget.isSelected) ...[
                              const SizedBox(width: 4),
                              Container(
                                width: 6,
                                height: 6,
                                decoration: const BoxDecoration(
                                  color: Colors.white,
                                  shape: BoxShape.circle,
                                ),
                              ),
                            ],
                          ],
                        ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
