import 'package:flutter/material.dart';
import '../constants/strings.dart';
import '../models/models.dart';
import '../theme.dart';

class MockData {
  MockData._();

  static const InfoScoreData infoScore = InfoScoreData(
    score: 393,
    maxScore: 500,
    applicationsCount: 279,
    contractsCount: 71,
    contingentLiabilities: 3,
    overdueCount: 26,
    totalDebtBalance: 77383570.81,
    totalOverdueAmount: 0,
    updatedAt: '28.12.2026, 09:30',
  );

  static const List<ScorePoint> scoreDynamics = [
    ScorePoint(label: 'Iyl', score: 640),
    ScorePoint(label: 'Avg', score: 658),
    ScorePoint(label: 'Sen', score: 675),
    ScorePoint(label: 'Okt', score: 690),
    ScorePoint(label: 'Noy', score: 706),
    ScorePoint(label: 'Dek', score: 720),
  ];

  static const List<CreditHistoryItem> creditHistory = [
    CreditHistoryItem(
      id: 'ch1',
      organization: 'Zamin Kapital Bank (demo)',
      loanName: "Iste'mol krediti",
      amount: 45000000,
      remaining: 28450000.15,
      period: '2024 - 2027',
      status: CreditStatus.active,
    ),
    CreditHistoryItem(
      id: 'ch2',
      organization: 'Oqtepa Moliya (demo)',
      loanName: 'Mikroqarz Onlayn',
      amount: 15000000,
      remaining: 8933528.00,
      period: '2025 - 2026',
      status: CreditStatus.active,
    ),
    CreditHistoryItem(
      id: 'ch3',
      organization: 'Navbahor Bank (demo)',
      loanName: 'Avtokredit',
      amount: 95000000,
      remaining: 40000000.00,
      period: '2023 - 2027',
      status: CreditStatus.active,
    ),
    CreditHistoryItem(
      id: 'ch4',
      organization: 'Chashma Kredit (demo)',
      loanName: 'Tezkor mikroqarz',
      amount: 6000000,
      remaining: 0,
      period: '2023 - 2024',
      status: CreditStatus.closed,
    ),
    CreditHistoryItem(
      id: 'ch5',
      organization: 'Fayz Moliya (demo)',
      loanName: 'Kredit karta limiti',
      amount: 12000000,
      remaining: 0,
      period: '2022 - 2024',
      status: CreditStatus.closed,
    ),
  ];

  static const List<LoanOffer> offers = [
    // Kredit kartasi (4 ta)
    LoanOffer(
      id: 'cc1',
      bankName: 'Zamin Kapital Bank',
      productName: 'Yengil Karta',
      rateRange: '0%dan 38%gacha',
      termRange: '3 oydan 3 yilgacha',
      amountRange: "500 mingdan 50 mln so'mgacha",
      isOnline: true,
      isCreditCard: true,
      accentColor: Color(0xFF0B5CAD),
    ),
    LoanOffer(
      id: 'cc2',
      bankName: 'Navbahor Bank',
      productName: 'Imkon Plus',
      rateRange: '0%dan 42%gacha',
      termRange: '6 oydan 4 yilgacha',
      amountRange: "1 mlndan 40 mln so'mgacha",
      isOnline: true,
      isCreditCard: true,
      accentColor: Color(0xFF1E88E5),
    ),
    LoanOffer(
      id: 'cc3',
      bankName: 'Oqtepa Bank',
      productName: 'Keshbek Karta',
      rateRange: '0%dan 45%gacha',
      termRange: '3 oydan 2 yilgacha',
      amountRange: "500 mingdan 30 mln so'mgacha",
      isOnline: true,
      isCreditCard: true,
      accentColor: Color(0xFF00897B),
    ),
    LoanOffer(
      id: 'cc4',
      bankName: 'Yulduz Kapital',
      productName: 'Qulay Limit',
      rateRange: '0%dan 50%gacha',
      termRange: '3 oydan 3 yilgacha',
      amountRange: "1 mlndan 50 mln so'mgacha",
      isOnline: false,
      isCreditCard: true,
      accentColor: Color(0xFF5E35B1),
    ),
    // Mikroqarz (4 ta)
    LoanOffer(
      id: 'ml1',
      bankName: 'Baraka Moliya',
      productName: 'Tez Mikroqarz',
      rateRange: '22%dan 36%gacha',
      termRange: '3 oydan 3 yilgacha',
      amountRange: "500 mingdan 50 mln so'mgacha",
      isOnline: true,
      isCreditCard: false,
      accentColor: Color(0xFF0A4A8A),
    ),
    LoanOffer(
      id: 'ml2',
      bankName: 'Chashma Kredit',
      productName: 'Onlayn Yordam',
      rateRange: '24%dan 44%gacha',
      termRange: '3 oydan 2 yilgacha',
      amountRange: "500 mingdan 25 mln so'mgacha",
      isOnline: true,
      isCreditCard: false,
      accentColor: Color(0xFF2E7D32),
    ),
    LoanOffer(
      id: 'ml3',
      bankName: 'Fayz Moliya',
      productName: 'Oila Uchun',
      rateRange: '21%dan 40%gacha',
      termRange: '6 oydan 3 yilgacha',
      amountRange: "2 mlndan 50 mln so'mgacha",
      isOnline: true,
      isCreditCard: false,
      accentColor: Color(0xFFEF6C00),
    ),
    LoanOffer(
      id: 'ml4',
      bankName: 'Nurafshon Kapital',
      productName: 'Standart Qarz',
      rateRange: '26%dan 50%gacha',
      termRange: '3 oydan 3 yilgacha',
      amountRange: "1 mlndan 35 mln so'mgacha",
      isOnline: false,
      isCreditCard: false,
      accentColor: Color(0xFF455A64),
    ),
  ];

