// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hindi (`hi`).
class AppLocalizationsHi extends AppLocalizations {
  AppLocalizationsHi([String locale = 'hi']) : super(locale);

  @override
  String get appTitle => 'इनवॉइसो';

  @override
  String get actionSave => 'सहेजें';

  @override
  String get actionCancel => 'रद्द करें';

  @override
  String get actionSkip => 'छोड़ें';

  @override
  String get actionNext => 'अगला';

  @override
  String get actionBack => 'पीछे';

  @override
  String get actionGetStarted => 'शुरू करें';

  @override
  String get commonLanguage => 'भाषा';

  @override
  String get commonBeta => 'बीटा';

  @override
  String get commonSystemDefault => 'सिस्टम डिफ़ॉल्ट';

  @override
  String get commonTheme => 'थीम';

  @override
  String get themeLight => 'लाइट';

  @override
  String get themeDark => 'डार्क';

  @override
  String get themeSystem => 'सिस्टम';

  @override
  String get onboardingStepCompanyTitle => 'कंपनी';

  @override
  String get onboardingStepCompanySubtitle => 'अपने व्यवसाय के बारे में बताएं';

  @override
  String get onboardingStepInvoiceTitle => 'इनवॉइस सेटिंग्स';

  @override
  String get onboardingStepInvoiceSubtitle => 'अपने इनवॉइस की सेटिंग करें';

  @override
  String get onboardingStepPurchaseBillsTitle => 'खरीद बिल और आपूर्तिकर्ता';

  @override
  String get onboardingStepPurchaseBillsSubtitle =>
      'आपूर्तिकर्ता बिल और स्टॉक खरीद ट्रैक करें (वैकल्पिक)';

  @override
  String get onboardingStepAppearanceTitle => 'इनवॉइस स्वरूप';

  @override
  String get onboardingStepAppearanceSubtitle => 'पेज साइज़ और टेम्पलेट चुनें';

  @override
  String get onboardingStepDoneTitle => 'सब तैयार';

  @override
  String get onboardingCompanyNameLabel => 'कंपनी का नाम';

  @override
  String get onboardingCountryLabel => 'देश';

  @override
  String get onboardingLogoLabel => 'कंपनी लोगो';

  @override
  String get onboardingCurrencyLabel => 'मुद्रा';

  @override
  String get onboardingDateFormatLabel => 'तारीख़ प्रारूप';

  @override
  String get onboardingInvoiceStartingNumberLabel => 'इनवॉइस प्रारंभ संख्या';

  @override
  String get onboardingLeadingZerosLabel => 'अग्रणी शून्य';

  @override
  String get onboardingLeadingZerosSubtitle =>
      'इनवॉइस नंबर को 8 अंकों तक पैड करें (जैसे 00000007)';

  @override
  String get onboardingDefaultTaxRateLabel => 'डिफ़ॉल्ट टैक्स दर (%)';

  @override
  String get onboardingEnablePurchaseBillsSuppliersLabel =>
      'खरीद बिल और आपूर्तिकर्ता सक्षम करें';

  @override
  String get onboardingEnablePurchaseBillsSuppliersSubtitle =>
      'डैशबोर्ड मेनू में खरीद बिल और आपूर्तिकर्ता जोड़ता है। आप इसे कभी भी सेटिंग्स में बदल सकते हैं।';

  @override
  String get onboardingPageSizeLabel => 'पेज साइज़';

  @override
  String get onboardingTemplateLabel => 'इनवॉइस टेम्पलेट';

  @override
  String get onboardingDoneHeadline => 'सब तैयार है!';

  @override
  String get onboardingDoneBody =>
      'आपकी कंपनी, इनवॉइस और टेम्पलेट का विवरण सहेजा जा चुका है। आप इन्हें बाद में सेटिंग्स से बदल सकते हैं।';

  @override
  String get splashInitErrorTitle => 'आरंभीकरण त्रुटि';

  @override
  String splashInitErrorMessage(String error) {
    return 'डेटाबेस आरंभ करने में विफल।\n\n$error';
  }

  @override
  String get actionRetry => 'पुनः प्रयास करें';

  @override
  String loadFailedMessage(String error) {
    return 'डेटा लोड नहीं हो सका: $error';
  }

  @override
  String get splashInitializingMessage => 'ऐप आरंभ हो रहा है...';

  @override
  String get testGateNoInternetTitle =>
      'टेस्ट इंस्टॉलर को सत्यापन के लिए इंटरनेट एक्सेस चाहिए।';

  @override
  String get testGateExpiredTitle => 'यह टेस्ट बिल्ड समाप्त हो चुका है।';

  @override
  String get testGateNoInternetSubtitle =>
      'इंटरनेट से जुड़ें और पुनः प्रयास करें।';

  @override
  String testGateExpiredSubtitle(String email) {
    return 'सहायता से संपर्क करें: $email';
  }

  @override
  String get dashboardSessionExpiredMessage =>
      'निष्क्रियता के कारण सत्र समाप्त हो गया।';

  @override
  String get dashboardUnknownTabLabel => 'अज्ञात टैब';

  @override
  String dashboardInvoiceLayoutTooltip(String layout) {
    return 'इनवॉइस लेआउट: $layout — जानकारी के लिए टैप करें';
  }

  @override
  String get dashboardLayoutNew => 'नया';

  @override
  String get dashboardLayoutClassic => 'क्लासिक';

  @override
  String get dashboardInvoiceLayoutDialogTitle => 'इनवॉइस लेआउट';

  @override
  String dashboardInvoiceLayoutDialogBody(String layout) {
    return 'आप $layout \"नया इनवॉइस\" लेआउट उपयोग कर रहे हैं। आप इसे सेटिंग्स > एक्सेसिबिलिटी से बदल सकते हैं। ध्यान दें: बीच में बदलने से इस फ़ॉर्म के असहेजे बदलाव हट जाएंगे।';
  }

  @override
  String get actionClose => 'बंद करें';

  @override
  String get dashboardOpenSettingsAction => 'सेटिंग्स खोलें';

  @override
  String get dashboardCollapseSidebarTooltip => 'साइडबार संक्षिप्त करें';

  @override
  String get dashboardExpandSidebarTooltip => 'साइडबार विस्तृत करें';

  @override
  String get navDashboard => 'डैशबोर्ड';

  @override
  String get navNewInvoice => 'नया इनवॉइस';

  @override
  String get navInvoices => 'इनवॉइस';

  @override
  String get navServices => 'नकद विनिमय सेवाएँ';

  @override
  String get navQuotations => 'कोटेशन';

  @override
  String get navReceipts => 'रसीदें';

  @override
  String get navCreditNotes => 'क्रेडिट नोट';

  @override
  String get navDebitNotes => 'डेबिट नोट';

  @override
  String get navCustomers => 'ग्राहक';

  @override
  String get navProducts => 'उत्पाद';

  @override
  String get navReports => 'रिपोर्ट';

  @override
  String get navPurchaseBills => 'खरीद बिल';

  @override
  String get navSuppliers => 'आपूर्तिकर्ता';

  @override
  String get navSettings => 'सेटिंग्स';

  @override
  String get navMarketplace => 'मार्केटप्लेस';

  @override
  String get navNewBadge => 'नया';

  @override
  String get dashboardMarketplaceBannerTitle => 'नया: टेम्पलेट मार्केटप्लेस';

  @override
  String get dashboardMarketplaceBannerSubtitle =>
      'आपके व्यवसाय के लिए पेशेवर इनवॉइस डिज़ाइन, मुफ़्त और प्रीमियम, इंस्टॉल के लिए तैयार।';

  @override
  String get dashboardMarketplaceBannerAction => 'टेम्पलेट देखें';

  @override
  String get dashboardRoleAdmin => 'एडमिन';

  @override
  String get dashboardRoleUser => 'उपयोगकर्ता';

  @override
  String get dashboardSupportTooltip => 'सहायता';

  @override
  String get buyMeCoffeeLabel => 'Buy me a coffee';

  @override
  String get supportInvoisoTitle => 'Invoiso को आगे बढ़ाने में मदद करें';

  @override
  String get supportInvoisoMessage =>
      'अगर Invoiso आपका काम आसान बनाता है, तो इसके विकास में योगदान करने पर विचार करें। हर योगदान प्रोजेक्ट को बेहतर बनाने और इसे सबके लिए मुफ़्त रखने में मदद करता है।';

  @override
  String get supportCoffeeHint => 'कार्ड से भुगतान, किसी भी देश से';

  @override
  String get supportGithubLabel => 'GitHub पर स्पॉन्सर करें';

  @override
  String get supportGithubHint => 'GitHub अकाउंट ज़रूरी';

  @override
  String get supportUpiLabel => 'UPI से योगदान करें';

  @override
  String get supportUpiHint => 'भारत, कोई भी UPI ऐप';

  @override
  String get supportLinkFailedMessage =>
      'ब्राउज़र नहीं खुल सका। यह लिंक कॉपी करके खुद खोलें:';

  @override
  String get dashboardLogoutTooltip => 'लॉगआउट';

  @override
  String get dashboardTestBuildBadge => 'टेस्ट बिल्ड';

  @override
  String get dashboardTestBadgeShort => 'टेस्ट';

  @override
  String get dashboardKeyboardShortcutsTitle => 'कीबोर्ड शॉर्टकट';

  @override
  String get dashboardShortcutsBannerTitle => 'नया: कीबोर्ड शॉर्टकट';

  @override
  String get dashboardShortcutsBannerSubtitle =>
      'नए इनवॉइस के लिए Ctrl+Q, सहेजने के लिए Ctrl+S, और भी बहुत कुछ।';

  @override
  String get dashboardPurchaseBannerTitle => 'नया: खरीद बिल और आपूर्तिकर्ता';

  @override
  String get dashboardPurchaseBannerSubtitle =>
      'आपूर्तिकर्ता बिल दर्ज करें, स्टॉक अपने आप अपडेट करें, और हर आपूर्तिकर्ता का बकाया ट्रैक करें।';

  @override
  String get dashboardPurchaseBannerAction => 'चालू करें';

  @override
  String get dashboardViewAllAction => 'सभी देखें';

  @override
  String get dashboardLayoutBannerTitle => 'नया: कई डैशबोर्ड लेआउट';

  @override
  String get dashboardLayoutBannerSubtitle =>
      'ऊपर-दाईं ओर ग्रिड आइकन का उपयोग करके डिफ़ॉल्ट, क्लासिक, बेंटो और सिंपल फीड के बीच स्विच करें।';

  @override
  String get actionGotIt => 'समझ गया';

  @override
  String get dashboardThemeBannerTitle => 'नया: डार्क मोड';

  @override
  String get dashboardThemeBannerSubtitle =>
      'हम इसे अभी और बेहतर बना रहे हैं — सेटिंग्स > कंपनी जानकारी से इसे चालू करें और बताएं कि क्या ठीक नहीं लग रहा।';

  @override
  String dashboardSupportBannerTitle(String count) {
    return 'आपने $count इनवॉइस बनाए हैं!';
  }

  @override
  String get dashboardSupportBannerReviewSubtitle =>
      'Invoiso पसंद आ रहा है? एक त्वरित समीक्षा बहुत मदद करती है।';

  @override
  String get dashboardSupportBannerSupportSubtitle =>
      'लगता है Invoiso आपके काम का हिस्सा बन गया है। अगर यह मददगार रहा हो, तो जब उचित लगे प्रोजेक्ट को सपोर्ट करने पर विचार करें।';

  @override
  String get dashboardReviewAction => 'समीक्षा करें';

  @override
  String get dashboardSupportAction => 'योगदान करें';

  @override
  String get dashboardOverviewTitle => 'डैशबोर्ड अवलोकन';

  @override
  String get actionRefresh => 'रीफ्रेश करें';

  @override
  String get helpSearchTooltip => 'Search Help & Settings';

  @override
  String dashboardOutOfStockCountLabel(int count) {
    return '$count स्टॉक में नहीं';
  }

  @override
  String get dashboardRevenueCollectedLabel => 'प्राप्त राजस्व';

  @override
  String get dashboardOutstandingLabel => 'बकाया';

  @override
  String dashboardOverdueCountLabel(int count) {
    return '$count अतिदेय';
  }

  @override
  String get dashboardRecentInvoicesTitle => 'हाल के दस्तावेज़';

  @override
  String get dashboardLastFiveInvoicesLabel => 'पिछले 5 दस्तावेज़';

  @override
  String get dashboardColDocumentNo => 'दस्तावेज़ सं.';

  @override
  String get dashboardColType => 'प्रकार';

  @override
  String get dashboardNoInvoicesYetTitle => 'अभी तक कोई इनवॉइस नहीं';

  @override
  String get dashboardNoInvoicesYetSubtitle =>
      'यहाँ देखने के लिए अपना पहला इनवॉइस बनाएं';

  @override
  String get actionView => 'देखें';

  @override
  String get actionEdit => 'संपादित करें';

  @override
  String get actionDuplicate => 'डुप्लिकेट करें';

  @override
  String get actionPdfPreview => 'PDF पूर्वावलोकन';

  @override
  String get actionDownloadPdf => 'PDF डाउनलोड करें';

  @override
  String get actionPrint => 'प्रिंट करें';

  @override
  String get actionPayment => 'भुगतान';

  @override
  String get actionDelete => 'हटाएं';

  @override
  String get actionRecordPayment => 'भुगतान दर्ज करें';

  @override
  String dashboardDueDateLabel(String date) {
    return 'देय: $date';
  }

  @override
  String get labelInvoice => 'इनवॉइस';

  @override
  String get labelQuotation => 'कोटेशन';

  @override
  String get labelReceipt => 'रसीद';

  @override
  String get labelDeliveryNote => 'डिलीवरी चालान';

  @override
  String get deliveryNoteAgainstInvoiceLabel => 'इनवॉइस # के विरुद्ध';

  @override
  String get deliveryNoteTitleChallanLabel => 'डिलीवरी चालान';

  @override
  String get createInvoiceDeliveryNoteTitleLabel => 'डिलीवरी नोट का शीर्षक';

  @override
  String get invoiceSettingsDefaultDeliveryNoteTitleLabel =>
      'डिलीवरी नोट का डिफ़ॉल्ट शीर्षक';

  @override
  String get invoiceSettingsDeliveryNoteLayoutLabel => 'डिलीवरी नोट लेआउट';

  @override
  String get deliveryNoteLayoutSameAsInvoice => 'इनवॉइस जैसा (कीमतों के साथ)';

  @override
  String get deliveryNoteLayoutSimpleChallan => 'सरल चालान (मूल्य सहित, GST)';

  @override
  String get deliveryNoteLayoutChallanNoPrices => 'सरल चालान (बिना कीमत)';

  @override
  String get navDeliveryNotes => 'डिलीवरी चालान';

  @override
  String get deliveryNoteStatusOpen => 'खुला';

  @override
  String get deliveryNoteStatusDelivered => 'डिलीवर हुआ';

  @override
  String get deliveryNoteStatusCancelled => 'रद्द';

  @override
  String get deliveryNoteStatusInvoiced => 'इनवॉइस बना';

  @override
  String get deliveryNoteMarkDeliveredAction =>
      'डिलीवर के रूप में चिह्नित करें';

  @override
  String get deliveryNoteCancelAction => 'डिलीवरी चालान रद्द करें';

  @override
  String get deliveryNoteHideCancelledLabel => 'रद्द डिलीवरी चालान छिपाएँ';

  @override
  String deliveryNoteCancelConfirmBody(String number) {
    return 'डिलीवरी चालान #$number रद्द करें? इसे वापस नहीं किया जा सकता। स्टॉक नहीं बदलेगा।';
  }

  @override
  String deliveryNoteRestoreBlocked(String number) {
    return 'डिलीवरी चालान #$number ट्रैश में ही रहेगा: इसका इनवॉइस रद्द है या ट्रैश में है, या उस पर पहले से दूसरा सक्रिय डिलीवरी चालान है।';
  }

  @override
  String get deliveryNoteCreateAction => 'डिलीवरी चालान बनाएँ';

  @override
  String deliveryNoteBadge(String number) {
    return 'DC #$number';
  }

  @override
  String deliveryNoteBlocksInvoiceMessage(String invoice, String note) {
    return 'इनवॉइस #$invoice पर डिलीवरी चालान #$note है। पहले डिलीवरी चालान रद्द करें।';
  }

  @override
  String deliveryNoteAlreadyExists(String invoice, String note) {
    return 'इनवॉइस #$invoice पर पहले से डिलीवरी चालान #$note है।';
  }

  @override
  String dashboardWelcomeBackMessage(String username) {
    return 'वापसी पर स्वागत है, $username';
  }

  @override
  String get dashboardBusinessGlanceSubtitle =>
      'यहाँ आपके व्यवसाय की एक झलक है';

  @override
  String get dashboardDueSoonTitle => 'जल्द देय';

