// lib/core/config/app_routes.dart (النسخة المعدلة)

abstract class AppRoutes {
  static const String onBoarding = '/';
  static const String homeScreen = '/homeScreen';

  // ✅ مسار التفاصيل موجود لديك بهذا الاسم
  static const String movieDetailScreen = '/movieDetailScreen';

  // 🚀 إضافة مسار البحث الجديد (لحل خطأ AppRoutes.searchTab)
  static const String searchTab = '/searchTab';

  static const String profileScreen = '/profileScreen';
  static const String updateProfileScreen = '/updateProfileScreen';
  static const String loginScreen = '/loginScreen';
  static const String registerScreen = '/registerScreen';
  static const String homeTab = '/homeTab';
  static const String introScreen = '/intro_screen';
  static const String forgetPassword = '/forgetPassword';
  static const String resetPasswordScreen = '/resetPasswordScreen';
}