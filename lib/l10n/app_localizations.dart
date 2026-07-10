import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('en'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In ar, this message translates to:
  /// **'ميزان'**
  String get appTitle;

  /// No description provided for @name.
  ///
  /// In ar, this message translates to:
  /// **'الاسم الكامل'**
  String get name;

  /// No description provided for @email.
  ///
  /// In ar, this message translates to:
  /// **'البريد الالكتروني'**
  String get email;

  /// No description provided for @monthlySalary.
  ///
  /// In ar, this message translates to:
  /// **'الدخل الشهري'**
  String get monthlySalary;

  /// No description provided for @bankBalance.
  ///
  /// In ar, this message translates to:
  /// **'الرصيد في البنك'**
  String get bankBalance;

  /// No description provided for @chooseCountry.
  ///
  /// In ar, this message translates to:
  /// **'اختر دولتك'**
  String get chooseCountry;

  /// No description provided for @register.
  ///
  /// In ar, this message translates to:
  /// **'تسجيل الدخول'**
  String get register;

  /// No description provided for @fieldRequired.
  ///
  /// In ar, this message translates to:
  /// **'يجب ادخال بيانات في هذا المكان'**
  String get fieldRequired;

  /// No description provided for @validationErrorMsg.
  ///
  /// In ar, this message translates to:
  /// **'يجب ادخال رقم في هذا المكان'**
  String get validationErrorMsg;

  /// No description provided for @enterNumberErrorMsg.
  ///
  /// In ar, this message translates to:
  /// **'من فضلك ادخل رقم'**
  String get enterNumberErrorMsg;

  /// No description provided for @welcome.
  ///
  /// In ar, this message translates to:
  /// **'أهلا بك في الميزان يا {username}'**
  String welcome(String username);

  /// No description provided for @currencyConverter.
  ///
  /// In ar, this message translates to:
  /// **'حساب تحويل العملات الي الدولار'**
  String get currencyConverter;

  /// No description provided for @installments.
  ///
  /// In ar, this message translates to:
  /// **'عرض الاقساط ومواعيدها'**
  String get installments;

  /// No description provided for @expenseManagement.
  ///
  /// In ar, this message translates to:
  /// **'تنظيم المصروفات بالنسبه لدخلك الشهري'**
  String get expenseManagement;

  /// No description provided for @personalData.
  ///
  /// In ar, this message translates to:
  /// **'البيانات الشخصيه'**
  String get personalData;

  /// No description provided for @currencyConverterDesc.
  ///
  /// In ar, this message translates to:
  /// **'في هذه الغرفه يمكنك تحويل العملات الي قيمتها الدولاريه'**
  String get currencyConverterDesc;

  /// No description provided for @chooseCurrency.
  ///
  /// In ar, this message translates to:
  /// **'اختر العمله المراد تحويلها'**
  String get chooseCurrency;

  /// No description provided for @enterAmount.
  ///
  /// In ar, this message translates to:
  /// **'أدخل المبلغ'**
  String get enterAmount;

  /// No description provided for @convert.
  ///
  /// In ar, this message translates to:
  /// **'تحويل'**
  String get convert;

  /// No description provided for @noInstallments.
  ///
  /// In ar, this message translates to:
  /// **'ليس لديك اى قسط بعد'**
  String get noInstallments;

  /// No description provided for @addMonthlyInstallment.
  ///
  /// In ar, this message translates to:
  /// **'اضافة القسط الشهري'**
  String get addMonthlyInstallment;

  /// No description provided for @dueDate.
  ///
  /// In ar, this message translates to:
  /// **'الميعاد'**
  String get dueDate;

  /// No description provided for @notes.
  ///
  /// In ar, this message translates to:
  /// **'ملاحظات'**
  String get notes;

  /// No description provided for @add.
  ///
  /// In ar, this message translates to:
  /// **'اضافة'**
  String get add;

  /// No description provided for @cancel.
  ///
  /// In ar, this message translates to:
  /// **'الغاء'**
  String get cancel;

  /// No description provided for @expensePageDesc.
  ///
  /// In ar, this message translates to:
  /// **'في هذه الصفحه يتم عرض أفضل نسبه لتنظيم المصروفات من خلال مرتبك'**
  String get expensePageDesc;

  /// No description provided for @fixedExpenses.
  ///
  /// In ar, this message translates to:
  /// **'مصروفاتك الاساسيه الثابته'**
  String get fixedExpenses;

  /// No description provided for @variableExpenses.
  ///
  /// In ar, this message translates to:
  /// **'المصروفات الشخصيه المتغيره'**
  String get variableExpenses;

  /// No description provided for @savings.
  ///
  /// In ar, this message translates to:
  /// **'الادخارات والاستثمارات'**
  String get savings;

  /// No description provided for @editPersonalData.
  ///
  /// In ar, this message translates to:
  /// **'تعديل البيانات الشخصيه'**
  String get editPersonalData;

  /// No description provided for @edit.
  ///
  /// In ar, this message translates to:
  /// **'تعديل'**
  String get edit;

  /// No description provided for @save.
  ///
  /// In ar, this message translates to:
  /// **'حفظ'**
  String get save;

  /// No description provided for @logout.
  ///
  /// In ar, this message translates to:
  /// **'تسجيل خروج'**
  String get logout;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['ar', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'en':
      return AppLocalizationsEn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
