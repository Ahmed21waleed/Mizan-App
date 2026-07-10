import 'package:flutter/material.dart';

class ScreenSize {
  static double width = 0.0;
  static double height = 0.0;

  static void intial(BuildContext context) {
    width = MediaQuery.of(context).size.width;
    height = MediaQuery.of(context).size.height;
  }
}

class Constants {
  static const kPrimaryColor = Color(0xFFFEF3E2);
  static const kPrimaryColor2 = Color(0xFFBEC6A0);
  static const kPrimaryColor3 = Color(0xFF708871);
  static const kPrimaryColor4 = Color(0xFF606676);
  static const handJet = "Handjet";
  static const lemonada = "Lemonada";
  static const readexPro = "ReadexPro";
  static const reemKufi = "ReemKufi";
  static const gulzar = "Gulzar";

  static List<String> countries = [
    'مصر',
    'السعودية',
    'الامارات',
    'البحرين',
    'الكويت',
    'قطر',
    'تونس',
    'سوريا',
    'الجزائر',
    'فلسطين',
    'عُمان',
    'السودان',
    'لبنان',
    'ليبيا',
    'موريتانيا',
    'العراق',
    'الاردن',
    'الصومال',
    'جيبوتى',
    'جزر القمر',
    'المغرب',
  ];

  static List<String> currency = [
    'Egypt (EGP)',
    'Saudi Arabia (SAR)',
    'UAE (AED)',
    'Bahrain (BHD)',
    'Kuwait (KWD)',
    'Qatar (QAR)',
    'Tunisia (TND)',
    'Syria (SYP)',
    'Algeria (DZD)',
    'Palestine (ILS)',
    'Oman (OMR)',
    'Sudan (SDG)',
    'Lebanon (LBP)',
    'Libya (LYD)',
    'Mauritania (MRU)',
    'Iraq (IQD)',
    'Jordan (JOD)',
    'Somalia (SOS)',
    'Djibouti (DJF)',
    'Comoros (KMF)',
    'Morocco (MAD)',
    'Germany (EUR)',
    'Japan (JPY)',
    'England (GBP)',
    'Switzerland (CHF)',
    'Australia (AUD)',
  ];

  static Map<String, double> moneyFelow = {
    'Egypt (EGP)': 48.44,
    'Saudi Arabia (SAR)': 3.75,
    'UAE (AED)': 3.67,
    'Bahrain (BHD)': 0.3770,
    'Kuwait (KWD)': 0.31,
    'Qatar (QAR)': 3.65,
    'Tunisia (TND)': 3.04,
    'Syria (SYP)': 14750,
    'Algeria (DZD)': 132.50,
    'Palestine (ILS)': 3.65,
    'Oman (OMR)': 0.39,
    'Sudan (SDG)': 601.50,
    'Lebanon (LBP)': 89500.00,
    'Libya (LYD)': 4.76,
    'Mauritania (MRU)': 39.73,
    'Iraq (IQD)': 1310.00,
    'Jordan (JOD)': 0.71,
    'Somalia (SOS)': 571,
    'Djibouti (DJF)': 177.94,
    'Comoros (KMF)': 443.55,
    'Morocco (MAD)': 9.72,
    'Germany (EUR)': 0.89,
    'Japan (JPY)': 143.28,
    'England (GBP)': 1.4847,
    'Switzerland (CHF)': 0.8435,
    'Australia (AUD)': 1.48,
  };
}