  static const List<PaymentCategory> paymentCategories = [
    PaymentCategory(
      id: 'p1',
      title: AppStrings.catMobile,
      subtitle: 'GSM operatorlar va balans to‘ldirish',
      icon: Icons.phone_android_rounded,
      color: AppColors.primary,
    ),
    PaymentCategory(
      id: 'p2',
      title: AppStrings.catLandline,
      subtitle: 'Shahar telefon raqamlari uchun to‘lov',
      icon: Icons.phone_in_talk_rounded,
      color: Color(0xFF00897B),
    ),
    PaymentCategory(
      id: 'p3',
      title: AppStrings.catUtility,
      subtitle: 'Elektr, gaz, suv va isitish tarmoqlari',
      icon: Icons.bolt_rounded,
      color: AppColors.scoreFair,
    ),
    PaymentCategory(
      id: 'p4',
      title: AppStrings.catInternet,
      subtitle: 'Uy interneti va optik provayderlar',
      icon: Icons.wifi_rounded,
      color: Color(0xFF5E35B1),
    ),
    PaymentCategory(
      id: 'p5',
      title: AppStrings.catServices,
      subtitle: 'Hisobot, SMS-xabarnoma va boshqa xizmatlar',
      icon: Icons.miscellaneous_services_rounded,
      color: Color(0xFF2E7D32),
    ),
  ];

  static const List<PaymentMonitoringItem> monitoringItems = [
    PaymentMonitoringItem(
      id: 'm1',
      title: 'Kredit tarixi (infoscore)',
      cardMask: '•••• 4821',
      date: '28.12.2026, 14:12',
      amount: 17600,
      isIncome: false,
    ),
    PaymentMonitoringItem(
      id: 'm2',
      title: 'Uyali aloqa to‘lovi',
      cardMask: '•••• 4821',
      date: '28.12.2026, 09:45',
      amount: 45000,
      isIncome: false,
    ),
    PaymentMonitoringItem(
      id: 'm3',
      title: 'Karta to‘ldirish (demo)',
      cardMask: '•••• 4821',
      date: '28.12.2026, 18:05',
      amount: 1250000,
      isIncome: true,
    ),
    PaymentMonitoringItem(
      id: 'm4',
      title: 'Kommunal to‘lovlar (elektr)',
      cardMask: '•••• 9130',
      date: '28.12.2026, 11:20',
      amount: 182000,
      isIncome: false,
    ),
    PaymentMonitoringItem(
      id: 'm5',
      title: 'Internet provayder',
      cardMask: '•••• 9130',
      date: '28.12.2026, 20:10',
      amount: 119000,
      isIncome: false,
    ),
  ];

  static const List<ServiceItem> reportServices = [
    ServiceItem(
      id: 'r1',
      title: AppStrings.creditHistoryInfoScore,
      subtitle: AppStrings.creditHistorySubtitle,
      icon: Icons.analytics_outlined,
      color: AppColors.primary,
      category: ServiceCategory.report,
      opensInfoScore: true,
    ),
  ];

