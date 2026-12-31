// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Nepali (`ne`).
class AppLocalizationsNe extends AppLocalizations {
  AppLocalizationsNe([String locale = 'ne']) : super(locale);

  @override
  String get appTitle => 'इनभोइसो';

  @override
  String get actionSave => 'सुरक्षित गर्नुहोस्';

  @override
  String get actionCancel => 'रद्द गर्नुहोस्';

  @override
  String get actionSkip => 'छोड्नुहोस्';

  @override
  String get actionNext => 'अर्को';

  @override
  String get actionBack => 'पछाडि';

  @override
  String get actionGetStarted => 'सुरु गर्नुहोस्';

  @override
  String get commonLanguage => 'भाषा';

  @override
  String get commonBeta => 'बिटा';

  @override
  String get commonSystemDefault => 'प्रणाली पूर्वनिर्धारित';

  @override
  String get commonTheme => 'थिम';

  @override
  String get themeLight => 'उज्यालो';

  @override
  String get themeDark => 'अँध्यारो';

  @override
  String get themeSystem => 'प्रणाली';

  @override
  String get onboardingStepCompanyTitle => 'कम्पनी';

  @override
  String get onboardingStepCompanySubtitle =>
      'आफ्नो व्यवसायको बारेमा बताउनुहोस्';

  @override
  String get onboardingStepInvoiceTitle => 'बीजक सेटिङ';

  @override
  String get onboardingStepInvoiceSubtitle =>
      'तपाईंको बीजक कसरी काम गर्छ भनी सेट गर्नुहोस्';

  @override
  String get onboardingStepPurchaseBillsTitle => 'खरिद बिल र आपूर्तिकर्ता';

  @override
  String get onboardingStepPurchaseBillsSubtitle =>
      'आपूर्तिकर्ता बिल र स्टक खरिद ट्र्याक गर्नुहोस् (वैकल्पिक)';

  @override
  String get onboardingStepAppearanceTitle => 'बीजक स्वरूप';

  @override
  String get onboardingStepAppearanceSubtitle =>
      'पृष्ठ साइज र टेम्प्लेट छान्नुहोस्';

  @override
  String get onboardingStepDoneTitle => 'सबै तयार';

  @override
  String get onboardingCompanyNameLabel => 'कम्पनीको नाम';

  @override
  String get onboardingCountryLabel => 'देश';

  @override
  String get onboardingLogoLabel => 'कम्पनी लोगो';

  @override
  String get onboardingCurrencyLabel => 'मुद्रा';

  @override
  String get onboardingDateFormatLabel => 'मिति ढाँचा';

  @override
  String get onboardingInvoiceStartingNumberLabel => 'बीजक सुरु नम्बर';

  @override
  String get onboardingLeadingZerosLabel => 'अग्रणी शून्य';

  @override
  String get onboardingLeadingZerosSubtitle =>
      'बीजक नम्बरलाई ८ अंकमा प्याड गर्नुहोस् (जस्तै 00000007)';

  @override
  String get onboardingDefaultTaxRateLabel => 'पूर्वनिर्धारित कर दर (%)';

  @override
  String get onboardingEnablePurchaseBillsSuppliersLabel =>
      'खरिद बिल र आपूर्तिकर्ता सक्षम गर्नुहोस्';

  @override
  String get onboardingEnablePurchaseBillsSuppliersSubtitle =>
      'ड्यासबोर्ड मेनुमा खरिद बिल र आपूर्तिकर्ता थप्छ। तपाईं यसलाई जुनसुकै बेला सेटिङमा परिवर्तन गर्न सक्नुहुन्छ।';

  @override
  String get onboardingPageSizeLabel => 'पृष्ठ साइज';

  @override
  String get onboardingTemplateLabel => 'बीजक टेम्प्लेट';

  @override
  String get onboardingDoneHeadline => 'तपाईं तयार हुनुहुन्छ!';

  @override
  String get onboardingDoneBody =>
      'तपाईंको कम्पनी, बीजक र टेम्प्लेट विवरणहरू सुरक्षित छन्। तपाईं यीमध्ये कुनै पनि पछि सेटिङबाट परिवर्तन गर्न सक्नुहुन्छ।';

  @override
  String get splashInitErrorTitle => 'सुरुवात त्रुटि';

  @override
  String splashInitErrorMessage(String error) {
    return 'डेटाबेस सुरु गर्न असफल।\n\n$error';
  }

  @override
  String get actionRetry => 'फेरि प्रयास गर्नुहोस्';

  @override
  String loadFailedMessage(String error) {
    return 'डाटा लोड गर्न सकिएन: $error';
  }

  @override
  String get splashInitializingMessage => 'एप सुरु हुँदैछ...';

  @override
  String get testGateNoInternetTitle =>
      'टेस्ट इन्स्टलरलाई प्रमाणित गर्न इन्टरनेट पहुँच चाहिन्छ।';

  @override
  String get testGateExpiredTitle => 'यो टेस्ट बिल्ड म्याद सकिएको छ।';

  @override
  String get testGateNoInternetSubtitle =>
      'इन्टरनेटमा जोडिनुहोस् र पुनः प्रयास गर्नुहोस्।';

  @override
  String testGateExpiredSubtitle(String email) {
    return 'सहयोगलाई सम्पर्क गर्नुहोस्: $email';
  }

  @override
  String get dashboardSessionExpiredMessage =>
      'निष्क्रियताको कारण सत्र समाप्त भयो।';

  @override
  String get dashboardUnknownTabLabel => 'अज्ञात ट्याब';

  @override
  String dashboardInvoiceLayoutTooltip(String layout) {
    return 'बीजक लेआउट: $layout — जानकारीको लागि ट्याप गर्नुहोस्';
  }

  @override
  String get dashboardLayoutNew => 'नयाँ';

  @override
  String get dashboardLayoutClassic => 'क्लासिक';

  @override
  String get dashboardInvoiceLayoutDialogTitle => 'बीजक लेआउट';

  @override
  String dashboardInvoiceLayoutDialogBody(String layout) {
    return 'तपाईं $layout \"नयाँ बीजक\" लेआउट प्रयोग गर्दै हुनुहुन्छ। तपाईं यसलाई सेटिङ > पहुँचयोग्यताबाट परिवर्तन गर्न सक्नुहुन्छ। नोट: बीचमा बदल्दा यो फारमका असुरक्षित परिवर्तनहरू हराउँछन्।';
  }

  @override
  String get actionClose => 'बन्द गर्नुहोस्';

  @override
  String get dashboardOpenSettingsAction => 'सेटिङ खोल्नुहोस्';

  @override
  String get dashboardCollapseSidebarTooltip => 'साइडबार संक्षिप्त गर्नुहोस्';

  @override
  String get dashboardExpandSidebarTooltip => 'साइडबार विस्तार गर्नुहोस्';

  @override
  String get navDashboard => 'ड्यासबोर्ड';

  @override
  String get navNewInvoice => 'नयाँ बीजक';

  @override
  String get navInvoices => 'बीजकहरू';

  @override
  String get navServices => 'नगद विनिमय सेवाहरू';

  @override
  String get navQuotations => 'कोटेसनहरू';

  @override
  String get navReceipts => 'रसिदहरू';

  @override
  String get navCreditNotes => 'क्रेडिट नोट';

  @override
  String get navDebitNotes => 'डेबिट नोट';

  @override
  String get navCustomers => 'ग्राहकहरू';

  @override
  String get navProducts => 'उत्पादनहरू';

  @override
  String get navReports => 'रिपोर्टहरू';

  @override
  String get navPurchaseBills => 'खरिद बिल';

  @override
  String get navSuppliers => 'आपूर्तिकर्ता';

  @override
  String get navSettings => 'सेटिङहरू';

  @override
  String get navMarketplace => 'मार्केटप्लेस';

  @override
  String get navNewBadge => 'नयाँ';

  @override
  String get dashboardMarketplaceBannerTitle => 'नयाँ: टेम्प्लेट मार्केटप्लेस';

  @override
  String get dashboardMarketplaceBannerSubtitle =>
      'तपाईंको व्यवसायका लागि व्यावसायिक इनभ्वाइस डिजाइन, निःशुल्क र प्रिमियम, इन्स्टल गर्न तयार।';

  @override
  String get dashboardMarketplaceBannerAction => 'टेम्प्लेट हेर्नुहोस्';

  @override
  String get dashboardRoleAdmin => 'एडमिन';

  @override
  String get dashboardRoleUser => 'प्रयोगकर्ता';

  @override
  String get dashboardSupportTooltip => 'सहयोग';

  @override
  String get buyMeCoffeeLabel => 'Buy me a coffee';

  @override
  String get supportInvoisoTitle => 'Invoiso लाई अघि बढ्न मद्दत गर्नुहोस्';

  @override
  String get supportInvoisoMessage =>
      'Invoiso ले तपाईंको काम सजिलो बनाउँछ भने, यसको विकासमा योगदान गर्ने विचार गर्नुहोस्। हरेक योगदानले प्रोजेक्टलाई अझ राम्रो बनाउन र सबैका लागि निःशुल्क राख्न मद्दत गर्छ।';

  @override
  String get supportCoffeeHint => 'कार्डबाट भुक्तानी, जुनसुकै देशबाट';

  @override
  String get supportGithubLabel => 'GitHub मा स्पोन्सर गर्नुहोस्';

  @override
  String get supportGithubHint => 'GitHub खाता चाहिन्छ';

  @override
  String get supportUpiLabel => 'UPI बाट योगदान गर्नुहोस्';

  @override
  String get supportUpiHint => 'भारत, जुनसुकै UPI एप';

  @override
  String get supportLinkFailedMessage =>
      'ब्राउजर खोल्न सकिएन। यो लिङ्क कपी गरेर आफैं खोल्नुहोस्:';

  @override
  String get dashboardLogoutTooltip => 'लगआउट';

  @override
  String get dashboardTestBuildBadge => 'टेस्ट बिल्ड';

  @override
  String get dashboardTestBadgeShort => 'टेस्ट';

  @override
  String get dashboardKeyboardShortcutsTitle => 'किबोर्ड सर्टकटहरू';

  @override
  String get dashboardShortcutsBannerTitle => 'नयाँ: किबोर्ड सर्टकटहरू';

  @override
  String get dashboardShortcutsBannerSubtitle =>
      'नयाँ बीजकको लागि Ctrl+Q, सुरक्षित गर्न Ctrl+S, र थप धेरै।';

  @override
  String get dashboardPurchaseBannerTitle => 'नयाँ: खरिद बिल र आपूर्तिकर्ता';

  @override
  String get dashboardPurchaseBannerSubtitle =>
      'आपूर्तिकर्ताका बिल दर्ता गर्नुहोस्, स्टक स्वतः अद्यावधिक गर्नुहोस्, र प्रत्येक आपूर्तिकर्तालाई तिर्न बाँकी रकम हेर्नुहोस्।';

  @override
  String get dashboardPurchaseBannerAction => 'सक्षम गर्नुहोस्';

  @override
  String get dashboardViewAllAction => 'सबै हेर्नुहोस्';

  @override
  String get dashboardLayoutBannerTitle => 'नयाँ: बहु ड्यासबोर्ड लेआउटहरू';

  @override
  String get dashboardLayoutBannerSubtitle =>
      'माथि-दायाँ रहेको ग्रिड आइकन प्रयोग गरी डिफल्ट, क्लासिक, बेन्टो, र सिम्पल फिड बीच स्विच गर्नुहोस्।';

  @override
  String get actionGotIt => 'बुझें';

  @override
  String get dashboardThemeBannerTitle => 'नयाँ: डार्क मोड';

  @override
  String get dashboardThemeBannerSubtitle =>
      'हामी यसलाई अझै सुधार्दैछौं — सेटिङ > कम्पनी जानकारीबाट यसलाई सक्रिय गर्नुहोस् र के मिलेन भन्नुहोस्।';

  @override
  String dashboardSupportBannerTitle(String count) {
    return 'तपाईंले $count बीजकहरू बनाउनुभयो!';
  }

  @override
  String get dashboardSupportBannerReviewSubtitle =>
      'Invoiso मन परिरहेको छ? एउटा छोटो समीक्षाले धेरै मद्दत गर्छ।';

  @override
  String get dashboardSupportBannerSupportSubtitle =>
      'Invoiso तपाईंको कामको हिस्सा भएजस्तो देखिन्छ। यदि यो उपयोगी भएको छ भने, उपयुक्त लागेको बेला प्रोजेक्टलाई सहयोग गर्ने विचार गर्नुहोस्।';

  @override
  String get dashboardReviewAction => 'समीक्षा गर्नुहोस्';

  @override
  String get dashboardSupportAction => 'योगदान गर्नुहोस्';

  @override
  String get dashboardOverviewTitle => 'ड्यासबोर्ड अवलोकन';

  @override
  String get actionRefresh => 'रिफ्रेस गर्नुहोस्';

  @override
  String get helpSearchTooltip => 'Search Help & Settings';

  @override
  String dashboardOutOfStockCountLabel(int count) {
    return '$count स्टकमा छैन';
  }

  @override
  String get dashboardRevenueCollectedLabel => 'संकलित राजस्व';

  @override
  String get dashboardOutstandingLabel => 'बाँकी';

  @override
  String dashboardOverdueCountLabel(int count) {
    return '$count म्याद नाघेको';
  }

  @override
  String get dashboardRecentInvoicesTitle => 'भर्खरका कागजातहरू';

  @override
  String get dashboardLastFiveInvoicesLabel => 'पछिल्लो ५ कागजातहरू';

  @override
  String get dashboardColDocumentNo => 'कागजात नं.';

  @override
  String get dashboardColType => 'प्रकार';

  @override
  String get dashboardNoInvoicesYetTitle => 'अझै बीजक छैन';

  @override
  String get dashboardNoInvoicesYetSubtitle =>
      'यहाँ हेर्न आफ्नो पहिलो बीजक सिर्जना गर्नुहोस्';

  @override
  String get actionView => 'हेर्नुहोस्';

  @override
  String get actionEdit => 'सम्पादन गर्नुहोस्';

  @override
  String get actionDuplicate => 'नक्कल बनाउनुहोस्';

  @override
  String get actionPdfPreview => 'PDF पूर्वावलोकन';

  @override
  String get actionDownloadPdf => 'PDF डाउनलोड गर्नुहोस्';

  @override
  String get actionPrint => 'प्रिन्ट गर्नुहोस्';

  @override
  String get actionPayment => 'भुक्तानी';

  @override
  String get actionDelete => 'मेटाउनुहोस्';

  @override
  String get actionRecordPayment => 'भुक्तानी रेकर्ड गर्नुहोस्';

  @override
  String dashboardDueDateLabel(String date) {
    return 'म्याद: $date';
  }

  @override
  String get labelInvoice => 'बीजक';

  @override
  String get labelQuotation => 'कोटेसन';

  @override
  String get labelReceipt => 'रसिद';

  @override
  String get labelDeliveryNote => 'डेलिभरी चलान';

  @override
  String get deliveryNoteAgainstInvoiceLabel => 'इनभ्वाइस # विरुद्ध';

  @override
  String get deliveryNoteTitleChallanLabel => 'डेलिभरी चलान';

  @override
  String get createInvoiceDeliveryNoteTitleLabel => 'डेलिभरी नोटको शीर्षक';

  @override
  String get invoiceSettingsDefaultDeliveryNoteTitleLabel =>
      'डेलिभरी नोटको पूर्वनिर्धारित शीर्षक';

  @override
  String get invoiceSettingsDeliveryNoteLayoutLabel => 'डेलिभरी नोट लेआउट';

  @override
  String get deliveryNoteLayoutSameAsInvoice => 'इनभ्वाइस जस्तै (मूल्यसहित)';

  @override
  String get deliveryNoteLayoutSimpleChallan => 'सरल चलान (मूल्यसहित, GST)';

  @override
  String get deliveryNoteLayoutChallanNoPrices => 'सरल चलान (मूल्य बिना)';

  @override
  String get navDeliveryNotes => 'डेलिभरी चलान';

  @override
  String get deliveryNoteStatusOpen => 'खुला';

  @override
  String get deliveryNoteStatusDelivered => 'डेलिभर भयो';

  @override
  String get deliveryNoteStatusCancelled => 'रद्द';

  @override
  String get deliveryNoteStatusInvoiced => 'इनभ्वाइस बन्यो';

  @override
  String get deliveryNoteMarkDeliveredAction => 'डेलिभर भएको चिन्ह लगाउनुहोस्';

  @override
  String get deliveryNoteCancelAction => 'डेलिभरी चलान रद्द गर्नुहोस्';

  @override
  String get deliveryNoteHideCancelledLabel => 'रद्द डेलिभरी चलान लुकाउनुहोस्';

  @override
  String deliveryNoteCancelConfirmBody(String number) {
    return 'डेलिभरी चलान #$number रद्द गर्ने? यो फिर्ता गर्न सकिँदैन। स्टक परिवर्तन हुँदैन।';
  }

  @override
  String deliveryNoteRestoreBlocked(String number) {
    return 'डेलिभरी चलान #$number ट्र्यासमै रहन्छ: यसको इनभ्वाइस रद्द छ वा ट्र्यासमा छ, वा त्यसमा पहिले नै अर्को सक्रिय डेलिभरी चलान छ।';
  }

  @override
  String get deliveryNoteCreateAction => 'डेलिभरी चलान बनाउनुहोस्';

  @override
  String deliveryNoteBadge(String number) {
    return 'DC #$number';
  }

  @override
  String deliveryNoteBlocksInvoiceMessage(String invoice, String note) {
    return 'इनभ्वाइस #$invoice मा डेलिभरी चलान #$note छ। पहिले डेलिभरी चलान रद्द गर्नुहोस्।';
  }

  @override
  String deliveryNoteAlreadyExists(String invoice, String note) {
    return 'इनभ्वाइस #$invoice मा पहिले नै डेलिभरी चलान #$note छ।';
  }

  @override
  String dashboardWelcomeBackMessage(String username) {
    return 'फेरि स्वागत छ, $username';
  }

  @override
  String get dashboardBusinessGlanceSubtitle =>
      'तपाईंको व्यवसायको एक झलक यहाँ छ';

  @override
  String get dashboardDueSoonTitle => 'चाँडै म्याद सकिने';