  @override
  String dashboardInvoiceCountLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count इनवॉइस',
      one: '1 इनवॉइस',
    );
    return '$_temp0';
  }

  @override
  String get dashboardTodayTomorrowLabel => 'आज और कल';

  @override
  String get dashboardDueTodayBadge => 'आज देय';

  @override
  String get dashboardDueTomorrowBadge => 'कल देय';

  @override
  String get dashboardOverdueSectionTitle => 'अतिदेय';

  @override
  String get dashboardOldestFirstLabel => 'सबसे पुराना पहले';

  @override
  String dashboardDaysOverdueLabel(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days दिन से अतिदेय',
      one: '1 दिन से अतिदेय',
    );
    return '$_temp0';
  }

  @override
  String get dashboardNewStockQuantityLabel => 'नई स्टॉक मात्रा';

  @override
  String get actionUpdate => 'अपडेट करें';

  @override
  String get labelService => 'सेवा';

  @override
  String get labelProduct => 'उत्पाद';

  @override
  String dashboardStockLabel(num count) {
    return 'स्टॉक: $count';
  }

  @override
  String get actionUpdateStock => 'स्टॉक अपडेट करें';

  @override
  String get paymentStatusPaid => 'भुगतान किया गया';

  @override
  String get paymentStatusPartial => 'आंशिक';

  @override
  String get paymentStatusUnpaid => 'अवैतनिक';

  @override
  String get dashboardDuplicateInvoiceTitle => 'इनवॉइस डुप्लिकेट करें';

  @override
  String dashboardDuplicateInvoiceBody(String number, String customerName) {
    return 'इनवॉइस #$number\n($customerName) की प्रतिलिपि इस रूप में बनाएं:';
  }

  @override
  String get dashboardDeleteInvoiceTitle => 'इनवॉइस हटाएं';

  @override
  String dashboardDeleteInvoiceBody(String number) {
    return 'क्या आप वाकई इनवॉइस #$number हटाना चाहते हैं? यह क्रिया पूर्ववत नहीं की जा सकती।';
  }

  @override
  String get dashboardLayoutTooltip => 'डैशबोर्ड लेआउट';

  @override
  String get dashboardLayoutDefaultTitle => 'डिफ़ॉल्ट';

  @override
  String get dashboardLayoutDefaultSubtitle => 'मूल लेआउट';

  @override
  String get dashboardLayoutClassicSubtitle => 'चार्ट + KPI ग्रिड';

  @override
  String get dashboardLayoutBentoTitle => 'बेंटो';

  @override
  String get dashboardLayoutBentoSubtitle => 'मुख्य चार्ट + कार्ड ग्रिड';

  @override
  String get dashboardLayoutSimpleTitle => 'सिंपल फीड';

  @override
  String get dashboardLayoutSimpleSubtitle => 'साफ़ सूची दृश्य';

  @override
  String get dashboardTotalInvoicesLabel => 'कुल इनवॉइस';

  @override
  String get dashboardRevenueLast6MonthsTitle => 'राजस्व — पिछले 6 महीने';

  @override
  String get dashboardNoPaymentDataYetLabel => 'अभी तक भुगतान डेटा नहीं';

  @override
  String get dashboardFinancialOverviewTitle => 'वित्तीय अवलोकन';

  @override
  String get dashboardCollectedLabel => 'प्राप्त';

  @override
  String dashboardInvoiceCountOverdueLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count इनवॉइस अतिदेय',
      one: '1 इनवॉइस अतिदेय',
    );
    return '$_temp0';
  }

  @override
  String dashboardLastNLabel(int n) {
    return 'पिछले $n';
  }

  @override
  String get labelCustomer => 'ग्राहक';

  @override
  String get labelAmount => 'राशि';

  @override
  String get dashboardZeroLeftLabel => '0 बचे';

  @override
  String get labelStock => 'स्टॉक';

  @override
  String get actionPay => 'भुगतान करें';

  @override
  String get dashboardQuickActionsTitle => 'त्वरित कार्रवाइयां';

  @override
  String get dashboardPdfActionsTooltip => 'PDF कार्रवाइयां';

  @override
  String get dashboardActionsTooltip => 'कार्रवाइयां';

  @override
  String get dashboardTopCustomersTitle => 'शीर्ष ग्राहक';

  @override
  String get dashboardTopProductsTitle => 'शीर्ष उत्पाद';

  @override
  String dashboardUnitsLabel(String qty) {
    return '$qty इकाइयां';
  }

  @override
  String get dashboardBetaBadge => 'बीटा';

  @override
  String get dashboardOutOfStockSectionTitle => 'स्टॉक खत्म';

  @override
  String dashboardItemCountLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count वस्तुएं',
      one: '1 वस्तु',
    );
    return '$_temp0';
  }

  @override
  String get dashboardTapToRestockLabel => 'पुनः स्टॉक करने के लिए टैप करें';

  @override
  String get createInvoiceUnsavedChangesTitle => 'असहेजे परिवर्तन';

  @override
  String get createInvoiceUnsavedChangesMessage =>
      'इस इनवॉइस में असहेजे परिवर्तन हैं। बाहर जाने से पहले सहेजें?';

  @override
  String get createInvoiceKeepEditingButton => 'संपादन जारी रखें';

  @override
  String get actionDiscard => 'छोड़ दें';

  @override
  String createInvoiceErrorLoadingDataMessage(String e) {
    return 'डेटा लोड करने में त्रुटि: $e';
  }

  @override
  String get createInvoiceInsufficientStockTitle => 'अपर्याप्त स्टॉक';

  @override
  String createInvoiceInsufficientStockMessage(num stock, double qty) {
    return 'केवल $stock इकाई(यां) उपलब्ध हैं। फिर भी $qty जोड़ें?';
  }

  @override
  String get createInvoiceAddAnywayButton => 'फिर भी जोड़ें';

  @override
  String get createInvoiceOutOfStockTitle => 'स्टॉक में नहीं';

  @override
  String createInvoiceOutOfStockMessage(String name) {
    return '$name स्टॉक में नहीं है। फिर भी जोड़ें?';
  }

  @override
  String get createInvoiceUnlimitedStockLabel => 'असीमित स्टॉक';

  @override
  String createInvoiceAvailableStockLabel(num stock) {
    return 'उपलब्ध स्टॉक: $stock';
  }

  @override
  String get fieldDiscountLabel => 'छूट';

  @override
  String get fieldUnitPriceOverrideLabel => 'इकाई मूल्य (ओवरराइड)';

  @override
  String get fieldExtraCostLabel => 'अतिरिक्त लागत (वैकल्पिक)';

  @override
  String get fieldInsertAtPositionLabel => 'इस स्थिति पर जोड़ें';

  @override
  String get actionAdd => 'जोड़ें';

  @override
  String get createInvoiceProductAlreadyAddedMessage =>
      'यह उत्पाद पहले से जोड़ा जा चुका है';

  @override
  String get createInvoiceCustomerNameRequiredMessage =>
      'कृपया ग्राहक का नाम दर्ज करें';

  @override
  String get createInvoiceAtLeastOneItemRequiredMessage =>
      'कृपया कम से कम एक आइटम जोड़ें';

  @override
  String createInvoiceCreatedSuccessMessage(String invoiceTypeLabel) {
    return '$invoiceTypeLabel सफलतापूर्वक बनाया गया!';
  }

  @override
  String createInvoiceErrorCreatingMessage(String e) {
    return 'इनवॉइस बनाने में त्रुटि: $e';
  }

  @override
  String get createInvoiceEditItemTitle => 'आइटम संपादित करें';

  @override
  String get createInvoiceCustomItemTitle => 'कस्टम आइटम';

  @override
  String get fieldItemNameLabel => 'आइटम का नाम';

  @override
  String get fieldAliasForPdfLabel => 'उपनाम (PDF के लिए)';

  @override
  String get fieldUnitPriceLabel => 'इकाई मूल्य';

  @override
  String get fieldRateLabel => 'दर';

  @override
  String get fieldTaxRateLabel => 'टैक्स दर (%)';

  @override
  String get fieldPriceIncludesTaxLabel => 'मूल्य में टैक्स शामिल है';

  @override
  String get createInvoicePhoneAlreadyInUseTitle =>
      'फ़ोन नंबर पहले से उपयोग में है';

  @override
  String createInvoicePhoneAlreadyInUseMessage(String ownerName) {
    return 'यह फ़ोन नंबर \"$ownerName\" का है।\n\nइस ग्राहक को ऐसे फ़ोन नंबर से सहेजा नहीं जा सकता जो पहले से किसी और का है।';
  }

  @override
  String get actionOk => 'ठीक है';

  @override
  String get createInvoiceCustomerNameRequiredBeforeSavingMessage =>
      'सहेजने से पहले कृपया ग्राहक का नाम दर्ज करें';

  @override
  String get createInvoicePhoneChangedTitle => 'फ़ोन नंबर बदला गया';

  @override
  String createInvoicePhoneChangedMessage(String name) {
    return '\"$name\" का फ़ोन नंबर बदल गया है।\n\nक्या उनका मौजूदा रिकॉर्ड अपडेट करें, या इसे नए ग्राहक के रूप में सहेजें?';
  }

  @override
  String get createInvoiceSaveAsNewButton => 'नए के रूप में सहेजें';

  @override
  String get createInvoiceUpdateExistingButton => 'मौजूदा अपडेट करें';

  @override
  String createInvoiceCustomerUpdatedMessage(String name) {
    return '$name ग्राहक सूची में अपडेट किया गया';
  }

  @override
  String get createInvoiceCustomerAlreadyExistsTitle =>
      'ग्राहक पहले से मौजूद है';

  @override
  String createInvoiceCustomerAlreadyExistsMessage(String name) {
    return '\"$name\" इस फ़ोन नंबर के साथ पहले से सहेजा गया है।\n\nक्या उनका मौजूदा विवरण उपयोग करें, या वर्तमान जानकारी से रिकॉर्ड अपडेट करें?';
  }

  @override
  String get createInvoiceUseExistingButton => 'मौजूदा उपयोग करें';

  @override
  String createInvoiceUsingExistingCustomerMessage(String name) {
    return 'मौजूदा ग्राहक \"$name\" का उपयोग किया जा रहा है';
  }

  @override
  String createInvoiceCustomerSavedMessage(String name) {
    return '$name ग्राहक सूची में सहेजा गया';
  }

  @override
  String get createInvoiceCustomerRecordGoneMessage =>
      'ग्राहक रिकॉर्ड अब मौजूद नहीं है';

  @override
  String get createInvoiceCustomerRefreshedMessage =>
      'ग्राहक विवरण ताज़ा किया गया';

  @override
  String get fieldLabelLabel => 'लेबल';

  @override
  String get hintLabelExample => 'जैसे शिपिंग';

  @override
  String get tooltipRemove => 'हटाएं';

  @override
  String get createInvoiceAddRowButton => 'पंक्ति जोड़ें';

  @override
  String get fieldDiscountPerUnitLabel => 'प्रति इकाई छूट';

  @override
  String get createInvoiceDiscountPerUnitFormulaOn => '(मूल्य − छूट) × मात्रा';

  @override
  String get createInvoiceDiscountPerUnitFormulaOff => '(मूल्य × मात्रा) − छूट';

  @override
  String get createInvoicePrevBalanceShortLabel => 'पिछला शेष';

  @override
  String get createInvoicePreviousBalanceDueLabel => 'पिछला बकाया शेष';

  @override
  String get createInvoicePaymentSectionLabel => 'भुगतान';

  @override
  String get createInvoiceBalanceDueLabel => 'शेष देय राशि';

  @override
  String createInvoicePaymentNotRecordedMessage(String error) {
    return 'इनवॉइस सहेजा गया, लेकिन भुगतान दर्ज नहीं हुआ: $error. इसे इनवॉइस सूची से जोड़ें।';
  }

  @override
  String createInvoiceSavedEarlierMessage(String number) {
    return '$number आपके पिछले प्रयास में पहले ही सहेजा जा चुका है (जवाब मिलने से पहले कनेक्शन टूट गया)। उसके बाद किए गए बदलाव सहेजे नहीं गए — उन्हें जोड़ने के लिए इसे संपादित करें।';
  }

  @override
  String get createInvoiceDueShortLabel => 'बकाया';

  @override
  String get createInvoiceTotalDueLabel => 'कुल बकाया';

  @override
  String createInvoiceUpdatedSuccessMessage(String invoiceTypeLabel) {
    return '$invoiceTypeLabel सफलतापूर्वक अपडेट किया गया!';
  }

  @override
  String createInvoiceTotalBelowPaidMessage(String paid) {
    return 'नया कुल पहले से भुगतान किए गए $paid से कम है। पहले भुगतान लागू करें में भुगतान हटाएँ, या कुल को इस राशि के बराबर या अधिक रखें।';
  }

  @override
  String createInvoiceErrorUpdatingMessage(String e) {
    return 'इनवॉइस अपडेट करने में त्रुटि: $e';
  }

  @override
  String createInvoiceCreatedHeadline(String invoiceTypeLabel) {
    return '$invoiceTypeLabel सफलतापूर्वक बनाया गया!';
  }

  @override
  String createInvoiceIdLabel(String invoiceTypeLabel, String invoiceNumber) {
    return '$invoiceTypeLabel आईडी: $invoiceNumber';
  }

  @override
  String get createInvoiceViewDetailsLabel => 'विवरण देखें';

  @override
  String get createInvoicePreviewPdfLabel => 'PDF पूर्वावलोकन';

  @override
  String get createInvoicePreviewPdfTooltip =>
      'PDF पूर्वावलोकन (शॉर्टकट: Ctrl+o)';

  @override
  String get createInvoicePrintPdfLabel => 'PDF प्रिंट करें';

  @override
  String get createInvoicePrintPdfTooltip =>
      'PDF प्रिंट करें (शॉर्टकट: Ctrl+p)';

  @override
  String get actionDismiss => 'खारिज करें';

  @override
  String get createInvoiceCreateNewInvoiceButton =>
      'नया इनवॉइस बनाएं (शॉर्टकट: Ctrl+q)';

  @override
  String createInvoiceAppBarTitle(String invoiceTypeLabel) {
    return 'नया $invoiceTypeLabel बनाएं';
  }

  @override
  String get commonLoadingDataMessage => 'डेटा लोड हो रहा है...';

  @override
  String get createInvoiceAddItemBeforeCreatingMessage =>
      'इनवॉइस बनाने से पहले कम से कम एक आइटम जोड़ें।';

  @override
  String createInvoiceCreatedTitleShort(String invoiceTypeLabel) {
    return '$invoiceTypeLabel बनाया गया';
  }

  @override
  String createInvoiceEditTitle(String invoiceTypeLabel) {
    return '$invoiceTypeLabel संपादित करें';
  }

  @override
  String createInvoiceDuplicateAsTitle(String invoiceTypeLabel) {
    return '$invoiceTypeLabel के रूप में डुप्लिकेट करें';
  }

  @override
  String get createInvoiceNewShortLabel => 'नया';

  @override
  String get createInvoiceNewInvoiceShortcutLabel =>
      'नया इनवॉइस (शॉर्टकट: Ctrl+q)';

  @override
  String get createInvoiceSavingEllipsisLabel => 'सहेजा जा रहा है...';

  @override
  String get createInvoiceSaveCustomerLabel => 'ग्राहक सहेजें';

  @override
  String get createInvoiceSelectExistingCustomerButton => 'मौजूदा में से चुनें';

  @override
  String get createInvoiceRefreshCustomerTooltip =>
      'सहेजे गए ग्राहक से ताज़ा करें';

  @override
  String get createInvoiceClearCustomerTooltip => 'ग्राहक चयन साफ़ करें';

  @override
  String get fieldCustomerNameRequiredLabel => 'ग्राहक का नाम *';

  @override
  String get fieldBusinessNameLabel => 'व्यवसाय का नाम';

  @override
  String get fieldPhoneLabel => 'फ़ोन';

  @override
  String get fieldGstinVatLabel => 'जीएसटीआईएन / वैट';

  @override
  String get fieldEmailLabel => 'ईमेल';

  @override
  String get fieldAddressLabel => 'पता';

  @override
  String get tooltipEditInLargerView => 'बड़े दृश्य में संपादित करें';

  @override
  String get createInvoiceChooseCustomerTitle => 'ग्राहक चुनें';

  @override
  String get createInvoiceSearchCustomerLabel => 'ग्राहक खोजें';

  @override
  String get createInvoiceNoCustomersFoundMessage => 'कोई ग्राहक नहीं मिला';

  @override
  String createInvoiceDetailsHeading(String invoiceTypeLabel) {
    return '$invoiceTypeLabel विवरण';
  }

  @override
  String get createInvoiceTypeFieldLabel => 'इनवॉइस प्रकार';

  @override
  String get createInvoiceTypeLockedHelperText =>
      'बनने के बाद प्रकार बदला नहीं जा सकता';

  @override
  String get createInvoiceOrderDateLabel => 'ऑर्डर तिथि';

  @override
  String get createInvoiceOrderTimeLabel => 'ऑर्डर समय';

  @override
  String get createInvoiceDueDateLabel => 'देय तिथि';

  @override
  String get createInvoiceGstTitleLabel => 'जीएसटी शीर्षक';

  @override
  String get createInvoiceTaxTitleLabel => 'टैक्स शीर्षक';

  @override
  String get gstTitleTaxInvoiceLabel => 'कर चालान';

  @override
  String get gstTitleBillOfSupplyLabel => 'आपूर्ति बिल';

  @override
  String get gstTitleInvoiceCumBillLabel => 'इनवॉइस-सह-आपूर्ति बिल';

  @override
  String get gstTitleCashBillLabel => 'Cash Bill';

  @override
  String get gstTitleCreditNoteLabel => 'क्रेडिट नोट';

  @override
  String get gstTitleDebitNoteLabel => 'डेबिट नोट';

  @override
  String get gstTitleRevisedInvoiceLabel => 'संशोधित इनवॉइस';

  @override
  String get createInvoiceSearchProductLabel =>
      'उत्पाद या सेवा खोजें और जोड़ें (Ctrl+F)';

  @override
  String get createInvoiceCustomItemButton => 'कस्टम आइटम (Ctrl+M)';

  @override
  String get createInvoiceNoProductsFoundMessage => 'कोई उत्पाद नहीं मिला';

  @override
  String createInvoiceItemAlreadyInProductListMessage(String name) {
    return '\"$name\" पहले से उत्पाद सूची में मौजूद है';
  }

  @override
  String createInvoiceProductSavedMessage(String name) {
    return '$name उत्पाद सूची में सहेजा गया';
  }

  @override
  String get createInvoiceSaveToProductListTooltip => 'उत्पाद सूची में सहेजें';

  @override
  String get tooltipEditItem => 'आइटम संपादित करें';

  @override
  String get tooltipRemoveItem => 'आइटम हटाएं';

  @override
  String get createInvoiceNoItemsAddedMessage =>
      'अभी तक कोई आइटम नहीं जोड़ा गया';

  @override
  String get createInvoiceSearchHintMessage => 'नीचे खोजें या Ctrl+F दबाएं';

  @override
  String get createInvoiceDiscountFieldLabel => 'इनवॉइस छूट';

  @override
  String get discountTypeAmountShortLabel => 'राशि';

  @override
  String get createInvoiceNotesOptionalLabel => 'नोट्स (वैकल्पिक)';

  @override
  String get createInvoiceNotesHint => 'भुगतान शर्तें, धन्यवाद संदेश…';

  @override
  String get createInvoiceNotesTitle => 'नोट्स';

  @override
  String get createInvoicePrivateNotesLabel => 'निजी नोट्स (केवल आपको दिखेंगे)';

  @override
  String get createInvoicePrivateNotesHint =>
      'इनवॉइस या रसीद पर कभी प्रिंट नहीं होते';

  @override
  String get invoiceDetailsPrivateNotesTitle => 'निजी नोट्स';

  @override
  String get invoiceCsvColumnsDialogTitle => 'CSV कॉलम चुनें';

  @override
  String get invoiceCsvColumnsSelectAll => 'सभी चुनें';

  @override
  String get invoiceCsvColumnsPrivateHint =>
      'केवल आपको दिखते हैं — फ़ाइल साझा करते समय इसे न चुनें';

  @override
  String get attachmentsTitle => 'अटैचमेंट';

  @override
  String get backupPhotosNote =>
      'डेटाबेस बैकअप में इनवॉइस की फ़ोटो शामिल होती हैं। JSON एक्सपोर्ट में केवल डेटा होता है — फ़ोटो नहीं।';

  @override
  String get pdfSettingsAttachmentLayoutLabel => 'अटैच की गई फ़ोटो का लेआउट';

  @override
  String get pdfSettingsAttachmentLayoutGrid => 'ग्रिड';

  @override
  String get pdfSettingsAttachmentLayoutList => 'सूची';

  @override
  String get pdfSettingsAttachmentLayoutHelpText =>
      'ग्राहक फ़ोटो अटैचमेंट सेक्शन में कैसे प्रिंट हों। सूची में हर पंक्ति में एक फ़ोटो और उसका कैप्शन दिखता है।';

  @override
  String attachmentsTabCustomer(int count, int limit) {
    return 'ग्राहक ($count/$limit)';
  }

  @override
  String attachmentsTabPrivate(int count) {
    return 'निजी ($count)';
  }

  @override
  String get attachmentsCustomerSubtitle => 'इनवॉइस PDF पर दिखाई जाती हैं';

  @override
  String get attachmentsPrivateSubtitle =>
      'केवल आपको दिखती हैं — इनवॉइस पर कभी नहीं';

  @override
  String get attachmentsEmptyHint =>
      'अभी कोई फ़ोटो नहीं — जोड़ने के लिए + दबाएँ';

  @override
  String get attachmentsAddTitle => 'फ़ोटो जोड़ें';

  @override
  String get attachmentsAddAsLabel => 'इस रूप में जोड़ें';

  @override
  String get attachmentsAddAsCustomer => 'ग्राहक को दिखाएँ';

  @override
  String get attachmentsAddAsPrivate => 'निजी';

  @override
  String attachmentsCustomerFullHint(int limit) {
    return '$limit/$limit भर गया';
  }

  @override
  String get attachmentsTakePhoto => 'फ़ोटो लें';

  @override
  String get attachmentsChooseGallery => 'गैलरी से चुनें';

  @override
  String get attachmentsChooseFiles => 'फ़ाइलें चुनें';

  @override
  String get attachmentsCaptionHint => 'कैप्शन जोड़ें';

  @override
  String get attachmentsMoveToPrivate => 'निजी में ले जाएँ';

  @override
  String get attachmentsMoveToCustomer => 'ग्राहक में ले जाएँ';

  @override
  String get attachmentsMoveLeft => 'बाएँ ले जाएँ';

  @override
  String get attachmentsMoveRight => 'दाएँ ले जाएँ';

  @override
  String get attachmentsDeleteTitle => 'यह फ़ोटो हटाएँ?';

  @override
  String attachmentsLimitReachedMessage(int limit, int skipped) {
    return 'केवल $limit ग्राहक फ़ोटो की अनुमति है — $skipped नहीं जोड़ी गईं';
  }

  @override
  String get attachmentsDiscardTitle => 'अटैचमेंट के बदलाव छोड़ दें?';

  @override
  String get attachmentsDiscardBody =>
      'यहाँ जोड़ी, हटाई या बदली गई फ़ोटो खो जाएँगी।';

  @override
  String get attachmentsMissingFile => 'फ़ाइल नहीं मिली';

  @override
  String attachmentsSaveFailedMessage(String error) {
    return 'अटैचमेंट सहेजे नहीं जा सके: $error';
  }

  @override
  String attachmentsSummary(int publicCount, int privateCount) {
    return '$publicCount ग्राहक · $privateCount निजी';
  }

  @override
  String get attachmentsNone => 'कोई फ़ोटो नहीं';

  @override
  String get attachmentsManage => 'प्रबंधित करें';

  @override
  String get attachmentsDone => 'हो गया';

  @override
  String attachmentsMenuLabel(int count) {
    return 'अटैचमेंट ($count)';
  }

  @override
  String get createInvoiceHideNumberInPdfLabel => 'PDF में इनवॉइस नंबर छिपाएं';

  @override
  String get createInvoiceCustomNumberLabel => 'कस्टम नंबर (वैकल्पिक)';

  @override
  String get createInvoiceCustomNumberHint =>
      'जैसे QUO-2026-014 — इसके बजाय PDF में दिखाया जाएगा';

  @override
  String get createInvoiceEnableTaxLabel => 'टैक्स सक्षम करें';

  @override
  String get createInvoiceGlobalRateTooltip => 'वैश्विक दर';

  @override
  String get createInvoicePerItemRateTooltip => 'प्रति आइटम दर';

  @override
  String get createInvoiceDefaultTaxRateLabel => 'डिफ़ॉल्ट टैक्स दर';

  @override
  String get createInvoiceTaxRateFromProductMessage =>
      'प्रत्येक उत्पाद से टैक्स दर';

  @override
  String get createInvoiceInterStateLabel => 'Interstate supply (IGST)';

  @override
  String get createInvoicePaymentUpiAccountLabel => 'भुगतान यूपीआई खाता';

  @override
  String get commonNoneLabel => 'कोई नहीं';

  @override
  String get createInvoiceBankAccountLabel => 'बैंक खाता';

  @override
  String get fieldSubtotalLabel => 'उप-योग';

  @override
  String get createInvoiceDiscountColonLabel => 'छूट:';

  @override
  String get fieldTaxLabel => 'टैक्स';

  @override
  String get createInvoiceExtraCostFallbackLabel => 'अतिरिक्त लागत';

  @override
  String createInvoiceDiscountPercentLabel(String toStringAsFixed) {
    return 'इनवॉइस छूट ($toStringAsFixed%):';
  }

  @override
  String get createInvoiceInvoiceDiscountColonLabel => 'इनवॉइस छूट:';

  @override
  String get fieldTotalLabel => 'कुल';

  @override
  String get createInvoicePreviewLabel => 'पूर्वावलोकन';

  @override
  String get createInvoicePreviewTooltip => 'पूर्वावलोकन (शॉर्टकट: Ctrl+o)';

  @override
  String get createInvoiceDownloadLabel => 'डाउनलोड करें';

  @override
  String get createInvoicePrintTooltip => 'प्रिंट करें (शॉर्टकट: Ctrl+p)';

  @override
  String get fieldUnitOverrideLabel => 'इकाई (ओवरराइड)';

  @override
  String get commonCustomEllipsisLabel => 'कस्टम…';

  @override
  String get fieldCustomUnitLabel => 'कस्टम इकाई';

  @override
  String get invoiceMgmtMoveToTrashTitle => 'ट्रैश में ले जाएँ';

  @override
  String invoiceMgmtMoveToTrashBody(String number) {
    return 'चालान #$number को ट्रैश में ले जाएँ?';
  }

  @override
  String get invoiceMgmtMovedToTrashMessage => 'चालान ट्रैश में ले जाया गया।';

  @override
  String invoiceMgmtFailedToLoadMessage(String error) {
    return 'चालान लोड करने में विफल: $error';
  }

  @override
  String invoiceMgmtExportToCsvTitle(String type) {
    return '$type को CSV में निर्यात करें';
  }

  @override
  String get invoiceMgmtExportAllRecordsLabel => 'सभी रिकॉर्ड निर्यात करें';

  @override
  String get invoiceMgmtFilterByDateRangeLabel =>
      'या दिनांक सीमा के अनुसार फ़िल्टर करें:';

  @override
  String get invoiceMgmtFromDateLabel => 'प्रारंभ तिथि';

  @override
  String get invoiceMgmtToDateLabel => 'अंतिम तिथि';

  @override
  String get invoiceMgmtDateRangeInvalidMessage =>
      'अंतिम तिथि प्रारंभ तिथि के बाद होनी चाहिए।';

  @override
  String get actionExport => 'निर्यात करें';

  @override
  String invoiceMgmtExportedRecordsMessage(int count, String path) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count रिकॉर्ड यहाँ निर्यात किए गए: $path',
      one: '1 रिकॉर्ड यहाँ निर्यात किया गया: $path',
    );
    return '$_temp0';
  }

  @override
  String invoiceMgmtExportFailedMessage(String error) {
    return 'निर्यात विफल: $error';
  }

  @override
  String invoiceMgmtBulkMoveToTrashBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count चालानों को ट्रैश में ले जाएँ?',
      one: '1 चालान को ट्रैश में ले जाएँ?',
    );
    return '$_temp0';
  }

  @override
  String invoiceMgmtBulkMovedToTrashMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count चालान ट्रैश में ले जाए गए।',
      one: '1 चालान ट्रैश में ले जाया गया।',
    );
    return '$_temp0';
  }

  @override
  String invoiceMgmtBulkDeleteFailedMessage(String error) {
    return 'बल्क डिलीट विफल: $error';
  }

  @override
  String invoiceMgmtBulkExportedCsvMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count चालान CSV में निर्यात किए गए',
      one: '1 चालान CSV में निर्यात किया गया',
    );
    return '$_temp0';
  }

  @override
  String invoiceMgmtCsvExportFailedMessage(String error) {
    return 'CSV निर्यात विफल: $error';
  }

  @override
  String get invoiceMgmtDownloadPdfsTitle => 'PDF डाउनलोड करें';

  @override
  String invoiceMgmtSavePdfsPromptMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'आप $count PDF कैसे सहेजना चाहते हैं?',
      one: 'आप 1 PDF कैसे सहेजना चाहते हैं?',
    );
    return '$_temp0';
  }

  @override
  String get invoiceMgmtSaveToFolderLabel => 'फ़ोल्डर में सहेजें';

  @override
  String get invoiceMgmtSaveAsZipLabel => 'ZIP के रूप में सहेजें';

  @override
  String get invoiceMgmtChooseFolderDialogTitle =>
      'PDF सहेजने के लिए फ़ोल्डर चुनें';

  @override
  String get invoiceMgmtSaveZipDialogTitle => 'ZIP फ़ाइल सहेजें';

  @override
  String get invoiceMgmtCreatingZipLabel => 'ZIP बनाई जा रही है';

  @override
  String get invoiceMgmtGeneratingPdfsLabel => 'PDF तैयार की जा रही हैं';

  @override
  String invoiceMgmtProcessingPdfsMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count PDF संसाधित हो रहे हैं...',
      one: '1 PDF संसाधित हो रहा है...',
    );
    return '$_temp0';
  }

  @override
  String invoiceMgmtSavedToMessage(String path) {
    return 'यहाँ सहेजा गया: $path';
  }

  @override
  String invoiceMgmtPdfExportFailedMessage(String error) {
    return 'PDF निर्यात विफल: $error';
  }

  @override
  String get invoiceMgmtDownloadByFilterTitle =>
      'फ़िल्टर द्वारा PDF डाउनलोड करें';

  @override
  String get invoiceMgmtByDateLabel => 'दिनांक द्वारा';

  @override
  String get invoiceMgmtByInvoiceNumberLabel => 'चालान संख्या द्वारा';

  @override
  String get invoiceMgmtFromInvoiceNumberLabel => 'प्रारंभ चालान #';

  @override
  String get invoiceMgmtToInvoiceNumberLabel => 'अंतिम चालान #';

  @override
  String get invoiceMgmtCheckCountLabel => 'संख्या जाँचें';

  @override
  String invoiceMgmtInvoicesExceedLimitMessage(int count, int limit) {
    return '$count चालान — $limit की सीमा से अधिक';
  }

  @override
  String invoiceMgmtInvoicesMatchMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count चालान मेल खाते हैं',
      one: '1 चालान मेल खाता है',
    );
    return '$_temp0';
  }

  @override
  String invoiceMgmtMaxPdfsPerDownloadMessage(int limit) {
    return 'प्रति डाउनलोड अधिकतम $limit PDF। अपना फ़िल्टर सीमित करें।';
  }

  @override
  String get invoiceMgmtNoInvoicesForFilterMessage =>
      'चयनित फ़िल्टर के लिए कोई चालान नहीं मिला।';

  @override
  String invoiceMgmtFilterExceedsLimitMessage(int count, int limit) {
    return 'फ़िल्टर ने $count चालान लौटाए — अधिकतम $limit है।';
  }

  @override
  String get invoiceMgmtFilterInvoicesTitle => 'चालान फ़िल्टर करें';

  @override
  String get invoiceMgmtHideFullyPaidLabel =>
      'पूरी तरह भुगतान किए गए चालान छिपाएँ';

  @override
  String get invoiceMgmtHideDeclinedLabel => 'अस्वीकृत चालान छिपाएँ';

  @override
  String get invoiceMgmtPaymentStatusLabel => 'भुगतान स्थिति';

  @override
  String get invoiceMgmtDueDateLabel => 'देय तिथि';

  @override
  String get invoiceMgmtInvoiceDateRangeLabel => 'चालान तिथि सीमा';

  @override
  String get invoiceMgmtInvoiceNumberRangeLabel => 'चालान # सीमा';

  @override
  String get invoiceMgmtFromHashLabel => 'प्रारंभ #';

  @override
  String get invoiceMgmtToHashLabel => 'अंतिम #';

  @override
  String get actionReset => 'रीसेट करें';

  @override
  String get actionApply => 'लागू करें';

  @override
  String get invoiceMgmtSortByTitle => 'क्रमबद्ध करें';

  @override
  String get invoiceMgmtSearchHintMessage =>
      'चालान ID या ग्राहक के नाम से खोजें…';

  @override
  String get invoiceMgmtFilterLabel => 'फ़िल्टर';

  @override
  String get invoiceMgmtSortLabel => 'क्रमबद्ध करें';

  @override
  String invoiceMgmtTotalPageStatusLabel(int total, int page, int totalPages) {
    return 'कुल: $total   ·   पृष्ठ $page/$totalPages';
  }

  @override
  String invoiceMgmtSelectedCountLabel(int count) {
    return '$count चयनित';
  }

  @override
  String get invoiceMgmtDeselectLabel => 'चयन हटाएँ';

  @override
  String get invoiceMgmtSelectPageLabel => 'पृष्ठ चुनें';

  @override
  String get invoiceMgmtMarkPaidLabel => 'भुगतान के रूप में चिह्नित करें';

  @override
  String get invoiceMgmtCsvLabel => 'CSV';

  @override
  String get invoiceMgmtPdfsLabel => 'PDF';

  @override
  String get invoiceMgmtTrashLabel => 'ट्रैश';

  @override
  String get actionApplyPayment => 'भुगतान लागू करें';

  @override
  String get invoiceMgmtMoreActionsTooltip => 'अधिक कार्य';

  @override
  String get invoiceMgmtColSlNo => 'क्र.सं.';

  @override
  String get invoiceMgmtColInvoiceCustomer => 'चालान / ग्राहक';

  @override
  String get invoiceMgmtColTitle => 'शीर्षक';

  @override
  String get invoiceMgmtColDate => 'तिथि';

  @override
  String get invoiceMgmtColItems => 'आइटम';

  @override
  String get invoiceMgmtColStatus => 'स्थिति';

  @override
  String get invoiceMgmtColOutstanding => 'बकाया';

  @override
  String get invoiceMgmtColActions => 'कार्य';

  @override
  String get invoiceMgmtRowsPerPageLabel => 'प्रति पृष्ठ पंक्तियाँ:';

  @override
  String get actionPrevious => 'पिछला';

  @override
  String invoiceMgmtPageOfLabel(int page, int totalPages) {
    return 'पृष्ठ $page / $totalPages';
  }

  @override
  String invoiceMgmtNoResultsForQueryMessage(String query) {
    return '\"$query\" के लिए कोई परिणाम नहीं';
  }

  @override
  String invoiceMgmtNoFilteredTypeFoundMessage(String type) {
    return 'कोई $type नहीं मिला';
  }

  @override
  String invoiceMgmtCreateFirstTypeMessage(String type) {
    return 'यहाँ देखने के लिए अपना पहला $type बनाएँ';
  }

  @override
  String get invoiceMgmtTryAdjustingFiltersMessage =>
      'अपनी खोज या फ़िल्टर समायोजित करने का प्रयास करें';

  @override
  String get invoiceMgmtDownloadByRangeTooltip =>
      'दिनांक या चालान सीमा के अनुसार PDF डाउनलोड करें';

  @override
  String get invoiceMgmtExportAllCsvTooltip => 'सभी को CSV में निर्यात करें';

  @override
  String get invoiceMgmtDownloadByRangeMenuLabel =>
      'सीमा के अनुसार PDF डाउनलोड करें';

  @override
  String invoiceMgmtManagementTitle(String type) {
    return '$type प्रबंधन';
  }

  @override
  String invoiceMgmtNewDocumentButton(String type) {
    return 'नया $type';
  }

  @override
  String get invoiceMgmtConvertToInvoiceAction => 'इनवॉइस में बदलें';

  @override
  String get invoiceMgmtConvertAgainTitle => 'फिर से बदलें?';

  @override
  String invoiceMgmtConvertAgainBody(String number) {
    return 'कोटेशन $number पहले ही इनवॉइस में बदला जा चुका है। इससे एक और इनवॉइस बनाएं?';
  }

  @override
  String get invoiceMgmtMarkAsSent => 'भेजा गया चिह्नित करें';

  @override
  String get invoiceMgmtMarkAsAccepted => 'स्वीकृत चिह्नित करें';

  @override
  String get invoiceMgmtMarkAsDeclined => 'अस्वीकृत चिह्नित करें';

  @override
  String get quotationStatusDraft => 'ड्राफ़्ट';

  @override
  String get quotationStatusSent => 'भेजा गया';

  @override
  String get quotationStatusAccepted => 'स्वीकृत';

  @override
  String get quotationStatusDeclined => 'अस्वीकृत';

  @override
  String get quotationStatusConverted => 'परिवर्तित';

  @override
  String get invoiceMgmtDeclineInvoiceTitle => 'यह बिक्री रद्द / शून्य करें?';

  @override
  String invoiceMgmtDeclineInvoiceBody(String number) {
    return '#$number को अस्वीकृत चिह्नित किया जाएगा। यह सूची में रहेगा, पर रिपोर्ट या बैलेंस में नहीं गिना जाएगा। इसे पूर्ववत नहीं किया जा सकता।';
  }

  @override
  String invoiceMgmtDeclineHasPaymentsMessage(String number) {
    return 'चालान #$number पर भुगतान दर्ज हैं। अस्वीकृत करने से पहले उन्हें भुगतान लागू करें में हटाएँ।';
  }

  @override
  String get invoiceMgmtDeclinedSuccessMessage =>
      'बिक्री रद्द हुई, स्टॉक वापस कर दिया गया।';

  @override
  String get invoiceStatusDeclinedBadge => 'अस्वीकृत';

  @override
  String get createInvoiceConvertTitle => 'इनवॉइस में बदलें';

  @override
  String createInvoiceConvertedSuccessMessage(String invoiceNumber) {
    return 'इनवॉइस #$invoiceNumber में बदला गया';
  }

  @override
  String get createInvoiceTrashQuotationAction => 'कोटेशन हटाएं';

  @override
  String get createInvoiceQuotationTrashedMessage =>
      'कोटेशन ट्रैश में ले जाया गया';

  @override
  String get invoiceMgmtOverdueBadge => 'अतिदेय';

  @override
  String get invoiceMgmtTodayBadge => 'आज';

  @override
  String get invoiceMgmtTrashIsEmptyLabel => 'ट्रैश खाली है';

  @override
  String get actionRestore => 'पुनर्स्थापित करें';

  @override
  String get invoiceMgmtPermanentlyDeleteTitle => 'स्थायी रूप से हटाएँ';

  @override
  String invoiceMgmtPermanentlyDeleteBody(String number) {
    return 'चालान #$number को स्थायी रूप से हटाएँ? इसे पूर्ववत नहीं किया जा सकता।';
  }

  @override
  String get invoiceMgmtInvoiceRestoredMessage =>
      'चालान पुनर्स्थापित किया गया।';

  @override
  String get invoiceMgmtAnyDateLabel => 'कोई भी';

  @override
  String get invoiceMgmtStatusAllLabel => 'सभी';

  @override
  String get invoiceMgmtDueAllLabel => 'सभी देय';

  @override
  String get invoiceMgmtDueTodayLabel => 'आज देय';

  @override
  String get invoiceMgmtDueWeekLabel => 'इस सप्ताह देय';

  @override
  String get invoiceMgmtDueMonthLabel => 'इस महीने देय';

  @override
  String get invoiceMgmtSortRecentlyAdded => 'हाल ही में जोड़ा गया';

  @override
  String get invoiceMgmtSortOldestAdded => 'सबसे पहले जोड़ा गया';

  @override
  String get invoiceMgmtSortDateNewest => 'चालान तिथि (नवीनतम पहले)';

  @override
  String get invoiceMgmtSortDateOldest => 'चालान तिथि (सबसे पुराना पहले)';

  @override
  String get invoiceMgmtSortCustomerAZ => 'ग्राहक का नाम (A–Z)';

  @override
  String get invoiceMgmtSortCustomerZA => 'ग्राहक का नाम (Z–A)';

  @override
  String get invoiceMgmtMarkAsPaidTitle => 'भुगतान के रूप में चिह्नित करें';

  @override
  String invoiceMgmtMarkAsPaidBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count चालानों को पूर्ण भुगतान के रूप में चिह्नित करें?',
      one: '1 चालान को पूर्ण भुगतान के रूप में चिह्नित करें?',
    );
    return '$_temp0';
  }

  @override
  String invoiceMgmtAlreadyPaidNoteMessage(int count) {
    return '\n($count पहले से ही भुगतान किए गए — छोड़े जाएँगे)';
  }

  @override
  String get invoiceMgmtAllAlreadyPaidMessage =>
      'चयनित सभी चालान पहले से ही पूरी तरह भुगतान किए जा चुके हैं।';

  @override
  String invoiceMgmtMarkedAsPaidMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count चालान भुगतान के रूप में चिह्नित किए गए।',
      one: '1 चालान भुगतान के रूप में चिह्नित किया गया।',
    );
    return '$_temp0';
  }

  @override
  String invoiceMgmtMarkAsPaidFailedMessage(String error) {
    return 'भुगतान के रूप में चिह्नित करने में विफल: $error';
  }

  @override
  String get fieldNameLabel => 'नाम';

  @override
  String get customerMgmtEditCustomerTitle => 'ग्राहक संपादित करें';

  @override
  String get customerMgmtViewCustomerTitle => 'ग्राहक देखें';

  @override
  String fieldTaxVatNumberLabel(String taxWord) {
    return '$taxWord / वैट नंबर';
  }

  @override
  String get customerMgmtUpdatedMessage => 'ग्राहक सफलतापूर्वक अपडेट किया गया!';

  @override
  String fieldRequiredMessage(String field) {
    return 'कृपया $field दर्ज करें';
  }

  @override
  String get customerMgmtConfirmDeleteTitle => 'हटाने की पुष्टि करें';

  @override
  String customerMgmtDeleteConfirmBody(String name) {
    return 'क्या आप वाकई \"$name\" को हटाना चाहते हैं?';
  }

  @override
  String get customerMgmtDeletedMessage => 'ग्राहक सफलतापूर्वक हटाया गया!';

  @override
  String get customerMgmtSaveSampleCsvDialogTitle => 'नमूना CSV सहेजें';

  @override
  String get customerMgmtSampleSavedMessage =>
      'नमूना CSV सफलतापूर्वक सहेजा गया!';

  @override
  String customerMgmtErrorSavingSampleMessage(String error) {
    return 'नमूना सहेजने में त्रुटि: $error';
  }

  @override
  String get customerMgmtImportCsvDialogTitle => 'CSV से ग्राहक आयात करें';

  @override
  String get customerMgmtCsvFormatInstructionMessage =>
      'आपकी CSV फ़ाइल में निम्न कॉलम हेडर होने चाहिए (सटीक वर्तनी, किसी भी क्रम में):';

  @override
  String get customerMgmtCsvColColumnHeader => 'कॉलम';

  @override
  String get customerMgmtCsvColRequiredHeader => 'आवश्यक';

  @override
  String get customerMgmtCsvColDescriptionHeader => 'विवरण';

  @override
  String get commonYesLabel => 'हाँ';

  @override
  String get commonNoLabel => 'नहीं';

  @override
  String get customerMgmtCsvDescName => 'ग्राहक का पूरा नाम';

  @override
  String get customerMgmtCsvDescEmail => 'ईमेल पता';

  @override
  String get customerMgmtCsvDescPhone => 'फ़ोन नंबर';

  @override
  String get customerMgmtCsvDescAddress => 'पूरा पता';

  @override
  String get customerMgmtCsvDescBusinessName => 'कंपनी / व्यवसाय का नाम';

  @override
  String get customerMgmtCsvDescTaxNumber => 'टैक्स / वैट / GSTIN नंबर';

  @override
  String get customerMgmtCsvDescStateCode =>
      'GST state code, e.g. 33 or 33-Tamil Nadu (used when there is no GSTIN)';

  @override
  String customerMgmtCsvMaxRowsNote(int max) {
    return 'प्रति आयात अधिकतम $max पंक्तियाँ।';
  }

  @override
  String get customerMgmtCsvDuplicatesNote =>
      'डुप्लिकेट ईमेल या फ़ोन द्वारा पहचाने जाते हैं। आपसे प्रत्येक को अधिलेखित करने या छोड़ने के लिए कहा जाएगा।';

  @override
  String get customerMgmtCsvMissingNameNote =>
      'नाम रहित पंक्तियों को छोड़ दिया जाता है और अंत में रिपोर्ट किया जाता है।';

  @override
  String get customerMgmtCsvEncodingNote =>
      'UTF-8 एन्कोडिंग की सिफारिश की जाती है। Excel BOM स्वचालित रूप से संभाला जाता है।';

  @override
  String get customerMgmtDownloadSampleCsvButton => 'नमूना CSV डाउनलोड करें';

  @override
  String get customerMgmtChooseFileButton => 'फ़ाइल चुनें';

  @override
  String get customerMgmtSelectCsvDialogTitle => 'ग्राहक CSV चुनें';

  @override
  String get customerMgmtCsvEmptyMessage => 'CSV फ़ाइल खाली है।';

  @override
  String get customerMgmtCsvMissingNameColumnMessage =>
      'CSV में आवश्यक कॉलम गायब है: \"name\"';

  @override
  String customerMgmtUnknownColumnMessage(String col, String expected) {
    return 'अज्ञात कॉलम \"$col\"। अपेक्षित: $expected';
  }

  @override
  String customerMgmtCsvTooManyRowsMessage(int count, int max) {
    return 'CSV में $count पंक्तियाँ हैं। अधिकतम $max है। कृपया फ़ाइल को विभाजित करें।';
  }

  @override
  String get customerMgmtImportingTitle => 'ग्राहक आयात हो रहे हैं';

  @override
  String customerMgmtValidatingRowsMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'डुप्लिकेट जाँच रहे हैं और $count पंक्तियाँ सत्यापित कर रहे हैं...',
      one: 'डुप्लिकेट जाँच रहे हैं और 1 पंक्ति सत्यापित कर रहे हैं...',
    );
    return '$_temp0';
  }

  @override
  String customerMgmtRowMissingNameMessage(int n) {
    return 'पंक्ति $n: नाम गायब है — छोड़ी गई';
  }

  @override
  String customerMgmtRowDuplicateInFileMessage(int n, int first) {
    return 'Row $n: same as row $first in this file — skipped';
  }

  @override
  String customerMgmtCsvReadErrorMessage(String error) {
    return 'CSV पढ़ने में त्रुटि: $error';
  }

  @override
  String get customerMgmtImportPreviewTitle => 'आयात पूर्वावलोकन';

  @override
  String customerMgmtNewCountChip(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count नए',
      one: '1 नया',
    );
    return '$_temp0';
  }

  @override
  String customerMgmtDuplicatesCountChip(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count डुप्लिकेट',
      one: '1 डुप्लिकेट',
    );
    return '$_temp0';
  }

  @override
  String customerMgmtErrorsCountChip(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count त्रुटियाँ',
      one: '1 त्रुटि',
    );
    return '$_temp0';
  }

  @override
  String get customerMgmtDuplicatesMatchedLabel =>
      'डुप्लिकेट (ईमेल या फ़ोन से मिलान):';

  @override
  String get customerMgmtOverwriteAllButton => 'सभी अधिलेखित करें';

  @override
  String get customerMgmtSkipAllButton => 'सभी छोड़ें';

  @override
  String get customerMgmtOverwriteLabel => 'अधिलेखित करें';

  @override
  String get customerMgmtSkippedRowsLabel => 'छोड़ी गई पंक्तियाँ (त्रुटियाँ):';

  @override
  String customerMgmtErrorBulletLabel(String error) {
    return '• $error';
  }

  @override
  String customerMgmtWillImportMessage(int total) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '$total ग्राहक आयात किए जाएँगे।',
      one: '1 ग्राहक आयात किया जाएगा।',
    );
    return '$_temp0';
  }

  @override
  String customerMgmtImportCountButton(int total) {
    return '$total आयात करें';
  }

  @override
  String get customerMgmtDeleteAllTitle => 'सभी ग्राहक हटाएं';

  @override
  String get customerMgmtNoCustomersToDeleteMessage =>
      'हटाने के लिए कोई ग्राहक नहीं है।';

  @override
  String customerMgmtDeleteAllBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'यह सभी $count ग्राहकों को स्थायी रूप से हटा देगा। मौजूदा चालान प्रभावित नहीं होंगे। यह पूर्ववत नहीं किया जा सकता।',
      one:
          'यह सभी 1 ग्राहक को स्थायी रूप से हटा देगा। मौजूदा चालान प्रभावित नहीं होंगे। यह पूर्ववत नहीं किया जा सकता।',
    );
    return '$_temp0';
  }

  @override
  String get customerMgmtDeleteAllButton => 'सभी हटाएं';

  @override
  String get customerMgmtAllDeletedMessage => 'सभी ग्राहक हटा दिए गए।';

  @override
  String customerMgmtDeleteAllErrorMessage(String error) {
    return 'ग्राहकों को हटाने में त्रुटि: $error';
  }

  @override
  String get customerMgmtSaveCsvDialogTitle => 'ग्राहक CSV सहेजें';

  @override
  String get customerMgmtCsvExportedMessage =>
      'CSV सफलतापूर्वक निर्यात किया गया!';

  @override
  String customerMgmtCsvExportErrorMessage(String error) {
    return 'CSV निर्यात करने में त्रुटि: $error';
  }

  @override
  String get customerMgmtSavePdfDialogTitle => 'ग्राहक PDF सहेजें';

  @override
  String get customerMgmtPdfExportedMessage =>
      'PDF सफलतापूर्वक निर्यात किया गया!';

  @override
  String customerMgmtPdfExportErrorMessage(String error) {
    return 'PDF निर्यात करने में त्रुटि: $error';
  }

  @override
  String get customerMgmtTotalCustomersLabel => 'कुल ग्राहक';

  @override
  String get customerMgmtAllCustomersSubtitle => 'सभी ग्राहक';

  @override
  String get customerMgmtBusinessesLabel => 'व्यवसाय';

  @override
  String get customerMgmtRegisteredBusinessesSubtitle => 'पंजीकृत व्यवसाय';

  @override
  String get customerMgmtIndividualsLabel => 'व्यक्तिगत';

  @override
  String get customerMgmtIndividualCustomersSubtitle => 'व्यक्तिगत ग्राहक';

  @override
  String customerMgmtTaxRegisteredLabel(String taxWord) {
    return '$taxWord पंजीकृत';
  }

  @override
  String customerMgmtWithTaxNumberSubtitle(String taxWord) {
    return '$taxWord नंबर के साथ';
  }

  @override
  String customerMgmtWithoutTaxLabel(String taxWord) {
    return '$taxWord रहित';
  }

  @override
  String get customerMgmtTitle => 'ग्राहक प्रबंधन';

  @override
  String get customerMgmtSubtitle =>
      'अपने ग्राहकों और संपर्क विवरण प्रबंधित करें';

  @override
  String get actionImport => 'आयात करें';

  @override
  String get customerMgmtExportPdfMenuLabel => 'PDF निर्यात करें';

  @override
  String get customerMgmtNewCustomerButton => 'नया ग्राहक';

  @override
  String get customerMgmtSortNameAZ => 'नाम A-Z';

  @override
  String get customerMgmtSortNameZA => 'नाम Z-A';

  @override
  String get customerMgmtSortIdOldest => 'ID (सबसे पुराना पहले)';

  @override
  String get customerMgmtSortIdNewest => 'ID (सबसे नया पहले)';

  @override
  String get customerMgmtSortOutstandingHighLow => 'बकाया (अधिक से कम)';

  @override
  String get customerMgmtSortOutstandingLowHigh => 'बकाया (कम से अधिक)';

  @override
  String get customerMgmtWithOutstandingLabel => 'बकाया वाले';

  @override
  String customerMgmtSearchHint(String taxWord) {
    return 'नाम, व्यवसाय, फ़ोन, $taxWord, ईमेल से ग्राहक खोजें…';
  }

  @override
  String customerMgmtAllTaxStatusesLabel(String taxWord) {
    return 'सभी $taxWord स्थितियाँ';
  }

  @override
  String customerMgmtTaxRegisteredLowerLabel(String taxWord) {
    return '$taxWord पंजीकृत';
  }

  @override
  String customerMgmtSortWithLabel(String label) {
    return 'क्रमबद्ध करें: $label';
  }

  @override
  String get customerMgmtColumnsLabel => 'कॉलम';

  @override
  String customerMgmtTaxVatNoColumnLabel(String taxWord) {
    return '$taxWord / वैट नंबर';
  }

  @override
  String get customerMgmtHideStatCardsTooltip => 'आँकड़े कार्ड छिपाएं';

  @override
  String get customerMgmtShowStatCardsTooltip => 'आँकड़े कार्ड दिखाएं';

  @override
  String customerMgmtTabChipLabel(String label, int count) {
    return '$label ($count)';
  }

  @override
  String get customerMgmtColSlNo => 'क्र. सं.';

  @override
  String get customerMgmtColNameBusiness => 'नाम / व्यवसाय';

  @override
  String get customerMgmtColPhone => 'फ़ोन';

  @override
  String get customerMgmtColEmail => 'ईमेल';

  @override
  String customerMgmtColTaxVatNo(String taxWord) {
    return '$taxWord / वैट नंबर';
  }

  @override
  String get customerMgmtColAddress => 'पता';

  @override
  String get customerMgmtColActions => 'कार्रवाइयां';

  @override
  String get customerMgmtViewStatementTooltip =>
      'स्टेटमेंट देखें (रिपोर्ट में)';

  @override
  String customerMgmtShowingRangeLabel(int from, int to, int total) {
    return '$total में से $from से $to दिखा रहे हैं';
  }

  @override
  String get customerMgmtRowsPerPageLabel => 'प्रति पृष्ठ पंक्तियाँ';

  @override
  String customerMgmtOfTotalPagesLabel(int totalPages) {
    return '$totalPages में से';
  }

  @override
  String get customerMgmtAddAnotherLabel => 'सहेजने के बाद एक और जोड़ें';

  @override
  String get customerMgmtSaveCustomerButton => 'ग्राहक सहेजें';

  @override
  String get customerMgmtAddFirstCustomerSubtitle =>
      'शुरू करने के लिए अपना पहला ग्राहक जोड़ें';

  @override
  String get customerMgmtTryAdjustingSearchSubtitle =>
      'अपनी खोज समायोजित करने का प्रयास करें';

  @override
  String customerMgmtLoadErrorMessage(String error) {
    return 'ग्राहकों को लोड करने में त्रुटि: $error';
  }

  @override
  String get customerMgmtAddedMessage => 'ग्राहक सफलतापूर्वक जोड़ा गया!';

  @override
  String customerMgmtSaveErrorMessage(String error) {
    return 'ग्राहक सहेजने में त्रुटि: $error';
  }

  @override
  String customerMgmtImportedMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ग्राहक सफलतापूर्वक आयात किए गए!',
      one: '1 ग्राहक सफलतापूर्वक आयात किया गया!',
    );
    return '$_temp0';
  }

  @override
  String customerMgmtImportErrorMessage(String error) {
    return 'आयात त्रुटि: $error';
  }

  @override
  String get taxWordGst => 'GST';

  @override
  String get taxWordTax => 'टैक्स';

  @override
  String get commonMoreLabel => 'अधिक';

  @override
  String get productMgmtSellingAtLossTitle => 'घाटे पर बिक्री';

  @override
  String productMgmtSellingAtLossMessage(String purchase, String sale) {
    return 'खरीद मूल्य ($purchase) बिक्री मूल्य ($sale) से अधिक है। फिर भी सहेजें?';
  }

  @override
  String get actionSaveAnyway => 'फिर भी सहेजें';

  @override
  String get productMgmtAdvancedInformationLabel => 'उन्नत जानकारी';

  @override
  String get productMgmtStorageLocationLabel => 'भंडारण स्थान';

  @override
  String get productMgmtContainerNumberLabel => 'कंटेनर नंबर';

  @override
  String get productMgmtBatchNumberLabel => 'बैच नंबर';

  @override
  String get productMgmtExpiryDateLabel => 'समाप्ति तिथि';

  @override
  String get productMgmtManufactureDateLabel => 'निर्माण तिथि';

  @override
  String get productMgmtManufactureNameLabel => 'Manufacturer Name';

  @override
  String get productMgmtSupplierNameLabel => 'आपूर्तिकर्ता का नाम';

  @override
  String get productMgmtSkuCodeLabel => 'SKU कोड';

  @override
  String get productMgmtNotesLabel => 'नोट्स';

  @override
  String get productMgmtMrpLabel => 'एमआरपी';

  @override
  String get fieldEnterValidPriceMessage => 'मान्य मूल्य दर्ज करें';

  @override
  String get fieldEnterValidStockMessage => 'मान्य स्टॉक दर्ज करें';

  @override
  String get fieldTaxRangeMessage => 'टैक्स 0-100 के बीच होना चाहिए';

  @override
  String get productMgmtImportProductsCsvTitle => 'CSV से उत्पाद आयात करें';

  @override
  String get productMgmtCsvDescName => 'उत्पाद का नाम';

  @override
  String get productMgmtCsvDescPrice => 'इकाई मूल्य (संख्यात्मक)';

  @override
  String get productMgmtCsvDescHsnCode => 'HSN / SAC कोड';

  @override
  String get productMgmtCsvDescDescription => 'संक्षिप्त विवरण';

  @override
  String get productMgmtCsvDescTaxRate => 'टैक्स % (0–100), डिफ़ॉल्ट 0';

  @override
  String get productMgmtCsvDescStock => 'स्टॉक मात्रा, डिफ़ॉल्ट 0';

  @override
  String get productMgmtCsvDescType =>
      '\"product\" या \"service\", डिफ़ॉल्ट product';

  @override
  String get productMgmtCsvDescDefaultDiscount =>
      'फ्लैट छूट राशि (मुद्रा), डिफ़ॉल्ट 0';

  @override
  String get productMgmtCsvDescPurchasePrice =>
      'लागत मूल्य (संख्यात्मक), डिफ़ॉल्ट 0';

  @override
  String get productMgmtCsvDescAliasName =>
      'PDF के लिए स्थानीय-भाषा प्रदर्शन नाम';

  @override
  String get productMgmtCsvDescUnit =>
      'मापन इकाई (जैसे kg, bag, pcs), डिफ़ॉल्ट pcs';

  @override
  String get productMgmtCsvDescUnlimitedStock =>
      'असीमित स्टॉक के लिए 1/true, डिफ़ॉल्ट 0';

  @override
  String get productMgmtCsvDescPriceIncludesTax =>
      'यदि मूल्य में टैक्स शामिल है तो 1/true, डिफ़ॉल्ट 0';

  @override
  String get productMgmtCsvDescLowStockLimit =>
      'इस उत्पाद की कम स्टॉक सीमा, खाली = डिफ़ॉल्ट 10';

  @override
  String get productMgmtCsvDescUqc =>
      'GST unit code (UQC), e.g. PCS, KGS; NA for services';

  @override
  String get productMgmtCsvDescGstCategory =>
      '0% tax only: blank = nil-rated, exempt, or non_gst';

  @override
  String get productMgmtCsvDescStorageLocation => 'गोदाम/शेल्फ स्थान';

  @override
  String get productMgmtCsvDescContainerNumber => 'कंटेनर/बॉक्स नंबर';

  @override
  String get productMgmtCsvDescBatchNumber => 'बैच/लॉट नंबर';

  @override
  String get productMgmtCsvDescExpiryDate => 'समाप्ति तिथि';

  @override
  String get productMgmtCsvDescManufactureDate => 'निर्माण तिथि';

  @override
  String get productMgmtCsvDescManufactureName => 'Manufacturer name';

  @override
  String get productMgmtCsvDescSupplierName => 'आपूर्तिकर्ता का नाम';

  @override
  String get productMgmtCsvDescSkuCode => 'SKU कोड';

  @override
  String get productMgmtCsvDescNotes => 'स्वतंत्र-पाठ टिप्पणियां';

  @override
  String get productMgmtCsvDescMrp =>
      'अधिकतम खुदरा मूल्य (संख्या), खाली = कोई नहीं';

  @override
  String get productMgmtCsvDuplicateNote =>
      'डुप्लिकेट उत्पाद नाम (केस-असंवेदनशील) से पहचाने जाते हैं। आपसे प्रत्येक को अधिलेखित करने या छोड़ने के लिए पूछा जाएगा।';

  @override
  String get productMgmtCsvMissingRequiredNote =>
      'नाम या मूल्य के बिना पंक्तियों को छोड़ दिया जाता है और रिपोर्ट किया जाता है।';

  @override
  String get productMgmtSelectCsvDialogTitle => 'उत्पाद CSV चुनें';

  @override
  String get productMgmtCsvMissingPriceColumnMessage =>
      'CSV में आवश्यक कॉलम गायब है: \"price\"';

  @override
  String productMgmtRowInvalidPriceMessage(int n, String price) {
    return 'पंक्ति $n: अमान्य मूल्य \"$price\" — छोड़ा गया';
  }

  @override
  String productMgmtRowValueTooLargeMessage(
      int n, String column, String value) {
    return 'पंक्ति $n: $column \"$value\" बहुत बड़ा है (अधिकतम 10 अंक) — छोड़ा गया';
  }

  @override
  String get productMgmtImportingTitle => 'उत्पाद आयात हो रहे हैं';

  @override
  String get productMgmtDuplicatesMatchedByNameLabel =>
      'डुप्लिकेट (नाम से मिलान):';

  @override
  String productMgmtWillImportMessage(int total) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '$total उत्पाद आयात किए जाएंगे।',
      one: '1 उत्पाद आयात किया जाएगा।',
    );
    return '$_temp0';
  }

  @override
  String get productMgmtNoProductsToDeleteMessage =>
      'हटाने के लिए कोई उत्पाद नहीं।';

  @override
  String get productMgmtDeleteAllTitle => 'सभी उत्पाद हटाएं';

  @override
  String productMgmtDeleteAllBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'यह सभी $count उत्पादों को स्थायी रूप से हटा देगा। मौजूदा इनवॉइस प्रभावित नहीं होंगे। इसे पूर्ववत नहीं किया जा सकता।',
      one:
          'यह सभी 1 उत्पाद को स्थायी रूप से हटा देगा। मौजूदा इनवॉइस प्रभावित नहीं होंगे। इसे पूर्ववत नहीं किया जा सकता।',
    );
    return '$_temp0';
  }

  @override
  String get productMgmtAllDeletedMessage => 'सभी उत्पाद हटा दिए गए।';

  @override
  String productMgmtDeleteAllErrorMessage(String error) {
    return 'उत्पाद हटाने में त्रुटि: $error';
  }

  @override
  String get productMgmtSaveProductsCsvDialogTitle => 'उत्पाद CSV सहेजें';

  @override
  String get productMgmtExportToPdfTitle => 'PDF में निर्यात करें';

  @override
  String productMgmtExportPdfChoiceMessage(int pageSize, int allCount) {
    return 'वर्तमान पृष्ठ ($pageSize उत्पाद) या सभी $allCount उत्पाद निर्यात करें?';
  }

  @override
  String get productMgmtCurrentPageLabel => 'वर्तमान पृष्ठ';

  @override
  String get productMgmtAllProductsLabel => 'सभी उत्पाद';

  @override
  String get productMgmtSaveProductsPdfDialogTitle => 'उत्पाद PDF सहेजें';

  @override
  String get productMgmtTitle => 'उत्पाद प्रबंधन';

  @override
  String get productMgmtSubtitle => 'अपने उत्पाद और सेवाएं प्रबंधित करें';

  @override
  String get productMgmtNewProductButton => 'नया उत्पाद';

  @override
  String get productMgmtSearchHint =>
      'नाम, उपनाम, HSN/SAC, SKU से उत्पाद खोजें…';

  @override
  String get productMgmtFilterByStockStatusTooltip =>
      'स्टॉक स्थिति के अनुसार फ़िल्टर करें';

  @override
  String get productMgmtAllStockLevelsLabel => 'सभी स्टॉक स्तर';

  @override
  String get productMgmtLowStockLabel => 'कम स्टॉक';

  @override
  String get productMgmtLowStockTabLabel => 'कम स्टॉक';

  @override
  String get productMgmtOutOfStockLabel => 'स्टॉक समाप्त';

  @override
  String get productMgmtOutOfStockTabLabel => 'स्टॉक समाप्त';

  @override
  String get productMgmtExpiredLabel => 'समाप्त';

  @override
  String get productMgmtSortPriceLowHigh => 'मूल्य कम-अधिक';

  @override
  String get productMgmtSortPriceHighLow => 'मूल्य अधिक-कम';

  @override
  String get productMgmtSortStockLowHigh => 'स्टॉक कम-अधिक';

  @override
  String get productMgmtSortStockHighLow => 'स्टॉक अधिक-कम';

  @override
  String get productMgmtServicesTabLabel => 'सेवाएं';

  @override
  String get productMgmtColSlNo => 'क्र.सं.';

  @override
  String get productMgmtColNameAlias => 'नाम / उपनाम';

  @override
  String get productMgmtColHsnSac => 'HSN / SAC';

  @override
  String get productMgmtColPrice => 'मूल्य';

  @override
  String get productMgmtColPurchase => 'खरीद';

  @override
  String get productMgmtColStock => 'स्टॉक';

  @override
  String get productMgmtColTaxPercent => 'टैक्स %';

  @override
  String get productMgmtColExpiryDate => 'समाप्ति तिथि';

  @override
  String get productMgmtCustomizeColumnsLabel => 'Customize Product Columns';

  @override
  String get productMgmtShowColumnsLabel => 'Show Columns';

  @override
  String productMgmtShowColumnsMaxHint(int max) {
    return 'Show up to $max columns';
  }

  @override
  String productMgmtShowingRangeLabel(int from, int to, int total) {
    return '$total उत्पादों में से $from से $to दिखाया जा रहा है';
  }

  @override
  String get productMgmtAddFirstProductSubtitle =>
      'शुरू करने के लिए अपना पहला उत्पाद जोड़ें';

  @override
  String get productMgmtColumnsBannerTitle =>
      'नया: उत्पाद फ़ील्ड अनुकूलित करें';

  @override
  String get productMgmtColumnsBannerSubtitle =>
      'सरल कैटलॉग के लिए कौन से फ़ील्ड दिखाने हैं चुनें। सेटिंग्स > उत्पाद विवरण अनुकूलित करें।';

  @override
  String get productMgmtConfigureAction => 'कॉन्फ़िगर करें';

  @override
  String get customerMgmtDetailsBannerTitle => 'New: Customize customer fields';

  @override
  String get customerMgmtDetailsBannerSubtitle =>
      'Add shipping address, date of birth, age, gender or your own fields. Settings > Customer Details.';

  @override
  String productMgmtAddNewItemTitle(String type) {
    return 'नया $type जोड़ें';
  }

  @override
  String get productMgmtEnterProductDetailsSubtitle => 'उत्पाद विवरण दर्ज करें';

  @override
  String get productMgmtSaveProductButton => 'उत्पाद सहेजें';

  @override
  String get productMgmtAliasNameLabel => 'उपनाम (इनवॉइस PDF के लिए)';

  @override
  String get productMgmtAliasHelperText =>
      'वैकल्पिक स्थानीय-भाषा प्रदर्शन नाम जो केवल PDF इनवॉइस पर उपयोग होता है।';

  @override
  String get productMgmtDescriptionLabel => 'विवरण';

  @override
  String get productMgmtHsnSacLabel => 'HSN/SAC';

  @override
  String get productMgmtSalePriceLabel => 'बिक्री मूल्य';

  @override
  String get productMgmtPurchasePriceLabel => 'खरीद मूल्य';

  @override
  String get productMgmtDefaultDiscountLabel => 'डिफ़ॉल्ट छूट';

  @override
  String get productMgmtTaxPercentLabel => 'टैक्स (%)';

  @override
  String get productMgmtPerItemTaxModeOnlyLabel => 'केवल प्रति-आइटम टैक्स मोड';

  @override
  String get productMgmtSectionGeneral => 'सामान्य';

  @override
  String get productMgmtSectionPricing => 'मूल्य निर्धारण';

  @override
  String get productMgmtSectionInventory => 'इन्वेंट्री';

  @override
  String get productMgmtUnlimitedStockLabel => 'असीमित स्टॉक';

  @override
  String get productMgmtTrackInfiniteStockSubtitle =>
      'इस उत्पाद के लिए असीमित स्टॉक ट्रैक करें';

  @override
  String get productMgmtLowStockLimitLabel => 'कम स्टॉक सीमा';

  @override
  String get productMgmtLowStockLimitHelper =>
      'स्टॉक इस संख्या के बराबर या कम होने पर कम स्टॉक में दिखता है। डिफ़ॉल्ट (10) के लिए खाली छोड़ें।';

  @override
  String get productMgmtTipEnableCustomFieldsMessage =>
      'सुझाव: अधिक विवरण जोड़ने के लिए कॉलम से कस्टम फ़ील्ड सक्षम करें।';

  @override
  String get productMgmtEditProductTitle => 'उत्पाद संपादित करें';

  @override
  String get productMgmtViewProductTitle => 'उत्पाद देखें';

  @override
  String get productMgmtUpdateProductDetailsSubtitle =>
      'उत्पाद विवरण अपडेट करें';

  @override
  String get productMgmtProductDetailsSubtitle => 'उत्पाद विवरण';

  @override
  String get productMgmtUpdatedMessage => 'उत्पाद/सेवा सफलतापूर्वक अपडेट हुई!';

  @override
  String get productMgmtDeleteProductButton => 'उत्पाद हटाएं';

  @override
  String get productMgmtSaveChangesButton => 'परिवर्तन सहेजें';

  @override
  String get fieldUnitLabel => 'इकाई';

  @override
  String get productMgmtAddedMessage => 'उत्पाद सफलतापूर्वक जोड़ा गया!';

  @override
  String productMgmtAddErrorMessage(String error) {
    return 'उत्पाद जोड़ने में त्रुटि: $error';
  }

  @override
  String productMgmtLoadErrorMessage(String error) {
    return 'उत्पाद लोड करने में त्रुटि: $error';
  }

  @override
  String get productMgmtDeletedMessage => 'उत्पाद सफलतापूर्वक हटाया गया!';

  @override
  String productMgmtImportedMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count उत्पाद सफलतापूर्वक आयात किए गए!',
      one: '1 उत्पाद सफलतापूर्वक आयात किया गया!',
    );
    return '$_temp0';
  }

  @override
  String get productMgmtTotalItemsSubtitle => 'कुल आइटम';

  @override
  String get productMgmtTangibleProductsSubtitle => 'मूर्त उत्पाद';

  @override
  String get productMgmtNonTangibleServicesSubtitle => 'अमूर्त सेवाएं';

  @override
  String get productMgmtNeedAttentionSubtitle => 'ध्यान देने की आवश्यकता है';

  @override
  String get productMgmtProductNameLabel => 'उत्पाद का नाम';

  @override
  String get productMgmtPriceLabel => 'मूल्य';

  @override
  String get actionClear => 'साफ़ करें';

  @override
  String get reportsAboutConversionRateTitle => 'रूपांतरण दर के बारे में';

  @override
  String reportsAgedReceivablesTitle(int count) {
    return 'पुराने प्राप्य ($count)';
  }

  @override
  String get reportsAllCurrenciesLabel => 'सभी मुद्राएं';

  @override
  String get reportsArAgingSummaryTitle => 'प्राप्य आयु सारांश';

  @override
  String get reportsAvgInvoiceValueLabel => 'औसत इनवॉइस मूल्य';

  @override
  String get reportsBalanceColumnLabel => 'बैलेंस';

  @override
  String get reportsBilledLabel => 'बिल किया गया';

  @override
  String get reportsBucket0to30Label => '0–30 दिन';

  @override
  String get reportsBucket31to60Label => '31–60 दिन';

  @override
  String get reportsBucket61to90Label => '61–90 दिन';

  @override
  String get reportsBucket90PlusLabel => '90+ दिन';

  @override
  String get reportsBucketLabel => 'समूह';

  @override
  String get reportsClosingLabel => 'समापन शेष';

  @override
  String get reportsCogsColumnLabel => 'बिक्री लागत';

  @override
  String get reportsConversionRateExplanationBody =>
      'रूपांतरण दर = बनाए गए इनवॉइस ÷ जारी किए गए कोटेशन × 100।\n100% से अधिक दर का मतलब है कि चयनित अवधि में कोटेशन से अधिक इनवॉइस बनाए गए (जब बिना पूर्व कोटेशन के सीधे इनवॉइस बनाए जाते हैं तो यह सामान्य है)।\n\nनोट: यह अवधि-स्तर का अनुपात है, व्यक्तिगत कोटेशन-से-इनवॉइस ट्रैकिंग नहीं।';

  @override
  String get reportsConversionRateLabel => 'रूपांतरण दर';

  @override
  String get reportsCreditColumnLabel => 'क्रेडिट';

  @override
  String get reportsCurrencySectionLabel => 'मुद्रा';

  @override
  String get reportsCurrentBucketLabel => 'वर्तमान';

  @override
  String reportsCurrentSelectedCurrencyLabel(String currency) {
    return 'वर्तमान चयनित मुद्रा ($currency)';
  }

  @override
  String get reportsCustomRangeLabel => 'कस्टम रेंज';

  @override
  String get reportsDailySalesProfitTitle => 'दैनिक बिक्री और लाभ';

  @override
  String reportsDaysCountLabel(int d) {
    return '$d दिन';
  }

  @override
  String get reportsDaysOverdueLabel => 'अतिदेय दिन';

  @override
  String get reportsDebitColumnLabel => 'डेबिट';

  @override
  String get reportsDiscountGivenColumnLabel => 'दी गई छूट';

  @override
  String get reportsExportCsvLabel => 'CSV निर्यात करें';

  @override
  String reportsFilteredToDateLabel(String date) {
    return '$date तक फ़िल्टर किया गया';
  }

  @override
  String reportsInvoiceCountInPeriodLabel(int count, String scope) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'अवधि में $countString इनवॉइस · $scope',
      one: 'अवधि में 1 इनवॉइस · $scope',
    );
    return '$_temp0';
  }

  @override
  String get reportsInvoiceIdLabel => 'इनवॉइस नंबर';

  @override
  String get reportsInvoicedLabel => 'इनवॉइस किया गया';

  @override
  String get reportsInvoicesColumnLabel => 'इनवॉइस';

  @override
  String get reportsInvoicesInPeriodLabel => 'अवधि में इनवॉइस';

  @override
  String reportsLabelWithCountLabel(String label, int count) {
    return '$label ($count)';
  }

  @override
  String get reportsMarginColumnLabel => 'मार्जिन';

  @override
  String get reportsMaxRangeOneYearMessage =>
      'अधिकतम सीमा 1 वर्ष है। अंतिम तिथि सीमित कर दी गई।';

  @override
  String get reportsMaxRangeThirtyOneDaysMessage =>
      'अधिकतम सीमा 31 दिन है। अंतिम तिथि सीमित कर दी गई।';

  @override
  String reportsMissingCostBannerMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'इस अवधि में बेची गई $count वस्तुओं का खरीद मूल्य सेट नहीं है — जब तक उत्पाद में खरीद मूल्य नहीं जोड़ा जाता तब तक उन वस्तुओं के लिए लाभ/मार्जिन कम दिखाया जाएगा।',
      one:
          'इस अवधि में बेची गई 1 वस्तु का खरीद मूल्य सेट नहीं है — जब तक उत्पाद में खरीद मूल्य नहीं जोड़ा जाता तब तक उस वस्तु के लिए लाभ/मार्जिन कम दिखाया जाएगा।',
    );
    return '$_temp0';
  }

  @override
  String get reportsMonthYearLabel => 'महीना और वर्ष';

  @override
  String get reportsMonthlyRevenueTrendTitle => 'मासिक राजस्व रुझान';

  @override
  String get reportsMonthlyBreakdownTitle => 'मासिक विवरण';

  @override
  String get reportsMonthColumnLabel => 'महीना';

  @override
  String get reportsTotalRowLabel => 'कुल';

  @override
  String get reportsNavDailyReportLabel => 'दैनिक रिपोर्ट';

  @override
  String get reportsNavWrittenOffLabel => 'बट्टे खाते';

  @override
  String get reportsWrittenOffHint =>
      'डूबत ऋण / वसूल न होने वाली बकाया राशि, बट्टे खाते की तारीख के अनुसार। प्राप्त राशि में नहीं गिना जाता।';

  @override
  String get reportsWrittenOffEmptyMessage => 'इस अवधि में कोई बट्टा खाता नहीं';

  @override
  String get reportsWrittenOffDateLabel => 'बट्टे खाते की तारीख';

  @override
  String get reportsNavCollectionsLabel => 'कलेक्शन';

  @override
  String get reportsCollectionsTitle => 'दिन के अनुसार प्राप्त राशि';

  @override
  String get reportsCollectionsHint =>
      'भुगतान उसी दिन गिने जाते हैं जिस दिन मिलते हैं, पुराने बिलों के लिए भी। किसी दिन के भुगतान देखने के लिए उस पर टैप करें।';

  @override
  String get reportsCollectionsReceivedLabel => 'प्राप्त';

  @override
  String get reportsCollectionsRefundsLabel => 'रिफ़ंड';

  @override
  String get reportsCollectionsNetLabel => 'शुद्ध प्राप्त';

  @override
  String get reportsCollectionsEmptyMessage =>
      'इस अवधि में कोई भुगतान प्राप्त नहीं हुआ';

  @override
  String reportsCollectionsBillDateLabel(String date) {
    return 'बिल $date';
  }

  @override
  String get reportsNavInventoryLabel => 'Inventory';

  @override
  String get reportsNavInvoiceStatusLabel => 'इनवॉइस स्थिति';

  @override
  String get reportsNavReceivablesLabel => 'प्राप्य';

  @override
  String get reportsNavRevenueLabel => 'राजस्व';

  @override
  String get reportsNavTaxLabel => 'टैक्स';

  @override
  String get reportsInventoryBlockedValueLabel => 'Inventory Value Blocked';

  @override
  String get reportsInventoryPotentialSaleValueLabel => 'Potential Sale Value';

  @override
  String get reportsInventoryLockedProfitLabel => 'Profit Locked in Stock';

  @override
  String get reportsInventoryTotalUnitsLabel => 'Total Units';

  @override
  String get reportsInventoryProductCountLabel => 'Products Tracked';

  @override
  String get reportsInventoryBreakdownTitle => 'Product Breakdown';

  @override
  String get reportsNoInventoryDataMessage => 'No inventory data';

  @override
  String get reportsInventoryProductColumnLabel => 'Product';

  @override
  String get reportsInventoryStockColumnLabel => 'Stock';

  @override
  String get reportsInventoryPurchasePriceColumnLabel => 'Purchase Price';

  @override
  String get reportsInventoryStockValueColumnLabel => 'Stock Value';

  @override
  String get reportsInventorySaleValueColumnLabel => 'Sale Value';

  @override
  String reportsInventoryExcludedBannerMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count items are excluded from inventory value — they\'re services or have unlimited stock tracking on.',
      one:
          '1 item is excluded from inventory value — it\'s a service or has unlimited stock tracking on.',
    );
    return '$_temp0';
  }

  @override
  String get reportsNoCustomerDataMessage => 'इस अवधि में कोई ग्राहक डेटा नहीं';

  @override
  String get reportsNoCustomersMatchSearchMessage =>
      'इस खोज से कोई ग्राहक मेल नहीं खाता';

  @override
  String get reportsNoCustomersWithInvoicesMessage =>
      'इनवॉइस वाले कोई ग्राहक नहीं';

  @override
  String get reportsNoDueDateLabel => 'कोई देय तिथि नहीं';

  @override
  String get reportsNoInvoiceDataMessage => 'इस अवधि में कोई इनवॉइस डेटा नहीं';

  @override
  String get reportsNoInvoicesInPeriodMessage => 'इस अवधि में कोई इनवॉइस नहीं';

  @override
  String get reportsNoInvoicesMatchFilterMessage =>
      'इस फ़िल्टर से कोई इनवॉइस मेल नहीं खाता';

  @override
  String get reportsNoOutstandingInvoicesMessage => 'कोई बकाया इनवॉइस नहीं';

  @override
  String get reportsNoProductDataMessage => 'इस अवधि में कोई उत्पाद डेटा नहीं';

  @override
  String get reportsNoSalesInPeriodMessage => 'इस अवधि में कोई बिक्री नहीं';

  @override
  String get reportsNoStatementActivityMessage =>
      'इस ग्राहक के लिए कोई स्टेटमेंट गतिविधि नहीं';

  @override
  String get reportsNoTaxableItemsMessage =>
      'इस अवधि में कोई कर योग्य वस्तु नहीं';

  @override
  String get reportsNoTransactionsMessage => 'इस अवधि में कोई लेन-देन नहीं';

  @override
  String get reportsOpeningLabel => 'प्रारंभिक शेष';

  @override
  String get reportsOverviewLabel => 'अवलोकन';

  @override
  String get reportsPaymentStatusBreakdownTitle => 'भुगतान स्थिति विवरण';

  @override
  String get reportsPeriodSectionLabel => 'अवधि';

  @override
  String get reportsPresetLast30DaysLabel => 'पिछले 30 दिन';

  @override
  String get reportsPresetLast3MonthsLabel => 'पिछले 3 महीने';

  @override
  String get reportsPresetLast6MonthsLabel => 'पिछले 6 महीने';

  @override
  String get reportsPresetLastFYLabel => 'पिछला वित्त वर्ष';

  @override
  String get reportsPresetThisFYLabel => 'इस वित्त वर्ष';

  @override
  String get reportsPresetThisYearLabel => 'इस वर्ष';

  @override
  String get reportsProductServiceColumnLabel => 'उत्पाद / सेवा';

  @override
  String get reportsProfitLabel => 'लाभ';

  @override
  String get reportsQuotationsIssuedLabel => 'जारी किए गए कोटेशन';

  @override
  String get reportsRankByProfitLabel => 'रैंक: लाभ';

  @override
  String get reportsRankByRevenueLabel => 'रैंक: राजस्व';

  @override
  String get reportsReferenceColumnLabel => 'दस्तावेज़ नंबर';

  @override
  String get reportsSalesColumnLabel => 'बिक्री';

  @override
  String get reportsSaveCsvReportTitle => 'CSV रिपोर्ट सहेजें';

  @override
  String get reportsSavePdfReportTitle => 'PDF रिपोर्ट सहेजें';

  @override
  String reportsSavedAtMessage(String path) {
    return 'सहेजा गया: $path';
  }

  @override
  String get reportsSelectCustomerTitle => 'ग्राहक चुनें';

  @override
  String get reportsSelectDailyRangeMaxDaysHelpText =>
      'तिथि या तिथि सीमा चुनें (अधिकतम 31 दिन)';

  @override
  String get reportsSelectDateRangeMaxYearHelpText =>
      'तिथि सीमा चुनें (अधिकतम 1 वर्ष)';

  @override
  String get reportsShareLabel => 'हिस्सा';

  @override
  String reportsShowingInvoicesDatedLabel(String range) {
    return '$range की तिथि वाले इनवॉइस दिखाए जा रहे हैं';
  }

  @override
  String reportsShowingRangeLabel(int start, int end, int total) {
    return '$start – $end / $total';
  }

  @override
  String get reportsSlColumnLabel => 'क्र.सं.';

  @override
  String get reportsStatementsLabel => 'स्टेटमेंट';

  @override
  String get reportsTaxCollectedByRateTitle => 'दर के अनुसार एकत्रित कर';

  @override
  String get reportsTaxCollectedLabel => 'एकत्रित कर';

  @override
  String get reportsTaxableAmountLabel => 'कर योग्य राशि';

  @override
  String get reportsGrossAmountLabel => 'सकल';

  @override
  String get reportsTaxAccrualNote =>
      'इस अवधि की तारीख वाले चालानों पर लगाया गया कर — प्रोद्भवन आधार, भुगतान से पहले।';

  @override
  String get reportsTaxRateBucketsLabel => 'कर दर समूह';

  @override
  String get reportsTodayLabel => 'आज';

  @override
  String reportsTopCustomersByRevenueTitle(int count) {
    return 'राजस्व के अनुसार शीर्ष $count ग्राहक';
  }

  @override
  String reportsTopProductsByMetricTitle(int count, String metric) {
    return '$metric के अनुसार शीर्ष $count उत्पाद / सेवाएं';
  }

  @override
  String get reportsTotalBilledLabel => 'कुल बिल किया गया';

  @override
  String get reportsTotalCollectedLabel => 'कुल एकत्रित';

  @override
  String reportsTotalInvoicesCountLabel(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'कुल $countString इनवॉइस',
      one: 'कुल 1 इनवॉइस',
    );
    return '$_temp0';
  }

  @override
  String get reportsTotalInvoicesLabel => 'कुल इनवॉइस';

  @override
  String get reportsRealizedProfitLabel => 'प्राप्त लाभ';

  @override
  String get reportsTotalProfitLabel => 'कुल लाभ';

  @override
  String get reportsTotalTaxCollectedLabel => 'कुल एकत्रित कर';

  @override
  String get reportsTypeColumnLabel => 'प्रकार';

  @override
  String get reportsUnitsSoldColumnLabel => 'बेची गई इकाइयां';

  @override
  String userMgmtLoadErrorMessage(String error) {
    return 'उपयोगकर्ता लोड करने में त्रुटि: $error';
  }

  @override
  String get userMgmtAddedMessage => 'उपयोगकर्ता सफलतापूर्वक जोड़ा गया';

  @override
  String get userMgmtUpdatedMessage => 'उपयोगकर्ता सफलतापूर्वक अपडेट किया गया';

  @override
  String userMgmtSaveErrorMessage(String error) {
    return 'उपयोगकर्ता सहेजने में त्रुटि: $error';
  }

  @override
  String get userMgmtChangePasswordTitle => 'पासवर्ड बदलें';

  @override
  String userMgmtUserColonLabel(String username) {
    return 'उपयोगकर्ता: $username';
  }

  @override
  String get userMgmtCurrentPasswordLabel => 'वर्तमान पासवर्ड';

  @override
  String get userMgmtCurrentPasswordRequiredMessage =>
      'वर्तमान पासवर्ड आवश्यक है';

  @override
  String get userMgmtNewPasswordLabel => 'नया पासवर्ड';

  @override
  String get userMgmtNewPasswordRequiredMessage => 'नया पासवर्ड आवश्यक है';

  @override
  String get userMgmtPasswordMinLengthMessage =>
      'पासवर्ड कम से कम 6 अक्षरों का होना चाहिए';

  @override
  String get userMgmtConfirmNewPasswordLabel => 'नए पासवर्ड की पुष्टि करें';

  @override
  String get userMgmtConfirmPasswordRequiredMessage =>
      'कृपया अपने पासवर्ड की पुष्टि करें';

  @override
  String get userMgmtPasswordsDoNotMatchMessage => 'पासवर्ड मेल नहीं खाते';

  @override
  String get userMgmtPasswordChangedMessage => 'पासवर्ड सफलतापूर्वक बदला गया';

  @override
  String get userMgmtCurrentPasswordIncorrectMessage =>
      'वर्तमान पासवर्ड गलत है';

  @override
  String get userMgmtDeleteUserTitle => 'उपयोगकर्ता हटाएं';

  @override
  String get userMgmtDeleteUserConfirmLabel =>
      'क्या आप वाकई इस उपयोगकर्ता को हटाना चाहते हैं:';

  @override
  String get userMgmtActionCannotBeUndoneMessage =>
      'यह क्रिया पूर्ववत नहीं की जा सकती।';

  @override
  String get userMgmtDeletedMessage => 'उपयोगकर्ता सफलतापूर्वक हटाया गया';

  @override
  String get userMgmtCantDeleteOwnAccountMessage =>
      'आप अपना खुद का खाता नहीं हटा सकते';

  @override
  String get userMgmtCantDemoteLastAdminMessage =>
      'आप एकमात्र एडमिन की भूमिका नहीं बदल सकते';

  @override
  String get userMgmtCantChangeOwnRoleMessage =>
      'आप अपनी खुद की भूमिका नहीं बदल सकते';

  @override
  String get userMgmtUsernameTakenMessage =>
      'यह उपयोगकर्ता नाम पहले से मौजूद है';

  @override
  String get userMgmtDeleteSelectedTitle => 'चयनित उपयोगकर्ताओं को हटाएं?';

  @override
  String userMgmtBulkDeleteBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'यह स्थायी रूप से $count उपयोगकर्ताओं को हटा देगा। यह क्रिया पूर्ववत नहीं की जा सकती।',
      one:
          'यह स्थायी रूप से 1 उपयोगकर्ता को हटा देगा। यह क्रिया पूर्ववत नहीं की जा सकती।',
    );
    return '$_temp0';
  }

  @override
  String get userMgmtOwnAccountSkippedMessage =>
      'आपका अपना खाता चयन में था लेकिन इसे छोड़ दिया जाएगा।';

  @override
  String userMgmtBulkDeletedMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count उपयोगकर्ता हटाए गए',
      one: '1 उपयोगकर्ता हटाया गया',
    );
    return '$_temp0';
  }

  @override
  String userMgmtBulkDeleteErrorMessage(String error) {
    return 'उपयोगकर्ताओं को हटाने में त्रुटि: $error';
  }

  @override
  String get userMgmtTitle => 'उपयोगकर्ता प्रबंधन';

  @override
  String get userMgmtSubtitle =>
      'एप्लिकेशन उपयोगकर्ताओं और एक्सेस अनुमतियों का प्रबंधन करें';

  @override
  String get userMgmtAddUserButton => 'उपयोगकर्ता जोड़ें';

  @override
  String get userMgmtSearchHint => 'नाम या भूमिका द्वारा उपयोगकर्ता खोजें…';

  @override
  String get userMgmtFilterByRoleTooltip => 'भूमिका के अनुसार फ़िल्टर करें';

  @override
  String get userMgmtAllRolesLabel => 'सभी भूमिकाएं';

  @override
  String get userMgmtAllLabel => 'सभी';

  @override
  String userMgmtRoleColonLabel(String role) {
    return 'भूमिका: $role';
  }

  @override
  String get userMgmtColUser => 'उपयोगकर्ता';

  @override
  String get userMgmtColRole => 'भूमिका';

  @override
  String get userMgmtYouBadgeLabel => 'आप';

  @override
  String get userMgmtDeleteSelectedMenuLabel => 'चयनित हटाएं';

  @override
  String get userMgmtBulkActionsTooltip => 'बल्क क्रियाएं';

  @override
  String get userMgmtBulkActionsLabel => 'बल्क क्रियाएं';

  @override
  String userMgmtShowingRangeLabel(int from, int to, int total) {
    return 'कुल $total उपयोगकर्ताओं में से $from से $to दिखा रहे हैं';
  }

  @override
  String get userMgmtNoUsersFoundMessage => 'कोई उपयोगकर्ता नहीं मिला';

  @override
  String get userMgmtAddNewUserTitle => 'नया उपयोगकर्ता जोड़ें';

  @override
  String get userMgmtEditUserTitle => 'उपयोगकर्ता संपादित करें';

  @override
  String get userMgmtUsernameRequiredLabel => 'उपयोगकर्ता नाम *';

  @override
  String get userMgmtEnterUsernameHint => 'उपयोगकर्ता नाम दर्ज करें';

  @override
  String get userMgmtUsernameRequiredMessage => 'उपयोगकर्ता नाम आवश्यक है';

  @override
  String get userMgmtUsernameMinLengthMessage =>
      'उपयोगकर्ता नाम कम से कम 3 अक्षरों का होना चाहिए';

  @override
  String get userMgmtPasswordRequiredLabel => 'पासवर्ड *';

  @override
  String get userMgmtEnterPasswordHint => 'पासवर्ड दर्ज करें';

  @override
  String get userMgmtPasswordRequiredMessage => 'पासवर्ड आवश्यक है';

  @override
  String get userMgmtMinimum6CharsMessage => 'न्यूनतम 6 अक्षर';

  @override
  String get userMgmtRoleRequiredLabel => 'भूमिका *';

  @override
  String get userMgmtRoleRequiredMessage => 'भूमिका आवश्यक है';

  @override
  String get userMgmtSaveUserButton => 'उपयोगकर्ता सहेजें';

  @override
  String get userMgmtThisIsYourAccountMessage => 'यह आपका खाता है';

  @override
  String get invoiceSettingsAppBarTitle => 'इनवॉइस सेटिंग्स';

  @override
  String get invoiceSettingsSavedMessage =>
      'इनवॉइस सेटिंग्स सफलतापूर्वक सहेजी गईं!';

  @override
  String get invoiceSettingsSignatureTooLargeMessage =>
      'हस्ताक्षर छवि 2 MB से कम होनी चाहिए।';

  @override
  String get invoiceSettingsWatermarkTooLargeMessage =>
      'वॉटरमार्क छवि 2 MB से कम होनी चाहिए।';

  @override
  String get invoiceSettingsSectionGeneral => 'सामान्य';

  @override
  String get invoiceSettingsSectionBranding => 'ब्रांडिंग';

  @override
  String get invoiceSettingsSectionTax => 'टैक्स और GST';

  @override
  String get invoiceSettingsSectionTitlesLayouts => 'शीर्षक और लेआउट';

  @override
  String get invoiceSettingsSectionItems => 'इनवॉइस आइटम';

  @override
  String get invoiceSettingsSectionSuppliers => 'आपूर्तिकर्ता';

  @override
  String get settingsEnablePurchaseBillsSuppliersLabel =>
      'खरीद बिल और आपूर्तिकर्ता सक्षम करें';

  @override
  String get settingsEnablePurchaseBillsSuppliersSubtitle =>
      'डैशबोर्ड मेनू में खरीद बिल और आपूर्तिकर्ता दिखाता है';

  @override
  String get invoiceSettingsSectionCustomer => 'Customer on Invoice';

  @override
  String get invoiceSettingsSectionColumns => 'Invoice Columns';

  @override
  String get invoiceSettingsColumnsSectionHint =>
      'Choose which columns appear in the invoice PDF items table. Item Name, Price and Total are always shown.';

  @override
  String get invoiceSettingsShowSlNoLabel => 'Sl No column';

  @override
  String get invoiceSettingsShowSlNoSubtitle =>
      'Print the serial-number column on A4/Letter invoices';

  @override
  String get invoiceSettingsColumnHsnLabel => 'HSN/SAC column';

  @override
  String get invoiceSettingsColumnHsnSubtitle =>
      'Print the HSN/SAC code column (HS Code outside India). Hidden when no item on the invoice has a code';

  @override
  String get invoiceSettingsColumnTaxLabel => 'Show tax column';

  @override
  String get invoiceSettingsColumnTaxSubtitle =>
      'Show the tax % and amount for each item, for global and per-item tax';

  @override
  String get invoiceSettingsSplitCgstSgstLabel => 'Split CGST / SGST';

  @override
  String get invoiceSettingsSplitCgstSgstSubtitle =>
      'Split the tax into CGST/SGST, or IGST for interstate (India GST)';

  @override
  String get invoiceSettingsColumnRequiredSubtitle => 'Always shown';

  @override
  String get invoiceSettingsColumnItemNameLabel => 'Item Name column';

  @override
  String get invoiceSettingsColumnPriceLabel => 'Price / Rate column';

  @override
  String get invoiceSettingsColumnTotalLabel => 'Total column';

  @override
  String get invoiceSettingsCustomerSectionHint =>
      'Choose which customer details print on invoice PDFs and thermal receipts. A field only shows when it\'s enabled and the customer has a value for it. Customer name is always shown.';

  @override
  String get invoiceSettingsShowCustomerBusinessNameLabel =>
      'Show Business Name';

  @override
  String get invoiceSettingsShowCustomerBusinessNameSubtitle =>
      'Print the customer\'s business name under their name';

  @override
  String get invoiceSettingsShowCustomerAddressLabel => 'Show Address';

  @override
  String get invoiceSettingsShowCustomerAddressSubtitle =>
      'Print the customer\'s address in the Bill To block';

  @override
  String get invoiceSettingsShowCustomerPhoneLabel => 'Show Phone';

  @override
  String get invoiceSettingsShowCustomerPhoneSubtitle =>
      'Print the customer\'s phone number';

  @override
  String get invoiceSettingsShowCustomerEmailLabel => 'Show Email';

  @override
  String get invoiceSettingsShowCustomerEmailSubtitle =>
      'Print the customer\'s email address (not shown on thermal receipts)';

  @override
  String get invoiceSettingsShowCustomerGstinLabel => 'Show GSTIN / Tax ID';

  @override
  String get invoiceSettingsShowCustomerGstinSubtitle =>
      'Print the customer\'s GSTIN / VAT No when your own tax ID is shown on the PDF (Company Info)';

  @override
  String get invoiceSettingsCustomerFieldsHeader => 'ग्राहक फ़ील्ड';

  @override
  String get invoiceSettingsCustomerFieldsHint =>
      'ग्राहकों और इनवॉइस पर दर्ज किए जा सकने वाले अतिरिक्त विवरण। हर एक केवल चालू होने पर ही ग्राहक और इनवॉइस फ़ॉर्म में दिखता है और PDF पर छपता है।';

  @override
  String get invoiceSettingsShippingAddressLabel => 'अलग शिपिंग पता';

  @override
  String get invoiceSettingsShippingAddressSubtitle =>
      'शिप टू नाम, फ़ोन और पता जोड़ें। बिलिंग पते जैसा होने पर केवल एक ब्लॉक छपता है';

  @override
  String get invoiceSettingsCustomerDobLabel => 'जन्म तिथि';

  @override
  String get invoiceSettingsCustomerDobSubtitle =>
      'ग्राहक की जन्म तिथि दर्ज करें। दर्ज होने पर उम्र उसी से गणना की जाती है';

  @override
  String get invoiceSettingsCustomerAgeLabel => 'उम्र';

  @override
  String get invoiceSettingsCustomerAgeSubtitle =>
      'ग्राहक की उम्र दर्ज करें। केवल तब उपयोग होती है जब जन्म तिथि न हो';

  @override
  String get invoiceSettingsCustomerGenderLabel => 'लिंग';

  @override
  String get invoiceSettingsCustomerGenderSubtitle =>
      'ग्राहक का लिंग दर्ज करें (पुरुष / महिला / अन्य)';

  @override
  String get invoiceSettingsCustomerCustomFieldsLabel => 'ग्राहक कस्टम फ़ील्ड';

  @override
  String get invoiceSettingsCustomerCustomFieldsSubtitle =>
      'अपने ग्राहक फ़ील्ड बनाएँ (जैसे मरीज़ ID, ब्लड ग्रुप) और हर ग्राहक पर भरें';

  @override
  String get invoiceSettingsCustomerCustomFieldHint => 'जैसे मरीज़ ID';

  @override
  String get invoiceSettingsPrintOnPdfLabel => 'PDF पर प्रिंट करें';

  @override
  String get invoiceSettingsPrintOnPdfSubtitle =>
      'इस फ़ील्ड को इनवॉइस PDF और थर्मल रसीदों पर दिखाएँ';

  @override
  String get customFieldPrintedOnPdfTooltip =>
      'PDF पर प्रिंट होता है — छिपाने के लिए क्लिक करें';

  @override
  String get customFieldNotPrintedOnPdfTooltip =>
      'PDF पर प्रिंट नहीं होता — प्रिंट करने के लिए क्लिक करें';

  @override
  String customFieldMaxReachedHint(int max) {
    return 'आप अधिकतम $max फ़ील्ड जोड़ सकते हैं।';
  }

  @override
  String get customerFieldDobLabel => 'जन्म तिथि';

  @override
  String get customerFieldClearDobTooltip => 'जन्म तिथि साफ़ करें';

  @override
  String get customerFieldAgeLabel => 'उम्र';

  @override
  String get customerFieldAgeFromDobHelper => 'जन्म तिथि से गणना की गई';

  @override
  String get customerFieldAgeInvalidMessage => '0 से 150 के बीच उम्र दर्ज करें';

  @override
  String get customerFieldGenderLabel => 'लिंग';

  @override
  String get customerFieldGenderNotSpecified => 'निर्दिष्ट नहीं';

  @override
  String get customerFieldGenderMale => 'पुरुष';

  @override
  String get customerFieldGenderFemale => 'महिला';

  @override
  String get customerFieldGenderOther => 'अन्य';

  @override
  String get customerFieldShippingSameAsBillingLabel =>
      'शिपिंग पता बिलिंग पते जैसा';

  @override
  String get customerFieldShipToNotPrintedHint =>
      'यह चुना होने पर PDF पर केवल बिलिंग पता छपता है।';

  @override
  String get customerFieldShipToHeader => 'शिप टू';

  @override
  String get createInvoiceCustomerDetailsDialogTitle => 'ग्राहक विवरण';

  @override
  String get customerFieldPersonalDetailsHeader => 'व्यक्तिगत विवरण';

  @override
  String get customerFieldAdditionalDetailsHeader => 'अतिरिक्त विवरण';

  @override
  String get customerFieldCopyFromBillingButton => 'बिलिंग से कॉपी करें';

  @override
  String get customerFieldRecipientNameLabel => 'प्राप्तकर्ता का नाम';

  @override
  String get customerFieldRecipientPhoneLabel => 'प्राप्तकर्ता का फ़ोन';

  @override
  String get customerFieldShippingAddressLabel => 'शिपिंग पता';

  @override
  String get customerFieldShippingAddressRequiredMessage =>
      'शिपिंग पता दर्ज करें, या \"बिलिंग पते जैसा\" चुनें';

  @override
  String get customerMgmtCsvDescShippingName => 'शिप टू प्राप्तकर्ता का नाम';

  @override
  String get customerMgmtCsvDescShippingPhone => 'शिप टू प्राप्तकर्ता का फ़ोन';

  @override
  String get customerMgmtCsvDescShippingAddress =>
      'शिप टू पता। खाली = बिलिंग पते जैसा';

  @override
  String get customerMgmtCsvDescDob =>
      'जन्म तिथि, yyyy-MM-dd (जैसे 1990-06-15)';

  @override
  String get customerMgmtCsvDescAge =>
      'वर्षों में उम्र (केवल तब जब dob खाली हो)';

  @override
  String get customerMgmtCsvDescGender => 'male, female या other';

  @override
  String get customerMgmtCsvDescCustomField =>
      'हर ग्राहक कस्टम फ़ील्ड के लिए एक कॉलम, हेडर custom:<फ़ील्ड का नाम> (जैसे custom:Patient ID)';

  @override
  String get invoiceSettingsShowTimeInPdfLabel => 'Show Time on PDF';

  @override
  String get invoiceSettingsShowTimeInPdfSubtitle =>
      'Append the invoice creation time next to the date on PDFs and thermal receipts';

  @override
  String get invoiceSettingsTimeFormatLabel => 'Time Format';

  @override
  String get invoiceSettingsTimeFormat24 => '24-hour (14:30)';

  @override
  String get invoiceSettingsTimeFormat12 => '12-hour (2:30 PM)';

  @override
  String get invoiceSettingsPrefixLabel => 'इनवॉइस प्रीफ़िक्स';

  @override
  String get invoiceSettingsStartingNumberHelper =>
      'पहला इनवॉइस इस नंबर से शुरू होगा';

  @override
  String get invoiceSettingsStartingNumberLockedMessage =>
      'इनवॉइस मौजूद रहते हुए प्रारंभ संख्या नहीं बदली जा सकती। कृपया सभी इनवॉइस/कोटेशन (ट्रैश सहित) स्थायी रूप से हटाएं और पुनः प्रयास करें।';

  @override
  String get invoiceSettingsQuantityColumnLabel => 'मात्रा कॉलम लेबल';

  @override
  String get invoiceSettingsAdditionalInfoLabel => 'अतिरिक्त जानकारी';

  @override
  String get invoiceSettingsThankYouNoteLabel => 'धन्यवाद नोट';

  @override
  String get invoiceSettingsHideInvoiceNumberLabel =>
      'डिफ़ॉल्ट रूप से इनवॉइस नंबर छिपाएं';

  @override
  String get invoiceSettingsHideInvoiceNumberSubtitle =>
      'नया इनवॉइस बनाते समय डिफ़ॉल्ट रूप से \"PDF में इनवॉइस नंबर छिपाएं\" सक्षम करें।';

  @override
  String get invoiceSettingsTaxRateHint => 'जैसे 18';

  @override
  String get invoiceSettingsTaxRateHelper => 'नए इनवॉइस पर लागू होता है';

  @override
  String get invoiceSettingsTaxEnabledLabel => 'डिफ़ॉल्ट रूप से टैक्स सक्षम';

  @override
  String get invoiceSettingsTaxEnabledSubtitle =>
      'नया इनवॉइस बनाते समय डिफ़ॉल्ट रूप से टैक्स टॉगल सक्षम करें।';

  @override
  String get invoiceSettingsTaxModeLabel => 'डिफ़ॉल्ट टैक्स दर मोड';

  @override
  String get invoiceSettingsAppliesNewInvoicesOnly =>
      'केवल नए इनवॉइस पर लागू होता है';

  @override
  String get invoiceSettingsTaxModeGlobal => 'समग्र';

  @override
  String get invoiceSettingsTaxModePerItem => 'प्रति आइटम';

  @override
  String get invoiceSettingsShowGstFieldsLabel => 'GST चालू करें';

  @override
  String get invoiceSettingsShowGstFieldsSubtitle =>
      'भारत में GST-पंजीकृत व्यवसायों के लिए: राज्य, आपूर्ति का स्थान, रिवर्स चार्ज, CGST/SGST, GST यूनिट और GST रिपोर्ट';

  @override
  String get invoiceSettingsShowCgstSgstLabel => 'CGST/SGST दिखाएं';

  @override
  String get invoiceSettingsShowCgstSgstSubtitle =>
      'इनवॉइस पर टैक्स को CGST + SGST में विभाजित करें (केवल भारत)।';

  @override
  String get invoiceSettingsDefaultGstTitleLabel =>
      'डिफ़ॉल्ट GST इनवॉइस शीर्षक';

  @override
  String get invoiceSettingsDefaultTaxTitleLabel =>
      'डिफ़ॉल्ट टैक्स इनवॉइस शीर्षक';

  @override
  String get invoiceSettingsGstTitleHelperGst =>
      'नए इनवॉइस पर पूर्व-चयनित — जैसे GST कंपोज़िशन स्कीम व्यापारियों के लिए \"Bill of Supply\"';

  @override
  String get invoiceSettingsGstTitleHelperGeneric => 'नए इनवॉइस पर पूर्व-चयनित';

  @override
  String get quotationTitleEstimateLabel => 'अनुमान';

  @override
  String get quotationTitleProformaLabel => 'प्रोफॉर्मा इनवॉइस';

  @override
  String get createInvoiceQuotationTitleLabel => 'दस्तावेज़ शीर्षक';

  @override
  String get invoiceSettingsDefaultQuotationTitleLabel =>
      'डिफ़ॉल्ट कोटेशन शीर्षक';

  @override
  String get invoiceSettingsQuotationTitleHelper => 'नए कोटेशन पर पूर्व-चयनित';

  @override
  String get invoiceSettingsShowRoundOffLabel => 'राउंड ऑफ दिखाएं';

  @override
  String get invoiceSettingsComputerGeneratedNoteLabel =>
      'कंप्यूटर-जनित पंक्ति';

  @override
  String get invoiceSettingsComputerGeneratedNoteSubtitle =>
      'हर PDF और रसीद के अंत में \"This is a computer-generated invoice.\" (दस्तावेज़ के शीर्षक के साथ) छापें, सभी टेम्पलेट में।';

  @override
  String get invoiceSettingsShowRoundOffSubtitle =>
      'इनवॉइस PDF पर राउंड ऑफ पंक्ति + नेट राशि (निकटतम तक) और शब्दों में राशि दिखाएं।';

  @override
  String get invoiceSettingsShowAliasNameLabel => 'PDF में उपनाम दिखाएं';

  @override
  String get invoiceSettingsShowAliasNameSubtitle =>
      'PDF पर उत्पाद के वास्तविक नाम के बजाय उसका स्थानीय-भाषा उपनाम (यदि सेट है) प्रिंट करें';

  @override
  String get invoiceSettingsShowDescriptionLabel => 'उत्पाद विवरण दिखाएं';

  @override
  String get invoiceSettingsShowDescriptionSubtitle =>
      'प्रत्येक आइटम का विवरण A4 PDF में उसके नीचे एक पंक्ति के रूप में छापें (थर्मल रसीदों पर नहीं)';

  @override
  String get invoiceSettingsDescriptionNewLineLabel => 'विवरण नई पंक्ति में';

  @override
  String get invoiceSettingsDescriptionNewLineSubtitle =>
      'विवरण को आइटम के नाम के नीचे एक पंक्ति के बजाय आइटम के नीचे पूरी-चौड़ाई की पंक्ति के रूप में छापें';

  @override
  String get invoiceSettingsAllowFractionalQtyLabel =>
      'भिन्नात्मक मात्रा की अनुमति दें';

  @override
  String get invoiceSettingsAllowFractionalQtySubtitle =>
      'दशमलव मात्रा सक्षम करें (जैसे 1.5 घंटे, 0.5 किग्रा)';

  @override
  String get invoiceSettingsShowQuantityLabel => 'मात्रा फ़ील्ड दिखाएं';

  @override
  String get invoiceSettingsShowQuantitySubtitle =>
      'सेवा-आधारित बिलिंग के लिए मात्रा छिपाएं; मूल्य कॉलम \"दर\" बन जाता है';

  @override
  String get invoiceSettingsShowDiscountLabel => 'छूट कॉलम दिखाएं';

  @override
  String get invoiceSettingsShowDiscountSubtitle =>
      'आइटम-स्तरीय छूट का उपयोग न करने वाले ग्राहकों के लिए छूट कॉलम छिपाएं';

  @override
  String get invoiceSettingsShowTypeTagLabel => 'उत्पाद/सेवा टैग दिखाएं';

  @override
  String get invoiceSettingsShowTypeTagSubtitle =>
      'प्रत्येक इनवॉइस आइटम पर उत्पाद/सेवा लेबल दिखाएं या छिपाएं';

  @override
  String get invoiceSettingsAllowDuplicateItemsLabel =>
      'डुप्लिकेट इनवॉइस आइटम की अनुमति दें';

  @override
  String get invoiceSettingsAllowDuplicateItemsSubtitle =>
      'एक ही उत्पाद को इनवॉइस में एक से अधिक बार जोड़ने की अनुमति दें';

  @override
  String get invoiceSettingsShowPrevBalanceLabel => 'पिछला बकाया शेष दिखाएं';

  @override
  String get invoiceSettingsShowPrevBalanceSubtitle =>
      'इनवॉइस PDF पर गणना की गई पिछली बकाया राशि दिखाएं';

  @override
  String get invoiceSettingsLogoPositionLabel => 'कंपनी लोगो स्थिति';

  @override
  String get invoiceSettingsLogoSizeLabel => 'कंपनी लोगो आकार';

  @override
  String get commonLeftLabel => 'बाएं';

  @override
  String get commonRightLabel => 'दाएं';

  @override
  String get invoiceSettingsSignatureImageLabel => 'हस्ताक्षर छवि';

  @override
  String get invoiceSettingsSignatureImageSubtitle =>
      'इनवॉइस पर अधिकृत हस्ताक्षर के रूप में मुद्रित';

  @override
  String get invoiceSettingsImageFormatHint => 'PNG, JPG या JPEG — अधिकतम 2 MB';

  @override
  String get invoiceSettingsChangeSignatureButton => 'हस्ताक्षर बदलें';

  @override
  String get invoiceSettingsUploadSignatureButton => 'हस्ताक्षर अपलोड करें';

  @override
  String get invoiceSettingsSignatureSizeLabel => 'हस्ताक्षर आकार';

  @override
  String get invoiceSettingsSignaturePositionLabel => 'हस्ताक्षर स्थिति';

  @override
  String get invoiceSettingsWatermarkImageLabel => 'वॉटरमार्क छवि';

  @override
  String get invoiceSettingsWatermarkImageSubtitle =>
      'इनवॉइस PDF पर दिखाया जाता है (थर्मल रसीदों पर मुद्रित नहीं)';

  @override
  String get invoiceSettingsChangeWatermarkButton => 'वॉटरमार्क बदलें';

  @override
  String get invoiceSettingsUploadWatermarkButton => 'वॉटरमार्क अपलोड करें';

  @override
  String get invoiceSettingsWatermarkPlacementLabel => 'वॉटरमार्क स्थान';

  @override
  String get invoiceSettingsWatermarkPlacementItemsTable => 'आइटम तालिका';

  @override
  String get invoiceSettingsWatermarkPlacementFullPage => 'पूरा पृष्ठ';

  @override
  String invoiceSettingsOpacityLabel(int value) {
    return 'अपारदर्शिता: $value%';
  }

  @override
  String invoiceSettingsPercentValueLabel(int value) {
    return '$value%';
  }

  @override
  String get invoiceSettingsPromoTitle => 'अपने इनवॉइस पर और फ़ील्ड चाहिए?';

  @override
  String get invoiceSettingsPromoBody =>
      'PO नंबर, प्रोजेक्ट कोड, विभाग या कोई भी कस्टम फ़ील्ड जोड़ें।';

  @override
  String get invoiceSettingsPromoButton => 'विकल्प देखें';

  @override
  String get pdfSettingsTitle => 'पीडीएफ सेटिंग्स';

  @override
  String get pdfSettingsSubtitle =>
      'इनवॉइस, कोटेशन और रसीद पीडीएफ टेम्पलेट्स को अनुकूलित करें';

  @override
  String get pdfSettingsResetToDefaultButton => 'डिफ़ॉल्ट पर रीसेट करें';

  @override
  String get pdfSettingsSaveSettingsButton => 'सेटिंग्स सहेजें';

  @override
  String get pdfSettingsTemplatesLabel => 'टेम्पलेट्स';

  @override
  String pdfSettingsNoTemplatesForPageSizeMessage(String pageSize) {
    return '$pageSize के लिए कोई टेम्पलेट नहीं';
  }

  @override
  String get pdfSettingsSavedSnackbar => 'पीडीएफ सेटिंग्स सहेजी गईं';

  @override
  String get commonActiveLabel => 'सक्रिय';

  @override
  String get commonUnavailableLabel => 'अनुपलब्ध';

  @override
  String get pdfSettingsDisplayOptionsLabel => 'प्रदर्शन विकल्प';

  @override
  String get pdfSettingsShowTotalQtyRowLabel => 'कुल मात्रा पंक्ति दिखाएं';

  @override
  String get pdfSettingsOrientationLabel => 'Orientation';

  @override
  String get pdfSettingsOrientationPortrait => 'Portrait';

  @override
  String get pdfSettingsOrientationLandscape => 'Landscape';

  @override
  String get pdfSettingsMetadataColumnsLabel => 'Product metadata columns';

  @override
  String get pdfSettingsMetadataColumnsHint =>
      'Print product metadata as extra columns in the items table.';

  @override
  String get pdfSettingsMetadataColumnsWarning =>
      'Metadata columns print on any A4 template (not A5/A6 or thermal receipts). Each one narrows the others — if the table looks cramped, turn a few off, or switch to Landscape in PDF Settings → Orientation. Values are captured when an item is added; editing the product later won\'t change past invoices.';

  @override
  String get pdfSettingsItemLayoutLabel => 'आइटम लेआउट';

  @override
  String get pdfSettingsItemLayoutTableLabel => 'तालिका';

  @override
  String get pdfSettingsItemLayoutDetailedLabel => 'विस्तृत';

  @override
  String get pdfSettingsItemLayoutHelpText =>
      'तालिका: प्रति आइटम एक पंक्ति (Sl/नाम/मात्रा/दर/कुल)। विस्तृत: नाम अपनी पंक्ति में, फिर नीचे मात्रा/दर/कुल।';

  @override
  String get pdfSettingsCompanyNameSizeLabel => 'कंपनी नाम का आकार';

  @override
  String get pdfSettingsFontSizeLabel => 'PDF टेक्स्ट का आकार';

  @override
  String get pdfMarginLabel => 'पेज मार्जिन';

  @override
  String get pdfMarginTemplate => 'टेम्पलेट का अपना';

  @override
  String get pdfMarginNarrow => 'संकरा (5 मिमी)';

  @override
  String get pdfMarginNormal => 'सामान्य (8 मिमी)';

  @override
  String get pdfMarginWide => 'चौड़ा (15 मिमी)';

  @override
  String get pdfLetterheadTopLabel => 'लेटरहेड के लिए ऊपर जगह';

  @override
  String pdfLetterheadTopHelp(int max) {
    return 'पहले से छपे लेटरहेड पेपर के लिए हर पेज पर अतिरिक्त जगह (0–$max मिमी)। थर्मल रसीदों पर लागू नहीं।';
  }

  @override
  String get pdfSettingsSectionSizesLabel => 'सेक्शन के आकार';

  @override
  String get pdfSettingsDocTitleSizeLabel => 'दस्तावेज़ शीर्षक का आकार';

  @override
  String get pdfSettingsTableHeaderSizeLabel => 'टेबल हेडर का आकार';

  @override
  String get pdfSettingsTableItemsSizeLabel => 'टेबल आइटम का आकार';

  @override
  String get pdfSettingsTotalsSizeLabel => 'कुल राशि का आकार';

  @override
  String get pdfFontSizeSameAsOverallLabel => 'सामान्य के समान';

  @override
  String get pdfSettingsThemeColorLabel => 'थीम रंग';

  @override
  String get pdfSettingsHexErrorText => '#RRGGBB का उपयोग करें';

  @override
  String get pdfSettingsPickColorTooltip => 'रंग चयनकर्ता खोलें';

  @override
  String get pdfSettingsPickThemeColorDialogTitle => 'थीम रंग चुनें';

  @override
  String get pdfSettingsPreviewDisclaimer =>
      'पूर्वावलोकन अंतिम पीडीएफ से थोड़ा भिन्न हो सकता है।';

  @override
  String get pdfSettingsCustomTemplatePromoTitle => 'कस्टम टेम्पलेट चाहिए?';

  @override
  String get pdfSettingsCustomTemplatePromoBody =>
      'अपने ब्रांड से मेल खाता डिज़ाइन पाएं — रंग, फ़ॉन्ट और लेआउट।';

  @override
  String get pdfSettingsCustomizationOptionsButton => 'कस्टमाइज़ेशन विकल्प';

  @override
  String get pdfTemplateClassicName => 'क्लासिक';

  @override
  String get pdfTemplateClassicDescription =>
      'साफ़ संरचना के साथ पारंपरिक लेआउट';

  @override
  String get pdfTemplateModernName => 'मॉडर्न';

  @override
  String get pdfTemplateModernDescription =>
      'समकालीन स्टाइलिंग के साथ बोल्ड हेडर';

  @override
  String get pdfTemplateMinimalName => 'मिनिमल';

  @override
  String get pdfTemplateMinimalDescription => 'सरल और ध्यान भंग न करने वाला';

  @override
  String get pdfTemplateExecutiveName => 'एक्ज़ीक्यूटिव';

  @override
  String get pdfTemplateExecutiveDescription =>
      'संरचित बिलिंग ब्लॉक्स के साथ प्रीमियम व्यावसायिक लेआउट';

  @override
  String get pdfTemplateCompactName => 'कॉम्पैक्ट';

  @override
  String get pdfTemplateCompactDescription =>
      'A6 प्रिंटिंग के लिए आदर्श, स्थान-कुशल रसीद लेआउट';

  @override
  String get pdfTemplateThermalName => 'थर्मल';

  @override
  String get pdfTemplateThermalDescription =>
      '80mm और 58mm थर्मल प्रिंटर के लिए संकरा रसीद लेआउट';

  @override
  String get pdfTemplateGridClassicName => 'ग्रिड क्लासिक';

  @override
  String get pdfTemplateGridClassicDescription =>
      'A4, A5 और A6 के लिए पुराने ढंग की बॉर्डर वाली तालिका बिल';

  @override
  String get companyInfoAppBarTitle => 'कंपनी जानकारी';

  @override
  String get companyInfoUploadLogoLabel => 'लोगो अपलोड करें';

  @override
  String get companyInfoClickToBrowseLabel => 'ब्राउज़ करने के लिए क्लिक करें';

  @override
  String get companyInfoRemoveLogoButton => 'लोगो हटाएं';

  @override
  String get companyInfoShowOnPdfLabel => 'PDF पर दिखाएं';

  @override
  String get companyInfoLogoRequirementsHint =>
      'अधिकतम 1080×1080 px · 2 MB\nकेवल PNG या JPG';

  @override
  String get companyInfoLogoSectionLabel => 'कंपनी लोगो';

  @override
  String get companyInfoDetailsSectionLabel => 'कंपनी विवरण';

  @override
  String get companyInfoBusinessTypeSectionLabel => 'व्यवसाय प्रकार';

  @override
  String get companyInfoPaymentSettingsSectionLabel => 'भुगतान सेटिंग्स';

  @override
  String get companyInfoUpiAccountsSectionLabel => 'UPI खाते';

  @override
  String get companyInfoBankAccountsSectionLabel => 'बैंक खाते';

  @override
  String get fieldGstinLabel => 'GSTIN';

  @override
  String get fieldTaxVatNoLabel => 'कर/वैट नंबर';

  @override
  String get fieldPanLabel => 'PAN';

  @override
  String get fieldTinLabel => 'TIN';

  @override
  String get fieldVatRegNoLabel => 'वैट पंजीकरण संख्या';

  @override
  String get companyInfoFssaiCodeLabel => 'FSSAI कोड';

  @override
  String get companyInfoRegistrationsSectionLabel => 'अन्य पंजीकरण';

  @override
  String get companyInfoRegistrationsHint =>
      'टैक्स आईडी के नीचे छपने वाले लाइसेंस या पंजीकरण नंबर, जैसे CIN, उद्यम नंबर, ड्रग लाइसेंस नंबर। अधिकतम 4।';

  @override
  String get companyInfoRegistrationNumberLabel => 'नंबर';

  @override
  String get companyInfoAddRegistrationButton => 'पंजीकरण जोड़ें';

  @override
  String get companyInfoPhoneHelperText => 'कई नंबर: अल्पविराम से अलग करें';

  @override
  String get fieldWebsiteLabel => 'वेबसाइट';

  @override
  String get companyInfoBusinessTypeTitle => 'व्यवसाय प्रकार';

  @override
  String get companyInfoBusinessTypeSubtitle =>
      'उत्पाद सूची और इनवॉइस में आइटम प्रकार विकल्पों को नियंत्रित करता है';

  @override
  String get labelBoth => 'दोनों';

  @override
  String get companyInfoSetAsDefaultTooltip => 'डिफ़ॉल्ट के रूप में सेट करें';

  @override
  String get companyInfoUpiIdLabel => 'UPI ID';

  @override
  String get companyInfoAddUpiAccountButton => 'UPI खाता जोड़ें';

  @override
  String get paymentQrSourceUpi => 'UPI ID से बनाएँ';

  @override
  String get paymentQrSourceImage => 'QR इमेज अपलोड करें';

  @override
  String get paymentQrSourceHelp =>
      'UPI QR के बजाय अपने QR कोड (PayPal, Wise, बैंक QR...) इस्तेमाल करें। हर इनवॉइस के लिए एक चुनें।';

  @override
  String get paymentQrSourceUpiHelp =>
      'आपकी UPI ID से इनवॉइस राशि भरा हुआ UPI QR बनाता है। हर इनवॉइस के लिए एक चुनें।';

  @override
  String get companyInfoPaymentQrSectionLabel => 'भुगतान QR इमेज';

  @override
  String get companyInfoAddPaymentQrButton => 'QR इमेज जोड़ें';

  @override
  String get companyInfoPaymentQrLabelHint => 'जैसे PayPal से भुगतान करें';

  @override
  String get createInvoicePaymentQrLabel => 'भुगतान QR';

  @override
  String get paymentQrDefaultTitle => 'भुगतान के लिए स्कैन करें';

  @override
  String get companyInfoShowQrToggleTitle => 'इनवॉइस पर QR कोड दिखाएं';

  @override
  String get companyInfoShowQrToggleSubtitle =>
      'जनरेट किए गए PDF में स्कैन करने योग्य भुगतान QR कोड जोड़ता है';

  @override
  String get companyInfoShowBankDetailsToggleTitle =>
      'इनवॉइस पर बैंक विवरण दिखाएं';

  @override
  String get companyInfoShowBankDetailsToggleSubtitle =>
      'जनरेट किए गए PDF पर बैंक खाता विवरण प्रिंट करता है';

  @override
  String get fieldBankNameLabel => 'बैंक का नाम';

  @override
  String get fieldAccountNumberLabel => 'खाता संख्या';

  @override
  String get fieldIfscCodeLabel => 'IFSC कोड';

  @override
  String get fieldIbanLabel => 'IBAN';

  @override
  String get companyInfoAddBankAccountButton => 'बैंक खाता जोड़ें';

  @override
  String get companyInfoEditBankAccountTitle => 'बैंक खाता संपादित करें';

  @override
  String get fieldBankAccountNameLabel => 'खाता नाम';

  @override
  String get tooltipShowOnInvoicePdf => 'इनवॉइस PDF पर दिखाएं';

  @override
  String get companyInfoSavedSuccessMessage =>
      'कंपनी की जानकारी सफलतापूर्वक सहेजी गई';

  @override
  String get companyInfoImageTooLargeMessage =>
      'छवि फ़ाइल 2 MB से कम होनी चाहिए।';

  @override
  String get companyInfoInvalidImageMessage => 'अमान्य छवि फ़ाइल।';

  @override
  String get companyInfoCmykImageMessage =>
      'यह छवि CMYK रंग में है, जो समर्थित नहीं है। कृपया इसे PNG के रूप में सहेजें और फिर से अपलोड करें।';

  @override
  String get companyInfoImageDimensionsMessage =>
      'छवि अधिकतम 1080x1080 पिक्सेल होनी चाहिए।';

  @override
  String get companyInfoHintExampleBankName => 'जैसे HDFC बैंक';

  @override
  String get companyInfoHintExampleAccountLabel => 'जैसे मुख्य खाता';

  @override
  String get actionConfirm => 'पुष्टि करें';

  @override
  String get actionShare => 'साझा करें';

  @override
  String get appInfoTitle => 'सॉफ़्टवेयर जानकारी';

  @override
  String get appInfoAppDetailsTitle => 'ऐप विवरण';

  @override
  String get appInfoAppNameLabel => 'ऐप का नाम';

  @override
  String get appInfoVersionLabel => 'संस्करण';

  @override
  String get appInfoLicenseLabel => 'लाइसेंस';

  @override
  String get appInfoDeveloperTitle => 'डेवलपर';

  @override
  String get appInfoDeveloperLabel => 'डेवलपर';

  @override
  String get appInfoSupportEmailLabel => 'सहायता ईमेल';

  @override
  String appInfoFooterCopyright(int year, String developer, String license) {
    return '© $year $developer  |  $license लाइसेंस के तहत जारी';
  }

  @override
  String get appInfoCheckingLabel => 'जाँच हो रही है...';

  @override
  String get appInfoUpdateAvailableLabel => 'अपडेट उपलब्ध है';

  @override
  String get appInfoUpToDateLabel => 'अद्यतन';

  @override
  String get appInfoCheckFailedLabel => 'जाँच विफल';

  @override
  String get appInfoUpdatesTitle => 'अपडेट';

  @override
  String get appInfoCurrentVersionLabel => 'वर्तमान संस्करण';

  @override
  String get appInfoLatestVersionLabel => 'नवीनतम संस्करण';

  @override
  String get appInfoCheckNowButton => 'अभी जाँचें';

  @override
  String get backupManagementTitle => 'बैकअप प्रबंधन';

  @override
  String get backupCreateDbButton => 'DB बैकअप बनाएं';

  @override
  String get backupExportJsonButton => 'JSON निर्यात करें';

  @override
  String get backupImportButton => 'बैकअप आयात करें';

  @override
  String get backupNoBackupsFoundMessage => 'कोई बैकअप नहीं मिला';

  @override
  String backupSizeLabel(String size) {
    return 'आकार: $size';
  }

  @override
  String backupCreatedLabel(String date) {
    return 'बनाया गया: $date';
  }

  @override
  String backupLoadErrorMessage(String error) {
    return 'बैकअप लोड करने में विफल: $error';
  }

  @override
  String get backupCreatedSuccessMessage => 'बैकअप सफलतापूर्वक बनाया गया!';

  @override
  String backupCreateErrorMessage(String error) {
    return 'बैकअप बनाने में विफल: $error';
  }

  @override
  String get backupRestoreConfirmTitle => 'बैकअप पुनर्स्थापित करें';

  @override
  String get backupRestoreConfirmBody =>
      'यह सभी वर्तमान डेटा को बैकअप से बदल देगा। क्या आप सुनिश्चित हैं?';

  @override
  String backupRestoreErrorMessage(String error) {
    return 'बैकअप पुनर्स्थापित करने में विफल: $error';
  }

  @override
  String get backupDeleteConfirmTitle => 'बैकअप हटाएं';

  @override
  String get backupDeleteConfirmBody =>
      'क्या आप वाकई इस बैकअप को हटाना चाहते हैं?';

  @override
  String get backupDeletedSuccessMessage => 'बैकअप सफलतापूर्वक हटाया गया!';

  @override
  String get backupDeleteFailedMessage => 'बैकअप हटाने में विफल';

  @override
  String backupDeleteErrorMessage(String error) {
    return 'बैकअप हटाने में विफल: $error';
  }

  @override
  String get backupSavedToDownloadsMessage =>
      'बैकअप डाउनलोड फ़ोल्डर में सहेजा गया।';

  @override
  String backupDownloadErrorMessage(String error) {
    return 'बैकअप डाउनलोड करने में विफल: $error';
  }

  @override
  String backupShareErrorMessage(String error) {
    return 'बैकअप साझा करने में विफल: $error';
  }

  @override
  String backupImportErrorMessage(String error) {
    return 'बैकअप आयात करने में विफल: $error';
  }

  @override
  String get backupRestoreSuccessTitle => 'पुनर्स्थापन सफल';

  @override
  String get backupRestoreSuccessBody =>
      'डेटाबेस सफलतापूर्वक पुनर्स्थापित हो गया है।\n\nपरिवर्तनों को लागू करने के लिए ऐप को पुनः आरंभ करना होगा। कृपया एप्लिकेशन बंद करें और फिर से खोलें।';

  @override
  String get backupCloseLaterButton => 'बाद में बंद करें';

  @override
  String get backupCloseAppNowButton => 'अभी ऐप बंद करें';

  @override
  String get commonSuccessTitle => 'सफलता';

  @override
  String get commonErrorTitle => 'त्रुटि';

  @override
  String get productColumnsScreenTitle => 'उत्पाद विवरण अनुकूलित करें';

  @override
  String get productColumnsSavedMessage => 'उत्पाद कॉलम सहेजे गए।';

  @override
  String get productColumnsIntroText =>
      'चुनें कि उत्पाद जोड़ें/संपादित करें फ़ॉर्म, उत्पाद सूची और इनवॉइस लाइन आइटम में कौन से फ़ील्ड दिखाई दें। नाम और मूल्य हमेशा आवश्यक हैं।';

  @override
  String get productColumnsNameLabel => 'नाम';

  @override
  String get productColumnsPriceLabel => 'मूल्य';

  @override
  String get productColumnsAlwaysRequiredSubtitle =>
      'हमेशा दिखाया जाता है — आवश्यक।';

  @override
  String get productColumnsStockLabel => 'स्टॉक';

  @override
  String get productColumnsStockSubtitle =>
      'यदि आप कभी स्टॉक ट्रैक नहीं करते हैं तो बंद करें — उत्पाद डिफ़ॉल्ट रूप से असीमित स्टॉक मानते हैं।';

  @override
  String get productColumnsProductFieldsSectionTitle => 'उत्पाद फ़ील्ड';

  @override
  String get productColumnsAliasNameLabel => 'उपनाम';

  @override
  String get productColumnsAliasNameSubtitle =>
      'PDF/प्रिंटिंग के लिए स्थानीय-भाषा प्रदर्शन नाम।';

  @override
  String get productColumnsTaxRateLabel => 'कर दर';

  @override
  String get productColumnsTaxRateSubtitle => 'प्रति-उत्पाद कर प्रतिशत।';

  @override
  String get productColumnsHsnSacLabel => 'HSN/SAC';

  @override
  String get productColumnsHsnSacSubtitle => 'HSN या SAC कोड फ़ील्ड।';

  @override
  String get productColumnsDescriptionLabel => 'विवरण';

  @override
  String get productColumnsDescriptionSubtitle => 'स्वतंत्र-पाठ उत्पाद विवरण।';

  @override
  String get productColumnsPurchasePriceLabel => 'खरीद मूल्य';

  @override
  String get productColumnsPurchasePriceSubtitle =>
      'मार्जिन ट्रैकिंग के लिए लागत मूल्य।';

  @override
  String get productColumnsPurchasePriceAdminOnlyLabel =>
      'खरीद मूल्य: केवल एडमिन';

  @override
  String get productColumnsPurchasePriceAdminOnlySubtitle =>
      'गैर-एडमिन उपयोगकर्ताओं से खरीद मूल्य, लाभ और स्टॉक मूल्य छिपाएँ।';

  @override
  String get productColumnsStockEditAdminOnlyLabel =>
      'स्टॉक संपादन: केवल एडमिन';

  @override
  String get productColumnsStockEditAdminOnlySubtitle =>
      'गैर-एडमिन उपयोगकर्ता स्टॉक मात्रा सेट या बदल नहीं सकते, न ही CSV से उत्पाद आयात कर सकते हैं।';

  @override
  String get productColumnsDefaultDiscountLabel => 'डिफ़ॉल्ट छूट';

  @override
  String get productColumnsDefaultDiscountSubtitle =>
      'इस उत्पाद को इनवॉइस में जोड़ते समय पूर्व-भरी छूट।';

  @override
  String get productColumnsUnitLabel => 'इकाई';

  @override
  String get productColumnsUnitSubtitle =>
      'माप की इकाई (पीस, किग्रा, घंटे...)।';

  @override
  String get productColumnsProductServiceTypeLabel => 'उत्पाद/सेवा प्रकार';

  @override
  String get productColumnsProductServiceTypeSubtitle =>
      'खंडित उत्पाद बनाम सेवा चयनकर्ता।';

  @override
  String get productColumnsMetadataLabel => 'उत्पाद मेटाडेटा';

  @override
  String get productColumnsMetadataSubtitle =>
      'भंडारण स्थान, कंटेनर/बैच संख्या, समाप्ति, निर्माण तिथि, आपूर्तिकर्ता, SKU, नोट्स।';

  @override
  String get productColumnsMetaStorageLocationLabel => 'भंडारण स्थान';

  @override
  String get productColumnsMetaContainerNumberLabel => 'कंटेनर संख्या';

  @override
  String get productColumnsMetaBatchNumberLabel => 'बैच संख्या';

  @override
  String get productColumnsMetaExpiryDateLabel => 'समाप्ति तिथि';

  @override
  String get productColumnsMetaManufactureDateLabel => 'निर्माण तिथि';

  @override
  String get productColumnsMetaManufactureNameLabel => 'Manufacturer Name';

  @override
  String get productColumnsMetaSupplierNameLabel => 'आपूर्तिकर्ता नाम';

  @override
  String get productColumnsMetaSkuCodeLabel => 'SKU कोड';

  @override
  String get productColumnsMetaNotesLabel => 'नोट्स';

  @override
  String get productColumnsMetaMrpLabel => 'एमआरपी';

  @override
  String get productColumnsExtraCostLabel => 'अतिरिक्त लागत';

  @override
  String get productColumnsExtraCostSubtitle =>
      'इनवॉइस लाइन आइटम पर वैकल्पिक फ्लैट अतिरिक्त शुल्क।';

  @override
  String get settingsOptionsComingSoonMessage => 'विकल्प जल्द आ रहे हैं...';

  @override
  String get settingsNavCompanyInfoLabel => 'कंपनी जानकारी';

  @override
  String get settingsNavCompaniesLabel => 'कंपनियाँ';

  @override
  String get settingsNavTeamLabel => 'टीम';

  @override
  String get settingsNavBackupLabel => 'बैकअप';

  @override
  String get settingsNavUsersLabel => 'उपयोगकर्ता';

  @override
  String get settingsNavProductDetailsLabel => 'उत्पाद विवरण';

  @override
  String get settingsNavCustomerDetailsLabel => 'Customer Details';

  @override
  String get customerDetailsScreenTitle => 'Customize Customer Details';

  @override
  String get customerDetailsSavedMessage => 'Customer details saved.';

  @override
  String get settingsNavCustomizeLabel => 'कस्टमाइज़ करें';

  @override
  String get settingsNavAccessibilityLabel => 'सुगम्यता';

  @override
  String get settingsNavSoftwareInfoLabel => 'सॉफ़्टवेयर जानकारी';

  @override
  String get companyMgmtTitle => 'कंपनियाँ प्रबंधित करें';

  @override
  String get companyMgmtActiveBadge => 'सक्रिय';

  @override
  String get companyMgmtSwitchButton => 'स्विच करें';

  @override
  String get companyMgmtSwitchConfirmTitle => 'कंपनी स्विच करें?';

  @override
  String companyMgmtSwitchConfirmBody(String name) {
    return '\"$name\" पर स्विच करने के लिए Invoiso पुनः आरंभ होगा।';
  }

  @override
  String get companyMgmtNewCompanyButton => '+ नई कंपनी';

  @override
  String get companyMgmtNewCompanyTitle => 'नई कंपनी';

  @override
  String get companyMgmtAdminAccountSectionLabel => 'एडमिन खाता';

  @override
  String get companyMgmtCreateButton => 'बनाएं';

  @override
  String get companyMgmtDeleteButton => 'यह कंपनी हटाएं';

  @override
  String companyMgmtDeleteConfirmTitle(String name) {
    return '\"$name\" हटाएं?';
  }

  @override
  String get companyMgmtDeleteConfirmBody =>
      'इससे इस कंपनी का सारा डेटा स्थायी रूप से हट जाएगा और इसे पूर्ववत नहीं किया जा सकता। पुष्टि के लिए कंपनी का नाम टाइप करें।';

  @override
  String get companyMgmtRenameTooltip => 'नाम बदलें';

  @override
  String get companyMgmtRenameTitle => 'कंपनी का नाम बदलें';

  @override
  String get companyMgmtNameTakenMessage => 'इस नाम की कंपनी पहले से मौजूद है';

  @override
  String companyMgmtSwitchErrorMessage(String error) {
    return 'कंपनी स्विच करने में विफल: $error';
  }

  @override
  String get companyMgmtSwitchRestartTitle => 'कंपनी स्विच हो गई';

  @override
  String get companyMgmtSwitchRestartBody =>
      'कंपनी स्विच पूरा करने के लिए Invoiso को पुनः आरंभ करना होगा। कृपया एप्लिकेशन बंद करके फिर से खोलें।';

  @override
  String get companyMgmtCreateRestartTitle => 'कंपनी बन गई';

  @override
  String get companyMgmtCreateRestartBody =>
      'आपकी नई कंपनी तैयार है। जारी रखने के लिए कृपया एप्लिकेशन बंद करके फिर से खोलें।';

  @override
  String get companyMgmtDeletedMessage => 'कंपनी हटा दी गई';

  @override
  String get companyMgmtDeleteRestartTitle => 'कंपनी हटा दी गई';

  @override
  String get companyMgmtDeleteRestartBody =>
      'कंपनी हटा दी गई और Invoiso दूसरी कंपनी में स्विच हो गया। जारी रखने के लिए कृपया एप्लिकेशन बंद करके फिर से खोलें।';

  @override
  String get companyMgmtOnlyCompanyTooltip =>
      'इसे हटाने से पहले आपके पास कम से कम एक और कंपनी होनी चाहिए';

  @override
  String get companyMgmtHeading => 'कंपनियाँ';

  @override
  String get companyMgmtSubtitle =>
      'हर कंपनी अपने इनवॉइस, ग्राहक, स्टॉक और सेटिंग्स अलग से रखती है।';

  @override
  String get companyMgmtPickTitle => 'कंपनी चुनें';

  @override
  String get companyMgmtPickSubtitle =>
      'जिस कंपनी में साइन इन करना है उसे चुनें। हर कंपनी के अपने उपयोगकर्ता और डेटा होते हैं।';

  @override
  String get companyMgmtSignedInTo => 'साइन इन है';

  @override
  String get companyMgmtOtherCompanies => 'अन्य कंपनियाँ';

  @override
  String get companyMgmtAddAnother => 'एक और कंपनी जोड़ें';

  @override
  String companyMgmtCreatedOn(String date) {
    return '$date को बनाई गई';
  }

  @override
  String get companyMgmtSwitchSignsOutNote =>
      'कंपनी बदलने या नई बनाने पर आप साइन आउट हो जाते हैं और लॉगिन स्क्रीन पर लौट आते हैं।';

  @override
  String get companyMgmtSelected => 'चयनित';

  @override
  String companyMgmtReadyToSignIn(String name) {
    return '$name में साइन इन के लिए तैयार';
  }

  @override
  String get companyMgmtContinueToSignIn => 'साइन इन जारी रखें';

  @override
  String get companyMgmtRenameDeleteHint =>
      'नाम बदलने या हटाने के लिए कंपनी के एडमिन के रूप में साइन इन करें।';

  @override
  String get loginCompanyGearTooltip => 'कंपनियाँ प्रबंधित करें';

  @override
  String get loginCompanySelectorLabel => 'कंपनी';

  @override
  String get customizationEyebrowLabel => 'कस्टमाइज़ेशन';

  @override
  String get customizationHeadline => 'आपके व्यवसाय के लिए अनुकूलित';

  @override
  String get customizationSubtitle =>
      'जो चाहिए वह चुनें और अनुरोध भेजें। हम 24 घंटे के भीतर संपर्क करेंगे।';

  @override
  String get customizationRecommendedBadge => 'अनुशंसित';

  @override
  String customizationDeliveryLabel(String delivery) {
    return 'डिलीवरी: $delivery';
  }

  @override
  String get customizationRequestButton => 'अनुरोध करें';

  @override
  String get customizationFormOpenErrorMessage =>
      'फॉर्म नहीं खुल सका। कृपया अपने ब्राउज़र में forms.gle/LyX6Z2kBNR2BpwVu7 खोलें।';

  @override
  String get customizationDisclaimerMessage =>
      'कीमतें सांकेतिक हैं। जटिलता के आधार पर अंतिम कोट भिन्न हो सकता है। दायरे पर सहमति के बाद भुगतान लिया जाता है।';

  @override
  String get customizationPdfTemplateTitle => 'कस्टम PDF टेम्पलेट';

  @override
  String get customizationPdfTemplateDescription =>
      'अपने ब्रांड से मेल खाता इनवॉइस टेम्पलेट पाएं — आपके रंग, फ़ॉन्ट, लोगो प्लेसमेंट और लेआउट।';

  @override
  String get customizationPdfTemplateDelivery => '2–5 दिन';

  @override
  String get customizationCustomFieldsTitle => 'कस्टम फ़ील्ड्स';

  @override
  String get customizationCustomFieldsDescription =>
      'अपने इनवॉइस पर अतिरिक्त फ़ील्ड चाहिए? (PO नंबर, प्रोजेक्ट कोड, विभाग, आदि) हम आपके लिए जोड़ देंगे।';

  @override
  String get customizationCustomFieldsDelivery => '1–3 दिन';

  @override
  String get customizationWhiteLabelTitle => 'व्हाइट-लेबल / ब्रांडिंग हटाएं';

  @override
  String get customizationWhiteLabelDescription =>
      'ऐप और PDF आउटपुट से सारी Invoiso ब्रांडिंग हटाएं, और इसे अपनी कंपनी की पहचान से बदलें।';

  @override
  String get customizationWhiteLabelDelivery => '3–6 दिन';

  @override
  String get customizationIndustryBuildTitle => 'उद्योग-विशिष्ट निर्माण';

  @override
  String get customizationIndustryBuildDescription =>
      'अपने उद्योग के लिए अनुकूलित संस्करण चाहिए? (निर्माण, परामर्श, खुदरा, आदि) हम आपकी ज़रूरत के अनुसार वर्कफ़्लो कस्टमाइज़ करेंगे।';

  @override
  String get customizationIndustryBuildDelivery => '5–10 दिन';

  @override
  String get accessibilityCreateInvoiceLayoutSectionTitle =>
      'नया इनवॉइस बनाएँ पृष्ठ लेआउट';

  @override
  String get accessibilityClassicLayoutLabel => 'क्लासिक लेआउट';

  @override
  String get accessibilityNewLayoutLabel => 'नया लेआउट';

  @override
  String get accessibilityLayoutDescription =>
      'कौन सा \"नया इनवॉइस\" स्क्रीन डिज़ाइन उपयोग करना है चुनें।';

  @override
  String get accessibilityShortcutsSubtitle =>
      'माउस छुए बिना इनवॉइस बनाना तेज़ करें।';

  @override
  String paymentDialogInvoiceRefLabel(String number, String customer) {
    return '#$number — $customer';
  }

  @override
  String get paymentDialogInvoiceTotalLabel => 'इनवॉइस कुल';

  @override
  String get paymentDialogAmountPaidLabel => 'भुगतान की गई राशि';

  @override
  String get paymentDialogHistoryTitle => 'भुगतान इतिहास';

  @override
  String get paymentDialogNoPaymentsMessage =>
      'अभी तक कोई भुगतान दर्ज नहीं किया गया';

  @override
  String get paymentDialogFullyPaidExclaimMessage =>
      'इनवॉइस पूरी तरह भुगतान हो गया!';

  @override
  String get paymentDialogFullyPaidBannerLabel =>
      'इनवॉइस पूरी तरह भुगतान हो गया';

  @override
  String paymentDialogRecordedMessage(String symbol, String amount) {
    return 'भुगतान दर्ज किया गया। बकाया: $symbol $amount';
  }

  @override
  String paymentDialogRecordFailedMessage(String error) {
    return 'भुगतान दर्ज करने में विफल: $error';
  }

  @override
  String get paymentWriteOffAction => 'बट्टे खाते डालें';

  @override
  String get paymentWriteOffTitle => 'बकाया बट्टे खाते डालें';

  @override
  String paymentWriteOffBody(String amount) {
    return '$amount डूबत ऋण के रूप में बंद हो जाएगा — प्राप्त नहीं। बिल और उसके भुगतान बने रहेंगे, और आप बाद में इसे रद्द कर सकते हैं।';
  }

  @override
  String get paymentWriteOffReasonLabel => 'कारण (वैकल्पिक)';

  @override
  String get paymentWrittenOffLabel => 'बट्टे खाते में';

  @override
  String get paymentPartlyWrittenOffLabel => 'आंशिक बट्टे खाते में';

  @override
  String get paymentCancelWriteOffAction => 'बट्टा खाता रद्द करें';

  @override
  String paymentCancelWriteOffBody(String amount) {
    return '$amount फिर से बकाया हो जाएगा।';
  }

  @override
  String get paymentWriteOffDoneMessage => 'बकाया बट्टे खाते में डाला गया';

  @override
  String get paymentDialogDeleteTitle => 'भुगतान हटाएं';

  @override
  String paymentDialogDeleteConfirmBody(String receiptNumber) {
    return 'रसीद $receiptNumber हटाएं?\n\nइसे वापस नहीं लिया जा सकता।';
  }

  @override
  String get paymentDialogNewPaymentTitle => 'नया भुगतान';

  @override
  String paymentDialogAmountFieldLabel(String symbol) {
    return 'राशि ($symbol)';
  }

  @override
  String paymentDialogMaxHelperText(String symbol, String amount) {
    return 'अधिकतम: $symbol $amount';
  }

  @override
  String get paymentDialogInvalidAmountError => 'मान्य राशि दर्ज करें';

  @override
  String get paymentDialogExceedsOutstandingError => 'बकाया राशि से अधिक है';

  @override
  String get paymentDialogMethodFieldLabel => 'भुगतान विधि';

  @override
  String get paymentDialogSelectMethodHint => 'विधि चुनें';

  @override
  String get paymentDialogTaxCoveredLabel => 'कर शामिल';

  @override
  String get paymentDialogAutoCalculatedHelper => 'स्वतः गणना की गई';

  @override
  String get paymentDialogNotesFieldLabel => 'संदर्भ / टिप्पणी (वैकल्पिक)';

  @override
  String get paymentDialogNotesHint => 'जैसे: चेक नंबर, लेनदेन आईडी...';

  @override
  String get paymentDialogReceiptColLabel => 'रसीद #';

  @override
  String get paymentDialogMethodColLabel => 'विधि';

  @override
  String get paymentDialogDownloadReceiptTooltip => 'रसीद डाउनलोड करें';

  @override
  String get paymentDialogDeletePaymentTooltip => 'भुगतान हटाएं';

  @override
  String get paymentMethodCash => 'नकद';

  @override
  String get paymentMethodBankTransfer => 'बैंक ट्रांसफर';

  @override
  String get paymentMethodCheck => 'चेक';

  @override
  String get paymentMethodOnline => 'ऑनलाइन';

  @override
  String get paymentMethodUpi => 'UPI';

  @override
  String get paymentMethodCard => 'कार्ड';

  @override
  String get paymentMethodOther => 'अन्य';

  @override
  String get accessibilityOptionalFeaturesSectionTitle => 'वैकल्पिक सुविधाएँ';

  @override
  String get accessibilityCashExchangeLabel => 'नकद / UPI विनिमय सेवा';

  @override
  String get accessibilityCashExchangeSubtitle =>
      'नया इनवॉइस के बाद नकद विनिमय सेवाएँ मेनू जोड़ता है, जिससे UPI ↔ नकद विनिमय, सेवा शुल्क और नकद लेन-देन दर्ज कर सकें, नकद और UPI/बैंक शेष के साथ।';

  @override
  String get accessibilityReportsAdminOnlyLabel => 'रिपोर्ट: केवल एडमिन';

  @override
  String get accessibilityReportsAdminOnlySubtitle =>
      'गैर-एडमिन उपयोगकर्ताओं से रिपोर्ट मेनू छिपाएँ।';

  @override
  String get accessibilityAttachmentsLabel => 'इनवॉइस अटैचमेंट';

  @override
  String get accessibilityAttachmentsSubtitle =>
      'इनवॉइस में फ़ोटो जोड़ने के लिए इनवॉइस फ़ॉर्म और इनवॉइस सूची में अटैचमेंट विकल्प दिखाता है।';

  @override
  String get accessibilityPurchaseBillsAdminOnlyLabel =>
      'Purchase Bills & Suppliers: Admins Only';

  @override
  String get accessibilityPurchaseBillsAdminOnlySubtitle =>
      'Hides the Purchase Bills and Suppliers menus from non-admin users.';

  @override
  String get cashExchangeCashLabel => 'नकद';

  @override
  String get cashExchangeUpiBankLabel => 'UPI/बैंक';

  @override
  String get cashExchangeTotalLabel => 'कुल शेष';

  @override
  String get cashExchangeIncomeTodayLabel => 'सेवा आय (आज)';

  @override
  String get cashExchangeIncomeMonthLabel => 'सेवा आय (इस माह)';

  @override
  String get reportsServiceIncomeLabel => 'सेवा आय';

  @override
  String get reportsTxnsLabel => 'लेन-देन';

  @override
  String get reportsInvoiceProfitLabel => 'इनवॉइस लाभ';

  @override
  String get reportsTransactionsLabel => 'लेन-देन';

  @override
  String get reportsCashExchangeTypeLabel => 'नकद विनिमय';

  @override
  String get reportsCountColumnLabel => 'संख्या';

  @override
  String get cashExchangeExpensesMonthLabel => 'खर्च (इस माह)';

  @override
  String get cashExchangeSetupTitle => 'प्रारंभिक शेष सेट करें';

  @override
  String get cashExchangeSetupMessage =>
      'इस तारीख को आपके पास मौजूद नकद और UPI/बैंक राशि दर्ज करें। इस तारीख से इनवॉइस भुगतान शेष में जुड़ते हैं।';

  @override
  String get cashExchangeSetupAdminOnlyMessage =>
      'प्रारंभिक शेष सेट करने के लिए एडमिन से कहें।';

  @override
  String get cashExchangeUpiToCash => 'UPI → नकद';

  @override
  String get cashExchangeCashToUpi => 'नकद → UPI';

  @override
  String get cashExchangeExpense => 'खर्च';

  @override
  String get cashExchangeWithdrawal => 'निकासी';

  @override
  String get cashExchangeBankDeposit => 'बैंक जमा';

  @override
  String get cashExchangeOpeningBalance => 'प्रारंभिक शेष';

  @override
  String get cashExchangeAdjustment => 'समायोजन';

  @override
  String get cashExchangeInvoicePayment => 'इनवॉइस भुगतान';

  @override
  String get cashExchangeAmountLabel => 'राशि';

  @override
  String get cashExchangeFeeLabel => 'सेवा शुल्क';

  @override
  String get cashExchangeFeePaidByLabel => 'सेवा शुल्क भुगतान माध्यम';

  @override
  String get cashExchangeFromAccountLabel => 'भुगतान खाता';

  @override
  String get cashExchangeCustomerNameLabel => 'ग्राहक का नाम (वैकल्पिक)';

  @override
  String get cashExchangeCustomerSearchHint => 'ग्राहक खोजें या नया नाम लिखें';

  @override
  String get cashExchangeCustomerPhoneLabel => 'फ़ोन (वैकल्पिक)';

  @override
  String get cashExchangeNotesLabel => 'नोट्स (वैकल्पिक)';

  @override
  String get cashExchangeDateTimeLabel => 'तारीख और समय';

  @override
  String get cashExchangeDateLabel => 'तारीख';

  @override
  String get cashExchangeCashDeltaLabel => 'नकद बदलाव (+ / −)';

  @override
  String get cashExchangeUpiDeltaLabel => 'UPI/बैंक बदलाव (+ / −)';

  @override
  String get cashExchangeDeleteTitle => 'प्रविष्टि हटाएँ';

  @override
  String get cashExchangeDeleteMessage =>
      'यह प्रविष्टि हटाएँ? शेष दोबारा गणना किया जाएगा।';

  @override
  String get cashExchangeEditTitle => 'प्रविष्टि संपादित करें';

  @override
  String get cashExchangeEdited => 'संपादित';

  @override
  String get cashExchangeHistoryTitle => 'परिवर्तन इतिहास';

  @override
  String get cashExchangeHistoryCurrent => 'वर्तमान';

  @override
  String cashExchangeHistoryEdited(String user, String date) {
    return '$user द्वारा संपादित · $date';
  }

  @override
  String cashExchangeHistoryDeleted(String user, String date) {
    return '$user द्वारा हटाया गया · $date';
  }

  @override
  String get cashExchangeChangeLog => 'परिवर्तन लॉग';

  @override
  String get cashExchangeDeleted => 'हटाया गया';

  @override
  String get cashExchangeNoChanges => 'कोई परिवर्तन दर्ज नहीं।';

  @override
  String get cashExchangeChangeFailed =>
      'यह प्रविष्टि अब बदली नहीं जा सकती। हो सकता है यह हटा दी गई हो, या 24 घंटे की संपादन अवधि समाप्त हो गई हो।';

  @override
  String get cashExchangeEmpty => 'इस अवधि में कोई प्रविष्टि नहीं।';

  @override
  String get cashExchangePeriodToday => 'आज';

  @override
  String get cashExchangePeriodMonth => 'इस माह';

  @override
  String get cashExchangePeriodAll => 'सभी समय';

  @override
  String get cashExchangePeriodCustom => 'कस्टम तारीख';

  @override
  String get cashExchangeShowingLabel => 'दिखा रहे हैं';

  @override
  String get cashExchangeChangeDates => 'तारीखें बदलें';

  @override
  String get cashExchangeClosingBalance => 'अंतिम शेष';

  @override
  String get cashExchangeShowBalances => 'शेष दिखाएँ';

  @override
  String get cashExchangeHideBalances => 'शेष छिपाएँ';

  @override
  String get cashExchangeAllTypes => 'सभी प्रकार';

  @override
  String cashExchangeSummaryUpiToCash(
      String amount, String fee, String method) {
    return 'ग्राहक UPI/बैंक से $amount भेजता है • आप $amount नकद देते हैं • शुल्क $fee $method से';
  }

  @override
  String cashExchangeSummaryCashToUpi(
      String amount, String fee, String method) {
    return 'ग्राहक $amount नकद देता है • आप UPI/बैंक से $amount भेजते हैं • शुल्क $fee $method से';
  }

  @override
  String cashExchangeLowBalanceWarning(String balance, String account) {
    return '$account में केवल $balance उपलब्ध है।';
  }

  @override
  String get customerInfoButtonTooltip => 'संपर्क विवरण देखें';

  @override
  String get customerInfoButtonNoContactMessage =>
      'कोई संपर्क विवरण उपलब्ध नहीं है।';

  @override
  String get updateDialogTitle => 'अपडेट उपलब्ध है';

  @override
  String get updateDialogBodyMessage =>
      'invoiso का नया संस्करण उपलब्ध है। नवीनतम रिलीज़ पाने के लिए डाउनलोड पेज पर जाएं।';

  @override
  String get pageSizeA4Label => 'मानक A4';

  @override
  String get pageSizeA5Label => 'मानक A5';

  @override
  String get pageSizeA6Label => 'मानक A6';

  @override
  String get pageSizeThermal80Label => 'थर्मल पेपर 80mm';

  @override
  String get pageSizeThermal58Label => 'थर्मल पेपर 58mm';

  @override
  String get dateFormatDdmmyyyyLabel => 'DD/MM/YYYY  (उदा. 15/04/2026)';

  @override
  String get dateFormatMmddyyyyLabel => 'MM/DD/YYYY  (उदा. 04/15/2026)';

  @override
  String get dateFormatDdMmmyyyyLabel => 'DD MMM YYYY  (उदा. 15 Apr 2026)';

  @override
  String get dateFormatYyyymmddLabel => 'YYYY-MM-DD  (उदा. 2026-04-15)';

  @override
  String get sizeXSmallLabel => 'बहुत छोटा';

  @override
  String get sizeSmallLabel => 'छोटा';

  @override
  String get sizeMediumLabel => 'मध्यम';

  @override
  String get sizeLargeLabel => 'बड़ा';

  @override
  String get sizeXLargeLabel => 'बहुत बड़ा';

  @override
  String get shortcutNewInvoiceDescription =>
      'नया इनवॉइस (डैशबोर्ड से) / फ़ॉर्म रीसेट करें (इनवॉइस बनाएं में)';

  @override
  String get shortcutSaveInvoiceDescription => 'इनवॉइस सहेजें / बनाएं';

  @override
  String get shortcutAddProductDescription => 'इनवॉइस में उत्पाद जोड़ें';

  @override
  String get shortcutAddCustomItemDescription => 'कस्टम आइटम जोड़ें';

  @override
  String get shortcutPreviewPdfDescription => 'इनवॉइस PDF पूर्वावलोकन करें';

  @override
  String get shortcutPrintPdfDescription => 'इनवॉइस PDF जनरेट/प्रिंट करें';

  @override
  String supplierMgmtLoadErrorMessage(String error) {
    return 'आपूर्तिकर्ता लोड करने में विफल: $error';
  }

  @override
  String get supplierMgmtAddedMessage => 'आपूर्तिकर्ता सफलतापूर्वक जोड़ा गया!';

  @override
  String get supplierMgmtUpdatedMessage =>
      'आपूर्तिकर्ता सफलतापूर्वक अपडेट किया गया!';

  @override
  String supplierMgmtSaveErrorMessage(String error) {
    return 'आपूर्तिकर्ता सहेजने में त्रुटि: $error';
  }

  @override
  String supplierMgmtOutstandingLabel(String amount) {
    return 'बकाया: $amount';
  }

  @override
  String supplierMgmtMoveToTrashBody(String name) {
    return '\"$name\" को ट्रैश में ले जाएँ? मौजूदा खरीद बिल आपूर्तिकर्ता का सहेजा हुआ नाम दिखाते रहेंगे।';
  }

  @override
  String get supplierMgmtMovedToTrashMessage =>
      'आपूर्तिकर्ता ट्रैश में ले जाया गया।';

  @override
  String get supplierMgmtRestoredMessage =>
      'आपूर्तिकर्ता पुनर्स्थापित किया गया।';

  @override
  String get supplierMgmtAddSupplierButton => 'आपूर्तिकर्ता जोड़ें';

  @override
  String get supplierMgmtTitle => 'आपूर्तिकर्ता';

  @override
  String get supplierMgmtSubtitle =>
      'उन आपूर्तिकर्ताओं को प्रबंधित करें जिनसे आप स्टॉक खरीदते हैं';

  @override
  String get supplierMgmtSearchHint =>
      'नाम, फ़ोन, या GSTIN से आपूर्तिकर्ता खोजें...';

  @override
  String get supplierMgmtColSupplier => 'आपूर्तिकर्ता';

  @override
  String get supplierMgmtColGstin => 'GSTIN';

  @override
  String supplierMgmtTotalCountLabel(int count) {
    return 'कुल: $count';
  }

  @override
  String get supplierMgmtNoSuppliersYetMessage =>
      'अभी तक कोई आपूर्तिकर्ता नहीं';

  @override
  String get supplierMgmtNoSuppliersMatchMessage =>
      'आपकी खोज से कोई आपूर्तिकर्ता मेल नहीं खाता';

  @override
  String get supplierMgmtAddNewTitle => 'नया आपूर्तिकर्ता जोड़ें';

  @override
  String get supplierMgmtEditTitle => 'आपूर्तिकर्ता संपादित करें';

  @override
  String get supplierMgmtSaveChangesButton => 'परिवर्तन सहेजें';

  @override
  String get supplierMgmtTaxVatNumberLabel => 'टैक्स/वैट नंबर (GSTIN)';

  @override
  String purchaseBillMgmtLoadErrorMessage(String error) {
    return 'खरीद बिल लोड करने में विफल: $error';
  }

  @override
  String get purchaseBillMgmtAlreadyFullyPaidMessage =>
      'यह बिल पहले ही पूरी तरह भुगतान किया जा चुका है।';

  @override
  String purchaseBillMgmtMoveToTrashBody(String billNumber) {
    return '\"$billNumber\" बिल को ट्रैश में ले जाएँ? स्टॉक वापस समायोजित हो जाएगा।';
  }

  @override
  String get purchaseBillMgmtMovedToTrashMessage =>
      'खरीद बिल ट्रैश में ले जाया गया।';

  @override
  String get purchaseBillMgmtRestoredMessage =>
      'खरीद बिल पुनर्स्थापित किया गया।';

  @override
  String get purchaseBillMgmtSortByTitle => 'इसके अनुसार क्रमबद्ध करें';

  @override
  String get purchaseBillMgmtSortDateNewest => 'तारीख (नवीनतम पहले)';

  @override
  String get purchaseBillMgmtSortDateOldest => 'तारीख (सबसे पुराना पहले)';

  @override
  String get purchaseBillMgmtSortSupplierAZ => 'आपूर्तिकर्ता (A-Z)';

  @override
  String get purchaseBillMgmtSortSupplierZA => 'आपूर्तिकर्ता (Z-A)';

  @override
  String get purchaseBillMgmtSortAmountHighest => 'राशि (सर्वाधिक पहले)';

  @override
  String get purchaseBillMgmtSortAmountLowest => 'राशि (न्यूनतम पहले)';

  @override
  String get purchaseBillMgmtFilterTitle => 'खरीद बिल फ़िल्टर करें';

  @override
  String get purchaseBillMgmtPaymentStatusLabel => 'भुगतान स्थिति';

  @override
  String get purchaseBillMgmtSearchHint =>
      'बिल नंबर या आपूर्तिकर्ता से खोजें...';

  @override
  String get purchaseBillMgmtNewBillButton => 'नया खरीद बिल';

  @override
  String get purchaseBillMgmtColBill => 'बिल';

  @override
  String get purchaseBillMgmtColBalance => 'शेष';

  @override
  String purchaseBillMgmtTotalCountLabel(int count) {
    return 'कुल: $count';
  }

  @override
  String get purchaseBillMgmtNoBillsFoundTitle => 'कोई खरीद बिल नहीं मिला';

  @override
  String get purchaseBillMgmtCreateFirstMessage =>
      'शुरू करने के लिए अपना पहला खरीद बिल बनाएँ';

  @override
  String get purchaseBillMgmtTryAdjustingMessage =>
      'अपनी खोज या फ़िल्टर समायोजित करके देखें';

  @override
  String get purchaseBillMgmtTitle => 'खरीद बिल';

  @override
  String get purchaseBillMgmtUnknownSupplierLabel => 'अज्ञात आपूर्तिकर्ता';

  @override
  String get purchaseBillMgmtNotesSectionLabel => 'नोट्स';

  @override
  String get purchaseBillMgmtItemsSectionLabel => 'आइटम';

  @override
  String get purchaseBillMgmtGrandTotalLabel => 'कुल योग';

  @override
  String get purchaseBillMgmtBillDetailsTitle => 'बिल विवरण';

  @override
  String get purchaseBillMgmtExistingSupplierLabel => 'मौजूदा आपूर्तिकर्ता';

  @override
  String get purchaseBillMgmtWalkInSupplierLabel => 'वॉक-इन आपूर्तिकर्ता';

  @override
  String get purchaseBillMgmtSupplierRequiredLabel => 'आपूर्तिकर्ता *';

  @override
  String get purchaseBillMgmtBillNumberOptionalLabel => 'बिल नंबर (वैकल्पिक)';

  @override
  String get purchaseBillMgmtAutoGenerateHint => 'स्वतः जनरेट करें';

  @override
  String get purchaseBillMgmtBillDateRequiredLabel => 'बिल तिथि *';

  @override
  String get purchaseBillMgmtPickDateTooltip => 'तारीख चुनें';

  @override
  String get purchaseBillMgmtAddAnyNotesHint => 'कोई नोट जोड़ें';

  @override
  String get purchaseBillMgmtAttachmentOptionalLabel => 'अटैचमेंट (वैकल्पिक)';

  @override
  String get purchaseBillMgmtAttachFileHint => 'फ़ाइल संलग्न करें';

  @override
  String get purchaseBillMgmtBrowseTooltip => 'ब्राउज़ करें';

  @override
  String get purchaseBillMgmtSelectSupplierMessage =>
      'कृपया एक आपूर्तिकर्ता चुनें या वॉक-इन पर स्विच करें।';

  @override
  String get purchaseBillMgmtEnterSupplierNameMessage =>
      'कृपया आपूर्तिकर्ता का नाम दर्ज करें।';

  @override
  String get purchaseBillMgmtAddAtLeastOneItemMessage =>
      'कम से कम एक आइटम जोड़ें।';

  @override
  String get purchaseBillMgmtUpdatedMessage => 'खरीद बिल अपडेट किया गया!';

  @override
  String get purchaseBillMgmtCreatedMessage => 'खरीद बिल बनाया गया!';

  @override
  String get purchaseBillMgmtDraftSavedMessage =>
      'ड्राफ़्ट सहेजा गया — स्टॉक अपडेट नहीं हुआ';

  @override
  String purchaseBillMgmtSaveErrorMessage(String error) {
    return 'खरीद बिल सहेजने में त्रुटि: $error';
  }

  @override
  String get purchaseBillMgmtEnterNameMessage => 'नाम दर्ज करें';

  @override
  String get purchaseBillMgmtAddCustomItemTitle => 'कस्टम आइटम जोड़ें';

  @override
  String get purchaseBillMgmtDescriptionOptionalLabel => 'विवरण (वैकल्पिक)';

  @override
  String get purchaseBillMgmtQuantityLabel => 'मात्रा';

  @override
  String get purchaseBillMgmtCostPerUnitLabel => 'प्रति यूनिट लागत';

  @override
  String get purchaseBillMgmtCostIncludesTaxLabel =>
      'प्रति यूनिट लागत में टैक्स शामिल है';

  @override
  String get purchaseBillMgmtDiscountPercentLabel => 'छूट %';

  @override
  String get purchaseBillMgmtSaleRateLabel => 'बिक्री दर (PTR)';

  @override
  String get purchaseBillMgmtBatchAutoTooltip => 'बैच नंबर बनाएँ';

  @override
  String get purchaseBillMgmtBatchRequiredMessage => 'बैच नंबर दर्ज करें';

  @override
  String get invoiceBatchPickerTitle => 'बैच चुनें';

  @override
  String invoiceBatchExpiredConfirm(String batch, String expiry) {
    return 'बैच $batch की समय-सीमा समाप्त ($expiry)। फिर भी बेचें?';
  }

  @override
  String invoiceBatchShortMessage(String batch, num stock, num qty) {
    return 'बैच $batch में $qty के लिए केवल $stock बचा है। बाकी को अगले बैचों में बाँटें (पहले जल्दी समाप्त होने वाला), या फिर भी जोड़ें?';
  }

  @override
  String get invoiceBatchSplitButton => 'बैचों में बाँटें';

  @override
  String get invoiceBatchChangeButton => 'बैच बदलें';

  @override
  String get productBatchesTitle => 'बैच';

  @override
  String get productBatchesAddButton => 'बैच जोड़ें';

  @override
  String get productBatchesEditTitle => 'बैच संपादित करें';

  @override
  String get productBatchesAdjustTitle => 'स्टॉक समायोजित करें';

  @override
  String get productBatchesNewStockLabel => 'नया स्टॉक';

  @override
  String get productBatchesReasonLabel => 'कारण (वैकल्पिक)';

  @override
  String get productBatchesOpeningStockLabel => 'शुरुआती स्टॉक';

  @override
  String get productBatchesNumberTakenMessage =>
      'इस उत्पाद में इस नंबर का बैच पहले से है';

  @override
  String get productBatchesTrackLabel => 'इस उत्पाद के बैच रखें';

  @override
  String get productBatchesEmptyMessage => 'अभी कोई बैच नहीं';

  @override
  String get productBatchesNegativeTooltip =>
      'शून्य से नीचे: इस बैच में जितना आया उससे ज़्यादा गया — जाँचें या स्टॉक समायोजित करें';

  @override
  String get productBatchesManagedHelper => 'बैचों का कुल — इसे बैच में बदलें';

  @override
  String get productBatchesMrpHelper =>
      'स्टॉक वाले सबसे पहले समाप्त होने वाले बैच से — यहाँ बदला नहीं जा सकता। 0 या खाली दिखे? बैच में उस बैच का MRP डालें।';

  @override
  String productBatchesFilterWithStock(int count) {
    return 'स्टॉक वाले ($count)';
  }

  @override
  String productBatchesFilterExpired(int count) {
    return 'समाप्त ($count)';
  }

  @override
  String productBatchesFilterAll(int count) {
    return 'सभी ($count)';
  }

  @override
  String get productBatchesSearchHint => 'बैच नंबर खोजें';

  @override
  String get productBatchesNoMatchMessage => 'कोई बैच मेल नहीं खाता।';

  @override
  String get productBatchesTrackOffTitle => 'इस उत्पाद के बैच रखना बंद करें?';

  @override
  String get productBatchesTrackOffBody =>
      'इसका स्टॉक एक संख्या बन जाएगा जिसे आप उत्पाद पर बदल सकते हैं। बैच बने रहेंगे; फिर से चालू करने पर अंतर OPENING में जाएगा।';

  @override
  String get productBatchesTrackOffButton => 'बैच रखना बंद करें';

  @override
  String get productBatchesNotTrackedMessage =>
      'इस उत्पाद के बैच नहीं रखे जाते — इसका स्टॉक एक संख्या है।';

  @override
  String get productBatchesTrackOnButton => 'बैच रखें';

  @override
  String get invoiceBatchNewButton => 'नया बैच';

  @override
  String get productMgmtExportBatchesButton => 'बैच निर्यात करें';

  @override
  String get productMgmtCsvBatchStockNote =>
      'मौजूदा बैच वाले उत्पादों का स्टॉक अनदेखा किया जाता है (यह बैच के अनुसार रखा जाता है); नए उत्पाद का स्टॉक उसका पहला बैच बनता है।';

  @override
  String get reportsInventoryValuationTab => 'मूल्यांकन';

  @override
  String get reportsNearExpiryTab => 'समाप्ति निकट';

  @override
  String get reportsBatchStockTab => 'बैच स्टॉक';

  @override
  String reportsExpiringWithinDaysLabel(int days) {
    return '$days दिनों में समाप्त';
  }

  @override
  String get reportsExpiredBatchesLabel => 'समाप्त';

  @override
  String reportsNearExpiryTitle(int days) {
    return '$days दिनों में समाप्त या समाप्त हो चुके बैच';
  }

  @override
  String reportsDaysOption(int days) {
    return '$days दिन';
  }

  @override
  String get reportsNoNearExpiryMessage =>
      'इस अवधि में कोई बैच समाप्त या समाप्ति के निकट नहीं है।';

  @override
  String get reportsBatchStockTitle => 'बैच के अनुसार स्टॉक';

  @override
  String get reportsNoBatchStockMessage => 'किसी बैच में स्टॉक नहीं है।';

  @override
  String get dashboardBatchExpiryTitle => 'बैच समाप्ति';

  @override
  String dashboardBatchesExpiringLabel(int count) {
    return '$count 30 दिनों में समाप्त';
  }

  @override
  String dashboardBatchesExpiredLabel(int count) {
    return '$count समाप्त';
  }

  @override
  String get purchaseBillMgmtEnterItemNameMessage => 'आइटम का नाम दर्ज करें';

  @override
  String get purchaseBillMgmtInvalidValueMessage => 'अमान्य';

  @override
  String get purchaseBillMgmtEditItemTitle => 'आइटम संपादित करें';

  @override
  String get purchaseBillMgmtEditItemTooltip => 'आइटम संपादित करें';

  @override
  String get purchaseBillMgmtRemoveItemTooltip => 'आइटम हटाएं';

  @override
  String get purchaseBillMgmtNoItemsAddedMessage =>
      'अभी तक कोई आइटम नहीं जोड़ा गया';

  @override
  String purchaseBillMgmtLastCostLabel(String amount) {
    return 'अंतिम लागत: $amount';
  }

  @override
  String get purchaseBillMgmtSearchProductsHint =>
      'जोड़ने के लिए उत्पाद खोजें...';

  @override
  String get purchaseBillMgmtCustomBadgeLabel => 'कस्टम';

  @override
  String get purchaseBillMgmtQtyDetailLabel => 'मात्रा';

  @override
  String get purchaseBillMgmtUnitCostDetailLabel => 'यूनिट लागत';

  @override
  String purchaseBillMgmtTaxInclusiveLabel(String rate) {
    return '$rate% सम्मिलित';
  }

  @override
  String get purchaseBillMgmtNetCostDetailLabel => 'शुद्ध लागत';

  @override
  String get purchaseBillMgmtEditPurchaseBillTitle => 'खरीद बिल संपादित करें';

  @override
  String get purchaseBillMgmtUpdateSubtitle => 'इस खरीद बिल को अपडेट करें';

  @override
  String get purchaseBillMgmtCreateSubtitle =>
      'अपने आपूर्तिकर्ता के लिए नया खरीद बिल बनाएँ';

  @override
  String get purchaseBillMgmtSaveDraftButton => 'ड्राफ्ट सहेजें';

  @override
  String get purchaseBillMgmtSavePurchaseBillButton => 'खरीद बिल सहेजें';

  @override
  String get purchaseBillMgmtSelectSupplierFromListMessage =>
      'सूची से एक आपूर्तिकर्ता चुनें';

  @override
  String get purchaseBillMgmtSearchSupplierHint => 'आपूर्तिकर्ता खोजें';

  @override
  String get purchaseBillMgmtColItem => 'आइटम';

  @override
  String get purchaseBillMgmtColCost => 'लागत';

  @override
  String get purchaseBillMgmtColTaxPercent => 'टैक्स %';

  @override
  String get purchaseBillMgmtPaymentRecordedMessage => 'भुगतान दर्ज किया गया।';

  @override
  String get invoiceSettingsMetadataColumnsGridClassicNote =>
      'Note: Metadata columns print on A4 PDF templates only (not A5/A6 or thermal receipts).';

  @override
  String get invoiceSettingsCustomFieldsPageSupportNote =>
      'Custom fields print on every PDF template except thermal receipts.';

  @override
  String get docTypeCreditNote => 'Credit Note';

  @override
  String get docTypeDebitNote => 'Debit Note';

  @override
  String returnScreenTitleReturnItems(String number) {
    return 'Return Items — $number';
  }

  @override
  String returnScreenTitleSalesReturn(String number) {
    return 'Credit Note (Sales Return) — $number';
  }

  @override
  String returnSelectedCount(int count, String amount) {
    return '$count items · $amount';
  }

  @override
  String get returnSearchHint => 'Search product or HSN';

  @override
  String get returnAllButton => 'Return all';

  @override
  String get returnOnlySelectedChip => 'Only selected';

  @override
  String get returnColProduct => 'Product';

  @override
  String get returnColSold => 'Sold';

  @override
  String get returnColReturned => 'Returned';

  @override
  String get returnColLeft => 'Left';

  @override
  String get returnColToStock => 'To stock';

  @override
  String get returnDetailsSection => 'Totals, reason & settlement';

  @override
  String get returnDiscardTitle => 'Discard this return?';

  @override
  String get returnDiscardBody => 'The quantities you entered will be lost.';

  @override
  String get returnVoidNoteTooltip => 'Void this note';

  @override
  String returnCustomerLabel(String name) {
    return 'Customer: $name';
  }

  @override
  String returnLineSold(String qty) {
    return 'Sold $qty';
  }

  @override
  String returnLineReturned(String qty) {
    return 'returned $qty';
  }

  @override
  String returnLineLeft(String qty) {
    return 'left $qty';
  }

  @override
  String get returnFieldReturn => 'Return';

  @override
  String get returnToStockTooltip => 'Return to stock';

  @override
  String get returnSubtotalLabel => 'Return subtotal';

  @override
  String get returnTotalLabel => 'Credit note total';

  @override
  String get returnReasonLabel => 'Reason';

  @override
  String get returnReasonNoteLabel => 'Reason note (optional)';

  @override
  String get returnReasonDamaged => 'Damaged / defective';

  @override
  String get returnReasonWrongItem => 'Wrong item delivered';

  @override
  String get returnReasonNotRequired => 'Not required';

  @override
  String get returnReasonQualityIssue => 'Quality issue';

  @override
  String get returnReasonOther => 'Other';

  @override
  String get returnReasonPriceRevision => 'Price revision';

  @override
  String get returnReasonGoodsReturned => 'Goods returned';

  @override
  String get returnReasonBillingCorrection => 'Billing correction';

  @override
  String get returnReasonGoodwill => 'Goodwill / discount';

  @override
  String get returnSettlementLabel => 'Settlement';

  @override
  String returnSettlementReduceInvoice(String amount) {
    return 'Reduce invoice balance (owes $amount)';
  }

  @override
  String get returnSettlementRefundNow => 'Refund now';

  @override
  String get returnSettlementRefundCash => 'Refund now (cash)';

  @override
  String get returnSettlementKeepCredit => 'Keep as customer credit';

  @override
  String get returnRefundMethodLabel => 'Refund method';

  @override
  String get returnValidationNoQty => 'Enter a quantity for at least one line.';

  @override
  String returnValidationMaxQty(String product, String qty) {
    return '$product: cannot return more than $qty.';
  }

  @override
  String returnCreatedMessage(String amount) {
    return 'Credit note created for $amount.';
  }

  @override
  String returnCreateError(String error) {
    return 'Could not create credit note: $error';
  }

  @override
  String get returnPrintVoucher => 'Refund voucher';

  @override
  String get returnsBannerTitle => 'New: Product returns';

  @override
  String get returnsBannerSubtitle =>
      'Use “Return Items” in an invoice\'s menu to take goods back, refund the customer or keep it as credit. Advanced Credit / Debit Notes can be turned on in Settings → Accessibility.';

  @override
  String get returnNotePdfTooltip => 'Note PDF';

  @override
  String get actionPrintRefundVoucher => 'Refund vouchers';

  @override
  String get returnNoRefundsMessage =>
      'No refunds recorded for this credit note';

  @override
  String get returnPickRefundTitle => 'Refund vouchers';

  @override
  String get returnCreateButton => 'Create';

  @override
  String get returnAgainstInvoiceLabel => 'Against invoice # (optional)';

  @override
  String get returnAgainstReceiptLabel => 'Against receipt #';

  @override
  String returnApplyCreditAction(String amount) {
    return 'Apply $amount credit';
  }

  @override
  String get returnCreditAppliedMessage => 'Customer credit applied.';

  @override
  String get returnNotesSectionTitle => 'Credit / Debit Notes';

  @override
  String returnCreditFromNote(String note, String amount) {
    return 'From Credit Note #$note: $amount';
  }

  @override
  String returnCreditFromNoteAgainst(
      String note, String invoice, String amount) {
    return 'From Credit Note #$note (against #$invoice): $amount';
  }

  @override
  String returnAgainstInvoiceShort(String number) {
    return 'Against #$number';
  }

  @override
  String returnAgainstInvoiceNotFound(String number) {
    return 'Invoice #$number not found for this customer';
  }

  @override
  String get returnPickInvoiceTitle => 'Select invoice';

  @override
  String get returnPickInvoiceSearchHint => 'Search invoice number';

  @override
  String get returnPickInvoiceEmpty => 'No invoices for this customer';

  @override
  String get returnSelectCustomerFirst => 'Select a customer first';

  @override
  String get productFormDuplicateTitle => 'Product already exists';

  @override
  String productFormDuplicateMessage(String name) {
    return 'A product named \"$name\" already exists. Create another one anyway?';
  }

  @override
  String get productFormCreateAnywayButton => 'Create anyway';

  @override
  String get supplierMgmtSaveCsvDialogTitle => 'Save suppliers CSV';

  @override
  String get supplierMgmtImportCsvTitle => 'Import suppliers from CSV';

  @override
  String supplierMgmtImportCsvHelp(int max) {
    return 'Columns: name (required), business_name, phone, email, address, gstin, notes.\n\nExisting suppliers are matched by GSTIN, phone or email. When updating them, a column missing from the file keeps the stored value. Maximum $max rows.';
  }

  @override
  String supplierMgmtImportSummary(int newCount, int matched) {
    return '$newCount new · $matched matching existing suppliers';
  }

  @override
  String get supplierMgmtUpdateMatchedLabel => 'Update matching suppliers';

  @override
  String supplierMgmtImportedMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Imported $count suppliers',
      one: 'Imported 1 supplier',
    );
    return '$_temp0';
  }

  @override
  String get productFormDuplicateSkuTitle => 'SKU already used';

  @override
  String productFormDuplicateSkuMessage(String sku, String name) {
    return 'SKU \"$sku\" is already used by \"$name\". Save anyway?';
  }

  @override
  String get productMgmtCsvDuplicateSkuLabel =>
      'Duplicate SKU codes (will still be imported)';

  @override
  String productMgmtCsvDuplicateSkuLine(
      String name, String sku, String others) {
    return '$name: SKU \"$sku\" also used by $others';
  }

  @override
  String get productFormNewProductButton => 'New product';

  @override
  String get productFormPurchaseStockHelper =>
      'Opening stock. Finalizing this purchase bill adds the purchased quantity on top.';

  @override
  String get invoiceDraftBadge => 'DRAFT';

  @override
  String get createInvoiceStockShortTitle => 'Not enough stock';

  @override
  String get createInvoiceStockShortMessage =>
      'Some items have less stock than this invoice needs:';

  @override
  String createInvoiceStockShortLine(
      String product, String available, String needed, String short) {
    return '$product: in stock $available, on invoice $needed (short by $short)';
  }

  @override
  String get createInvoiceStockShortFooter =>
      'If you save, stock will go below zero.';

  @override
  String get createInvoiceGoBackButton => 'Go back';

  @override
  String get createInvoiceSaveAnywayButton => 'Save anyway';

  @override
  String get createInvoiceSaveDraftButton => 'Save Draft';

  @override
  String get createInvoiceDraftSavedMessage => 'Draft saved';

  @override
  String createInvoiceFinalizeButton(String type) {
    return 'Finalize $type';
  }

  @override
  String createInvoiceFinalizedMessage(String type, String number) {
    return 'Finalized — $type #$number';
  }

  @override
  String get createInvoiceDraftPrintTooltip =>
      'Finalize the draft to get an invoice number before printing';

  @override
  String get createInvoiceLockedByCreditNotes =>
      'This invoice has credit notes, so customer, items, extra costs, discount and tax are locked. Void the credit notes to change them.';

  @override
  String returnNothingLeft(String number) {
    return 'Everything on invoice #$number has already been returned.';
  }

  @override
  String invoiceMgmtDebitNoteRestoreBlocked(String number) {
    return 'Invoice #$number is declined or in trash, so this note can\'t be restored.';
  }

  @override
  String invoiceMgmtHasCreditNotesMessage(String number) {
    return 'Invoice #$number has credit or debit notes. Void its credit notes and trash its debit notes first.';
  }

  @override
  String invoiceMgmtDeclineHasCreditNotesMessage(String number) {
    return 'Invoice #$number has credit or debit notes. Void its credit notes and trash its debit notes before declining.';
  }

  @override
  String invoiceMgmtHasDraftNotesMessage(String number) {
    return 'Invoice #$number has a draft credit or debit note. Finalize or trash it from the Credit Notes / Debit Notes tab first.';
  }

  @override
  String get createInvoiceFinalizeDateTitle => 'Use today\'s date?';

  @override
  String createInvoiceFinalizeDateMessage(String date) {
    return 'This draft is dated $date. Invoice numbers should follow date order, so finalizing usually takes today\'s date.';
  }

  @override
  String createInvoiceFinalizeKeepDateButton(String date) {
    return 'Keep $date';
  }

  @override
  String get createInvoiceFinalizeUseTodayButton => 'Use today';

  @override
  String get returnGstAgainstInvoiceWarning =>
      'GST: a note for a registered customer should reference the original invoice';

  @override
  String returnAgainstInvoiceFull(String number) {
    return 'Against Invoice #$number';
  }

  @override
  String returnAgainstReceiptFull(String number) {
    return 'Against Receipt #$number';
  }

  @override
  String get copyToClipboardTooltip => 'Copy';

  @override
  String copiedToClipboardMessage(String text) {
    return 'Copied: $text';
  }

  @override
  String get returnCopyInvoiceNumberTooltip => 'Copy invoice number';

  @override
  String get returnInvoiceNumberCopiedMessage => 'Invoice number copied';

  @override
  String get returnCopyNoteNumberTooltip => 'Copy note number';

  @override
  String get returnNoteNumberCopiedMessage => 'Note number copied';

  @override
  String returnBadgeCreditNote(String amount) {
    return 'CN −$amount';
  }

  @override
  String returnBadgeDebitNote(String amount) {
    return 'DN +$amount';
  }

  @override
  String get returnSettledCustomerCredit => 'Kept as customer credit';

  @override
  String get returnSettledRefund => 'Refunded';

  @override
  String get returnSettledReduceInvoice => 'Reduced this invoice\'s balance';

  @override
  String get returnApplyCreditToInvoiceLabel =>
      'Apply customer credit to this invoice';

  @override
  String returnCreditAvailableLabel(String amount) {
    return 'Credit available: $amount';
  }

  @override
  String get returnApplyCustomerCreditAction => 'Apply customer credit';

  @override
  String get returnNoCustomerCreditMessage =>
      'This customer has no credit available.';

  @override
  String returnApplyCreditConfirmBody(String amount, String number) {
    return 'Apply $amount of this customer\'s credit to $number?';
  }

  @override
  String returnCreditApplyErrorMessage(String error) {
    return 'Could not apply credit: $error';
  }

  @override
  String refundDialogTitle(String number) {
    return 'Refund — $number';
  }

  @override
  String refundAvailableCredit(String amount) {
    return 'Available credit: $amount';
  }

  @override
  String get refundAmountLabel => 'Amount';

  @override
  String get refundMethodLabel => 'Method';

  @override
  String get refundNotesLabel => 'Notes (optional)';

  @override
  String get refundRecordButton => 'Record';

  @override
  String refundValidationRange(String max) {
    return 'Enter an amount between 0 and $max.';
  }

  @override
  String refundRecordedMessage(String amount) {
    return 'Refund of $amount recorded.';
  }

  @override
  String refundRecordError(String error) {
    return 'Could not record refund: $error';
  }

  @override
  String get returnsSettingTitle => 'Credit / Debit Notes (advanced)';

  @override
  String get returnsSettingSubtitle =>
      'Adds Credit Notes and Debit Notes screens, debit notes, standalone notes and number prefixes. Returns are always available from the invoice menu.';

  @override
  String get creditNotePrefixLabel => 'Credit note prefix';

  @override
  String get debitNotePrefixLabel => 'Debit note prefix';

  @override
  String get deliveryNotesSettingTitle => 'डिलीवरी नोट / चालान';

  @override
  String get deliveryNotesSettingSubtitle =>
      'ग्राहकों को भेजे गए माल को दर्ज करने के लिए डिलीवरी नोट मेनू जोड़ता है, इनवॉइस से या बिलिंग से पहले, और उन्हें इनवॉइस में बदलता है।';

  @override
  String get accessibilityBatchStockLabel => 'बैच-वार स्टॉक';

  @override
  String get accessibilityBatchStockSubtitle =>
      'हर बैच का स्टॉक उसकी अपनी एक्सपायरी और MRP के साथ रखें। खरीद में बैच दर्ज करें और बिलिंग में बैच चुनें (सबसे पहले एक्सपायर होने वाला पहले)।';

  @override
  String get batchStockEnableDialogTitle => 'बैच-वार स्टॉक चालू करें?';

  @override
  String get batchStockEnableDialogMessage =>
      'हर उत्पाद का मौजूदा स्टॉक उसका पहला बैच बन जाएगा (उसका बैच नंबर, या OPENING)। सेवाएँ और असीमित स्टॉक वाले उत्पाद प्रभावित नहीं होंगे। आप इसे बाद में बंद कर सकते हैं; बैच बने रहेंगे।';

  @override
  String get batchStockEnableButton => 'चालू करें';

  @override
  String batchStockEnabledMessage(int count) {
    return '$count उत्पादों के लिए बैच-वार स्टॉक चालू है';
  }

  @override
  String get deliveryNotePrefixLabel => 'डिलीवरी नोट उपसर्ग';

  @override
  String get quotationPrefixLabel => 'Quotation prefix';

  @override
  String get receiptPrefixLabel => 'Receipt prefix';

  @override
  String get prefixSameAsInvoiceHelper =>
      'Leave empty to use the invoice prefix';

  @override
  String get actionReturnItems => 'Return Items';

  @override
  String get actionCreateDebitNote => 'Create Debit Note';

  @override
  String get actionCreateCreditNoteSalesReturn =>
      'Create Credit Note (Sales Return)';

  @override
  String get actionRefund => 'Refund';

  @override
  String get actionCancelVoid => 'Cancel / Void';

  @override
  String get voidCreditNoteTitle => 'Cancel this credit note?';

  @override
  String voidCreditNoteBody(String number) {
    return 'Reverses the restock and settlement for $number and moves it to trash. Blocked if any of its credit was already applied to an invoice or refunded.';
  }

  @override
  String get voidCreditNoteKeep => 'Keep';

  @override
  String get creditNoteCancelledMessage => 'Credit note cancelled.';

  @override
  String creditNoteCancelError(String error) {
    return 'Could not cancel: $error';
  }

  @override
  String get invoiceMgmtCancelVoidAction => 'रद्द / शून्य करें';

  @override
  String get invoiceMgmtDeclineReturnStockLabel =>
      'सभी आइटम स्टॉक में वापस करें';

  @override
  String get invoiceMgmtDeclineReturnStockHint =>
      'अगर सामान वापस नहीं आया (खराब, इस्तेमाल हुआ या रखा गया), तो इसे अनचेक करें।';

  @override
  String get invoiceMgmtDeclinedNoStockMessage =>
      'बिक्री रद्द हुई। स्टॉक में कोई बदलाव नहीं।';

  @override
  String get invoiceMgmtTrashNoStockHint =>
      'ट्रैश स्टॉक वापस नहीं करता। बिक्री रद्द करने के लिए रद्द / शून्य करें का उपयोग करें।';

  @override
  String get amountSeparatorLabel => 'संख्या प्रारूप';

  @override
  String get amountSeparatorNoneLabel => 'बिना विभाजक  (1234567.89)';

  @override
  String get amountSeparatorInternationalLabel =>
      'अंतरराष्ट्रीय  (1,234,567.89)';

  @override
  String get amountSeparatorIndianLabel => 'भारतीय  (12,34,567.89)';

  @override
  String get gstPrefixTooLongWarning =>
      'GST: prefix + 8-digit number must be 16 characters or less (max 7 prefix characters)';

  @override
  String get gstHsnFormatWarning => 'GST: HSN/SAC should be 4, 6 or 8 digits';

  @override
  String get chargeTaxableLabel => 'Taxable';

  @override
  String get gstStateLabel => 'State (GST)';

  @override
  String get gstStateNotSetLabel => 'Not set';

  @override
  String get createInvoicePlaceOfSupplyLabel => 'Place of Supply';

  @override
  String get createInvoiceReverseChargeLabel =>
      'Reverse charge (tax paid by buyer)';

  @override
  String get productUqcLabel => 'GST unit (UQC)';

  @override
  String productUqcAuto(String code) {
    return 'Auto ($code)';
  }

  @override
  String get productUqcAutoUnknown => 'Auto (OTH-OTHERS)';

  @override
  String get productGstTypeLabel => 'GST type (0% items)';

  @override
  String get productGstTypeNil => 'Nil-rated';

  @override
  String get productGstTypeExempt => 'Exempt';

  @override
  String get productGstTypeNonGst => 'Non-GST';

  @override
  String get chargeInclTaxSuffix => 'incl. tax';

  @override
  String get invoiceSettingsChargesTaxLabel =>
      'Taxable charges (freight, packing…)';

  @override
  String get invoiceSettingsChargesTaxSubtitle =>
      'Whether the amount typed for a taxable charge already includes tax. Applies to charges added from now on — saved invoices don\'t change.';

  @override
  String get invoiceSettingsChargesTaxExtra => 'Tax extra';

  @override
  String get invoiceSettingsChargesTaxIncluded => 'Tax included';

  @override
  String get chargeTaxableTooltip =>
      'Tax is added on this charge (freight, packing…). Turn off for pure-agent reimbursements paid on the buyer\'s behalf at actual cost.';

  @override
  String gstInvalidB2bGstinWarning(String customers) {
    return 'Invalid GSTIN format on B2B invoices for: $customers. GSTR-1 will reject these — fix the customer GSTIN and re-save those invoices.';
  }

  @override
  String get gstMissingB2bHsnWarning =>
      'Some B2B invoice items or taxable charges have no HSN/SAC (shown as —). HSN is mandatory for B2B in GSTR-1 — add it to those invoices, their products and charges before filing.';

  @override
  String get reportsCgstSgstLabel => 'CGST + SGST';

  @override
  String get reportsIgstLabel => 'IGST';

  @override
  String get reportsHsnSummaryTitle => 'HSN summary (GSTR-1 Table 12)';

  @override
  String get reportsDocumentsIssuedTitle =>
      'Documents issued (GSTR-1 Table 13)';

  @override
  String get reportsHsnSummaryTab => 'HSN summary';

  @override
  String get reportsDocumentsIssuedTab => 'Documents';

  @override
  String get reportsHsnSearchHint => 'Search HSN…';

  @override
  String get reportsPaymentStatusTab => 'Payment status';

  @override
  String get reportsAgingSummaryTab => 'Aging summary';

  @override
  String get reportsAgedInvoicesTab => 'Aged invoices';

  @override
  String get reportsGstr1Tab => 'GSTR-1';

  @override
  String get reportsGstr1Title => 'GSTR-1 export';

  @override
  String get reportsGstr1Subtitle =>
      'Excel in the GST Offline Tool format — import it in the Offline Tool to create the GSTR-1 JSON, or share it with your CA.';

  @override
  String get gstr1Monthly => 'Monthly';

  @override
  String get gstr1Quarterly => 'Quarterly';

  @override
  String get gstr1CompanyGstinMissing =>
      'Add a valid company GSTIN in Settings → Company Info to export GSTR-1.';

  @override
  String get gstr1SectionLabel => 'Section';

  @override
  String get gstr1RowsLabel => 'Rows';

  @override
  String get gstr1NotesRegistered => 'Credit/debit notes — registered';

  @override
  String get gstr1NotesUnregistered => 'Credit/debit notes — unregistered';

  @override
  String get gstr1NilExempt => 'Nil / exempt / non-GST';

  @override
  String gstr1ExcludedTitle(int count) {
    return 'Not included ($count)';
  }

  @override
  String gstr1WarningsTitle(int count) {
    return 'Check before filing ($count)';
  }

  @override
  String gstr1MoreIssues(int count) {
    return '…and $count more';
  }

  @override
  String get gstr1IssueNonInr => 'Not in INR — exports aren\'t supported';

  @override
  String get gstr1IssueMissingPos =>
      'No place of supply — set it on the invoice';

  @override
  String get gstr1IssueInvalidGstin => 'Customer GSTIN format is invalid';

  @override
  String get gstr1IssueMissingHsn => 'Item without HSN/SAC on a B2B document';

  @override
  String gstr1IssueUnusualRate(String rate) {
    return 'Rate $rate% is not a GST rate';
  }

  @override
  String get gstr1IssueInvoiceDiscount =>
      'Invoice discount — taxable value is reported before the discount, as printed';

  @override
  String gstr1IssueNegativeB2cs(String pos, String rate) {
    return 'B2C small total is negative for $pos at $rate%';
  }

  @override
  String get gstr1IncludeRegister =>
      'Include an Invoices sheet (list of documents, for your CA)';

  @override
  String get gstr1ExportExcel => 'Export Excel';

  @override
  String get purchaseBillDueDateLabel => 'Due date (optional)';

  @override
  String get purchaseBillReverseChargeLabel => 'Reverse charge';

  @override
  String get purchaseBillRcmTaxLabel =>
      'Tax (reverse charge — you pay, not in total)';

  @override
  String get reportsNavPurchasesLabel => 'Purchases';

  @override
  String get reportsGstr3bTab => 'GSTR-3B';

  @override
  String get gstr3bTitle => 'GSTR-3B summary';

  @override
  String get gstr3bSubtitle =>
      'Figures to enter on the GST portal (GSTR-3B has no upload file). Sales match the GSTR-1 tab; input tax credit comes from purchase bills.';

  @override
  String get gstr3bNature => 'Nature of supplies';

  @override
  String get gstr3b31Title =>
      '3.1 Outward supplies and inward supplies liable to reverse charge';

  @override
  String get gstr3bOutwardTaxable =>
      '(a) Outward taxable supplies (other than zero rated, nil rated and exempted)';

  @override
  String get gstr3bZeroRated => '(b) Outward taxable supplies (zero rated)';

  @override
  String get gstr3bNilExempt =>
      '(c) Other outward supplies (nil rated, exempted)';

  @override
  String get gstr3bInwardRcm =>
      '(d) Inward supplies (liable to reverse charge)';

  @override
  String get gstr3bNonGst => '(e) Non-GST outward supplies';

  @override
  String get gstr3b32Title =>
      '3.2 Inter-state supplies to unregistered persons';

  @override
  String get gstr3bPlaceOfSupply => 'Place of supply';

  @override
  String get gstr3b4Title => '4 Eligible ITC';

  @override
  String get gstr3bItcRcm => 'A(3) Inward supplies liable to reverse charge';

  @override
  String get gstr3bItcOther => 'A(5) All other ITC';

  @override
  String get gstr3bItcNet => 'C Net ITC available';

  @override
  String get gstr3bNotClaimable =>
      'Not claimable — purchases without a valid supplier GSTIN (for information)';

  @override
  String get gstr3bBlockedNote =>
      'ITC assumes every bill from a registered supplier is eligible — check blocked credits (Sec 17(5)) before claiming.';

  @override
  String get gstr3b5Title => '5 Exempt, nil rated and non-GST inward supplies';

  @override
  String get gstr3bExemptInward => 'Nil rated / exempt purchases (0% lines)';

  @override
  String get gstr3bInterState => 'Inter-state';

  @override
  String get gstr3bIntraState => 'Intra-state';

  @override
  String get gstr3b61Title => '6.1 Payment of tax';

  @override
  String get gstr3bPayable => 'Payable';

  @override
  String get gstr3bPaidItc => 'Paid via ITC';

  @override
  String get gstr3bPaidCash => 'Paid in cash';

  @override
  String get gstr3bItcLeft => 'ITC carried forward';

  @override
  String gstr3bSalesIssues(int excluded, int warnings) {
    return 'Sales: $excluded documents not included, $warnings warnings — see the GSTR-1 tab.';
  }

  @override
  String gstr3bPurchaseIssues(int count) {
    return 'Purchases: $count warnings — see Reports → Purchases.';
  }

  @override
  String get purchaseRegisterTitle => 'Purchase register';

  @override
  String get purchaseRegisterEmpty => 'No purchase bills in this period.';

  @override
  String get purchaseRegisterSearchHint => 'Search supplier or bill no…';

  @override
  String get purchaseRegisterBillNoLabel => 'Bill no.';

  @override
  String get purchaseRegisterSupplierLabel => 'Supplier';

  @override
  String get purchaseKpiTotal => 'Total purchases';

  @override
  String get purchaseKpiTaxable => 'Taxable value';

  @override
  String get purchaseKpiItc => 'ITC available';

  @override
  String get purchaseKpiNotClaimable => 'Tax not claimable';

  @override
  String get purchasePayablesTab => 'Payables';

  @override
  String get purchaseSupplierStatementTab => 'Supplier statement';

  @override
  String get purchaseSelectSupplierHint => 'Select a supplier';

  @override
  String get purchaseBilledLabel => 'Billed';

  @override
  String get gstr3bPurchasesOffNote =>
      'Purchase Bills are turned off, so input tax credit (tables 4, 5, 3.1(d)) is not included — enable them in Settings → Accessibility, or take ITC from GSTR-2B.';

  @override
  String get purchaseApAgingSummaryTitle =>
      'Payables aging by supplier (as of today)';

  @override
  String purchaseAgedBillsTitle(int count) {
    return 'Unpaid bills ($count)';
  }

  @override
  String get purchaseNoPayablesMessage => 'No unpaid purchase bills.';

  @override
  String get purchaseFilterRegistered => 'Registered';

  @override
  String get purchaseFilterUnregistered => 'Unregistered';

  @override
  String get purchaseIssueInvalidGstin =>
      'Supplier GSTIN format is invalid — no ITC';

  @override
  String get purchaseIssueTaxWithoutGstin =>
      'Tax on a bill without a valid supplier GSTIN — not claimable';

  @override
  String get purchaseBillReverseChargeHint =>
      'You pay the GST on this purchase (e.g. goods transport, legal fees) — the supplier charged none.';

  @override
  String get reportsGstr1PanelNote =>
      'GSTR-1 and GSTR-3B use their own return period (picked in the tab) and INR invoices only.';

  @override
  String get reportsNoDocumentsIssuedMessage =>
      'No invoices, credit notes or debit notes in this period';

  @override
  String get reportsGstSupplyTypeLabel => 'Type';

  @override
  String get reportsGstUnitLabel => 'Unit';

  @override
  String get reportsGstQtyLabel => 'Qty';

  @override
  String get reportsGstDocNatureLabel => 'Nature of document';

  @override
  String get reportsGstFromLabel => 'From';

  @override
  String get reportsGstToLabel => 'To';

  @override
  String get reportsGstTotalNumberLabel => 'Total';

  @override
  String get reportsGstCancelledLabel => 'Cancelled';

  @override
  String get gstDocNatureOutward => 'Invoices for outward supply';

  @override
  String get gstDocNatureCreditNote => 'Credit Note';

  @override
  String get gstDocNatureDebitNote => 'Debit Note';

  @override
  String get pdfLayoutPreviewGenerating =>
      'पूर्वावलोकन अभी बन रहा है, कृपया प्रतीक्षा करें...';

  @override
  String pdfLayoutPrintError(String error) {
    return 'प्रिंट त्रुटि: $error';
  }

  @override
  String get pdfLayoutRemoveTitle => 'कस्टम लेआउट हटाएं';

  @override
  String pdfLayoutRemoveConfirm(String name) {
    return 'क्या आप वाकई \'$name\' हटाना चाहते हैं? डिफ़ॉल्ट टेम्पलेट हटाए नहीं जा सकते।';
  }

  @override
  String pdfLayoutRemovedSnackbar(String name) {
    return 'लेआउट \'$name\' हटाया गया';
  }

  @override
  String get pdfLayoutAddTitle => 'टेम्पलेट जोड़ें';

  @override
  String get pdfLayoutAddSubtitle =>
      'लेआउट आयात करें या बनाएं, Invoiso Template इंस्टॉल करें, या लाइसेंस कुंजी दर्ज करें।';

  @override
  String get pdfLayoutCreateEditJsonTitle => 'JSON बनाएं / संपादित करें';

  @override
  String get pdfLayoutCreateEditJsonSubtitle =>
      'लेआउट कॉन्फ़िगरेशन पेस्ट या संपादित करें, साथ में तुरंत जाँच';

  @override
  String get pdfLayoutImportFileTitle => 'JSON फ़ाइल से आयात करें';

  @override
  String get pdfLayoutImportFileSubtitle => 'अपने डिवाइस से .json फ़ाइल चुनें';

  @override
  String get pdfLayoutSaveCurrentTitle =>
      'मौजूदा सेटिंग्स को लेआउट के रूप में सहेजें';

  @override
  String get pdfLayoutSaveCurrentSubtitle =>
      'मौजूदा विकल्पों से दोबारा उपयोग होने वाला टेम्पलेट बनाएं';

  @override
  String get pdfLayoutDefaultName => 'मेरा कस्टम लेआउट';

  @override
  String get pdfLayoutDefaultDescription =>
      'व्यक्तिगत स्टाइल वाला कस्टम टेम्पलेट';

  @override
  String get pdfLayoutTooLarge => 'लेआउट बहुत बड़ा है (अधिकतम 512 KB)।';

  @override
  String get pdfLayoutCreateFromJsonTitle => 'JSON से लेआउट बनाएं';

  @override
  String get pdfLayoutEditJsonTitle => 'लेआउट JSON संपादित करें';

  @override
  String get pdfLayoutEditJsonHelp =>
      'JSON कॉन्फ़िगरेशन संपादित करें। अमान्य JSON अस्वीकार होता है और सहेजे गए लेआउट को कभी नहीं बदलता।';

  @override
  String get pdfLayoutPreviewButton => 'पूर्वावलोकन';

  @override
  String get pdfLayoutSaveApplyButton => 'सहेजें और लागू करें';

  @override
  String get pdfLayoutAppliedToPreview =>
      'लेआउट पूर्वावलोकन पर लागू हुआ। सक्रिय करने के लिए सेटिंग्स सहेजें।';

  @override
  String pdfLayoutCouldNotSave(String error) {
    return 'लेआउट सहेजा नहीं जा सका: $error';
  }

  @override
  String get pdfLayoutJsonError => 'JSON फ़ाइल में त्रुटि';

  @override
  String pdfLayoutImportedSnackbar(String name) {
    return 'कस्टम लेआउट \'$name\' सफलतापूर्वक आयात हुआ!';
  }

  @override
  String get pdfLayoutSaveAsTitle => 'कस्टम लेआउट के रूप में सहेजें';

  @override
  String get pdfLayoutNameLabel => 'लेआउट का नाम';

  @override
  String get pdfLayoutDescriptionLabel => 'विवरण';

  @override
  String get pdfLayoutSaveButton => 'लेआउट सहेजें';

  @override
  String get pdfLayoutFallbackName => 'कस्टम लेआउट';

  @override
  String pdfLayoutSavedSnackbar(String name) {
    return 'कस्टम लेआउट \'$name\' सहेजा गया!';
  }

  @override
  String get pdfLayoutAddButton => 'टेम्पलेट जोड़ें';

  @override
  String get pdfLayoutInsertedSection => 'आपके जोड़े गए लेआउट';

  @override
  String get pdfLayoutDefaultSection => 'डिफ़ॉल्ट टेम्पलेट';

  @override
  String get pdfLayoutInsertButton => 'लेआउट डालें';

  @override
  String get pdfLayoutPreviewModePdf => 'PDF';

  @override
  String get pdfLayoutPreviewModeMock => 'नमूना';

  @override
  String get pdfLayoutGeneratingPreview =>
      'सटीक प्रिंट पूर्वावलोकन बन रहा है...';

  @override
  String get pdfLayoutEditTooltip => 'लेआउट JSON संपादित करें';

  @override
  String get pdfLayoutRemoveTooltip => 'जोड़ा गया लेआउट हटाएं';

  @override
  String get pdfLayoutInsertedBadge => 'जोड़ा गया';

  @override
  String get pdfLayoutPaperSizeLocked =>
      'कागज़ का आकार चुने गए कस्टम टेम्पलेट से आता है।';

  @override
  String get pdfSettingsRepeatTableHeaderLabel =>
      'हर पेज पर तालिका का हेडर दोहराएं';

  @override
  String get licencesTitle => 'लाइसेंस';

  @override
  String get licencesThisComputer => 'यह कंप्यूटर';

  @override
  String get licencesActivationCodeLabel => 'सक्रियण कोड';

  @override
  String get licencesActivationCodeHelp =>
      'टेम्पलेट खरीदते समय यह कोड साथ भेजें। एक लाइसेंस इस कंप्यूटर की सभी कंपनियों के लिए काम करता है।';

  @override
  String get licencesCopy => 'कॉपी करें';

  @override
  String get licencesEnterKey => 'लाइसेंस कुंजी दर्ज करें';

  @override
  String get licencesGetMore => 'और टेम्पलेट पाएं…';

  @override
  String get licencesEmpty =>
      'इस कंप्यूटर पर अभी कोई टेम्पलेट लाइसेंस नहीं है।';

  @override
  String get licencesOverdueBanner =>
      '30 दिनों से आपका टेम्पलेट लाइसेंस सत्यापित नहीं हो सका। इंटरनेट से जुड़कर अभी जांचें, या ऑफ़लाइन नवीनीकरण करें।';

  @override
  String get licencesPendingBanner =>
      'लाइसेंस सत्यापन लंबित: जांच सफल होने तक सशुल्क टेम्पलेट वॉटरमार्क के साथ प्रिंट होंगे।';

  @override
  String get licencesTemplatesAll => 'सभी Invoiso Templates (Template Pass)';

  @override
  String licencesLastCheck(String date) {
    return 'अंतिम जांच: $date';
  }

  @override
  String licencesValidUntil(String date) {
    return '$date तक मान्य';
  }

  @override
  String get licencesCheckNow => 'अभी जांचें';

  @override
  String get licencesRenewOffline => 'ऑफ़लाइन नवीनीकरण';

  @override
  String get licencesDeactivate => 'निष्क्रिय करें';

  @override
  String get licencesRemove => 'हटाएं';

  @override
  String get licencesDeactivateConfirm =>
      'इस कंप्यूटर से यह लाइसेंस हटाएं? इसके बाद कुंजी दूसरे कंप्यूटर पर सक्रिय की जा सकती है।';

  @override
  String get licencesDeactivated => 'लाइसेंस इस कंप्यूटर से हटा दिया गया';

  @override
  String get licencesStatusActive => 'सक्रिय';

  @override
  String get licencesStatusOverdue => 'जांच बकाया';

  @override
  String get licencesStatusPending => 'सत्यापन लंबित';

  @override
  String get licencesStatusRevoked => 'रद्द';

  @override
  String get licencesStatusRefunded => 'धनवापसी हुई';

  @override
  String get licencesStatusExpired => 'समाप्त';

  @override
  String get licencesStatusMoved => 'दूसरे कंप्यूटर पर ले जाया गया';

  @override
  String get licencesKeyDialogTitle => 'लाइसेंस कुंजी दर्ज करें';

  @override
  String get licencesKeyLabel => 'लाइसेंस कुंजी';

  @override
  String get licencesEmailLabel => 'खरीदने में उपयोग किया गया ईमेल';

  @override
  String get licencesEmailHelp => 'जिस ईमेल पर लाइसेंस भेजा गया था';

  @override
  String get licencesKeyHelp =>
      'खरीदने के बाद मिली कुंजी पेस्ट करें और खरीदारी वाला ईमेल दर्ज करें। यह इस कंप्यूटर को सक्रिय करती है।';

  @override
  String get licencesActivate => 'सक्रिय करें';

  @override
  String get licencesActivated => 'लाइसेंस सक्रिय हुआ';

  @override
  String get licencesChecked => 'लाइसेंस जांच पूरी हुई';

  @override
  String get licencesRenewTitle => 'ऑफ़लाइन नवीनीकरण';

  @override
  String get licencesRenewStep1 => '1. यह अनुरोध कोड हमें ईमेल करें:';

  @override
  String get licencesRenewStep2 => '2. मिला हुआ नवीनीकरण कोड पेस्ट करें:';

  @override
  String get licencesRenewCodeLabel => 'नवीनीकरण कोड';

  @override
  String get licencesRenewed => 'लाइसेंस नवीनीकृत हुआ';

  @override
  String get licencesStartupReminder =>
      '30 दिनों से आपका टेम्पलेट लाइसेंस सत्यापित नहीं हो सका। जांचने या ऑफ़लाइन नवीनीकरण के लिए सेटिंग्स → लाइसेंस खोलें।';

  @override
  String get licenceErrInvalidKey =>
      'लाइसेंस कुंजी या ईमेल सही नहीं है। दोनों जांचकर फिर से प्रयास करें।';

  @override
  String get licenceErrActiveElsewhere =>
      'यह कुंजी दूसरे कंप्यूटर पर उपयोग में है। पहले उसे वहां या अपने खाता पेज पर निष्क्रिय करें।';

  @override
  String get licenceErrBadGstin =>
      'कंपनी जानकारी में GSTIN मान्य नहीं है। उसे ठीक करके फिर से प्रयास करें।';

  @override
  String get licenceErrBadActivationCode =>
      'इस कंप्यूटर का सक्रियण कोड अस्वीकार हुआ। कृपया हमसे संपर्क करें।';

  @override
  String get licenceErrTooManyMoves =>
      'यह कुंजी बहुत बार कंप्यूटर बदल चुकी है। कृपया हमसे संपर्क करें।';

  @override
  String get licenceErrRevoked => 'यह लाइसेंस रद्द कर दिया गया।';

  @override
  String get licenceErrInvalidLicence =>
      'यह लाइसेंस सत्यापित नहीं हो सका। कृपया हमसे संपर्क करें।';

  @override
  String get licenceErrRefunded => 'इस लाइसेंस की धनवापसी हो चुकी है।';

  @override
  String get licenceErrExpired => 'यह लाइसेंस समाप्त हो गया है।';

  @override
  String get licenceErrMoved => 'यह लाइसेंस अब दूसरे कंप्यूटर पर सक्रिय है।';

  @override
  String get licenceErrRateLimited =>
      'बहुत अधिक प्रयास। कुछ मिनट रुककर फिर से प्रयास करें।';

  @override
  String get licenceErrNetwork =>
      'लाइसेंस सर्वर तक नहीं पहुंच सके। इंटरनेट कनेक्शन जांचकर फिर से प्रयास करें।';

  @override
  String get licenceErrInvalidRenewal => 'यह नवीनीकरण कोड मान्य नहीं है।';

  @override
  String get licenceErrWrongLicence =>
      'यह नवीनीकरण कोड किसी दूसरे लाइसेंस या कंप्यूटर के लिए है।';

  @override
  String licenceErrUnknown(String code) {
    return 'कुछ गलत हो गया ($code)।';
  }

  @override
  String get storeTitle => 'Invoiso Templates';

  @override
  String get marketplaceTabTemplates => 'टेम्पलेट';

  @override
  String get storeDownload => 'डाउनलोड';

  @override
  String get storeSubtitle =>
      'तैयार इनवॉइस डिज़ाइन। मुफ़्त: टेम्पलेट के पेज से डाउनलोड करें, फिर यहाँ टेम्पलेट जोड़ें → टेम्पलेट इंस्टॉल करें… चुनें। सशुल्क: टेम्पलेट के पेज पर अनुरोध भेजें; हम भुगतान विवरण और आपकी लाइसेंस कुंजी के साथ जवाब देंगे।';

  @override
  String get storeOffline =>
      'टेम्पलेट सूची लोड नहीं हो सकी। इंटरनेट कनेक्शन जांचें।';

  @override
  String get storeOfflineCached =>
      'आप ऑफ़लाइन हैं — आख़िरी सहेजी गई सूची दिखाई जा रही है।';

  @override
  String get marketplaceSubtitle =>
      'आपके व्यवसाय के लिए पेशेवर इनवॉइस टेम्पलेट';

  @override
  String get marketplaceTabMine => 'मेरे टेम्पलेट';

  @override
  String get storeSearchHint => 'टेम्पलेट खोजें…';

  @override
  String get storeFilterAll => 'सभी टेम्पलेट';

  @override
  String get storeFilterPaid => 'सशुल्क';

  @override
  String get storeFeatured => 'विशेष';

  @override
  String get storePreview => 'पूर्वावलोकन';

  @override
  String get storeNoMatches => 'आपकी खोज से कोई टेम्पलेट मेल नहीं खाता।';

  @override
  String get storeMineEmpty =>
      'आप जो टेम्पलेट ख़रीदते या इंस्टॉल करते हैं, वे यहाँ दिखते हैं।';

  @override
  String get storeSamplePdf => 'नमूना PDF';

  @override
  String storeReviewCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count समीक्षाएँ',
      one: '1 समीक्षा',
    );
    return '$_temp0';
  }

  @override
  String storeDownloadCount(String count) {
    return '$count डाउनलोड';
  }

  @override
  String get storeOpenWebsite => 'वेबसाइट खोलें';

  @override
  String get storeFree => 'मुफ़्त';

  @override
  String storeOfferUntil(String date) {
    return 'ऑफ़र $date तक';
  }

  @override
  String get storeLicensed => 'लाइसेंस प्राप्त';

  @override
  String get storeComingSoon => 'जल्द आ रहा है';

  @override
  String get storeBuy => 'खरीदें';

  @override
  String get storeGetFree => 'मुफ़्त डाउनलोड करें';

  @override
  String get storeViewOnWebsite => 'वेबसाइट पर देखें';

  @override
  String storeNoEmailApp(String email) {
    return 'कोई ईमेल ऐप नहीं मिला। $email पर लिखें।';
  }

  @override
  String get pdfLayoutGetMoreTitle => 'और टेम्पलेट पाएं…';

  @override
  String get pdfLayoutGetMoreSubtitle =>
      'Invoiso Templates देखें और डिज़ाइन खरीदें';

  @override
  String get pdfStoreCardTitle => 'और टेम्पलेट पाएं';

  @override
  String pdfStoreCardSubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count डिज़ाइन जोड़ सकते हैं',
      one: '1 डिज़ाइन जोड़ सकते हैं',
      zero: 'मुफ़्त और सशुल्क इनवॉइस डिज़ाइन',
    );
    return '$_temp0';
  }

  @override
  String get pdfLayoutEnterKeyTitle => 'लाइसेंस कुंजी दर्ज करें…';

  @override
  String get pdfLayoutEnterKeySubtitle => 'खरीदा हुआ टेम्पलेट सक्रिय करें';

  @override
  String get pdfPackInstallTitle => 'टेम्पलेट इंस्टॉल करें…';

  @override
  String get pdfPackInstallSubtitle =>
      'Invoiso Template फ़ाइल (.invoiso) जोड़ें';

  @override
  String get pdfPackStatusFree => 'मुफ़्त';

  @override
  String get pdfPackStatusLicensed => 'लाइसेंस प्राप्त';

  @override
  String get pdfPackStatusPending => 'लाइसेंस सत्यापन लंबित';

  @override
  String get pdfPackStatusUnavailable => 'खोला नहीं जा सकता';

  @override
  String pdfPackVersion(int version) {
    return 'संस्करण $version';
  }

  @override
  String get pdfFixedSignatureNote =>
      'इस टेम्पलेट में हस्ताक्षर की जगह तय है — हस्ताक्षर स्थिति सेटिंग लागू नहीं होती।';

  @override
  String pdfPackUpdated(String name, int version) {
    return '$name संस्करण $version में अपडेट हुआ';
  }

  @override
  String pdfPackAlreadyInstalled(String name) {
    return '$name पहले से इंस्टॉल है';
  }

  @override
  String pdfPackOlderThanInstalled(String name) {
    return '$name का नया संस्करण पहले से इंस्टॉल है';
  }

  @override
  String get pdfPackNotSupported =>
      'Invoiso का यह संस्करण Invoiso Templates नहीं खोल सकता। invoiso.co.in से आधिकारिक ऐप डाउनलोड करें।';

  @override
  String get pdfPackNotGenuine => 'यह असली Invoiso टेम्पलेट फ़ाइल नहीं है।';

  @override
  String get pdfPackNeedsAppUpdate =>
      'इस टेम्पलेट के लिए Invoiso का नया संस्करण चाहिए। कृपया ऐप अपडेट करें।';

  @override
  String pdfPackLicenceNeeded(String name) {
    return '$name अपडेट करने के लिए लाइसेंस चाहिए। इंस्टॉल किया गया संस्करण रखा गया है।';
  }

  @override
  String get pdfPackInstalledTitle => 'टेम्पलेट इंस्टॉल हुआ';

  @override
  String pdfPackUseNow(String name) {
    return '$name इंस्टॉल हो गया। अभी उपयोग करें?';
  }

  @override
  String get pdfPackUseButton => 'उपयोग करें';

  @override
  String get pdfPackLaterButton => 'बाद में';

  @override
  String get pdfPackRemoveTooltip => 'टेम्पलेट हटाएं';

  @override
  String pdfPackRemoveConfirm(String name) {
    return '$name को इस कंप्यूटर से हटाएं? इसका उपयोग करने वाली कंपनियां बिल्ट-इन टेम्पलेट से प्रिंट करेंगी। आप इसे बाद में फिर इंस्टॉल कर सकते हैं।';
  }

  @override
  String pdfPackRemoved(String name) {
    return '$name हटाया गया';
  }

  @override
  String get storeInstalled => 'इंस्टॉल है';

  @override
  String get pdfPackNoJsonCopy => 'Invoiso Template चुने होने पर उपलब्ध नहीं';

  @override
  String get storeDownloadFromAccount => 'खाता पेज से डाउनलोड करें';

  @override
  String licencesEndedReminder(String names, String reason) {
    return '$names का लाइसेंस: $reason। इसे अब उपयोग नहीं किया जा सकता; इनवॉइस बिल्ट-इन टेम्पलेट से बनेंगे। सेटिंग्स → लाइसेंस देखें।';
  }

  @override
  String get licencesStatusTrialNeedsCheck => 'ट्रायल – इंटरनेट चाहिए';

  @override
  String get pdfPackStatusNeedsLicence => 'लाइसेंस चाहिए';

  @override
  String get pdfPackStatusTrialEnded => 'ट्रायल समाप्त';

  @override
  String pdfPackStatusTrialUntil(String date) {
    return 'ट्रायल · $date को समाप्त';
  }

  @override
  String licencesTrialOfflineReminder(String names) {
    return '$names के ट्रायल के लिए इंटरनेट चाहिए। इसे उपयोग करते रहने के लिए इस कंप्यूटर को इंटरनेट से जोड़ें।';
  }

  @override
  String get settingsNavColumnLabelsLabel => 'कॉलम नाम';

  @override
  String get columnLabelsScreenTitle => 'कॉलम नाम बदलें';

  @override
  String get columnLabelsIntro =>
      'इनवॉइस, कोटेशन, रसीद और क्रेडिट/डेबिट नोट की आइटम तालिका के कॉलम शीर्षक बदलें। डिफ़ॉल्ट नाम रखने के लिए फ़ील्ड खाली छोड़ें।';

  @override
  String get columnLabelsWarning =>
      'नाम छोटे रखें (अधिकतम 20 अक्षर)। लंबे नाम कॉलम में नहीं आ सकते और इनवॉइस लेआउट बिगाड़ सकते हैं, खासकर A5, A6 और थर्मल रसीद पर।';

  @override
  String get columnLabelsScopeNote =>
      'सभी टेम्पलेट (मार्केटप्लेस टेम्पलेट सहित) और थर्मल रसीद पर लागू होता है। खाली छोड़े गए फ़ील्ड के लिए टेम्पलेट अपना शीर्षक रखता है।';

  @override
  String get columnLabelsMetadataNote =>
      'इनवॉइस सेटिंग्स → उत्पाद मेटाडेटा कॉलम में चालू किए गए अतिरिक्त उत्पाद कॉलम। ये केवल A4 टेम्पलेट पर छपते हैं।';

  @override
  String get columnLabelsQtyNote =>
      'मात्रा का नाम हर नए इनवॉइस के साथ सेव होता है। बाकी नाम हर PDF पर लागू होते हैं, पुराने इनवॉइस पर भी।';

  @override
  String get columnLabelsSavedMessage => 'कॉलम नाम सेव हो गए।';

  @override
  String get columnLabelsSuggestionsTooltip => 'सुझाव';

  @override
  String columnLabelsDefaultHint(String name) {
    return 'डिफ़ॉल्ट: $name';
  }

  @override
  String get columnLabelsSlNoLabel => 'क्रम संख्या कॉलम';

  @override
  String get columnLabelsItemLabel => 'आइटम कॉलम';

  @override
  String get columnLabelsHsnLabel => 'HSN/SAC कॉलम';

  @override
  String get columnLabelsPriceLabel => 'मूल्य कॉलम';

  @override
  String get columnLabelsTaxLabel => 'टैक्स कॉलम';

  @override
  String get columnLabelsDiscountLabel => 'छूट कॉलम';

  @override
  String get columnLabelsTotalLabel => 'कुल कॉलम';

  @override
  String get authInstallationIdCopied =>
      'इंस्टॉलेशन ID क्लिपबोर्ड पर कॉपी हो गया।';

  @override
  String get authCopyInstallationIdTooltip => 'इंस्टॉलेशन ID कॉपी करें';

  @override
  String get authShareInstallationId =>
      'रिस्पॉन्स कोड पाने के लिए नीचे दिया गया इंस्टॉलेशन ID सपोर्ट को भेजें।';

  @override
  String get authInvalidOrExpiredCode =>
      'कोड गलत है या उसकी अवधि खत्म हो गई है।';

  @override
  String authTooManyTries(String time) {
    return 'बहुत ज़्यादा गलत प्रयास। $time बाद फिर कोशिश करें।';
  }

  @override
  String get authBackToLogin => 'लॉगिन पर वापस जाएँ';

  @override
  String get authLoading => 'लोड हो रहा है...';

  @override
  String get authResponseCodeLabel => 'रिस्पॉन्स कोड';

  @override
  String get authRecoveryCodeLabel => 'रिकवरी कोड';

  @override
  String get authUsernameLabel => 'यूज़रनेम';

  @override
  String get authNewPasswordMinLabel => 'नया पासवर्ड (कम से कम 8 अक्षर)';

  @override
  String get authConfirmNewPasswordLabel => 'नया पासवर्ड दोबारा लिखें';

  @override
  String get authPasswordTooShort =>
      'नया पासवर्ड कम से कम 8 अक्षरों का होना चाहिए।';

  @override
  String get authPasswordSameAsUsername =>
      'पासवर्ड आपके यूज़रनेम जैसा नहीं हो सकता।';

  @override
  String get authPasswordsDoNotMatch => 'पासवर्ड मेल नहीं खाते।';

  @override
  String authCompanyLine(String name) {
    return 'कंपनी: $name';
  }

  @override
  String get loginForgotUsername => 'यूज़रनेम भूल गए?';

  @override
  String get loginForgotPassword => 'पासवर्ड भूल गए?';

  @override
  String get loginCantSignIn => 'लॉगिन नहीं हो रहा?';

  @override
  String get loginFindMyUsername => 'मेरा यूज़रनेम खोजें';

  @override
  String get loginResetMyPassword => 'मेरा पासवर्ड रीसेट करें';

  @override
  String get forgotUsernameTitle => 'अपना यूज़रनेम खोजें';

  @override
  String get forgotUsernameIntro =>
      'कोई एक चीज़ लिखें जो आपने खुद भरी थी: कंपनी जानकारी में कंपनी का ईमेल या फ़ोन, या अपना पासवर्ड।';

  @override
  String get forgotUsernameEmailTab => 'ईमेल';

  @override
  String get forgotUsernamePhoneTab => 'फ़ोन';

  @override
  String get forgotUsernamePasswordTab => 'पासवर्ड';

  @override
  String get forgotUsernameEmailLabel => 'कंपनी का ईमेल';

  @override
  String get forgotUsernamePhoneLabel => 'कंपनी का फ़ोन';

  @override
  String get forgotUsernamePasswordLabel => 'आपका पासवर्ड';

  @override
  String get forgotUsernameFillField => 'कृपया फ़ील्ड भरें।';

  @override
  String get forgotUsernameNoMatch =>
      'इस कंपनी के लिए कोई मेल नहीं मिला। लॉगिन स्क्रीन पर चुनी गई कंपनी जाँचें।';

  @override
  String get forgotUsernameFoundOne => 'आपका यूज़रनेम है:';

  @override
  String get forgotUsernameFoundMany => 'मिले यूज़रनेम:';

  @override
  String get forgotUsernameUseThis => 'यह यूज़रनेम इस्तेमाल करें';

  @override
  String get forgotUsernameFindButton => 'यूज़रनेम खोजें';

  @override
  String get forgotUsernameAskSupportLink =>
      'इनमें से कुछ याद नहीं? सपोर्ट से कोड लें';

  @override
  String get forgotUsernameUseOtherLink =>
      'ईमेल, फ़ोन या पासवर्ड इस्तेमाल करें';

  @override
  String get forgotPasswordTitle => 'पासवर्ड रीसेट करें';

  @override
  String get forgotPasswordRecoveryTab => 'रिकवरी कोड';

  @override
  String get forgotPasswordSupportTab => 'सपोर्ट से पूछें';

  @override
  String get forgotPasswordRecoveryIntro =>
      'अपना यूज़रनेम और सहेजा हुआ रिकवरी कोड लिखें। कोड नहीं है? \"सपोर्ट से पूछें\" चुनें।';

  @override
  String get forgotPasswordEnterUsernameAndResponse =>
      'कृपया यूज़रनेम और रिस्पॉन्स कोड लिखें।';

  @override
  String get forgotPasswordEnterUsernameAndRecovery =>
      'कृपया यूज़रनेम और रिकवरी कोड लिखें।';

  @override
  String get forgotPasswordStillLoading =>
      'कृपया रुकें, इंस्टॉलेशन जानकारी अभी लोड हो रही है।';

  @override
  String get forgotPasswordWrongRecovery => 'यूज़रनेम या रिकवरी कोड गलत है।';

  @override
  String get forgotPasswordVerified => 'सत्यापन सफल। अपना नया पासवर्ड लिखें।';

  @override
  String forgotPasswordResettingFor(String name) {
    return 'इसके लिए लॉगिन रीसेट हो रहा है: $name';
  }

  @override
  String get forgotPasswordVerify => 'सत्यापित करें';

  @override
  String get forgotPasswordSetNew => 'नया पासवर्ड सेट करें';

  @override
  String get forgotPasswordResetDone =>
      'पासवर्ड रीसेट हो गया। कृपया लॉगिन करें।';

  @override
  String get forgotPasswordResetFailed =>
      'पासवर्ड रीसेट नहीं हो सका। कृपया फिर कोशिश करें।';

  @override
  String get recoveryCodePromptTitle => 'अपना रिकवरी कोड बनाएँ';

  @override
  String get recoveryCodePromptBody =>
      'अगर आप कभी पासवर्ड भूल जाएँ, तो रिकवरी कोड से आप सपोर्ट से संपर्क किए बिना खुद उसे रीसेट कर सकते हैं। इसमें बस एक मिनट लगता है।';

  @override
  String get recoveryCodeLater => 'बाद में';

  @override
  String get recoveryCodeCreateNow => 'अभी बनाएँ';

  @override
  String get recoveryCodeTitle => 'आपका रिकवरी कोड';

  @override
  String recoveryCodeIntro(String username) {
    return 'अगर आप \"$username\" का पासवर्ड भूल जाएँ, तो \"पासवर्ड भूल गए?\" में यह कोड डालकर नया पासवर्ड बनाएँ। यह सिर्फ़ एक बार दिखेगा — अभी सहेज लें।';
  }

  @override
  String get recoveryCodeCopy => 'कोड कॉपी करें';

  @override
  String get recoveryCodeCopied => 'रिकवरी कोड क्लिपबोर्ड पर कॉपी हो गया।';

  @override
  String get recoveryCodeSaveTxt => '.txt के रूप में सहेजें';

  @override
  String get recoveryCodeSaveDialogTitle => 'रिकवरी कोड सहेजें';

  @override
  String get recoveryCodeSaved => 'सहेज लिया गया।';

  @override
  String recoveryCodeSaveFailed(String error) {
    return 'फ़ाइल सहेजी नहीं जा सकी: $error';
  }

  @override
  String recoveryCodePrintFailed(String error) {
    return 'प्रिंट नहीं हो सका: $error';
  }

  @override
  String get recoveryCodeWarning =>
      'इसे गोपनीय रखें: जिसके पास यह कोड होगा, वह यह पासवर्ड रीसेट कर सकता है। नया कोड बनाने पर यह कोड काम करना बंद कर देगा।';

  @override
  String get recoveryCodeSavedCheckbox => 'मैंने यह कोड सहेज लिया है';

  @override
  String get recoveryCodeContinue => 'जारी रखें';

  @override
  String get recoveryCodeFileTitle => 'Invoiso रिकवरी कोड';

  @override
  String recoveryCodeFileUsername(String name) {
    return 'यूज़रनेम: $name';
  }

  @override
  String recoveryCodeFileCode(String code) {
    return 'कोड: $code';
  }

  @override
  String recoveryCodeFileCreated(String date) {
    return 'बनाया गया: $date';
  }

  @override
  String get recoveryCodeFileHowTo =>
      'पासवर्ड भूल गए? लॉगिन स्क्रीन पर \"पासवर्ड भूल गए?\" दबाएँ और यह कोड इस्तेमाल करें।';

  @override
  String get recoveryCodeFilePrivate =>
      'इसे गोपनीय रखें: जिसके पास यह कोड होगा, वह यह पासवर्ड रीसेट कर सकता है।';

  @override
  String get userMgmtRecoveryCodeButton => 'रिकवरी कोड';

  @override
  String get userMgmtNewRecoveryCodeTitle => 'नया रिकवरी कोड बनाएँ?';

  @override
  String get userMgmtNewRecoveryCodeBody =>
      'आपके पास पहले से रिकवरी कोड है। नया कोड बनाने पर पुराना कोड काम नहीं करेगा।';

  @override
  String get userMgmtNewRecoveryCodeConfirm => 'नया कोड बनाएँ';

  @override
  String invoiceMgmtRestoreSourceCancelledDeliveryNote(String number) {
    return 'इस इनवॉइस को ट्रैश में डालने के बाद डिलीवरी चालान #$number रद्द किया गया। इनवॉइस वापस आ जाएगा, पर डिलीवरी चालान रद्द ही रहेगा और उससे जुड़ा नहीं रहेगा।';
  }

  @override
  String invoiceMgmtRestoreSourceDeclinedQuotation(String number) {
    return 'इस इनवॉइस को ट्रैश में डालने के बाद कोटेशन #$number अस्वीकार किया गया। इनवॉइस वापस आ जाएगा, पर कोटेशन अस्वीकृत ही रहेगा और उससे जुड़ा नहीं रहेगा।';
  }

  @override
  String get cloudOfflineBanner =>
      'इंटरनेट कनेक्शन नहीं है — अभी बदलाव सहेजे नहीं जा सकते';

  @override
  String get cloudNotSentMessage =>
      'इंटरनेट कनेक्शन नहीं है — कुछ भी नहीं भेजा गया। ऑनलाइन होने पर फिर से कोशिश करें।';

  @override
  String get cloudUnknownOutcomeMessage =>
      'सर्वर का जवाब आने से पहले कनेक्शन टूट गया। अगर आप कुछ सहेज रहे थे, तो दोबारा कोशिश करने से पहले जाँच लें कि वह सहेजा गया या नहीं।';

  @override
  String cloudImportStoppedMessage(int done, int total) {
    return 'कनेक्शन टूटने से पहले $total में से $done आयात हुए।';
  }

  @override
  String cloudImportStoppedAtLeastMessage(int done, int total) {
    return 'कनेक्शन टूटने से पहले $total में से कम से कम $done आयात हुए।';
  }

  @override
  String get cloudImportAgainMessage =>
      'ऑनलाइन होने पर वही फ़ाइल फिर से आयात करें: पहले से आयात हुई पंक्तियाँ डुप्लिकेट के रूप में दिखेंगी — उनके लिए अधिलेखित करें चुनें ताकि उनका पूरा विवरण सहेजा जाए।';

  @override
  String get cloudImportUnmatchedCustomersMessage =>
      'बिना ईमेल या फ़ोन वाले ग्राहकों का मिलान नहीं हो सकता, इसलिए पहले सूची जाँच लें।';

  @override
  String get cloudImportUnmatchedSuppliersMessage =>
      'बिना GSTIN, फ़ोन या ईमेल वाले आपूर्तिकर्ताओं का मिलान नहीं हो सकता, इसलिए पहले सूची जाँच लें।';

  @override
  String get accessibilityMarkupLabel => 'लागत और मार्कअप';

  @override
  String get accessibilityMarkupSubtitle =>
      'लागत से बिक्री मूल्य निकालता है: मार्कअप % लिखें और मूल्य भर जाएगा। इनवॉइस पर कभी नहीं छपता।';

  @override
  String get fieldMarkupPercentLabel => 'मार्कअप %';

  @override
  String get fieldLineCostLabel => 'लागत (कर रहित)';

  @override
  String get fieldNotOnInvoiceHelper => 'इनवॉइस पर नहीं दिखता';

  @override
  String get accessibilityIdleLogoutLabel => 'निष्क्रिय रहने पर लॉग आउट';

  @override
  String get accessibilityIdleLogoutSubtitle =>
      'इतने समय तक कोई क्लिक, कुंजी या स्क्रॉल न होने पर लॉग आउट हो जाता है। बिना सहेजा काम खो जाता है। कोई नहीं = लॉग इन बना रहेगा।';

  @override
  String accessibilityIdleLogoutMinutes(int count) {
    return '$count मिनट';
  }

  @override
  String get accessibilityIdleLogoutOneHour => '1 घंटा';

  @override
  String get backupAutoTitle => 'स्वचालित बैकअप';

  @override
  String get backupAutoOff => 'बंद';

  @override
  String get backupAutoHourly => 'हर घंटे';

  @override
  String get backupAutoDaily => 'हर दिन';

  @override
  String get backupAutoWeekly => 'हर सप्ताह';

  @override
  String get backupAutoMonthly => 'हर महीने';

  @override
  String backupAutoDayOfMonth(int day) {
    return 'तारीख $day';
  }

  @override
  String get backupAutoNote =>
      'ऐप खुला होने पर चलता है; बैकअप छूट जाए तो अगले लॉगिन पर पूछा जाता है। सबसे नए 5 और पिछले 7 दिनों में से हर दिन का एक बैकअप रखा जाता है। आपके बनाए बैकअप कभी नहीं हटाए जाते।';

  @override
  String get backupAutoNoneYet => 'अभी तक कोई स्वचालित बैकअप नहीं';

  @override
  String backupAutoLast(String date) {
    return 'पिछला स्वचालित बैकअप: $date';
  }

  @override
  String backupAutoFailedMessage(String error) {
    return 'स्वचालित बैकअप विफल: $error';
  }

  @override
  String get backupMissedTitle => 'बैकअप छूट गया';

  @override
  String get backupFailedTitle => 'बैकअप विफल';

  @override
  String backupMissedBody(String date) {
    return '$date का स्वचालित बैकअप नहीं बना, क्योंकि उस समय यह कंपनी ऐप में खुली नहीं थी।';
  }

  @override
  String get backupNowQuestion => 'क्या आप अभी बैकअप लेना चाहते हैं?';

  @override
  String get backupNowButton => 'अभी बैकअप लें';
}
