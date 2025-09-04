import 'package:flutter/material.dart';
import 'package:iknow/l10n.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';

class PdfViewer extends StatefulWidget {
  const PdfViewer({super.key, required this.pdfUrl});
  final String pdfUrl;
  @override
  State<PdfViewer> createState() => _PdfViewerState();
}

class _PdfViewerState extends State<PdfViewer> {
  final GlobalKey<SfPdfViewerState> pdfViewerKey = GlobalKey();
  final pdfController = PdfViewerController();
  bool hasError = false;

  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    pdfViewerKey.currentState?.dispose();
    pdfController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return hasError
        ? const ErrorWidget()
        : Padding(
            padding: const EdgeInsets.only(bottom: 16),
            child: RepaintBoundary(
              child: SfPdfViewer.network(
                widget.pdfUrl,
                onDocumentLoadFailed: (details) {
                  setState(() {
                    hasError = true;
                  });
                },
                controller: pdfController,
                key: pdfViewerKey,
              ),
            ),
          );
  }
}

class ErrorWidget extends StatelessWidget {
  const ErrorWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Center(
      child: Column(
        children: [
          Spacer(),
          Icon(
            Icons.picture_as_pdf,
            color: Colors.red,
            size: size.width * 0.5,
          ),
          Text(
            AppLocalizations.of(context)!.pdfExpired,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.titleMedium,
          ),
          Spacer(),
        ],
      ),
    );
  }
}