  @override
  String dashboardInvoiceCountLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count बीजकहरू',
      one: '1 बीजक',
    );
    return '$_temp0';
  }

  @override
  String get dashboardTodayTomorrowLabel => 'आज र भोलि';

  @override
  String get dashboardDueTodayBadge => 'आज म्याद';

  @override
  String get dashboardDueTomorrowBadge => 'भोलि म्याद';

  @override
  String get dashboardOverdueSectionTitle => 'म्याद नाघेको';

  @override
  String get dashboardOldestFirstLabel => 'पुरानो पहिले';

  @override
  String dashboardDaysOverdueLabel(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days दिन म्याद नाघेको',
      one: '1 दिन म्याद नाघेको',
    );
    return '$_temp0';
  }

  @override
  String get dashboardNewStockQuantityLabel => 'नयाँ स्टक परिमाण';

  @override
  String get actionUpdate => 'अपडेट गर्नुहोस्';

  @override
  String get labelService => 'सेवा';

  @override
  String get labelProduct => 'उत्पादन';

  @override
  String dashboardStockLabel(num count) {
    return 'स्टक: $count';
  }

  @override
  String get actionUpdateStock => 'स्टक अपडेट गर्नुहोस्';

  @override
  String get paymentStatusPaid => 'भुक्तानी भयो';

  @override
  String get paymentStatusPartial => 'आंशिक';

  @override
  String get paymentStatusUnpaid => 'भुक्तानी नभएको';

  @override
  String get dashboardDuplicateInvoiceTitle => 'बीजक नक्कल गर्नुहोस्';

  @override
  String dashboardDuplicateInvoiceBody(String number, String customerName) {
    return 'बीजक #$number\n($customerName) को प्रतिलिपि यसरी बनाउनुहोस्:';
  }

  @override
  String get dashboardDeleteInvoiceTitle => 'बीजक मेटाउनुहोस्';

  @override
  String dashboardDeleteInvoiceBody(String number) {
    return 'के तपाईं बीजक #$number मेटाउन निश्चित हुनुहुन्छ? यो कार्य पूर्ववत गर्न सकिँदैन।';
  }

  @override
  String get dashboardLayoutTooltip => 'ड्यासबोर्ड लेआउट';

  @override
  String get dashboardLayoutDefaultTitle => 'डिफल्ट';

  @override
  String get dashboardLayoutDefaultSubtitle => 'मूल लेआउट';

  @override
  String get dashboardLayoutClassicSubtitle => 'चार्ट + KPI ग्रिड';

  @override
  String get dashboardLayoutBentoTitle => 'बेन्टो';

  @override
  String get dashboardLayoutBentoSubtitle => 'मुख्य चार्ट + कार्ड ग्रिड';

  @override
  String get dashboardLayoutSimpleTitle => 'सिम्पल फिड';

  @override
  String get dashboardLayoutSimpleSubtitle => 'सफा सूची दृश्य';

  @override
  String get dashboardTotalInvoicesLabel => 'कुल बीजकहरू';

  @override
  String get dashboardRevenueLast6MonthsTitle => 'राजस्व — विगत ६ महिना';

  @override
  String get dashboardNoPaymentDataYetLabel => 'अझै भुक्तानी डेटा छैन';

  @override
  String get dashboardFinancialOverviewTitle => 'वित्तीय सिंहावलोकन';

  @override
  String get dashboardCollectedLabel => 'संकलित';

  @override
  String dashboardInvoiceCountOverdueLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count बीजकहरू म्याद नाघेको',
      one: '1 बीजक म्याद नाघेको',
    );
    return '$_temp0';
  }

  @override
  String dashboardLastNLabel(int n) {
    return 'पछिल्लो $n';
  }

  @override
  String get labelCustomer => 'ग्राहक';

  @override
  String get labelAmount => 'रकम';

  @override
  String get dashboardZeroLeftLabel => '0 बाँकी';

  @override
  String get labelStock => 'स्टक';

  @override
  String get actionPay => 'तिर्नुहोस्';

  @override
  String get dashboardQuickActionsTitle => 'द्रुत कार्यहरू';

  @override
  String get dashboardPdfActionsTooltip => 'PDF कार्यहरू';

  @override
  String get dashboardActionsTooltip => 'कार्यहरू';

  @override
  String get dashboardTopCustomersTitle => 'शीर्ष ग्राहकहरू';

  @override
  String get dashboardTopProductsTitle => 'शीर्ष उत्पादनहरू';

  @override
  String dashboardUnitsLabel(String qty) {
    return '$qty इकाइ';
  }

  @override
  String get dashboardBetaBadge => 'बिटा';

  @override
  String get dashboardOutOfStockSectionTitle => 'स्टक सकिएको';

  @override
  String dashboardItemCountLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count वस्तुहरू',
      one: '1 वस्तु',
    );
    return '$_temp0';
  }

  @override
  String get dashboardTapToRestockLabel => 'पुनः स्टक गर्न ट्याप गर्नुहोस्';

  @override
  String get createInvoiceUnsavedChangesTitle => 'असुरक्षित परिवर्तनहरू';

  @override
  String get createInvoiceUnsavedChangesMessage =>
      'यस बीजकमा असुरक्षित परिवर्तनहरू छन्। बाहिर जानुअघि सुरक्षित गर्नुहोस्?';

  @override
  String get createInvoiceKeepEditingButton => 'सम्पादन जारी राख्नुहोस्';

  @override
  String get actionDiscard => 'त्याग्नुहोस्';

  @override
  String createInvoiceErrorLoadingDataMessage(String e) {
    return 'डेटा लोड गर्दा त्रुटि: $e';
  }

  @override
  String get createInvoiceInsufficientStockTitle => 'अपर्याप्त स्टक';

  @override
  String createInvoiceInsufficientStockMessage(num stock, double qty) {
    return 'केवल $stock इकाई उपलब्ध छ। फेरि पनि $qty थप्ने?';
  }

  @override
  String get createInvoiceAddAnywayButton => 'फेरि पनि थप्नुहोस्';

  @override
  String get createInvoiceOutOfStockTitle => 'स्टक सकियो';

  @override
  String createInvoiceOutOfStockMessage(String name) {
    return '$name स्टकमा छैन। फेरि पनि थप्ने?';
  }

  @override
  String get createInvoiceUnlimitedStockLabel => 'असीमित स्टक';

  @override
  String createInvoiceAvailableStockLabel(num stock) {
    return 'उपलब्ध स्टक: $stock';
  }

  @override
  String get fieldDiscountLabel => 'छुट';

  @override
  String get fieldUnitPriceOverrideLabel => 'एकाइ मूल्य (ओभरराइड)';

  @override
  String get fieldExtraCostLabel => 'थप लागत (वैकल्पिक)';

  @override
  String get fieldInsertAtPositionLabel => 'यस स्थानमा राख्नुहोस्';

  @override
  String get actionAdd => 'थप्नुहोस्';

  @override
  String get createInvoiceProductAlreadyAddedMessage =>
      'यो उत्पादन पहिले नै थपिसकिएको छ';

  @override
  String get createInvoiceCustomerNameRequiredMessage =>
      'कृपया ग्राहकको नाम दिनुहोस्';

  @override
  String get createInvoiceAtLeastOneItemRequiredMessage =>
      'कृपया कम्तीमा एउटा वस्तु थप्नुहोस्';

  @override
  String createInvoiceCreatedSuccessMessage(String invoiceTypeLabel) {
    return '$invoiceTypeLabel सफलतापूर्वक सिर्जना गरियो!';
  }

  @override
  String createInvoiceErrorCreatingMessage(String e) {
    return 'बीजक सिर्जना गर्दा त्रुटि: $e';
  }

  @override
  String get createInvoiceEditItemTitle => 'वस्तु सम्पादन गर्नुहोस्';

  @override
  String get createInvoiceCustomItemTitle => 'अनुकूल वस्तु';

  @override
  String get fieldItemNameLabel => 'वस्तुको नाम';

  @override
  String get fieldAliasForPdfLabel => 'उपनाम (PDF का लागि)';

  @override
  String get fieldUnitPriceLabel => 'एकाइ मूल्य';

  @override
  String get fieldRateLabel => 'दर';

  @override
  String get fieldTaxRateLabel => 'कर दर (%)';

  @override
  String get fieldPriceIncludesTaxLabel => 'मूल्यमा कर समावेश छ';

  @override
  String get createInvoicePhoneAlreadyInUseTitle =>
      'फोन नम्बर पहिले नै प्रयोगमा छ';

  @override
  String createInvoicePhoneAlreadyInUseMessage(String ownerName) {
    return 'यो फोन नम्बर \"$ownerName\" को हो।\n\nयो ग्राहकलाई अरूको भइसकेको फोन नम्बरसँग सुरक्षित गर्न सकिँदैन।';
  }

  @override
  String get actionOk => 'ठिक छ';

  @override
  String get createInvoiceCustomerNameRequiredBeforeSavingMessage =>
      'सुरक्षित गर्नुअघि कृपया ग्राहकको नाम प्रविष्ट गर्नुहोस्';

  @override
  String get createInvoicePhoneChangedTitle => 'फोन नम्बर परिवर्तन भयो';

  @override
  String createInvoicePhoneChangedMessage(String name) {
    return '\"$name\" को फोन नम्बर परिवर्तन भयो।\n\nतिनको अवस्थित रेकर्ड अद्यावधिक गर्ने, वा यी विवरणहरूलाई नयाँ ग्राहकको रूपमा सुरक्षित गर्ने?';
  }

  @override
  String get createInvoiceSaveAsNewButton => 'नयाँको रूपमा सुरक्षित गर्नुहोस्';

  @override
  String get createInvoiceUpdateExistingButton => 'अवस्थित अद्यावधिक गर्नुहोस्';

  @override
  String createInvoiceCustomerUpdatedMessage(String name) {
    return '$name ग्राहक सूचीमा अद्यावधिक गरियो';
  }

  @override
  String get createInvoiceCustomerAlreadyExistsTitle =>
      'ग्राहक पहिले नै अवस्थित छ';

  @override
  String createInvoiceCustomerAlreadyExistsMessage(String name) {
    return '\"$name\" यो फोन नम्बरसँग पहिले नै सुरक्षित छ।\n\nतिनको अवस्थित विवरण प्रयोग गर्ने, वा हालको जानकारीले रेकर्ड अद्यावधिक गर्ने?';
  }

  @override
  String get createInvoiceUseExistingButton => 'अवस्थित प्रयोग गर्नुहोस्';

  @override
  String createInvoiceUsingExistingCustomerMessage(String name) {
    return 'अवस्थित ग्राहक \"$name\" प्रयोग गर्दै';
  }

  @override
  String createInvoiceCustomerSavedMessage(String name) {
    return '$name ग्राहक सूचीमा सुरक्षित गरियो';
  }

  @override
  String get createInvoiceCustomerRecordGoneMessage =>
      'ग्राहक रेकर्ड अब अवस्थित छैन';

  @override
  String get createInvoiceCustomerRefreshedMessage => 'ग्राहक विवरण ताजा गरियो';

  @override
  String get fieldLabelLabel => 'लेबल';

  @override
  String get hintLabelExample => 'जस्तै ढुवानी';

  @override
  String get tooltipRemove => 'हटाउनुहोस्';

  @override
  String get createInvoiceAddRowButton => 'पङ्क्ति थप्नुहोस्';

  @override
  String get fieldDiscountPerUnitLabel => 'प्रति एकाइ छुट';

  @override
  String get createInvoiceDiscountPerUnitFormulaOn => '(मूल्य − छुट) × परिमाण';

  @override
  String get createInvoiceDiscountPerUnitFormulaOff => '(मूल्य × परिमाण) − छुट';

  @override
  String get createInvoicePrevBalanceShortLabel => 'अघिल्लो बाँकी';

  @override
  String get createInvoicePreviousBalanceDueLabel => 'अघिल्लो बाँकी रकम';

  @override
  String get createInvoicePaymentSectionLabel => 'भुक्तानी';

  @override
  String get createInvoiceBalanceDueLabel => 'बाँकी रकम';

  @override
  String createInvoicePaymentNotRecordedMessage(String error) {
    return 'बीजक सुरक्षित भयो, तर भुक्तानी रेकर्ड भएन: $error. यसलाई बीजक सूचीबाट थप्नुहोस्।';
  }

  @override
  String createInvoiceSavedEarlierMessage(String number) {
    return '$number तपाईंको अघिल्लो प्रयासमा नै सुरक्षित भइसकेको छ (जवाफ आउनुअघि जडान टुट्यो)। त्यसपछिका परिवर्तनहरू सुरक्षित भएनन् — थप्न यसलाई सम्पादन गर्नुहोस्।';
  }

  @override
  String get createInvoiceDueShortLabel => 'बाँकी';

  @override
  String get createInvoiceTotalDueLabel => 'कुल बाँकी';

  @override
  String createInvoiceUpdatedSuccessMessage(String invoiceTypeLabel) {
    return '$invoiceTypeLabel सफलतापूर्वक अद्यावधिक गरियो!';
  }

  @override
  String createInvoiceTotalBelowPaidMessage(String paid) {
    return 'नयाँ जम्मा पहिले नै भुक्तानी भएको $paid भन्दा कम छ। पहिले भुक्तानी लागू गर्नुहोस् मा भुक्तानी मेटाउनुहोस्, वा जम्मा यो रकम बराबर वा बढी राख्नुहोस्।';
  }

  @override
  String createInvoiceErrorUpdatingMessage(String e) {
    return 'बीजक अद्यावधिक गर्दा त्रुटि: $e';
  }

  @override
  String createInvoiceCreatedHeadline(String invoiceTypeLabel) {
    return '$invoiceTypeLabel सफलतापूर्वक सिर्जना गरियो!';
  }

  @override
  String createInvoiceIdLabel(String invoiceTypeLabel, String invoiceNumber) {
    return '$invoiceTypeLabel आईडी: $invoiceNumber';
  }

  @override
  String get createInvoiceViewDetailsLabel => 'विवरण हेर्नुहोस्';

  @override
  String get createInvoicePreviewPdfLabel => 'PDF पूर्वावलोकन';

  @override
  String get createInvoicePreviewPdfTooltip =>
      'PDF पूर्वावलोकन (सर्टकट: Ctrl+o)';

  @override
  String get createInvoicePrintPdfLabel => 'PDF प्रिन्ट गर्नुहोस्';

  @override
  String get createInvoicePrintPdfTooltip =>
      'PDF प्रिन्ट गर्नुहोस् (सर्टकट: Ctrl+p)';

  @override
  String get actionDismiss => 'खारेज गर्नुहोस्';

  @override
  String get createInvoiceCreateNewInvoiceButton =>
      'नयाँ बीजक सिर्जना गर्नुहोस् (सर्टकट: Ctrl+q)';

  @override
  String createInvoiceAppBarTitle(String invoiceTypeLabel) {
    return 'नयाँ $invoiceTypeLabel सिर्जना गर्नुहोस्';
  }

  @override
  String get commonLoadingDataMessage => 'डेटा लोड हुँदैछ...';

  @override
  String get createInvoiceAddItemBeforeCreatingMessage =>
      'बीजक सिर्जना गर्नुअघि कम्तीमा एउटा वस्तु थप्नुहोस्।';

  @override
  String createInvoiceCreatedTitleShort(String invoiceTypeLabel) {
    return '$invoiceTypeLabel सिर्जना गरियो';
  }

  @override
  String createInvoiceEditTitle(String invoiceTypeLabel) {
    return '$invoiceTypeLabel सम्पादन गर्नुहोस्';
  }

  @override
  String createInvoiceDuplicateAsTitle(String invoiceTypeLabel) {
    return '$invoiceTypeLabel को रूपमा नक्कल गर्नुहोस्';
  }

  @override
  String get createInvoiceNewShortLabel => 'नयाँ';

  @override
  String get createInvoiceNewInvoiceShortcutLabel =>
      'नयाँ बीजक (सर्टकट: Ctrl+q)';

  @override
  String get createInvoiceSavingEllipsisLabel => 'सुरक्षित गर्दै...';

  @override
  String get createInvoiceSaveCustomerLabel => 'ग्राहक सुरक्षित गर्नुहोस्';

  @override
  String get createInvoiceSelectExistingCustomerButton =>
      'अवस्थितबाट चयन गर्नुहोस्';

  @override
  String get createInvoiceRefreshCustomerTooltip =>
      'सुरक्षित ग्राहकबाट ताजा गर्नुहोस्';

  @override
  String get createInvoiceClearCustomerTooltip => 'ग्राहक चयन खाली गर्नुहोस्';

  @override
  String get fieldCustomerNameRequiredLabel => 'ग्राहकको नाम *';

  @override
  String get fieldBusinessNameLabel => 'व्यवसायको नाम';

  @override
  String get fieldPhoneLabel => 'फोन';

  @override
  String get fieldGstinVatLabel => 'जीएसटीआईएन / भ्याट';

  @override
  String get fieldEmailLabel => 'इमेल';

  @override
  String get fieldAddressLabel => 'ठेगाना';

  @override
  String get tooltipEditInLargerView => 'ठूलो दृश्यमा सम्पादन गर्नुहोस्';

  @override
  String get createInvoiceChooseCustomerTitle => 'ग्राहक छान्नुहोस्';

  @override
  String get createInvoiceSearchCustomerLabel => 'ग्राहक खोज्नुहोस्';

  @override
  String get createInvoiceNoCustomersFoundMessage => 'कुनै ग्राहक फेला परेन';

  @override
  String createInvoiceDetailsHeading(String invoiceTypeLabel) {
    return '$invoiceTypeLabel विवरण';
  }

  @override
  String get createInvoiceTypeFieldLabel => 'बीजक प्रकार';

  @override
  String get createInvoiceTypeLockedHelperText =>
      'सिर्जना गरेपछि प्रकार परिवर्तन गर्न सकिँदैन';

  @override
  String get createInvoiceOrderDateLabel => 'अर्डर मिति';

  @override
  String get createInvoiceOrderTimeLabel => 'अर्डर समय';

  @override
  String get createInvoiceDueDateLabel => 'अन्तिम मिति';

  @override
  String get createInvoiceGstTitleLabel => 'जीएसटी शीर्षक';

  @override
  String get createInvoiceTaxTitleLabel => 'कर शीर्षक';

  @override
  String get gstTitleTaxInvoiceLabel => 'कर बीजक';

  @override
  String get gstTitleBillOfSupplyLabel => 'आपूर्ति बिल';

  @override
  String get gstTitleInvoiceCumBillLabel => 'बीजक-सह-आपूर्ति बिल';

  @override
  String get gstTitleCashBillLabel => 'Cash Bill';

  @override
  String get gstTitleCreditNoteLabel => 'क्रेडिट नोट';

  @override
  String get gstTitleDebitNoteLabel => 'डेबिट नोट';

  @override
  String get gstTitleRevisedInvoiceLabel => 'संशोधित बीजक';

  @override
  String get createInvoiceSearchProductLabel =>
      'उत्पादन वा सेवा खोज्नुहोस् र थप्नुहोस् (Ctrl+F)';

  @override
  String get createInvoiceCustomItemButton => 'अनुकूल वस्तु (Ctrl+M)';

  @override
  String get createInvoiceNoProductsFoundMessage => 'कुनै उत्पादन फेला परेन';

  @override
  String createInvoiceItemAlreadyInProductListMessage(String name) {
    return '\"$name\" पहिले नै उत्पादन सूचीमा छ';
  }

  @override
  String createInvoiceProductSavedMessage(String name) {
    return '$name उत्पादन सूचीमा सुरक्षित गरियो';
  }

  @override
  String get createInvoiceSaveToProductListTooltip =>
      'उत्पादन सूचीमा सुरक्षित गर्नुहोस्';

  @override
  String get tooltipEditItem => 'वस्तु सम्पादन गर्नुहोस्';

  @override
  String get tooltipRemoveItem => 'वस्तु हटाउनुहोस्';

  @override
  String get createInvoiceNoItemsAddedMessage =>
      'अहिलेसम्म कुनै वस्तु थपिएको छैन';

  @override
  String get createInvoiceSearchHintMessage =>
      'तल खोज्नुहोस् वा Ctrl+F थिच्नुहोस्';

  @override
  String get createInvoiceDiscountFieldLabel => 'बीजक छुट';

  @override
  String get discountTypeAmountShortLabel => 'रकम';

  @override
  String get createInvoiceNotesOptionalLabel => 'नोटहरू (वैकल्पिक)';

  @override
  String get createInvoiceNotesHint => 'भुक्तानी सर्तहरू, धन्यवाद सन्देश…';

  @override
  String get createInvoiceNotesTitle => 'नोटहरू';

  @override
  String get createInvoicePrivateNotesLabel =>
      'निजी टिप्पणीहरू (तपाईंलाई मात्र देखिने)';

  @override
  String get createInvoicePrivateNotesHint =>
      'इनभ्वाइस वा रसिदमा कहिल्यै छापिँदैन';

  @override
  String get invoiceDetailsPrivateNotesTitle => 'निजी टिप्पणीहरू';

  @override
  String get invoiceCsvColumnsDialogTitle => 'CSV स्तम्भहरू छान्नुहोस्';

  @override
  String get invoiceCsvColumnsSelectAll => 'सबै छान्नुहोस्';

  @override
  String get invoiceCsvColumnsPrivateHint =>
      'तपाईंलाई मात्र देखिन्छ — फाइल साझा गर्दा नछान्नुहोस्';

  @override
  String get attachmentsTitle => 'संलग्नकहरू';

  @override
  String get backupPhotosNote =>
      'डाटाबेस ब्याकअपमा इनभ्वाइसका फोटोहरू समावेश हुन्छन्। JSON निर्यातमा डाटा मात्र हुन्छ — फोटो हुँदैन।';

  @override
  String get pdfSettingsAttachmentLayoutLabel => 'संलग्न फोटोको लेआउट';

  @override
  String get pdfSettingsAttachmentLayoutGrid => 'ग्रिड';

  @override
  String get pdfSettingsAttachmentLayoutList => 'सूची';

  @override
  String get pdfSettingsAttachmentLayoutHelpText =>
      'ग्राहक फोटोहरू संलग्नक खण्डमा कसरी छापिन्छन्। सूचीमा प्रत्येक पङ्क्तिमा एउटा फोटो र त्यसको क्याप्सन देखिन्छ।';

  @override
  String attachmentsTabCustomer(int count, int limit) {
    return 'ग्राहक ($count/$limit)';
  }

  @override
  String attachmentsTabPrivate(int count) {
    return 'निजी ($count)';
  }

  @override
  String get attachmentsCustomerSubtitle => 'इनभ्वाइस PDF मा देखाइन्छ';

  @override
  String get attachmentsPrivateSubtitle =>
      'तपाईंलाई मात्र देखिन्छ — इनभ्वाइसमा कहिल्यै होइन';

  @override
  String get attachmentsEmptyHint => 'अहिलेसम्म फोटो छैन — थप्न + थिच्नुहोस्';

  @override
  String get attachmentsAddTitle => 'फोटो थप्नुहोस्';

  @override
  String get attachmentsAddAsLabel => 'यसरी थप्नुहोस्';

  @override
  String get attachmentsAddAsCustomer => 'ग्राहकलाई देखाउने';

  @override
  String get attachmentsAddAsPrivate => 'निजी';

  @override
  String attachmentsCustomerFullHint(int limit) {
    return '$limit/$limit भरियो';
  }

  @override
  String get attachmentsTakePhoto => 'फोटो खिच्नुहोस्';

  @override
  String get attachmentsChooseGallery => 'ग्यालरीबाट छान्नुहोस्';

  @override
  String get attachmentsChooseFiles => 'फाइलहरू छान्नुहोस्';

  @override
  String get attachmentsCaptionHint => 'क्याप्सन थप्नुहोस्';

  @override
  String get attachmentsMoveToPrivate => 'निजीमा सार्नुहोस्';

  @override
  String get attachmentsMoveToCustomer => 'ग्राहकमा सार्नुहोस्';

  @override
  String get attachmentsMoveLeft => 'बायाँ सार्नुहोस्';

  @override
  String get attachmentsMoveRight => 'दायाँ सार्नुहोस्';

  @override
  String get attachmentsDeleteTitle => 'यो फोटो मेटाउने?';

  @override
  String attachmentsLimitReachedMessage(int limit, int skipped) {
    return '$limit वटा ग्राहक फोटो मात्र अनुमति छ — $skipped थपिएन';
  }

  @override
  String get attachmentsDiscardTitle => 'संलग्नकका परिवर्तनहरू त्याग्ने?';

  @override
  String get attachmentsDiscardBody =>
      'यहाँ थपिएका, हटाइएका वा सम्पादन गरिएका फोटोहरू हराउनेछन्।';

  @override
  String get attachmentsMissingFile => 'फाइल भेटिएन';

  @override
  String attachmentsSaveFailedMessage(String error) {
    return 'संलग्नकहरू सुरक्षित गर्न सकिएन: $error';
  }

  @override
  String attachmentsSummary(int publicCount, int privateCount) {
    return '$publicCount ग्राहक · $privateCount निजी';
  }

  @override
  String get attachmentsNone => 'फोटो छैन';

  @override
  String get attachmentsManage => 'व्यवस्थापन';

  @override
  String get attachmentsDone => 'सम्पन्न';

  @override
  String attachmentsMenuLabel(int count) {
    return 'संलग्नकहरू ($count)';
  }

  @override
  String get createInvoiceHideNumberInPdfLabel =>
      'PDF मा बीजक नम्बर लुकाउनुहोस्';

  @override
  String get createInvoiceCustomNumberLabel => 'अनुकूल नम्बर (वैकल्पिक)';

  @override
  String get createInvoiceCustomNumberHint =>
      'जस्तै QUO-2026-014 — यसको सट्टा PDF मा देखाइनेछ';

  @override
  String get createInvoiceEnableTaxLabel => 'कर सक्षम गर्नुहोस्';

  @override
  String get createInvoiceGlobalRateTooltip => 'विश्वव्यापी दर';

  @override
  String get createInvoicePerItemRateTooltip => 'प्रति वस्तु दर';

  @override
  String get createInvoiceDefaultTaxRateLabel => 'पूर्वनिर्धारित कर दर';

  @override
  String get createInvoiceTaxRateFromProductMessage =>
      'प्रत्येक उत्पादनबाट कर दर';

  @override
  String get createInvoiceInterStateLabel => 'Interstate supply (IGST)';

  @override
  String get createInvoicePaymentUpiAccountLabel => 'भुक्तानी युपिआई खाता';

  @override
  String get commonNoneLabel => 'कुनै पनि होइन';

  @override
  String get createInvoiceBankAccountLabel => 'बैंक खाता';

  @override
  String get fieldSubtotalLabel => 'उप-जम्मा';

  @override
  String get createInvoiceDiscountColonLabel => 'छुट:';

  @override
  String get fieldTaxLabel => 'कर';

  @override
  String get createInvoiceExtraCostFallbackLabel => 'थप लागत';

  @override
  String createInvoiceDiscountPercentLabel(String toStringAsFixed) {
    return 'बीजक छुट ($toStringAsFixed%):';
  }

  @override
  String get createInvoiceInvoiceDiscountColonLabel => 'बीजक छुट:';

  @override
  String get fieldTotalLabel => 'जम्मा';

  @override
  String get createInvoicePreviewLabel => 'पूर्वावलोकन';

  @override
  String get createInvoicePreviewTooltip => 'पूर्वावलोकन (सर्टकट: Ctrl+o)';

  @override
  String get createInvoiceDownloadLabel => 'डाउनलोड गर्नुहोस्';

  @override
  String get createInvoicePrintTooltip => 'प्रिन्ट गर्नुहोस् (सर्टकट: Ctrl+p)';

  @override
  String get fieldUnitOverrideLabel => 'एकाइ (ओभरराइड)';

  @override
  String get commonCustomEllipsisLabel => 'अनुकूल…';

  @override
  String get fieldCustomUnitLabel => 'अनुकूल एकाइ';

  @override
  String get invoiceMgmtMoveToTrashTitle => 'ट्र्यासमा सार्नुहोस्';

  @override
  String invoiceMgmtMoveToTrashBody(String number) {
    return 'बीजक #$number लाई ट्र्यासमा सार्ने हो?';
  }

  @override
  String get invoiceMgmtMovedToTrashMessage => 'बीजक ट्र्यासमा सारियो।';

  @override
  String invoiceMgmtFailedToLoadMessage(String error) {
    return 'बीजकहरू लोड गर्न असफल: $error';
  }

  @override
  String invoiceMgmtExportToCsvTitle(String type) {
    return '$type लाई CSV मा निर्यात गर्नुहोस्';
  }

  @override
  String get invoiceMgmtExportAllRecordsLabel => 'सबै रेकर्ड निर्यात गर्नुहोस्';

  @override
  String get invoiceMgmtFilterByDateRangeLabel =>
      'वा मिति दायराद्वारा फिल्टर गर्नुहोस्:';

  @override
  String get invoiceMgmtFromDateLabel => 'देखि मिति';

  @override
  String get invoiceMgmtToDateLabel => 'सम्म मिति';

  @override
  String get invoiceMgmtDateRangeInvalidMessage =>
      'सम्म मिति देखि मिति भन्दा पछि हुनुपर्छ।';

  @override
  String get actionExport => 'निर्यात गर्नुहोस्';

  @override
  String invoiceMgmtExportedRecordsMessage(int count, String path) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count रेकर्डहरू यहाँ निर्यात गरियो: $path',
      one: '1 रेकर्ड यहाँ निर्यात गरियो: $path',
    );
    return '$_temp0';
  }

  @override
  String invoiceMgmtExportFailedMessage(String error) {
    return 'निर्यात असफल: $error';
  }

  @override
  String invoiceMgmtBulkMoveToTrashBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count बीजकहरू ट्र्यासमा सार्ने हो?',
      one: '1 बीजक ट्र्यासमा सार्ने हो?',
    );
    return '$_temp0';
  }

  @override
  String invoiceMgmtBulkMovedToTrashMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count बीजकहरू ट्र्यासमा सारियो।',
      one: '1 बीजक ट्र्यासमा सारियो।',
    );
    return '$_temp0';
  }

  @override
  String invoiceMgmtBulkDeleteFailedMessage(String error) {
    return 'बल्क मेटाउने कार्य असफल: $error';
  }

  @override
  String invoiceMgmtBulkExportedCsvMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count बीजकहरू CSV मा निर्यात गरियो',
      one: '1 बीजक CSV मा निर्यात गरियो',
    );
    return '$_temp0';
  }

  @override
  String invoiceMgmtCsvExportFailedMessage(String error) {
    return 'CSV निर्यात असफल: $error';
  }

  @override
  String get invoiceMgmtDownloadPdfsTitle => 'PDF हरू डाउनलोड गर्नुहोस्';

  @override
  String invoiceMgmtSavePdfsPromptMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'तपाईं $count PDF हरू कसरी सुरक्षित गर्न चाहनुहुन्छ?',
      one: 'तपाईं 1 PDF कसरी सुरक्षित गर्न चाहनुहुन्छ?',
    );
    return '$_temp0';
  }

  @override
  String get invoiceMgmtSaveToFolderLabel => 'फोल्डरमा सुरक्षित गर्नुहोस्';

  @override
  String get invoiceMgmtSaveAsZipLabel => 'ZIP का रूपमा सुरक्षित गर्नुहोस्';

  @override
  String get invoiceMgmtChooseFolderDialogTitle =>
      'PDF सुरक्षित गर्न फोल्डर छान्नुहोस्';

  @override
  String get invoiceMgmtSaveZipDialogTitle => 'ZIP फाइल सुरक्षित गर्नुहोस्';

  @override
  String get invoiceMgmtCreatingZipLabel => 'ZIP बनाउँदै';

  @override
  String get invoiceMgmtGeneratingPdfsLabel => 'PDF हरू उत्पन्न गर्दै';

  @override
  String invoiceMgmtProcessingPdfsMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count PDF हरू प्रक्रिया गर्दै...',
      one: '1 PDF प्रक्रिया गर्दै...',
    );
    return '$_temp0';
  }

  @override
  String invoiceMgmtSavedToMessage(String path) {
    return 'यहाँ सुरक्षित गरियो: $path';
  }

  @override
  String invoiceMgmtPdfExportFailedMessage(String error) {
    return 'PDF निर्यात असफल: $error';
  }

  @override
  String get invoiceMgmtDownloadByFilterTitle =>
      'फिल्टरद्वारा PDF डाउनलोड गर्नुहोस्';

  @override
  String get invoiceMgmtByDateLabel => 'मितिद्वारा';

  @override
  String get invoiceMgmtByInvoiceNumberLabel => 'बीजक नम्बरद्वारा';

  @override
  String get invoiceMgmtFromInvoiceNumberLabel => 'देखि बीजक #';

  @override
  String get invoiceMgmtToInvoiceNumberLabel => 'सम्म बीजक #';

  @override
  String get invoiceMgmtCheckCountLabel => 'गणना जाँच गर्नुहोस्';

  @override
  String invoiceMgmtInvoicesExceedLimitMessage(int count, int limit) {
    return '$count बीजकहरू — सीमा $limit भन्दा बढी';
  }

  @override
  String invoiceMgmtInvoicesMatchMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count बीजकहरू मेल खान्छन्',
      one: '1 बीजक मेल खान्छ',
    );
    return '$_temp0';
  }

  @override
  String invoiceMgmtMaxPdfsPerDownloadMessage(int limit) {
    return 'प्रति डाउनलोड बढीमा $limit PDF। आफ्नो फिल्टर साँघुरो बनाउनुहोस्।';
  }

  @override
  String get invoiceMgmtNoInvoicesForFilterMessage =>
      'चयन गरिएको फिल्टरका लागि कुनै बीजक फेला परेन।';

  @override
  String invoiceMgmtFilterExceedsLimitMessage(int count, int limit) {
    return 'फिल्टरले $count बीजकहरू फर्कायो — अधिकतम $limit हो।';
  }

  @override
  String get invoiceMgmtFilterInvoicesTitle => 'बीजकहरू फिल्टर गर्नुहोस्';

  @override
  String get invoiceMgmtHideFullyPaidLabel =>
      'पूर्ण भुक्तानी भएका बीजकहरू लुकाउनुहोस्';

  @override
  String get invoiceMgmtHideDeclinedLabel => 'अस्वीकृत बीजकहरू लुकाउनुहोस्';

  @override
  String get invoiceMgmtPaymentStatusLabel => 'भुक्तानी स्थिति';

  @override
  String get invoiceMgmtDueDateLabel => 'म्याद मिति';

  @override
  String get invoiceMgmtInvoiceDateRangeLabel => 'बीजक मिति दायरा';

  @override
  String get invoiceMgmtInvoiceNumberRangeLabel => 'बीजक # दायरा';

  @override
  String get invoiceMgmtFromHashLabel => 'देखि #';

  @override
  String get invoiceMgmtToHashLabel => 'सम्म #';

  @override
  String get actionReset => 'रिसेट गर्नुहोस्';

  @override
  String get actionApply => 'लागू गर्नुहोस्';

  @override
  String get invoiceMgmtSortByTitle => 'क्रमबद्ध गर्नुहोस्';

  @override
  String get invoiceMgmtSearchHintMessage =>
      'बीजक ID वा ग्राहकको नामद्वारा खोज्नुहोस्…';

  @override
  String get invoiceMgmtFilterLabel => 'फिल्टर';

  @override
  String get invoiceMgmtSortLabel => 'क्रमबद्ध';

  @override
  String invoiceMgmtTotalPageStatusLabel(int total, int page, int totalPages) {
    return 'जम्मा: $total   ·   पृष्ठ $page/$totalPages';
  }

  @override
  String invoiceMgmtSelectedCountLabel(int count) {
    return '$count चयन गरियो';
  }

  @override
  String get invoiceMgmtDeselectLabel => 'चयन हटाउनुहोस्';

  @override
  String get invoiceMgmtSelectPageLabel => 'पृष्ठ चयन गर्नुहोस्';

  @override
  String get invoiceMgmtMarkPaidLabel => 'भुक्तानी भएको चिन्ह लगाउनुहोस्';

  @override
  String get invoiceMgmtCsvLabel => 'CSV';

  @override
  String get invoiceMgmtPdfsLabel => 'PDF हरू';

  @override
  String get invoiceMgmtTrashLabel => 'ट्र्यास';

  @override
  String get actionApplyPayment => 'भुक्तानी लागू गर्नुहोस्';

  @override
  String get invoiceMgmtMoreActionsTooltip => 'थप कार्यहरू';

  @override
  String get invoiceMgmtColSlNo => 'क्र.सं.';

  @override
  String get invoiceMgmtColInvoiceCustomer => 'बीजक / ग्राहक';

  @override
  String get invoiceMgmtColTitle => 'शीर्षक';

  @override
  String get invoiceMgmtColDate => 'मिति';

  @override
  String get invoiceMgmtColItems => 'वस्तुहरू';

  @override
  String get invoiceMgmtColStatus => 'स्थिति';

  @override
  String get invoiceMgmtColOutstanding => 'बाँकी';

  @override
  String get invoiceMgmtColActions => 'कार्यहरू';

  @override
  String get invoiceMgmtRowsPerPageLabel => 'प्रति पृष्ठ पङ्क्तिहरू:';

  @override
  String get actionPrevious => 'अघिल्लो';

  @override
  String invoiceMgmtPageOfLabel(int page, int totalPages) {
    return 'पृष्ठ $page को $totalPages';
  }

  @override
  String invoiceMgmtNoResultsForQueryMessage(String query) {
    return '\"$query\" का लागि कुनै नतिजा फेला परेन';
  }

  @override
  String invoiceMgmtNoFilteredTypeFoundMessage(String type) {
    return 'कुनै $type फेला परेन';
  }

  @override
  String invoiceMgmtCreateFirstTypeMessage(String type) {
    return 'यहाँ हेर्न आफ्नो पहिलो $type सिर्जना गर्नुहोस्';
  }

  @override
  String get invoiceMgmtTryAdjustingFiltersMessage =>
      'आफ्नो खोज वा फिल्टर मिलाउने प्रयास गर्नुहोस्';

  @override
  String get invoiceMgmtDownloadByRangeTooltip =>
      'मिति वा बीजक दायराद्वारा PDF डाउनलोड गर्नुहोस्';

  @override
  String get invoiceMgmtExportAllCsvTooltip =>
      'सबैलाई CSV मा निर्यात गर्नुहोस्';

  @override
  String get invoiceMgmtDownloadByRangeMenuLabel =>
      'दायराद्वारा PDF डाउनलोड गर्नुहोस्';

  @override
  String invoiceMgmtManagementTitle(String type) {
    return '$type व्यवस्थापन';
  }

  @override
  String invoiceMgmtNewDocumentButton(String type) {
    return 'नयाँ $type';
  }

  @override
  String get invoiceMgmtConvertToInvoiceAction => 'बीजकमा रूपान्तरण गर्नुहोस्';

  @override
  String get invoiceMgmtConvertAgainTitle => 'फेरि रूपान्तरण गर्ने?';

  @override
  String invoiceMgmtConvertAgainBody(String number) {
    return 'उद्धरण $number पहिले नै बीजकमा रूपान्तरण भइसकेको छ। यसबाट अर्को बीजक बनाउने?';
  }

  @override
  String get invoiceMgmtMarkAsSent => 'पठाइएको रूपमा चिन्ह लगाउनुहोस्';

  @override
  String get invoiceMgmtMarkAsAccepted => 'स्वीकृत रूपमा चिन्ह लगाउनुहोस्';

  @override
  String get invoiceMgmtMarkAsDeclined => 'अस्वीकृत रूपमा चिन्ह लगाउनुहोस्';

  @override
  String get quotationStatusDraft => 'मस्यौदा';

  @override
  String get quotationStatusSent => 'पठाइयो';

  @override
  String get quotationStatusAccepted => 'स्वीकृत';

  @override
  String get quotationStatusDeclined => 'अस्वीकृत';

  @override
  String get quotationStatusConverted => 'रूपान्तरित';

  @override
  String get invoiceMgmtDeclineInvoiceTitle => 'यो बिक्री रद्द / शून्य गर्ने?';

  @override
  String invoiceMgmtDeclineInvoiceBody(String number) {
    return '#$number लाई अस्वीकृत चिन्ह लगाइनेछ। यो सूचीमा रहन्छ, तर रिपोर्ट वा ब्यालेन्समा गनिँदैन। यो पूर्ववत गर्न सकिँदैन।';
  }

  @override
  String invoiceMgmtDeclineHasPaymentsMessage(String number) {
    return 'बीजक #$number मा भुक्तानी दर्ता छन्। अस्वीकृत गर्नु अघि तिनलाई भुक्तानी लागू गर्नुहोस् मा मेटाउनुहोस्।';
  }

  @override
  String get invoiceMgmtDeclinedSuccessMessage =>
      'बिक्री रद्द भयो, स्टक फिर्ता गरियो।';

  @override
  String get invoiceStatusDeclinedBadge => 'अस्वीकृत';

  @override
  String get createInvoiceConvertTitle => 'बीजकमा रूपान्तरण गर्नुहोस्';

  @override
  String createInvoiceConvertedSuccessMessage(String invoiceNumber) {
    return 'बीजक #$invoiceNumber मा रूपान्तरण गरियो';
  }

  @override
  String get createInvoiceTrashQuotationAction => 'उद्धरण मेटाउनुहोस्';

  @override
  String get createInvoiceQuotationTrashedMessage =>
      'उद्धरण रद्दीटोकरीमा सारियो';

  @override
  String get invoiceMgmtOverdueBadge => 'म्याद नाघेको';

  @override
  String get invoiceMgmtTodayBadge => 'आज';

  @override
  String get invoiceMgmtTrashIsEmptyLabel => 'ट्र्यास खाली छ';

  @override
  String get actionRestore => 'पुनर्स्थापना गर्नुहोस्';

  @override
  String get invoiceMgmtPermanentlyDeleteTitle => 'स्थायी रूपमा मेटाउनुहोस्';

  @override
  String invoiceMgmtPermanentlyDeleteBody(String number) {
    return 'बीजक #$number लाई स्थायी रूपमा मेटाउने हो? यो पूर्ववत गर्न सकिँदैन।';
  }

  @override
  String get invoiceMgmtInvoiceRestoredMessage => 'बीजक पुनर्स्थापना गरियो।';

  @override
  String get invoiceMgmtAnyDateLabel => 'जुनसुकै';

  @override
  String get invoiceMgmtStatusAllLabel => 'सबै';

  @override
  String get invoiceMgmtDueAllLabel => 'सबै म्यादहरू';

  @override
  String get invoiceMgmtDueTodayLabel => 'आज म्याद';

  @override
  String get invoiceMgmtDueWeekLabel => 'यो हप्ता म्याद';

  @override
  String get invoiceMgmtDueMonthLabel => 'यो महिना म्याद';

  @override
  String get invoiceMgmtSortRecentlyAdded => 'भर्खरै थपिएको';

  @override
  String get invoiceMgmtSortOldestAdded => 'सबैभन्दा पुरानो थपिएको';

  @override
  String get invoiceMgmtSortDateNewest => 'बीजक मिति (नयाँ पहिले)';

  @override
  String get invoiceMgmtSortDateOldest => 'बीजक मिति (पुरानो पहिले)';

  @override
  String get invoiceMgmtSortCustomerAZ => 'ग्राहकको नाम (क-ज्ञ)';

  @override
  String get invoiceMgmtSortCustomerZA => 'ग्राहकको नाम (ज्ञ-क)';

  @override
  String get invoiceMgmtMarkAsPaidTitle => 'भुक्तानी भएको चिन्ह लगाउनुहोस्';

  @override
  String invoiceMgmtMarkAsPaidBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count बीजकहरूलाई पूर्ण भुक्तानी भएको चिन्ह लगाउने हो?',
      one: '1 बीजकलाई पूर्ण भुक्तानी भएको चिन्ह लगाउने हो?',
    );
    return '$_temp0';
  }

  @override
  String invoiceMgmtAlreadyPaidNoteMessage(int count) {
    return '\n($count पहिले नै भुक्तानी भइसकेको — छोडिनेछ)';
  }

  @override
  String get invoiceMgmtAllAlreadyPaidMessage =>
      'चयन गरिएका सबै बीजकहरू पहिले नै पूर्ण भुक्तानी भइसकेका छन्।';

  @override
  String invoiceMgmtMarkedAsPaidMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count बीजकहरू भुक्तानी भएको चिन्ह लगाइयो।',
      one: '1 बीजक भुक्तानी भएको चिन्ह लगाइयो।',
    );
    return '$_temp0';
  }

  @override
  String invoiceMgmtMarkAsPaidFailedMessage(String error) {
    return 'भुक्तानी भएको चिन्ह लगाउन असफल: $error';
  }

  @override
  String get fieldNameLabel => 'नाम';

  @override
  String get customerMgmtEditCustomerTitle => 'ग्राहक सम्पादन गर्नुहोस्';

  @override
  String get customerMgmtViewCustomerTitle => 'ग्राहक हेर्नुहोस्';

  @override
  String fieldTaxVatNumberLabel(String taxWord) {
    return '$taxWord / भ्याट नम्बर';
  }

  @override
  String get customerMgmtUpdatedMessage => 'ग्राहक सफलतापूर्वक अपडेट गरियो!';

  @override
  String fieldRequiredMessage(String field) {
    return 'कृपया $field प्रविष्ट गर्नुहोस्';
  }

  @override
  String get customerMgmtConfirmDeleteTitle => 'मेटाउने पुष्टि गर्नुहोस्';

  @override
  String customerMgmtDeleteConfirmBody(String name) {
    return 'के तपाईं वास्तवमै \"$name\" मेटाउन चाहनुहुन्छ?';
  }

  @override
  String get customerMgmtDeletedMessage => 'ग्राहक सफलतापूर्वक मेटाइयो!';

  @override
  String get customerMgmtSaveSampleCsvDialogTitle =>
      'नमूना CSV सुरक्षित गर्नुहोस्';

  @override
  String get customerMgmtSampleSavedMessage =>
      'नमूना CSV सफलतापूर्वक सुरक्षित गरियो!';

  @override
  String customerMgmtErrorSavingSampleMessage(String error) {
    return 'नमूना सुरक्षित गर्दा त्रुटि: $error';
  }

  @override
  String get customerMgmtImportCsvDialogTitle =>
      'CSV बाट ग्राहकहरू आयात गर्नुहोस्';

  @override
  String get customerMgmtCsvFormatInstructionMessage =>
      'तपाईंको CSV फाइलले निम्न स्तम्भ हेडरहरू प्रयोग गर्नुपर्छ (सटीक हिज्जे, कुनै पनि क्रममा):';

  @override
  String get customerMgmtCsvColColumnHeader => 'स्तम्भ';

  @override
  String get customerMgmtCsvColRequiredHeader => 'आवश्यक';

  @override
  String get customerMgmtCsvColDescriptionHeader => 'विवरण';

  @override
  String get commonYesLabel => 'हो';

  @override
  String get commonNoLabel => 'होइन';

  @override
  String get customerMgmtCsvDescName => 'ग्राहकको पूरा नाम';

  @override
  String get customerMgmtCsvDescEmail => 'इमेल ठेगाना';

  @override
  String get customerMgmtCsvDescPhone => 'फोन नम्बर';

  @override
  String get customerMgmtCsvDescAddress => 'पूरा ठेगाना';

  @override
  String get customerMgmtCsvDescBusinessName => 'कम्पनी / व्यवसायको नाम';

  @override
  String get customerMgmtCsvDescTaxNumber => 'कर / भ्याट / GSTIN नम्बर';

  @override
  String get customerMgmtCsvDescStateCode =>
      'GST state code, e.g. 33 or 33-Tamil Nadu (used when there is no GSTIN)';

  @override
  String customerMgmtCsvMaxRowsNote(int max) {
    return 'प्रति आयात अधिकतम $max पङ्क्तिहरू।';
  }

  @override
  String get customerMgmtCsvDuplicatesNote =>
      'डुप्लिकेटहरू इमेल वा फोनद्वारा पत्ता लगाइन्छ। तपाईंलाई प्रत्येकलाई ओभरराइट वा छोड्न सोधिनेछ।';

  @override
  String get customerMgmtCsvMissingNameNote =>
      'नाम नभएका पङ्क्तिहरू छोडिन्छन् र अन्त्यमा रिपोर्ट गरिन्छ।';

  @override
  String get customerMgmtCsvEncodingNote =>
      'UTF-8 इन्कोडिङ सिफारिस गरिन्छ। Excel BOM स्वचालित रूपमा ह्यान्डल गरिन्छ।';

  @override
  String get customerMgmtDownloadSampleCsvButton =>
      'नमूना CSV डाउनलोड गर्नुहोस्';

  @override
  String get customerMgmtChooseFileButton => 'फाइल छान्नुहोस्';

  @override
  String get customerMgmtSelectCsvDialogTitle => 'ग्राहक CSV छान्नुहोस्';

  @override
  String get customerMgmtCsvEmptyMessage => 'CSV फाइल खाली छ।';

  @override
  String get customerMgmtCsvMissingNameColumnMessage =>
      'CSV मा आवश्यक स्तम्भ छैन: \"name\"';

  @override
  String customerMgmtUnknownColumnMessage(String col, String expected) {
    return 'अज्ञात स्तम्भ \"$col\"। अपेक्षित: $expected';
  }

  @override
  String customerMgmtCsvTooManyRowsMessage(int count, int max) {
    return 'CSV मा $count पङ्क्तिहरू छन्। अधिकतम $max हो। कृपया फाइल विभाजन गर्नुहोस्।';
  }

  @override
  String get customerMgmtImportingTitle => 'ग्राहकहरू आयात हुँदैछन्';

  @override
  String customerMgmtValidatingRowsMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'डुप्लिकेट जाँच र $count पङ्क्तिहरू प्रमाणित गर्दै...',
      one: 'डुप्लिकेट जाँच र 1 पङ्क्ति प्रमाणित गर्दै...',
    );
    return '$_temp0';
  }

  @override
  String customerMgmtRowMissingNameMessage(int n) {
    return 'पङ्क्ति $n: नाम छैन — छोडियो';
  }

  @override
  String customerMgmtRowDuplicateInFileMessage(int n, int first) {
    return 'Row $n: same as row $first in this file — skipped';
  }

  @override
  String customerMgmtCsvReadErrorMessage(String error) {
    return 'CSV पढ्दा त्रुटि: $error';
  }

  @override
  String get customerMgmtImportPreviewTitle => 'आयात पूर्वावलोकन';

  @override
  String customerMgmtNewCountChip(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count नयाँ',
      one: '1 नयाँ',
    );
    return '$_temp0';
  }

  @override
  String customerMgmtDuplicatesCountChip(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count डुप्लिकेटहरू',
      one: '1 डुप्लिकेट',
    );
    return '$_temp0';
  }

  @override
  String customerMgmtErrorsCountChip(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count त्रुटिहरू',
      one: '1 त्रुटि',
    );
    return '$_temp0';
  }

  @override
  String get customerMgmtDuplicatesMatchedLabel =>
      'डुप्लिकेटहरू (इमेल वा फोनद्वारा मिलाइएको):';

  @override
  String get customerMgmtOverwriteAllButton => 'सबै ओभरराइट गर्नुहोस्';

  @override
  String get customerMgmtSkipAllButton => 'सबै छोड्नुहोस्';

  @override
  String get customerMgmtOverwriteLabel => 'ओभरराइट';

  @override
  String get customerMgmtSkippedRowsLabel => 'छोडिएका पङ्क्तिहरू (त्रुटिहरू):';

  @override
  String customerMgmtErrorBulletLabel(String error) {
    return '• $error';
  }

  @override
  String customerMgmtWillImportMessage(int total) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '$total ग्राहकहरू आयात गरिनेछ।',
      one: '1 ग्राहक आयात गरिनेछ।',
    );
    return '$_temp0';
  }

  @override
  String customerMgmtImportCountButton(int total) {
    return '$total आयात गर्नुहोस्';
  }

  @override
  String get customerMgmtDeleteAllTitle => 'सबै ग्राहक मेटाउनुहोस्';

  @override
  String get customerMgmtNoCustomersToDeleteMessage =>
      'मेटाउन कुनै ग्राहक छैन।';

  @override
  String customerMgmtDeleteAllBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'यसले सबै $count ग्राहकहरूलाई स्थायी रूपमा मेटाउनेछ। भइरहेका बीजकहरूमा असर पर्दैन। यो पूर्ववत गर्न सकिँदैन।',
      one:
          'यसले सबै 1 ग्राहकलाई स्थायी रूपमा मेटाउनेछ। भइरहेका बीजकहरूमा असर पर्दैन। यो पूर्ववत गर्न सकिँदैन।',
    );
    return '$_temp0';
  }

  @override
  String get customerMgmtDeleteAllButton => 'सबै मेटाउनुहोस्';

  @override
  String get customerMgmtAllDeletedMessage => 'सबै ग्राहकहरू मेटाइयो।';

  @override
  String customerMgmtDeleteAllErrorMessage(String error) {
    return 'ग्राहकहरू मेटाउँदा त्रुटि: $error';
  }

  @override
  String get customerMgmtSaveCsvDialogTitle => 'ग्राहक CSV सुरक्षित गर्नुहोस्';

  @override
  String get customerMgmtCsvExportedMessage => 'CSV सफलतापूर्वक निर्यात गरियो!';

  @override
  String customerMgmtCsvExportErrorMessage(String error) {
    return 'CSV निर्यात गर्दा त्रुटि: $error';
  }

  @override
  String get customerMgmtSavePdfDialogTitle => 'ग्राहक PDF सुरक्षित गर्नुहोस्';

  @override
  String get customerMgmtPdfExportedMessage => 'PDF सफलतापूर्वक निर्यात गरियो!';

  @override
  String customerMgmtPdfExportErrorMessage(String error) {
    return 'PDF निर्यात गर्दा त्रुटि: $error';
  }

  @override
  String get customerMgmtTotalCustomersLabel => 'कुल ग्राहकहरू';

  @override
  String get customerMgmtAllCustomersSubtitle => 'सबै ग्राहकहरू';

  @override
  String get customerMgmtBusinessesLabel => 'व्यवसायहरू';

  @override
  String get customerMgmtRegisteredBusinessesSubtitle =>
      'दर्ता भएका व्यवसायहरू';

  @override
  String get customerMgmtIndividualsLabel => 'व्यक्तिगत';

  @override
  String get customerMgmtIndividualCustomersSubtitle => 'व्यक्तिगत ग्राहकहरू';

  @override
  String customerMgmtTaxRegisteredLabel(String taxWord) {
    return '$taxWord दर्ता भएको';
  }

  @override
  String customerMgmtWithTaxNumberSubtitle(String taxWord) {
    return '$taxWord नम्बर सहित';
  }

  @override
  String customerMgmtWithoutTaxLabel(String taxWord) {
    return '$taxWord बिना';
  }

  @override
  String get customerMgmtTitle => 'ग्राहक व्यवस्थापन';

  @override
  String get customerMgmtSubtitle =>
      'आफ्ना ग्राहकहरू र सम्पर्क विवरण व्यवस्थापन गर्नुहोस्';

  @override
  String get actionImport => 'आयात गर्नुहोस्';

  @override
  String get customerMgmtExportPdfMenuLabel => 'PDF निर्यात गर्नुहोस्';

  @override
  String get customerMgmtNewCustomerButton => 'नयाँ ग्राहक';

  @override
  String get customerMgmtSortNameAZ => 'नाम A-Z';

  @override
  String get customerMgmtSortNameZA => 'नाम Z-A';

  @override
  String get customerMgmtSortIdOldest => 'ID (पुरानो पहिले)';

  @override
  String get customerMgmtSortIdNewest => 'ID (नयाँ पहिले)';

  @override
  String get customerMgmtSortOutstandingHighLow => 'बाँकी (धेरैदेखि थोरै)';

  @override
  String get customerMgmtSortOutstandingLowHigh => 'बाँकी (थोरैदेखि धेरै)';

  @override
  String get customerMgmtWithOutstandingLabel => 'बाँकी भएका';

  @override
  String customerMgmtSearchHint(String taxWord) {
    return 'नाम, व्यवसाय, फोन, $taxWord, इमेलद्वारा ग्राहक खोज्नुहोस्…';
  }

  @override
  String customerMgmtAllTaxStatusesLabel(String taxWord) {
    return 'सबै $taxWord स्थितिहरू';
  }

  @override
  String customerMgmtTaxRegisteredLowerLabel(String taxWord) {
    return '$taxWord दर्ता भएको';
  }

  @override
  String customerMgmtSortWithLabel(String label) {
    return 'क्रमबद्ध गर्नुहोस्: $label';
  }

  @override
  String get customerMgmtColumnsLabel => 'स्तम्भहरू';

  @override
  String customerMgmtTaxVatNoColumnLabel(String taxWord) {
    return '$taxWord / भ्याट नम्बर';
  }

  @override
  String get customerMgmtHideStatCardsTooltip =>
      'तथ्याङ्क कार्डहरू लुकाउनुहोस्';

  @override
  String get customerMgmtShowStatCardsTooltip =>
      'तथ्याङ्क कार्डहरू देखाउनुहोस्';

  @override
  String customerMgmtTabChipLabel(String label, int count) {
    return '$label ($count)';
  }

  @override
  String get customerMgmtColSlNo => 'क्र.सं.';

  @override
  String get customerMgmtColNameBusiness => 'नाम / व्यवसाय';

  @override
  String get customerMgmtColPhone => 'फोन';

  @override
  String get customerMgmtColEmail => 'इमेल';

  @override
  String customerMgmtColTaxVatNo(String taxWord) {
    return '$taxWord / भ्याट नम्बर';
  }

  @override
  String get customerMgmtColAddress => 'ठेगाना';

  @override
  String get customerMgmtColActions => 'कार्यहरू';

  @override
  String get customerMgmtViewStatementTooltip =>
      'स्टेटमेन्ट हेर्नुहोस् (रिपोर्टमा)';

  @override
  String customerMgmtShowingRangeLabel(int from, int to, int total) {
    return '$total मध्ये $from देखि $to देखाउँदै';
  }

  @override
  String get customerMgmtRowsPerPageLabel => 'प्रति पृष्ठ पङ्क्तिहरू';

  @override
  String customerMgmtOfTotalPagesLabel(int totalPages) {
    return '$totalPages मध्ये';
  }

  @override
  String get customerMgmtAddAnotherLabel => 'सुरक्षित गरेपछि अर्को थप्नुहोस्';

  @override
  String get customerMgmtSaveCustomerButton => 'ग्राहक सुरक्षित गर्नुहोस्';

  @override
  String get customerMgmtAddFirstCustomerSubtitle =>
      'सुरु गर्न आफ्नो पहिलो ग्राहक थप्नुहोस्';

  @override
  String get customerMgmtTryAdjustingSearchSubtitle =>
      'आफ्नो खोज समायोजन गर्ने प्रयास गर्नुहोस्';

  @override
  String customerMgmtLoadErrorMessage(String error) {
    return 'ग्राहकहरू लोड गर्दा त्रुटि: $error';
  }

  @override
  String get customerMgmtAddedMessage => 'ग्राहक सफलतापूर्वक थपियो!';

  @override
  String customerMgmtSaveErrorMessage(String error) {
    return 'ग्राहक सुरक्षित गर्दा त्रुटि: $error';
  }

  @override
  String customerMgmtImportedMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ग्राहकहरू सफलतापूर्वक आयात गरियो!',
      one: '1 ग्राहक सफलतापूर्वक आयात गरियो!',
    );
    return '$_temp0';
  }

  @override
  String customerMgmtImportErrorMessage(String error) {
    return 'आयात त्रुटि: $error';
  }

  @override
  String get taxWordGst => 'जीएसटी';

  @override
  String get taxWordTax => 'कर';

  @override
  String get commonMoreLabel => 'थप';

  @override
  String get productMgmtSellingAtLossTitle => 'घाटामा बेच्दै';

  @override
  String productMgmtSellingAtLossMessage(String purchase, String sale) {
    return 'खरिद मूल्य ($purchase) बिक्री मूल्य ($sale) भन्दा बढी छ। जे भए पनि सुरक्षित गर्ने?';
  }

  @override
  String get actionSaveAnyway => 'जे भए पनि सुरक्षित गर्नुहोस्';

  @override
  String get productMgmtAdvancedInformationLabel => 'उन्नत जानकारी';

  @override
  String get productMgmtStorageLocationLabel => 'भण्डारण स्थान';

  @override
  String get productMgmtContainerNumberLabel => 'कन्टेनर नम्बर';

  @override
  String get productMgmtBatchNumberLabel => 'ब्याच नम्बर';

  @override
  String get productMgmtExpiryDateLabel => 'म्याद सकिने मिति';

  @override
  String get productMgmtManufactureDateLabel => 'उत्पादन मिति';

  @override
  String get productMgmtManufactureNameLabel => 'Manufacturer Name';

  @override
  String get productMgmtSupplierNameLabel => 'आपूर्तिकर्ताको नाम';

  @override
  String get productMgmtSkuCodeLabel => 'SKU कोड';

  @override
  String get productMgmtNotesLabel => 'टिप्पणीहरू';

  @override
  String get productMgmtMrpLabel => 'एमआरपी';

  @override
  String get fieldEnterValidPriceMessage => 'मान्य मूल्य प्रविष्ट गर्नुहोस्';

  @override
  String get fieldEnterValidStockMessage => 'मान्य स्टक प्रविष्ट गर्नुहोस्';

  @override
  String get fieldTaxRangeMessage => 'कर ०-१०० बीचमा हुनुपर्छ';

  @override
  String get productMgmtImportProductsCsvTitle =>
      'CSV बाट उत्पादनहरू आयात गर्नुहोस्';

  @override
  String get productMgmtCsvDescName => 'उत्पादनको नाम';

  @override
  String get productMgmtCsvDescPrice => 'एकाइ मूल्य (संख्यात्मक)';

  @override
  String get productMgmtCsvDescHsnCode => 'HSN / SAC कोड';

  @override
  String get productMgmtCsvDescDescription => 'छोटो विवरण';

  @override
  String get productMgmtCsvDescTaxRate => 'कर % (०–१००), पूर्वनिर्धारित ०';

  @override
  String get productMgmtCsvDescStock => 'स्टक परिमाण, पूर्वनिर्धारित ०';

  @override
  String get productMgmtCsvDescType =>
      '\"product\" वा \"service\", पूर्वनिर्धारित product';

  @override
  String get productMgmtCsvDescDefaultDiscount =>
      'फ्ल्याट छुट रकम (मुद्रा), पूर्वनिर्धारित ०';

  @override
  String get productMgmtCsvDescPurchasePrice =>
      'लागत मूल्य (संख्यात्मक), पूर्वनिर्धारित ०';

  @override
  String get productMgmtCsvDescAliasName =>
      'PDF का लागि स्थानीय-भाषा प्रदर्शन नाम';

  @override
  String get productMgmtCsvDescUnit =>
      'मापन एकाइ (जस्तै kg, bag, pcs), पूर्वनिर्धारित pcs';

  @override
  String get productMgmtCsvDescUnlimitedStock =>
      'असीमित स्टकको लागि 1/true, पूर्वनिर्धारित ०';

  @override
  String get productMgmtCsvDescPriceIncludesTax =>
      'मूल्यमा कर समावेश भए 1/true, पूर्वनिर्धारित ०';

  @override
  String get productMgmtCsvDescLowStockLimit =>
      'यस उत्पादको कम स्टक सीमा, खाली = पूर्वनिर्धारित 10';

  @override
  String get productMgmtCsvDescUqc =>
      'GST unit code (UQC), e.g. PCS, KGS; NA for services';

  @override
  String get productMgmtCsvDescGstCategory =>
      '0% tax only: blank = nil-rated, exempt, or non_gst';

  @override
  String get productMgmtCsvDescStorageLocation => 'गोदाम/दराज स्थान';

  @override
  String get productMgmtCsvDescContainerNumber => 'कन्टेनर/बक्स नम्बर';

  @override
  String get productMgmtCsvDescBatchNumber => 'ब्याच/लट नम्बर';

  @override
  String get productMgmtCsvDescExpiryDate => 'म्याद सकिने मिति';

  @override
  String get productMgmtCsvDescManufactureDate => 'उत्पादन मिति';

  @override
  String get productMgmtCsvDescManufactureName => 'Manufacturer name';

  @override
  String get productMgmtCsvDescSupplierName => 'आपूर्तिकर्ताको नाम';

  @override
  String get productMgmtCsvDescSkuCode => 'SKU कोड';

  @override
  String get productMgmtCsvDescNotes => 'स्वतन्त्र-पाठ टिप्पणीहरू';

  @override
  String get productMgmtCsvDescMrp =>
      'अधिकतम खुद्रा मूल्य (संख्या), खाली = छैन';

  @override
  String get productMgmtCsvDuplicateNote =>
      'नक्कलहरू उत्पादनको नाम (केस-असंवेदनशील) द्वारा पत्ता लगाइन्छ। तपाईंलाई प्रत्येकलाई ओभरराइट वा छोड्न सोधिनेछ।';

  @override
  String get productMgmtCsvMissingRequiredNote =>
      'नाम वा मूल्य नभएका पङ्क्तिहरू छोडिन्छन् र रिपोर्ट गरिन्छन्।';

  @override
  String get productMgmtSelectCsvDialogTitle => 'उत्पादन CSV चयन गर्नुहोस्';

  @override
  String get productMgmtCsvMissingPriceColumnMessage =>
      'CSV मा आवश्यक स्तम्भ छैन: \"price\"';

  @override
  String productMgmtRowInvalidPriceMessage(int n, String price) {
    return 'पङ्क्ति $n: अमान्य मूल्य \"$price\" — छोडियो';
  }

  @override
  String productMgmtRowValueTooLargeMessage(
      int n, String column, String value) {
    return 'पङ्क्ति $n: $column \"$value\" धेरै ठूलो छ (अधिकतम 10 अङ्क) — छोडियो';
  }

  @override
  String get productMgmtImportingTitle => 'उत्पादनहरू आयात गर्दै';

  @override
  String get productMgmtDuplicatesMatchedByNameLabel =>
      'नक्कलहरू (नामद्वारा मिलाइएको):';

  @override
  String productMgmtWillImportMessage(int total) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '$total उत्पादनहरू आयात गरिनेछन्।',
      one: '1 उत्पादन आयात गरिनेछ।',
    );
    return '$_temp0';
  }

  @override
  String get productMgmtNoProductsToDeleteMessage => 'मेटाउन कुनै उत्पादन छैन।';

  @override
  String get productMgmtDeleteAllTitle => 'सबै उत्पादनहरू मेटाउनुहोस्';

  @override
  String productMgmtDeleteAllBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'यसले सबै $count उत्पादनहरू स्थायी रूपमा मेटाउनेछ। अवस्थित बीजकहरू प्रभावित हुँदैनन्। यो पूर्ववत गर्न सकिँदैन।',
      one:
          'यसले सबै 1 उत्पाद स्थायी रूपमा मेटाउनेछ। अवस्थित बीजकहरू प्रभावित हुँदैनन्। यो पूर्ववत गर्न सकिँदैन।',
    );
    return '$_temp0';
  }

  @override
  String get productMgmtAllDeletedMessage => 'सबै उत्पादनहरू मेटाइयो।';

  @override
  String productMgmtDeleteAllErrorMessage(String error) {
    return 'उत्पादनहरू मेटाउँदा त्रुटि: $error';
  }

  @override
  String get productMgmtSaveProductsCsvDialogTitle =>
      'उत्पादन CSV सुरक्षित गर्नुहोस्';

  @override
  String get productMgmtExportToPdfTitle => 'PDF मा निर्यात गर्नुहोस्';

  @override
  String productMgmtExportPdfChoiceMessage(int pageSize, int allCount) {
    return 'हालको पृष्ठ ($pageSize उत्पादनहरू) वा सबै $allCount उत्पादनहरू निर्यात गर्ने?';
  }

  @override
  String get productMgmtCurrentPageLabel => 'हालको पृष्ठ';

  @override
  String get productMgmtAllProductsLabel => 'सबै उत्पादनहरू';

  @override
  String get productMgmtSaveProductsPdfDialogTitle =>
      'उत्पादन PDF सुरक्षित गर्नुहोस्';

  @override
  String get productMgmtTitle => 'उत्पादन व्यवस्थापन';

  @override
  String get productMgmtSubtitle =>
      'आफ्ना उत्पादन र सेवाहरू व्यवस्थापन गर्नुहोस्';

  @override
  String get productMgmtNewProductButton => 'नयाँ उत्पादन';

  @override
  String get productMgmtSearchHint =>
      'नाम, उपनाम, HSN/SAC, SKU द्वारा उत्पादनहरू खोज्नुहोस्…';

  @override
  String get productMgmtFilterByStockStatusTooltip =>
      'स्टक स्थितिद्वारा फिल्टर गर्नुहोस्';

  @override
  String get productMgmtAllStockLevelsLabel => 'सबै स्टक स्तरहरू';

  @override
  String get productMgmtLowStockLabel => 'कम स्टक';

  @override
  String get productMgmtLowStockTabLabel => 'कम स्टक';

  @override
  String get productMgmtOutOfStockLabel => 'स्टक सकियो';

  @override
  String get productMgmtOutOfStockTabLabel => 'स्टक सकियो';

  @override
  String get productMgmtExpiredLabel => 'म्याद सकिएको';

  @override
  String get productMgmtSortPriceLowHigh => 'मूल्य कम-बढी';

  @override
  String get productMgmtSortPriceHighLow => 'मूल्य बढी-कम';

  @override
  String get productMgmtSortStockLowHigh => 'स्टक कम-बढी';

  @override
  String get productMgmtSortStockHighLow => 'स्टक बढी-कम';

  @override
  String get productMgmtServicesTabLabel => 'सेवाहरू';

  @override
  String get productMgmtColSlNo => 'क्र.सं.';

  @override
  String get productMgmtColNameAlias => 'नाम / उपनाम';

  @override
  String get productMgmtColHsnSac => 'HSN / SAC';

  @override
  String get productMgmtColPrice => 'मूल्य';

  @override
  String get productMgmtColPurchase => 'खरिद';

  @override
  String get productMgmtColStock => 'स्टक';

  @override
  String get productMgmtColTaxPercent => 'कर %';

  @override
  String get productMgmtColExpiryDate => 'म्याद मिति';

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
    return '$total उत्पादनहरूमध्ये $from देखि $to देखाइँदै';
  }

  @override
  String get productMgmtAddFirstProductSubtitle =>
      'सुरु गर्न आफ्नो पहिलो उत्पादन थप्नुहोस्';

  @override
  String get productMgmtColumnsBannerTitle =>
      'नयाँ: उत्पादन क्षेत्रहरू अनुकूलन गर्नुहोस्';

  @override
  String get productMgmtColumnsBannerSubtitle =>
      'सरल क्याटलगका लागि कुन क्षेत्रहरू देखाउने छान्नुहोस्। सेटिङ > उत्पादन विवरण अनुकूलन गर्नुहोस्।';

  @override
  String get productMgmtConfigureAction => 'कन्फिगर गर्नुहोस्';

  @override
  String get customerMgmtDetailsBannerTitle => 'New: Customize customer fields';

  @override
  String get customerMgmtDetailsBannerSubtitle =>
      'Add shipping address, date of birth, age, gender or your own fields. Settings > Customer Details.';

  @override
  String productMgmtAddNewItemTitle(String type) {
    return 'नयाँ $type थप्नुहोस्';
  }

  @override
  String get productMgmtEnterProductDetailsSubtitle =>
      'उत्पादन विवरण प्रविष्ट गर्नुहोस्';

  @override
  String get productMgmtSaveProductButton => 'उत्पादन सुरक्षित गर्नुहोस्';

  @override
  String get productMgmtAliasNameLabel => 'उपनाम (बीजक PDF का लागि)';

  @override
  String get productMgmtAliasHelperText =>
      'वैकल्पिक स्थानीय-भाषा प्रदर्शन नाम जुन केवल PDF बीजकहरूमा प्रयोग हुन्छ।';

  @override
  String get productMgmtDescriptionLabel => 'विवरण';

  @override
  String get productMgmtHsnSacLabel => 'HSN/SAC';

  @override
  String get productMgmtSalePriceLabel => 'बिक्री मूल्य';

  @override
  String get productMgmtPurchasePriceLabel => 'खरिद मूल्य';

  @override
  String get productMgmtDefaultDiscountLabel => 'पूर्वनिर्धारित छुट';

  @override
  String get productMgmtTaxPercentLabel => 'कर (%)';

  @override
  String get productMgmtPerItemTaxModeOnlyLabel => 'प्रति-वस्तु कर मोड मात्र';

  @override
  String get productMgmtSectionGeneral => 'सामान्य';

  @override
  String get productMgmtSectionPricing => 'मूल्य निर्धारण';

  @override
  String get productMgmtSectionInventory => 'सूची';

  @override
  String get productMgmtUnlimitedStockLabel => 'असीमित स्टक';

  @override
  String get productMgmtTrackInfiniteStockSubtitle =>
      'यस उत्पादनको लागि असीमित स्टक ट्र्याक गर्नुहोस्';

  @override
  String get productMgmtLowStockLimitLabel => 'कम स्टक सीमा';

  @override
  String get productMgmtLowStockLimitHelper =>
      'स्टक यो सङ्ख्या बराबर वा कम हुँदा कम स्टकमा देखिन्छ। पूर्वनिर्धारित (10) का लागि खाली छोड्नुहोस्।';

  @override
  String get productMgmtTipEnableCustomFieldsMessage =>
      'सुझाव: थप विवरणहरू थप्न स्तम्भहरूबाट अनुकूलित क्षेत्रहरू सक्षम गर्नुहोस्।';

  @override
  String get productMgmtEditProductTitle => 'उत्पादन सम्पादन गर्नुहोस्';

  @override
  String get productMgmtViewProductTitle => 'उत्पादन हेर्नुहोस्';

  @override
  String get productMgmtUpdateProductDetailsSubtitle =>
      'उत्पादन विवरण अपडेट गर्नुहोस्';

  @override
  String get productMgmtProductDetailsSubtitle => 'उत्पादन विवरण';

  @override
  String get productMgmtUpdatedMessage => 'उत्पादन/सेवा सफलतापूर्वक अपडेट भयो!';

  @override
  String get productMgmtDeleteProductButton => 'उत्पादन मेटाउनुहोस्';

  @override
  String get productMgmtSaveChangesButton => 'परिवर्तनहरू सुरक्षित गर्नुहोस्';

  @override
  String get fieldUnitLabel => 'एकाइ';

  @override
  String get productMgmtAddedMessage => 'उत्पादन सफलतापूर्वक थपियो!';

  @override
  String productMgmtAddErrorMessage(String error) {
    return 'उत्पादन थप्दा त्रुटि: $error';
  }

  @override
  String productMgmtLoadErrorMessage(String error) {
    return 'उत्पादनहरू लोड गर्दा त्रुटि: $error';
  }

  @override
  String get productMgmtDeletedMessage => 'उत्पादन सफलतापूर्वक मेटाइयो!';

  @override
  String productMgmtImportedMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count उत्पादनहरू सफलतापूर्वक आयात गरियो!',
      one: '1 उत्पादन सफलतापूर्वक आयात गरियो!',
    );
    return '$_temp0';
  }

  @override
  String get productMgmtTotalItemsSubtitle => 'कुल वस्तुहरू';

  @override
  String get productMgmtTangibleProductsSubtitle => 'मूर्त उत्पादनहरू';

  @override
  String get productMgmtNonTangibleServicesSubtitle => 'अमूर्त सेवाहरू';

  @override
  String get productMgmtNeedAttentionSubtitle => 'ध्यान चाहिन्छ';

  @override
  String get productMgmtProductNameLabel => 'उत्पादनको नाम';

  @override
  String get productMgmtPriceLabel => 'मूल्य';

  @override
  String get actionClear => 'खाली गर्नुहोस्';

  @override
  String get reportsAboutConversionRateTitle => 'रूपान्तरण दर बारे';

  @override
  String reportsAgedReceivablesTitle(int count) {
    return 'पुरानो प्राप्य ($count)';
  }

  @override
  String get reportsAllCurrenciesLabel => 'सबै मुद्राहरू';

  @override
  String get reportsArAgingSummaryTitle => 'प्राप्य आयु सारांश';

  @override
  String get reportsAvgInvoiceValueLabel => 'औसत बीजक मूल्य';

  @override
  String get reportsBalanceColumnLabel => 'ब्यालेन्स';

  @override
  String get reportsBilledLabel => 'बिल गरिएको';

  @override
  String get reportsBucket0to30Label => '०–३० दिन';

  @override
  String get reportsBucket31to60Label => '३१–६० दिन';

  @override
  String get reportsBucket61to90Label => '६१–९० दिन';

  @override
  String get reportsBucket90PlusLabel => '९०+ दिन';

  @override
  String get reportsBucketLabel => 'समूह';

  @override
  String get reportsClosingLabel => 'अन्तिम मौज्दात';

  @override
  String get reportsCogsColumnLabel => 'बिक्री लागत';

  @override
  String get reportsConversionRateExplanationBody =>
      'रूपान्तरण दर = सिर्जना गरिएका बीजकहरू ÷ जारी कोटेसनहरू × १००।\nयदि दर १००% भन्दा बढी छ भने, चयन गरिएको अवधिमा कोटेसनभन्दा बढी बीजकहरू सिर्जना गरिएका थिए भन्ने बुझिन्छ (कोटेसन बिना सिधै बीजक बनाउँदा सामान्य)।\n\nनोट: यो अवधि-स्तरको अनुपात हो, व्यक्तिगत कोटेसन-देखि-बीजक ट्र्याकिङ होइन।';

  @override
  String get reportsConversionRateLabel => 'रूपान्तरण दर';

  @override
  String get reportsCreditColumnLabel => 'क्रेडिट';

  @override
  String get reportsCurrencySectionLabel => 'मुद्रा';

  @override
  String get reportsCurrentBucketLabel => 'हालको';

  @override
  String reportsCurrentSelectedCurrencyLabel(String currency) {
    return 'हाल चयन गरिएको मुद्रा ($currency)';
  }

  @override
  String get reportsCustomRangeLabel => 'अनुकूल दायरा';

  @override
  String get reportsDailySalesProfitTitle => 'दैनिक बिक्री र नाफा';

  @override
  String reportsDaysCountLabel(int d) {
    return '$d दिन';
  }

  @override
  String get reportsDaysOverdueLabel => 'म्याद नाघेको दिन';

  @override
  String get reportsDebitColumnLabel => 'डेबिट';

  @override
  String get reportsDiscountGivenColumnLabel => 'दिइएको छुट';

  @override
  String get reportsExportCsvLabel => 'CSV निर्यात';

  @override
  String reportsFilteredToDateLabel(String date) {
    return '$date मा फिल्टर गरियो';
  }

  @override
  String reportsInvoiceCountInPeriodLabel(int count, String scope) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'अवधिमा $countString बीजकहरू · $scope',
      one: 'अवधिमा १ बीजक · $scope',
    );
    return '$_temp0';
  }

  @override
  String get reportsInvoiceIdLabel => 'बीजक नम्बर';

  @override
  String get reportsInvoicedLabel => 'बीजक गरिएको';

  @override
  String get reportsInvoicesColumnLabel => 'बीजकहरू';

  @override
  String get reportsInvoicesInPeriodLabel => 'अवधिमा बीजकहरू';

  @override
  String reportsLabelWithCountLabel(String label, int count) {
    return '$label ($count)';
  }

  @override
  String get reportsMarginColumnLabel => 'मार्जिन';

  @override
  String get reportsMaxRangeOneYearMessage =>
      'अधिकतम दायरा १ वर्ष हो। अन्तिम मिति सीमित गरियो।';

  @override
  String get reportsMaxRangeThirtyOneDaysMessage =>
      'अधिकतम दायरा ३१ दिन हो। अन्तिम मिति सीमित गरियो।';

  @override
  String reportsMissingCostBannerMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'यस अवधिमा बिक्री भएका $count वस्तुहरूको खरिद मूल्य सेट गरिएको छैन — ती वस्तुहरूको लागि खरिद मूल्य नथपिएसम्म नाफा/मार्जिन कम देखाइन्छ।',
      one:
          'यस अवधिमा बिक्री भएको १ वस्तुको खरिद मूल्य सेट गरिएको छैन — त्यो वस्तुको लागि खरिद मूल्य नथपिएसम्म नाफा/मार्जिन कम देखाइन्छ।',
    );
    return '$_temp0';
  }

  @override
  String get reportsMonthYearLabel => 'महिना र वर्ष';

  @override
  String get reportsMonthlyRevenueTrendTitle => 'मासिक राजस्व प्रवृत्ति';

  @override
  String get reportsMonthlyBreakdownTitle => 'मासिक विवरण';

  @override
  String get reportsMonthColumnLabel => 'महिना';

  @override
  String get reportsTotalRowLabel => 'जम्मा';

  @override
  String get reportsNavDailyReportLabel => 'दैनिक प्रतिवेदन';

  @override
  String get reportsNavWrittenOffLabel => 'अपलेखित';

  @override
  String get reportsWrittenOffHint =>
      'अशोध्य ऋण / असुल नहुने बाँकी, अपलेखन मितिअनुसार। प्राप्त रकममा गनिँदैन।';

  @override
  String get reportsWrittenOffEmptyMessage => 'यस अवधिमा कुनै अपलेखन छैन';

  @override
  String get reportsWrittenOffDateLabel => 'अपलेखन मिति';

  @override
  String get reportsNavCollectionsLabel => 'सङ्कलन';

  @override
  String get reportsCollectionsTitle => 'दिनअनुसार प्राप्त रकम';

  @override
  String get reportsCollectionsHint =>
      'भुक्तानी प्राप्त भएकै दिन गनिन्छ, पुराना बिलका लागि पनि। कुनै दिनको भुक्तानी हेर्न त्यसमा ट्याप गर्नुहोस्।';

  @override
  String get reportsCollectionsReceivedLabel => 'प्राप्त';

  @override
  String get reportsCollectionsRefundsLabel => 'फिर्ता';

  @override
  String get reportsCollectionsNetLabel => 'खुद प्राप्त';

  @override
  String get reportsCollectionsEmptyMessage =>
      'यस अवधिमा कुनै भुक्तानी प्राप्त भएन';

  @override
  String reportsCollectionsBillDateLabel(String date) {
    return 'बिल $date';
  }

  @override
  String get reportsNavInventoryLabel => 'Inventory';

  @override
  String get reportsNavInvoiceStatusLabel => 'बीजक स्थिति';

  @override
  String get reportsNavReceivablesLabel => 'प्राप्य रकम';

  @override
  String get reportsNavRevenueLabel => 'राजस्व';

  @override
  String get reportsNavTaxLabel => 'कर';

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
  String get reportsNoCustomerDataMessage => 'यस अवधिमा ग्राहक डेटा छैन';

  @override
  String get reportsNoCustomersMatchSearchMessage =>
      'यो खोजसँग कुनै ग्राहक मेल खाँदैन';

  @override
  String get reportsNoCustomersWithInvoicesMessage =>
      'बीजक भएका ग्राहकहरू छैनन्';

  @override
  String get reportsNoDueDateLabel => 'म्याद मिति छैन';

  @override
  String get reportsNoInvoiceDataMessage => 'यस अवधिमा बीजक डेटा छैन';

  @override
  String get reportsNoInvoicesInPeriodMessage => 'यस अवधिमा बीजकहरू छैनन्';

  @override
  String get reportsNoInvoicesMatchFilterMessage =>
      'यो फिल्टरसँग कुनै बीजक मेल खाँदैन';

  @override
  String get reportsNoOutstandingInvoicesMessage => 'बाँकी बीजकहरू छैनन्';

  @override
  String get reportsNoProductDataMessage => 'यस अवधिमा उत्पादन डेटा छैन';

  @override
  String get reportsNoSalesInPeriodMessage => 'यस अवधिमा बिक्री छैन';

  @override
  String get reportsNoStatementActivityMessage =>
      'यस ग्राहकको लागि स्टेटमेन्ट गतिविधि छैन';

  @override
  String get reportsNoTaxableItemsMessage =>
      'यस अवधिमा कर लाग्ने वस्तुहरू छैनन्';

  @override
  String get reportsNoTransactionsMessage => 'यस अवधिमा कारोबार छैन';

  @override
  String get reportsOpeningLabel => 'सुरुको मौज्दात';

  @override
  String get reportsOverviewLabel => 'सिंहावलोकन';

  @override
  String get reportsPaymentStatusBreakdownTitle => 'भुक्तानी स्थिति विश्लेषण';

  @override
  String get reportsPeriodSectionLabel => 'अवधि';

  @override
  String get reportsPresetLast30DaysLabel => 'पछिल्लो ३० दिन';

  @override
  String get reportsPresetLast3MonthsLabel => 'पछिल्लो ३ महिना';

  @override
  String get reportsPresetLast6MonthsLabel => 'पछिल्लो ६ महिना';

  @override
  String get reportsPresetLastFYLabel => 'गत आर्थिक वर्ष';

  @override
  String get reportsPresetThisFYLabel => 'यो आर्थिक वर्ष';

  @override
  String get reportsPresetThisYearLabel => 'यो वर्ष';

  @override
  String get reportsProductServiceColumnLabel => 'उत्पादन / सेवा';

  @override
  String get reportsProfitLabel => 'नाफा';

  @override
  String get reportsQuotationsIssuedLabel => 'जारी गरिएका कोटेसनहरू';

  @override
  String get reportsRankByProfitLabel => 'क्रम: नाफा';

  @override
  String get reportsRankByRevenueLabel => 'क्रम: राजस्व';

  @override
  String get reportsReferenceColumnLabel => 'कागजात नम्बर';

  @override
  String get reportsSalesColumnLabel => 'बिक्री';

  @override
  String get reportsSaveCsvReportTitle => 'CSV प्रतिवेदन सुरक्षित गर्नुहोस्';

  @override
  String get reportsSavePdfReportTitle => 'PDF प्रतिवेदन सुरक्षित गर्नुहोस्';

  @override
  String reportsSavedAtMessage(String path) {
    return 'सुरक्षित गरियो: $path';
  }

  @override
  String get reportsSelectCustomerTitle => 'ग्राहक चयन गर्नुहोस्';

  @override
  String get reportsSelectDailyRangeMaxDaysHelpText =>
      'मिति वा मिति दायरा चयन गर्नुहोस् (अधिकतम ३१ दिन)';

  @override
  String get reportsSelectDateRangeMaxYearHelpText =>
      'मिति दायरा चयन गर्नुहोस् (अधिकतम १ वर्ष)';

  @override
  String get reportsShareLabel => 'हिस्सा';

  @override
  String reportsShowingInvoicesDatedLabel(String range) {
    return '$range का बीजकहरू देखाइँदै';
  }

  @override
  String reportsShowingRangeLabel(int start, int end, int total) {
    return '$start – $end / $total';
  }

  @override
  String get reportsSlColumnLabel => 'क्र.सं.';

  @override
  String get reportsStatementsLabel => 'स्टेटमेन्टहरू';

  @override
  String get reportsTaxCollectedByRateTitle => 'दर अनुसार संकलित कर';

  @override
  String get reportsTaxCollectedLabel => 'संकलित कर';

  @override
  String get reportsTaxableAmountLabel => 'करयोग्य रकम';

  @override
  String get reportsGrossAmountLabel => 'कुल';

  @override
  String get reportsTaxAccrualNote =>
      'यस अवधिको मिति भएका बिजकहरूमा लगाइएको कर — प्रोद्भवन आधार, भुक्तानीअघि।';

  @override
  String get reportsTaxRateBucketsLabel => 'कर दर समूहहरू';

  @override
  String get reportsTodayLabel => 'आज';

  @override
  String reportsTopCustomersByRevenueTitle(int count) {
    return 'राजस्व अनुसार शीर्ष $count ग्राहकहरू';
  }

  @override
  String reportsTopProductsByMetricTitle(int count, String metric) {
    return '$metric अनुसार शीर्ष $count उत्पादन / सेवाहरू';
  }

  @override
  String get reportsTotalBilledLabel => 'कुल बिल गरिएको';

  @override
  String get reportsTotalCollectedLabel => 'कुल संकलित';

  @override
  String reportsTotalInvoicesCountLabel(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'कुल $countString बीजकहरू',
      one: 'कुल १ बीजक',
    );
    return '$_temp0';
  }

  @override
  String get reportsTotalInvoicesLabel => 'कुल बीजकहरू';

  @override
  String get reportsRealizedProfitLabel => 'प्राप्त नाफा';

  @override
  String get reportsTotalProfitLabel => 'कुल नाफा';

  @override
  String get reportsTotalTaxCollectedLabel => 'कुल संकलित कर';

  @override
  String get reportsTypeColumnLabel => 'प्रकार';

  @override
  String get reportsUnitsSoldColumnLabel => 'बिक्री भएको इकाई';

  @override
  String userMgmtLoadErrorMessage(String error) {
    return 'प्रयोगकर्ता लोड गर्न त्रुटि: $error';
  }

  @override
  String get userMgmtAddedMessage => 'प्रयोगकर्ता सफलतापूर्वक थपियो';

  @override
  String get userMgmtUpdatedMessage => 'प्रयोगकर्ता सफलतापूर्वक अपडेट भयो';

  @override
  String userMgmtSaveErrorMessage(String error) {
    return 'प्रयोगकर्ता सुरक्षित गर्न त्रुटि: $error';
  }

  @override
  String get userMgmtChangePasswordTitle => 'पासवर्ड परिवर्तन गर्नुहोस्';

  @override
  String userMgmtUserColonLabel(String username) {
    return 'प्रयोगकर्ता: $username';
  }

  @override
  String get userMgmtCurrentPasswordLabel => 'हालको पासवर्ड';

  @override
  String get userMgmtCurrentPasswordRequiredMessage => 'हालको पासवर्ड आवश्यक छ';

  @override
  String get userMgmtNewPasswordLabel => 'नयाँ पासवर्ड';

  @override
  String get userMgmtNewPasswordRequiredMessage => 'नयाँ पासवर्ड आवश्यक छ';

  @override
  String get userMgmtPasswordMinLengthMessage =>
      'पासवर्ड कम्तिमा ६ अक्षरको हुनुपर्छ';

  @override
  String get userMgmtConfirmNewPasswordLabel => 'नयाँ पासवर्ड पुष्टि गर्नुहोस्';

  @override
  String get userMgmtConfirmPasswordRequiredMessage =>
      'कृपया आफ्नो पासवर्ड पुष्टि गर्नुहोस्';

  @override
  String get userMgmtPasswordsDoNotMatchMessage => 'पासवर्डहरू मेल खाँदैनन्';

  @override
  String get userMgmtPasswordChangedMessage =>
      'पासवर्ड सफलतापूर्वक परिवर्तन भयो';

  @override
  String get userMgmtCurrentPasswordIncorrectMessage => 'हालको पासवर्ड गलत छ';

  @override
  String get userMgmtDeleteUserTitle => 'प्रयोगकर्ता मेटाउनुहोस्';

  @override
  String get userMgmtDeleteUserConfirmLabel =>
      'के तपाईं यो प्रयोगकर्ता मेटाउन निश्चित हुनुहुन्छ:';

  @override
  String get userMgmtActionCannotBeUndoneMessage =>
      'यो कार्य पूर्ववत गर्न सकिँदैन।';

  @override
  String get userMgmtDeletedMessage => 'प्रयोगकर्ता सफलतापूर्वक मेटाइयो';

  @override
  String get userMgmtCantDeleteOwnAccountMessage =>
      'तपाईं आफ्नो खाता मेटाउन सक्नुहुन्न';

  @override
  String get userMgmtCantDemoteLastAdminMessage =>
      'तपाईं एक मात्र एडमिनको भूमिका परिवर्तन गर्न सक्नुहुन्न';

  @override
  String get userMgmtCantChangeOwnRoleMessage =>
      'तपाईं आफ्नै भूमिका परिवर्तन गर्न सक्नुहुन्न';

  @override
  String get userMgmtUsernameTakenMessage =>
      'यो प्रयोगकर्ता नाम पहिले नै लिइएको छ';

  @override
  String get userMgmtDeleteSelectedTitle => 'चयनित प्रयोगकर्ताहरू मेटाउने हो?';

  @override
  String userMgmtBulkDeleteBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'यसले $count प्रयोगकर्ताहरूलाई स्थायी रूपमा मेटाउनेछ। यो कार्य पूर्ववत गर्न सकिँदैन।',
      one:
          'यसले 1 प्रयोगकर्तालाई स्थायी रूपमा मेटाउनेछ। यो कार्य पूर्ववत गर्न सकिँदैन।',
    );
    return '$_temp0';
  }

  @override
  String get userMgmtOwnAccountSkippedMessage =>
      'तपाईंको आफ्नै खाता चयनमा थियो तर यसलाई छोडिनेछ।';

  @override
  String userMgmtBulkDeletedMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count प्रयोगकर्ताहरू मेटाइयो',
      one: '1 प्रयोगकर्ता मेटाइयो',
    );
    return '$_temp0';
  }

  @override
  String userMgmtBulkDeleteErrorMessage(String error) {
    return 'प्रयोगकर्ताहरू मेटाउन त्रुटि: $error';
  }

  @override
  String get userMgmtTitle => 'प्रयोगकर्ता व्यवस्थापन';

  @override
  String get userMgmtSubtitle =>
      'एप्लिकेसन प्रयोगकर्ता र पहुँच अनुमतिहरू व्यवस्थापन गर्नुहोस्';

  @override
  String get userMgmtAddUserButton => 'प्रयोगकर्ता थप्नुहोस्';

  @override
  String get userMgmtSearchHint =>
      'नाम वा भूमिकाद्वारा प्रयोगकर्ता खोज्नुहोस्…';

  @override
  String get userMgmtFilterByRoleTooltip => 'भूमिकाद्वारा फिल्टर गर्नुहोस्';

  @override
  String get userMgmtAllRolesLabel => 'सबै भूमिकाहरू';

  @override
  String get userMgmtAllLabel => 'सबै';

  @override
  String userMgmtRoleColonLabel(String role) {
    return 'भूमिका: $role';
  }

  @override
  String get userMgmtColUser => 'प्रयोगकर्ता';

  @override
  String get userMgmtColRole => 'भूमिका';

  @override
  String get userMgmtYouBadgeLabel => 'तपाईं';

  @override
  String get userMgmtDeleteSelectedMenuLabel => 'चयनित मेटाउनुहोस्';

  @override
  String get userMgmtBulkActionsTooltip => 'थोक कार्यहरू';

  @override
  String get userMgmtBulkActionsLabel => 'थोक कार्यहरू';

  @override
  String userMgmtShowingRangeLabel(int from, int to, int total) {
    return 'कुल $total प्रयोगकर्तामध्ये $from देखि $to देखाइँदै';
  }

  @override
  String get userMgmtNoUsersFoundMessage => 'कुनै प्रयोगकर्ता फेला परेन';

  @override
  String get userMgmtAddNewUserTitle => 'नयाँ प्रयोगकर्ता थप्नुहोस्';

  @override
  String get userMgmtEditUserTitle => 'प्रयोगकर्ता सम्पादन गर्नुहोस्';

  @override
  String get userMgmtUsernameRequiredLabel => 'प्रयोगकर्ता नाम *';

  @override
  String get userMgmtEnterUsernameHint => 'प्रयोगकर्ता नाम प्रविष्ट गर्नुहोस्';

  @override
  String get userMgmtUsernameRequiredMessage => 'प्रयोगकर्ता नाम आवश्यक छ';

  @override
  String get userMgmtUsernameMinLengthMessage =>
      'प्रयोगकर्ता नाम कम्तिमा ३ अक्षरको हुनुपर्छ';

  @override
  String get userMgmtPasswordRequiredLabel => 'पासवर्ड *';

  @override
  String get userMgmtEnterPasswordHint => 'पासवर्ड प्रविष्ट गर्नुहोस्';

  @override
  String get userMgmtPasswordRequiredMessage => 'पासवर्ड आवश्यक छ';

  @override
  String get userMgmtMinimum6CharsMessage => 'कम्तिमा ६ अक्षर';

  @override
  String get userMgmtRoleRequiredLabel => 'भूमिका *';

  @override
  String get userMgmtRoleRequiredMessage => 'भूमिका आवश्यक छ';

  @override
  String get userMgmtSaveUserButton => 'प्रयोगकर्ता सुरक्षित गर्नुहोस्';

  @override
  String get userMgmtThisIsYourAccountMessage => 'यो तपाईंको खाता हो';

  @override
  String get invoiceSettingsAppBarTitle => 'बीजक सेटिङहरू';

  @override
  String get invoiceSettingsSavedMessage =>
      'बीजक सेटिङहरू सफलतापूर्वक सुरक्षित भयो!';

  @override
  String get invoiceSettingsSignatureTooLargeMessage =>
      'हस्ताक्षर छवि २ MB भन्दा कम हुनुपर्छ।';

  @override
  String get invoiceSettingsWatermarkTooLargeMessage =>
      'वाटरमार्क छवि २ MB भन्दा कम हुनुपर्छ।';

  @override
  String get invoiceSettingsSectionGeneral => 'सामान्य';

  @override
  String get invoiceSettingsSectionBranding => 'ब्रान्डिङ';

  @override
  String get invoiceSettingsSectionTax => 'कर र GST';

  @override
  String get invoiceSettingsSectionTitlesLayouts => 'शीर्षक र लेआउट';

  @override
  String get invoiceSettingsSectionItems => 'बीजक वस्तुहरू';

  @override
  String get invoiceSettingsSectionSuppliers => 'आपूर्तिकर्ता';

  @override
  String get settingsEnablePurchaseBillsSuppliersLabel =>
      'खरिद बिल र आपूर्तिकर्ता सक्षम गर्नुहोस्';

  @override
  String get settingsEnablePurchaseBillsSuppliersSubtitle =>
      'ड्यासबोर्ड मेनुमा खरिद बिल र आपूर्तिकर्ता देखाउँछ';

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
  String get invoiceSettingsCustomerFieldsHeader => 'ग्राहक फिल्डहरू';

  @override
  String get invoiceSettingsCustomerFieldsHint =>
      'ग्राहक र इनभ्वाइसमा राख्न सकिने थप विवरणहरू। प्रत्येक सक्रिय गरिएमा मात्र ग्राहक र इनभ्वाइस फारममा देखिन्छ र PDF मा छापिन्छ।';

  @override
  String get invoiceSettingsShippingAddressLabel => 'छुट्टै ढुवानी ठेगाना';

  @override
  String get invoiceSettingsShippingAddressSubtitle =>
      'ढुवानी प्राप्तकर्ताको नाम, फोन र ठेगाना थप्नुहोस्। बिलिङ ठेगाना जस्तै भएमा एउटा मात्र ब्लक छापिन्छ';

  @override
  String get invoiceSettingsCustomerDobLabel => 'जन्म मिति';

  @override
  String get invoiceSettingsCustomerDobSubtitle =>
      'ग्राहकको जन्म मिति राख्नुहोस्। राखिएमा उमेर त्यसैबाट गणना हुन्छ';

  @override
  String get invoiceSettingsCustomerAgeLabel => 'उमेर';

  @override
  String get invoiceSettingsCustomerAgeSubtitle =>
      'ग्राहकको उमेर राख्नुहोस्। जन्म मिति नभएमा मात्र प्रयोग हुन्छ';

  @override
  String get invoiceSettingsCustomerGenderLabel => 'लिङ्ग';

  @override
  String get invoiceSettingsCustomerGenderSubtitle =>
      'ग्राहकको लिङ्ग राख्नुहोस् (पुरुष / महिला / अन्य)';

  @override
  String get invoiceSettingsCustomerCustomFieldsLabel =>
      'ग्राहक कस्टम फिल्डहरू';

  @override
  String get invoiceSettingsCustomerCustomFieldsSubtitle =>
      'आफ्नै ग्राहक फिल्डहरू बनाउनुहोस् (जस्तै बिरामी ID, रक्त समूह) र प्रत्येक ग्राहकमा भर्नुहोस्';

  @override
  String get invoiceSettingsCustomerCustomFieldHint => 'जस्तै बिरामी ID';

  @override
  String get invoiceSettingsPrintOnPdfLabel => 'PDF मा छाप्नुहोस्';

  @override
  String get invoiceSettingsPrintOnPdfSubtitle =>
      'यो फिल्ड इनभ्वाइस PDF र थर्मल रसिदहरूमा देखाउनुहोस्';

  @override
  String get customFieldPrintedOnPdfTooltip =>
      'PDF मा छापिन्छ — लुकाउन क्लिक गर्नुहोस्';

  @override
  String get customFieldNotPrintedOnPdfTooltip =>
      'PDF मा छापिँदैन — छाप्न क्लिक गर्नुहोस्';

  @override
  String customFieldMaxReachedHint(int max) {
    return 'तपाईं बढीमा $max फिल्ड थप्न सक्नुहुन्छ।';
  }

  @override
  String get customerFieldDobLabel => 'जन्म मिति';

  @override
  String get customerFieldClearDobTooltip => 'जन्म मिति खाली गर्नुहोस्';

  @override
  String get customerFieldAgeLabel => 'उमेर';

  @override
  String get customerFieldAgeFromDobHelper => 'जन्म मितिबाट गणना गरिएको';

  @override
  String get customerFieldAgeInvalidMessage =>
      '० देखि १५० बीचको उमेर राख्नुहोस्';

  @override
  String get customerFieldGenderLabel => 'लिङ्ग';

  @override
  String get customerFieldGenderNotSpecified => 'उल्लेख नगरिएको';

  @override
  String get customerFieldGenderMale => 'पुरुष';

  @override
  String get customerFieldGenderFemale => 'महिला';

  @override
  String get customerFieldGenderOther => 'अन्य';

  @override
  String get customerFieldShippingSameAsBillingLabel =>
      'ढुवानी ठेगाना बिलिङ ठेगाना जस्तै';

  @override
  String get customerFieldShipToNotPrintedHint =>
      'यो छानिएको बेला PDF मा बिलिङ ठेगाना मात्र छापिन्छ।';

  @override
  String get customerFieldShipToHeader => 'ढुवानी ठेगाना';

  @override
  String get createInvoiceCustomerDetailsDialogTitle => 'ग्राहक विवरण';

  @override
  String get customerFieldPersonalDetailsHeader => 'व्यक्तिगत विवरण';

  @override
  String get customerFieldAdditionalDetailsHeader => 'थप विवरण';

  @override
  String get customerFieldCopyFromBillingButton =>
      'बिलिङबाट प्रतिलिपि गर्नुहोस्';

  @override
  String get customerFieldRecipientNameLabel => 'प्राप्तकर्ताको नाम';

  @override
  String get customerFieldRecipientPhoneLabel => 'प्राप्तकर्ताको फोन';

  @override
  String get customerFieldShippingAddressLabel => 'ढुवानी ठेगाना';

  @override
  String get customerFieldShippingAddressRequiredMessage =>
      'ढुवानी ठेगाना राख्नुहोस्, वा \"बिलिङ जस्तै\" छान्नुहोस्';

  @override
  String get customerMgmtCsvDescShippingName => 'ढुवानी प्राप्तकर्ताको नाम';

  @override
  String get customerMgmtCsvDescShippingPhone => 'ढुवानी प्राप्तकर्ताको फोन';

  @override
  String get customerMgmtCsvDescShippingAddress =>
      'ढुवानी ठेगाना। खाली = बिलिङ जस्तै';

  @override
  String get customerMgmtCsvDescDob =>
      'जन्म मिति, yyyy-MM-dd (जस्तै 1990-06-15)';

  @override
  String get customerMgmtCsvDescAge =>
      'वर्षमा उमेर (dob खाली भएमा मात्र प्रयोग हुन्छ)';

  @override
  String get customerMgmtCsvDescGender => 'male, female वा other';

  @override
  String get customerMgmtCsvDescCustomField =>
      'प्रत्येक ग्राहक कस्टम फिल्डको लागि एउटा स्तम्भ, हेडर custom:<फिल्डको नाम> (जस्तै custom:Patient ID)';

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
  String get invoiceSettingsPrefixLabel => 'बीजक उपसर्ग';

  @override
  String get invoiceSettingsStartingNumberHelper =>
      'पहिलो बीजक यो नम्बरबाट सुरु हुनेछ';

  @override
  String get invoiceSettingsStartingNumberLockedMessage =>
      'बीजकहरू अवस्थित रहेसम्म सुरु नम्बर परिवर्तन गर्न सकिँदैन। कृपया सबै बीजक/कोटेसन (ट्र्यास सहित) स्थायी रूपमा मेटाएर पुनः प्रयास गर्नुहोस्।';

  @override
  String get invoiceSettingsQuantityColumnLabel => 'परिमाण स्तम्भ लेबल';

  @override
  String get invoiceSettingsAdditionalInfoLabel => 'थप जानकारी';

  @override
  String get invoiceSettingsThankYouNoteLabel => 'धन्यवाद टिप्पणी';

  @override
  String get invoiceSettingsHideInvoiceNumberLabel =>
      'पूर्वनिर्धारित रूपमा बीजक नम्बर लुकाउनुहोस्';

  @override
  String get invoiceSettingsHideInvoiceNumberSubtitle =>
      'नयाँ बीजक सिर्जना गर्दा पूर्वनिर्धारित रूपमा \"PDF मा बीजक नम्बर लुकाउनुहोस्\" सक्षम गर्नुहोस्।';

  @override
  String get invoiceSettingsTaxRateHint => 'जस्तै 18';

  @override
  String get invoiceSettingsTaxRateHelper => 'नयाँ बीजकहरूमा लागू हुन्छ';

  @override
  String get invoiceSettingsTaxEnabledLabel => 'पूर्वनिर्धारित रूपमा कर सक्षम';

  @override
  String get invoiceSettingsTaxEnabledSubtitle =>
      'नयाँ बीजक सिर्जना गर्दा पूर्वनिर्धारित रूपमा कर टगल सक्षम गर्नुहोस्।';

  @override
  String get invoiceSettingsTaxModeLabel => 'पूर्वनिर्धारित कर दर मोड';

  @override
  String get invoiceSettingsAppliesNewInvoicesOnly =>
      'नयाँ बीजकहरूमा मात्र लागू हुन्छ';

  @override
  String get invoiceSettingsTaxModeGlobal => 'समग्र';

  @override
  String get invoiceSettingsTaxModePerItem => 'प्रति वस्तु';

  @override
  String get invoiceSettingsShowGstFieldsLabel => 'GST सक्रिय गर्नुहोस्';

  @override
  String get invoiceSettingsShowGstFieldsSubtitle =>
      'भारतमा GST दर्ता भएका व्यवसायहरूका लागि: राज्य, आपूर्ति स्थान, रिभर्स चार्ज, CGST/SGST, GST एकाइ र GST रिपोर्टहरू';

  @override
  String get invoiceSettingsShowCgstSgstLabel => 'CGST/SGST देखाउनुहोस्';

  @override
  String get invoiceSettingsShowCgstSgstSubtitle =>
      'बीजकहरूमा करलाई CGST + SGST मा विभाजन गर्नुहोस् (भारतमा मात्र)।';

  @override
  String get invoiceSettingsDefaultGstTitleLabel =>
      'पूर्वनिर्धारित GST बीजक शीर्षक';

  @override
  String get invoiceSettingsDefaultTaxTitleLabel =>
      'पूर्वनिर्धारित कर बीजक शीर्षक';

  @override
  String get invoiceSettingsGstTitleHelperGst =>
      'नयाँ बीजकहरूमा पूर्वचयनित — जस्तै GST कम्पोजिसन स्किम व्यापारीहरूका लागि \"Bill of Supply\"';

  @override
  String get invoiceSettingsGstTitleHelperGeneric =>
      'नयाँ बीजकहरूमा पूर्वचयनित';

  @override
  String get quotationTitleEstimateLabel => 'अनुमान';

  @override
  String get quotationTitleProformaLabel => 'प्रोफर्मा बीजक';

  @override
  String get createInvoiceQuotationTitleLabel => 'कागजात शीर्षक';

  @override
  String get invoiceSettingsDefaultQuotationTitleLabel =>
      'पूर्वनिर्धारित कोटेसन शीर्षक';

  @override
  String get invoiceSettingsQuotationTitleHelper =>
      'नयाँ कोटेसनहरूमा पूर्वचयनित';

  @override
  String get invoiceSettingsShowRoundOffLabel => 'राउन्ड अफ देखाउनुहोस्';

  @override
  String get invoiceSettingsComputerGeneratedNoteLabel =>
      'कम्प्युटर-उत्पन्न पङ्क्ति';

  @override
  String get invoiceSettingsComputerGeneratedNoteSubtitle =>
      'प्रत्येक PDF र रसिदको अन्त्यमा \"This is a computer-generated invoice.\" (कागजातको शीर्षकसहित) छाप्नुहोस्, सबै टेम्प्लेटमा।';

  @override
  String get invoiceSettingsShowRoundOffSubtitle =>
      'बीजक PDF मा राउन्ड अफ पङ्क्ति + नेट रकम (नजिकको मानमा) र शब्दमा रकम देखाउनुहोस्।';

  @override
  String get invoiceSettingsShowAliasNameLabel => 'PDF मा उपनाम देखाउनुहोस्';

  @override
  String get invoiceSettingsShowAliasNameSubtitle =>
      'PDF मा उत्पादनको वास्तविक नामको सट्टा स्थानीय-भाषा उपनाम (यदि सेट गरिएको छ भने) छाप्नुहोस्';

  @override
  String get invoiceSettingsShowDescriptionLabel => 'उत्पादन विवरण देखाउनुहोस्';

  @override
  String get invoiceSettingsShowDescriptionSubtitle =>
      'प्रत्येक वस्तुको विवरण A4 PDF मा त्यसको मुनि एक पङ्क्तिको रूपमा छाप्नुहोस् (थर्मल रसिदमा होइन)';

  @override
  String get invoiceSettingsDescriptionNewLineLabel => 'विवरण नयाँ लाइनमा';

  @override
  String get invoiceSettingsDescriptionNewLineSubtitle =>
      'विवरणलाई वस्तुको नाम मुनिको लाइनको सट्टा वस्तु मुनि पूर्ण-चौडाइको पङ्क्तिको रूपमा छाप्नुहोस्';

  @override
  String get invoiceSettingsAllowFractionalQtyLabel =>
      'दशमलव परिमाण अनुमति दिनुहोस्';

  @override
  String get invoiceSettingsAllowFractionalQtySubtitle =>
      'दशमलव परिमाण सक्षम गर्नुहोस् (जस्तै 1.5 घण्टा, 0.5 किलो)';

  @override
  String get invoiceSettingsShowQuantityLabel => 'परिमाण फिल्ड देखाउनुहोस्';

  @override
  String get invoiceSettingsShowQuantitySubtitle =>
      'सेवा-आधारित बिलिङका लागि परिमाण लुकाउनुहोस्; मूल्य स्तम्भ \"दर\" बन्छ';

  @override
  String get invoiceSettingsShowDiscountLabel => 'छुट स्तम्भ देखाउनुहोस्';

  @override
  String get invoiceSettingsShowDiscountSubtitle =>
      'वस्तु-स्तरको छुट प्रयोग नगर्ने ग्राहकहरूका लागि छुट स्तम्भ लुकाउनुहोस्';

  @override
  String get invoiceSettingsShowTypeTagLabel =>
      'उत्पादन/सेवा ट्याग देखाउनुहोस्';

  @override
  String get invoiceSettingsShowTypeTagSubtitle =>
      'प्रत्येक बीजक वस्तुमा उत्पादन/सेवा लेबल देखाउनुहोस् वा लुकाउनुहोस्';

  @override
  String get invoiceSettingsAllowDuplicateItemsLabel =>
      'डुप्लिकेट बीजक वस्तु अनुमति दिनुहोस्';

  @override
  String get invoiceSettingsAllowDuplicateItemsSubtitle =>
      'एउटै उत्पादन बीजकमा एकपटक भन्दा बढी थप्न अनुमति दिनुहोस्';

  @override
  String get invoiceSettingsShowPrevBalanceLabel =>
      'अघिल्लो बाँकी रकम देखाउनुहोस्';

  @override
  String get invoiceSettingsShowPrevBalanceSubtitle =>
      'बीजक PDF मा गणना गरिएको अघिल्लो बाँकी रकम देखाउनुहोस्';

  @override
  String get invoiceSettingsLogoPositionLabel => 'कम्पनी लोगो स्थिति';

  @override
  String get invoiceSettingsLogoSizeLabel => 'कम्पनी लोगो साइज';

  @override
  String get commonLeftLabel => 'बायाँ';

  @override
  String get commonRightLabel => 'दायाँ';

  @override
  String get invoiceSettingsSignatureImageLabel => 'हस्ताक्षर छवि';

  @override
  String get invoiceSettingsSignatureImageSubtitle =>
      'अधिकृत हस्ताक्षरको रूपमा बीजकमा छापिन्छ';

  @override
  String get invoiceSettingsImageFormatHint => 'PNG, JPG वा JPEG — अधिकतम 2 MB';

  @override
  String get invoiceSettingsChangeSignatureButton =>
      'हस्ताक्षर परिवर्तन गर्नुहोस्';

  @override
  String get invoiceSettingsUploadSignatureButton =>
      'हस्ताक्षर अपलोड गर्नुहोस्';

  @override
  String get invoiceSettingsSignatureSizeLabel => 'हस्ताक्षर साइज';

  @override
  String get invoiceSettingsSignaturePositionLabel => 'हस्ताक्षर स्थिति';

  @override
  String get invoiceSettingsWatermarkImageLabel => 'वाटरमार्क छवि';

  @override
  String get invoiceSettingsWatermarkImageSubtitle =>
      'बीजक PDF मा देखाइन्छ (थर्मल रसिदमा छापिँदैन)';

  @override
  String get invoiceSettingsChangeWatermarkButton =>
      'वाटरमार्क परिवर्तन गर्नुहोस्';

  @override
  String get invoiceSettingsUploadWatermarkButton =>
      'वाटरमार्क अपलोड गर्नुहोस्';

  @override
  String get invoiceSettingsWatermarkPlacementLabel => 'वाटरमार्क स्थान';

  @override
  String get invoiceSettingsWatermarkPlacementItemsTable => 'वस्तु तालिका';

  @override
  String get invoiceSettingsWatermarkPlacementFullPage => 'पूरा पृष्ठ';

  @override
  String invoiceSettingsOpacityLabel(int value) {
    return 'अस्पष्टता: $value%';
  }

  @override
  String invoiceSettingsPercentValueLabel(int value) {
    return '$value%';
  }

  @override
  String get invoiceSettingsPromoTitle => 'तपाईंको बीजकमा थप फिल्डहरू चाहियो?';

  @override
  String get invoiceSettingsPromoBody =>
      'PO नम्बर, प्रोजेक्ट कोड, विभाग, वा कुनै पनि कस्टम फिल्ड थप्नुहोस्।';

  @override
  String get invoiceSettingsPromoButton => 'विकल्पहरू हेर्नुहोस्';

  @override
  String get pdfSettingsTitle => 'पीडीएफ सेटिङ';

  @override
  String get pdfSettingsSubtitle =>
      'इनभोइस, कोटेसन र रसिद पीडीएफ टेम्प्लेटहरू अनुकूलन गर्नुहोस्';

  @override
  String get pdfSettingsResetToDefaultButton =>
      'पूर्वनिर्धारितमा रिसेट गर्नुहोस्';

  @override
  String get pdfSettingsSaveSettingsButton => 'सेटिङहरू सुरक्षित गर्नुहोस्';

  @override
  String get pdfSettingsTemplatesLabel => 'टेम्प्लेटहरू';

  @override
  String pdfSettingsNoTemplatesForPageSizeMessage(String pageSize) {
    return '$pageSize का लागि कुनै टेम्प्लेट छैन';
  }

  @override
  String get pdfSettingsSavedSnackbar => 'पीडीएफ सेटिङहरू सुरक्षित गरियो';

  @override
  String get commonActiveLabel => 'सक्रिय';

  @override
  String get commonUnavailableLabel => 'उपलब्ध छैन';

  @override
  String get pdfSettingsDisplayOptionsLabel => 'प्रदर्शन विकल्पहरू';

  @override
  String get pdfSettingsShowTotalQtyRowLabel =>
      'कुल परिमाण पङ्क्ति देखाउनुहोस्';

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
  String get pdfSettingsItemLayoutLabel => 'वस्तु लेआउट';

  @override
  String get pdfSettingsItemLayoutTableLabel => 'तालिका';

  @override
  String get pdfSettingsItemLayoutDetailedLabel => 'विस्तृत';

  @override
  String get pdfSettingsItemLayoutHelpText =>
      'तालिका: प्रति वस्तु एक लाइन (Sl/नाम/परिमाण/दर/कुल). विस्तृत: नाम आफ्नै लाइनमा, त्यसपछि परिमाण/दर/कुल तल।';

  @override
  String get pdfSettingsCompanyNameSizeLabel => 'कम्पनी नामको साइज';

  @override
  String get pdfSettingsFontSizeLabel => 'PDF पाठको साइज';

  @override
  String get pdfMarginLabel => 'पेज मार्जिन';

  @override
  String get pdfMarginTemplate => 'टेम्प्लेटको आफ्नै';

  @override
  String get pdfMarginNarrow => 'साँघुरो (५ मिमी)';

  @override
  String get pdfMarginNormal => 'सामान्य (८ मिमी)';

  @override
  String get pdfMarginWide => 'फराकिलो (१५ मिमी)';

  @override
  String get pdfLetterheadTopLabel => 'लेटरहेडका लागि माथि ठाउँ';

  @override
  String pdfLetterheadTopHelp(int max) {
    return 'पहिले नै छापिएको लेटरहेड कागजका लागि हरेक पेजमा थप ठाउँ (0–$max मिमी)। थर्मल रसिदमा लागू हुँदैन।';
  }

  @override
  String get pdfSettingsSectionSizesLabel => 'खण्ड साइजहरू';

  @override
  String get pdfSettingsDocTitleSizeLabel => 'कागजात शीर्षकको साइज';

  @override
  String get pdfSettingsTableHeaderSizeLabel => 'तालिका हेडरको साइज';

  @override
  String get pdfSettingsTableItemsSizeLabel => 'तालिका वस्तुहरूको साइज';

  @override
  String get pdfSettingsTotalsSizeLabel => 'जम्माको साइज';

  @override
  String get pdfFontSizeSameAsOverallLabel => 'समग्र जस्तै';

  @override
  String get pdfSettingsThemeColorLabel => 'थिम रङ';

  @override
  String get pdfSettingsHexErrorText => '#RRGGBB प्रयोग गर्नुहोस्';

  @override
  String get pdfSettingsPickColorTooltip => 'रङ पिकर खोल्नुहोस्';

  @override
  String get pdfSettingsPickThemeColorDialogTitle => 'थिम रङ छान्नुहोस्';

  @override
  String get pdfSettingsPreviewDisclaimer =>
      'पूर्वावलोकन अन्तिम पीडीएफमा अलि फरक हुन सक्छ।';

  @override
  String get pdfSettingsCustomTemplatePromoTitle =>
      'अनुकूलित टेम्प्लेट चाहनुहुन्छ?';

  @override
  String get pdfSettingsCustomTemplatePromoBody =>
      'तपाईंको ब्रान्डसँग मेल खाने डिजाइन पाउनुहोस् — रङ, फन्ट, र लेआउट।';

  @override
  String get pdfSettingsCustomizationOptionsButton => 'अनुकूलन विकल्पहरू';

  @override
  String get pdfTemplateClassicName => 'क्लासिक';

  @override
  String get pdfTemplateClassicDescription =>
      'सफा संरचनासहितको परम्परागत लेआउट';

  @override
  String get pdfTemplateModernName => 'मोडर्न';

  @override
  String get pdfTemplateModernDescription =>
      'समकालीन स्टाइलिङसहितको बोल्ड हेडर';

  @override
  String get pdfTemplateMinimalName => 'मिनिमल';

  @override
  String get pdfTemplateMinimalDescription => 'सरल र ध्यान नभड्काउने';

  @override
  String get pdfTemplateExecutiveName => 'एक्जिक्युटिभ';

  @override
  String get pdfTemplateExecutiveDescription =>
      'संरचित बिलिङ ब्लकसहितको प्रिमियम व्यावसायिक लेआउट';

  @override
  String get pdfTemplateCompactName => 'कम्प्याक्ट';

  @override
  String get pdfTemplateCompactDescription =>
      'A6 प्रिन्टिङका लागि उपयुक्त, ठाउँ-कुशल रसिद लेआउट';

  @override
  String get pdfTemplateThermalName => 'थर्मल';

  @override
  String get pdfTemplateThermalDescription =>
      '80mm र 58mm थर्मल प्रिन्टरका लागि साँघुरो रसिद लेआउट';

  @override
  String get pdfTemplateGridClassicName => 'ग्रिड क्लासिक';

  @override
  String get pdfTemplateGridClassicDescription =>
      'A4, A5 र A6 का लागि पुरानो शैलीको बर्डर भएको ट्याबुलर बिल';

  @override
  String get companyInfoAppBarTitle => 'कम्पनी जानकारी';

  @override
  String get companyInfoUploadLogoLabel => 'लोगो अपलोड गर्नुहोस्';

  @override
  String get companyInfoClickToBrowseLabel => 'ब्राउज गर्न क्लिक गर्नुहोस्';

  @override
  String get companyInfoRemoveLogoButton => 'लोगो हटाउनुहोस्';

  @override
  String get companyInfoShowOnPdfLabel => 'PDF मा देखाउनुहोस्';

  @override
  String get companyInfoLogoRequirementsHint =>
      'अधिकतम 1080×1080 px · 2 MB\nPNG वा JPG मात्र';

  @override
  String get companyInfoLogoSectionLabel => 'कम्पनी लोगो';

  @override
  String get companyInfoDetailsSectionLabel => 'कम्पनी विवरण';

  @override
  String get companyInfoBusinessTypeSectionLabel => 'व्यवसाय प्रकार';

  @override
  String get companyInfoPaymentSettingsSectionLabel => 'भुक्तानी सेटिङ';

  @override
  String get companyInfoUpiAccountsSectionLabel => 'UPI खाताहरू';

  @override
  String get companyInfoBankAccountsSectionLabel => 'बैंक खाताहरू';

  @override
  String get fieldGstinLabel => 'GSTIN';

  @override
  String get fieldTaxVatNoLabel => 'कर/भ्याट नम्बर';

  @override
  String get fieldPanLabel => 'PAN';

  @override
  String get fieldTinLabel => 'TIN';

  @override
  String get fieldVatRegNoLabel => 'भ्याट दर्ता नम्बर';

  @override
  String get companyInfoFssaiCodeLabel => 'FSSAI कोड';

  @override
  String get companyInfoRegistrationsSectionLabel => 'अन्य दर्ता';

  @override
  String get companyInfoRegistrationsHint =>
      'कर परिचय नम्बरमुनि छापिने इजाजतपत्र वा दर्ता नम्बरहरू, जस्तै CIN, उद्यम नं., औषधि इजाजतपत्र नं.। बढीमा ४।';

  @override
  String get companyInfoRegistrationNumberLabel => 'नम्बर';

  @override
  String get companyInfoAddRegistrationButton => 'दर्ता थप्नुहोस्';

  @override
  String get companyInfoPhoneHelperText =>
      'धेरै नम्बरहरू: अल्पविरामले छुट्याउनुहोस्';

  @override
  String get fieldWebsiteLabel => 'वेबसाइट';

  @override
  String get companyInfoBusinessTypeTitle => 'व्यवसाय प्रकार';

  @override
  String get companyInfoBusinessTypeSubtitle =>
      'उत्पादन सूची र बीजकमा वस्तु प्रकार विकल्पहरू नियन्त्रण गर्छ';

  @override
  String get labelBoth => 'दुवै';

  @override
  String get companyInfoSetAsDefaultTooltip => 'पूर्वनिर्धारित बनाउनुहोस्';

  @override
  String get companyInfoUpiIdLabel => 'UPI ID';

  @override
  String get companyInfoAddUpiAccountButton => 'UPI खाता थप्नुहोस्';

  @override
  String get paymentQrSourceUpi => 'UPI ID बाट बनाउनुहोस्';

  @override
  String get paymentQrSourceImage => 'QR तस्बिर अपलोड गर्नुहोस्';

  @override
  String get paymentQrSourceHelp =>
      'UPI QR को सट्टा आफ्नै QR कोड (PayPal, Wise, बैंक QR...) प्रयोग गर्नुहोस्। हरेक बीजकका लागि एउटा छान्नुहोस्।';

  @override
  String get paymentQrSourceUpiHelp =>
      'तपाईंको UPI ID बाट बीजक रकम भरिएको UPI QR बनाउँछ। हरेक बीजकका लागि एउटा छान्नुहोस्।';

  @override
  String get companyInfoPaymentQrSectionLabel => 'भुक्तानी QR तस्बिरहरू';

  @override
  String get companyInfoAddPaymentQrButton => 'QR तस्बिर थप्नुहोस्';

  @override
  String get companyInfoPaymentQrLabelHint => 'जस्तै PayPal मार्फत भुक्तानी';

  @override
  String get createInvoicePaymentQrLabel => 'भुक्तानी QR';

  @override
  String get paymentQrDefaultTitle => 'भुक्तानीका लागि स्क्यान गर्नुहोस्';

  @override
  String get companyInfoShowQrToggleTitle => 'बीजकमा QR कोड देखाउनुहोस्';

  @override
  String get companyInfoShowQrToggleSubtitle =>
      'उत्पन्न PDF मा स्क्यान गर्न मिल्ने भुक्तानी QR कोड थप्छ';

  @override
  String get companyInfoShowBankDetailsToggleTitle =>
      'बीजकमा बैंक विवरण देखाउनुहोस्';

  @override
  String get companyInfoShowBankDetailsToggleSubtitle =>
      'उत्पन्न PDF मा बैंक खाता विवरण छाप्छ';

  @override
  String get fieldBankNameLabel => 'बैंकको नाम';

  @override
  String get fieldAccountNumberLabel => 'खाता नम्बर';

  @override
  String get fieldIfscCodeLabel => 'IFSC कोड';

  @override
  String get fieldIbanLabel => 'IBAN';

  @override
  String get companyInfoAddBankAccountButton => 'बैंक खाता थप्नुहोस्';

  @override
  String get companyInfoEditBankAccountTitle => 'बैंक खाता सम्पादन गर्नुहोस्';

  @override
  String get fieldBankAccountNameLabel => 'खाता नाम';

  @override
  String get tooltipShowOnInvoicePdf => 'बीजक PDF मा देखाउनुहोस्';

  @override
  String get companyInfoSavedSuccessMessage =>
      'कम्पनी जानकारी सफलतापूर्वक सुरक्षित भयो';

  @override
  String get companyInfoImageTooLargeMessage =>
      'छवि फाइल 2 MB भन्दा कम हुनुपर्छ।';

  @override
  String get companyInfoInvalidImageMessage => 'अमान्य छवि फाइल।';

  @override
  String get companyInfoCmykImageMessage =>
      'यो छवि CMYK रङमा छ, जुन समर्थित छैन। कृपया यसलाई PNG मा सेभ गरी फेरि अपलोड गर्नुहोस्।';

  @override
  String get companyInfoImageDimensionsMessage =>
      'छवि अधिकतम 1080x1080 पिक्सेल हुनुपर्छ।';

  @override
  String get companyInfoHintExampleBankName => 'जस्तै HDFC बैंक';

  @override
  String get companyInfoHintExampleAccountLabel => 'जस्तै मुख्य खाता';

  @override
  String get actionConfirm => 'पुष्टि गर्नुहोस्';

  @override
  String get actionShare => 'साझा गर्नुहोस्';

  @override
  String get appInfoTitle => 'सफ्टवेयर जानकारी';

  @override
  String get appInfoAppDetailsTitle => 'एप विवरण';

  @override
  String get appInfoAppNameLabel => 'एपको नाम';

  @override
  String get appInfoVersionLabel => 'संस्करण';

  @override
  String get appInfoLicenseLabel => 'लाइसेन्स';

  @override
  String get appInfoDeveloperTitle => 'विकासकर्ता';

  @override
  String get appInfoDeveloperLabel => 'विकासकर्ता';

  @override
  String get appInfoSupportEmailLabel => 'सहयोग इमेल';

  @override
  String appInfoFooterCopyright(int year, String developer, String license) {
    return '© $year $developer  |  $license लाइसेन्स अन्तर्गत जारी';
  }

  @override
  String get appInfoCheckingLabel => 'जाँच हुँदैछ...';

  @override
  String get appInfoUpdateAvailableLabel => 'अपडेट उपलब्ध छ';

  @override
  String get appInfoUpToDateLabel => 'अद्यावधिक';

  @override
  String get appInfoCheckFailedLabel => 'जाँच असफल';

  @override
  String get appInfoUpdatesTitle => 'अपडेटहरू';

  @override
  String get appInfoCurrentVersionLabel => 'हालको संस्करण';

  @override
  String get appInfoLatestVersionLabel => 'नवीनतम संस्करण';

  @override
  String get appInfoCheckNowButton => 'अहिले जाँच गर्नुहोस्';

  @override
  String get backupManagementTitle => 'ब्याकअप व्यवस्थापन';

  @override
  String get backupCreateDbButton => 'DB ब्याकअप बनाउनुहोस्';

  @override
  String get backupExportJsonButton => 'JSON निर्यात गर्नुहोस्';

  @override
  String get backupImportButton => 'ब्याकअप आयात गर्नुहोस्';

  @override
  String get backupNoBackupsFoundMessage => 'कुनै ब्याकअप फेला परेन';

  @override
  String backupSizeLabel(String size) {
    return 'साइज: $size';
  }

  @override
  String backupCreatedLabel(String date) {
    return 'बनाइयो: $date';
  }

  @override
  String backupLoadErrorMessage(String error) {
    return 'ब्याकअपहरू लोड गर्न असफल: $error';
  }

  @override
  String get backupCreatedSuccessMessage => 'ब्याकअप सफलतापूर्वक बनाइयो!';

  @override
  String backupCreateErrorMessage(String error) {
    return 'ब्याकअप बनाउन असफल: $error';
  }

  @override
  String get backupRestoreConfirmTitle => 'ब्याकअप पुनर्स्थापना गर्नुहोस्';

  @override
  String get backupRestoreConfirmBody =>
      'यसले हालका सबै डेटालाई ब्याकअपले प्रतिस्थापन गर्नेछ। के तपाईं निश्चित हुनुहुन्छ?';

  @override
  String backupRestoreErrorMessage(String error) {
    return 'ब्याकअप पुनर्स्थापना गर्न असफल: $error';
  }

  @override
  String get backupDeleteConfirmTitle => 'ब्याकअप मेटाउनुहोस्';

  @override
  String get backupDeleteConfirmBody =>
      'के तपाईं यो ब्याकअप मेटाउन निश्चित हुनुहुन्छ?';

  @override
  String get backupDeletedSuccessMessage => 'ब्याकअप सफलतापूर्वक मेटाइयो!';

  @override
  String get backupDeleteFailedMessage => 'ब्याकअप मेटाउन असफल';

  @override
  String backupDeleteErrorMessage(String error) {
    return 'ब्याकअप मेटाउन असफल: $error';
  }

  @override
  String get backupSavedToDownloadsMessage =>
      'ब्याकअप डाउनलोड फोल्डरमा सुरक्षित गरियो।';

  @override
  String backupDownloadErrorMessage(String error) {
    return 'ब्याकअप डाउनलोड गर्न असफल: $error';
  }

  @override
  String backupShareErrorMessage(String error) {
    return 'ब्याकअप साझा गर्न असफल: $error';
  }

  @override
  String backupImportErrorMessage(String error) {
    return 'ब्याकअप आयात गर्न असफल: $error';
  }

  @override
  String get backupRestoreSuccessTitle => 'पुनर्स्थापना सफल';

  @override
  String get backupRestoreSuccessBody =>
      'डाटाबेस सफलतापूर्वक पुनर्स्थापना भयो।\n\nपरिवर्तनहरू लागू गर्न एपलाई पुनः सुरु गर्नुपर्छ। कृपया एप्लिकेसन बन्द गरी फेरि खोल्नुहोस्।';

  @override
  String get backupCloseLaterButton => 'पछि बन्द गर्नुहोस्';

  @override
  String get backupCloseAppNowButton => 'अहिले एप बन्द गर्नुहोस्';

  @override
  String get commonSuccessTitle => 'सफल';

  @override
  String get commonErrorTitle => 'त्रुटि';

  @override
  String get productColumnsScreenTitle => 'उत्पादन विवरण अनुकूलन गर्नुहोस्';

  @override
  String get productColumnsSavedMessage => 'उत्पादन स्तम्भहरू सुरक्षित गरियो।';

  @override
  String get productColumnsIntroText =>
      'उत्पादन थप्ने/सम्पादन फारम, उत्पादन सूची, र बीजक लाइन आइटममा कुन फिल्डहरू देखिने भनी छान्नुहोस्। नाम र मूल्य सधैं आवश्यक हुन्छ।';

  @override
  String get productColumnsNameLabel => 'नाम';

  @override
  String get productColumnsPriceLabel => 'मूल्य';

  @override
  String get productColumnsAlwaysRequiredSubtitle => 'सधैं देखाइन्छ — आवश्यक।';

  @override
  String get productColumnsStockLabel => 'स्टक';

  @override
  String get productColumnsStockSubtitle =>
      'यदि तपाईं कहिल्यै स्टक ट्र्याक गर्नुहुन्न भने बन्द गर्नुहोस् — उत्पादनहरूले पूर्वनिर्धारित रूपमा असीमित स्टक मान्छन्।';

  @override
  String get productColumnsProductFieldsSectionTitle => 'उत्पादन फिल्डहरू';

  @override
  String get productColumnsAliasNameLabel => 'उपनाम';

  @override
  String get productColumnsAliasNameSubtitle =>
      'PDF/प्रिन्टिङका लागि स्थानीय-भाषा प्रदर्शन नाम।';

  @override
  String get productColumnsTaxRateLabel => 'कर दर';

  @override
  String get productColumnsTaxRateSubtitle => 'प्रति-उत्पादन कर प्रतिशत।';

  @override
  String get productColumnsHsnSacLabel => 'HSN/SAC';

  @override
  String get productColumnsHsnSacSubtitle => 'HSN वा SAC कोड फिल्ड।';

  @override
  String get productColumnsDescriptionLabel => 'विवरण';

  @override
  String get productColumnsDescriptionSubtitle =>
      'स्वतन्त्र-पाठ उत्पादन विवरण।';

  @override
  String get productColumnsPurchasePriceLabel => 'खरिद मूल्य';

  @override
  String get productColumnsPurchasePriceSubtitle =>
      'मार्जिन ट्र्याकिङका लागि लागत मूल्य।';

  @override
  String get productColumnsPurchasePriceAdminOnlyLabel =>
      'खरिद मूल्य: एडमिन मात्र';

  @override
  String get productColumnsPurchasePriceAdminOnlySubtitle =>
      'गैर-एडमिन प्रयोगकर्ताहरूबाट खरिद मूल्य, नाफा र स्टक मूल्य लुकाउनुहोस्।';

  @override
  String get productColumnsStockEditAdminOnlyLabel =>
      'स्टक सम्पादन: एडमिन मात्र';

  @override
  String get productColumnsStockEditAdminOnlySubtitle =>
      'गैर-एडमिन प्रयोगकर्ताहरूले स्टक परिमाण सेट वा परिवर्तन गर्न, वा CSV बाट उत्पादनहरू आयात गर्न सक्दैनन्।';

  @override
  String get productColumnsDefaultDiscountLabel => 'पूर्वनिर्धारित छुट';

  @override
  String get productColumnsDefaultDiscountSubtitle =>
      'यो उत्पादन बीजकमा थप्दा पहिले-भरिएको छुट।';

  @override
  String get productColumnsUnitLabel => 'एकाइ';

  @override
  String get productColumnsUnitSubtitle => 'मापनको एकाइ (पिस, केजी, घण्टा...)।';

  @override
  String get productColumnsProductServiceTypeLabel => 'उत्पादन/सेवा प्रकार';

  @override
  String get productColumnsProductServiceTypeSubtitle =>
      'खण्डित उत्पादन बनाम सेवा चयनकर्ता।';

  @override
  String get productColumnsMetadataLabel => 'उत्पादन मेटाडेटा';

  @override
  String get productColumnsMetadataSubtitle =>
      'भण्डारण स्थान, कन्टेनर/ब्याच नम्बर, म्याद सकिने, निर्माण मिति, आपूर्तिकर्ता, SKU, नोटहरू।';

  @override
  String get productColumnsMetaStorageLocationLabel => 'भण्डारण स्थान';

  @override
  String get productColumnsMetaContainerNumberLabel => 'कन्टेनर नम्बर';

  @override
  String get productColumnsMetaBatchNumberLabel => 'ब्याच नम्बर';

  @override
  String get productColumnsMetaExpiryDateLabel => 'म्याद सकिने मिति';

  @override
  String get productColumnsMetaManufactureDateLabel => 'निर्माण मिति';

  @override
  String get productColumnsMetaManufactureNameLabel => 'Manufacturer Name';

  @override
  String get productColumnsMetaSupplierNameLabel => 'आपूर्तिकर्ता नाम';

  @override
  String get productColumnsMetaSkuCodeLabel => 'SKU कोड';

  @override
  String get productColumnsMetaNotesLabel => 'नोटहरू';

  @override
  String get productColumnsMetaMrpLabel => 'एमआरपी';

  @override
  String get productColumnsExtraCostLabel => 'अतिरिक्त लागत';

  @override
  String get productColumnsExtraCostSubtitle =>
      'बीजक लाइन आइटममा वैकल्पिक फ्ल्याट अतिरिक्त शुल्क।';

  @override
  String get settingsOptionsComingSoonMessage => 'विकल्पहरू छिट्टै आउँदैछन्...';

  @override
  String get settingsNavCompanyInfoLabel => 'कम्पनी जानकारी';

  @override
  String get settingsNavCompaniesLabel => 'कम्पनीहरू';

  @override
  String get settingsNavTeamLabel => 'टिम';

  @override
  String get settingsNavBackupLabel => 'ब्याकअप';

  @override
  String get settingsNavUsersLabel => 'प्रयोगकर्ताहरू';

  @override
  String get settingsNavProductDetailsLabel => 'उत्पादन विवरण';

  @override
  String get settingsNavCustomerDetailsLabel => 'Customer Details';

  @override
  String get customerDetailsScreenTitle => 'Customize Customer Details';

  @override
  String get customerDetailsSavedMessage => 'Customer details saved.';

  @override
  String get settingsNavCustomizeLabel => 'अनुकूलन गर्नुहोस्';

  @override
  String get settingsNavAccessibilityLabel => 'पहुँचयोग्यता';

  @override
  String get settingsNavSoftwareInfoLabel => 'सफ्टवेयर जानकारी';

  @override
  String get companyMgmtTitle => 'कम्पनीहरू व्यवस्थापन गर्नुहोस्';

  @override
  String get companyMgmtActiveBadge => 'सक्रिय';

  @override
  String get companyMgmtSwitchButton => 'स्विच गर्नुहोस्';

  @override
  String get companyMgmtSwitchConfirmTitle => 'कम्पनी स्विच गर्ने हो?';

  @override
  String companyMgmtSwitchConfirmBody(String name) {
    return '\"$name\" मा स्विच गर्न Invoiso पुनः सुरु हुनेछ।';
  }

  @override
  String get companyMgmtNewCompanyButton => '+ नयाँ कम्पनी';

  @override
  String get companyMgmtNewCompanyTitle => 'नयाँ कम्पनी';

  @override
  String get companyMgmtAdminAccountSectionLabel => 'एडमिन खाता';

  @override
  String get companyMgmtCreateButton => 'सिर्जना गर्नुहोस्';

  @override
  String get companyMgmtDeleteButton => 'यो कम्पनी मेटाउनुहोस्';

  @override
  String companyMgmtDeleteConfirmTitle(String name) {
    return '\"$name\" मेटाउने हो?';
  }

  @override
  String get companyMgmtDeleteConfirmBody =>
      'यसले यस कम्पनीको सम्पूर्ण डाटा स्थायी रूपमा मेटाउँछ र यो फिर्ता गर्न सकिँदैन। पुष्टि गर्न कम्पनीको नाम टाइप गर्नुहोस्।';

  @override
  String get companyMgmtRenameTooltip => 'नाम परिवर्तन गर्नुहोस्';

  @override
  String get companyMgmtRenameTitle => 'कम्पनीको नाम परिवर्तन गर्नुहोस्';

  @override
  String get companyMgmtNameTakenMessage =>
      'यो नामको कम्पनी पहिले नै अवस्थित छ';

  @override
  String companyMgmtSwitchErrorMessage(String error) {
    return 'कम्पनी स्विच गर्न असफल: $error';
  }

  @override
  String get companyMgmtSwitchRestartTitle => 'कम्पनी स्विच भयो';

  @override
  String get companyMgmtSwitchRestartBody =>
      'कम्पनी स्विच पूरा गर्न Invoiso लाई पुनः सुरु गर्नुपर्छ। कृपया एप्लिकेसन बन्द गरी पुनः खोल्नुहोस्।';

  @override
  String get companyMgmtCreateRestartTitle => 'कम्पनी सिर्जना भयो';

  @override
  String get companyMgmtCreateRestartBody =>
      'तपाईंको नयाँ कम्पनी तयार छ। जारी राख्न कृपया एप्लिकेसन बन्द गरी पुनः खोल्नुहोस्।';

  @override
  String get companyMgmtDeletedMessage => 'कम्पनी मेटाइयो';

  @override
  String get companyMgmtDeleteRestartTitle => 'कम्पनी मेटाइयो';

  @override
  String get companyMgmtDeleteRestartBody =>
      'कम्पनी मेटाइयो र Invoiso अर्को कम्पनीमा स्विच भयो। जारी राख्न कृपया एप्लिकेसन बन्द गरी पुनः खोल्नुहोस्।';

  @override
  String get companyMgmtOnlyCompanyTooltip =>
      'यो मेटाउनु अघि तपाईंलाई कम्तिमा अर्को एउटा कम्पनी चाहिन्छ';

  @override
  String get companyMgmtHeading => 'कम्पनीहरू';

  @override
  String get companyMgmtSubtitle =>
      'प्रत्येक कम्पनीले आफ्नै इनभ्वाइस, ग्राहक, स्टक र सेटिङहरू छुट्टै राख्छ।';

  @override
  String get companyMgmtPickTitle => 'कम्पनी छान्नुहोस्';

  @override
  String get companyMgmtPickSubtitle =>
      'साइन इन गर्ने कम्पनी छान्नुहोस्। प्रत्येकका आफ्नै प्रयोगकर्ता र डाटा हुन्छन्।';

  @override
  String get companyMgmtSignedInTo => 'साइन इन गरिएको';

  @override
  String get companyMgmtOtherCompanies => 'अन्य कम्पनीहरू';

  @override
  String get companyMgmtAddAnother => 'अर्को कम्पनी थप्नुहोस्';

  @override
  String companyMgmtCreatedOn(String date) {
    return '$date मा सिर्जना गरिएको';
  }

  @override
  String get companyMgmtSwitchSignsOutNote =>
      'कम्पनी बदल्दा वा नयाँ बनाउँदा तपाईं साइन आउट हुनुहुन्छ र लगइन स्क्रिनमा फर्किनुहुन्छ।';

  @override
  String get companyMgmtSelected => 'छानिएको';

  @override
  String companyMgmtReadyToSignIn(String name) {
    return '$name मा साइन इन गर्न तयार';
  }

  @override
  String get companyMgmtContinueToSignIn => 'साइन इनमा जारी राख्नुहोस्';

  @override
  String get companyMgmtRenameDeleteHint =>
      'नाम बदल्न वा मेटाउन कम्पनीको एडमिनको रूपमा साइन इन गर्नुहोस्।';

  @override
  String get loginCompanyGearTooltip => 'कम्पनीहरू व्यवस्थापन गर्नुहोस्';

  @override
  String get loginCompanySelectorLabel => 'कम्पनी';

  @override
  String get customizationEyebrowLabel => 'अनुकूलन';

  @override
  String get customizationHeadline => 'तपाईंको व्यवसायको लागि अनुकूलित';

  @override
  String get customizationSubtitle =>
      'आफूलाई चाहिने कुरा छान्नुहोस् र अनुरोध पठाउनुहोस्। हामी २४ घण्टाभित्र सम्पर्क गर्नेछौं।';

  @override
  String get customizationRecommendedBadge => 'सिफारिस गरिएको';

  @override
  String customizationDeliveryLabel(String delivery) {
    return 'डेलिभरी: $delivery';
  }

  @override
  String get customizationRequestButton => 'अनुरोध गर्नुहोस्';

  @override
  String get customizationFormOpenErrorMessage =>
      'फारम खोल्न सकिएन। कृपया आफ्नो ब्राउजरमा forms.gle/LyX6Z2kBNR2BpwVu7 भ्रमण गर्नुहोस्।';

  @override
  String get customizationDisclaimerMessage =>
      'मूल्यहरू सांकेतिक हुन्। जटिलताको आधारमा अन्तिम मूल्य फरक हुन सक्छ। दायरा सहमति पछि भुक्तानी लिइन्छ।';

  @override
  String get customizationPdfTemplateTitle => 'अनुकूलित PDF टेम्प्लेट';

  @override
  String get customizationPdfTemplateDescription =>
      'तपाईंको ब्रान्डसँग मिल्ने बीजक टेम्प्लेट पाउनुहोस् — तपाईंको रंगहरू, फन्टहरू, लोगो स्थान, र लेआउट।';

  @override
  String get customizationPdfTemplateDelivery => '२–५ दिन';

  @override
  String get customizationCustomFieldsTitle => 'अनुकूलित फिल्डहरू';

  @override
  String get customizationCustomFieldsDescription =>
      'तपाईंको बीजकहरूमा अतिरिक्त फिल्डहरू चाहिन्छ? (PO नम्बर, प्रोजेक्ट कोड, विभाग, आदि) हामी तपाईंको लागि थप्नेछौं।';

  @override
  String get customizationCustomFieldsDelivery => '१–३ दिन';

  @override
  String get customizationWhiteLabelTitle =>
      'व्हाइट-लेबल / ब्रान्डिङ हटाउनुहोस्';

  @override
  String get customizationWhiteLabelDescription =>
      'एपबाट सबै Invoiso ब्रान्डिङ र PDF आउटपुटहरू हटाउनुहोस्, र यसलाई आफ्नै कम्पनी परिचयले प्रतिस्थापन गर्नुहोस्।';

  @override
  String get customizationWhiteLabelDelivery => '३–६ दिन';

  @override
  String get customizationIndustryBuildTitle => 'उद्योग-विशिष्ट निर्माण';

  @override
  String get customizationIndustryBuildDescription =>
      'आफ्नो उद्योगको लागि अनुकूलित संस्करण चाहिन्छ? (निर्माण, परामर्श, खुद्रा, आदि) हामी तपाईंको आवश्यकता अनुसार कार्यप्रवाह अनुकूलित गर्नेछौं।';

  @override
  String get customizationIndustryBuildDelivery => '५–१० दिन';

  @override
  String get accessibilityCreateInvoiceLayoutSectionTitle =>
      'नयाँ बीजक सिर्जना पृष्ठ लेआउट';

  @override
  String get accessibilityClassicLayoutLabel => 'क्लासिक लेआउट';

  @override
  String get accessibilityNewLayoutLabel => 'नयाँ लेआउट';

  @override
  String get accessibilityLayoutDescription =>
      'कुन \"नयाँ बीजक\" स्क्रिन डिजाइन प्रयोग गर्ने छान्नुहोस्।';

  @override
  String get accessibilityShortcutsSubtitle =>
      'माउस नछोई बीजक सिर्जना छिटो बनाउनुहोस्।';

  @override
  String paymentDialogInvoiceRefLabel(String number, String customer) {
    return '#$number — $customer';
  }

  @override
  String get paymentDialogInvoiceTotalLabel => 'बीजक जम्मा';

  @override
  String get paymentDialogAmountPaidLabel => 'तिरेको रकम';

  @override
  String get paymentDialogHistoryTitle => 'भुक्तानी इतिहास';

  @override
  String get paymentDialogNoPaymentsMessage =>
      'अहिलेसम्म कुनै भुक्तानी रेकर्ड गरिएको छैन';

  @override
  String get paymentDialogFullyPaidExclaimMessage => 'बीजक पूर्ण रूपमा तिरियो!';

  @override
  String get paymentDialogFullyPaidBannerLabel => 'बीजक पूर्ण रूपमा तिरियो';

  @override
  String paymentDialogRecordedMessage(String symbol, String amount) {
    return 'भुक्तानी रेकर्ड गरियो। बाँकी: $symbol $amount';
  }

  @override
  String paymentDialogRecordFailedMessage(String error) {
    return 'भुक्तानी रेकर्ड गर्न असफल: $error';
  }

  @override
  String get paymentWriteOffAction => 'अपलेखन गर्नुहोस्';

  @override
  String get paymentWriteOffTitle => 'बाँकी अपलेखन गर्नुहोस्';

  @override
  String paymentWriteOffBody(String amount) {
    return '$amount अशोध्य ऋणको रूपमा बन्द हुनेछ — प्राप्त भएको होइन। बिल र यसका भुक्तानीहरू रहनेछन्, र तपाईं पछि रद्द गर्न सक्नुहुन्छ।';
  }

  @override
  String get paymentWriteOffReasonLabel => 'कारण (ऐच्छिक)';

  @override
  String get paymentWrittenOffLabel => 'अपलेखित';

  @override
  String get paymentPartlyWrittenOffLabel => 'आंशिक अपलेखित';

  @override
  String get paymentCancelWriteOffAction => 'अपलेखन रद्द गर्नुहोस्';

  @override
  String paymentCancelWriteOffBody(String amount) {
    return '$amount फेरि बाँकीमा फर्किन्छ।';
  }

  @override
  String get paymentWriteOffDoneMessage => 'बाँकी अपलेखन गरियो';

  @override
  String get paymentDialogDeleteTitle => 'भुक्तानी मेटाउनुहोस्';

  @override
  String paymentDialogDeleteConfirmBody(String receiptNumber) {
    return 'रसिद $receiptNumber मेटाउने हो?\n\nयो पूर्ववत गर्न सकिँदैन।';
  }

  @override
  String get paymentDialogNewPaymentTitle => 'नयाँ भुक्तानी';

  @override
  String paymentDialogAmountFieldLabel(String symbol) {
    return 'रकम ($symbol)';
  }

  @override
  String paymentDialogMaxHelperText(String symbol, String amount) {
    return 'अधिकतम: $symbol $amount';
  }

  @override
  String get paymentDialogInvalidAmountError => 'मान्य रकम प्रविष्ट गर्नुहोस्';

  @override
  String get paymentDialogExceedsOutstandingError => 'बाँकी रकमभन्दा बढी छ';

  @override
  String get paymentDialogMethodFieldLabel => 'भुक्तानी विधि';

  @override
  String get paymentDialogSelectMethodHint => 'विधि छान्नुहोस्';

  @override
  String get paymentDialogTaxCoveredLabel => 'कर समावेश';

  @override
  String get paymentDialogAutoCalculatedHelper => 'स्वतः गणना गरिएको';

  @override
  String get paymentDialogNotesFieldLabel => 'सन्दर्भ / टिप्पणी (वैकल्पिक)';

  @override
  String get paymentDialogNotesHint => 'जस्तै: चेक नं., लेनदेन आईडी...';

  @override
  String get paymentDialogReceiptColLabel => 'रसिद #';

  @override
  String get paymentDialogMethodColLabel => 'विधि';

  @override
  String get paymentDialogDownloadReceiptTooltip => 'रसिद डाउनलोड गर्नुहोस्';

  @override
  String get paymentDialogDeletePaymentTooltip => 'भुक्तानी मेटाउनुहोस्';

  @override
  String get paymentMethodCash => 'नगद';

  @override
  String get paymentMethodBankTransfer => 'बैंक स्थानान्तरण';

  @override
  String get paymentMethodCheck => 'चेक';

  @override
  String get paymentMethodOnline => 'अनलाइन';

  @override
  String get paymentMethodUpi => 'UPI';

  @override
  String get paymentMethodCard => 'कार्ड';

  @override
  String get paymentMethodOther => 'अन्य';

  @override
  String get accessibilityOptionalFeaturesSectionTitle => 'वैकल्पिक सुविधाहरू';

  @override
  String get accessibilityCashExchangeLabel => 'नगद / UPI विनिमय सेवा';

  @override
  String get accessibilityCashExchangeSubtitle =>
      'नयाँ बीजकपछि नगद विनिमय सेवाहरू मेनु थप्छ, जसले UPI ↔ नगद विनिमय, सेवा शुल्क र नगद कारोबार रेकर्ड गर्छ, नगद र UPI/बैंक मौज्दातसहित।';

  @override
  String get accessibilityReportsAdminOnlyLabel => 'रिपोर्ट: एडमिन मात्र';

  @override
  String get accessibilityReportsAdminOnlySubtitle =>
      'गैर-एडमिन प्रयोगकर्ताहरूबाट रिपोर्ट मेनु लुकाउनुहोस्।';

  @override
  String get accessibilityAttachmentsLabel => 'बीजक संलग्नकहरू';

  @override
  String get accessibilityAttachmentsSubtitle =>
      'बीजकमा फोटो थप्न बीजक फारम र बीजक सूचीमा संलग्नक विकल्प देखाउँछ।';

  @override
  String get accessibilityPurchaseBillsAdminOnlyLabel =>
      'Purchase Bills & Suppliers: Admins Only';

  @override
  String get accessibilityPurchaseBillsAdminOnlySubtitle =>
      'Hides the Purchase Bills and Suppliers menus from non-admin users.';

  @override
  String get cashExchangeCashLabel => 'नगद';

  @override
  String get cashExchangeUpiBankLabel => 'UPI/बैंक';

  @override
  String get cashExchangeTotalLabel => 'कुल मौज्दात';

  @override
  String get cashExchangeIncomeTodayLabel => 'सेवा आम्दानी (आज)';

  @override
  String get cashExchangeIncomeMonthLabel => 'सेवा आम्दानी (यो महिना)';

  @override
  String get reportsServiceIncomeLabel => 'सेवा आम्दानी';

  @override
  String get reportsTxnsLabel => 'कारोबार';

  @override
  String get reportsInvoiceProfitLabel => 'बीजक नाफा';

  @override
  String get reportsTransactionsLabel => 'कारोबार';

  @override
  String get reportsCashExchangeTypeLabel => 'नगद विनिमय';

  @override
  String get reportsCountColumnLabel => 'संख्या';

  @override
  String get cashExchangeExpensesMonthLabel => 'खर्च (यो महिना)';

  @override
  String get cashExchangeSetupTitle => 'सुरुवाती मौज्दात सेट गर्नुहोस्';

  @override
  String get cashExchangeSetupMessage =>
      'यो मितिमा तपाईंसँग भएको नगद र UPI/बैंक रकम प्रविष्ट गर्नुहोस्। यो मितिदेखिका बीजक भुक्तानीहरू मौज्दातमा थपिन्छन्।';

  @override
  String get cashExchangeSetupAdminOnlyMessage =>
      'सुरुवाती मौज्दात सेट गर्न एडमिनलाई भन्नुहोस्।';

  @override
  String get cashExchangeUpiToCash => 'UPI → नगद';

  @override
  String get cashExchangeCashToUpi => 'नगद → UPI';

  @override
  String get cashExchangeExpense => 'खर्च';

  @override
  String get cashExchangeWithdrawal => 'निकासी';

  @override
  String get cashExchangeBankDeposit => 'बैंक जम्मा';

  @override
  String get cashExchangeOpeningBalance => 'सुरुवाती मौज्दात';

  @override
  String get cashExchangeAdjustment => 'समायोजन';

  @override
  String get cashExchangeInvoicePayment => 'बीजक भुक्तानी';

  @override
  String get cashExchangeAmountLabel => 'रकम';

  @override
  String get cashExchangeFeeLabel => 'सेवा शुल्क';

  @override
  String get cashExchangeFeePaidByLabel => 'सेवा शुल्क भुक्तानी माध्यम';

  @override
  String get cashExchangeFromAccountLabel => 'भुक्तानी खाता';

  @override
  String get cashExchangeCustomerNameLabel => 'ग्राहकको नाम (वैकल्पिक)';

  @override
  String get cashExchangeCustomerSearchHint =>
      'ग्राहक खोज्नुहोस् वा नयाँ नाम लेख्नुहोस्';

  @override
  String get cashExchangeCustomerPhoneLabel => 'फोन (वैकल्पिक)';

  @override
  String get cashExchangeNotesLabel => 'टिप्पणी (वैकल्पिक)';

  @override
  String get cashExchangeDateTimeLabel => 'मिति र समय';

  @override
  String get cashExchangeDateLabel => 'मिति';

  @override
  String get cashExchangeCashDeltaLabel => 'नगद परिवर्तन (+ / −)';

  @override
  String get cashExchangeUpiDeltaLabel => 'UPI/बैंक परिवर्तन (+ / −)';

  @override
  String get cashExchangeDeleteTitle => 'प्रविष्टि मेटाउनुहोस्';

  @override
  String get cashExchangeDeleteMessage =>
      'यो प्रविष्टि मेटाउने? मौज्दात पुनः गणना हुनेछ।';

  @override
  String get cashExchangeEditTitle => 'प्रविष्टि सम्पादन गर्नुहोस्';

  @override
  String get cashExchangeEdited => 'सम्पादित';

  @override
  String get cashExchangeHistoryTitle => 'परिवर्तन इतिहास';

  @override
  String get cashExchangeHistoryCurrent => 'हालको';

  @override
  String cashExchangeHistoryEdited(String user, String date) {
    return '$user द्वारा सम्पादित · $date';
  }

  @override
  String cashExchangeHistoryDeleted(String user, String date) {
    return '$user द्वारा मेटाइएको · $date';
  }

  @override
  String get cashExchangeChangeLog => 'परिवर्तन लग';

  @override
  String get cashExchangeDeleted => 'मेटाइएको';

  @override
  String get cashExchangeNoChanges => 'कुनै परिवर्तन दर्ता छैन।';

  @override
  String get cashExchangeChangeFailed =>
      'यो प्रविष्टि अब परिवर्तन गर्न सकिँदैन। यो मेटाइएको हुन सक्छ, वा २४ घण्टाको सम्पादन अवधि सकिएको छ।';

  @override
  String get cashExchangeEmpty => 'यो अवधिमा कुनै प्रविष्टि छैन।';

  @override
  String get cashExchangePeriodToday => 'आज';

  @override
  String get cashExchangePeriodMonth => 'यो महिना';

  @override
  String get cashExchangePeriodAll => 'सबै समय';

  @override
  String get cashExchangePeriodCustom => 'अनुकूल मिति';

  @override
  String get cashExchangeShowingLabel => 'देखाउँदै';

  @override
  String get cashExchangeChangeDates => 'मितिहरू बदल्नुहोस्';

  @override
  String get cashExchangeClosingBalance => 'अन्तिम मौज्दात';

  @override
  String get cashExchangeShowBalances => 'मौज्दात देखाउनुहोस्';

  @override
  String get cashExchangeHideBalances => 'मौज्दात लुकाउनुहोस्';

  @override
  String get cashExchangeAllTypes => 'सबै प्रकार';

  @override
  String cashExchangeSummaryUpiToCash(
      String amount, String fee, String method) {
    return 'ग्राहकले UPI/बैंकबाट $amount पठाउँछ • तपाईं $amount नगद दिनुहुन्छ • शुल्क $fee $method बाट';
  }

  @override
  String cashExchangeSummaryCashToUpi(
      String amount, String fee, String method) {
    return 'ग्राहकले $amount नगद दिन्छ • तपाईं UPI/बैंकबाट $amount पठाउनुहुन्छ • शुल्क $fee $method बाट';
  }

  @override
  String cashExchangeLowBalanceWarning(String balance, String account) {
    return '$account मा $balance मात्र उपलब्ध छ।';
  }

  @override
  String get customerInfoButtonTooltip => 'सम्पर्क विवरण हेर्नुहोस्';

  @override
  String get customerInfoButtonNoContactMessage =>
      'कुनै सम्पर्क विवरण उपलब्ध छैन।';

  @override
  String get updateDialogTitle => 'अपडेट उपलब्ध';

  @override
  String get updateDialogBodyMessage =>
      'invoiso को नयाँ संस्करण उपलब्ध छ। नयाँ रिलीज प्राप्त गर्न डाउनलोड पृष्ठमा जानुहोस्।';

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
  String get dateFormatDdmmyyyyLabel => 'DD/MM/YYYY  (जस्तै 15/04/2026)';

  @override
  String get dateFormatMmddyyyyLabel => 'MM/DD/YYYY  (जस्तै 04/15/2026)';

  @override
  String get dateFormatDdMmmyyyyLabel => 'DD MMM YYYY  (जस्तै 15 Apr 2026)';

  @override
  String get dateFormatYyyymmddLabel => 'YYYY-MM-DD  (जस्तै 2026-04-15)';

  @override
  String get sizeXSmallLabel => 'अति सानो';

  @override
  String get sizeSmallLabel => 'सानो';

  @override
  String get sizeMediumLabel => 'मध्यम';

  @override
  String get sizeLargeLabel => 'ठूलो';

  @override
  String get sizeXLargeLabel => 'धेरै ठूलो';

  @override
  String get shortcutNewInvoiceDescription =>
      'नयाँ बीजक (ड्यासबोर्डबाट) / फारम रिसेट गर्नुहोस् (बीजक सिर्जना गर्नुमा)';

  @override
  String get shortcutSaveInvoiceDescription =>
      'बीजक सुरक्षित/सिर्जना गर्नुहोस्';

  @override
  String get shortcutAddProductDescription => 'बीजकमा उत्पादन थप्नुहोस्';

  @override
  String get shortcutAddCustomItemDescription => 'कस्टम वस्तु थप्नुहोस्';

  @override
  String get shortcutPreviewPdfDescription => 'बीजक PDF पूर्वावलोकन गर्नुहोस्';

  @override
  String get shortcutPrintPdfDescription =>
      'बीजक PDF जेनेरेट/प्रिन्ट गर्नुहोस्';

  @override
  String supplierMgmtLoadErrorMessage(String error) {
    return 'आपूर्तिकर्ता लोड गर्न असफल: $error';
  }

  @override
  String get supplierMgmtAddedMessage => 'आपूर्तिकर्ता सफलतापूर्वक थपियो!';

  @override
  String get supplierMgmtUpdatedMessage =>
      'आपूर्तिकर्ता सफलतापूर्वक अपडेट गरियो!';

  @override
  String supplierMgmtSaveErrorMessage(String error) {
    return 'आपूर्तिकर्ता सुरक्षित गर्दा त्रुटि: $error';
  }

  @override
  String supplierMgmtOutstandingLabel(String amount) {
    return 'बाँकी: $amount';
  }

  @override
  String supplierMgmtMoveToTrashBody(String name) {
    return '\"$name\" लाई ट्र्यासमा सार्ने हो? अवस्थित खरिद बिलहरूले आपूर्तिकर्ताको सुरक्षित गरिएको नाम देखाइरहनेछन्।';
  }

  @override
  String get supplierMgmtMovedToTrashMessage =>
      'आपूर्तिकर्ता ट्र्यासमा सारियो।';

  @override
  String get supplierMgmtRestoredMessage => 'आपूर्तिकर्ता पुनर्स्थापना गरियो।';

  @override
  String get supplierMgmtAddSupplierButton => 'आपूर्तिकर्ता थप्नुहोस्';

  @override
  String get supplierMgmtTitle => 'आपूर्तिकर्ता';

  @override
  String get supplierMgmtSubtitle =>
      'तपाईंले स्टक खरिद गर्ने आपूर्तिकर्ताहरू व्यवस्थापन गर्नुहोस्';

  @override
  String get supplierMgmtSearchHint =>
      'नाम, फोन, वा GSTIN द्वारा आपूर्तिकर्ता खोज्नुहोस्...';

  @override
  String get supplierMgmtColSupplier => 'आपूर्तिकर्ता';

  @override
  String get supplierMgmtColGstin => 'GSTIN';

  @override
  String supplierMgmtTotalCountLabel(int count) {
    return 'जम्मा: $count';
  }

  @override
  String get supplierMgmtNoSuppliersYetMessage =>
      'अहिलेसम्म कुनै आपूर्तिकर्ता छैन';

  @override
  String get supplierMgmtNoSuppliersMatchMessage =>
      'तपाईंको खोजसँग कुनै आपूर्तिकर्ता मेल खाँदैन';

  @override
  String get supplierMgmtAddNewTitle => 'नयाँ आपूर्तिकर्ता थप्नुहोस्';

  @override
  String get supplierMgmtEditTitle => 'आपूर्तिकर्ता सम्पादन गर्नुहोस्';

  @override
  String get supplierMgmtSaveChangesButton => 'परिवर्तनहरू सुरक्षित गर्नुहोस्';

  @override
  String get supplierMgmtTaxVatNumberLabel => 'कर/भ्याट नम्बर (GSTIN)';

  @override
  String purchaseBillMgmtLoadErrorMessage(String error) {
    return 'खरिद बिलहरू लोड गर्न असफल: $error';
  }

  @override
  String get purchaseBillMgmtAlreadyFullyPaidMessage =>
      'यो बिल पहिले नै पूर्ण रूपमा तिरिसकिएको छ।';

  @override
  String purchaseBillMgmtMoveToTrashBody(String billNumber) {
    return '\"$billNumber\" बिललाई ट्र्यासमा सार्ने हो? स्टक फिर्ता हुनेछ।';
  }

  @override
  String get purchaseBillMgmtMovedToTrashMessage =>
      'खरिद बिल ट्र्यासमा सारियो।';

  @override
  String get purchaseBillMgmtRestoredMessage => 'खरिद बिल पुनर्स्थापना गरियो।';

  @override
  String get purchaseBillMgmtSortByTitle => 'क्रमबद्ध गर्नुहोस्';

  @override
  String get purchaseBillMgmtSortDateNewest => 'मिति (नयाँ पहिले)';

  @override
  String get purchaseBillMgmtSortDateOldest => 'मिति (पुरानो पहिले)';

  @override
  String get purchaseBillMgmtSortSupplierAZ => 'आपूर्तिकर्ता (A-Z)';

  @override
  String get purchaseBillMgmtSortSupplierZA => 'आपूर्तिकर्ता (Z-A)';

  @override
  String get purchaseBillMgmtSortAmountHighest => 'रकम (उच्चतम पहिले)';

  @override
  String get purchaseBillMgmtSortAmountLowest => 'रकम (न्यूनतम पहिले)';

  @override
  String get purchaseBillMgmtFilterTitle => 'खरिद बिल फिल्टर गर्नुहोस्';

  @override
  String get purchaseBillMgmtPaymentStatusLabel => 'भुक्तानी स्थिति';

  @override
  String get purchaseBillMgmtSearchHint =>
      'बिल नम्बर वा आपूर्तिकर्ताद्वारा खोज्नुहोस्...';

  @override
  String get purchaseBillMgmtNewBillButton => 'नयाँ खरिद बिल';

  @override
  String get purchaseBillMgmtColBill => 'बिल';

  @override
  String get purchaseBillMgmtColBalance => 'बाँकी';

  @override
  String purchaseBillMgmtTotalCountLabel(int count) {
    return 'जम्मा: $count';
  }

  @override
  String get purchaseBillMgmtNoBillsFoundTitle => 'कुनै खरिद बिल फेला परेन';

  @override
  String get purchaseBillMgmtCreateFirstMessage =>
      'सुरु गर्न आफ्नो पहिलो खरिद बिल सिर्जना गर्नुहोस्';

  @override
  String get purchaseBillMgmtTryAdjustingMessage =>
      'आफ्नो खोज वा फिल्टर मिलाएर हेर्नुहोस्';

  @override
  String get purchaseBillMgmtTitle => 'खरिद बिल';

  @override
  String get purchaseBillMgmtUnknownSupplierLabel => 'अज्ञात आपूर्तिकर्ता';

  @override
  String get purchaseBillMgmtNotesSectionLabel => 'नोटहरू';

  @override
  String get purchaseBillMgmtItemsSectionLabel => 'वस्तुहरू';

  @override
  String get purchaseBillMgmtGrandTotalLabel => 'जम्मा योग';

  @override
  String get purchaseBillMgmtBillDetailsTitle => 'बिल विवरण';

  @override
  String get purchaseBillMgmtExistingSupplierLabel => 'अवस्थित आपूर्तिकर्ता';

  @override
  String get purchaseBillMgmtWalkInSupplierLabel => 'वाक-इन आपूर्तिकर्ता';

  @override
  String get purchaseBillMgmtSupplierRequiredLabel => 'आपूर्तिकर्ता *';

  @override
  String get purchaseBillMgmtBillNumberOptionalLabel => 'बिल नम्बर (वैकल्पिक)';

  @override
  String get purchaseBillMgmtAutoGenerateHint => 'स्वतः उत्पन्न गर्नुहोस्';

  @override
  String get purchaseBillMgmtBillDateRequiredLabel => 'बिल मिति *';

  @override
  String get purchaseBillMgmtPickDateTooltip => 'मिति छान्नुहोस्';

  @override
  String get purchaseBillMgmtAddAnyNotesHint => 'कुनै नोट थप्नुहोस्';

  @override
  String get purchaseBillMgmtAttachmentOptionalLabel => 'संलग्नक (वैकल्पिक)';

  @override
  String get purchaseBillMgmtAttachFileHint => 'फाइल संलग्न गर्नुहोस्';

  @override
  String get purchaseBillMgmtBrowseTooltip => 'ब्राउज गर्नुहोस्';

  @override
  String get purchaseBillMgmtSelectSupplierMessage =>
      'कृपया आपूर्तिकर्ता छान्नुहोस् वा वाक-इनमा स्विच गर्नुहोस्।';

  @override
  String get purchaseBillMgmtEnterSupplierNameMessage =>
      'कृपया आपूर्तिकर्ताको नाम प्रविष्ट गर्नुहोस्।';

  @override
  String get purchaseBillMgmtAddAtLeastOneItemMessage =>
      'कम्तीमा एउटा वस्तु थप्नुहोस्।';

  @override
  String get purchaseBillMgmtUpdatedMessage => 'खरिद बिल अपडेट गरियो!';

  @override
  String get purchaseBillMgmtCreatedMessage => 'खरिद बिल सिर्जना गरियो!';

  @override
  String get purchaseBillMgmtDraftSavedMessage =>
      'मस्यौदा सुरक्षित गरियो — स्टक अद्यावधिक भएन';

  @override
  String purchaseBillMgmtSaveErrorMessage(String error) {
    return 'खरिद बिल सुरक्षित गर्दा त्रुटि: $error';
  }

  @override
  String get purchaseBillMgmtEnterNameMessage => 'नाम प्रविष्ट गर्नुहोस्';

  @override
  String get purchaseBillMgmtAddCustomItemTitle => 'कस्टम वस्तु थप्नुहोस्';

  @override
  String get purchaseBillMgmtDescriptionOptionalLabel => 'विवरण (वैकल्पिक)';

  @override
  String get purchaseBillMgmtQuantityLabel => 'परिमाण';

  @override
  String get purchaseBillMgmtCostPerUnitLabel => 'प्रति एकाइ लागत';

  @override
  String get purchaseBillMgmtCostIncludesTaxLabel =>
      'प्रति एकाइ लागतमा कर समावेश छ';

  @override
  String get purchaseBillMgmtDiscountPercentLabel => 'छुट %';

  @override
  String get purchaseBillMgmtSaleRateLabel => 'बिक्री दर (PTR)';

  @override
  String get purchaseBillMgmtBatchAutoTooltip => 'ब्याच नम्बर बनाउनुहोस्';

  @override
  String get purchaseBillMgmtBatchRequiredMessage =>
      'ब्याच नम्बर प्रविष्ट गर्नुहोस्';

  @override
  String get invoiceBatchPickerTitle => 'ब्याच छान्नुहोस्';

  @override
  String invoiceBatchExpiredConfirm(String batch, String expiry) {
    return 'ब्याच $batch को म्याद सकियो ($expiry)। तैपनि बेच्ने?';
  }

  @override
  String invoiceBatchShortMessage(String batch, num stock, num qty) {
    return 'ब्याच $batch मा $qty का लागि $stock मात्र बाँकी छ। बाँकी अर्को ब्याचहरूमा बाँड्ने (पहिले चाँडो म्याद सकिने), वा तैपनि थप्ने?';
  }

  @override
  String get invoiceBatchSplitButton => 'ब्याचहरूमा बाँड्नुहोस्';

  @override
  String get invoiceBatchChangeButton => 'ब्याच बदल्नुहोस्';

  @override
  String get productBatchesTitle => 'ब्याचहरू';

  @override
  String get productBatchesAddButton => 'ब्याच थप्नुहोस्';

  @override
  String get productBatchesEditTitle => 'ब्याच सम्पादन';

  @override
  String get productBatchesAdjustTitle => 'स्टक मिलाउनुहोस्';

  @override
  String get productBatchesNewStockLabel => 'नयाँ स्टक';

  @override
  String get productBatchesReasonLabel => 'कारण (ऐच्छिक)';

  @override
  String get productBatchesOpeningStockLabel => 'सुरुको स्टक';

  @override
  String get productBatchesNumberTakenMessage =>
      'यो उत्पादनमा यो नम्बरको ब्याच पहिले नै छ';

  @override
  String get productBatchesTrackLabel => 'यो उत्पादनको ब्याच राख्नुहोस्';

  @override
  String get productBatchesEmptyMessage => 'अझै कुनै ब्याच छैन';

  @override
  String get productBatchesNegativeTooltip =>
      'शून्यभन्दा कम: यो ब्याचमा आएभन्दा बढी गयो — जाँच्नुहोस् वा स्टक मिलाउनुहोस्';

  @override
  String get productBatchesManagedHelper =>
      'ब्याचहरूको जम्मा — ब्याचमा बदल्नुहोस्';

  @override
  String get productBatchesMrpHelper =>
      'स्टक भएको सबैभन्दा पहिले म्याद सकिने ब्याचबाट — यहाँ बदल्न मिल्दैन। 0 वा खाली देखियो? ब्याचमा त्यो ब्याचको MRP राख्नुहोस्।';

  @override
  String productBatchesFilterWithStock(int count) {
    return 'स्टक भएका ($count)';
  }

  @override
  String productBatchesFilterExpired(int count) {
    return 'म्याद सकिएका ($count)';
  }

  @override
  String productBatchesFilterAll(int count) {
    return 'सबै ($count)';
  }

  @override
  String get productBatchesSearchHint => 'ब्याच नम्बर खोज्नुहोस्';

  @override
  String get productBatchesNoMatchMessage => 'कुनै ब्याच मेल खाएन।';

  @override
  String get productBatchesTrackOffTitle =>
      'यो उत्पादनको ब्याच राख्न बन्द गर्ने?';

  @override
  String get productBatchesTrackOffBody =>
      'यसको स्टक एउटै संख्या हुन्छ जुन उत्पादनमा सम्पादन गर्न सकिन्छ। ब्याचहरू रहन्छन्; फेरि खोल्दा फरक OPENING मा जान्छ।';

  @override
  String get productBatchesTrackOffButton => 'ब्याच राख्न बन्द गर्नुहोस्';

  @override
  String get productBatchesNotTrackedMessage =>
      'यो उत्पादनको ब्याच राखिँदैन — यसको स्टक एउटै संख्या हो।';

  @override
  String get productBatchesTrackOnButton => 'ब्याच राख्नुहोस्';

  @override
  String get invoiceBatchNewButton => 'नयाँ ब्याच';

  @override
  String get productMgmtExportBatchesButton => 'ब्याच निर्यात';

  @override
  String get productMgmtCsvBatchStockNote =>
      'भइरहेका ब्याच भएका उत्पादनको स्टक बेवास्ता गरिन्छ (ब्याच अनुसार राखिन्छ); नयाँ उत्पादनको स्टक यसको पहिलो ब्याच बन्छ।';

  @override
  String get reportsInventoryValuationTab => 'मूल्याङ्कन';

  @override
  String get reportsNearExpiryTab => 'म्याद नजिक';

  @override
  String get reportsBatchStockTab => 'ब्याच स्टक';

  @override
  String reportsExpiringWithinDaysLabel(int days) {
    return '$days दिनमा म्याद सकिने';
  }

  @override
  String get reportsExpiredBatchesLabel => 'म्याद सकिएको';

  @override
  String reportsNearExpiryTitle(int days) {
    return '$days दिनभित्र म्याद सकिने वा सकिएका ब्याच';
  }

  @override
  String reportsDaysOption(int days) {
    return '$days दिन';
  }

  @override
  String get reportsNoNearExpiryMessage =>
      'यो अवधिमा कुनै ब्याचको म्याद सकिएको वा नजिक छैन।';

  @override
  String get reportsBatchStockTitle => 'ब्याच अनुसार स्टक';

  @override
  String get reportsNoBatchStockMessage => 'कुनै ब्याचमा स्टक छैन।';

  @override
  String get dashboardBatchExpiryTitle => 'ब्याच म्याद';

  @override
  String dashboardBatchesExpiringLabel(int count) {
    return '$count ३० दिनमा म्याद सकिने';
  }

  @override
  String dashboardBatchesExpiredLabel(int count) {
    return '$count म्याद सकिएको';
  }

  @override
  String get purchaseBillMgmtEnterItemNameMessage =>
      'वस्तुको नाम प्रविष्ट गर्नुहोस्';

  @override
  String get purchaseBillMgmtInvalidValueMessage => 'अमान्य';

  @override
  String get purchaseBillMgmtEditItemTitle => 'वस्तु सम्पादन गर्नुहोस्';

  @override
  String get purchaseBillMgmtEditItemTooltip => 'वस्तु सम्पादन गर्नुहोस्';

  @override
  String get purchaseBillMgmtRemoveItemTooltip => 'वस्तु हटाउनुहोस्';

  @override
  String get purchaseBillMgmtNoItemsAddedMessage =>
      'अहिलेसम्म कुनै वस्तु थपिएको छैन';

  @override
  String purchaseBillMgmtLastCostLabel(String amount) {
    return 'अन्तिम लागत: $amount';
  }

  @override
  String get purchaseBillMgmtSearchProductsHint =>
      'थप्न उत्पादनहरू खोज्नुहोस्...';

  @override
  String get purchaseBillMgmtCustomBadgeLabel => 'कस्टम';

  @override
  String get purchaseBillMgmtQtyDetailLabel => 'परिमाण';

  @override
  String get purchaseBillMgmtUnitCostDetailLabel => 'एकाइ लागत';

  @override
  String purchaseBillMgmtTaxInclusiveLabel(String rate) {
    return '$rate% समावेश';
  }

  @override
  String get purchaseBillMgmtNetCostDetailLabel => 'खुद लागत';

  @override
  String get purchaseBillMgmtEditPurchaseBillTitle =>
      'खरिद बिल सम्पादन गर्नुहोस्';

  @override
  String get purchaseBillMgmtUpdateSubtitle => 'यो खरिद बिल अपडेट गर्नुहोस्';

  @override
  String get purchaseBillMgmtCreateSubtitle =>
      'आफ्नो आपूर्तिकर्ताको लागि नयाँ खरिद बिल सिर्जना गर्नुहोस्';

  @override
  String get purchaseBillMgmtSaveDraftButton => 'ड्राफ्ट सुरक्षित गर्नुहोस्';

  @override
  String get purchaseBillMgmtSavePurchaseBillButton =>
      'खरिद बिल सुरक्षित गर्नुहोस्';

  @override
  String get purchaseBillMgmtSelectSupplierFromListMessage =>
      'सूचीबाट आपूर्तिकर्ता छान्नुहोस्';

  @override
  String get purchaseBillMgmtSearchSupplierHint => 'आपूर्तिकर्ता खोज्नुहोस्';

  @override
  String get purchaseBillMgmtColItem => 'वस्तु';

  @override
  String get purchaseBillMgmtColCost => 'लागत';

  @override
  String get purchaseBillMgmtColTaxPercent => 'कर %';

  @override
  String get purchaseBillMgmtPaymentRecordedMessage => 'भुक्तानी दर्ता गरियो।';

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
  String get deliveryNotesSettingTitle => 'डेलिभरी नोट / चलान';

  @override
  String get deliveryNotesSettingSubtitle =>
      'ग्राहकलाई पठाइएका सामान बीजकबाट वा बिल गर्नुअघि दर्ता गर्न डेलिभरी नोट मेनु थप्छ, र तिनलाई बीजकमा बदल्छ।';

  @override
  String get accessibilityBatchStockLabel => 'ब्याच-अनुसार स्टक';

  @override
  String get accessibilityBatchStockSubtitle =>
      'हरेक ब्याचको स्टक आफ्नै म्याद र MRP सहित राख्नुहोस्। खरिदमा ब्याच प्रविष्ट गर्नुहोस् र बिल गर्दा ब्याच छान्नुहोस् (पहिले म्याद सकिने पहिले)।';

  @override
  String get batchStockEnableDialogTitle => 'ब्याच-अनुसार स्टक सुरु गर्ने?';

  @override
  String get batchStockEnableDialogMessage =>
      'हरेक उत्पादनको हालको स्टक त्यसको पहिलो ब्याच बन्छ (त्यसको ब्याच नम्बर, वा OPENING)। सेवा र असीमित स्टक भएका उत्पादनमा असर पर्दैन। पछि बन्द गर्न सकिन्छ; ब्याचहरू रहन्छन्।';

  @override
  String get batchStockEnableButton => 'सुरु गर्नुहोस्';

  @override
  String batchStockEnabledMessage(int count) {
    return '$count उत्पादनका लागि ब्याच-अनुसार स्टक सुरु भयो';
  }

  @override
  String get deliveryNotePrefixLabel => 'डेलिभरी नोट उपसर्ग';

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
  String get invoiceMgmtCancelVoidAction => 'रद्द / शून्य गर्नुहोस्';

  @override
  String get invoiceMgmtDeclineReturnStockLabel =>
      'सबै वस्तुहरू स्टकमा फिर्ता गर्नुहोस्';

  @override
  String get invoiceMgmtDeclineReturnStockHint =>
      'सामान फिर्ता नआएमा (बिग्रिएको, प्रयोग भएको वा राखिएको) यसलाई अनचेक गर्नुहोस्।';

  @override
  String get invoiceMgmtDeclinedNoStockMessage =>
      'बिक्री रद्द भयो। स्टकमा कुनै परिवर्तन छैन।';

  @override
  String get invoiceMgmtTrashNoStockHint =>
      'ट्र्यासले स्टक फिर्ता गर्दैन। बिक्री रद्द गर्न रद्द / शून्य गर्नुहोस् प्रयोग गर्नुहोस्।';

  @override
  String get amountSeparatorLabel => 'संख्या ढाँचा';

  @override
  String get amountSeparatorNoneLabel => 'विभाजक बिना  (1234567.89)';

  @override
  String get amountSeparatorInternationalLabel =>
      'अन्तर्राष्ट्रिय  (1,234,567.89)';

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
      'पूर्वावलोकन बन्दैछ, कृपया पर्खनुहोस्...';

  @override
  String pdfLayoutPrintError(String error) {
    return 'प्रिन्ट त्रुटि: $error';
  }

  @override
  String get pdfLayoutRemoveTitle => 'अनुकूलित लेआउट हटाउनुहोस्';

  @override
  String pdfLayoutRemoveConfirm(String name) {
    return 'के तपाईं \'$name\' हटाउन निश्चित हुनुहुन्छ? डिफल्ट टेम्प्लेटहरू हटाउन सकिँदैन।';
  }

  @override
  String pdfLayoutRemovedSnackbar(String name) {
    return 'लेआउट \'$name\' हटाइयो';
  }

  @override
  String get pdfLayoutAddTitle => 'टेम्प्लेट थप्नुहोस्';

  @override
  String get pdfLayoutAddSubtitle =>
      'लेआउट आयात गर्नुहोस् वा बनाउनुहोस्, Invoiso Template इन्स्टल गर्नुहोस्, वा लाइसेन्स कुञ्जी हाल्नुहोस्।';

  @override
  String get pdfLayoutCreateEditJsonTitle =>
      'JSON बनाउनुहोस् / सम्पादन गर्नुहोस्';

  @override
  String get pdfLayoutCreateEditJsonSubtitle =>
      'लेआउट कन्फिगरेसन टाँस्नुहोस् वा सम्पादन गर्नुहोस्, तुरुन्त जाँचसहित';

  @override
  String get pdfLayoutImportFileTitle => 'JSON फाइलबाट आयात गर्नुहोस्';

  @override
  String get pdfLayoutImportFileSubtitle =>
      'आफ्नो उपकरणबाट .json फाइल छान्नुहोस्';

  @override
  String get pdfLayoutSaveCurrentTitle =>
      'हालका सेटिङहरू लेआउटको रूपमा सुरक्षित गर्नुहोस्';

  @override
  String get pdfLayoutSaveCurrentSubtitle =>
      'हालका विकल्पहरूबाट पुनः प्रयोग गर्न मिल्ने टेम्प्लेट बनाउनुहोस्';

  @override
  String get pdfLayoutDefaultName => 'मेरो अनुकूलित लेआउट';

  @override
  String get pdfLayoutDefaultDescription =>
      'व्यक्तिगत शैलीसहितको अनुकूलित टेम्प्लेट';

  @override
  String get pdfLayoutTooLarge => 'लेआउट धेरै ठूलो छ (अधिकतम 512 KB)।';

  @override
  String get pdfLayoutCreateFromJsonTitle => 'JSON बाट लेआउट बनाउनुहोस्';

  @override
  String get pdfLayoutEditJsonTitle => 'लेआउट JSON सम्पादन गर्नुहोस्';

  @override
  String get pdfLayoutEditJsonHelp =>
      'JSON कन्फिगरेसन सम्पादन गर्नुहोस्। अमान्य JSON अस्वीकार हुन्छ र सुरक्षित लेआउटलाई कहिल्यै बदल्दैन।';

  @override
  String get pdfLayoutPreviewButton => 'पूर्वावलोकन';

  @override
  String get pdfLayoutSaveApplyButton => 'सुरक्षित गरी लागू गर्नुहोस्';

  @override
  String get pdfLayoutAppliedToPreview =>
      'लेआउट पूर्वावलोकनमा लागू भयो। सक्रिय गर्न सेटिङ सुरक्षित गर्नुहोस्।';

  @override
  String pdfLayoutCouldNotSave(String error) {
    return 'लेआउट सुरक्षित गर्न सकिएन: $error';
  }

  @override
  String get pdfLayoutJsonError => 'JSON फाइलमा त्रुटि';

  @override
  String pdfLayoutImportedSnackbar(String name) {
    return 'अनुकूलित लेआउट \'$name\' सफलतापूर्वक आयात भयो!';
  }

  @override
  String get pdfLayoutSaveAsTitle =>
      'अनुकूलित लेआउटको रूपमा सुरक्षित गर्नुहोस्';

  @override
  String get pdfLayoutNameLabel => 'लेआउटको नाम';

  @override
  String get pdfLayoutDescriptionLabel => 'विवरण';

  @override
  String get pdfLayoutSaveButton => 'लेआउट सुरक्षित गर्नुहोस्';

  @override
  String get pdfLayoutFallbackName => 'अनुकूलित लेआउट';

  @override
  String pdfLayoutSavedSnackbar(String name) {
    return 'अनुकूलित लेआउट \'$name\' सुरक्षित गरियो!';
  }

  @override
  String get pdfLayoutAddButton => 'टेम्प्लेट थप्नुहोस्';

  @override
  String get pdfLayoutInsertedSection => 'तपाईंले थपेका लेआउटहरू';

  @override
  String get pdfLayoutDefaultSection => 'डिफल्ट टेम्प्लेटहरू';

  @override
  String get pdfLayoutInsertButton => 'लेआउट घुसाउनुहोस्';

  @override
  String get pdfLayoutPreviewModePdf => 'PDF';

  @override
  String get pdfLayoutPreviewModeMock => 'नमूना';

  @override
  String get pdfLayoutGeneratingPreview => 'सही प्रिन्ट पूर्वावलोकन बन्दैछ...';

  @override
  String get pdfLayoutEditTooltip => 'लेआउट JSON सम्पादन गर्नुहोस्';

  @override
  String get pdfLayoutRemoveTooltip => 'थपिएको लेआउट हटाउनुहोस्';

  @override
  String get pdfLayoutInsertedBadge => 'थपिएको';

  @override
  String get pdfLayoutPaperSizeLocked =>
      'कागजको आकार छानिएको अनुकूलित टेम्प्लेटबाट आउँछ।';

  @override
  String get pdfSettingsRepeatTableHeaderLabel =>
      'हरेक पृष्ठमा तालिकाको हेडर दोहोर्‍याउनुहोस्';

  @override
  String get licencesTitle => 'लाइसेन्सहरू';

  @override
  String get licencesThisComputer => 'यो कम्प्युटर';

  @override
  String get licencesActivationCodeLabel => 'सक्रियता कोड';

  @override
  String get licencesActivationCodeHelp =>
      'टेम्प्लेट किन्दा यो कोड पठाउनुहोस्। एउटा लाइसेन्स यो कम्प्युटरका सबै कम्पनीहरूका लागि चल्छ।';

  @override
  String get licencesCopy => 'कपी गर्नुहोस्';

  @override
  String get licencesEnterKey => 'लाइसेन्स कुञ्जी हाल्नुहोस्';

  @override
  String get licencesGetMore => 'थप टेम्प्लेटहरू पाउनुहोस्…';

  @override
  String get licencesEmpty =>
      'यो कम्प्युटरमा अहिलेसम्म कुनै टेम्प्लेट लाइसेन्स छैन।';

  @override
  String get licencesOverdueBanner =>
      '३० दिनदेखि तपाईंको टेम्प्लेट लाइसेन्स प्रमाणित हुन सकेन। इन्टरनेट जोडेर अहिले जाँच्नुहोस्, वा अफलाइन नवीकरण गर्नुहोस्।';

  @override
  String get licencesPendingBanner =>
      'लाइसेन्स प्रमाणीकरण बाँकी: जाँच सफल नभएसम्म सशुल्क टेम्प्लेटहरू वाटरमार्कसहित प्रिन्ट हुन्छन्।';

  @override
  String get licencesTemplatesAll => 'सबै Invoiso Templates (Template Pass)';

  @override
  String licencesLastCheck(String date) {
    return 'अन्तिम जाँच: $date';
  }

  @override
  String licencesValidUntil(String date) {
    return '$date सम्म मान्य';
  }

  @override
  String get licencesCheckNow => 'अहिले जाँच्नुहोस्';

  @override
  String get licencesRenewOffline => 'अफलाइन नवीकरण';

  @override
  String get licencesDeactivate => 'निष्क्रिय गर्नुहोस्';

  @override
  String get licencesRemove => 'हटाउनुहोस्';

  @override
  String get licencesDeactivateConfirm =>
      'यो कम्प्युटरबाट यो लाइसेन्स हटाउने? त्यसपछि कुञ्जी अर्को कम्प्युटरमा सक्रिय गर्न सकिन्छ।';

  @override
  String get licencesDeactivated => 'लाइसेन्स यो कम्प्युटरबाट हटाइयो';

  @override
  String get licencesStatusActive => 'सक्रिय';

  @override
  String get licencesStatusOverdue => 'जाँच बाँकी';

  @override
  String get licencesStatusPending => 'प्रमाणीकरण बाँकी';

  @override
  String get licencesStatusRevoked => 'रद्द';

  @override
  String get licencesStatusRefunded => 'रकम फिर्ता';

  @override
  String get licencesStatusExpired => 'म्याद सकियो';

  @override
  String get licencesStatusMoved => 'अर्को कम्प्युटरमा सारियो';

  @override
  String get licencesKeyDialogTitle => 'लाइसेन्स कुञ्जी हाल्नुहोस्';

  @override
  String get licencesKeyLabel => 'लाइसेन्स कुञ्जी';

  @override
  String get licencesEmailLabel => 'किन्दा प्रयोग गरेको इमेल';

  @override
  String get licencesEmailHelp => 'लाइसेन्स पठाइएको इमेल';

  @override
  String get licencesKeyHelp =>
      'किनेपछि पाएको कुञ्जी टाँस्नुहोस् र किन्दा प्रयोग गरेको इमेल हाल्नुहोस्। यसले यो कम्प्युटर सक्रिय गर्छ।';

  @override
  String get licencesActivate => 'सक्रिय गर्नुहोस्';

  @override
  String get licencesActivated => 'लाइसेन्स सक्रिय भयो';

  @override
  String get licencesChecked => 'लाइसेन्स जाँच सकियो';

  @override
  String get licencesRenewTitle => 'अफलाइन नवीकरण';

  @override
  String get licencesRenewStep1 => '१. यो अनुरोध कोड हामीलाई इमेल गर्नुहोस्:';

  @override
  String get licencesRenewStep2 => '२. पाएको नवीकरण कोड टाँस्नुहोस्:';

  @override
  String get licencesRenewCodeLabel => 'नवीकरण कोड';

  @override
  String get licencesRenewed => 'लाइसेन्स नवीकरण भयो';

  @override
  String get licencesStartupReminder =>
      '३० दिनदेखि तपाईंको टेम्प्लेट लाइसेन्स प्रमाणित हुन सकेन। जाँच्न वा अफलाइन नवीकरण गर्न सेटिङ → लाइसेन्सहरू खोल्नुहोस्।';

  @override
  String get licenceErrInvalidKey =>
      'लाइसेन्स कुञ्जी वा इमेल सही छैन। दुवै जाँचेर फेरि प्रयास गर्नुहोस्।';

  @override
  String get licenceErrActiveElsewhere =>
      'यो कुञ्जी अर्को कम्प्युटरमा प्रयोगमा छ। पहिले त्यहाँ वा आफ्नो खाता पेजमा निष्क्रिय गर्नुहोस्।';

  @override
  String get licenceErrBadGstin =>
      'कम्पनी जानकारीमा GSTIN मान्य छैन। सच्याएर फेरि प्रयास गर्नुहोस्।';

  @override
  String get licenceErrBadActivationCode =>
      'यो कम्प्युटरको सक्रियता कोड अस्वीकार भयो। कृपया हामीलाई सम्पर्क गर्नुहोस्।';

  @override
  String get licenceErrTooManyMoves =>
      'यो कुञ्जी धेरै पटक कम्प्युटर फेरिसकेको छ। कृपया हामीलाई सम्पर्क गर्नुहोस्।';

  @override
  String get licenceErrRevoked => 'यो लाइसेन्स रद्द गरियो।';

  @override
  String get licenceErrInvalidLicence =>
      'यो लाइसेन्स प्रमाणित हुन सकेन। कृपया हामीलाई सम्पर्क गर्नुहोस्।';

  @override
  String get licenceErrRefunded => 'यो लाइसेन्सको रकम फिर्ता भइसकेको छ।';

  @override
  String get licenceErrExpired => 'यो लाइसेन्सको म्याद सकिएको छ।';

  @override
  String get licenceErrMoved => 'यो लाइसेन्स अब अर्को कम्प्युटरमा सक्रिय छ।';

  @override
  String get licenceErrRateLimited =>
      'धेरै प्रयासहरू भए। केही मिनेट पर्खेर फेरि प्रयास गर्नुहोस्।';

  @override
  String get licenceErrNetwork =>
      'लाइसेन्स सर्भरसम्म पुग्न सकिएन। इन्टरनेट जडान जाँचेर फेरि प्रयास गर्नुहोस्।';

  @override
  String get licenceErrInvalidRenewal => 'यो नवीकरण कोड मान्य छैन।';

  @override
  String get licenceErrWrongLicence =>
      'यो नवीकरण कोड अर्को लाइसेन्स वा कम्प्युटरको हो।';

  @override
  String licenceErrUnknown(String code) {
    return 'केही गडबड भयो ($code)।';
  }

  @override
  String get storeTitle => 'Invoiso Templates';

  @override
  String get marketplaceTabTemplates => 'टेम्प्लेटहरू';

  @override
  String get storeDownload => 'डाउनलोड';

  @override
  String get storeSubtitle =>
      'तयारी इनभ्वाइस डिजाइनहरू। निःशुल्क: टेम्प्लेटको पेजबाट डाउनलोड गर्नुहोस्, त्यसपछि यहाँ टेम्प्लेट थप्नुहोस् → टेम्प्लेट इन्स्टल गर्नुहोस्… छान्नुहोस्। सशुल्क: टेम्प्लेटको पेजमा अनुरोध पठाउनुहोस्; हामी भुक्तानी विवरण र तपाईंको लाइसेन्स कुञ्जीसहित जवाफ दिन्छौं।';

  @override
  String get storeOffline =>
      'टेम्प्लेट सूची लोड हुन सकेन। इन्टरनेट जडान जाँच्नुहोस्।';

  @override
  String get storeOfflineCached =>
      'तपाईं अफलाइन हुनुहुन्छ — अन्तिम सुरक्षित सूची देखाइँदैछ।';

  @override
  String get marketplaceSubtitle =>
      'तपाईंको व्यवसायका लागि व्यावसायिक इनभ्वाइस टेम्प्लेटहरू';

  @override
  String get marketplaceTabMine => 'मेरा टेम्प्लेटहरू';

  @override
  String get storeSearchHint => 'टेम्प्लेट खोज्नुहोस्…';

  @override
  String get storeFilterAll => 'सबै टेम्प्लेटहरू';

  @override
  String get storeFilterPaid => 'सशुल्क';

  @override
  String get storeFeatured => 'विशेष';

  @override
  String get storePreview => 'पूर्वावलोकन';

  @override
  String get storeNoMatches => 'तपाईंको खोजसँग कुनै टेम्प्लेट मेल खाएन।';

  @override
  String get storeMineEmpty =>
      'तपाईंले किन्नुभएका वा इन्स्टल गर्नुभएका टेम्प्लेटहरू यहाँ देखिन्छन्।';

  @override
  String get storeSamplePdf => 'नमुना PDF';

  @override
  String storeReviewCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count समीक्षाहरू',
      one: '1 समीक्षा',
    );
    return '$_temp0';
  }

  @override
  String storeDownloadCount(String count) {
    return '$count डाउनलोड';
  }

  @override
  String get storeOpenWebsite => 'वेबसाइट खोल्नुहोस्';

  @override
  String get storeFree => 'निःशुल्क';

  @override
  String storeOfferUntil(String date) {
    return 'अफर $date सम्म';
  }

  @override
  String get storeLicensed => 'लाइसेन्स प्राप्त';

  @override
  String get storeComingSoon => 'चाँडै आउँदैछ';

  @override
  String get storeBuy => 'किन्नुहोस्';

  @override
  String get storeGetFree => 'निःशुल्क डाउनलोड गर्नुहोस्';

  @override
  String get storeViewOnWebsite => 'वेबसाइटमा हेर्नुहोस्';

  @override
  String storeNoEmailApp(String email) {
    return 'कुनै इमेल एप भेटिएन। $email मा लेख्नुहोस्।';
  }

  @override
  String get pdfLayoutGetMoreTitle => 'थप टेम्प्लेटहरू पाउनुहोस्…';

  @override
  String get pdfLayoutGetMoreSubtitle =>
      'Invoiso Templates हेर्नुहोस् र डिजाइन किन्नुहोस्';

  @override
  String get pdfStoreCardTitle => 'थप टेम्प्लेटहरू';

  @override
  String pdfStoreCardSubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'थप्न मिल्ने $count डिजाइन',
      one: 'थप्न मिल्ने १ डिजाइन',
      zero: 'निःशुल्क र सशुल्क इनभ्वाइस डिजाइनहरू',
    );
    return '$_temp0';
  }

  @override
  String get pdfLayoutEnterKeyTitle => 'लाइसेन्स कुञ्जी हाल्नुहोस्…';

  @override
  String get pdfLayoutEnterKeySubtitle => 'किनेको टेम्प्लेट सक्रिय गर्नुहोस्';

  @override
  String get pdfPackInstallTitle => 'टेम्प्लेट इन्स्टल गर्नुहोस्…';

  @override
  String get pdfPackInstallSubtitle =>
      'Invoiso Template फाइल (.invoiso) थप्नुहोस्';

  @override
  String get pdfPackStatusFree => 'निःशुल्क';

  @override
  String get pdfPackStatusLicensed => 'लाइसेन्स प्राप्त';

  @override
  String get pdfPackStatusPending => 'लाइसेन्स प्रमाणीकरण बाँकी';

  @override
  String get pdfPackStatusUnavailable => 'खोल्न सकिँदैन';

  @override
  String pdfPackVersion(int version) {
    return 'संस्करण $version';
  }

  @override
  String get pdfFixedSignatureNote =>
      'यो टेम्प्लेटमा हस्ताक्षरको ठाउँ निश्चित छ — हस्ताक्षर स्थिति सेटिङ लागू हुँदैन।';

  @override
  String pdfPackUpdated(String name, int version) {
    return '$name संस्करण $version मा अद्यावधिक भयो';
  }

  @override
  String pdfPackAlreadyInstalled(String name) {
    return '$name पहिले नै इन्स्टल छ';
  }

  @override
  String pdfPackOlderThanInstalled(String name) {
    return '$name को नयाँ संस्करण पहिले नै इन्स्टल छ';
  }

  @override
  String get pdfPackNotSupported =>
      'Invoiso को यो संस्करणले Invoiso Templates खोल्न सक्दैन। invoiso.co.in बाट आधिकारिक एप डाउनलोड गर्नुहोस्।';

  @override
  String get pdfPackNotGenuine => 'यो वास्तविक Invoiso टेम्प्लेट फाइल होइन।';

  @override
  String get pdfPackNeedsAppUpdate =>
      'यो टेम्प्लेटलाई Invoiso को नयाँ संस्करण चाहिन्छ। कृपया एप अद्यावधिक गर्नुहोस्।';

  @override
  String pdfPackLicenceNeeded(String name) {
    return '$name अद्यावधिक गर्न लाइसेन्स चाहिन्छ। इन्स्टल गरिएको संस्करण राखिएको छ।';
  }

  @override
  String get pdfPackInstalledTitle => 'टेम्प्लेट इन्स्टल भयो';

  @override
  String pdfPackUseNow(String name) {
    return '$name इन्स्टल भयो। अहिले प्रयोग गर्ने?';
  }

  @override
  String get pdfPackUseButton => 'प्रयोग गर्नुहोस्';

  @override
  String get pdfPackLaterButton => 'पछि';

  @override
  String get pdfPackRemoveTooltip => 'टेम्प्लेट हटाउनुहोस्';

  @override
  String pdfPackRemoveConfirm(String name) {
    return '$name लाई यो कम्प्युटरबाट हटाउने? यसलाई प्रयोग गर्ने कम्पनीहरूले बिल्ट-इन टेम्प्लेटबाट प्रिन्ट गर्नेछन्। तपाईं पछि फेरि इन्स्टल गर्न सक्नुहुन्छ।';
  }

  @override
  String pdfPackRemoved(String name) {
    return '$name हटाइयो';
  }

  @override
  String get storeInstalled => 'इन्स्टल छ';

  @override
  String get pdfPackNoJsonCopy => 'Invoiso Template छानिएको बेला उपलब्ध छैन';

  @override
  String get storeDownloadFromAccount => 'खाता पेजबाट डाउनलोड गर्नुहोस्';

  @override
  String licencesEndedReminder(String names, String reason) {
    return '$names को लाइसेन्स: $reason। यसलाई अब प्रयोग गर्न सकिँदैन; इनभ्वाइसहरू बिल्ट-इन टेम्प्लेटबाट बन्छन्। सेटिङ → लाइसेन्सहरू हेर्नुहोस्।';
  }

  @override
  String get licencesStatusTrialNeedsCheck => 'परीक्षण – इन्टरनेट चाहिन्छ';

  @override
  String get pdfPackStatusNeedsLicence => 'लाइसेन्स चाहिन्छ';

  @override
  String get pdfPackStatusTrialEnded => 'परीक्षण सकियो';

  @override
  String pdfPackStatusTrialUntil(String date) {
    return 'परीक्षण · $date मा सकिन्छ';
  }

  @override
  String licencesTrialOfflineReminder(String names) {
    return '$names को परीक्षणलाई इन्टरनेट चाहिन्छ। प्रयोग गरिरहन यो कम्प्युटरलाई इन्टरनेटमा जोड्नुहोस्।';
  }

  @override
  String get settingsNavColumnLabelsLabel => 'स्तम्भ नामहरू';

  @override
  String get columnLabelsScreenTitle => 'स्तम्भ नामहरू परिवर्तन गर्नुहोस्';

  @override
  String get columnLabelsIntro =>
      'इनभ्वाइस, कोटेसन, रसिद र क्रेडिट/डेबिट नोटको सामान तालिकाका स्तम्भ शीर्षकहरू परिवर्तन गर्नुहोस्। पूर्वनिर्धारित नाम राख्न फिल्ड खाली छोड्नुहोस्।';

  @override
  String get columnLabelsWarning =>
      'नामहरू छोटो राख्नुहोस् (बढीमा २० अक्षर)। लामो नाम स्तम्भमा नअटन सक्छ र इनभ्वाइसको लेआउट बिगार्न सक्छ, विशेष गरी A5, A6 र थर्मल रसिदमा।';

  @override
  String get columnLabelsScopeNote =>
      'सबै टेम्प्लेट (मार्केटप्लेस टेम्प्लेटसहित) र थर्मल रसिदमा लागू हुन्छ। खाली छोडिएको फिल्डका लागि टेम्प्लेटले आफ्नै शीर्षक राख्छ।';

  @override
  String get columnLabelsMetadataNote =>
      'इनभ्वाइस सेटिङ → उत्पादन मेटाडाटा स्तम्भमा खोलिएका थप उत्पादन स्तम्भहरू। यी A4 टेम्प्लेटमा मात्र छापिन्छन्।';

  @override
  String get columnLabelsQtyNote =>
      'परिमाणको नाम हरेक नयाँ इनभ्वाइससँग सेभ हुन्छ। अरू नामहरू पुराना इनभ्वाइससहित हरेक PDF मा लागू हुन्छन्।';

  @override
  String get columnLabelsSavedMessage => 'स्तम्भ नामहरू सेभ भए।';

  @override
  String get columnLabelsSuggestionsTooltip => 'सुझावहरू';

  @override
  String columnLabelsDefaultHint(String name) {
    return 'पूर्वनिर्धारित: $name';
  }

  @override
  String get columnLabelsSlNoLabel => 'क्रम संख्या स्तम्भ';

  @override
  String get columnLabelsItemLabel => 'सामान स्तम्भ';

  @override
  String get columnLabelsHsnLabel => 'HSN/SAC स्तम्भ';

  @override
  String get columnLabelsPriceLabel => 'मूल्य स्तम्भ';

  @override
  String get columnLabelsTaxLabel => 'कर स्तम्भ';

  @override
  String get columnLabelsDiscountLabel => 'छुट स्तम्भ';

  @override
  String get columnLabelsTotalLabel => 'जम्मा स्तम्भ';

  @override
  String get authInstallationIdCopied => 'इन्स्टलेसन ID क्लिपबोर्डमा कपी भयो।';

  @override
  String get authCopyInstallationIdTooltip => 'इन्स्टलेसन ID कपी गर्नुहोस्';

  @override
  String get authShareInstallationId =>
      'रेस्पोन्स कोड पाउन तलको इन्स्टलेसन ID सपोर्टलाई पठाउनुहोस्।';

  @override
  String get authInvalidOrExpiredCode => 'कोड गलत छ वा म्याद सकियो।';

  @override
  String authTooManyTries(String time) {
    return 'धेरै पटक गलत प्रयास भयो। $time पछि फेरि प्रयास गर्नुहोस्।';
  }

  @override
  String get authBackToLogin => 'लगइनमा फर्कनुहोस्';

  @override
  String get authLoading => 'लोड हुँदैछ...';

  @override
  String get authResponseCodeLabel => 'रेस्पोन्स कोड';

  @override
  String get authRecoveryCodeLabel => 'रिकभरी कोड';

  @override
  String get authUsernameLabel => 'प्रयोगकर्ता नाम';

  @override
  String get authNewPasswordMinLabel => 'नयाँ पासवर्ड (कम्तीमा ८ अक्षर)';

  @override
  String get authConfirmNewPasswordLabel => 'नयाँ पासवर्ड पुष्टि गर्नुहोस्';

  @override
  String get authPasswordTooShort => 'नयाँ पासवर्ड कम्तीमा ८ अक्षरको हुनुपर्छ।';

  @override
  String get authPasswordSameAsUsername =>
      'पासवर्ड तपाईंको प्रयोगकर्ता नामजस्तै हुन सक्दैन।';

  @override
  String get authPasswordsDoNotMatch => 'पासवर्ड मिलेनन्।';

  @override
  String authCompanyLine(String name) {
    return 'कम्पनी: $name';
  }

  @override
  String get loginForgotUsername => 'प्रयोगकर्ता नाम बिर्सनुभयो?';

  @override
  String get loginForgotPassword => 'पासवर्ड बिर्सनुभयो?';

  @override
  String get loginCantSignIn => 'लगइन हुन सकेन?';

  @override
  String get loginFindMyUsername => 'मेरो प्रयोगकर्ता नाम खोज्नुहोस्';

  @override
  String get loginResetMyPassword => 'मेरो पासवर्ड रिसेट गर्नुहोस्';

  @override
  String get forgotUsernameTitle => 'आफ्नो प्रयोगकर्ता नाम खोज्नुहोस्';

  @override
  String get forgotUsernameIntro =>
      'आफैंले भरेको कुनै एक कुरा लेख्नुहोस्: कम्पनी जानकारीमा रहेको कम्पनीको इमेल वा फोन, वा तपाईंको पासवर्ड।';

  @override
  String get forgotUsernameEmailTab => 'इमेल';

  @override
  String get forgotUsernamePhoneTab => 'फोन';

  @override
  String get forgotUsernamePasswordTab => 'पासवर्ड';

  @override
  String get forgotUsernameEmailLabel => 'कम्पनीको इमेल';

  @override
  String get forgotUsernamePhoneLabel => 'कम्पनीको फोन';

  @override
  String get forgotUsernamePasswordLabel => 'तपाईंको पासवर्ड';

  @override
  String get forgotUsernameFillField => 'कृपया फिल्ड भर्नुहोस्।';

  @override
  String get forgotUsernameNoMatch =>
      'यो कम्पनीका लागि मेल खाएन। लगइन स्क्रिनमा छानिएको कम्पनी जाँच गर्नुहोस्।';

  @override
  String get forgotUsernameFoundOne => 'तपाईंको प्रयोगकर्ता नाम:';

  @override
  String get forgotUsernameFoundMany => 'भेटिएका प्रयोगकर्ता नामहरू:';

  @override
  String get forgotUsernameUseThis => 'यो प्रयोगकर्ता नाम प्रयोग गर्नुहोस्';

  @override
  String get forgotUsernameFindButton => 'प्रयोगकर्ता नाम खोज्नुहोस्';

  @override
  String get forgotUsernameAskSupportLink =>
      'यीमध्ये केही पनि याद छैन? सपोर्टबाट कोड लिनुहोस्';

  @override
  String get forgotUsernameUseOtherLink =>
      'इमेल, फोन वा पासवर्ड प्रयोग गर्नुहोस्';

  @override
  String get forgotPasswordTitle => 'पासवर्ड रिसेट गर्नुहोस्';

  @override
  String get forgotPasswordRecoveryTab => 'रिकभरी कोड';

  @override
  String get forgotPasswordSupportTab => 'सपोर्टलाई सोध्नुहोस्';

  @override
  String get forgotPasswordRecoveryIntro =>
      'आफ्नो प्रयोगकर्ता नाम र सुरक्षित गरेको रिकभरी कोड लेख्नुहोस्। कोड छैन? \"सपोर्टलाई सोध्नुहोस्\" छान्नुहोस्।';

  @override
  String get forgotPasswordEnterUsernameAndResponse =>
      'कृपया प्रयोगकर्ता नाम र रेस्पोन्स कोड लेख्नुहोस्।';

  @override
  String get forgotPasswordEnterUsernameAndRecovery =>
      'कृपया प्रयोगकर्ता नाम र रिकभरी कोड लेख्नुहोस्।';

  @override
  String get forgotPasswordStillLoading =>
      'कृपया पर्खनुहोस्, इन्स्टलेसन जानकारी लोड हुँदैछ।';

  @override
  String get forgotPasswordWrongRecovery =>
      'प्रयोगकर्ता नाम वा रिकभरी कोड गलत छ।';

  @override
  String get forgotPasswordVerified =>
      'प्रमाणीकरण सफल भयो। नयाँ पासवर्ड लेख्नुहोस्।';

  @override
  String forgotPasswordResettingFor(String name) {
    return 'यसको लगइन रिसेट हुँदैछ: $name';
  }

  @override
  String get forgotPasswordVerify => 'प्रमाणित गर्नुहोस्';

  @override
  String get forgotPasswordSetNew => 'नयाँ पासवर्ड सेट गर्नुहोस्';

  @override
  String get forgotPasswordResetDone =>
      'पासवर्ड रिसेट भयो। कृपया लगइन गर्नुहोस्।';

  @override
  String get forgotPasswordResetFailed =>
      'पासवर्ड रिसेट हुन सकेन। फेरि प्रयास गर्नुहोस्।';

  @override
  String get recoveryCodePromptTitle => 'आफ्नो रिकभरी कोड बनाउनुहोस्';

  @override
  String get recoveryCodePromptBody =>
      'कहिल्यै पासवर्ड बिर्सनुभयो भने, रिकभरी कोडले सपोर्टलाई सम्पर्क नगरी आफैं रिसेट गर्न दिन्छ। यसमा एक मिनेट मात्र लाग्छ।';

  @override
  String get recoveryCodeLater => 'पछि';

  @override
  String get recoveryCodeCreateNow => 'अहिले बनाउनुहोस्';

  @override
  String get recoveryCodeTitle => 'तपाईंको रिकभरी कोड';

  @override
  String recoveryCodeIntro(String username) {
    return 'यदि \"$username\" को पासवर्ड बिर्सनुभयो भने, \"पासवर्ड बिर्सनुभयो?\" मा यो कोड प्रयोग गरी नयाँ पासवर्ड बनाउनुहोस्। यो एक पटक मात्र देखिन्छ — अहिले नै सुरक्षित गर्नुहोस्।';
  }

  @override
  String get recoveryCodeCopy => 'कोड कपी गर्नुहोस्';

  @override
  String get recoveryCodeCopied => 'रिकभरी कोड क्लिपबोर्डमा कपी भयो।';

  @override
  String get recoveryCodeSaveTxt => '.txt मा सुरक्षित गर्नुहोस्';

  @override
  String get recoveryCodeSaveDialogTitle => 'रिकभरी कोड सुरक्षित गर्नुहोस्';

  @override
  String get recoveryCodeSaved => 'सुरक्षित भयो।';

  @override
  String recoveryCodeSaveFailed(String error) {
    return 'फाइल सुरक्षित गर्न सकिएन: $error';
  }

  @override
  String recoveryCodePrintFailed(String error) {
    return 'प्रिन्ट गर्न सकिएन: $error';
  }

  @override
  String get recoveryCodeWarning =>
      'यसलाई गोप्य राख्नुहोस्: यो कोड भएको जो कोहीले यो पासवर्ड रिसेट गर्न सक्छ। नयाँ कोड बनाएपछि यो कोड चल्दैन।';

  @override
  String get recoveryCodeSavedCheckbox => 'मैले यो कोड सुरक्षित गरेँ';

  @override
  String get recoveryCodeContinue => 'जारी राख्नुहोस्';

  @override
  String get recoveryCodeFileTitle => 'Invoiso रिकभरी कोड';

  @override
  String recoveryCodeFileUsername(String name) {
    return 'प्रयोगकर्ता नाम: $name';
  }

  @override
  String recoveryCodeFileCode(String code) {
    return 'कोड: $code';
  }

  @override
  String recoveryCodeFileCreated(String date) {
    return 'बनाइएको: $date';
  }

  @override
  String get recoveryCodeFileHowTo =>
      'पासवर्ड बिर्सनुभयो? लगइन स्क्रिनमा \"पासवर्ड बिर्सनुभयो?\" थिच्नुहोस् र यो कोड प्रयोग गर्नुहोस्।';

  @override
  String get recoveryCodeFilePrivate =>
      'यसलाई गोप्य राख्नुहोस्: यो कोड भएको जो कोहीले यो पासवर्ड रिसेट गर्न सक्छ।';

  @override
  String get userMgmtRecoveryCodeButton => 'रिकभरी कोड';

  @override
  String get userMgmtNewRecoveryCodeTitle => 'नयाँ रिकभरी कोड बनाउने?';

  @override
  String get userMgmtNewRecoveryCodeBody =>
      'तपाईंसँग पहिल्यै रिकभरी कोड छ। नयाँ बनाएपछि पुरानो कोड चल्दैन।';

  @override
  String get userMgmtNewRecoveryCodeConfirm => 'नयाँ कोड बनाउनुहोस्';

  @override
  String invoiceMgmtRestoreSourceCancelledDeliveryNote(String number) {
    return 'यो इनभ्वाइस ट्र्यासमा पठाएपछि डेलिभरी चलान #$number रद्द गरियो। इनभ्वाइस फर्किनेछ, तर डेलिभरी चलान रद्द नै रहनेछ र यससँग जोडिने छैन।';
  }

  @override
  String invoiceMgmtRestoreSourceDeclinedQuotation(String number) {
    return 'यो इनभ्वाइस ट्र्यासमा पठाएपछि कोटेसन #$number अस्वीकार गरियो। इनभ्वाइस फर्किनेछ, तर कोटेसन अस्वीकृत नै रहनेछ र यससँग जोडिने छैन।';
  }

  @override
  String get cloudOfflineBanner =>
      'इन्टरनेट जडान छैन — अहिले परिवर्तनहरू सुरक्षित गर्न सकिँदैन';

  @override
  String get cloudNotSentMessage =>
      'इन्टरनेट जडान छैन — केही पनि पठाइएन। अनलाइन भएपछि फेरि प्रयास गर्नुहोस्।';

  @override
  String get cloudUnknownOutcomeMessage =>
      'सर्भरको जवाफ आउनुअघि जडान टुट्यो। तपाईं केही सुरक्षित गर्दै हुनुहुन्थ्यो भने, फेरि प्रयास गर्नुअघि त्यो सुरक्षित भयो कि भएन जाँच गर्नुहोस्।';

  @override
  String cloudImportStoppedMessage(int done, int total) {
    return 'जडान टुट्नुअघि $total मध्ये $done आयात भए।';
  }

  @override
  String cloudImportStoppedAtLeastMessage(int done, int total) {
    return 'जडान टुट्नुअघि $total मध्ये कम्तीमा $done आयात भए।';
  }

  @override
  String get cloudImportAgainMessage =>
      'अनलाइन भएपछि उही फाइल फेरि आयात गर्नुहोस्: पहिले नै आयात भएका पङ्क्तिहरू दोहोरिएको रूपमा देखिन्छन् — तिनका सबै विवरण सुरक्षित होस् भनेर ओभरराइट छान्नुहोस्।';

  @override
  String get cloudImportUnmatchedCustomersMessage =>
      'इमेल वा फोन नभएका ग्राहकहरू मिलाउन सकिँदैन, त्यसैले पहिले सूची जाँच गर्नुहोस्।';

  @override
  String get cloudImportUnmatchedSuppliersMessage =>
      'GSTIN, फोन वा इमेल नभएका आपूर्तिकर्ताहरू मिलाउन सकिँदैन, त्यसैले पहिले सूची जाँच गर्नुहोस्।';

  @override
  String get accessibilityMarkupLabel => 'लागत र मार्कअप';

  @override
  String get accessibilityMarkupSubtitle =>
      'लागतबाट बिक्री मूल्य निकाल्छ: मार्कअप % लेख्नुहोस् र मूल्य भरिन्छ। इनभ्वाइसमा कहिल्यै छापिँदैन।';

  @override
  String get fieldMarkupPercentLabel => 'मार्कअप %';

  @override
  String get fieldLineCostLabel => 'लागत (कर बाहेक)';

  @override
  String get fieldNotOnInvoiceHelper => 'इनभ्वाइसमा देखिँदैन';

  @override
  String get accessibilityIdleLogoutLabel => 'निष्क्रिय हुँदा लग आउट';

  @override
  String get accessibilityIdleLogoutSubtitle =>
      'यति समयसम्म क्लिक, कुञ्जी वा स्क्रोल नभएमा लग आउट हुन्छ। सेभ नगरेको काम हराउँछ। कुनै पनि होइन = लग इन नै रहन्छ।';

  @override
  String accessibilityIdleLogoutMinutes(int count) {
    return '$count मिनेट';
  }

  @override
  String get accessibilityIdleLogoutOneHour => '१ घण्टा';

  @override
  String get backupAutoTitle => 'स्वचालित ब्याकअप';

  @override
  String get backupAutoOff => 'बन्द';

  @override
  String get backupAutoHourly => 'हरेक घण्टा';

  @override
  String get backupAutoDaily => 'हरेक दिन';

  @override
  String get backupAutoWeekly => 'हरेक हप्ता';

  @override
  String get backupAutoMonthly => 'हरेक महिना';

  @override
  String backupAutoDayOfMonth(int day) {
    return 'गते $day';
  }

  @override
  String get backupAutoNote =>
      'एप खुला हुँदा चल्छ; ब्याकअप छुटेमा अर्को लगइनमा सोधिन्छ। सबैभन्दा नयाँ ५ र पछिल्ला ७ दिनमध्ये प्रत्येक दिनको एउटा राखिन्छ। तपाईंले बनाएका ब्याकअप कहिल्यै मेटिँदैनन्।';

  @override
  String get backupAutoNoneYet => 'अहिलेसम्म स्वचालित ब्याकअप छैन';

  @override
  String backupAutoLast(String date) {
    return 'पछिल्लो स्वचालित ब्याकअप: $date';
  }

  @override
  String backupAutoFailedMessage(String error) {
    return 'स्वचालित ब्याकअप असफल: $error';
  }

  @override
  String get backupMissedTitle => 'ब्याकअप छुट्यो';

  @override
  String get backupFailedTitle => 'ब्याकअप असफल';

  @override
  String backupMissedBody(String date) {
    return '$date को स्वचालित ब्याकअप बनेन, किनभने त्यो समयमा यो कम्पनी एपमा खुला थिएन।';
  }

  @override
  String get backupNowQuestion => 'अहिले ब्याकअप गर्न चाहनुहुन्छ?';

  @override
  String get backupNowButton => 'अहिले ब्याकअप गर्नुहोस्';
}