  static const List<ServiceItem> historyServices = [
    ServiceItem(
      id: 'h1',
      title: AppStrings.histLoaded,
      subtitle: "Avval yuklab olingan hisobotlar ro'yxati",
      icon: Icons.download_done_rounded,
      color: AppColors.primary,
      category: ServiceCategory.history,
      details: [
        '28.12.2026 — Info score hisoboti (720 ball)',
        '28.12.2026 — Info score hisoboti (706 ball)',
        '28.12.2026 — Info score hisoboti (675 ball)',
      ],
    ),
    ServiceItem(
      id: 'h2',
      title: AppStrings.histPayments,
      subtitle: "Barcha amalga oshirilgan to'lovlar tarixi",
      icon: Icons.receipt_long_rounded,
      color: Color(0xFF00897B),
      category: ServiceCategory.history,
      details: [
        "28.12.2026 — Kredit tarixi: 17 600 so'm (Muvaffaqiyatli)",
        "28.12.2026 — SMS-xabarnoma: 5 000 so'm (Muvaffaqiyatli)",
        "28.12.2026 — Kredit tarixi: 17 600 so'm (Muvaffaqiyatli)",
      ],
    ),
    ServiceItem(
      id: 'h3',
      title: AppStrings.histSms,
      subtitle: 'Yuborilgan SMS ogohlantirishlar arxivi',
      icon: Icons.sms_outlined,
      color: AppColors.scoreFair,
      category: ServiceCategory.history,
      details: [
        '28.12.2026 — Hisobot tayyorlandi (+998 90 *** 45 67)',
        '28.12.2026 — Oylik skoring yangilandi: +14 ball',
        '28.12.2026 — Yangi kredit so‘rovi qayd etildi',
      ],
    ),
    ServiceItem(
      id: 'h4',
      title: AppStrings.histFreeze,
      subtitle: 'Freeze yoqilgan va o‘chirilgan sanalar',
      icon: Icons.ac_unit_rounded,
      color: Color(0xFF0288D1),
      category: ServiceCategory.history,
      details: [
        '28.12.2026 — Freeze yoqildi (demo)',
        '28.12.2026 — Freeze o‘chirildi (demo)',
        '28.12.2026 — Freeze yoqildi (demo)',
      ],
    ),
    ServiceItem(
      id: 'h5',
      title: AppStrings.histStats,
      subtitle: "Tashkilotlar tomonidan yuborilgan so'rovlar",
      icon: Icons.query_stats_rounded,
      color: Color(0xFF5E35B1),
      category: ServiceCategory.history,
      details: [
        'Dekabr 2026 — 3 ta so‘rov',
        'Noyabr 2026 — 5 ta so‘rov',
        'Oktabr 2026 — 2 ta so‘rov',
      ],
    ),
    ServiceItem(
      id: 'h6',
      title: AppStrings.histBan,
      subtitle: 'Kreditga taqiq bo‘yicha amallar tarixi',
      icon: Icons.block_rounded,
      color: AppColors.scoreBad,
      category: ServiceCategory.history,
      details: [
        'Hozirgi holat: taqiq o‘rnatilmagan',
        'So‘nggi tekshiruv: 28.12.2026 (demo)',
      ],
    ),
  ];

