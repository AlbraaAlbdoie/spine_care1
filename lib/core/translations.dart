import 'package:get/get.dart';

class AppTranslations extends Translations {
  @override
  Map<String, Map<String, String>> get keys => {
        'ar': {
          // Auth
          'app_name': 'Spine Care',
          'login': 'تسجيل الدخول',
          'register': 'تسجيل جديد',
          'email': 'البريد الإلكتروني',
          'password': 'كلمة المرور',
          'confirm_password': 'تأكيد كلمة المرور',
          'full_name': 'الاسم الكامل',
          'user_name': 'اسم المستخدم',
          'forgot_password': 'نسيت كلمة المرور؟',
          'dont_have_account': 'ليس لديك حساب؟',
          'already_have_account': 'لديك حساب بالفعل',
          'or_login_with': 'أو سجل الدخول بواسطة',
          'remember_me': 'تذكرني',
          'passwords_not_match': 'كلمات المرور غير متطابقة',
          
          // Home
          'home': 'الرئيسية',
          'upload_image': 'اضغط هنا لتحميل صورة الأشعة',
          'take_photo': 'التقاط صورة',
          'choose_from_gallery': 'اختر من المعرض',
          'diagnose': 'تحليل الصورة',
          'waiting_for_image': 'في انتظار رفع الصورة',
          'result': 'النتيجة',
          
          // Drawer
          'profile': 'الملف الشخصي',
          'history': 'السجل',
          'settings': 'الإعدادات',
          'help': 'المساعدة',
          'logout': 'تسجيل الخروج',
          
          // Settings
          'theme': 'المظهر',
          'dark_mode': 'الوضع الداكن',
          'language': 'اللغة',
          'about_app': 'حول التطبيق',
          'arabic': 'العربية',
          'english': 'English',
          
          // Messages
          'please_wait': 'يرجى الانتظار...',
          'error': 'خطأ',
          'success': 'نجح',
          'cancel': 'إلغاء',
          'ok': 'موافق',
          'confirm': 'تأكيد',
          
          // Firebase Auth Messages
          'account_created': 'تم إنشاء الحساب بنجاح',
          'welcome_back': 'مرحباً بعودتك',
          'logged_out': 'تم تسجيل الخروج بنجاح',
          'weak_password': 'كلمة المرور ضعيفة جداً',
          'email_in_use': 'البريد الإلكتروني مستخدم بالفعل',
          'invalid_email': 'البريد الإلكتروني غير صحيح',
          'user_not_found': 'المستخدم غير موجود',
          'wrong_password': 'كلمة المرور خاطئة',
          'user_disabled': 'تم تعطيل هذا الحساب',
          'too_many_requests': 'طلبات كثيرة، يرجى المحاولة لاحقاً',
          'operation_not_allowed': 'العملية غير مسموحة',
          'network_error': 'خطأ في الاتصال بالإنترنت',
          'google_signin_failed': 'فشل تسجيل الدخول بواسطة Google',
          'unexpected_error': 'حدث خطأ غير متوقع',
          'auth_error': 'خطأ في المصادقة',

          // Scan Page
          'spine_scan_title': 'فحص العمود الفقري',
          'no_image_selected': 'لم يتم اختيار صورة',
          'pick_gallery': 'اختيار صورة من المعرض',
          'start_scan': 'ابدأ الفحص',
          'new_scan': 'عملية جديدة',
          'analyzing': 'جاري تحليل صورة الأشعة...',
          'analyzing_desc': 'قد يستغرق ذلك بضع ثوانٍ',
          'scan_report_title': 'تقرير فحص العمود الفقري',
          'scan_time': 'وقت الفحص',
          'model_info': 'Model: DenseNet121 - Experimental',
          'confidence': 'نسبة الثقة',
          'medical_report': 'التقرير الطبي',
          'disclaimer': 'هذا التقرير ناتج عن نموذج ذكاء اصطناعي للأغراض التعليمية فقط، ولا يُعتبر تشخيصاً طبياً نهائياً ولا يغني عن استشارة طبيب مختص.',
          'save_success': 'تم حفظ الفحص بنجاح',
          
          // Conditions
          'normal': 'طبيعي (Normal)',
          'scoliosis': 'الجنف (Scoliosis)',
          'kyphosis': 'الحدب (Kyphosis)',
          'slip': 'الانزلاق الفقري (Slip)',
          'spondylolisthesis': 'انزلاق فقاري (Spondylolisthesis)',
          'lordosis': 'القعس (Lordosis)',
          'herniated_disc': 'انزلاق غضروفي (Herniated Disc)',
          'invalid_image': 'الصورة غير مناسبة للتحليل',
          
          // History
          'no_records': 'لا يوجد سجلات',
          
          // About App
          'developed_by': 'تم تطويره بواسطة:',
          'team_name': 'فريق خليها على الله',
          'supervisors': 'بإشراف:',
          'version': 'الإصدار 1.0.0',
        },
        'en': {
          // Auth
          'app_name': 'Spine Care',
          'login': 'Login',
          'register': 'Register',
          'email': 'Email',
          'password': 'Password',
          'confirm_password': 'Confirm Password',
          'full_name': 'Full Name',
          'user_name': 'User Name',
          'forgot_password': 'Forgot Password?',
          'dont_have_account': "Don't have an account?",
          'already_have_account': 'Already have an account',
          'or_login_with': 'Or login with',
          'remember_me': 'Remember me',
          'passwords_not_match': 'Passwords do not match',
          
          // Home
          'home': 'Home',
          'upload_image': 'Tap here to upload X-ray image',
          'take_photo': 'Take Photo',
          'choose_from_gallery': 'Choose from Gallery',
          'diagnose': 'Analyze Image',
          'waiting_for_image': 'Waiting for image upload',
          'result': 'Result',
          
          // Drawer
          'profile': 'Profile',
          'history': 'History',
          'settings': 'Settings',
          'help': 'Help',
          'logout': 'Logout',
          
          // Settings
          'theme': 'Theme',
          'dark_mode': 'Dark Mode',
          'language': 'Language',
          'about_app': 'About App',
          'arabic': 'العربية',
          'english': 'English',
          
          // Messages
          'please_wait': 'Please wait...',
          'error': 'Error',
          'success': 'Success',
          'cancel': 'Cancel',
          'ok': 'OK',
          'confirm': 'Confirm',
          
          // Firebase Auth Messages
          'account_created': 'Account created successfully',
          'welcome_back': 'Welcome back',
          'logged_out': 'Logged out successfully',
          'weak_password': 'Password is too weak',
          'email_in_use': 'Email already in use',
          'invalid_email': 'Invalid email address',
          'user_not_found': 'User not found',
          'wrong_password': 'Wrong password',
          'user_disabled': 'This account has been disabled',
          'too_many_requests': 'Too many requests, please try later',
          'operation_not_allowed': 'Operation not allowed',
          'network_error': 'Network connection error',
          'google_signin_failed': 'Google Sign-In failed',
          'unexpected_error': 'An unexpected error occurred',
          'auth_error': 'Authentication error',
          
          // Scan Page
          'spine_scan_title': 'Spine Scan',
          'no_image_selected': 'No image selected',
          'pick_gallery': 'Pick from Gallery',
          'start_scan': 'Start Scan',
          'new_scan': 'New Scan',
          'analyzing': 'Analyzing X-ray image...',
          'analyzing_desc': 'This may take a few seconds',
          'scan_report_title': 'Spine Scan Report',
          'scan_time': 'Scan Time',
          'model_info': 'Model: DenseNet121 - Experimental',
          'confidence': 'Confidence',
          'medical_report': 'Medical Report',
          'disclaimer': 'This report is generated by an AI model for educational purposes only and is not a definitive medical diagnosis. Please consult a specialist.',
          'save_success': 'Scan saved successfully',
          
          // Conditions
          'normal': 'Normal',
          'scoliosis': 'Scoliosis',
          'kyphosis': 'Kyphosis',
          'slip': 'Spondylolisthesis (Slip)',
          'spondylolisthesis': 'Spondylolisthesis',
          'lordosis': 'Lordosis',
          'herniated_disc': 'Herniated Disc',
          'invalid_image': 'Invalid Image',
          
          // History
          'no_records': 'No records found',
          
          // About App
          'developed_by': 'Developed by:',
          'team_name': 'Khaliha Ala Allah Team',
          'supervisors': 'Supervised by:',
          'version': 'Version 1.0.0',
        },
      };
}
