class AppStrings {
  AppStrings._();

  // Ilova
  static const String appName = 'KATM';
  static const String appVersion = 'Ver. 1.0.0';
  static const String demoNotice =
      "O'quv/demo loyiha. Barcha ma'lumotlar shartli (mock) ko'rinishda berilgan.";

  // Mock foydalanuvchi
  static const String mockUserName = 'Firdavs Ilhomov';
  static const String mockUserPhone = '+998 91 045 12 22';
  static const String mockUserInitials = 'FI';

  // Pastki navigatsiya
  static const String navHome = 'Asosiy';
  static const String navPayment = "To'lov";
  static const String navServices = 'Xizmatlar';
  static const String navOffers = 'Takliflar';
  static const String navMore = "Ko'proq";

  // Yuqori header tooltip va dialoglar
  static const String menuTooltip = 'Menyu';
  static const String helpTitle = 'Yordam';
  static const String helpContent =
      "KATM ilovasi orqali siz skoring balingizni kuzatishingiz, "
      "kredit takliflarini solishtirishingiz, kredit kalkulyatoridan "
      "foydalanishingiz va xizmatlar bo'yicha ma'lumot olishingiz mumkin.";
  static const String notificationsTitle = 'Bildirishnomalar';
  static const String noNewNotifications =
      "Yangi muhim bildirishnomalar yo'q. Barcha mock xabarlar ko'rib chiqilgan.";
  static const String close = 'Yopish';
  static const String ok = 'Tushunarli';
  static const String cancel = 'Bekor qilish';

  // Drawer menyu
  static const String menuSettings = 'Sozlamalar';
  static const String menuSecurity = 'Xavfsizlik';
  static const String menuSupport = "Qo'llab-quvvatlash xizmati";
  static const String menuAddress = 'Manzil';
  static const String menuShare = "Do'stingiz bilan bo'lishish";
  static const String menuAgreement = 'Foydalanuvchi shartnomasi';
  static const String menuLogout = 'Ilovadan chiqish';
  static const String logoutConfirmTitle = 'Chiqish';
  static const String logoutConfirmBody =
      "Haqiqatan ham demo hisobdan chiqmoqchimisiz?";
  static const String logoutDone =
      "Demo rejim: chiqish amali simulyatsiya qilindi";
  static const String shareDone =
      "Havola nusxalandi (demo): https://example.com/kreditnazorat";

  // Asosiy ekran
  static const String homeGreeting = 'Salom, FIRDAVS!';
  static const String homeScoreTitle = 'Sizning kredit skoringingiz';
  static const String homeScoreSubtitle = "26-dek, 2026 sanasiga";
  static const String homeGoToInfoScore = "Info score ko'rish";
  static const String homeOffersTitle = 'Siz uchun takliflar';
  static const String homeSeeAll = 'Barchasi';
  static const String homeTipsTitle = 'Tezkor harakatlar';
  static const String maxScoreLabel = '/ 850';

  // Skoring darajalari
  static const String scoreBad = 'YOMON';
  static const String scoreFair = 'QONIQARLI';
  static const String scoreAverage = "O'RTACHA";
  static const String scoreGood = 'YAXSHI';
  static const String scoreExcellent = "A'LO";

  static const String scoreBadTitle = 'Yomon';
  static const String scoreFairTitle = 'Qoniqarli';
  static const String scoreAverageTitle = "O'rtacha";
  static const String scoreGoodTitle = 'Yaxshi';
  static const String scoreExcellentTitle = "A'lo";

  // To'lov ekrani
  static const String tabPayment = "To'lov";
  static const String tabMonitoring = 'Monitoring';
  static const String addCard = "Karta qo'shish";
  static const String addCardTitle = "Yangi karta qo'shish";
  static const String addCardHint =
      "Bu demo versiya. Haqiqiy karta ma'lumotlarini kiritmang.";
  static const String addCardNumberHint = '+998 88 888 88 88    ';
  static const String addCardExpiryHint = '12/28';
  static const String cardAddedSuccess =
      "Demo karta ro'yxatga qo'shildi (mock)";
  static const String searchHint = 'Qidiruv...';
  static const String searchEmpty = "Hech narsa topilmadi";
  static const String paymentCategoriesTitle = "To'lov kategoriyalari";
  static const String monitoringEmpty = "Monitoring yozuvlari topilmadi";
  static const String catMobile = 'Uyali aloqa';
  static const String catLandline = 'Uy telefoni';
  static const String catUtility = "Kommunal to'lovlar";
  static const String catInternet = 'Internet';
  static const String catServices = 'Xizmatlar';

  // Markaziy tugma bo'limi
  static const String tabCreditReports = 'Kredit hisobotlari';
  static const String tabActionHistory = 'Harakatlar tarixi';
  static const String tabExtraServices = "Qo'shimcha xizmatlar";
  static const String creditHistoryInfoScore = 'Kredit tarixi (infoscore)';
  static const String creditHistorySubtitle =
      "To'liq skoring bahosi va shartnomalar bo'yicha umumiy ma'lumot";

  // Harakatlar tarixi
  static const String histLoaded = 'Yuklangan tarixlar';
  static const String histPayments = "To'lovlar";
  static const String histSms = 'SMS-xabarnoma';
  static const String histFreeze = 'Freeze';
  static const String histStats = "So'rovlar statistikasi";
  static const String histBan = 'Kreditga taqiq';

