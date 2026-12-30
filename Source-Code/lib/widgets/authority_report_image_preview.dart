import 'package:flutter/material.dart';

import '../models/authority_report.dart';
import 'signal_photo_preview.dart';

class AuthorityReportImagePreview extends StatelessWidget {
  const AuthorityReportImagePreview({
    super.key,
    required this.report,
    required this.width,
    required this.height,
    this.onTap,
  });

  final AuthorityReport report;
  final double width;
  final double height;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return SignalPhotoPreview(
      faultType: report.faultType,
      photoCaption: report.photoCaption,
      width: width,
      height: height,
      onTap: onTap,
    );
  }
}
