import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import '../services/spine_api_service.dart';
import '../controllers/auth_controller.dart';
import 'package:path_provider/path_provider.dart'; // For saving images
import 'package:path/path.dart' as path; // For path manipulation
import '../services/database_helper.dart'; // Database Helper
import '../models/scan_model.dart'; // Scan Model

import 'home/drawer_widget.dart'; // Import Drawer

class SpineScanPage extends StatefulWidget {
  const SpineScanPage({Key? key}) : super(key: key);

  @override
  State<SpineScanPage> createState() => _SpineScanPageState();
}

class _SpineScanPageState extends State<SpineScanPage> {
  final GlobalKey<ScaffoldState> _scaffoldKey =
      GlobalKey<ScaffoldState>(); // Key for Drawer

  // متغير لتخزين الصورة المختارة
  File? _selectedImage;

  // متغيرات لتخزين نتائج التحليل
  String? _predictedClass;
  double? _confidence;
  Map<String, dynamic>? _probs;
  String? _reportText;

  // متغير لتخزين وقت الفحص
  DateTime? _scanTime;

  // متغير لحالة التحميل
  bool _isLoading = false;

  // متغير لتخزين رسالة الخطأ
  String? _errorMessage;

  // instance من SpineApiService
  final SpineApiService _apiService = SpineApiService();

  // instance من ImagePicker
  final ImagePicker _imagePicker = ImagePicker();

  /// دالة لاختيار صورة من المعرض
  Future<void> _pickImageFromGallery() async {
    try {
      final XFile? pickedFile = await _imagePicker.pickImage(
        source: ImageSource.gallery,
        imageQuality: 85,
      );

      if (pickedFile != null) {
        setState(() {
          _selectedImage = File(pickedFile.path);
          // إعادة تعيين النتائج السابقة
          _resetResults();
        });
      }
    } catch (e) {
      setState(() {
        _errorMessage = 'فشل في اختيار الصورة: ${e.toString()}';
      });
    }
  }

  /// دالة لرفع الصورة وتحليلها
  Future<void> _uploadAndAnalyzeImage() async {
    if (_selectedImage == null) {
      _showErrorSnackbar('الرجاء اختيار صورة أولاً');
      return;
    }

    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    // عرض dialog التحميل
    _showLoadingDialog();

    try {
      // استدعاء دالة رفع الصورة
      final Map<String, dynamic> result =
          await _apiService.uploadSpineImage(_selectedImage!);

      // إخفاء dialog التحميل
      if (mounted) Navigator.of(context).pop();

      // استخراج النتائج من الاستجابة
      var predictedClass = result['class'] as String?;
      final confidence = (result['confidence'] as num?)?.toDouble();
      var reportText = result['report'] as String?;

      debugPrint('🟢 API class: $predictedClass, confidence: $confidence');

      // تطبيق منطق العتبة في Flutter
      if (confidence != null && confidence <= 0.70) {
        predictedClass = 'invalid_image';
        reportText = 'عذراً، الصورة المدخلة لا تبدو كصورة أشعة واضحة للعمود الفقري أو أن جودتها منخفضة جداً.\n\nيرجى التأكد من:\n1. أن الصورة هي أشعة X-ray للعمود الفقري.\n2. الصورة واضحة وليست ضبابية.\n3. الإضاءة جيدة ولا توجد انعكاسات قوية.';
      }

      debugPrint('🟢 Final class in Flutter: $predictedClass, confidence: $confidence');

      setState(() {
        _predictedClass = predictedClass;
        _confidence = confidence;
        _probs = result['probs'] as Map<String, dynamic>?;
        _reportText = reportText;
        _scanTime = DateTime.now();
        _isLoading = false;
      });

      // Save to local database
      if (predictedClass != null && confidence != null && _selectedImage != null) {
        await _saveScanToHistory(
          predictedClass,
          confidence,
          _selectedImage!,
        );
      }
    } catch (e) {
      // إخفاء dialog التحميل
      if (mounted) Navigator.of(context).pop();

      setState(() {
        _errorMessage = e.toString().replaceAll('Exception: ', '');
        _isLoading = false;
      });

      _showErrorSnackbar(_errorMessage!);
    }
  }