  // Qo'shimcha xizmatlar
  static const String srvApplications = 'Mening arizalarim';
  static const String srvConsents = 'Mening roziliklarim';
  static const String srvSms = 'SMS-xabarnoma';
  static const String srvDynamics = 'Skoring dinamikasi';
  static const String srvFreeze = 'Freeze';
  static const String srvGuarantor = 'Kimga kafilman';
  static const String srvBan = 'Kreditga taqiq';
  static const String srvOverdue = "Muddati o'tgan to'lovlar (AQ 90+)";
  static const String srvTrustedGuarantor = 'Ishonchli kafil';
  static const String srvCreditAlert = 'Kredit-xabarnoma';

  // Freeze / Skoring dinamikasi
  static const String freezeTitle = 'Kredit tarixini muzlatish (Freeze)';
  static const String freezeDescription =
      "Freeze yoqilganda yangi kredit arizalariga rozilik bermasdan "
      "kredit tarixingizni so'rash cheklanadi (demo sozlama).";
  static const String freezeActive = 'Holat: Faol (himoyalangan)';
  static const String freezeInactive = "Holat: O'chirilgan";
  static const String dynamicsTitle = "So'nggi 6 oylik skoring o'zgarishi";
  static const String dynamicsNote =
      "Vaqtida amalga oshirilgan to'lovlar ballingizni barqaror oshiradi.";

  // Takliflar
  static const String tabCreditCard = 'Kredit kartasi';
  static const String tabMicroLoan = 'Mikroqarz';
  static const String badgeOnline = 'Onlayn';
  static const String labelRate = 'Foiz';
  static const String labelTerm = 'Muddat';
  static const String labelAmount = 'Summa';
  static const String offerApplyButton = 'Batafsil';
  static const String offerDemoMessage =
      "Demo rejim: ariza yuborish imkoniyati simulatsiya qilindi.";

  // Ko'proq
  static const String moreAddresses = "Kredit tashkilotlarning manzillari";
  static const String moreAddressesSubtitle =
      "Filiallar, ish vaqti va aloqa raqamlari (mock ro'yxat)";
  static const String moreCalculator = 'Universal kredit kalkulyatori';
  static const String moreCalculatorSubtitle =
      "Annuitet va differensial to'lovlarni oy-oy hisoblash";
  static const String moreAboutTitle = 'Ilova haqida';
  static const String moreAboutSubtitle =
      "O'quv/demo maqsadida tayyorlangan KATM ilovasi.";

  // Kalkulyator
  static const String calcTitle = 'Kredit kalkulyatori';
  static const String calcAmount = "Kredit summasi (so'm)";
  static const String calcRate = 'Yillik foiz stavkasi (%)';
  static const String calcMonths = 'Muddat (oy)';
  static const String calcTypeAnnuity = 'Annuitet';
  static const String calcTypeDiff = 'Differensial';
  static const String calcButton = 'Hisoblash';
  static const String calcResultTitle = 'Hisob-kitob natijasi';
  static const String calcMonthlyPayment = "Oylik to'lov";
  static const String calcTotalPayment = "Umumiy to'lov";
  static const String calcOverpayment = "Ortiqcha to'lov";
  static const String calcFirstLastPayment = "1-oy / oxirgi oy to'lovi";
  static const String calcScheduleTitle = "Oy-oy to'lov jadvali";
  static const String calcColMonth = 'Oy';
  static const String calcColPayment = "To'lov";
  static const String calcColPrincipal = 'Asosiy';
  static const String calcColInterest = 'Foiz';
  static const String calcColBalance = 'Qoldiq';
  static const String calcInvalidInput =
      "Iltimos, barcha maydonlarga to'g'ri musbat son kiriting.";
  static const String currencySom = "so'm";

  // Info score ekrani
  static const String infoScoreTitle = 'Info score';
  static const String infoSheetTitle = 'Kredit skoringi nima?';
  static const String infoSheetBody =
      "Kredit skoringi — bu qarz oluvchining to'lov intizomi, ochiq va "
      "yopilgan shartnomalari, arizalar soni hamda muddati o'tgan qarzlari "
      "asosida hisoblanadigan shartli ball tizimi (0 dan 850 gacha).\n\n"
      "Ball qanchalik yuqori bo'lsa, kredit tashkilotlarida qulay shartlarda "
      "kredit olish imkoniyati shunchalik katta bo'ladi.";
  static const String infoSummaryTitle = "Umumlashtirilgan ma'lumotlar";
  static const String infoApplications = 'Arizalar soni';
  static const String infoContracts = 'Shartnomalar soni';
  static const String infoContingent = 'Shartli majburiyatlar';
  static const String infoOverdueCount =
      "Asosiy qarz (AQ) bo'yicha muddati o'tgan to'lovlar soni";
  static const String infoTotalDebt = "Umumiy qarz qoldig'i summasi";
  static const String infoTotalOverdue = "Umumiy muddati o'tgan qism summasi";
  static const String infoGetHistoryBtn = 'Kredit tarixini olish';

  // Kredit tarixi ekrani
  static const String creditHistoryPageTitle = 'Kredit tarixi';
  static const String creditHistoryPageSubtitle =
      "Shartli kredit shartnomalari ro'yxati (mock)";
  static const String statusActive = 'Faol';
  static const String statusClosed = 'Yopilgan';
  static const String statusOverdue = "Muddati o'tgan";
}
