import 'package:flutter/material.dart';

import '../../../../../core/utils/app_size.dart';
import '../../../data/models/appointment_document_model.dart';

class DocumentCard extends StatelessWidget {
  const DocumentCard({
    super.key,
    required this.document,
    this.onPreview,
    this.onDownload,
  });

  final AppointmentDocumentModel document;

  final VoidCallback? onPreview;
  final VoidCallback? onDownload;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      margin: EdgeInsets.only(bottom: AppSize.h(16)),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.grey.shade200),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(.04),
            blurRadius: 12,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Padding(
        padding: EdgeInsets.all(AppSize.w(16)),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: AppSize.w(56),
              height: AppSize.w(56),
              decoration: BoxDecoration(
                color: _iconColor.withOpacity(.12),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Icon(_icon, color: _iconColor, size: 30),
            ),

            SizedBox(width: AppSize.w(16)),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    document.originalName,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),

                  SizedBox(height: AppSize.h(6)),

                  Text(
                    "${document.displayType} • ${document.formattedSize}",
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),

                  SizedBox(height: AppSize.h(14)),

                  Row(
                    children: [
                      if (document.hasPreview)
                        Expanded(
                          child: SizedBox(
                            height: 42,
                            child: OutlinedButton.icon(
                              onPressed: onPreview,
                              icon: const Icon(
                                Icons.visibility_outlined,
                                size: 18,
                              ),
                              label: const Text("Preview"),
                              style: OutlinedButton.styleFrom(
                                foregroundColor: Colors.blue,
                                backgroundColor: Colors.blue.withOpacity(.06),
                                side: BorderSide(
                                  color: Colors.blue.withOpacity(.18),
                                  width: 1.2,
                                ),
                                elevation: 0,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(14),
                                ),
                                textStyle: TextStyle(
                                  fontSize: AppSize.sp(12),
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ),
                        ),

                      if (document.hasPreview && document.hasDownload)
                        SizedBox(width: AppSize.w(10)),

                      if (document.hasDownload)
                        Expanded(
                          child: SizedBox(
                            height: 42,
                            child: OutlinedButton.icon(
                              onPressed: onDownload,
                              icon: const Icon(
                                Icons.download_rounded,
                                size: 18,
                              ),
                              label: const Text("Download"),
                              style: OutlinedButton.styleFrom(
                                foregroundColor: Colors.green,
                                backgroundColor: Colors.green.withOpacity(.06),
                                side: BorderSide(
                                  color: Colors.green.withOpacity(.18),
                                  width: 1.2,
                                ),
                                elevation: 0,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(14),
                                ),
                                textStyle: TextStyle(
                                  fontSize: AppSize.sp(12),
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  IconData get _icon {
    if (document.isImage) {
      return Icons.image_rounded;
    }

    if (document.isPdf) {
      return Icons.picture_as_pdf_rounded;
    }

    if (document.isWord) {
      return Icons.description_rounded;
    }

    if (document.isExcel) {
      return Icons.table_chart_rounded;
    }

    return Icons.insert_drive_file_rounded;
  }

  Color get _iconColor {
    if (document.isImage) {
      return Colors.green;
    }

    if (document.isPdf) {
      return Colors.red;
    }

    if (document.isWord) {
      return Colors.indigo;
    }

    if (document.isExcel) {
      return Colors.teal;
    }

    return Colors.blueGrey;
  }
}