  static const List<ServiceItem> extraServices = [
    ServiceItem(
      id: 'e1',
      title: AppStrings.srvApplications,
      subtitle: 'Yuborilgan demo kredit arizalari',
      icon: Icons.assignment_outlined,
      color: AppColors.primary,
      category: ServiceCategory.extra,
      details: [
        'Ariza #1042 — Zamin Kapital Bank (Ko‘rib chiqilmoqda)',
        'Ariza #1018 — Baraka Moliya (Tasdiqlangan)',
        'Ariza #0985 — Navbahor Bank (Yopilgan)',
      ],
    ),
    ServiceItem(
      id: 'e2',
      title: AppStrings.srvConsents,
      subtitle: 'Ma’lumot almashish uchun berilgan roziliklar',
      icon: Icons.verified_user_outlined,
      color: Color(0xFF2E7D32),
      category: ServiceCategory.extra,
      details: [
        'Zamin Kapital Bank — Faol (28.12.2026 gacha)',
        'Oqtepa Moliya — Muddati tugagan',
      ],
    ),
    ServiceItem(
      id: 'e3',
      title: AppStrings.srvSms,
      subtitle: 'Kredit tarixingizdagi o‘zgarishlar haqida SMS',
      icon: Icons.mark_chat_read_outlined,
      color: AppColors.scoreFair,
      category: ServiceCategory.extra,
      details: [
        'Ulangan raqam: +998 90 123 45 67',
        'Holat: Faol (oyiga 5 000 so‘m — demo)',
      ],
    ),
    ServiceItem(
      id: 'e4',
      title: AppStrings.srvDynamics,
      subtitle: 'So‘nggi 6 oylik skoring ballari grafigi',
      icon: Icons.show_chart_rounded,
      color: AppColors.scoreExcellent,
      category: ServiceCategory.extra,
      isDynamicsChart: true,
    ),
    ServiceItem(
      id: 'e5',
      title: AppStrings.srvFreeze,
      subtitle: 'Kredit tarixini vaqtincha muzlatish',
      icon: Icons.ac_unit_rounded,
      color: Color(0xFF0288D1),
      category: ServiceCategory.extra,
      isFreezeToggle: true,
    ),
    ServiceItem(
      id: 'e6',
      title: AppStrings.srvGuarantor,
      subtitle: 'Siz kafil sifatida ko‘rsatilgan shartnomalar',
      icon: Icons.people_outline_rounded,
      color: Color(0xFF5E35B1),
      category: ServiceCategory.extra,
      details: [
        'Shartnoma #3341 — Chashma Kredit (qoldiq: 12 400 000 so‘m)',
        'Holat: O‘z vaqtida to‘lanmoqda',
      ],
    ),
    ServiceItem(
      id: 'e7',
      title: AppStrings.srvBan,
      subtitle: 'Yangi kredit rasmiylashtirishni cheklash',
      icon: Icons.gpp_bad_outlined,
      color: AppColors.scoreBad,
      category: ServiceCategory.extra,
      details: [
        'O‘zini-o‘zi taqiqlash xizmati (demo).',
        'Hozirda sizda faol taqiq mavjud emas.',
      ],
    ),
    ServiceItem(
      id: 'e8',
      title: AppStrings.srvOverdue,
      subtitle: '90 kundan ortiq kechikkan to‘lovlar holati',
      icon: Icons.warning_amber_rounded,
      color: Color(0xFFD84315),
      category: ServiceCategory.extra,
      details: [
        'AQ 90+ bo‘yicha faol qarzdorlik: 0 so‘m',
        'Oxirgi 12 oy ichida jiddiy kechikish aniqlanmadi (demo).',
      ],
    ),
    ServiceItem(
      id: 'e9',
      title: AppStrings.srvTrustedGuarantor,
      subtitle: 'Kafilning to‘lov intizomini tekshirish',
      icon: Icons.handshake_outlined,
      color: Color(0xFF00897B),
      category: ServiceCategory.extra,
      details: [
        'Ishonchli kafil darajasi: Yuqori (demo)',
        'Faol kafillik majburiyatlari soni: 1',
      ],
    ),
    ServiceItem(
      id: 'e10',
      title: AppStrings.srvCreditAlert,
      subtitle: 'Yangi so‘rov yoki kechikish haqida bildirishnoma',
      icon: Icons.notifications_active_outlined,
      color: AppColors.primaryDark,
      category: ServiceCategory.extra,
      details: [
        'Push-xabarnomalar: Yoqilgan',
        'Email hisobotlari: O‘chirilgan (demo)',
      ],
    ),
  ];

  static const List<BranchItem> branches = [
    BranchItem(
      id: 'b1',
      name: 'Zamin Kapital Bank — Markaziy filial (demo)',
      address: "Toshkent sh., Amir Temur shoh ko'chasi, 45",
      workHours: 'Du-Ju: 09:00 - 18:00',
      phone: '+998 71 200 10 01',
    ),
    BranchItem(
      id: 'b2',
      name: 'Navbahor Bank — Chilonzor bo‘limi (demo)',
      address: "Toshkent sh., Bunyodkor ko'chasi, 12",
      workHours: 'Du-Sha: 09:00 - 17:00',
      phone: '+998 71 200 10 02',
    ),
    BranchItem(
      id: 'b3',
      name: 'Oqtepa Bank — Samarqand filiali (demo)',
      address: "Samarqand sh., Mirzo Ulug'bek ko'chasi, 78",
      workHours: 'Du-Ju: 09:00 - 18:00',
      phone: '+998 66 230 11 03',
    ),
    BranchItem(
      id: 'b4',
      name: 'Baraka Moliya — Farg‘ona ofisi (demo)',
      address: "Farg'ona sh., Al-Farg'oniy ko'chasi, 21",
      workHours: 'Du-Ju: 09:00 - 17:30',
      phone: '+998 73 240 12 04',
    ),
    BranchItem(
      id: 'b5',
      name: 'Chashma Kredit — Buxoro filiali (demo)',
      address: "Buxoro sh., I. Mo'minov ko'chasi, 9",
      workHours: 'Du-Ju: 09:00 - 18:00',
      phone: '+998 65 220 13 05',
    ),
  ];
}
