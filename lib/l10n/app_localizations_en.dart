// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'ميزان';

  @override
  String get name => 'الاسم الكامل';

  @override
  String get email => 'البريد الالكتروني';

  @override
  String get monthlySalary => 'الدخل الشهري';

  @override
  String get bankBalance => 'الرصيد في البنك';

  @override
  String get chooseCountry => 'اختر دولتك';

  @override
  String get register => 'تسجيل الدخول';

  @override
  String get fieldRequired => 'يجب ادخال بيانات في هذا المكان';

  @override
  String get validationErrorMsg => 'يجب ادخال رقم في هذا المكان';

  @override
  String get enterNumberErrorMsg => 'من فضلك ادخل رقم';

  @override
  String welcome(String username) {
    return 'أهلا بك في الميزان يا $username';
  }

  @override
  String get currencyConverter => 'حساب تحويل العملات الي الدولار';

  @override
  String get installments => 'عرض الاقساط ومواعيدها';

  @override
  String get expenseManagement => 'تنظيم المصروفات بالنسبه لدخلك الشهري';

  @override
  String get personalData => 'البيانات الشخصيه';

  @override
  String get currencyConverterDesc =>
      'في هذه الغرفه يمكنك تحويل العملات الي قيمتها الدولاريه';

  @override
  String get chooseCurrency => 'اختر العمله المراد تحويلها';

  @override
  String get enterAmount => 'أدخل المبلغ';

  @override
  String get convert => 'تحويل';

  @override
  String get noInstallments => 'ليس لديك اى قسط بعد';

  @override
  String get addMonthlyInstallment => 'اضافة القسط الشهري';

  @override
  String get dueDate => 'الميعاد';

  @override
  String get notes => 'ملاحظات';

  @override
  String get add => 'اضافة';

  @override
  String get cancel => 'الغاء';

  @override
  String get expensePageDesc =>
      'في هذه الصفحه يتم عرض أفضل نسبه لتنظيم المصروفات من خلال مرتبك';

  @override
  String get fixedExpenses => 'مصروفاتك الاساسيه الثابته';

  @override
  String get variableExpenses => 'المصروفات الشخصيه المتغيره';

  @override
  String get savings => 'الادخارات والاستثمارات';

  @override
  String get editPersonalData => 'تعديل البيانات الشخصيه';

  @override
  String get edit => 'تعديل';

  @override
  String get save => 'حفظ';

  @override
  String get logout => 'تسجيل خروج';
}
