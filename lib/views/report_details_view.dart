import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import '../models/scan_model.dart';

class ReportDetailsView extends StatelessWidget {
  final ScanModel scan;

  const ReportDetailsView({Key? key, required this.scan}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final isError = scan.className == 'invalid_image' || scan.className == 'error';
    final classColor = _getClassColor(scan.className);

    return Scaffold(
      appBar: AppBar(
        title: Text('medical_report'.tr, style: const TextStyle(fontFamily: 'Cairo')),
        centerTitle: true,
        backgroundColor: const Color(0xFF4DB6AC),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Time
            Align(
              alignment: Alignment.centerLeft, // Or right depending on locale
              child: Text(
                DateFormat('yyyy-MM-dd HH:mm').format(DateTime.parse(scan.date)),
                style: TextStyle(
                  color: Colors.grey,
                  fontSize: 14,
                ),
              ),
            ),
            const SizedBox(height: 20),
            
            // Image
            ClipRRect(
              borderRadius: BorderRadius.circular(15),
              child: Image.file(
                File(scan.imagePath),
                height: 300,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    height: 300,
                    color: Colors.grey[300],
                    child: const Center(child: Icon(Icons.broken_image, size: 50)),
                  );
                },
              ),
            ),
             const SizedBox(height: 24),
            
            // Result Card
             Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: isDark ? const Color(0xFF424242) : Colors.grey[100],
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: isError ? Colors.red.withOpacity(0.5) : classColor.withOpacity(0.5),
                  width: 1,
                ),
              ),
              child: Column(
                children: [
                  Text(
                    'result'.tr,
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: isDark ? Colors.white70 : Colors.black54,
                      fontFamily: 'Cairo',
                    ),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        isError ? Icons.error_outline : Icons.check_circle_outline,
                        color: isError ? Colors.red : classColor,
                        size: 28,
                      ),
                      const SizedBox(width: 12),
                      Text(
                        _translateClass(scan.className),
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: isError ? Colors.red : classColor,
                          fontFamily: 'Cairo',
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            
            if (!isError) ...[
              const SizedBox(height: 20),
              // Confidence
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                decoration: BoxDecoration(
                  color: isDark ? const Color(0xFF424242) : Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'confidence'.tr,
                          style: TextStyle(fontWeight: FontWeight.bold, fontFamily: 'Cairo'),
                        ),
                        Text(
                          '${(scan.confidence * 100).toStringAsFixed(1)}%',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: classColor,
                            fontSize: 18,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(4),
                      child: LinearProgressIndicator(
                        value: scan.confidence,
                        minHeight: 8,
                        backgroundColor: isDark ? Colors.grey[700] : Colors.grey[300],
                        valueColor: AlwaysStoppedAnimation<Color>(classColor),
                      ),
                    ),
                  ],
                ),
              ),
            ]
          ],
        ),
      ),
    );
  }

  Color _getClassColor(String className) {
    switch (className.toLowerCase()) {
      case 'normal':
        return Colors.green;
      case 'scoliosis':
      case 'kyphosis':
      case 'slip': // Spondylolisthesis
      case 'lordosis':
        return Colors.orange;
      case 'herniated_disc':
        return Colors.red;
      case 'invalid_image':
        return Colors.red;
      default:
        return const Color(0xFF4DB6AC); // Teal default
    }
  }

  String _translateClass(String className) {
    switch (className.toLowerCase()) {
      case 'normal':
        return 'normal'.tr;
      case 'scoliosis':
        return 'scoliosis'.tr;
      case 'kyphosis':
        return 'kyphosis'.tr;
      case 'slip':
        return 'slip'.tr;
      case 'lordosis':
        return 'lordosis'.tr;
      case 'spondylolisthesis':
        return 'spondylolisthesis'.tr;
      case 'herniated_disc':
        return 'herniated_disc'.tr;
      case 'invalid_image':
        return 'invalid_image'.tr;
      default:
        return className;
    }
  }
}