  /// عرض dialog التحميل
  void _showLoadingDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return WillPopScope(
          onWillPop: () async => false,
          child: Dialog(
            backgroundColor: Colors.transparent,
            child: Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: Theme.of(context).brightness == Brightness.dark
                    ? Colors.grey[900]
                    : Colors.white,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const CircularProgressIndicator(
                    valueColor:
                        AlwaysStoppedAnimation<Color>(Color(0xFF4DB6AC)),
                  ),
                  const SizedBox(height: 20),
                  Text(
                    'analyzing'.tr,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Theme.of(context).brightness == Brightness.dark
                          ? Colors.white
                          : Colors.black87,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'analyzing_desc'.tr,
                    style: TextStyle(
                      fontSize: 14,
                      color: Theme.of(context).brightness == Brightness.dark
                          ? Colors.white70
                          : Colors.black54,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  /// عرض رسالة خطأ
  void _showErrorSnackbar(String message) {
    Get.snackbar(
      'خطأ',
      message,
      backgroundColor: Colors.red,
      colorText: Colors.white,
      snackPosition: SnackPosition.BOTTOM,
      duration: const Duration(seconds: 4),
    );
  }

  /// إعادة تعيين جميع النتائج
  void _resetResults() {
    setState(() {
      _predictedClass = null;
      _confidence = null;
      _probs = null;
      _reportText = null;
      _scanTime = null;
      _errorMessage = null;
    });
  }

  /// دالة لبدء عملية جديدة
  void _startNewScan() {
    setState(() {
      _selectedImage = null;
      _resetResults();
    });
  }

  /// دالة لترجمة اسم الفئة إلى العربية
  String _translateClassName(String className) {
    switch (className.toLowerCase()) {
      case 'scoliosis':
        return 'scoliosis'.tr;
      case 'slip':
        return 'slip'.tr;
      case 'kyphosis':
        return 'kyphosis'.tr;
      case 'lordosis':
        return 'lordosis'.tr;
      case 'normal':
        return 'normal'.tr;
      case 'invalid_image':
        return 'invalid_image'.tr;
      default:
        return className;
    }
  }

  /// الحصول على لون حسب نوع الحالة
  Color _getClassColor(String className) {
    switch (className.toLowerCase()) {
      case 'normal':
        return Colors.green;
      case 'invalid_image':
        return Colors.red;
      default:
        return const Color(0xFF4DB6AC); // Teal
    }
  }

  /// حفظ الفحص في السجل
  Future<void> _saveScanToHistory(String className, double confidence, File imageFile) async {
    try {
      final user = AuthController.instance.currentUser;
      final email = user?.email ?? "guest@example.com";

      // 1. Save image to App Documents Directory
      final directory = await getApplicationDocumentsDirectory();
      final String fileName = '${DateTime.now().millisecondsSinceEpoch}.jpg';
      final String localPath = path.join(directory.path, fileName);
      
      await imageFile.copy(localPath);

      // 2. Create ScanModel
      final scan = ScanModel(
        userEmail: email,
        imagePath: localPath,
        className: className,
        confidence: confidence,
        date: DateTime.now().toIso8601String(),
      );

      // 3. Insert into Database
      await DatabaseHelper().insertScan(scan);
      
      debugPrint("Scan saved successfully for user: $email");

    } catch (e) {
      print("Error saving scan: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final user = AuthController.instance.currentUser;

    return Scaffold(
      key: _scaffoldKey,
      endDrawer: AppDrawer(key: ValueKey(_scanTime)), // Force rebuild when scan updates
      appBar: AppBar(
        title: Text('spine_scan_title'.tr),
        centerTitle: true,
        backgroundColor: const Color(0xFF4DB6AC),
        elevation: 0,
        leading: Container(), // Hide back button
        actions: [
          IconButton(
            icon: const Icon(Icons.menu),
            onPressed: () => _scaffoldKey.currentState?.openEndDrawer(),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // قسم عرض الصورة
            Container(
              height: 280,
              decoration: BoxDecoration(
                color: isDark ? Colors.grey[850] : Colors.grey[200],
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: isDark ? Colors.grey[700]! : Colors.grey[400]!,
                  width: 2,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 8,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: _selectedImage != null
                  ? ClipRRect(
                      borderRadius: BorderRadius.circular(14),
                      child: Image.file(
                        _selectedImage!,
                        fit: BoxFit.cover,
                      ),
                    )
                  : Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.image_outlined,
                            size: 80,
                            color: isDark ? Colors.grey[600] : Colors.grey[400],
                          ),
                          const SizedBox(height: 12),
                          Text(
                            'no_image_selected'.tr,
                            style: TextStyle(
                              color:
                                  isDark ? Colors.grey[500] : Colors.grey[600],
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ),
            ),

            const SizedBox(height: 24),

            // زر اختيار صورة من المعرض
            ElevatedButton.icon(
              onPressed: _isLoading ? null : _pickImageFromGallery,
              icon: const Icon(
                Icons.photo_library,
                size: 24,
                color: Color(0xFF4DB6AC),
              ),
              label: Text(
                'pick_gallery'.tr,
                style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: const Color(0xFF4DB6AC)),
              ),
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 16),
                backgroundColor: const Color.fromARGB(255, 255, 255, 255),
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                elevation: 2,
              ),
            ),

            const SizedBox(height: 12),

            // زر إرسال الصورة للتحليل
            ElevatedButton.icon(
              onPressed: _isLoading || _selectedImage == null
                  ? null
                  : _uploadAndAnalyzeImage,
              icon: const Icon(Icons.analytics, size: 24),
              label: Text(
                'start_scan'.tr,
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 16),
                backgroundColor: const Color.fromARGB(255, 255, 255, 255),
                foregroundColor: const Color(0xFF4DB6AC),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                elevation: 2,
              ),
            ),

            const SizedBox(height: 32),

            // عرض التقرير بأسلوب ChatGPT
            if (_reportText != null && _predictedClass != null)
              _buildChatGPTStyleReport(isDark, user),

            // زر "عملية جديدة" بعد التقرير
            if (_reportText != null)
              Padding(
                padding: const EdgeInsets.only(top: 20),
                child: OutlinedButton.icon(
                  onPressed: _startNewScan,
                  icon: const Icon(Icons.refresh, size: 24),
                  label: Text(
                    'new_scan'.tr,
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    foregroundColor: const Color(0xFF4DB6AC),
                    side: const BorderSide(color: Color(0xFF4DB6AC), width: 2),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  /// بناء بطاقة التقرير بأسلوب ChatGPT
  Widget _buildChatGPTStyleReport(bool isDark, user) {
    final isError = _predictedClass == 'invalid_image';
    final classColor = _getClassColor(_predictedClass!);

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: isDark
              ? [Colors.grey[850]!, Colors.grey[900]!]
              : [Colors.white, Colors.grey[50]!],
        ),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isDark ? Colors.grey[700]! : Colors.grey[300]!,
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // عنوان التقرير
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: classColor.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(
                  Icons.receipt_long,
                  color: classColor,
                  size: 28,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  'scan_report_title'.tr,
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: isDark ? Colors.white : Colors.black87,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 16),
          const Divider(thickness: 1),
          const SizedBox(height: 16),

          // معلومات المستخدم والوقت
          if (user != null || _scanTime != null)
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: isDark ? Colors.grey[800] : Colors.grey[100],
                borderRadius: BorderRadius.circular(10),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (user != null)
                    Row(
                      children: [
                        const Icon(Icons.person,
                            size: 18, color: Color(0xFF4DB6AC)),
                        const SizedBox(width: 8),
                        Text(
                          user.email ?? 'مستخدم',
                          style: TextStyle(
                            fontSize: 14,
                            color: isDark ? Colors.white70 : Colors.black87,
                          ),
                        ),
                      ],
                    ),
                  if (_scanTime != null) ...[
                    if (user != null) const SizedBox(height: 8),
                    Row(
                      children: [
                        const Icon(Icons.access_time,
                            size: 18, color: Color(0xFF4DB6AC)),
                        const SizedBox(width: 8),
                        Text(
                          '${'scan_time'.tr}: ${DateFormat('yyyy-MM-dd HH:mm', 'en').format(_scanTime!)}',
                          style: TextStyle(
                            fontSize: 14,
                            color: isDark ? Colors.white70 : Colors.black87,
                          ),
                        ),
                      ],
                    ),
                  ],
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      const Icon(Icons.settings,
                          size: 18, color: Color(0xFF4DB6AC)),
                      const SizedBox(width: 8),
                      Text(
                        'Model: DenseNet121 - Experimental',
                        style: TextStyle(
                          fontSize: 12,
                          color: isDark ? Colors.white60 : Colors.black54,
                          fontStyle: FontStyle.italic,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

          const SizedBox(height: 20),

          // النتيجة ونسبة الثقة
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: isError
                  ? Colors.red.withOpacity(0.1)
                  : classColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: isError ? Colors.red : classColor,
                width: 2,
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(
                      isError
                          ? Icons.error_outline
                          : Icons.check_circle_outline,
                      color: isError ? Colors.red : classColor,
                      size: 24,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        '${'result'.tr}: ${_translateClassName(_predictedClass!)}',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: isError ? Colors.red : classColor,
                        ),
                        overflow: TextOverflow.visible,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Text(
                      '${'confidence'.tr}: ',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: isDark ? Colors.white : Colors.black87,
                      ),
                    ),
                    Text(
                      '${(_confidence! * 100).toStringAsFixed(1)}%',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: isError ? Colors.red : classColor,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: LinearProgressIndicator(
                    value: _confidence,
                    minHeight: 8,
                    backgroundColor:
                        isDark ? Colors.grey[700] : Colors.grey[300],
                    valueColor: AlwaysStoppedAnimation<Color>(
                      isError ? Colors.red : classColor,
                    ),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 24),

          // التقرير الطبي بأسلوب ChatGPT
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: isDark ? Colors.grey[800] : Colors.blue[50],
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(
                      Icons.description,
                      color: isError ? Colors.red : Colors.blue[700],
                      size: 22,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      'medical_report'.tr,
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                        color: isDark ? Colors.white : Colors.blue[900],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                const Divider(thickness: 1),
                const SizedBox(height: 12),
                // نص التقرير - أبيض واضح
                SelectableText(
                  _reportText!,
                  style: TextStyle(
                    fontSize: 15,
                    height: 1.7,
                    color: isError
                        ? Colors.red
                        : (isDark ? Colors.white : Colors.black87),
                    fontWeight: FontWeight.w400,
                  ),
                  textAlign: TextAlign.justify,
                ),
              ],
            ),
          ),

          const SizedBox(height: 20),

          // التحذير الطبي
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: Colors.orange.withOpacity(0.1),
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: Colors.orange, width: 1.5),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(
                  Icons.warning_amber_rounded,
                  color: Colors.orange,
                  size: 24,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'disclaimer'.tr,
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                      color: isDark ? Colors.orange[200] : Colors.orange[900],
                      height: 1.5,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
