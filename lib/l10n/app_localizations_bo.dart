// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Tibetan (`bo`).
class AppLocalizationsBo extends AppLocalizations {
  AppLocalizationsBo([String locale = 'bo']) : super(locale);

  @override
  String get appTitle => 'Invoiso';

  @override
  String get actionSave => 'ཉར་ཚགས།';

  @override
  String get actionCancel => 'ཕྱིར་འཐེན།';

  @override
  String get actionSkip => 'གོམ་པ་གཅིག་གྱོགས།';

  @override
  String get actionNext => 'རྗེས་མ།';

  @override
  String get actionBack => 'ཕྱིར་ལོག';

  @override
  String get actionGetStarted => 'འགོ་བཙུགས།';

  @override
  String get commonLanguage => 'སྐད་ཡིག';

  @override
  String get commonBeta => 'བེ་ཊ།';

  @override
  String get commonSystemDefault => 'མ་ལག་སྔར་སྒྲིག';

  @override
  String get commonTheme => 'བཀོད་པ།';

  @override
  String get themeLight => 'སྣང་བ།';

  @override
  String get themeDark => 'མུན་ནག';

  @override
  String get themeSystem => 'མ་ལག';

  @override
  String get onboardingStepCompanyTitle => 'ཚོང་ལས།';

  @override
  String get onboardingStepCompanySubtitle => 'ཁྱེད་ཀྱི་ཚོང་ལས་སྐོར་བཤད་རོགས།';

  @override
  String get onboardingStepInvoiceTitle => 'ཁྲལ་ཤོག་སྒྲིག་འགོད།';

  @override
  String get onboardingStepInvoiceSubtitle =>
      'ཁྱེད་ཀྱི་ཁྲལ་ཤོག་ཇི་ལྟར་བྱེད་མིན་སྒྲིག་རོགས།';

  @override
  String get onboardingStepPurchaseBillsTitle => 'ཉོ་ཐོ་དང་སྤྲོད་མཁན།';

  @override
  String get onboardingStepPurchaseBillsSubtitle =>
      'སྤྲོད་མཁན་གྱི་ཐོ་དང་ཆ་ཚང་ཉོ་སྒྲུབ་ལམ་ལུགས་བརྟག་དཔྱད་བྱེད་པ (འདེམས་ཐང་)';

  @override
  String get onboardingStepAppearanceTitle => 'ཁྲལ་ཤོག་བཀོད་པ།';

  @override
  String get onboardingStepAppearanceSubtitle =>
      'ཤོག་ངོས་ཚད་དང་དཔེ་གཞི་འདེམས་རོགས།';

  @override
  String get onboardingStepDoneTitle => 'ཚང་མ་གྲུབ།';

  @override
  String get onboardingCompanyNameLabel => 'ཚོང་ལས་མིང་།';

  @override
  String get onboardingCountryLabel => 'རྒྱལ་ཁབ།';

  @override
  String get onboardingLogoLabel => 'ཚོང་ལས་མཚོན་རྟགས།';

  @override
  String get onboardingCurrencyLabel => 'དངུལ་རིགས།';

  @override
  String get onboardingDateFormatLabel => 'ཚེས་གྲངས་བཀོད་པ།';

  @override
  String get onboardingInvoiceStartingNumberLabel => 'ཁྲལ་ཤོག་འགོ་ཙམ་གྲངས།';

  @override
  String get onboardingLeadingZerosLabel => 'སྔོན་གྱི་ཀླད་ཀོར།';

  @override
  String get onboardingLeadingZerosSubtitle =>
      'ཁྲལ་ཤོག་གྲངས་ཀ་བརྒྱད་དུ་བཀང་བ (དཔེར་ན 00000007)';

  @override
  String get onboardingDefaultTaxRateLabel => 'སྔར་སྒྲིག་ཁྲལ་ཚད (%)';

  @override
  String get onboardingEnablePurchaseBillsSuppliersLabel =>
      'ཉོ་ཐོ་དང་སྤྲོད་མཁན་སྤྱོད་ཆོག་པར་བྱེད།';

  @override
  String get onboardingEnablePurchaseBillsSuppliersSubtitle =>
      'ཌེཤ་བོརཌ་དཀར་ཆག་ནང་ཉོ་ཐོ་དང་སྤྲོད་མཁན་སྣོན་གྱི་ཡོད། ཁྱེད་ཀྱིས་ནམ་ཡང་སྒྲིག་འགོད་ནང་བསྒྱུར་བཅོས་བྱེད་ཆོག';

  @override
  String get onboardingPageSizeLabel => 'ཤོག་ངོས་ཚད།';

  @override
  String get onboardingTemplateLabel => 'ཁྲལ་ཤོག་དཔེ་གཞི།';

  @override
  String get onboardingDoneHeadline => 'ཁྱེད་ཚང་མ་གྲུབ་སོང་།';

  @override
  String get onboardingDoneBody =>
      'ཁྱེད་ཀྱི་ཚོང་ལས་དང་ཁྲལ་ཤོག་དཔེ་གཞིའི་ཞིབ་ཕྲ་ཉར་ཚགས་བྱས་ཟིན། ཕྱིས་སུ་སྒྲིག་འགོད་ནང་བཟོ་བཅོས་བྱེད་ཆོག';

  @override
  String get splashInitErrorTitle => 'འགོ་འཛུགས་འཛོལ་བ།';

  @override
  String splashInitErrorMessage(String error) {
    return 'གནས་ཚུལ་མཛོད་འགོ་འཛུགས་མ་ཐུབ།\n\n$error';
  }

  @override
  String get actionRetry => 'སླར་ཚོད་ལྟ།';

  @override
  String loadFailedMessage(String error) {
    return 'གཞི་གྲངས་འདྲེན་མ་ཐུབ: $error';
  }

  @override
  String get splashInitializingMessage => 'ཉེར་སྤྱོད་འགོ་འཛུགས་བཞིན་པ...';

  @override
  String get testGateNoInternetTitle =>
      'ཚོད་ལྟའི་སྒྲིག་འཇུག་ལ་དྲྭ་རྒྱའི་འབྲེལ་མཐུད་དགོས།';

  @override
  String get testGateExpiredTitle => 'ཚོད་ལྟའི་པར་གཞི་འདིའི་དུས་ཚོད་ཟིན་སོང་།';

  @override
  String get testGateNoInternetSubtitle =>
      'དྲྭ་རྒྱར་འབྲེལ་མཐུད་བྱས་ནས་སླར་ཚོད་ལྟོས།';

  @override
  String testGateExpiredSubtitle(String email) {
    return 'རོགས་སྐྱོར་ལ་འབྲེལ་བ་བྱོས: $email';
  }

  @override
  String get dashboardSessionExpiredMessage =>
      'ལས་མི་བྱས་པའི་རྐྱེན་གྱིས་གནས་སྐབས་ཟིན་སོང་།';

  @override
  String get dashboardUnknownTabLabel => 'ཤེས་མེད་ཨིངག་ལེབ།';

  @override
  String dashboardInvoiceLayoutTooltip(String layout) {
    return 'ཁྲལ་ཤོག་བཀོད་པ: $layout — གནས་ཚུལ་ཆེད་མནན་རོགས།';
  }

  @override
  String get dashboardLayoutNew => 'གསར་པ།';

  @override
  String get dashboardLayoutClassic => 'རྙིང་པའི།';

  @override
  String get dashboardInvoiceLayoutDialogTitle => 'ཁྲལ་ཤོག་བཀོད་པ།';

  @override
  String dashboardInvoiceLayoutDialogBody(String layout) {
    return 'ཁྱེད་ཀྱིས $layout \"ཁྲལ་ཤོག་གསར་པ\" བཀོད་པ་བེད་སྤྱོད་བྱེད་བཞིན་འདུག ཁྱེད་ཀྱིས་འདི་སྒྲིག་འགོད > འཇུག་བདེ་ནས་བརྗེ་ཆོག ཐུགས་འཇགས: བར་སྐབས་སུ་བརྗེ་ན་གློག་ཤོག་འདིའི་མ་ཉར་བའི་བཟོ་བཅོས་ཤོར་ངེས།';
  }

  @override
  String get actionClose => 'ཁ་རྒྱག';

  @override
  String get dashboardOpenSettingsAction => 'སྒྲིག་འགོད་ཁ་ཕྱེ།';

  @override
  String get dashboardCollapseSidebarTooltip => 'ཟུར་ཐིག་བསྡུས།';

  @override
  String get dashboardExpandSidebarTooltip => 'ཟུར་ཐིག་རྒྱ་བསྐྱེད།';

  @override
  String get navDashboard => 'ཚོད་ལྟའི་ངོས།';

  @override
  String get navNewInvoice => 'ཁྲལ་ཤོག་གསར་པ།';

  @override
  String get navInvoices => 'ཁྲལ་ཤོག་རྣམས།';

  @override
  String get navServices => 'དངུལ་ལག་བརྗེ་རེས་ཞབས་ཞུ།';

  @override
  String get navQuotations => 'རིན་གྲངས།';

  @override
  String get navReceipts => 'ལག་ཁྱེར།';

  @override
  String get navCreditNotes => 'Credit Notes';

  @override
  String get navDebitNotes => 'Debit Notes';

  @override
  String get navCustomers => 'ཉོ་མཁན།';

  @override
  String get navProducts => 'ཐོན་རྫས།';

  @override
  String get navReports => 'སྙན་ཐོ།';

  @override
  String get navPurchaseBills => 'ཉོ་ཐོ།';

  @override
  String get navSuppliers => 'སྤྲོད་མཁན།';

  @override
  String get navSettings => 'སྒྲིག་འགོད།';

  @override
  String get navMarketplace => 'ཚོང་ར།';

  @override
  String get navNewBadge => 'གསར་པ།';

  @override
  String get dashboardMarketplaceBannerTitle => 'གསར་པ། དཔེ་གཞིའི་ཚོང་ར།';

  @override
  String get dashboardMarketplaceBannerSubtitle =>
      'ཁྱེད་ཀྱི་ཚོང་ལས་ཆེད་ཀྱི་འགྲོ་སྤྲོད་བཀོད་པ། རིན་མེད་དང་རིན་ཡོད། འཇུག་སྒྲིག་གྲ་སྒྲིག';

  @override
  String get dashboardMarketplaceBannerAction => 'དཔེ་གཞི་ལྟ།';

  @override
  String get dashboardRoleAdmin => 'དོ་དམ་པ།';

  @override
  String get dashboardRoleUser => 'བེད་སྤྱོད་མཁན།';

  @override
  String get dashboardSupportTooltip => 'རོགས་སྐྱོར།';

  @override
  String get buyMeCoffeeLabel => 'Buy me a coffee';

  @override
  String get supportInvoisoTitle => 'Invoiso གོང་འཕེལ་ལ་རོགས་རམ་གནང་རོགས།';

  @override
  String get supportInvoisoMessage =>
      'Invoiso ཡིས་ཁྱེད་ཀྱི་ལས་ཀ་ལས་སླ་རུ་བཏང་ན, འདིའི་གོང་འཕེལ་ལ་ཞལ་འདེབས་གནང་བར་བསམ་བློ་གཏོང་རོགས། ཞལ་འདེབས་རེ་རེས་ལས་གཞི་ལེགས་བཅོས་དང་ཚང་མར་རིན་མེད་དུ་འཇོག་པར་ཕན་ཐོགས་ཡོད།';

  @override
  String get supportCoffeeHint => 'བྱང་བུའི་སྤྲོད་ཐབས། རྒྱལ་ཁབ་གང་ནས་ཀྱང་ཆོག';

  @override
  String get supportGithubLabel => 'GitHub ཐོག་རོགས་སྐྱོར།';

  @override
  String get supportGithubHint => 'GitHub རྩིས་ཁྲ་དགོས།';

  @override
  String get supportUpiLabel => 'UPI ཐོག་ཞལ་འདེབས།';

  @override
  String get supportUpiHint => 'རྒྱ་གར། UPI ཉེར་སྤྱོད་གང་རུང་།';

  @override
  String get supportLinkFailedMessage =>
      'བརྡ་འཚོལ་ཆས་ཁ་ཕྱེ་མ་ཐུབ། སྦྲེལ་ཐག་འདི་འདྲ་བཤུས་བྱས་ནས་རང་གིས་ཁ་ཕྱེ་རོགས།';

  @override
  String get dashboardLogoutTooltip => 'ཕྱིར་འཐོན།';

  @override
  String get dashboardTestBuildBadge => 'ཚོད་ལྟའི་པར་གཞི།';

  @override
  String get dashboardTestBadgeShort => 'ཚོད་ལྟ།';

  @override
  String get dashboardKeyboardShortcutsTitle => 'མཐེབ་གཞོང་མགྱོགས་ལམ།';

  @override
  String get dashboardShortcutsBannerTitle => 'གསར་པ: མཐེབ་གཞོང་མགྱོགས་ལམ།';

  @override
  String get dashboardShortcutsBannerSubtitle =>
      'ཁྲལ་ཤོག་གསར་པར Ctrl+Q, ཉར་ཚགས་ལ Ctrl+S, སོགས།';

  @override
  String get dashboardPurchaseBannerTitle => 'གསར་པ: ཉོ་ཐོ་དང་སྤྲོད་མཁན།';

  @override
  String get dashboardPurchaseBannerSubtitle =>
      'ཉོ་ཐོ་ཉར་ཚགས་བྱེད། ཅ་དངོས་གྲངས་ཀ་རང་འགུལ་གྱིས་གསར་བསྒྱུར་བྱེད།';

  @override
  String get dashboardPurchaseBannerAction => 'སྤྱོད་ཆོག་པར་བྱེད།';

  @override
  String get dashboardViewAllAction => 'ཡོངས་རྫོགས་ལྟ།';

  @override
  String get dashboardLayoutBannerTitle =>
      'གསར་པ: ཚོད་ལྟའི་ངོས་ཀྱི་བཀོད་པ་མང་པོ།';

  @override
  String get dashboardLayoutBannerSubtitle =>
      'སྟེང་གཡས་ཀྱི་དྲྭ་བའི་རི་མོ་བེད་སྤྱོད་ཀྱིས་སྔར་སྒྲིག, རྙིང་པའི, Bento, དང་འཕྲིན་ཕྲན་ཡང་ཡང་བར་བརྗེ།';

  @override
  String get actionGotIt => 'གོ་སོང་།';

  @override
  String get dashboardThemeBannerTitle => 'གསར་པ: མུན་ནག་བཀོད་པ།';

  @override
  String get dashboardThemeBannerSubtitle =>
      'ང་ཚོས་ད་དུང་ལེགས་བཅོས་བྱེད་བཞིན་ཡོད — སྒྲིག་འགོད > ཚོང་ལས་གནས་ཚུལ་ནས་ཁ་ཕྱེ་ནས་ཅི་ཞིག་མི་འགྲིག་པ་ང་ཚོར་ཤོད་རོགས།';

  @override
  String dashboardSupportBannerTitle(String count) {
    return 'ཁྱེད་ཀྱིས་ཁྲལ་ཤོག $count བཟོས་ཟིན!';
  }

  @override
  String get dashboardSupportBannerReviewSubtitle =>
      'Invoiso ལ་དགའ་བོ་ཡོད་དམ? མྱུར་བའི་བསྐྱར་ཞིབ་ཅིག་གིས་ཕན་ཐོགས་ཆེན་པོ་ཡོད།';

  @override
  String get dashboardSupportBannerSupportSubtitle =>
      'Invoiso ཁྱེད་ཀྱི་ལས་ཀའི་ཆ་ཤས་ཤིག་ཏུ་གྱུར་འདུག ཕན་ཐོགས་བྱུང་ན, དུས་ཚོད་འགྲིག་པའི་སྐབས་ལས་གཞི་ལ་རོགས་སྐྱོར་བསམ་བློ་གཏོང་རོགས།';

  @override
  String get dashboardReviewAction => 'བསྐྱར་ཞིབ།';

  @override
  String get dashboardSupportAction => 'ཞལ་འདེབས།';

  @override
  String get dashboardOverviewTitle => 'ཚོད་ལྟའི་ངོས་སྤྱི་བཤད།';

  @override
  String get actionRefresh => 'གསར་སྒྱུར།';

  @override
  String get helpSearchTooltip => 'Search Help & Settings';

  @override
  String dashboardOutOfStockCountLabel(int count) {
    return '$count ཚོང་ཟོག་ཟད་སོང་།';
  }

  @override
  String get dashboardRevenueCollectedLabel => 'བསྡུས་པའི་འབབ་འོང་།';

  @override
  String get dashboardOutstandingLabel => 'ཐེབས་ཆག';

  @override
  String dashboardOverdueCountLabel(int count) {
    return '$count དུས་ཚོད་འགལ།';
  }

  @override
  String get dashboardRecentInvoicesTitle => 'ད་ལྟའི་ཡིག་ཆ།';

  @override
  String get dashboardLastFiveInvoicesLabel => 'མཐའ་མའི་ཡིག་ཆ 5';

  @override
  String get dashboardColDocumentNo => 'ཡིག་ཆའི་ཨང་།';

  @override
  String get dashboardColType => 'རིགས།';

  @override
  String get dashboardNoInvoicesYetTitle => 'ད་དུང་ཁྲལ་ཤོག་མེད།';

  @override
  String get dashboardNoInvoicesYetSubtitle =>
      'འདིར་མཐོང་ཆེད་ཁྱེད་ཀྱི་ཁྲལ་ཤོག་དང་པོ་བཟོས་རོགས།';

  @override
  String get actionView => 'ལྟ་བ།';

  @override
  String get actionEdit => 'ཞུ་དག';

  @override
  String get actionDuplicate => 'འདྲ་བཤུས།';

  @override
  String get actionPdfPreview => 'PDF སྔོན་ལྟ།';

  @override
  String get actionDownloadPdf => 'PDF ཕབ་ལེན།';

  @override
  String get actionPrint => 'པར་སྐྲུན།';

  @override
  String get actionPayment => 'འཇལ་བ།';

  @override
  String get actionDelete => 'བསུབ།';

  @override
  String get actionRecordPayment => 'འཇལ་བ་ཐོ་འགོད།';

  @override
  String dashboardDueDateLabel(String date) {
    return 'དུས་ཚོད: $date';
  }

  @override
  String get labelInvoice => 'ཁྲལ་ཤོག';

  @override
  String get labelQuotation => 'རིན་གྲངས།';

  @override
  String get labelReceipt => 'ལག་ཁྱེར།';

  @override
  String get labelDeliveryNote => 'སྐྱེལ་འདྲེན་ཡིག་ཆ།';

  @override
  String get deliveryNoteAgainstInvoiceLabel => 'ཐོ་ཁྲ་ # ལ་བརྟེན།';

  @override
  String get deliveryNoteTitleChallanLabel => 'སྐྱེལ་འདྲེན་ཆ་ལན།';

  @override
  String get createInvoiceDeliveryNoteTitleLabel =>
      'སྐྱེལ་འདྲེན་ཡིག་ཆའི་ཁ་བྱང་།';

  @override
  String get invoiceSettingsDefaultDeliveryNoteTitleLabel =>
      'སྐྱེལ་འདྲེན་ཡིག་ཆའི་སྔོན་སྒྲིག་ཁ་བྱང་།';

  @override
  String get invoiceSettingsDeliveryNoteLayoutLabel =>
      'སྐྱེལ་འདྲེན་ཡིག་ཆའི་བཀོད་པ།';

  @override
  String get deliveryNoteLayoutSameAsInvoice =>
      'ཐོ་ཁྲ་དང་འདྲ་བ། (རིན་གོང་བཅས།)';

  @override
  String get deliveryNoteLayoutSimpleChallan =>
      'སྐྱེལ་འདྲེན་ཆ་ལན་སྟབས་བདེ། (རིན་ཐང་བཅས། GST)';

  @override
  String get deliveryNoteLayoutChallanNoPrices =>
      'སྐྱེལ་འདྲེན་ཆ་ལན་སྟབས་བདེ། (རིན་གོང་མེད།)';

  @override
  String get navDeliveryNotes => 'སྐྱེལ་འདྲེན་ཡིག་ཆ།';

  @override
  String get deliveryNoteStatusOpen => 'ཁ་ཕྱེ་ཡོད།';

  @override
  String get deliveryNoteStatusDelivered => 'སྐྱེལ་ཟིན།';

  @override
  String get deliveryNoteStatusCancelled => 'མེད་པར་བཟོས།';

  @override
  String get deliveryNoteStatusInvoiced => 'ཐོ་ཁྲ་བཟོས་ཟིན།';

  @override
  String get deliveryNoteMarkDeliveredAction => 'སྐྱེལ་ཟིན་པར་རྟགས་རྒྱག';

  @override
  String get deliveryNoteCancelAction => 'སྐྱེལ་འདྲེན་ཡིག་ཆ་མེད་པར་བཟོ།';

  @override
  String get deliveryNoteHideCancelledLabel =>
      'མེད་པར་བཟོས་པའི་སྐྱེལ་འདྲེན་ཡིག་ཆ་སྦས།';

  @override
  String deliveryNoteCancelConfirmBody(String number) {
    return 'སྐྱེལ་འདྲེན་ཡིག་ཆ་ #$number མེད་པར་བཟོ་འམ། ཕྱིར་ལྡོག་བྱེད་མི་ཐུབ། ཉོ་ཚོང་གསོག་ཉར་མི་འགྱུར།';
  }

  @override
  String deliveryNoteRestoreBlocked(String number) {
    return 'སྐྱེལ་འདྲེན་ཡིག་ཆ་ #$number སྙིགས་སྣོད་དུ་གནས་ངེས། དེའི་ཐོ་ཁྲ་མེད་པར་བཟོས་ཡོད་པའམ་སྙིགས་སྣོད་དུ་ཡོད། ཡང་ན་སྐྱེལ་འདྲེན་ཡིག་ཆ་གཞན་ཞིག་ཡོད།';
  }

  @override
  String get deliveryNoteCreateAction => 'སྐྱེལ་འདྲེན་ཡིག་ཆ་བཟོ།';

  @override
  String deliveryNoteBadge(String number) {
    return 'DC #$number';
  }

  @override
  String deliveryNoteBlocksInvoiceMessage(String invoice, String note) {
    return 'ཐོ་ཁྲ་ #$invoice ལ་སྐྱེལ་འདྲེན་ཡིག་ཆ་ #$note ཡོད། སྔོན་ལ་སྐྱེལ་འདྲེན་ཡིག་ཆ་མེད་པར་བཟོས།';
  }

  @override
  String deliveryNoteAlreadyExists(String invoice, String note) {
    return 'ཐོ་ཁྲ་ #$invoice ལ་སྐྱེལ་འདྲེན་ཡིག་ཆ་ #$note ཡོད་ཟིན།';
  }

  @override
  String dashboardWelcomeBackMessage(String username) {
    return 'ཡང་བསུ་བ, $username';
  }

  @override
  String get dashboardBusinessGlanceSubtitle =>
      'འདིར་ཁྱེད་ཀྱི་ཚོང་ལས་ཀྱི་མཐོང་ཆུང་ཡོད།';

  @override
  String get dashboardDueSoonTitle => 'མགྱོགས་པོར་དུས་ཚོད།';

  @override
  String dashboardInvoiceCountLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ཁྲལ་ཤོག $count',
    );
    return '$_temp0';
  }

  @override
  String get dashboardTodayTomorrowLabel => 'དེ་རིང་དང་སང་ཉིན།';

  @override
  String get dashboardDueTodayBadge => 'དེ་རིང་དུས་ཚོད།';

  @override
  String get dashboardDueTomorrowBadge => 'སང་ཉིན་དུས་ཚོད།';

  @override
  String get dashboardOverdueSectionTitle => 'དུས་ཚོད་འགལ།';

  @override
  String get dashboardOldestFirstLabel => 'རྙིང་ཤོས་དང་པོ།';

  @override
  String dashboardDaysOverdueLabel(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'ཉིན་ $days དུས་ཚོད་འགལ',
    );
    return '$_temp0';
  }

  @override
  String get dashboardNewStockQuantityLabel => 'ཚོང་ཟོག་གྲངས་གསར་པ།';

  @override
  String get actionUpdate => 'གསར་སྒྱུར།';

  @override
  String get labelService => 'ཞབས་ཞུ།';

  @override
  String get labelProduct => 'ཐོན་རྫས།';

  @override
  String dashboardStockLabel(num count) {
    return 'ཚོང་ཟོག: $count';
  }

  @override
  String get actionUpdateStock => 'ཚོང་ཟོག་གསར་སྒྱུར།';

  @override
  String get paymentStatusPaid => 'འཇལ་ཟིན།';

  @override
  String get paymentStatusPartial => 'ཆ་ཤས།';

  @override
  String get paymentStatusUnpaid => 'མ་འཇལ།';

  @override
  String get dashboardDuplicateInvoiceTitle => 'ཁྲལ་ཤོག་འདྲ་བཤུས།';

  @override
  String dashboardDuplicateInvoiceBody(String number, String customerName) {
    return 'ཁྲལ་ཤོག #$number\n($customerName) གི་འདྲ་བཤུས་འདི་ལྟར་བཟོ་རོགས:';
  }

  @override
  String get dashboardDeleteInvoiceTitle => 'ཁྲལ_ཤོག་བསུབ།';

  @override
  String dashboardDeleteInvoiceBody(String number) {
    return 'ཁྱེད་ཀྱིས་ཁྲལ་ཤོག #$number བསུབ་ངེས་སམ? འདི་སླར་ལོག་མི་ཐུབ།';
  }

  @override
  String get dashboardLayoutTooltip => 'ཚོད་ལྟའི་ངོས་བཀོད་པ།';

  @override
  String get dashboardLayoutDefaultTitle => 'སྔར་སྒྲིག';

  @override
  String get dashboardLayoutDefaultSubtitle => 'ཐོག་མའི་བཀོད་པ།';

  @override
  String get dashboardLayoutClassicSubtitle => 'རི་མོ + KPI';

  @override
  String get dashboardLayoutBentoTitle => 'Bento';

  @override
  String get dashboardLayoutBentoSubtitle => 'གཙོ་བོའི་རི་མོ + ཤོག་གྲངས།';

  @override
  String get dashboardLayoutSimpleTitle => 'འཕྲིན་ཕྲན་ཡང་ཡང་།';

  @override
  String get dashboardLayoutSimpleSubtitle => 'ཐོ་གཞུང་གསལ་པོ།';

  @override
  String get dashboardTotalInvoicesLabel => 'ཁྲལ་ཤོག་བསྡོམས།';

  @override
  String get dashboardRevenueLast6MonthsTitle => 'འབབ་འོང་ — ཟླ་བ 6 སྔོན་མ།';

  @override
  String get dashboardNoPaymentDataYetLabel => 'ད་དུང་འཇལ་གནས་ཚུལ་མེད།';

  @override
  String get dashboardFinancialOverviewTitle => 'དངུལ_དོན་སྤྱི་བཤད།';

  @override
  String get dashboardCollectedLabel => 'བསྡུས་པ།';

  @override
  String dashboardInvoiceCountOverdueLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ཁྲལ་ཤོག $count དུས་ཚོད་འགལ',
    );
    return '$_temp0';
  }

  @override
  String dashboardLastNLabel(int n) {
    return 'མཐའ་མའི $n';
  }

  @override
  String get labelCustomer => 'ཉོ་མཁན།';

  @override
  String get labelAmount => 'གྲངས་འབོར།';

  @override
  String get dashboardZeroLeftLabel => '0 ལྷག';

  @override
  String get labelStock => 'ཚོང་ཟོག';

  @override
  String get actionPay => 'འཇལ།';

  @override
  String get dashboardQuickActionsTitle => 'མགྱོགས་བྱ།';

  @override
  String get dashboardPdfActionsTooltip => 'PDF བྱ་བ།';

  @override
  String get dashboardActionsTooltip => 'བྱ་བ།';

  @override
  String get dashboardTopCustomersTitle => 'ཉོ་མཁན་གཙོ་བོ།';

  @override
  String get dashboardTopProductsTitle => 'ཐོན་རྫས་གཙོ་བོ།';

  @override
  String dashboardUnitsLabel(String qty) {
    return 'ཆ $qty';
  }

  @override
  String get dashboardBetaBadge => 'BETA';

  @override
  String get dashboardOutOfStockSectionTitle => 'ཚོང་ཟོག་ཟད་སོང་།';

  @override
  String dashboardItemCountLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ཅ་ལག $count',
    );
    return '$_temp0';
  }

  @override
  String get dashboardTapToRestockLabel => 'བསྐྱར་གསོག་ཆེད་མནན་རོགས།';

  @override
  String get createInvoiceUnsavedChangesTitle => 'མ་ཉར་བའི་བཟོ་བཅོས།';

  @override
  String get createInvoiceUnsavedChangesMessage =>
      'ཁྲལ་ཤོག་འདིར་མ་ཉར་བའི་བཟོ་བཅོས་ཡོད། ཕྱིར་འཐོན་སྔོན་ལ་ཉར་ཚགས་བྱེད་དམ།';

  @override
  String get createInvoiceKeepEditingButton => 'བཟོ་བཅོས་མུ་མཐུད།';

  @override
  String get actionDiscard => 'སྤོང་བ།';

  @override
  String createInvoiceErrorLoadingDataMessage(String e) {
    return 'གྲངས་སྙིགས་འདྲེན་འཛུགས་ནོར་འཁྲུལ།: $e';
  }

  @override
  String get createInvoiceInsufficientStockTitle => 'ཉར་ཚགས་མི་འདང་བ།';

  @override
  String createInvoiceInsufficientStockMessage(num stock, double qty) {
    return 'ཆ་ཚང $stock ཙམ་ཞིག་ཡོད། ཡིན་ནའང $qty སྤར་རམ།';
  }

  @override
  String get createInvoiceAddAnywayButton => 'ཡིན་ནའང་སྤར།';

  @override
  String get createInvoiceOutOfStockTitle => 'ཉར་ཚགས་ཟད་པ།';

  @override
  String createInvoiceOutOfStockMessage(String name) {
    return '$name ཉར་ཚགས་ཟད་སོང་། ཡིན་ནའང་སྤར་རམ།';
  }

  @override
  String get createInvoiceUnlimitedStockLabel => 'ཚད་མེད་ཉར་ཚགས།';

  @override
  String createInvoiceAvailableStockLabel(num stock) {
    return 'ཉར་ཚགས་ཡོད་པ: $stock';
  }

  @override
  String get fieldDiscountLabel => 'ཐོ་ཆད།';

  @override
  String get fieldUnitPriceOverrideLabel => 'ཆ་རེའི་རིན་གོང་ (སྐྱོན་བཅོས)';

  @override
  String get fieldExtraCostLabel => 'ཐོབ་འོས་གོང་ཚད་ (འདེམས་ཐང་)';

  @override
  String get fieldInsertAtPositionLabel => 'གནས་ས་འདིར་སྣོན།';

  @override
  String get actionAdd => 'སྣོན་པ།';

  @override
  String get createInvoiceProductAlreadyAddedMessage =>
      'ཐོན་རྫས་འདི་སྔོན་ནས་སྣོན་ཟིན།';

  @override
  String get createInvoiceCustomerNameRequiredMessage =>
      'ཉོ་མཁན་གྱི་མིང་གནང་རོགས།';

  @override
  String get createInvoiceAtLeastOneItemRequiredMessage =>
      'ཉུང་མཐར་རྫས་གཅིག་སྣོན་རོགས།';

  @override
  String createInvoiceCreatedSuccessMessage(String invoiceTypeLabel) {
    return '$invoiceTypeLabel ལེགས་འགྲུབ་བྱུང་།';
  }

  @override
  String createInvoiceErrorCreatingMessage(String e) {
    return 'ཁྲལ་ཤོག་བཟོ་བར་ནོར་འཁྲུལ།: $e';
  }

  @override
  String get createInvoiceEditItemTitle => 'རྫས་བཟོ་བཅོས།';

  @override
  String get createInvoiceCustomItemTitle => 'རང་བཟོའི་རྫས།';

  @override
  String get fieldItemNameLabel => 'རྫས་མིང་།';

  @override
  String get fieldAliasForPdfLabel => 'མིང་གཞན་ (PDF ལ)';

  @override
  String get fieldUnitPriceLabel => 'ཆ་རེའི་རིན་གོང་།';

  @override
  String get fieldRateLabel => 'ཚད་གཞི།';

  @override
  String get fieldTaxRateLabel => 'ཁྲལ་ཚད (%)';

  @override
  String get fieldPriceIncludesTaxLabel => 'རིན་གོང་ནང་ཁྲལ་ཚུད།';

  @override
  String get createInvoicePhoneAlreadyInUseTitle =>
      'ཁ་པར་གྲངས་ཀ་སྔར་ནས་བེད་སྤྱོད་བྱེད་བཞིན་པ།';

  @override
  String createInvoicePhoneAlreadyInUseMessage(String ownerName) {
    return 'ཁ་པར་གྲངས་ཀ་འདི \"$ownerName\" གི་ཡིན།\n\nམི་གཞན་ལ་ཡོད་པའི་ཁ་པར་གྲངས་ཀས་ཉོ་མཁན་འདི་ཉར་ཚགས་མི་ཐུབ།';
  }

  @override
  String get actionOk => 'འགྲིགས།';

  @override
  String get createInvoiceCustomerNameRequiredBeforeSavingMessage =>
      'ཉར་ཚགས་སྔོན་ལ་ཉོ་མཁན་གྱི་མིང་འཇུག་རོགས།';

  @override
  String get createInvoicePhoneChangedTitle => 'ཁ་པར་གྲངས་ཀ་བརྗེས་སོང་།';

  @override
  String createInvoicePhoneChangedMessage(String name) {
    return '\"$name\" གི་ཁ་པར་གྲངས་ཀ་བརྗེས་སོང་།\n\nཡོད་བཞིན་པའི་ཐོ་གཞུང་གསར་བཅོས་བྱེད་དམ། ཡང་ན་གྲངས་སྙིགས་འདི་ཉོ་མཁན་གསར་པར་ཉར་ཚགས་བྱེད་དམ།';
  }

  @override
  String get createInvoiceSaveAsNewButton => 'གསར་པར་ཉར་ཚགས།';

  @override
  String get createInvoiceUpdateExistingButton => 'ཡོད་བཞིན་པ་གསར་བཅོས།';

  @override
  String createInvoiceCustomerUpdatedMessage(String name) {
    return '$name ཉོ་མཁན་ཐོ་གཞུང་ནང་གསར་བཅོས་བྱས།';
  }

  @override
  String get createInvoiceCustomerAlreadyExistsTitle => 'ཉོ་མཁན་སྔོན་ནས་ཡོད།';

  @override
  String createInvoiceCustomerAlreadyExistsMessage(String name) {
    return '\"$name\" ཁ་པར་གྲངས་ཀ་འདིས་སྔོན་ནས་ཉར་ཚགས་ཟིན།\n\nཡོད་བཞིན་པའི་ཞིབ་ཕྲ་བེད་སྤྱོད་བྱེད་དམ། ཡང་ན་ད་ལྟའི་གྲངས་སྙིགས་ཀྱིས་ཐོ་གཞུང་གསར་བཅོས་བྱེད་དམ།';
  }

  @override
  String get createInvoiceUseExistingButton => 'ཡོད་བཞིན་པ་བེད་སྤྱོད།';

  @override
  String createInvoiceUsingExistingCustomerMessage(String name) {
    return 'ཡོད་བཞིན་པའི་ཉོ་མཁན \"$name\" བེད་སྤྱོད་བྱེད་བཞིན།';
  }

  @override
  String createInvoiceCustomerSavedMessage(String name) {
    return '$name ཉོ་མཁན་ཐོ་གཞུང་ནང་ཉར་ཚགས་བྱས།';
  }

  @override
  String get createInvoiceCustomerRecordGoneMessage =>
      'ཉོ་མཁན་གྱི་ཐོ་གཞུང་མི་གནས།';

  @override
  String get createInvoiceCustomerRefreshedMessage =>
      'ཉོ་མཁན་ཞིབ་ཕྲ་གསར་བཅོས་བྱས།';

  @override
  String get fieldLabelLabel => 'བརྡ་མིང་།';

  @override
  String get hintLabelExample => 'དཔེར་ན་འཁྱེར་འགྲེམས།';

  @override
  String get tooltipRemove => 'འདོར་བ།';

  @override
  String get createInvoiceAddRowButton => 'ཐིག་གྲངས་སྣོན།';

  @override
  String get fieldDiscountPerUnitLabel => 'ཆ་རེའི་ཐོ་ཆད།';

  @override
  String get createInvoiceDiscountPerUnitFormulaOn =>
      '(རིན་གོང − ཐོ་ཆད) × གྲངས་ཚད';

  @override
  String get createInvoiceDiscountPerUnitFormulaOff =>
      '(རིན་གོང × གྲངས་ཚད) − ཐོ་ཆད';

  @override
  String get createInvoicePrevBalanceShortLabel => 'སྔོན་ལྷག';

  @override
  String get createInvoicePreviousBalanceDueLabel => 'སྔོན་གྱི་ཁེ་ལྷག';

  @override
  String get createInvoicePaymentSectionLabel => 'དངུལ་སྤྲོད།';

  @override
  String get createInvoiceBalanceDueLabel => 'ལྷག་མའི་བུ་ལོན།';

  @override
  String createInvoicePaymentNotRecordedMessage(String error) {
    return 'ཐོ་ཡིག་ཉར་ཚགས་བྱས་ཟིན། འོན་ཀྱང་དངུལ་སྤྲོད་ཐོ་འགོད་མ་བྱུང་། $error། ཐོ་ཡིག་ཐོ་གཞུང་ནས་སྣོན་རོགས།';
  }

  @override
  String createInvoiceSavedEarlierMessage(String number) {
    return '$number སྔོན་གྱི་ཚོད་ལྟ་ནས་ཉར་ཚགས་བྱས་ཟིན། (ལན་མ་ཐོབ་གོང་འབྲེལ་མཐུད་ཆད་པ།) དེའི་རྗེས་ཀྱི་བཟོ་བཅོས་ཉར་ཚགས་མ་བྱུང་། དེ་དག་སྣོན་པར་རྩོམ་སྒྲིག་བྱོས།';
  }

  @override
  String get createInvoiceDueShortLabel => 'འབབ།';

  @override
  String get createInvoiceTotalDueLabel => 'འབབ་ཆ་ཚང་།';

  @override
  String createInvoiceUpdatedSuccessMessage(String invoiceTypeLabel) {
    return '$invoiceTypeLabel ལེགས་གསར་བཅོས་བྱུང་།';
  }

  @override
  String createInvoiceTotalBelowPaidMessage(String paid) {
    return 'བསྡོམས་གསར་པ་དེ་སྔོན་ལ་སྤྲད་ཟིན་པའི་ $paid ལས་ཉུང་། སྔོན་ལ་སྤྲོད་ཆད་སྤྱོད་ནང་སྤྲོད་ཆད་སུབ་པའམ། བསྡོམས་དེ་དངུལ་འབོར་དེ་དང་མཉམ་པའམ་མང་བ་ཉར་རོགས།';
  }

  @override
  String createInvoiceErrorUpdatingMessage(String e) {
    return 'ཁྲལ་ཤོག་གསར་བཅོས་བྱེད་པར་ནོར་འཁྲུལ།: $e';
  }

  @override
  String createInvoiceCreatedHeadline(String invoiceTypeLabel) {
    return '$invoiceTypeLabel ལེགས་འགྲུབ་བྱུང་།';
  }

  @override
  String createInvoiceIdLabel(String invoiceTypeLabel, String invoiceNumber) {
    return '$invoiceTypeLabel ཨང་གྲངས: $invoiceNumber';
  }

  @override
  String get createInvoiceViewDetailsLabel => 'ཞིབ་ཕྲ་ལྟ་བ།';

  @override
  String get createInvoicePreviewPdfLabel => 'PDF སྔོན་ལྟ།';

  @override
  String get createInvoicePreviewPdfTooltip =>
      'PDF སྔོན་ལྟ (མགྱོགས་ལམ: Ctrl+o)';

  @override
  String get createInvoicePrintPdfLabel => 'PDF པར་སྐྲུན།';

  @override
  String get createInvoicePrintPdfTooltip => 'PDF པར་སྐྲུན (མགྱོགས་ལམ: Ctrl+p)';

  @override
  String get actionDismiss => 'ཁེགས་བཀོག';

  @override
  String get createInvoiceCreateNewInvoiceButton =>
      'ཁྲལ་ཤོག་གསར་པ་བཟོ (མགྱོགས་ལམ: Ctrl+q)';

  @override
  String createInvoiceAppBarTitle(String invoiceTypeLabel) {
    return '$invoiceTypeLabel གསར་པ་བཟོ།';
  }

  @override
  String get commonLoadingDataMessage => 'གྲངས་སྙིགས་འདྲེན་འཛུགས་བྱེད་བཞིན...';

  @override
  String get createInvoiceAddItemBeforeCreatingMessage =>
      'ཁྲལ་ཤོག་བཟོ་བའི་སྔོན་ལ་ཉུང་མཐར་རྫས་གཅིག་སྣོན་རོགས།';

  @override
  String createInvoiceCreatedTitleShort(String invoiceTypeLabel) {
    return '$invoiceTypeLabel བཟོས་ཟིན།';
  }

  @override
  String createInvoiceEditTitle(String invoiceTypeLabel) {
    return '$invoiceTypeLabel བཟོ་བཅོས།';
  }

  @override
  String createInvoiceDuplicateAsTitle(String invoiceTypeLabel) {
    return '$invoiceTypeLabel ལྟར་འདྲ་བཤུས།';
  }

  @override
  String get createInvoiceNewShortLabel => 'གསར་པ།';

  @override
  String get createInvoiceNewInvoiceShortcutLabel =>
      'ཁྲལ་ཤོག་གསར་པ (མགྱོགས་ལམ: Ctrl+q)';

  @override
  String get createInvoiceSavingEllipsisLabel => 'ཉར་ཚགས་བྱེད་བཞིན...';

  @override
  String get createInvoiceSaveCustomerLabel => 'ཉོ་མཁན་ཉར་ཚགས།';

  @override
  String get createInvoiceSelectExistingCustomerButton =>
      'ཡོད་བཞིན་པ་ནས་འདེམས།';

  @override
  String get createInvoiceRefreshCustomerTooltip =>
      'ཉར་ཚགས་ཡོད་པའི་ཉོ་མཁན་ནས་གསར་བཅོས།';

  @override
  String get createInvoiceClearCustomerTooltip => 'ཉོ་མཁན་འདེམས་པ་གསལ་བཤིག';

  @override
  String get fieldCustomerNameRequiredLabel => 'ཉོ་མཁན་མིང་ *';

  @override
  String get fieldBusinessNameLabel => 'ཚོང་ལས་མིང་།';

  @override
  String get fieldPhoneLabel => 'ཁ་པར།';

  @override
  String get fieldGstinVatLabel => 'GSTIN / ཁྲལ་ཨང་།';

  @override
  String get fieldEmailLabel => 'གློག་འཕྲིན།';

  @override
  String get fieldAddressLabel => 'གནས་ཡུལ།';

  @override
  String get tooltipEditInLargerView => 'ཆེ་བའི་མཐོང་ཚུལ་ནང་བཟོ་བཅོས།';

  @override
  String get createInvoiceChooseCustomerTitle => 'ཉོ་མཁན་འདེམས་པ།';

  @override
  String get createInvoiceSearchCustomerLabel => 'ཉོ་མཁན་འཚོལ་བ།';

  @override
  String get createInvoiceNoCustomersFoundMessage => 'ཉོ་མཁན་མ་རྙེད།';

  @override
  String createInvoiceDetailsHeading(String invoiceTypeLabel) {
    return '$invoiceTypeLabel ཞིབ་ཕྲ།';
  }

  @override
  String get createInvoiceTypeFieldLabel => 'ཁྲལ་ཤོག་རིགས།';

  @override
  String get createInvoiceTypeLockedHelperText => 'བཟོས་རྗེས་རིགས་བརྗེ་མི་ཐུབ།';

  @override
  String get createInvoiceOrderDateLabel => 'མངགས་ཞུའི་ཚེས་གྲངས།';

  @override
  String get createInvoiceOrderTimeLabel => 'མངགས་ཞུའི་དུས་ཚོད།';

  @override
  String get createInvoiceDueDateLabel => 'འབབ་ཚེས།';

  @override
  String get createInvoiceGstTitleLabel => 'GST མགོ་མིང་།';

  @override
  String get createInvoiceTaxTitleLabel => 'ཁྲལ་མགོ་མིང་།';

  @override
  String get gstTitleTaxInvoiceLabel => 'ཁྲལ་ཤོག';

  @override
  String get gstTitleBillOfSupplyLabel => 'སྤྲོད་ཐོ།';

  @override
  String get gstTitleInvoiceCumBillLabel => 'ཁྲལ་ཤོག-སྤྲོད་ཐོ།';

  @override
  String get gstTitleCashBillLabel => 'Cash Bill';

  @override
  String get gstTitleCreditNoteLabel => 'སྐྱོན་བཅོས་ཐོ (ཡར)';

  @override
  String get gstTitleDebitNoteLabel => 'སྐྱོན་བཅོས་ཐོ (མར)';

  @override
  String get gstTitleRevisedInvoiceLabel => 'བཅོས་བསྒྱུར་ཁྲལ་ཤོག';

  @override
  String get createInvoiceSearchProductLabel =>
      'ཐོན་རྫས་ཡང་ན་ཞབས་ཞུ་འཚོལ་ཞིང་སྣོན (Ctrl+F)';

  @override
  String get createInvoiceCustomItemButton => 'རང་བཟོའི་རྫས (Ctrl+M)';

  @override
  String get createInvoiceNoProductsFoundMessage => 'ཐོན་རྫས་མ་རྙེད།';

  @override
  String createInvoiceItemAlreadyInProductListMessage(String name) {
    return '\"$name\" སྔོན་ནས་ཐོན་རྫས་ཐོ་གཞུང་ནང་ཡོད།';
  }

  @override
  String createInvoiceProductSavedMessage(String name) {
    return '$name ཐོན་རྫས་ཐོ་གཞུང་ནང་ཉར་ཚགས་བྱས།';
  }

  @override
  String get createInvoiceSaveToProductListTooltip =>
      'ཐོན་རྫས་ཐོ་གཞུང་ནང་ཉར་ཚགས།';

  @override
  String get tooltipEditItem => 'རྫས་བཟོ་བཅོས།';

  @override
  String get tooltipRemoveItem => 'རྫས་འདོར་བ།';

  @override
  String get createInvoiceNoItemsAddedMessage => 'ད་བར་རྫས་སྣོན་མེད།';

  @override
  String get createInvoiceSearchHintMessage =>
      'འོག་ཏུ་འཚོལ་ཞིབ་བྱེད་ཡང་ན Ctrl+F མནན་རོགས།';

  @override
  String get createInvoiceDiscountFieldLabel => 'ཁྲལ་ཤོག་ཐོ་ཆད།';

  @override
  String get discountTypeAmountShortLabel => 'གྲངས།';

  @override
  String get createInvoiceNotesOptionalLabel => 'ཟིན་བྲིས (འདེམས་ཐང་)';

  @override
  String get createInvoiceNotesHint =>
      'འཇལ་བའི་ཆ་རྐྱེན, ཐུགས་རྗེ་ཆེའི་འབྲི་ཤོག…';

  @override
  String get createInvoiceNotesTitle => 'ཟིན་བྲིས།';

  @override
  String get createInvoicePrivateNotesLabel =>
      'Private notes (only visible to you)';

  @override
  String get createInvoicePrivateNotesHint =>
      'Never printed on the invoice or receipt';

  @override
  String get invoiceDetailsPrivateNotesTitle => 'Private notes';

  @override
  String get invoiceCsvColumnsDialogTitle => 'Choose CSV columns';

  @override
  String get invoiceCsvColumnsSelectAll => 'Select all';

  @override
  String get invoiceCsvColumnsPrivateHint =>
      'Only visible to you — leave off when sharing the file';

  @override
  String get attachmentsTitle => 'Attachments';

  @override
  String get backupPhotosNote =>
      'Database backups include invoice photos. JSON exports contain data only — photos are not included.';

  @override
  String get pdfSettingsAttachmentLayoutLabel => 'Attachment photos layout';

  @override
  String get pdfSettingsAttachmentLayoutGrid => 'Grid';

  @override
  String get pdfSettingsAttachmentLayoutList => 'List';

  @override
  String get pdfSettingsAttachmentLayoutHelpText =>
      'How customer photos print on the Attachments page. List shows one photo per row with its caption.';

  @override
  String attachmentsTabCustomer(int count, int limit) {
    return 'Customer ($count/$limit)';
  }

  @override
  String attachmentsTabPrivate(int count) {
    return 'Private ($count)';
  }

  @override
  String get attachmentsCustomerSubtitle => 'Shown on the invoice PDF';

  @override
  String get attachmentsPrivateSubtitle =>
      'Only visible to you — never on the invoice';

  @override
  String get attachmentsEmptyHint => 'No photos yet — tap + to add';

  @override
  String get attachmentsAddTitle => 'Add photos';

  @override
  String get attachmentsAddAsLabel => 'Add as';

  @override
  String get attachmentsAddAsCustomer => 'Shown to customer';

  @override
  String get attachmentsAddAsPrivate => 'Private';

  @override
  String attachmentsCustomerFullHint(int limit) {
    return '$limit/$limit full';
  }

  @override
  String get attachmentsTakePhoto => 'Take photo';

  @override
  String get attachmentsChooseGallery => 'Choose from gallery';

  @override
  String get attachmentsChooseFiles => 'Choose files';

  @override
  String get attachmentsCaptionHint => 'Add caption';

  @override
  String get attachmentsMoveToPrivate => 'Move to Private';

  @override
  String get attachmentsMoveToCustomer => 'Move to Customer';

  @override
  String get attachmentsMoveLeft => 'Move left';

  @override
  String get attachmentsMoveRight => 'Move right';

  @override
  String get attachmentsDeleteTitle => 'Delete this photo?';

  @override
  String attachmentsLimitReachedMessage(int limit, int skipped) {
    return 'Only $limit customer photos allowed — $skipped not added';
  }

  @override
  String get attachmentsDiscardTitle => 'Discard attachment changes?';

  @override
  String get attachmentsDiscardBody =>
      'Photos added, removed or edited here will be lost.';

  @override
  String get attachmentsMissingFile => 'File missing';

  @override
  String attachmentsSaveFailedMessage(String error) {
    return 'Couldn\'t save attachments: $error';
  }

  @override
  String attachmentsSummary(int publicCount, int privateCount) {
    return '$publicCount customer · $privateCount private';
  }

  @override
  String get attachmentsNone => 'No photos';

  @override
  String get attachmentsManage => 'Manage';

  @override
  String get attachmentsDone => 'Done';

  @override
  String attachmentsMenuLabel(int count) {
    return 'Attachments ($count)';
  }

  @override
  String get createInvoiceHideNumberInPdfLabel =>
      'PDF ནང་ཁྲལ་ཤོག་ཨང་གྲངས་སྦེད།';

  @override
  String get createInvoiceCustomNumberLabel => 'རང་བཟོའི་ཨང་གྲངས (འདེམས་ཐང་)';

  @override
  String get createInvoiceCustomNumberHint =>
      'དཔེར་ན QUO-2026-014 — དེའི་ཚབ་ཏུ PDF ནང་སྟོན།';

  @override
  String get createInvoiceEnableTaxLabel => 'ཁྲལ་ལྕོགས་ཅན་བཟོ།';

  @override
  String get createInvoiceGlobalRateTooltip => 'སྤྱི་ཡོངས་ཚད་གཞི།';

  @override
  String get createInvoicePerItemRateTooltip => 'རྫས་རེའི་ཚད་གཞི།';

  @override
  String get createInvoiceDefaultTaxRateLabel => 'སྔར་སྒྲིག་ཁྲལ་ཚད།';

  @override
  String get createInvoiceTaxRateFromProductMessage =>
      'ཐོན་རྫས་སོ་སོའི་ཁྲལ་ཚད།';

  @override
  String get createInvoiceInterStateLabel => 'Interstate supply (IGST)';

  @override
  String get createInvoicePaymentUpiAccountLabel => 'འཇལ་བའི UPI རྩིས་ཐོ།';

  @override
  String get commonNoneLabel => 'གང་ཡང་མེད།';

  @override
  String get createInvoiceBankAccountLabel => 'དངུལ་ཁང་རྩིས་ཐོ།';

  @override
  String get fieldSubtotalLabel => 'ཡན་ལག་བསྡོམས།';

  @override
  String get createInvoiceDiscountColonLabel => 'ཐོ་ཆད:';

  @override
  String get fieldTaxLabel => 'ཁྲལ།';

  @override
  String get createInvoiceExtraCostFallbackLabel => 'ཐོབ་འོས་གོང་ཚད།';

  @override
  String createInvoiceDiscountPercentLabel(String toStringAsFixed) {
    return 'ཁྲལ་ཤོག་ཐོ་ཆད ($toStringAsFixed%):';
  }

  @override
  String get createInvoiceInvoiceDiscountColonLabel => 'ཁྲལ་ཤོག་ཐོ་ཆད:';

  @override
  String get fieldTotalLabel => 'བསྡོམས།';

  @override
  String get createInvoicePreviewLabel => 'སྔོན་ལྟ།';

  @override
  String get createInvoicePreviewTooltip => 'སྔོན་ལྟ (མགྱོགས་ལམ: Ctrl+o)';

  @override
  String get createInvoiceDownloadLabel => 'ཕབ་ལེན།';

  @override
  String get createInvoicePrintTooltip => 'པར་སྐྲུན (མགྱོགས་ལམ: Ctrl+p)';

  @override
  String get fieldUnitOverrideLabel => 'ཆ་ཤས (སྐྱོན་བཅོས)';

  @override
  String get commonCustomEllipsisLabel => 'རང་བཟོ…';

  @override
  String get fieldCustomUnitLabel => 'རང་བཟོའི་ཆ་ཤས།';

  @override
  String get invoiceMgmtMoveToTrashTitle => 'ཕྱགས་སྣོད་དུ་སྤོ།';

  @override
  String invoiceMgmtMoveToTrashBody(String number) {
    return 'ཁྲལ་ཤོག་ #$number ཕྱགས་སྣོད་དུ་སྤོ་དགོས་སམ།';
  }

  @override
  String get invoiceMgmtMovedToTrashMessage => 'ཁྲལ་ཤོག་ཕྱགས་སྣོད་དུ་སྤོས་ཟིན།';

  @override
  String invoiceMgmtFailedToLoadMessage(String error) {
    return 'ཁྲལ་ཤོག་ཁྲིད་མི་ཐུབ: $error';
  }

  @override
  String invoiceMgmtExportToCsvTitle(String type) {
    return '$type CSV ལ་འདོན་སྤེལ།';
  }

  @override
  String get invoiceMgmtExportAllRecordsLabel => 'ཟིན་ཐོ་ཡོངས་རྫོགས་འདོན་སྤེལ།';

  @override
  String get invoiceMgmtFilterByDateRangeLabel =>
      'ཡང་ན་ཚེས་གྲངས་ཁྱོན་ལས་འདེམས་སྒྲུག';

  @override
  String get invoiceMgmtFromDateLabel => 'འགོ་ཚེས།';

  @override
  String get invoiceMgmtToDateLabel => 'མཐའ་ཚེས།';

  @override
  String get invoiceMgmtDateRangeInvalidMessage =>
      'མཐའ་ཚེས་འགོ་ཚེས་ལས་རྗེས་སུ་དགོས།';

  @override
  String get actionExport => 'འདོན་སྤེལ།';

  @override
  String invoiceMgmtExportedRecordsMessage(int count, String path) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ཟིན་ཐོ་ $count ཐད་ $path ལ་འདོན་སྤེལ་ཟིན',
    );
    return '$_temp0';
  }

  @override
  String invoiceMgmtExportFailedMessage(String error) {
    return 'འདོན་སྤེལ་མི་ཐུབ: $error';
  }

  @override
  String invoiceMgmtBulkMoveToTrashBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ཁྲལ་ཤོག་ $count ཕྱགས་སྣོད་དུ་སྤོ་དགོས་སམ།',
    );
    return '$_temp0';
  }

  @override
  String invoiceMgmtBulkMovedToTrashMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ཁྲལ་ཤོག་ $count ཕྱགས་སྣོད་དུ་སྤོས་ཟིན།',
    );
    return '$_temp0';
  }

  @override
  String invoiceMgmtBulkDeleteFailedMessage(String error) {
    return 'ཚང་མར་སུབ་པ་མི་ཐུབ: $error';
  }

  @override
  String invoiceMgmtBulkExportedCsvMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ཁྲལ་ཤོག་ $count CSV ལ་འདོན་སྤེལ་ཟིན',
    );
    return '$_temp0';
  }

  @override
  String invoiceMgmtCsvExportFailedMessage(String error) {
    return 'CSV འདོན་སྤེལ་མི་ཐུབ: $error';
  }

  @override
  String get invoiceMgmtDownloadPdfsTitle => 'PDF ཕབ་ལེན།';

  @override
  String invoiceMgmtSavePdfsPromptMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'PDF $count ག་འདྲ་ཞིག་ཉར་འདོད་དམ།',
    );
    return '$_temp0';
  }

  @override
  String get invoiceMgmtSaveToFolderLabel => 'ཡིག་སྣོད་དུ་ཉར།';

  @override
  String get invoiceMgmtSaveAsZipLabel => 'ZIP སུ་ཉར།';

  @override
  String get invoiceMgmtChooseFolderDialogTitle =>
      'PDF ཉར་ས་ཡི་ཡིག་སྣོད་འདེམས།';

  @override
  String get invoiceMgmtSaveZipDialogTitle => 'ZIP ཡིག་ཆ་ཉར།';

  @override
  String get invoiceMgmtCreatingZipLabel => 'ZIP བཟོ་བཞིན་པ།';

  @override
  String get invoiceMgmtGeneratingPdfsLabel => 'PDF བཟོ་བཞིན་པ།';

  @override
  String invoiceMgmtProcessingPdfsMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'PDF $count སྤྲོད་བཞིན་པ...',
    );
    return '$_temp0';
  }

  @override
  String invoiceMgmtSavedToMessage(String path) {
    return '$path ལ་ཉར་ཟིན།';
  }

  @override
  String invoiceMgmtPdfExportFailedMessage(String error) {
    return 'PDF འདོན་སྤེལ་མི་ཐུབ: $error';
  }

  @override
  String get invoiceMgmtDownloadByFilterTitle => 'འདེམས་སྒྲུག་གིས་ PDF ཕབ་ལེན།';

  @override
  String get invoiceMgmtByDateLabel => 'ཚེས་གྲངས་ཀྱིས།';

  @override
  String get invoiceMgmtByInvoiceNumberLabel => 'ཁྲལ་ཤོག་གྲངས་ཀྱིས།';

  @override
  String get invoiceMgmtFromInvoiceNumberLabel => 'འགོ་ཁྲལ་ཤོག་ #';

  @override
  String get invoiceMgmtToInvoiceNumberLabel => 'མཐའ་ཁྲལ་ཤོག་ #';

  @override
  String get invoiceMgmtCheckCountLabel => 'གྲངས་ཀ་ཞིབ་བཤེར།';

  @override
  String invoiceMgmtInvoicesExceedLimitMessage(int count, int limit) {
    return 'ཁྲལ་ཤོག་ $count — ཚད་ $limit ལས་བརྒལ།';
  }

  @override
  String invoiceMgmtInvoicesMatchMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ཁྲལ་ཤོག་ $count མཐུན་པ།',
    );
    return '$_temp0';
  }

  @override
  String invoiceMgmtMaxPdfsPerDownloadMessage(int limit) {
    return 'རེ་རེར་ PDF མང་ཤོས་ $limit། འདེམས་སྒྲུག་ཆུང་དུ་བཟོས།';
  }

  @override
  String get invoiceMgmtNoInvoicesForFilterMessage =>
      'འདེམས་སྒྲུག་འདིར་ཁྲལ་ཤོག་མི་འདུག';

  @override
  String invoiceMgmtFilterExceedsLimitMessage(int count, int limit) {
    return 'འདེམས་སྒྲུག་གིས་ཁྲལ་ཤོག་ $count བྱུང་། མང་ཤོས་ $limit།';
  }

  @override
  String get invoiceMgmtFilterInvoicesTitle => 'ཁྲལ་ཤོག་འདེམས་སྒྲུག';

  @override
  String get invoiceMgmtHideFullyPaidLabel => 'ཁྲལ་ཤོག་ཚང་མར་སྤྲད་ཟིན་པ་སྦེད།';

  @override
  String get invoiceMgmtHideDeclinedLabel => 'ཁས་མི་ལེན་པའི་ཁྲལ་ཤོག་སྦེད།';

  @override
  String get invoiceMgmtPaymentStatusLabel => 'སྤྲོད་ཆད་གནས་བབ།';

  @override
  String get invoiceMgmtDueDateLabel => 'ཐག་ཆོད་ཚེས་གྲངས།';

  @override
  String get invoiceMgmtInvoiceDateRangeLabel => 'ཁྲལ་ཤོག་ཚེས་གྲངས་ཁྱོན།';

  @override
  String get invoiceMgmtInvoiceNumberRangeLabel => 'ཁྲལ་ཤོག་ # ཁྱོན།';

  @override
  String get invoiceMgmtFromHashLabel => 'འགོ་ #';

  @override
  String get invoiceMgmtToHashLabel => 'མཐའ་ #';

  @override
  String get actionReset => 'སླར་སྒྲིག';

  @override
  String get actionApply => 'སྤྱོད།';

  @override
  String get invoiceMgmtSortByTitle => 'གོ་རིམ་སྒྲིག';

  @override
  String get invoiceMgmtSearchHintMessage =>
      'ཁྲལ་ཤོག་ ID འམ་མཉོགས་མཁན་གྱི་མིང་གིས་འཚོལ...';

  @override
  String get invoiceMgmtFilterLabel => 'འདེམས་སྒྲུག';

  @override
  String get invoiceMgmtSortLabel => 'གོ་རིམ';

  @override
  String invoiceMgmtTotalPageStatusLabel(int total, int page, int totalPages) {
    return 'བསྡོམས: $total   ·   ཤོག་ངོས་ $page/$totalPages';
  }

  @override
  String invoiceMgmtSelectedCountLabel(int count) {
    return '$count འདེམས་ཟིན།';
  }

  @override
  String get invoiceMgmtDeselectLabel => 'འདེམས་མེད་བཟོ།';

  @override
  String get invoiceMgmtSelectPageLabel => 'ཤོག་ངོས་འདེམས།';

  @override
  String get invoiceMgmtMarkPaidLabel => 'སྤྲད་ཟིན་པའི་རྟགས།';

  @override
  String get invoiceMgmtCsvLabel => 'CSV';

  @override
  String get invoiceMgmtPdfsLabel => 'PDF';

  @override
  String get invoiceMgmtTrashLabel => 'ཕྱགས་སྣོད།';

  @override
  String get actionApplyPayment => 'སྤྲོད་ཆད་སྤྱོད།';

  @override
  String get invoiceMgmtMoreActionsTooltip => 'བྱ་བ་གཞན།';

  @override
  String get invoiceMgmtColSlNo => 'གྲངས།';

  @override
  String get invoiceMgmtColInvoiceCustomer => 'ཁྲལ་ཤོག་/མཉོགས་མཁན།';

  @override
  String get invoiceMgmtColTitle => 'མགོ་མིང་།';

  @override
  String get invoiceMgmtColDate => 'ཚེས་གྲངས།';

  @override
  String get invoiceMgmtColItems => 'རས་ཆས།';

  @override
  String get invoiceMgmtColStatus => 'གནས་བབ།';

  @override
  String get invoiceMgmtColOutstanding => 'ལྷག་ལུས།';

  @override
  String get invoiceMgmtColActions => 'བྱ་བ།';

  @override
  String get invoiceMgmtRowsPerPageLabel => 'ཤོག་ངོས་རེའི་ཐིག་གྲངས།';

  @override
  String get actionPrevious => 'སྔོན་མ།';

  @override
  String invoiceMgmtPageOfLabel(int page, int totalPages) {
    return 'ཤོག་ངོས་ $page / $totalPages';
  }

  @override
  String invoiceMgmtNoResultsForQueryMessage(String query) {
    return '\"$query\" ལ་འབྲས་བུ་མི་འདུག';
  }

  @override
  String invoiceMgmtNoFilteredTypeFoundMessage(String type) {
    return '$type མི་འདུག';
  }

  @override
  String invoiceMgmtCreateFirstTypeMessage(String type) {
    return 'འདིར་མཐོང་ཆེད་ $type དང་པོ་བཟོས།';
  }

  @override
  String get invoiceMgmtTryAdjustingFiltersMessage =>
      'འཚོལ་བ་འམ་འདེམས་སྒྲུག་བཟོ་བཅོས་གྱིས།';

  @override
  String get invoiceMgmtDownloadByRangeTooltip =>
      'ཚེས་གྲངས་འམ་ཁྲལ་ཤོག་ཁྱོན་གྱིས་ PDF ཕབ་ལེན།';

  @override
  String get invoiceMgmtExportAllCsvTooltip => 'ཡོངས་རྫོགས་ CSV ལ་འདོན་སྤེལ།';

  @override
  String get invoiceMgmtDownloadByRangeMenuLabel => 'ཁྱོན་གྱིས་ PDF ཕབ་ལེན།';

  @override
  String invoiceMgmtManagementTitle(String type) {
    return '$type དོ་དམ།';
  }

  @override
  String invoiceMgmtNewDocumentButton(String type) {
    return '$type གསར་བཟོ།';
  }

  @override
  String get invoiceMgmtConvertToInvoiceAction => 'ཁྲལ་ཤོག་ཏུ་བསྒྱུར།';

  @override
  String get invoiceMgmtConvertAgainTitle => 'ཡང་བསྐྱར་བསྒྱུར་རམ།';

  @override
  String invoiceMgmtConvertAgainBody(String number) {
    return 'འབོར་ཚད་ $number སྔོན་ནས་ཁྲལ་ཤོག་ཏུ་བསྒྱུར་ཟིན། དེ་ནས་ཁྲལ་ཤོག་གཞན་ཞིག་བཟོ་དགོས་སམ།';
  }

  @override
  String get invoiceMgmtMarkAsSent => 'བཏང་ཟིན་པར་རྟགས་རྒྱོབ།';

  @override
  String get invoiceMgmtMarkAsAccepted => 'ངོས་ལེན་བྱས་པར་རྟགས་རྒྱོབ།';

  @override
  String get invoiceMgmtMarkAsDeclined => 'ཁས་མི་ལེན་པར་རྟགས་རྒྱོབ།';

  @override
  String get quotationStatusDraft => 'ཟིན་བྲིས།';

  @override
  String get quotationStatusSent => 'བཏང་ཟིན།';

  @override
  String get quotationStatusAccepted => 'ངོས་ལེན་བྱས།';

  @override
  String get quotationStatusDeclined => 'ཁས་མ་བླངས།';

  @override
  String get quotationStatusConverted => 'བསྒྱུར་ཟིན།';

  @override
  String get invoiceMgmtDeclineInvoiceTitle => 'ཁྲལ་ཤོག་ཁས་མི་ལེན་ནམ།';

  @override
  String invoiceMgmtDeclineInvoiceBody(String number) {
    return 'འདིས་ #$number ཁས་མི་ལེན་པར་རྟགས་རྒྱོབ་ཡོང་། འདི་ལོག་སྟེ་བཟོ་མི་ཐུབ།';
  }

  @override
  String invoiceMgmtDeclineHasPaymentsMessage(String number) {
    return 'ཁྲལ་ཤོག་ #$number ལ་སྤྲོད་ཆད་ཐོ་འགོད་ཡོད། ཁས་མི་ལེན་གོང་ལ་སྤྲོད་ཆད་སྤྱོད་ནང་དེ་དག་སུབ་རོགས།';
  }

  @override
  String get invoiceMgmtDeclinedSuccessMessage =>
      'ཁྲལ་ཤོག་ཁས་མི་ལེན་པར་བརྟགས་ཟིན་པ་དང་ཅ་དངོས་སློག་ཟིན།';

  @override
  String get invoiceStatusDeclinedBadge => 'ཁས་མི་ལེན་པ།';

  @override
  String get createInvoiceConvertTitle => 'ཁྲལ་ཤོག་ཏུ་བསྒྱུར།';

  @override
  String createInvoiceConvertedSuccessMessage(String invoiceNumber) {
    return 'ཁྲལ་ཤོག་ #$invoiceNumber ཏུ་བསྒྱུར་ཟིན།';
  }

  @override
  String get createInvoiceTrashQuotationAction => 'འབོར་ཚད་གནས་སྤོ།';

  @override
  String get createInvoiceQuotationTrashedMessage =>
      'འབོར་ཚད་སྙིགས་སྣོད་དུ་སྤོས་ཟིན།';

  @override
  String get invoiceMgmtOverdueBadge => 'དུས་འགོར།';

  @override
  String get invoiceMgmtTodayBadge => 'དེ་རིང་།';

  @override
  String get invoiceMgmtTrashIsEmptyLabel => 'ཕྱགས་སྣོད་སྟོང་པ།';

  @override
  String get actionRestore => 'སླར་གསོ།';

  @override
  String get invoiceMgmtPermanentlyDeleteTitle => 'རྟག་ཏུ་སུབ།';

  @override
  String invoiceMgmtPermanentlyDeleteBody(String number) {
    return 'ཁྲལ་ཤོག་ #$number རྟག་ཏུ་སུབ་དགོས་སམ། འདི་ཕྱིར་ལོག་མི་ཐུབ།';
  }

  @override
  String get invoiceMgmtInvoiceRestoredMessage => 'ཁྲལ་ཤོག་སླར་གསོས་ཟིན།';

  @override
  String get invoiceMgmtAnyDateLabel => 'གང་རུང་།';

  @override
  String get invoiceMgmtStatusAllLabel => 'ཚང་མ།';

  @override
  String get invoiceMgmtDueAllLabel => 'ཐག་ཆོད་ཚང་མ།';

  @override
  String get invoiceMgmtDueTodayLabel => 'དེ་རིང་ཐག་ཆོད།';

  @override
  String get invoiceMgmtDueWeekLabel => 'བདུན་ཕྲག་འདིའི་ཐག་ཆོད།';

  @override
  String get invoiceMgmtDueMonthLabel => 'ཟླ་བ་འདིའི་ཐག་ཆོད།';

  @override
  String get invoiceMgmtSortRecentlyAdded => 'གསར་དུ་སྣོན་པ།';

  @override
  String get invoiceMgmtSortOldestAdded => 'སྔར་མོས་སྣོན་པ།';

  @override
  String get invoiceMgmtSortDateNewest => 'ཁྲལ་ཤོག་ཚེས་ (གསར་ཤོས་སྔོན།)';

  @override
  String get invoiceMgmtSortDateOldest => 'ཁྲལ་ཤོག་ཚེས་ (རྙིང་ཤོས་སྔོན།)';

  @override
  String get invoiceMgmtSortCustomerAZ => 'མཉོགས་མཁན་མིང་ (A–Z)';

  @override
  String get invoiceMgmtSortCustomerZA => 'མཉོགས་མཁན་མིང་ (Z–A)';

  @override
  String get invoiceMgmtMarkAsPaidTitle => 'སྤྲད་ཟིན་པའི་རྟགས།';

  @override
  String invoiceMgmtMarkAsPaidBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ཁྲལ་ཤོག་ $count ཚང་མར་སྤྲད་ཟིན་པའི་རྟགས་བརྒྱབ་དགོས་སམ།',
    );
    return '$_temp0';
  }

  @override
  String invoiceMgmtAlreadyPaidNoteMessage(int count) {
    return '\n($count སྔར་སྤྲད་ཟིན — གོམ་པ་གྱོགས་འགྲོ།)';
  }

  @override
  String get invoiceMgmtAllAlreadyPaidMessage =>
      'འདེམས་པའི་ཁྲལ་ཤོག་ཚང་མ་སྔར་ཚང་མར་སྤྲད་ཟིན།';

  @override
  String invoiceMgmtMarkedAsPaidMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ཁྲལ་ཤོག་ $count སྤྲད་ཟིན་པའི་རྟགས་བརྒྱབ་ཟིན།',
    );
    return '$_temp0';
  }

  @override
  String invoiceMgmtMarkAsPaidFailedMessage(String error) {
    return 'སྤྲད་ཟིན་པའི་རྟགས་རྒྱག་མི་ཐུབ: $error';
  }

  @override
  String get fieldNameLabel => 'མིང་།';

  @override
  String get customerMgmtEditCustomerTitle => 'མཉོགས་མིར་ཞུ་བཅོས།';

  @override
  String get customerMgmtViewCustomerTitle => 'མཉོགས་མི་ལྟ་བ།';

  @override
  String fieldTaxVatNumberLabel(String taxWord) {
    return '$taxWord / ཝི་ཨེ་ཊི་ཨང་གྲངས།';
  }

  @override
  String get customerMgmtUpdatedMessage => 'མཉོགས་མི་གསར་བཅོས་ལེགས་གྲུབ་བྱུང་།';

  @override
  String fieldRequiredMessage(String field) {
    return '$field བཀོད་རོགས།';
  }

  @override
  String get customerMgmtConfirmDeleteTitle => 'བསུབ་པ་ངེས་གཏན།';

  @override
  String customerMgmtDeleteConfirmBody(String name) {
    return 'ཁྱེད་ \"$name\" བསུབ་འདོད་པ་ངེས་གཏན་ཡིན་ནམ།';
  }

  @override
  String get customerMgmtDeletedMessage => 'མཉོགས་མི་ལེགས་གྲུབ་ངང་བསུབས་སོང་།';

  @override
  String get customerMgmtSaveSampleCsvDialogTitle => 'དཔེ་མཚོན་ CSV ཉར་ཚགས།';

  @override
  String get customerMgmtSampleSavedMessage =>
      'དཔེ་མཚོན་ CSV ལེགས་གྲུབ་ངང་ཉར་ཚགས་བྱུང་།';

  @override
  String customerMgmtErrorSavingSampleMessage(String error) {
    return 'དཔེ་མཚོན་ཉར་ཚགས་བྱེད་སྐབས་ནོར་འཁྲུལ།: $error';
  }

  @override
  String get customerMgmtImportCsvDialogTitle => 'CSV ནས་མཉོགས་མི་ནང་འདྲེན།';

  @override
  String get customerMgmtCsvFormatInstructionMessage =>
      'ཁྱེད་ཀྱི་ CSV ཡིག་ཆར་འོག་གི་སྟེང་མིང་དེ་དག་བེད་སྤྱོད་དགོས (ཡིག་འབྲུ་ཟུར་མི་ཆོག, གོ་རིམ་གང་རུང):';

  @override
  String get customerMgmtCsvColColumnHeader => 'སྟེང་།';

  @override
  String get customerMgmtCsvColRequiredHeader => 'དགོས་ངེས།';

  @override
  String get customerMgmtCsvColDescriptionHeader => 'འགྲེལ་བཤད།';

  @override
  String get commonYesLabel => 'རེད།';

  @override
  String get commonNoLabel => 'མིན།';

  @override
  String get customerMgmtCsvDescName => 'མཉོགས་མིའི་མིང་ཚང་མ།';

  @override
  String get customerMgmtCsvDescEmail => 'གློག་འཕྲིན་ཁ་བྱང་།';

  @override
  String get customerMgmtCsvDescPhone => 'ཁ་པར་ཨང་གྲངས།';

  @override
  String get customerMgmtCsvDescAddress => 'ཁ་བྱང་ཚང་མ།';

  @override
  String get customerMgmtCsvDescBusinessName => 'ཚོང་ལས་མིང་།';

  @override
  String get customerMgmtCsvDescTaxNumber =>
      'ཁྲལ་ / ཝི་ཨེ་ཊི་ / GSTIN ཨང་གྲངས།';

  @override
  String get customerMgmtCsvDescStateCode =>
      'GST state code, e.g. 33 or 33-Tamil Nadu (used when there is no GSTIN)';

  @override
  String customerMgmtCsvMaxRowsNote(int max) {
    return 'ནང་འདྲེན་རེ་རེར་མང་མཐའ་གྲངས་ $max ཡོད།';
  }

  @override
  String get customerMgmtCsvDuplicatesNote =>
      'ཟླ་འདྲ་གློག་འཕྲིན་ཡང་ན་ཁ་པར་ཐོག་ནས་རྙེད་བྱེད། རེ་རེར་ཚབ་བརྗེ་བྱེད་དམ་གོམ་པ་གྱོགས་བྱེད་དྲི་བ་བྱེད།';

  @override
  String get customerMgmtCsvMissingNameNote =>
      'མིང་མེད་པའི་ཐིག་ཕྲེང་གོམ་པ་གྱོགས་ཤིང་མཐའ་མར་སྙན་ཞུ་བྱེད།';

  @override
  String get customerMgmtCsvEncodingNote =>
      'UTF-8 ཨིན་ཀོ་ཌིང་བཀོལ་སྤྱོད་གནང་རོགས། Excel BOM རང་འགུལ་གྱིས་སྒྲིག་ཐུབ།';

  @override
  String get customerMgmtDownloadSampleCsvButton => 'དཔེ་མཚོན་ CSV ཕབ་ལེན།';

  @override
  String get customerMgmtChooseFileButton => 'ཡིག་ཆ་འདེམས།';

  @override
  String get customerMgmtSelectCsvDialogTitle => 'མཉོགས་མིའི་ CSV འདེམས།';

  @override
  String get customerMgmtCsvEmptyMessage => 'CSV ཡིག་ཆ་སྟོང་པ་རེད།';

  @override
  String get customerMgmtCsvMissingNameColumnMessage =>
      'CSV ནང་དགོས་ངེས་ཀྱི་སྟེང་ \"name\" མེད།';

  @override
  String customerMgmtUnknownColumnMessage(String col, String expected) {
    return 'སྟེང་མི་ཤེས་པ་ \"$col\"། རེ་བ་: $expected';
  }

  @override
  String customerMgmtCsvTooManyRowsMessage(int count, int max) {
    return 'CSV ལ་ཐིག་ཕྲེང་ $count ཡོད། མང་མཐའ་ $max རེད། ཡིག་ཆ་ཁ་བགོས་གནང་རོགས།';
  }

  @override
  String get customerMgmtImportingTitle => 'མཉོགས་མི་ནང་འདྲེན་བྱེད་བཞིན།';

  @override
  String customerMgmtValidatingRowsMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ཟླ་འདྲ་ཞིབ་བཤེར་དང་ཐིག་ཕྲེང་ $count ར་སྤྲོད་བྱེད་བཞིན...',
      one: 'ཟླ་འདྲ་ཞིབ་བཤེར་དང་ཐིག་ཕྲེང་ 1 ར་སྤྲོད་བྱེད་བཞིན...',
    );
    return '$_temp0';
  }

  @override
  String customerMgmtRowMissingNameMessage(int n) {
    return 'ཐིག་ཕྲེང་ $n: མིང་མེད་— གོམ་པ་གྱོགས་སོང་།';
  }

  @override
  String customerMgmtRowDuplicateInFileMessage(int n, int first) {
    return 'Row $n: same as row $first in this file — skipped';
  }

  @override
  String customerMgmtCsvReadErrorMessage(String error) {
    return 'CSV ཀློག་སྐབས་ནོར་འཁྲུལ།: $error';
  }

  @override
  String get customerMgmtImportPreviewTitle => 'ནང་འདྲེན་སྔོན་བལྟ།';

  @override
  String customerMgmtNewCountChip(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'གསར་པ་ $count',
      one: 'གསར་པ་ 1',
    );
    return '$_temp0';
  }

  @override
  String customerMgmtDuplicatesCountChip(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ཟླ་འདྲ་ $count',
      one: 'ཟླ་འདྲ་ 1',
    );
    return '$_temp0';
  }

  @override
  String customerMgmtErrorsCountChip(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ནོར་འཁྲུལ་ $count',
      one: 'ནོར་འཁྲུལ་ 1',
    );
    return '$_temp0';
  }

  @override
  String get customerMgmtDuplicatesMatchedLabel =>
      'ཟླ་འདྲ་ (གློག་འཕྲིན་ཡང་ན་ཁ་པར་ཐོག་ནས་མཐུན་པ)：';

  @override
  String get customerMgmtOverwriteAllButton => 'ཚང་མ་ཚབ་བརྗེ།';

  @override
  String get customerMgmtSkipAllButton => 'ཚང་མ་གོམ་པ་གྱོགས།';

  @override
  String get customerMgmtOverwriteLabel => 'ཚབ་བརྗེ།';

  @override
  String get customerMgmtSkippedRowsLabel =>
      'གོམ་པ་གྱོགས་པའི་ཐིག་ཕྲེང་ (ནོར་འཁྲུལ)：';

  @override
  String customerMgmtErrorBulletLabel(String error) {
    return '• $error';
  }

  @override
  String customerMgmtWillImportMessage(int total) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: 'མཉོགས་མི་ $total ནང་འདྲེན་བྱེད།',
      one: 'མཉོགས་མི་ 1 ནང་འདྲེན་བྱེད།',
    );
    return '$_temp0';
  }

  @override
  String customerMgmtImportCountButton(int total) {
    return '$total ནང་འདྲེན།';
  }

  @override
  String get customerMgmtDeleteAllTitle => 'མཉོགས་མི་ཚང་མ་བསུབ།';

  @override
  String get customerMgmtNoCustomersToDeleteMessage =>
      'བསུབ་རྒྱུའི་མཉོགས་མི་མེད།';

  @override
  String customerMgmtDeleteAllBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'འདིས་མཉོགས་མི་ $count གཏན་གྱིས་བསུབ་ངེས། ད་ཡོད་ཁྲལ་ཤོག་ལ་ཤུགས་རྐྱེན་མེད། འདི་ཕྱིར་ལོག་མི་ཐུབ།',
      one:
          'འདིས་མཉོགས་མི་ 1 གཏན་གྱིས་བསུབ་ངེས། ད་ཡོད་ཁྲལ་ཤོག་ལ་ཤུགས་རྐྱེན་མེད། འདི་ཕྱིར་ལོག་མི་ཐུབ།',
    );
    return '$_temp0';
  }

  @override
  String get customerMgmtDeleteAllButton => 'ཚང་མ་བསུབ།';

  @override
  String get customerMgmtAllDeletedMessage => 'མཉོགས་མི་ཚང་མ་བསུབས་སོང་།';

  @override
  String customerMgmtDeleteAllErrorMessage(String error) {
    return 'མཉོགས་མི་བསུབ་སྐབས་ནོར་འཁྲུལ།: $error';
  }

  @override
  String get customerMgmtSaveCsvDialogTitle => 'མཉོགས་མིའི་ CSV ཉར་ཚགས།';

  @override
  String get customerMgmtCsvExportedMessage =>
      'CSV ལེགས་གྲུབ་ངང་ཕྱིར་འདྲེན་བྱུང་།';

  @override
  String customerMgmtCsvExportErrorMessage(String error) {
    return 'CSV ཕྱིར་འདྲེན་སྐབས་ནོར་འཁྲུལ།: $error';
  }

  @override
  String get customerMgmtSavePdfDialogTitle => 'མཉོགས་མིའི་ PDF ཉར་ཚགས།';

  @override
  String get customerMgmtPdfExportedMessage =>
      'PDF ལེགས་གྲུབ་ངང་ཕྱིར་འདྲེན་བྱུང་།';

  @override
  String customerMgmtPdfExportErrorMessage(String error) {
    return 'PDF ཕྱིར་འདྲེན་སྐབས་ནོར་འཁྲུལ།: $error';
  }

  @override
  String get customerMgmtTotalCustomersLabel => 'མཉོགས་མི་བསྡོམས།';

  @override
  String get customerMgmtAllCustomersSubtitle => 'མཉོགས་མི་ཚང་མ།';

  @override
  String get customerMgmtBusinessesLabel => 'ཚོང་ལས།';

  @override
  String get customerMgmtRegisteredBusinessesSubtitle => 'ཐོ་འགོད་ཚོང་ལས།';

  @override
  String get customerMgmtIndividualsLabel => 'སྒེར་མི།';

  @override
  String get customerMgmtIndividualCustomersSubtitle => 'སྒེར་མི་མཉོགས་མི།';

  @override
  String customerMgmtTaxRegisteredLabel(String taxWord) {
    return '$taxWord ཐོ་འགོད་ཡོད།';
  }

  @override
  String customerMgmtWithTaxNumberSubtitle(String taxWord) {
    return '$taxWord ཨང་གྲངས་དང་བཅས།';
  }

  @override
  String customerMgmtWithoutTaxLabel(String taxWord) {
    return '$taxWord མེད་པ།';
  }

  @override
  String get customerMgmtTitle => 'མཉོགས་མི་དོ་དམ།';

  @override
  String get customerMgmtSubtitle =>
      'ཁྱེད་ཀྱི་མཉོགས་མི་དང་འབྲེལ་གནས་ཞིབ་ཕྲ་དོ་དམ།';

  @override
  String get actionImport => 'ནང་འདྲེན།';

  @override
  String get customerMgmtExportPdfMenuLabel => 'PDF ཕྱིར་འདྲེན།';

  @override
  String get customerMgmtNewCustomerButton => 'མཉོགས་མི་གསར་པ།';

  @override
  String get customerMgmtSortNameAZ => 'མིང་ A-Z';

  @override
  String get customerMgmtSortNameZA => 'མིང་ Z-A';

  @override
  String get customerMgmtSortIdOldest => 'ID (རྙིང་ཤོས་ཐོག་མར)';

  @override
  String get customerMgmtSortIdNewest => 'ID (གསར་ཤོས་ཐོག་མར)';

  @override
  String get customerMgmtSortOutstandingHighLow => 'ལྷག་ལུས། (མང་ཤོས་ཐོག་མར)';

  @override
  String get customerMgmtSortOutstandingLowHigh => 'ལྷག་ལུས། (ཉུང་ཤོས་ཐོག་མར)';

  @override
  String get customerMgmtWithOutstandingLabel => 'ལྷག་ལུས་ཡོད་པ';

  @override
  String customerMgmtSearchHint(String taxWord) {
    return 'མིང་, ཚོང་ལས་, ཁ་པར་, $taxWord, གློག་འཕྲིན་ཐོག་ནས་མཉོགས་མི་འཚོལ...';
  }

  @override
  String customerMgmtAllTaxStatusesLabel(String taxWord) {
    return '$taxWord གནས་ཚུལ་ཚང་མ།';
  }

  @override
  String customerMgmtTaxRegisteredLowerLabel(String taxWord) {
    return '$taxWord ཐོ་འགོད་ཡོད།';
  }

  @override
  String customerMgmtSortWithLabel(String label) {
    return 'སྒྲིག་འགོད: $label';
  }

  @override
  String get customerMgmtColumnsLabel => 'སྟེང་།';

  @override
  String customerMgmtTaxVatNoColumnLabel(String taxWord) {
    return '$taxWord / ཝི་ཨེ་ཊི་ཨང་།';
  }

  @override
  String get customerMgmtHideStatCardsTooltip => 'ཨང་གྲངས་ཤོག་ལེབ་སྦེད།';

  @override
  String get customerMgmtShowStatCardsTooltip => 'ཨང་གྲངས་ཤོག་ལེབ་སྟོན།';

  @override
  String customerMgmtTabChipLabel(String label, int count) {
    return '$label ($count)';
  }

  @override
  String get customerMgmtColSlNo => 'ཨང་གྲངས།';

  @override
  String get customerMgmtColNameBusiness => 'མིང་ / ཚོང་ལས།';

  @override
  String get customerMgmtColPhone => 'ཁ་པར།';

  @override
  String get customerMgmtColEmail => 'གློག་འཕྲིན།';

  @override
  String customerMgmtColTaxVatNo(String taxWord) {
    return '$taxWord / ཝི་ཨེ་ཊི་ཨང་།';
  }

  @override
  String get customerMgmtColAddress => 'ཁ་བྱང་།';

  @override
  String get customerMgmtColActions => 'བྱ་བ།';

  @override
  String get customerMgmtViewStatementTooltip => 'རེ་ཁུངས་ལྟ་བ (སྙན་ཞུའི་ནང་)';

  @override
  String customerMgmtShowingRangeLabel(int from, int to, int total) {
    return '$total ནང་ནས་ $from ནས་ $to བར་སྟོན་བཞིན།';
  }

  @override
  String get customerMgmtRowsPerPageLabel => 'ཤོག་ངོས་རེར་ཐིག་ཕྲེང་།';

  @override
  String customerMgmtOfTotalPagesLabel(int totalPages) {
    return '$totalPages ནང་ནས།';
  }

  @override
  String get customerMgmtAddAnotherLabel => 'ཉར་ཚགས་རྗེས་གཞན་ཞིག་སྣོན།';

  @override
  String get customerMgmtSaveCustomerButton => 'མཉོགས་མི་ཉར་ཚགས།';

  @override
  String get customerMgmtAddFirstCustomerSubtitle =>
      'འགོ་བཙུགས་ཆེད་མཉོགས་མི་དང་པོ་སྣོན་རོགས།';

  @override
  String get customerMgmtTryAdjustingSearchSubtitle =>
      'ཁྱེད་ཀྱི་འཚོལ་བཤེར་བཟོ་བཅོས་གནང་རོགས།';

  @override
  String customerMgmtLoadErrorMessage(String error) {
    return 'མཉོགས་མི་འདྲེན་སྐབས་ནོར་འཁྲུལ།: $error';
  }

  @override
  String get customerMgmtAddedMessage => 'མཉོགས་མི་ལེགས་གྲུབ་ངང་སྣོན་སོང་།';

  @override
  String customerMgmtSaveErrorMessage(String error) {
    return 'མཉོགས་མི་ཉར་ཚགས་སྐབས་ནོར་འཁྲུལ།: $error';
  }

  @override
  String customerMgmtImportedMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'མཉོགས་མི་ $count ལེགས་གྲུབ་ངང་ནང་འདྲེན་བྱུང་།',
      one: 'མཉོགས་མི་ 1 ལེགས་གྲུབ་ངང་ནང་འདྲེན་བྱུང་།',
    );
    return '$_temp0';
  }

  @override
  String customerMgmtImportErrorMessage(String error) {
    return 'ནང་འདྲེན་ནོར་འཁྲུལ།: $error';
  }

  @override
  String get taxWordGst => 'ཇི་ཨེསི་ཊི།';

  @override
  String get taxWordTax => 'ཁྲལ།';

  @override
  String get commonMoreLabel => 'མང་བ།';

  @override
  String get productMgmtSellingAtLossTitle => 'གླ་ཆག་ཐོག་ཚོང་བ།';

  @override
  String productMgmtSellingAtLossMessage(String purchase, String sale) {
    return 'ཉོ་གོང ($purchase) ཚོང་གོང ($sale) ལས་མཐོ་བ་རེད། ཡིན་ནའང་ཉར་ཚགས་བྱེད་དམ།';
  }

  @override
  String get actionSaveAnyway => 'ཡིན་ནའང་ཉར་ཚགས།';

  @override
  String get productMgmtAdvancedInformationLabel => 'མཐོ་རིམ་ཆ་འཕྲིན།';

  @override
  String get productMgmtStorageLocationLabel => 'ཉར་ཚགས་ས་ཆ།';

  @override
  String get productMgmtContainerNumberLabel => 'སྣོད་ཨང་།';

  @override
  String get productMgmtBatchNumberLabel => 'ཚན་ཨང་།';

  @override
  String get productMgmtExpiryDateLabel => 'དུས་ཚད་ཟིན་ཉིན།';

  @override
  String get productMgmtManufactureDateLabel => 'བཟོ་སྐྲུན་ཉིན་ཚེས།';

  @override
  String get productMgmtManufactureNameLabel => 'Manufacturer Name';

  @override
  String get productMgmtSupplierNameLabel => 'སྐྱེལ་འདྲེན་པའི་མིང་།';

  @override
  String get productMgmtSkuCodeLabel => 'SKU ཨང་གྲངས།';

  @override
  String get productMgmtNotesLabel => 'ཟིན་བྲིས།';

  @override
  String get productMgmtMrpLabel => 'MRP';

  @override
  String get fieldEnterValidPriceMessage => 'ནུས་ལྡན་གྱི་གོང་ཚད་འཇུག་རོགས།';

  @override
  String get fieldEnterValidStockMessage => 'ནུས་ལྡན་གྱི་ཉར་ཚད་འཇུག་རོགས།';

  @override
  String get fieldTaxRangeMessage => 'ཁྲལ་ནི 0-100 བར་ཡིན་དགོས།';

  @override
  String get productMgmtImportProductsCsvTitle =>
      'CSV ནས་ཐོན་ཟོག་ནང་འདྲེན་བྱེད།';

  @override
  String get productMgmtCsvDescName => 'ཐོན་ཟོག་མིང་།';

  @override
  String get productMgmtCsvDescPrice => 'ཆ་ཚན་གོང་ཚད (ཨང་ཀི)';

  @override
  String get productMgmtCsvDescHsnCode => 'HSN / SAC ཨང་གྲངས།';

  @override
  String get productMgmtCsvDescDescription => 'འགྲེལ་བཤད་ཐུང་ངུ།';

  @override
  String get productMgmtCsvDescTaxRate => 'ཁྲལ% (0–100), སྔར་སྒྲིག 0';

  @override
  String get productMgmtCsvDescStock => 'ཉར་ཚད, སྔར་སྒྲིག 0';

  @override
  String get productMgmtCsvDescType =>
      '\"product\" ཡང་ན \"service\", སྔར་སྒྲིག product';

  @override
  String get productMgmtCsvDescDefaultDiscount =>
      'ཐད་ཀར་ཆག་གོང (དངུལ), སྔར་སྒྲིག 0';

  @override
  String get productMgmtCsvDescPurchasePrice => 'ཉོ་གོང (ཨང་ཀི), སྔར་སྒྲིག 0';

  @override
  String get productMgmtCsvDescAliasName => 'PDF ལ་ཐོན་ཁུངས་སྐད་ཀྱི་མིང་སྟོན།';

  @override
  String get productMgmtCsvDescUnit => 'ཚད་གཞི (kg, bag, pcs), སྔར་སྒྲིག pcs';

  @override
  String get productMgmtCsvDescUnlimitedStock =>
      'ཚད་མེད་ཉར་ཚད་ལ 1/true, སྔར་སྒྲིག 0';

  @override
  String get productMgmtCsvDescPriceIncludesTax =>
      'གོང་ཚད་ནང་ཁྲལ་ཚུད་ན 1/true, སྔར་སྒྲིག 0';

  @override
  String get productMgmtCsvDescLowStockLimit =>
      'ཐོན་རྫས་འདིའི་ཚོང་ཟོག་ཉུང་བའི་ཚད། སྟོང་པ = སྔོན་སྒྲིག 10';

  @override
  String get productMgmtCsvDescUqc =>
      'GST unit code (UQC), e.g. PCS, KGS; NA for services';

  @override
  String get productMgmtCsvDescGstCategory =>
      '0% tax only: blank = nil-rated, exempt, or non_gst';

  @override
  String get productMgmtCsvDescStorageLocation => 'མཛོད་ཁང་། /དབང་ཤོག་ས་ཆ།';

  @override
  String get productMgmtCsvDescContainerNumber => 'སྣོད། /སྒམ་ཨང་།';

  @override
  String get productMgmtCsvDescBatchNumber => 'ཚན། /ཚོགས་ཨང་།';

  @override
  String get productMgmtCsvDescExpiryDate => 'དུས་ཚད་ཟིན་ཉིན།';

  @override
  String get productMgmtCsvDescManufactureDate => 'བཟོ་སྐྲུན་ཉིན་ཚེས།';

  @override
  String get productMgmtCsvDescManufactureName => 'Manufacturer name';

  @override
  String get productMgmtCsvDescSupplierName => 'སྐྱེལ་འདྲེན་པའི་མིང་།';

  @override
  String get productMgmtCsvDescSkuCode => 'SKU ཨང་གྲངས།';

  @override
  String get productMgmtCsvDescNotes => 'ཡིག་ཟིན་ཐོར་བུ།';

  @override
  String get productMgmtCsvDescMrp => 'ཚོང་གོང་མཐོ་ཤོས། (ཨང་ཀི), སྟོང་པ = མེད།';

  @override
  String get productMgmtCsvDuplicateNote =>
      'ཟུར་བཟོ་ཐོན་ཟོག་མིང (ཡིག་འབྲུ་ཆེ་ཆུང་མི་དབྱེ) ཐོག་ངོས་འཛིན་བྱེད། རེ་རེ་བཞིན་ཚབ་བཞག་གམ་གྱོགས་དགོས་མིན་དྲི་བ་བྱས་ངེས།';

  @override
  String get productMgmtCsvMissingRequiredNote =>
      'མིང་ངམ་གོང་ཚད་མེད་པའི་ཐིག་སྒྲིག་གྱོགས་ཤིང་སྙན་ཞུ་བྱེད།';

  @override
  String get productMgmtSelectCsvDialogTitle => 'ཐོན་ཟོག CSV འདེམས།';

  @override
  String get productMgmtCsvMissingPriceColumnMessage =>
      'CSV ནང་དགོས་པའི་ཐིག་མེད: \"price\"';

  @override
  String productMgmtRowInvalidPriceMessage(int n, String price) {
    return 'ཐིག $n: ནུས་མེད་གོང་ཚད \"$price\" — གྱོགས་སོང་།';
  }

  @override
  String productMgmtRowValueTooLargeMessage(
      int n, String column, String value) {
    return 'ཐིག $n: $column \"$value\" ཆེ་དྲགས། (ཨང་གྲངས་ ༡༠ ལས་མང་བ་མི་ཆོག) — གྱོགས་སོང་།';
  }

  @override
  String get productMgmtImportingTitle => 'ཐོན་ཟོག་ནང་འདྲེན་བྱེད་བཞིན་པ།';

  @override
  String get productMgmtDuplicatesMatchedByNameLabel =>
      'ཟུར་བཟོ (མིང་གིས་མཐུན་སྒྲིག):';

  @override
  String productMgmtWillImportMessage(int total) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: 'ཐོན་ཟོག $total ནང་འདྲེན་བྱེད་རྒྱུ།',
      one: 'ཐོན་ཟོག 1 ནང་འདྲེན་བྱེད་རྒྱུ།',
    );
    return '$_temp0';
  }

  @override
  String get productMgmtNoProductsToDeleteMessage => 'བསུབ་བྱར་ཐོན་ཟོག་མེད།';

  @override
  String get productMgmtDeleteAllTitle => 'ཐོན་ཟོག་ཡོངས་རྫོགས་བསུབ།';

  @override
  String productMgmtDeleteAllBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'འདིས་ཐོན་ཟོག $count ཡོངས་རྫོགས་གཏན་འཁེལ་བསུབ་ངེས། ཡོད་བཞིན་པའི་ཁྲལ་ཤོག་ལ་ཤུགས་རྐྱེན་མེད། འདི་ཕྱིར་བསྒྱུར་མི་ཐུབ།',
      one:
          'འདིས་ཐོན་ཟོག 1 ཡོངས་རྫོགས་གཏན་འཁེལ་བསུབ་ངེས། ཡོད་བཞིན་པའི་ཁྲལ་ཤོག་ལ་ཤུགས་རྐྱེན་མེད། འདི་ཕྱིར་བསྒྱུར་མི་ཐུབ།',
    );
    return '$_temp0';
  }

  @override
  String get productMgmtAllDeletedMessage => 'ཐོན་ཟོག་ཡོངས་རྫོགས་བསུབས་ཟིན།';

  @override
  String productMgmtDeleteAllErrorMessage(String error) {
    return 'ཐོན་ཟོག་བསུབ་སྐབས་ནོར: $error';
  }

  @override
  String get productMgmtSaveProductsCsvDialogTitle => 'ཐོན་ཟོག CSV ཉར་ཚགས།';

  @override
  String get productMgmtExportToPdfTitle => 'PDF ལ་ཕྱིར་འདྲེན།';

  @override
  String productMgmtExportPdfChoiceMessage(int pageSize, int allCount) {
    return 'ད་ལྟའི་ཤོག་ངོས ($pageSize ཐོན་ཟོག) ཡང་ན ཐོན་ཟོག $allCount ཡོངས་རྫོགས་ཕྱིར་འདྲེན་བྱེད་དམ།';
  }

  @override
  String get productMgmtCurrentPageLabel => 'ད་ལྟའི་ཤོག་ངོས།';

  @override
  String get productMgmtAllProductsLabel => 'ཐོན་ཟོག་ཡོངས་རྫོགས།';

  @override
  String get productMgmtSaveProductsPdfDialogTitle => 'ཐོན་ཟོག PDF ཉར་ཚགས།';

  @override
  String get productMgmtTitle => 'ཐོན་ཟོག་དོ་དམ།';

  @override
  String get productMgmtSubtitle => 'ཁྱེད་ཀྱི་ཐོན་ཟོག་དང་ཞབས་ཏོག་དོ་དམ་བྱེད།';

  @override
  String get productMgmtNewProductButton => 'ཐོན་ཟོག་གསར་པ།';

  @override
  String get productMgmtSearchHint =>
      'མིང་། མིང་གཞན། HSN/SAC། SKU་ཐོག་ནས་ཐོན་ཟོག་འཚོལ...';

  @override
  String get productMgmtFilterByStockStatusTooltip =>
      'ཉར་ཚད་གནས་སྟངས་ཐོག་ནས་འཚག';

  @override
  String get productMgmtAllStockLevelsLabel => 'ཉར་ཚད་རིམ་པ་ཡོངས་རྫོགས།';

  @override
  String get productMgmtLowStockLabel => 'ཉར་ཚད་ཉུང་ངུ།';

  @override
  String get productMgmtLowStockTabLabel => 'ཉར་ཚད་ཉུང་ངུ།';

  @override
  String get productMgmtOutOfStockLabel => 'ཉར་ཚད་ཟད་སོང་།';

  @override
  String get productMgmtOutOfStockTabLabel => 'ཉར་ཚད་ཟད་སོང་།';

  @override
  String get productMgmtExpiredLabel => 'དུས་ཚད་ཟིན་པ།';

  @override
  String get productMgmtSortPriceLowHigh => 'གོང་ཚད་དམའ་མཐོ།';

  @override
  String get productMgmtSortPriceHighLow => 'གོང་ཚད་མཐོ་དམའ།';

  @override
  String get productMgmtSortStockLowHigh => 'ཉར་ཚད་དམའ་མཐོ།';

  @override
  String get productMgmtSortStockHighLow => 'ཉར་ཚད་མཐོ་དམའ།';

  @override
  String get productMgmtServicesTabLabel => 'ཞབས་ཏོག།';

  @override
  String get productMgmtColSlNo => 'ཨང་གྲངས།';

  @override
  String get productMgmtColNameAlias => 'མིང་། /མིང་གཞན།';

  @override
  String get productMgmtColHsnSac => 'HSN / SAC';

  @override
  String get productMgmtColPrice => 'གོང་ཚད།';

  @override
  String get productMgmtColPurchase => 'ཉོ།';

  @override
  String get productMgmtColStock => 'ཉར་ཚད།';

  @override
  String get productMgmtColTaxPercent => 'ཁྲལ %';

  @override
  String get productMgmtColExpiryDate => 'དུས་ཚད་ཉིན།';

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
    return 'ཐོན་ཟོག $total ནང་ནས $from ནས $to བར་སྟོན་བཞིན།';
  }

  @override
  String get productMgmtAddFirstProductSubtitle =>
      'འགོ་བཙུགས་པར་ཁྱེད་ཀྱི་ཐོན་ཟོག་དང་པོ་སྣོན་རོགས།';

  @override
  String get productMgmtColumnsBannerTitle => 'གསར་པ: ཐོན་ཟོག་ཆ་ཤས་སྒེར་སྒྲིག';

  @override
  String get productMgmtColumnsBannerSubtitle =>
      'ཡང་སྙིང་ཐོ་གཞུང་ཞིག་ལ་ཆ་ཤས་གང་སྟོན་དགོས་མིན་འདེམས། སྒྲིག་འགོད > ཐོན་ཟོག་ཞིབ་ཕྲ་སྒེར་སྒྲིག';

  @override
  String get productMgmtConfigureAction => 'སྒྲིག་འགོད།';

  @override
  String get customerMgmtDetailsBannerTitle => 'New: Customize customer fields';

  @override
  String get customerMgmtDetailsBannerSubtitle =>
      'Add shipping address, date of birth, age, gender or your own fields. Settings > Customer Details.';

  @override
  String productMgmtAddNewItemTitle(String type) {
    return '$type གསར་པ་སྣོན།';
  }

  @override
  String get productMgmtEnterProductDetailsSubtitle =>
      'ཐོན་ཟོག་ཞིབ་ཕྲ་འཇུག་རོགས།';

  @override
  String get productMgmtSaveProductButton => 'ཐོན་ཟོག་ཉར་ཚགས།';

  @override
  String get productMgmtAliasNameLabel => 'མིང་གཞན (ཁྲལ་ཤོག PDF ལ)';

  @override
  String get productMgmtAliasHelperText =>
      'PDF ཁྲལ་ཤོག་ཁོ་ནར་བེད་སྤྱོད་བྱེད་པའི་གདམ་ཁ་ཅན་གྱི་ཐོན་ཁུངས་སྐད་ཀྱི་མིང་སྟོན།';

  @override
  String get productMgmtDescriptionLabel => 'འགྲེལ་བཤད།';

  @override
  String get productMgmtHsnSacLabel => 'HSN/SAC';

  @override
  String get productMgmtSalePriceLabel => 'ཚོང་གོང་།';

  @override
  String get productMgmtPurchasePriceLabel => 'ཉོ་གོང་།';

  @override
  String get productMgmtDefaultDiscountLabel => 'སྔར་སྒྲིག་ཆག་གོང་།';

  @override
  String get productMgmtTaxPercentLabel => 'ཁྲལ (%)';

  @override
  String get productMgmtPerItemTaxModeOnlyLabel => 'རས་རེར་ཁྲལ་ཐབས་ཁོ་ན།';

  @override
  String get productMgmtSectionGeneral => 'སྤྱིར་བཏང་།';

  @override
  String get productMgmtSectionPricing => 'གོང་ཚད་གཞིགས་འཛིན།';

  @override
  String get productMgmtSectionInventory => 'ཉར་ཚད་ཐོ་གཞུང་།';

  @override
  String get productMgmtUnlimitedStockLabel => 'ཚད་མེད་ཉར་ཚད།';

  @override
  String get productMgmtTrackInfiniteStockSubtitle =>
      'ཐོན་ཟོག་འདིའི་ཚད་མེད་ཉར་ཚད་རྗེས་འདེད།';

  @override
  String get productMgmtLowStockLimitLabel => 'ཚོང་ཟོག་ཉུང་བའི་ཚད།';

  @override
  String get productMgmtLowStockLimitHelper =>
      'ཚོང་ཟོག་གྲངས་འདི་དང་མཉམ་པའམ་དེ་ལས་ཉུང་ན་ཚོང་ཟོག་ཉུང་བའི་ནང་མངོན། སྔོན་སྒྲིག (10) ཆེད་སྟོང་པ་བཞག';

  @override
  String get productMgmtTipEnableCustomFieldsMessage =>
      'བརྡ་འཕྲིན: ཞིབ་ཕྲ་མང་སྣོན་པར་ཐིག་ནས་སྒེར་སྒྲིག་ཆ་ཤས་ལྕོགས་ཅན་བཟོ།';

  @override
  String get productMgmtEditProductTitle => 'ཐོན་ཟོག་ཞུ་དག';

  @override
  String get productMgmtViewProductTitle => 'ཐོན་ཟོག་ལྟ།';

  @override
  String get productMgmtUpdateProductDetailsSubtitle =>
      'ཐོན་ཟོག་ཞིབ་ཕྲ་གསར་སྒྱུར།';

  @override
  String get productMgmtProductDetailsSubtitle => 'ཐོན་ཟོག་ཞིབ་ཕྲ།';

  @override
  String get productMgmtUpdatedMessage =>
      'ཐོན་ཟོག /ཞབས་ཏོག་ལེགས་པར་གསར་སྒྱུར་བྱུང་།';

  @override
  String get productMgmtDeleteProductButton => 'ཐོན་ཟོག་བསུབ།';

  @override
  String get productMgmtSaveChangesButton => 'བཟོ་བཅོས་ཉར་ཚགས།';

  @override
  String get fieldUnitLabel => 'ཚད་གཞི།';

  @override
  String get productMgmtAddedMessage => 'ཐོན་ཟོག་ལེགས་པར་སྣོན་ཟིན།';

  @override
  String productMgmtAddErrorMessage(String error) {
    return 'ཐོན་ཟོག་སྣོན་སྐབས་ནོར: $error';
  }

  @override
  String productMgmtLoadErrorMessage(String error) {
    return 'ཐོན་ཟོག་འདྲེན་སྐབས་ནོར: $error';
  }

  @override
  String get productMgmtDeletedMessage => 'ཐོན་ཟོག་ལེགས་པར་བསུབས་ཟིན།';

  @override
  String productMgmtImportedMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ཐོན་ཟོག $count ལེགས་པར་ནང་འདྲེན་བྱུང་།',
      one: 'ཐོན་ཟོག 1 ལེགས་པར་ནང་འདྲེན་བྱུང་།',
    );
    return '$_temp0';
  }

  @override
  String get productMgmtTotalItemsSubtitle => 'བརྒྱུད་ཡོངས་རྫོགས།';

  @override
  String get productMgmtTangibleProductsSubtitle => 'ལག་ཟིན་ཐོན་ཟོག';

  @override
  String get productMgmtNonTangibleServicesSubtitle => 'ལག་མི་ཟིན་པའི་ཞབས་ཏོག';

  @override
  String get productMgmtNeedAttentionSubtitle => 'དོ་སྣང་དགོས།';

  @override
  String get productMgmtProductNameLabel => 'ཐོན་ཟོག་མིང་།';

  @override
  String get productMgmtPriceLabel => 'གོང་ཚད།';

  @override
  String get actionClear => 'གསལ་བོར་བཟོ།';

  @override
  String get reportsAboutConversionRateTitle => 'བསྒྱུར་མང་ཚད་སྐོར།';

  @override
  String reportsAgedReceivablesTitle(int count) {
    return 'རྙིང་པའི་ལེན་འོས ($count)';
  }

  @override
  String get reportsAllCurrenciesLabel => 'དངུལ་རིགས་ཚང་མ།';

  @override
  String get reportsArAgingSummaryTitle => 'A/R Aging Summary';

  @override
  String get reportsAvgInvoiceValueLabel => 'ཁྲལ་ཤོག་ཐུན་མོང་གོང་ཚད།';

  @override
  String get reportsBalanceColumnLabel => 'ལྷག་མ།';

  @override
  String get reportsBilledLabel => 'ཁྲལ་ཤོག་བཏང་བ།';

  @override
  String get reportsBucket0to30Label => '༠–༣༠ཉིན།';

  @override
  String get reportsBucket31to60Label => '༣༡–༦༠ཉིན།';

  @override
  String get reportsBucket61to90Label => '༦༡–༩༠ཉིན།';

  @override
  String get reportsBucket90PlusLabel => '༩༠+ཉིན།';

  @override
  String get reportsBucketLabel => 'སྡེ་ཚན།';

  @override
  String get reportsClosingLabel => 'མཇུག་སྒྲིལ།';

  @override
  String get reportsCogsColumnLabel => 'ཚོང་གྲོགས་བརྒྱུད་རིན།';

  @override
  String get reportsConversionRateExplanationBody =>
      'བསྒྱུར་མང་ཚད། = བཟོས་པའི་ཁྲལ་ཤོག ÷ སྤེལ་བའི་གོང་ཚིགས་ x ༡༠༠།\nཚད་གྲངས་༡༠༠% ལས་མཐོ་ན་དུས་ཡུན་དེའི་ནང་གོང་ཚིགས་ལས་ཁྲལ་ཤོག་མང་བ་བཟོས་པའི་དོན་དག་ཡིན།\n\nམཛོད་དོན། འདི་དུས་ཡུན་ཐོག་གི་ཚད་གྲངས་ཤིག་ཡིན་གྱི་སོ་སོའི་གོང་ཚིགས་ནས་ཁྲལ་ཤོག་བར་གྱི་རྗེས་འདེད་མིན།';

  @override
  String get reportsConversionRateLabel => 'བསྒྱུར་མང་ཚད།';

  @override
  String get reportsCreditColumnLabel => 'སྐྱེལ་འདེབས།';

  @override
  String get reportsCurrencySectionLabel => 'དངུལ་རིགས།';

  @override
  String get reportsCurrentBucketLabel => 'ད་ལྟའི།';

  @override
  String reportsCurrentSelectedCurrencyLabel(String currency) {
    return 'ད་ལྟ་འདེམས་པའི་དངུལ་རིགས ($currency)';
  }

  @override
  String get reportsCustomRangeLabel => 'རང་སྒྲིག་ཁྱོན་ཚད།';

  @override
  String get reportsDailySalesProfitTitle => 'ཉིན་རེའི་ཚོང་འབྲེལ་དང་ཁེ་སྐྱེད།';

  @override
  String reportsDaysCountLabel(int d) {
    return 'ཉིན་$d';
  }

  @override
  String get reportsDaysOverdueLabel => 'དུས་འགོར་ཉིན་གྲངས།';

  @override
  String get reportsDebitColumnLabel => 'འབུལ་འདེབས།';

  @override
  String get reportsDiscountGivenColumnLabel => 'སྤྲོད་པའི་ཉུང་བཅོལ།';

  @override
  String get reportsExportCsvLabel => 'CSV ཕྱིར་འདྲེན།';

  @override
  String reportsFilteredToDateLabel(String date) {
    return '$date ལ་འཚང་བཤེར་བྱས།';
  }

  @override
  String reportsInvoiceCountInPeriodLabel(int count, String scope) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'དུས་ཡུན་ནང་ཁྲལ་ཤོག་$countString · $scope',
      one: 'དུས་ཡུན་ནང་ཁྲལ་ཤོག་༡ · $scope',
    );
    return '$_temp0';
  }

  @override
  String get reportsInvoiceIdLabel => 'ཁྲལ་ཤོག་ཨང་།';

  @override
  String get reportsInvoicedLabel => 'ཁྲལ་ཤོག་བཏང་བ།';

  @override
  String get reportsInvoicesColumnLabel => 'ཁྲལ་ཤོག་ཚོ།';

  @override
  String get reportsInvoicesInPeriodLabel => 'དུས་ཡུན་ནང་ཁྲལ་ཤོག';

  @override
  String reportsLabelWithCountLabel(String label, int count) {
    return '$label ($count)';
  }

  @override
  String get reportsMarginColumnLabel => 'ཟོང་ཆད།';

  @override
  String get reportsMaxRangeOneYearMessage =>
      'ཁྱོན་ཚད་མང་ཤོས་ལོ་༡། མཇུག་ཚེས་ཚད་བཅད་བྱས།';

  @override
  String get reportsMaxRangeThirtyOneDaysMessage =>
      'ཁྱོན་ཚད་མང་ཤོས་ཉིན་༣༡། མཇུག་ཚེས་ཚད་བཅད་བྱས།';

  @override
  String reportsMissingCostBannerMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'དུས་ཡུན་འདིར་བཙོང་བའི་རས་ཟོག་$countཀྱི་ཉོ་རིན་མ་བཀོད་པས་ཉོ་རིན་མ་སྣོན་བར་ཁེ་སྐྱེད/ཟོང་ཆད་དམའ་རུ་སྟོན།',
      one:
          'དུས་ཡུན་འདིར་བཙོང་བའི་རས་ཟོག་༡ཀྱི་ཉོ་རིན་མ་བཀོད་པས་ཉོ་རིན་མ་སྣོན་བར་ཁེ་སྐྱེད/ཟོང་ཆད་དམའ་རུ་སྟོན།',
    );
    return '$_temp0';
  }

  @override
  String get reportsMonthYearLabel => 'ཟླ་བ་དང་ལོ།';

  @override
  String get reportsMonthlyRevenueTrendTitle => 'ཟླ་རེའི་འབབ་འོང་འགྱུར་རིམ།';

  @override
  String get reportsMonthlyBreakdownTitle => 'Monthly Breakdown';

  @override
  String get reportsMonthColumnLabel => 'Month';

  @override
  String get reportsTotalRowLabel => 'Total';

  @override
  String get reportsNavDailyReportLabel => 'ཉིན་རེའི་སྙན་ཞུ།';

  @override
  String get reportsNavWrittenOffLabel => 'Written Off';

  @override
  String get reportsWrittenOffHint =>
      'Bad debts / unrecoverable balances, by write-off date. Not counted as money received.';

  @override
  String get reportsWrittenOffEmptyMessage => 'No write-offs in this period';

  @override
  String get reportsWrittenOffDateLabel => 'Written off on';

  @override
  String get reportsNavCollectionsLabel => 'Collections';

  @override
  String get reportsCollectionsTitle => 'Money received by day';

  @override
  String get reportsCollectionsHint =>
      'Payments count on the day they\'re received, even for older bills. Tap a day to see its payments.';

  @override
  String get reportsCollectionsReceivedLabel => 'Received';

  @override
  String get reportsCollectionsRefundsLabel => 'Refunds';

  @override
  String get reportsCollectionsNetLabel => 'Net received';

  @override
  String get reportsCollectionsEmptyMessage =>
      'No payments received in this period';

  @override
  String reportsCollectionsBillDateLabel(String date) {
    return 'Bill $date';
  }

  @override
  String get reportsNavInventoryLabel => 'Inventory';

  @override
  String get reportsNavInvoiceStatusLabel => 'ཁྲལ་ཤོག་གནས་ཚུལ།';

  @override
  String get reportsNavReceivablesLabel => 'ལེན་འོས་དངུལ།';

  @override
  String get reportsNavRevenueLabel => 'འབབ་འོང་།';

  @override
  String get reportsNavTaxLabel => 'ཁྲལ།';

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
  String get reportsNoCustomerDataMessage => 'དུས་ཡུན་འདིར་ཉོ་མཁན་གནས་ཚུལ་མེད།';

  @override
  String get reportsNoCustomersMatchSearchMessage =>
      'འཚོལ་བཤེར་འདིར་མཐུན་པའི་ཉོ་མཁན་མེད།';

  @override
  String get reportsNoCustomersWithInvoicesMessage =>
      'ཁྲལ་ཤོག་ཡོད་པའི་ཉོ་མཁན་མེད།';

  @override
  String get reportsNoDueDateLabel => 'དུས་ཚེས་མེད།';

  @override
  String get reportsNoInvoiceDataMessage => 'དུས་ཡུན་འདིར་ཁྲལ་ཤོག་གནས་ཚུལ་མེད།';

  @override
  String get reportsNoInvoicesInPeriodMessage => 'དུས་ཡུན་འདིར་ཁྲལ་ཤོག་མེད།';

  @override
  String get reportsNoInvoicesMatchFilterMessage =>
      'འཚང་བཤེར་འདིར་མཐུན་པའི་ཁྲལ་ཤོག་མེད།';

  @override
  String get reportsNoOutstandingInvoicesMessage => 'ལྷག་བཅོལ་ཁྲལ་ཤོག་མེད།';

  @override
  String get reportsNoProductDataMessage => 'དུས་ཡུན་འདིར་ཐོན་རྫས་གནས་ཚུལ་མེད།';

  @override
  String get reportsNoSalesInPeriodMessage => 'དུས་ཡུན་འདིར་ཚོང་འབྲེལ་མེད།';

  @override
  String get reportsNoStatementActivityMessage =>
      'ཉོ་མཁན་འདིའི་ཐོ་དེབ་བྱ་སྤྱོད་མེད།';

  @override
  String get reportsNoTaxableItemsMessage =>
      'དུས་ཡུན་འདིར་ཁྲལ་འབབ་ཅན་གྱི་རས་ཟོག་མེད།';

  @override
  String get reportsNoTransactionsMessage => 'དུས་ཡུན་འདིར་ལས་འགན་མེད།';

  @override
  String get reportsOpeningLabel => 'འགོ་བརྩམས།';

  @override
  String get reportsOverviewLabel => 'སྤྱི་མཐོང་།';

  @override
  String get reportsPaymentStatusBreakdownTitle => 'འབུལ་བའི་གནས་ཚུལ་དབྱེ་ཞིབ།';

  @override
  String get reportsPeriodSectionLabel => 'དུས་ཡུན།';

  @override
  String get reportsPresetLast30DaysLabel => 'འདས་པའི་ཉིན་༣༠';

  @override
  String get reportsPresetLast3MonthsLabel => 'འདས་པའི་ཟླ་༣';

  @override
  String get reportsPresetLast6MonthsLabel => 'འདས་པའི་ཟླ་༦';

  @override
  String get reportsPresetLastFYLabel => 'འདས་པའི་དངུལ་ལོ།';

  @override
  String get reportsPresetThisFYLabel => 'ད་ལྟའི་དངུལ་ལོ།';

  @override
  String get reportsPresetThisYearLabel => 'ད་ལྟའི་ལོ།';

  @override
  String get reportsProductServiceColumnLabel => 'ཐོན་རྫས/ཞབས་ཞུ།';

  @override
  String get reportsProfitLabel => 'ཁེ་སྐྱེད།';

  @override
  String get reportsQuotationsIssuedLabel => 'སྤེལ་བའི་གོང་ཚིགས།';

  @override
  String get reportsRankByProfitLabel => 'གོ་རིམ། ཁེ་སྐྱེད།';

  @override
  String get reportsRankByRevenueLabel => 'གོ་རིམ། འབབ་འོང་།';

  @override
  String get reportsReferenceColumnLabel => 'ཡིག་ཆའི་ཨང་གྲངས།';

  @override
  String get reportsSalesColumnLabel => 'ཚོང་འབྲེལ།';

  @override
  String get reportsSaveCsvReportTitle => 'CSV སྙན་ཞུ་ཉར་ཚགས།';

  @override
  String get reportsSavePdfReportTitle => 'PDF སྙན་ཞུ་ཉར་ཚགས།';

  @override
  String reportsSavedAtMessage(String path) {
    return 'ཉར་ཚགས་བྱས། $path';
  }

  @override
  String get reportsSelectCustomerTitle => 'ཉོ་མཁན་འདེམས་རོགས།';

  @override
  String get reportsSelectDailyRangeMaxDaysHelpText =>
      'ཚེས་གྲངས་སམ་ཁྱོན་ཚད་འདེམས་རོགས (མང་ཤོས་ཉིན་༣༡)';

  @override
  String get reportsSelectDateRangeMaxYearHelpText =>
      'ཚེས་གྲངས་ཁྱོན་ཚད་འདེམས་རོགས (མང་ཤོས་ལོ་༡)';

  @override
  String get reportsShareLabel => 'ཆ་བགོས།';

  @override
  String reportsShowingInvoicesDatedLabel(String range) {
    return '$rangeཀྱི་ཁྲལ་ཤོག་སྟོན་བཞིན་ཡོད།';
  }

  @override
  String reportsShowingRangeLabel(int start, int end, int total) {
    return '$start – $end / $total';
  }

  @override
  String get reportsSlColumnLabel => 'ཨང་གྲངས།';

  @override
  String get reportsStatementsLabel => 'ཐོ་དེབ་ཚོ།';

  @override
  String get reportsTaxCollectedByRateTitle => 'ཐང་གིས་བསྡུས་པའི་ཁྲལ།';

  @override
  String get reportsTaxCollectedLabel => 'བསྡུས་པའི་ཁྲལ།';

  @override
  String get reportsTaxableAmountLabel => 'Taxable Amount';

  @override
  String get reportsGrossAmountLabel => 'Gross';

  @override
  String get reportsTaxAccrualNote =>
      'Tax charged on invoices dated in this period — accrual basis, before payment.';

  @override
  String get reportsTaxRateBucketsLabel => 'ཁྲལ་ཐང་སྡེ་ཚན།';

  @override
  String get reportsTodayLabel => 'དེ་རིང་།';

  @override
  String reportsTopCustomersByRevenueTitle(int count) {
    return 'འབབ་འོང་གིས་མཐོ་ཤོས་ཉོ་མཁན་$count';
  }

  @override
  String reportsTopProductsByMetricTitle(int count, String metric) {
    return '$metricགིས་མཐོ་ཤོས་ཐོན་རྫས/ཞབས་ཞུ་$count';
  }

  @override
  String get reportsTotalBilledLabel => 'ཁྲལ་ཤོག་སྤྱིའི་གྲངས།';

  @override
  String get reportsTotalCollectedLabel => 'སྤྱིར་བསྡུས།';

  @override
  String reportsTotalInvoicesCountLabel(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ཁྲལ་ཤོག་སྤྱི་$countString',
      one: 'ཁྲལ་ཤོག་སྤྱི་༡',
    );
    return '$_temp0';
  }

  @override
  String get reportsTotalInvoicesLabel => 'ཁྲལ་ཤོག་སྤྱིའི་གྲངས།';

  @override
  String get reportsRealizedProfitLabel => 'Realized Profit';

  @override
  String get reportsTotalProfitLabel => 'ཁེ་སྐྱེད་སྤྱི།';

  @override
  String get reportsTotalTaxCollectedLabel => 'བསྡུས་པའི་ཁྲལ་སྤྱི།';

  @override
  String get reportsTypeColumnLabel => 'རིགས།';

  @override
  String get reportsUnitsSoldColumnLabel => 'བཙོང་བའི་ཆ་ཚན།';

  @override
  String userMgmtLoadErrorMessage(String error) {
    return 'སྤྱོད་མཁན་ལོཌ་བྱེད་སྐབས་ནོར་འཁྲུལ: $error';
  }

  @override
  String get userMgmtAddedMessage => 'སྤྱོད་མཁན་ལེགས་གྲུབ་བསྣན་ཟིན།';

  @override
  String get userMgmtUpdatedMessage => 'སྤྱོད་མཁན་ལེགས་གྲུབ་གསར་སྒྱུར་བྱས་ཟིན།';

  @override
  String userMgmtSaveErrorMessage(String error) {
    return 'སྤྱོད་མཁན་ཉར་ཚགས་སྐབས་ནོར་འཁྲུལ: $error';
  }

  @override
  String get userMgmtChangePasswordTitle => 'གསང་ཨང་བརྗེ་བ།';

  @override
  String userMgmtUserColonLabel(String username) {
    return 'སྤྱོད་མཁན: $username';
  }

  @override
  String get userMgmtCurrentPasswordLabel => 'ད་ལྟའི་གསང་ཨང་།';

  @override
  String get userMgmtCurrentPasswordRequiredMessage => 'ད་ལྟའི་གསང་ཨང་དགོས།';

  @override
  String get userMgmtNewPasswordLabel => 'གསང་ཨང་གསར་པ།';

  @override
  String get userMgmtNewPasswordRequiredMessage => 'གསང་ཨང་གསར་པ་དགོས།';

  @override
  String get userMgmtPasswordMinLengthMessage =>
      'གསང་ཨང་ཉུང་མཐར་ཡིག་འབྲུ་དྲུག་དགོས།';

  @override
  String get userMgmtConfirmNewPasswordLabel => 'གསང་ཨང་གསར་པ་གཏན་འཁེལ་བྱེད།';

  @override
  String get userMgmtConfirmPasswordRequiredMessage =>
      'ཁྱེད་ཀྱི་གསང་ཨང་གཏན་འཁེལ་བྱེད་རོགས།';

  @override
  String get userMgmtPasswordsDoNotMatchMessage => 'གསང་ཨང་མཐུན་མིན།';

  @override
  String get userMgmtPasswordChangedMessage => 'གསང་ཨང་ལེགས་གྲུབ་བརྗེས་ཟིན།';

  @override
  String get userMgmtCurrentPasswordIncorrectMessage => 'ད་ལྟའི་གསང་ཨང་ནོར་བ།';

  @override
  String get userMgmtDeleteUserTitle => 'སྤྱོད་མཁན་བསུབ།';

  @override
  String get userMgmtDeleteUserConfirmLabel =>
      'ཁྱེད་ཀྱིས་སྤྱོད་མཁན་འདི་བསུབ་ངེས་ཡིན་ནམ:';

  @override
  String get userMgmtActionCannotBeUndoneMessage =>
      'བྱ་བ་འདི་ཕྱིར་བསྒྱུར་མི་ཐུབ།';

  @override
  String get userMgmtDeletedMessage => 'སྤྱོད་མཁན་ལེགས་གྲུབ་བསུབས་ཟིན།';

  @override
  String get userMgmtCantDeleteOwnAccountMessage =>
      'ཁྱེད་རང་གི་ཁ་ཡིག་བསུབ་མི་ཐུབ།';

  @override
  String get userMgmtCantDemoteLastAdminMessage =>
      'You can\'t change the role of the only admin';

  @override
  String get userMgmtCantChangeOwnRoleMessage =>
      'You can\'t change your own role';

  @override
  String get userMgmtUsernameTakenMessage => 'That username is already taken';

  @override
  String get userMgmtDeleteSelectedTitle => 'འདེམས་ཟིན་པའི་སྤྱོད་མཁན་བསུབ་ངམ།';

  @override
  String userMgmtBulkDeleteBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'འདིས་སྤྱོད་མཁན $count རྟག་ཏུ་བསུབ་ངེས། བྱ་བ་འདི་ཕྱིར་བསྒྱུར་མི་ཐུབ།',
      one: 'འདིས་སྤྱོད་མཁན 1 རྟག་ཏུ་བསུབ་ངེས། བྱ་བ་འདི་ཕྱིར་བསྒྱུར་མི་ཐུབ།',
    );
    return '$_temp0';
  }

  @override
  String get userMgmtOwnAccountSkippedMessage =>
      'ཁྱེད་རང་གི་ཁ་ཡིག་འདེམས་ཚན་ནང་ཡོད་ཀྱང་གོམ་པ་གཅིག་གྱོགས་ངེས།';

  @override
  String userMgmtBulkDeletedMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'སྤྱོད་མཁན $count བསུབས་ཟིན།',
      one: 'སྤྱོད་མཁན 1 བསུབས་ཟིན།',
    );
    return '$_temp0';
  }

  @override
  String userMgmtBulkDeleteErrorMessage(String error) {
    return 'སྤྱོད་མཁན་བསུབ་སྐབས་ནོར་འཁྲུལ: $error';
  }

  @override
  String get userMgmtTitle => 'སྤྱོད་མཁན་དོ་དམ།';

  @override
  String get userMgmtSubtitle =>
      'མཉེན་ཆས་སྤྱོད་མཁན་དང་འཛུལ་ཞུགས་དབང་ཚད་དོ་དམ་བྱེད།';

  @override
  String get userMgmtAddUserButton => 'སྤྱོད་མཁན་བསྣན།';

  @override
  String get userMgmtSearchHint => 'མིང་ངམ་ལས་འགན་གྱིས་སྤྱོད་མཁན་འཚོལ…';

  @override
  String get userMgmtFilterByRoleTooltip => 'ལས་འགན་གྱིས་འཚག';

  @override
  String get userMgmtAllRolesLabel => 'ལས་འགན་ཡོངས།';

  @override
  String get userMgmtAllLabel => 'ཡོངས།';

  @override
  String userMgmtRoleColonLabel(String role) {
    return 'ལས་འགན: $role';
  }

  @override
  String get userMgmtColUser => 'སྤྱོད་མཁན།';

  @override
  String get userMgmtColRole => 'ལས་འགན།';

  @override
  String get userMgmtYouBadgeLabel => 'ཁྱེད་རང་།';

  @override
  String get userMgmtDeleteSelectedMenuLabel => 'འདེམས་ཟིན་པ་བསུབ།';

  @override
  String get userMgmtBulkActionsTooltip => 'ཚོགས་བཅས་བྱ་བ།';

  @override
  String get userMgmtBulkActionsLabel => 'ཚོགས་བཅས་བྱ་བ།';

  @override
  String userMgmtShowingRangeLabel(int from, int to, int total) {
    return 'སྤྱོད་མཁན $total ནང་ནས $from ནས $to བར་སྟོན།';
  }

  @override
  String get userMgmtNoUsersFoundMessage => 'སྤྱོད་མཁན་མི་རྙེད།';

  @override
  String get userMgmtAddNewUserTitle => 'སྤྱོད་མཁན་གསར་པ་བསྣན།';

  @override
  String get userMgmtEditUserTitle => 'སྤྱོད་མཁན་ཞུ་དག';

  @override
  String get userMgmtUsernameRequiredLabel => 'སྤྱོད་མཁན་མིང་ *';

  @override
  String get userMgmtEnterUsernameHint => 'སྤྱོད་མཁན་མིང་འཇུག';

  @override
  String get userMgmtUsernameRequiredMessage => 'སྤྱོད་མཁན་མིང་དགོས།';

  @override
  String get userMgmtUsernameMinLengthMessage =>
      'སྤྱོད་མཁན་མིང་ཉུང་མཐར་ཡིག་འབྲུ་གསུམ་དགོས།';

  @override
  String get userMgmtPasswordRequiredLabel => 'གསང་ཨང་ *';

  @override
  String get userMgmtEnterPasswordHint => 'གསང་ཨང་འཇུག';

  @override
  String get userMgmtPasswordRequiredMessage => 'གསང་ཨང་དགོས།';

  @override
  String get userMgmtMinimum6CharsMessage => 'ཉུང་མཐར་ཡིག་འབྲུ་དྲུག';

  @override
  String get userMgmtRoleRequiredLabel => 'ལས་འགན *';

  @override
  String get userMgmtRoleRequiredMessage => 'ལས་འགན་དགོས།';

  @override
  String get userMgmtSaveUserButton => 'སྤྱོད་མཁན་ཉར་ཚགས།';

  @override
  String get userMgmtThisIsYourAccountMessage => 'འདི་ཁྱེད་རང་གི་ཁ་ཡིག་ཡིན།';

  @override
  String get invoiceSettingsAppBarTitle => 'ཁྲལ་ཤོག་སྒྲིག་འགོད།';

  @override
  String get invoiceSettingsSavedMessage =>
      'ཁྲལ་ཤོག་སྒྲིག་འགོད་ལེགས་པར་ཉར་ཚགས་བྱས་ཟིན།';

  @override
  String get invoiceSettingsSignatureTooLargeMessage =>
      'མིང་རྟགས་པར་རིས་ནི 2 MB ལས་ཆུང་དགོས།';

  @override
  String get invoiceSettingsWatermarkTooLargeMessage =>
      'ཆུ་རྟགས་པར་རིས་ནི 2 MB ལས་ཆུང་དགོས།';

  @override
  String get invoiceSettingsSectionGeneral => 'སྤྱིར་བཏང་།';

  @override
  String get invoiceSettingsSectionBranding => 'བརྣྡ་མཚོན།';

  @override
  String get invoiceSettingsSectionTax => 'ཁྲལ་དང་ GST';

  @override
  String get invoiceSettingsSectionTitlesLayouts => 'ཁ་བྱང་དང་བཀོད་པ།';

  @override
  String get invoiceSettingsSectionItems => 'ཁྲལ་ཤོག་རས་ཆས།';

  @override
  String get invoiceSettingsSectionSuppliers => 'སྤྲོད་མཁན།';

  @override
  String get settingsEnablePurchaseBillsSuppliersLabel =>
      'ཉོ་ཐོ་དང་སྤྲོད་མཁན་སྤྱོད་ཆོག་པར་བྱེད།';

  @override
  String get settingsEnablePurchaseBillsSuppliersSubtitle =>
      'ཌེཤ་བོརཌ་དཀར་ཆག་ནང་ཉོ་ཐོ་དང་སྤྲོད་མཁན་སྟོན་གྱི་རེད།';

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
  String get invoiceSettingsCustomerFieldsHeader => 'མཉོགས་མིའི་ཡིག་སྒྲོམ།';

  @override
  String get invoiceSettingsCustomerFieldsHint =>
      'མཉོགས་མི་དང་ཚོང་ཐོ་ཐོག་ཐོ་འགོད་བྱེད་ཆོག་པའི་ཞིབ་ཕྲ་གཞན། རེ་རེ་ཁ་ཕྱེ་ཡོད་དུས་ཁོ་ནར་མཉོགས་མི་དང་ཚོང་ཐོའི་རེའུ་མིག་ནང་མངོན་ཞིང་ PDF ཐོག་པར་དུ་འཁོད།';

  @override
  String get invoiceSettingsShippingAddressLabel => 'སྐྱེལ་སའི་གནས་ཡུལ་སོ་སོ།';

  @override
  String get invoiceSettingsShippingAddressSubtitle =>
      'སྐྱེལ་ཡུལ་གྱི་མིང་དང་། ཁ་པར། གནས་ཡུལ་སྣོན། རིན་ཐོའི་གནས་ཡུལ་དང་གཅིག་མཚུངས་ཡིན་ན་སྡེ་ཚན་གཅིག་ཁོ་ན་པར་དུ་འཁོད།';

  @override
  String get invoiceSettingsCustomerDobLabel => 'སྐྱེས་ཚེས།';

  @override
  String get invoiceSettingsCustomerDobSubtitle =>
      'མཉོགས་མིའི་སྐྱེས་ཚེས་ཐོ་འགོད། བཀོད་ཡོད་ན་ལོ་ཚད་དེ་ལས་རྩིས་རྒྱུ།';

  @override
  String get invoiceSettingsCustomerAgeLabel => 'ལོ་ཚད།';

  @override
  String get invoiceSettingsCustomerAgeSubtitle =>
      'མཉོགས་མིའི་ལོ་ཚད་ཐོ་འགོད། སྐྱེས་ཚེས་མེད་དུས་ཁོ་ནར་བེད་སྤྱོད།';

  @override
  String get invoiceSettingsCustomerGenderLabel => 'ཕོ་མོ།';

  @override
  String get invoiceSettingsCustomerGenderSubtitle =>
      'མཉོགས་མིའི་ཕོ་མོ་ཐོ་འགོད། (ཕོ། / མོ། / གཞན།)';

  @override
  String get invoiceSettingsCustomerCustomFieldsLabel =>
      'མཉོགས་མིའི་རང་བཟོས་ཡིག་སྒྲོམ།';

  @override
  String get invoiceSettingsCustomerCustomFieldsSubtitle =>
      'རང་ཉིད་ཀྱི་མཉོགས་མིའི་ཡིག་སྒྲོམ་བཟོས་ཏེ་ (དཔེར་ན། ནད་པའི་ ID དང་ཁྲག་རིགས།) མཉོགས་མི་རེ་རེར་སྐོང་།';

  @override
  String get invoiceSettingsCustomerCustomFieldHint => 'དཔེར་ན། ནད་པའི་ ID';

  @override
  String get invoiceSettingsPrintOnPdfLabel => 'PDF ཐོག་པར་དུ་འཁོད།';

  @override
  String get invoiceSettingsPrintOnPdfSubtitle =>
      'ཡིག་སྒྲོམ་འདི་ཚོང་ཐོའི་ PDF དང་ཚ་ཤུགས་ཤོག་བྱང་ཐོག་མངོན།';

  @override
  String get customFieldPrintedOnPdfTooltip =>
      'PDF ཐོག་པར་དུ་འཁོད་ཡོད། — སྦེད་པར་མནན།';

  @override
  String get customFieldNotPrintedOnPdfTooltip =>
      'PDF ཐོག་པར་དུ་མི་འཁོད། — པར་དུ་འགོད་པར་མནན།';

  @override
  String customFieldMaxReachedHint(int max) {
    return 'ཡིག་སྒྲོམ་མང་ཤོས་ $max བར་སྣོན་ཆོག';
  }

  @override
  String get customerFieldDobLabel => 'སྐྱེས་ཚེས།';

  @override
  String get customerFieldClearDobTooltip => 'སྐྱེས་ཚེས་གསལ་བོར་བཟོ།';

  @override
  String get customerFieldAgeLabel => 'ལོ་ཚད།';

  @override
  String get customerFieldAgeFromDobHelper => 'སྐྱེས་ཚེས་ལས་རྩིས་པ།';

  @override
  String get customerFieldAgeInvalidMessage => 'ལོ་ཚད་ 0 ནས་ 150 བར་འཇུག';

  @override
  String get customerFieldGenderLabel => 'ཕོ་མོ།';

  @override
  String get customerFieldGenderNotSpecified => 'གསལ་བཤད་མེད།';

  @override
  String get customerFieldGenderMale => 'ཕོ།';

  @override
  String get customerFieldGenderFemale => 'མོ།';

  @override
  String get customerFieldGenderOther => 'གཞན།';

  @override
  String get customerFieldShippingSameAsBillingLabel =>
      'སྐྱེལ་སའི་གནས་ཡུལ་རིན་ཐོའི་གནས་ཡུལ་དང་གཅིག་མཚུངས།';

  @override
  String get customerFieldShipToNotPrintedHint =>
      'འདི་འདེམས་ཡོད་རིང་ PDF ཐོག་རིན་ཐོའི་གནས་ཡུལ་ཁོ་ན་པར་དུ་འཁོད།';

  @override
  String get customerFieldShipToHeader => 'སྐྱེལ་ཡུལ།';

  @override
  String get createInvoiceCustomerDetailsDialogTitle => 'མཉོགས་མིའི་ཞིབ་ཕྲ།';

  @override
  String get customerFieldPersonalDetailsHeader => 'སྒེར་གྱི་ཞིབ་ཕྲ།';

  @override
  String get customerFieldAdditionalDetailsHeader => 'ཁ་སྣོན་ཞིབ་ཕྲ།';

  @override
  String get customerFieldCopyFromBillingButton => 'རིན་ཐོ་ནས་འདྲ་བཤུས།';

  @override
  String get customerFieldRecipientNameLabel => 'ལེན་མཁན་གྱི་མིང་།';

  @override
  String get customerFieldRecipientPhoneLabel => 'ལེན་མཁན་གྱི་ཁ་པར།';

  @override
  String get customerFieldShippingAddressLabel => 'སྐྱེལ་སའི་གནས་ཡུལ།';

  @override
  String get customerFieldShippingAddressRequiredMessage =>
      'སྐྱེལ་སའི་གནས་ཡུལ་འཇུག་པའམ། \"རིན་ཐོ་དང་གཅིག་མཚུངས།\" འདེམས།';

  @override
  String get customerMgmtCsvDescShippingName => 'སྐྱེལ་ཡུལ་ལེན་མཁན་གྱི་མིང་།';

  @override
  String get customerMgmtCsvDescShippingPhone => 'སྐྱེལ་ཡུལ་ལེན་མཁན་གྱི་ཁ་པར།';

  @override
  String get customerMgmtCsvDescShippingAddress =>
      'སྐྱེལ་སའི་གནས་ཡུལ། སྟོང་པ་ = རིན་ཐོ་དང་གཅིག་མཚུངས།';

  @override
  String get customerMgmtCsvDescDob =>
      'སྐྱེས་ཚེས། yyyy-MM-dd (དཔེར་ན། 1990-06-15)';

  @override
  String get customerMgmtCsvDescAge => 'ལོ་གྲངས། (dob སྟོང་པ་ཡིན་དུས་ཁོ་ན།)';

  @override
  String get customerMgmtCsvDescGender => 'male, female ཡང་ན་ other';

  @override
  String get customerMgmtCsvDescCustomField =>
      'མཉོགས་མིའི་རང་བཟོས་ཡིག་སྒྲོམ་རེ་རེར་སྟར་པ་གཅིག ཁ་བྱང་ custom:<ཡིག་སྒྲོམ་གྱི་མིང་> (དཔེར་ན། custom:Patient ID)';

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
  String get invoiceSettingsPrefixLabel => 'ཁྲལ་ཤོག་སྔོན་སྐྱོན།';

  @override
  String get invoiceSettingsStartingNumberHelper =>
      'ཁྲལ་ཤོག་དང་པོ་འདི་ནས་འགོ་ཚུགས།';

  @override
  String get invoiceSettingsStartingNumberLockedMessage =>
      'ཁྲལ་ཤོག་ཡོད་བཞིན་དུ་འགོ་ཙམ་གྲངས་བརྗེ་མི་ཐུབ། ཁྲལ་ཤོག/ཚོང་གྲངས་ཆ་ཚང་ (ཧྲོག་མ་ཚུད) རྟག་ཏུ་བསུབ་ནས་ཡང་བསྐྱར་ཐབས་ཤེས་གནང་རོགས།';

  @override
  String get invoiceSettingsQuantityColumnLabel => 'གྲངས་ཀ་སྟེང་མིང་།';

  @override
  String get invoiceSettingsAdditionalInfoLabel => 'ཆ་འཕྲིན་གཞན།';

  @override
  String get invoiceSettingsThankYouNoteLabel => 'ཐུགས་རྗེ་ཆེའི་ཟུར་བཤད།';

  @override
  String get invoiceSettingsHideInvoiceNumberLabel =>
      'སྔར་སྒྲིག་གིས་ཁྲལ་ཤོག་གྲངས་སྦས་པ།';

  @override
  String get invoiceSettingsHideInvoiceNumberSubtitle =>
      'ཁྲལ་ཤོག་གསར་བཟོའི་སྐབས་ \"PDF ནང་ཁྲལ་ཤོག་གྲངས་སྦས་པ\" སྔར་སྒྲིག་ཏུ་སྒྲིག་རོགས།';

  @override
  String get invoiceSettingsTaxRateHint => 'དཔེར་ན 18';

  @override
  String get invoiceSettingsTaxRateHelper => 'ཁྲལ་ཤོག་གསར་པར་ཁྱབ།';

  @override
  String get invoiceSettingsTaxEnabledLabel => 'སྔར་སྒྲིག་གིས་ཁྲལ་སྒོ་ཕྱེ་བ།';

  @override
  String get invoiceSettingsTaxEnabledSubtitle =>
      'ཁྲལ་ཤོག་གསར་བཟོའི་སྐབས་སྔར་སྒྲིག་གིས་ཁྲལ་མཚོན་བྱེད་སྒོ་ཕྱེ་རོགས།';

  @override
  String get invoiceSettingsTaxModeLabel => 'སྔར་སྒྲིག་ཁྲལ་ཚད་ཐབས་ལམ།';

  @override
  String get invoiceSettingsAppliesNewInvoicesOnly =>
      'ཁྲལ་ཤོག་གསར་པར་མ་གཏོགས་མི་ཁྱབ།';

  @override
  String get invoiceSettingsTaxModeGlobal => 'ཡོངས་ཁྱབ།';

  @override
  String get invoiceSettingsTaxModePerItem => 'རས་ཆས་རེ་རེར།';

  @override
  String get invoiceSettingsShowGstFieldsLabel => 'GST ཐིག་ཁྲམ་སྟོན་པ།';

  @override
  String get invoiceSettingsShowGstFieldsSubtitle =>
      'ཁྲལ་ཤོག PDF དང CSV ཕྱིར་འདྲེན་ནང GSTIN ཐིག་ཁྲམ (HSN/SAC) སྟོན་རོགས།';

  @override
  String get invoiceSettingsShowCgstSgstLabel => 'CGST/SGST སྟོན་པ།';

  @override
  String get invoiceSettingsShowCgstSgstSubtitle =>
      'ཁྲལ་ཤོག་ནང་ཁྲལ་ལ CGST + SGST ལ་དབྱེ་བ (རྒྱ་གར་ཁོ་ནར)།';

  @override
  String get invoiceSettingsDefaultGstTitleLabel =>
      'སྔར་སྒྲིག GST ཁྲལ་ཤོག་མགོ་མིང་།';

  @override
  String get invoiceSettingsDefaultTaxTitleLabel =>
      'སྔར་སྒྲིག་ཁྲལ་ཤོག་མགོ་མིང་།';

  @override
  String get invoiceSettingsGstTitleHelperGst =>
      'ཁྲལ་ཤོག་གསར་པར་སྔོན་འདེམས་ — དཔེར་ན GST Composition Scheme ཚོང་པ་ཚོར \"Bill of Supply\"';

  @override
  String get invoiceSettingsGstTitleHelperGeneric =>
      'ཁྲལ་ཤོག་གསར་པར་སྔོན་འདེམས།';

  @override
  String get quotationTitleEstimateLabel => 'ཚོད་དཔག';

  @override
  String get quotationTitleProformaLabel => 'སྔོན་འགྲོའི་ཁྲལ་ཤོག';

  @override
  String get createInvoiceQuotationTitleLabel => 'ཡིག་ཆའི་མགོ་མིང་།';

  @override
  String get invoiceSettingsDefaultQuotationTitleLabel =>
      'སྔོན་སྒྲིག་རིན་གྲངས་མགོ་མིང་།';

  @override
  String get invoiceSettingsQuotationTitleHelper =>
      'རིན་གྲངས་གསར་པར་སྔོན་འདེམས།';

  @override
  String get invoiceSettingsShowRoundOffLabel => 'ཟླུམ་བསྒྱུར་སྟོན་པ།';

  @override
  String get invoiceSettingsComputerGeneratedNoteLabel =>
      'གློག་ཀླད་ཀྱིས་བཟོས་པའི་ཡི་གེ་ཕྲེང་།';

  @override
  String get invoiceSettingsComputerGeneratedNoteSubtitle =>
      'PDF དང་འཛིན་ཤོག་རེ་རེའི་མཇུག་ཏུ་ \"This is a computer-generated invoice.\" (ཡིག་ཆའི་ཁ་བྱང་དང་བཅས་) པར་འདེབས་བྱེད། མ་དཔེ་ཚང་མར།';

  @override
  String get invoiceSettingsShowRoundOffSubtitle =>
      'ཁྲལ་ཤོག PDF ནང་ཟླུམ་བསྒྱུར་ཐིག་དང་དངུལ་གྲངས་ཡོངས་སུ (ཉེ་འདབས་སུ) དང་ཡི་གེར་བཀོད་པའི་དངུལ་གྲངས་སྟོན་རོགས།';

  @override
  String get invoiceSettingsShowAliasNameLabel => 'PDF ནང་མིང་གཞན་སྟོན་པ།';

  @override
  String get invoiceSettingsShowAliasNameSubtitle =>
      'ཐོན་རྫས་ཀྱི་ངོ་མའི་མིང་ཚབ་ PDF ནང་ས་གནས་སྐད་ཡིག་གི་མིང་གཞན (སྒྲིག་ཡོད་ན) པར་སྐྲུན་རོགས།';

  @override
  String get invoiceSettingsShowDescriptionLabel =>
      'ཐོན་རྫས་ཀྱི་འགྲེལ་བཤད་སྟོན་པ།';

  @override
  String get invoiceSettingsShowDescriptionSubtitle =>
      'A4 PDF ནང་ཅ་དངོས་རེ་རེའི་འགྲེལ་བཤད་དེའི་འོག་ཏུ་གྲལ་ཐིག་གཅིག་ཏུ་པར་སྐྲུན་བྱེད་པ (ཚ་དྲོད་ཟིན་ཐོ་ནང་མིན)';

  @override
  String get invoiceSettingsDescriptionNewLineLabel =>
      'Description on a New Line';

  @override
  String get invoiceSettingsDescriptionNewLineSubtitle =>
      'Print the description as a full-width row below the item instead of a line under its name';

  @override
  String get invoiceSettingsAllowFractionalQtyLabel => 'ཆ་ཤས་གྲངས་ཀ་ཆོག་པ།';

  @override
  String get invoiceSettingsAllowFractionalQtySubtitle =>
      'ཆ་ཤས་གྲངས་ཀ་སྒོ་ཕྱེ་བ (དཔེར་ན 1.5 ཆུ་ཚོད, 0.5 ཀི་ལོ)';

  @override
  String get invoiceSettingsShowQuantityLabel => 'གྲངས་ཀ་ཐིག་སྟོན་པ།';

  @override
  String get invoiceSettingsShowQuantitySubtitle =>
      'ཞབས་ཞུའི་ཁྲལ་ཤོག་ལ་གྲངས་ཀ་སྦས་པ; རིན་གོང་ཐིག་ \"དར་ཚད\" ལ་བསྒྱུར།';

  @override
  String get invoiceSettingsShowDiscountLabel => 'ཐོ་ཕབས་ཐིག་སྟོན་པ།';

  @override
  String get invoiceSettingsShowDiscountSubtitle =>
      'རས་ཆས་ཐོག་གི་ཐོ་ཕབས་མི་བེད་སྤྱོད་པའི་སྤྱི་སྤྱོད་པར་ཐོ་ཕབས་ཐིག་སྦས་པ།';

  @override
  String get invoiceSettingsShowTypeTagLabel => 'ཐོན་རྫས/ཞབས་ཞུའི་ཏོག་སྟོན་པ།';

  @override
  String get invoiceSettingsShowTypeTagSubtitle =>
      'ཁྲལ་ཤོག་རས་ཆས་རེ་རེར་ཐོན་རྫས/ཞབས་ཞུའི་ཏོག་སྟོན་པའམ་སྦས་པ།';

  @override
  String get invoiceSettingsAllowDuplicateItemsLabel =>
      'ཁྲལ་ཤོག་རས་ཆས་ལར་སྣང་ཆོག་པ།';

  @override
  String get invoiceSettingsAllowDuplicateItemsSubtitle =>
      'ཐོན་རྫས་གཅིག་ཁྲལ་ཤོག་ཐོག་ལན་གཅིག་ལས་མང་བར་སྣོན་ཆོག་པ།';

  @override
  String get invoiceSettingsShowPrevBalanceLabel => 'སྔོན་གྱི་ལྷག་དངུལ་སྟོན་པ།';

  @override
  String get invoiceSettingsShowPrevBalanceSubtitle =>
      'ཁྲལ་ཤོག PDF ནང་བརྩིས་བྱས་པའི་སྔོན་གྱི་ལྷག་དངུལ་སྟོན་རོགས།';

  @override
  String get invoiceSettingsLogoPositionLabel => 'ཚོང་ལས་མཚོན་རྟགས་གནས་ས།';

  @override
  String get invoiceSettingsLogoSizeLabel => 'ཚོང་ལས་མཚོན་རྟགས་ཚད།';

  @override
  String get commonLeftLabel => 'གཡོན།';

  @override
  String get commonRightLabel => 'གཡས།';

  @override
  String get invoiceSettingsSignatureImageLabel => 'མིང་རྟགས་པར་རིས།';

  @override
  String get invoiceSettingsSignatureImageSubtitle =>
      'ཁྲལ་ཤོག་ཐོག་དབང་ཚད་མིང་རྟགས་སུ་པར་སྐྲུན།';

  @override
  String get invoiceSettingsImageFormatHint => 'PNG, JPG འམ JPEG — མང་མཐར 2 MB';

  @override
  String get invoiceSettingsChangeSignatureButton => 'མིང་རྟགས་བརྗེ་བ།';

  @override
  String get invoiceSettingsUploadSignatureButton => 'མིང་རྟགས་སྤར་གཞུག';

  @override
  String get invoiceSettingsSignatureSizeLabel => 'མིང་རྟགས་ཚད།';

  @override
  String get invoiceSettingsSignaturePositionLabel => 'མིང་རྟགས་གནས་ས།';

  @override
  String get invoiceSettingsWatermarkImageLabel => 'ཆུ་རྟགས་པར་རིས།';

  @override
  String get invoiceSettingsWatermarkImageSubtitle =>
      'ཁྲལ་ཤོག PDF ཐོག་སྟོན (མེ་འཁོར་ལག་དེབ་ཐོག་མི་འཁོད)';

  @override
  String get invoiceSettingsChangeWatermarkButton => 'ཆུ་རྟགས་བརྗེ་བ།';

  @override
  String get invoiceSettingsUploadWatermarkButton => 'ཆུ་རྟགས་སྤར་གཞུག';

  @override
  String get invoiceSettingsWatermarkPlacementLabel => 'ཆུ་རྟགས་འཇོག་ས།';

  @override
  String get invoiceSettingsWatermarkPlacementItemsTable => 'རས་ཆས་ཐིག་ཁྲམ།';

  @override
  String get invoiceSettingsWatermarkPlacementFullPage => 'ཤོག་ངོས་ཧྲིལ་པོ།';

  @override
  String invoiceSettingsOpacityLabel(int value) {
    return 'གསལ་མིན: $value%';
  }

  @override
  String invoiceSettingsPercentValueLabel(int value) {
    return '$value%';
  }

  @override
  String get invoiceSettingsPromoTitle =>
      'ཁྱེད་ཀྱི་ཁྲལ་ཤོག་ཐོག་ཐིག་ཁྲམ་མང་བ་དགོས་སམ།';

  @override
  String get invoiceSettingsPromoBody =>
      'PO གྲངས, ལས་གཞིའི་ཨང་རྟགས, ལས་ཁུངས, འམ་ཐིག་ཁྲམ་གཞན་དང་ག་ར་སྣོན་རོགས།';

  @override
  String get invoiceSettingsPromoButton => 'གདམ་ག་ལྟ་བ།';

  @override
  String get pdfSettingsTitle => 'PDF སྒྲིག་འགོད།';

  @override
  String get pdfSettingsSubtitle =>
      'ཁྲལ་ཤོག་དང་། ཁྲལ་གོང་། ཁྲལ་འབུལ་ཤོག་གི་ PDF དཔེ་གཞི་སྒྲིག་འགོད་བྱེད་རོགས།';

  @override
  String get pdfSettingsResetToDefaultButton => 'སྔར་སྒྲིག་ལ་ལོག';

  @override
  String get pdfSettingsSaveSettingsButton => 'སྒྲིག་འགོད་ཉར་ཚགས།';

  @override
  String get pdfSettingsTemplatesLabel => 'དཔེ་གཞིའི་ཐོ།';

  @override
  String pdfSettingsNoTemplatesForPageSizeMessage(String pageSize) {
    return '$pageSize དོན་དུ་དཔེ་གཞི་མེད།';
  }

  @override
  String get pdfSettingsSavedSnackbar => 'PDF སྒྲིག་འགོད་ཉར་ཚགས་བྱས་ཟིན།';

  @override
  String get commonActiveLabel => 'ད་ལྟ་བཀོལ་བཞིན།';

  @override
  String get commonUnavailableLabel => 'མི་འཐུས།';

  @override
  String get pdfSettingsDisplayOptionsLabel => 'མངོན་པའི་གདམ་ཁ།';

  @override
  String get pdfSettingsShowTotalQtyRowLabel =>
      'ཡོངས་བསྡོམས་གྲངས་ཀའི་གྲལ་བ་སྟོན།';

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
  String get pdfSettingsItemLayoutLabel => 'རྣམ་གྲངས་བཀོད་པ།';

  @override
  String get pdfSettingsItemLayoutTableLabel => 'རེའུ་མིག';

  @override
  String get pdfSettingsItemLayoutDetailedLabel => 'ཞིབ་ཕྲ།';

  @override
  String get pdfSettingsItemLayoutHelpText =>
      'རེའུ་མིག: རྣམ་གྲངས་རེར་གྲལ་བ་གཅིག (Sl/མིང་/གྲངས་ཀ/གོང་ཚད/བསྡོམས). ཞིབ་ཕྲ: མིང་རང་གི་གྲལ་བར་, དེ་ནས་གྲངས་ཀ/གོང་ཚད/བསྡོམས་འོག་ཏུ།';

  @override
  String get pdfSettingsCompanyNameSizeLabel => 'ཚོང་ལས་མིང་གི་ཚད།';

  @override
  String get pdfSettingsFontSizeLabel => 'PDF ཡི་གེའི་ཚད།';

  @override
  String get pdfMarginLabel => 'ཤོག་ངོས་ཀྱི་མཐའ་སྟོང་།';

  @override
  String get pdfMarginTemplate => 'དཔེ་གཞི་རང་གི';

  @override
  String get pdfMarginNarrow => 'དོག་པོ། (5 mm)';

  @override
  String get pdfMarginNormal => 'རྒྱུན་ལྡན། (8 mm)';

  @override
  String get pdfMarginWide => 'ཡངས་པོ། (15 mm)';

  @override
  String get pdfLetterheadTopLabel => 'ཡིག་མགོའི་ཆེད་སྟེང་གི་བར་སྟོང་།';

  @override
  String pdfLetterheadTopHelp(int max) {
    return 'སྔོན་ནས་པར་བསྐྲུན་བྱས་པའི་ཡིག་མགོའི་ཤོག་བུའི་ཆེད་ཤོག་ངོས་རེ་རེར་བར་སྟོང་ཁ་སྣོན། (0–$max mm)། ཚ་ཤུགས་རྩིས་ཤོག་ལ་མི་བེད།';
  }

  @override
  String get pdfSettingsSectionSizesLabel => 'སྡེ་ཚན་གྱི་ཚད།';

  @override
  String get pdfSettingsDocTitleSizeLabel => 'ཡིག་ཆའི་མགོ་མིང་གི་ཚད།';

  @override
  String get pdfSettingsTableHeaderSizeLabel => 'རེའུ་མིག་མགོ་བྱང་གི་ཚད།';

  @override
  String get pdfSettingsTableItemsSizeLabel => 'རེའུ་མིག་དངོས་པོའི་ཚད།';

  @override
  String get pdfSettingsTotalsSizeLabel => 'བསྡོམས་འབོར་གྱི་ཚད།';

  @override
  String get pdfFontSizeSameAsOverallLabel => 'ཡོངས་ཁྱབ་དང་མཚུངས།';

  @override
  String get pdfSettingsThemeColorLabel => 'བཀོད་པའི་ཚོན་མདོག';

  @override
  String get pdfSettingsHexErrorText => '#RRGGBB བེད་སྤྱོད་གནང་རོགས།';

  @override
  String get pdfSettingsPickColorTooltip => 'ཚོན་མདོག་འདེམས་བྱེད་ཁ་ཕྱེ།';

  @override
  String get pdfSettingsPickThemeColorDialogTitle => 'བཀོད་པའི་ཚོན་མདོག་འདེམས།';

  @override
  String get pdfSettingsPreviewDisclaimer =>
      'མཐའ་མའི་ PDF ནང་མངོན་པ་དེ་ཅུང་ཟད་མི་འདྲ་སྲིད།';

  @override
  String get pdfSettingsCustomTemplatePromoTitle => 'རང་སྒྲིག་དཔེ་གཞི་འདོད་དམ?';

  @override
  String get pdfSettingsCustomTemplatePromoBody =>
      'ཁྱེད་ཀྱི་བརྣད་དང་མཐུན་པའི་བཀོད་པ་ཐོབ་པ — ཚོན་མདོག་, ཡིག་གཟུགས་, བཀོད་པ་བཅས།';

  @override
  String get pdfSettingsCustomizationOptionsButton => 'རང་སྒྲིག་གདམ་ཁ།';

  @override
  String get pdfTemplateClassicName => 'ཁྲིམས་སྲོལ།';

  @override
  String get pdfTemplateClassicDescription =>
      'བཀོད་པ་གསལ་པོ་ཡོད་པའི་སྲོལ་རྒྱུན་བཀོད་པ།';

  @override
  String get pdfTemplateModernName => 'དེང་རབས།';

  @override
  String get pdfTemplateModernDescription =>
      'དེང་རབས་བཀོད་སྟངས་ཅན་གྱི་མགོ་ཡིག་ལྕགས་རིང་།';

  @override
  String get pdfTemplateMinimalName => 'ཉུང་ཤོས།';

  @override
  String get pdfTemplateMinimalDescription => 'ཡལ་བར་མི་འགྲོ་བའི་ཟུར་ཙམ།';

  @override
  String get pdfTemplateExecutiveName => 'འགོ་ཁྲིད།';

  @override
  String get pdfTemplateExecutiveDescription =>
      'ཁྲལ་བརྒྱབ་རིམ་པ་ལེགས་པོའི་ཚོང་ལས་ཆེན་པོའི་བཀོད་པ།';

  @override
  String get pdfTemplateCompactName => 'ཉུང་བསྡུས།';

  @override
  String get pdfTemplateCompactDescription =>
      'A6 པར་སྐྲུན་ལ་འོས་པའི་ཐོན་ཁུངས་ཉུང་བའི་ཁྲལ་འབུལ་ཤོག་བཀོད་པ།';

  @override
  String get pdfTemplateThermalName => 'དྲོད་ཤུགས།';

  @override
  String get pdfTemplateThermalDescription =>
      '80mm དང་ 58mm དྲོད་ཤུགས་པར་འཕྲུལ་ལ་འོས་པའི་ཕྲ་མོའི་ཁྲལ་འབུལ་ཤོག་བཀོད་པ།';

  @override
  String get pdfTemplateGridClassicName => 'རེའུ་མིག་སྲོལ་རྒྱུན།';

  @override
  String get pdfTemplateGridClassicDescription =>
      'A4, A5 དང་ A6 ལ་འོས་པའི་རྙིང་གནས་མཚམས་ཐིག་ཅན་གྱི་ཐིག་ཁྲམ་ཁྲལ་ཤོག';

  @override
  String get companyInfoAppBarTitle => 'ཚོང་ལས་ཆ་འཕྲིན།';

  @override
  String get companyInfoUploadLogoLabel => 'མཚོན་རྟགས་སྤོར་བ།';

  @override
  String get companyInfoClickToBrowseLabel => 'བརྟག་ཞིབ་བྱེད་པར་མནན་རོགས།';

  @override
  String get companyInfoRemoveLogoButton => 'མཚོན་རྟགས་བསུབ།';

  @override
  String get companyInfoShowOnPdfLabel => 'PDF ནང་སྟོན།';

  @override
  String get companyInfoLogoRequirementsHint =>
      'མཐོ་ཚད 1080×1080 px · 2 MB\nPNG ཡང་ན JPG རྐྱང་པ།';

  @override
  String get companyInfoLogoSectionLabel => 'ཚོང་ལས་མཚོན་རྟགས།';

  @override
  String get companyInfoDetailsSectionLabel => 'ཚོང་ལས་ཞིབ་ཕྲ།';

  @override
  String get companyInfoBusinessTypeSectionLabel => 'ཚོང་ལས་རིགས།';

  @override
  String get companyInfoPaymentSettingsSectionLabel => 'འཇལ་བའི་སྒྲིག་འགོད།';

  @override
  String get companyInfoUpiAccountsSectionLabel => 'UPI རྩིས་ཁྲ།';

  @override
  String get companyInfoBankAccountsSectionLabel => 'དངུལ་ཁང་རྩིས་ཁྲ།';

  @override
  String get fieldGstinLabel => 'GSTIN';

  @override
  String get fieldTaxVatNoLabel => 'ཁྲལ/VAT ཨང་གྲངས།';

  @override
  String get fieldPanLabel => 'PAN';

  @override
  String get fieldTinLabel => 'TIN';

  @override
  String get fieldVatRegNoLabel => 'VAT ཐོ་འགོད་ཨང་གྲངས།';

  @override
  String get companyInfoFssaiCodeLabel => 'FSSAI ཨང་རྟགས།';

  @override
  String get companyInfoRegistrationsSectionLabel => 'ཐོ་འགོད་གཞན།';

  @override
  String get companyInfoRegistrationsHint =>
      'ཁྲལ་ཨང་གི་འོག་ཏུ་པར་འདེབས་བྱེད་པའི་ཆོག་མཆན་ནམ་ཐོ་འགོད་ཨང་རྟགས། དཔེར་ན། CIN, Udyam No., སྨན་ཆོག་མཆན་ཨང་། མང་མཐའ་ ༤།';

  @override
  String get companyInfoRegistrationNumberLabel => 'ཨང་རྟགས།';

  @override
  String get companyInfoAddRegistrationButton => 'ཐོ་འགོད་ཁ་སྣོན།';

  @override
  String get companyInfoPhoneHelperText =>
      'ཨང་གྲངས་མང་པོ: ཚེག་ཤད་ཀྱིས་དབྱེ་རོགས།';

  @override
  String get fieldWebsiteLabel => 'དྲྭ་ཚིགས།';

  @override
  String get companyInfoBusinessTypeTitle => 'ཚོང་ལས་རིགས།';

  @override
  String get companyInfoBusinessTypeSubtitle =>
      'ཐོན་རྫས་ཐོ་དང་ཁྲལ་ཤོག་ནང་གི་རིགས་གདམ་ཁ་ཚོད་འཛིན་བྱེད།';

  @override
  String get labelBoth => 'གཉིས་ཀ།';

  @override
  String get companyInfoSetAsDefaultTooltip => 'སྔར་སྒྲིག་བཟོ།';

  @override
  String get companyInfoUpiIdLabel => 'UPI ID';

  @override
  String get companyInfoAddUpiAccountButton => 'UPI རྩིས་ཁྲ་སྣོན།';

  @override
  String get paymentQrSourceUpi => 'UPI ID ནས་བཟོ།';

  @override
  String get paymentQrSourceImage => 'QR པར་རིས་ཡར་འཇུག';

  @override
  String get paymentQrSourceHelp =>
      'UPI QR ཡི་ཚབ་ཏུ་རང་གི་ QR (PayPal, Wise, དངུལ་ཁང་ QR...) བེད་སྤྱོད་གཏོང་། ཐོ་ཡིག་རེ་རེར་གཅིག་འདེམས།';

  @override
  String get paymentQrSourceUpiHelp =>
      'ཁྱེད་ཀྱི་ UPI ID ནས་ཐོ་ཡིག་གི་དངུལ་གྲངས་བཀང་བའི་ UPI QR བཟོ། ཐོ་ཡིག་རེ་རེར་གཅིག་འདེམས།';

  @override
  String get companyInfoPaymentQrSectionLabel => 'དངུལ་སྤྲོད་ QR པར་རིས།';

  @override
  String get companyInfoAddPaymentQrButton => 'QR པར་རིས་སྣོན།';

  @override
  String get companyInfoPaymentQrLabelHint =>
      'དཔེར་ན། PayPal བརྒྱུད་དངུལ་སྤྲོད།';

  @override
  String get createInvoicePaymentQrLabel => 'དངུལ་སྤྲོད་ QR';

  @override
  String get paymentQrDefaultTitle => 'དངུལ་སྤྲོད་ཆེད་ཞིབ་བཤེར།';

  @override
  String get companyInfoShowQrToggleTitle => 'ཁྲལ་ཤོག་ནང་ QR ཨང་རྟགས་སྟོན།';

  @override
  String get companyInfoShowQrToggleSubtitle =>
      'བཟོས་པའི་ PDF ནང་འཇལ་བའི QR ཨང་རྟགས་སྣོན།';

  @override
  String get companyInfoShowBankDetailsToggleTitle =>
      'ཁྲལ་ཤོག་ནང་དངུལ་ཁང་ཞིབ་ཕྲ་སྟོན།';

  @override
  String get companyInfoShowBankDetailsToggleSubtitle =>
      'བཟོས་པའི PDF ནང་དངུལ་ཁང་རྩིས་ཁྲའི་ཞིབ་ཕྲ་དཔར་སྐྲུན།';

  @override
  String get fieldBankNameLabel => 'དངུལ་ཁང་མིང་།';

  @override
  String get fieldAccountNumberLabel => 'རྩིས་ཁྲ་ཨང་གྲངས།';

  @override
  String get fieldIfscCodeLabel => 'IFSC ཨང་རྟགས།';

  @override
  String get fieldIbanLabel => 'IBAN';

  @override
  String get companyInfoAddBankAccountButton => 'དངུལ་ཁང་རྩིས་ཁྲ་སྣོན།';

  @override
  String get companyInfoEditBankAccountTitle => 'དངུལ་ཁང་རྩིས་ཁྲ་ཞུ་དག';

  @override
  String get fieldBankAccountNameLabel => 'རྩིས་ཁྲའི་མིང་།';

  @override
  String get tooltipShowOnInvoicePdf => 'ཁྲལ་ཤོག PDF ནང་སྟོན།';

  @override
  String get companyInfoSavedSuccessMessage =>
      'ཚོང་ལས་ཆ་འཕྲིན་ལེགས་པར་ཉར་ཚགས་བྱུང་།';

  @override
  String get companyInfoImageTooLargeMessage =>
      'པར་རིས་ཡིག་ཆ་ 2 MB ལས་ཉུང་དགོས།';

  @override
  String get companyInfoInvalidImageMessage => 'ནུས་མེད་པའི་པར་རིས་ཡིག་ཆ།';

  @override
  String get companyInfoCmykImageMessage =>
      'པར་འདི་ CMYK ཚོན་མདོག་ཡིན་པས་རྒྱབ་སྐྱོར་མེད། PNG ལ་ཉར་ནས་ཡང་བསྐྱར་སྐྱེལ་འཇུག་གནང་རོགས།';

  @override
  String get companyInfoImageDimensionsMessage =>
      'པར་རིས་མཐོ་ཚད་ 1080x1080 པིག་སེལ་ལས་མི་བརྒལ་བ་དགོས།';

  @override
  String get companyInfoHintExampleBankName => 'དཔེར་ན HDFC དངུལ་ཁང་།';

  @override
  String get companyInfoHintExampleAccountLabel => 'དཔེར་ན གཙོ་བོའི་རྩིས་ཁྲ།';

  @override
  String get actionConfirm => 'ངེས་གཏན།';

  @override
  String get actionShare => 'མཉམ་སྤྱོད།';

  @override
  String get appInfoTitle => 'མཉེན་ཆས་ཆ་འཕྲིན།';

  @override
  String get appInfoAppDetailsTitle => 'ཆེད་ལས་ཞིབ་ཕྲ།';

  @override
  String get appInfoAppNameLabel => 'ཆེད་ལས་མིང་།';

  @override
  String get appInfoVersionLabel => 'པར་གཞི།';

  @override
  String get appInfoLicenseLabel => 'ཆོག་མཆན།';

  @override
  String get appInfoDeveloperTitle => 'འཕེལ་སྤེལ་བ།';

  @override
  String get appInfoDeveloperLabel => 'འཕེལ་སྤེལ་བ།';

  @override
  String get appInfoSupportEmailLabel => 'རོགས་རམ་གློག་འཕྲིན།';

  @override
  String appInfoFooterCopyright(int year, String developer, String license) {
    return '© $year $developer  |  $license ཆོག་མཆན་འོག་ཏུ་སྤེལ།';
  }

  @override
  String get appInfoCheckingLabel => 'ཞིབ་བཤེར་བྱེད་བཞིན།';

  @override
  String get appInfoUpdateAvailableLabel => 'གསར་སྒྱུར་ཡོད།';

  @override
  String get appInfoUpToDateLabel => 'དུས་མཐུན།';

  @override
  String get appInfoCheckFailedLabel => 'ཞིབ་བཤེར་མ་གྲུབ།';

  @override
  String get appInfoUpdatesTitle => 'གསར་སྒྱུར།';

  @override
  String get appInfoCurrentVersionLabel => 'ད་ལྟའི་པར་གཞི།';

  @override
  String get appInfoLatestVersionLabel => 'གསར་ཤོས་པར་གཞི།';

  @override
  String get appInfoCheckNowButton => 'ད་ལྟ་ཞིབ་བཤེར།';

  @override
  String get backupManagementTitle => 'ཉར་ཚགས་འཛིན་སྐྱོང་།';

  @override
  String get backupCreateDbButton => 'DB ཉར་ཚགས་བཟོ།';

  @override
  String get backupExportJsonButton => 'JSON ཕྱིར་འདྲེན།';

  @override
  String get backupImportButton => 'ཉར་ཚགས་ནང་འདྲེན།';

  @override
  String get backupNoBackupsFoundMessage => 'ཉར་ཚགས་མ་རྙེད།';

  @override
  String backupSizeLabel(String size) {
    return 'ཆེ་ཆུང་། $size';
  }

  @override
  String backupCreatedLabel(String date) {
    return 'བཟོས་དུས། $date';
  }

  @override
  String backupLoadErrorMessage(String error) {
    return 'ཉར་ཚགས་འདེད་འཐེན་མ་གྲུབ། $error';
  }

  @override
  String get backupCreatedSuccessMessage => 'ཉར་ཚགས་ལེགས་པར་བཟོས་སོང་།';

  @override
  String backupCreateErrorMessage(String error) {
    return 'ཉར་ཚགས་བཟོ་བ་མ་གྲུབ། $error';
  }

  @override
  String get backupRestoreConfirmTitle => 'ཉར་ཚགས་སོར་ཆུད།';

  @override
  String get backupRestoreConfirmBody =>
      'འདིས་ད་ལྟའི་གྲངས་འཛིན་ཚང་མ་ཉར་ཚགས་ཀྱིས་ཚབ་བརྗེ་བྱེད། ངེས་པར་དུ་འདོད་དམ།';

  @override
  String backupRestoreErrorMessage(String error) {
    return 'ཉར་ཚགས་སོར་ཆུད་མ་གྲུབ། $error';
  }

  @override
  String get backupDeleteConfirmTitle => 'ཉར་ཚགས་བསུབ།';

  @override
  String get backupDeleteConfirmBody =>
      'ཁྱེད་ཀྱིས་ཉར་ཚགས་འདི་བསུབ་འདོད་ངེས་སམ།';

  @override
  String get backupDeletedSuccessMessage => 'ཉར་ཚགས་ལེགས་པར་བསུབས་སོང་།';

  @override
  String get backupDeleteFailedMessage => 'ཉར་ཚགས་བསུབ་མ་གྲུབ།';

  @override
  String backupDeleteErrorMessage(String error) {
    return 'ཉར་ཚགས་བསུབ་མ་གྲུབ། $error';
  }

  @override
  String get backupSavedToDownloadsMessage =>
      'ཉར་ཚགས་འདེད་འཐེན་ཡིག་སྣོད་དུ་ཉར་ཚགས་བྱས།';

  @override
  String backupDownloadErrorMessage(String error) {
    return 'ཉར་ཚགས་འདེད་འཐེན་མ་གྲུབ། $error';
  }

  @override
  String backupShareErrorMessage(String error) {
    return 'ཉར་ཚགས་མཉམ་སྤྱོད་མ་གྲུབ། $error';
  }

  @override
  String backupImportErrorMessage(String error) {
    return 'ཉར་ཚགས་ནང་འདྲེན་མ་གྲུབ། $error';
  }

  @override
  String get backupRestoreSuccessTitle => 'སོར་ཆུད་ལེགས་གྲུབ།';

  @override
  String get backupRestoreSuccessBody =>
      'གནད་སྡུད་མཛོད་ལེགས་པར་སོར་ཆུད་བྱས་ཟིན། \n\nབཟོ་བཅོས་དག་སྤྱོད་པར་ཆེད་ལས་བསྐྱར་འགོ་བཙུགས་དགོས། ཆེད་ལས་ཁ་བརྒྱབ་སྟེ་བསྐྱར་དུ་ཕྱེ་རོགས།';

  @override
  String get backupCloseLaterButton => 'རྗེས་སུ་ཁ་རྒྱག';

  @override
  String get backupCloseAppNowButton => 'ད་ལྟ་ཆེད་ལས་ཁ་རྒྱག';

  @override
  String get commonSuccessTitle => 'ལེགས་གྲུབ།';

  @override
  String get commonErrorTitle => 'འཛོལ་བ།';

  @override
  String get productColumnsScreenTitle => 'ཐོན་རིགས་ཞིབ་ཕྲ་སྒྲིག་འགོད།';

  @override
  String get productColumnsSavedMessage => 'ཐོན་རིགས་ཐིག་རྟགས་ཉར་ཚགས་བྱས།';

  @override
  String get productColumnsIntroText =>
      'ཐོན་རིགས་སྣོན་/ཞུ་དག་ཐིག་ཁྲམ་དང་། ཐོན་རིགས་ཐོ་གཞུང་། ཁྲལ་ཤོག་གྲངས་རྐྱང་ནང་མཚོན་པའི་ཡིག་ཆ་གང་མངོན་མིན་འདེམས་རོགས། མིང་དང་གོང་ཚད་ནི་རྟག་ཏུ་དགོས་མཁོ་ཡིན།';

  @override
  String get productColumnsNameLabel => 'མིང་།';

  @override
  String get productColumnsPriceLabel => 'གོང་ཚད།';

  @override
  String get productColumnsAlwaysRequiredSubtitle => 'རྟག་ཏུ་མངོན། — དགོས་མཁོ།';

  @override
  String get productColumnsStockLabel => 'ཉར་ཚགས་ཆ་ཚན།';

  @override
  String get productColumnsStockSubtitle =>
      'ཁྱེད་ཀྱིས་ནམ་ཡང་ཆ་ཚན་རྗེས་འདེད་མི་བྱེད་ན་བཀག་རོགས། — ཐོན་རིགས་ཚད་མེད་ཆ་ཚན་སྔར་སྒྲིག་ཡིན།';

  @override
  String get productColumnsProductFieldsSectionTitle => 'ཐོན་རིགས་ཡིག་ཆ།';

  @override
  String get productColumnsAliasNameLabel => 'མིང་གཞན།';

  @override
  String get productColumnsAliasNameSubtitle =>
      'PDF/པར་སྐྲུན་ལ་ས་གནས་སྐད་ཡིག་མངོན་མིང་།';

  @override
  String get productColumnsTaxRateLabel => 'ཁྲལ་ཚད།';

  @override
  String get productColumnsTaxRateSubtitle => 'ཐོན་རིགས་རེ་རེའི་ཁྲལ་བརྒྱ་ཆ།';

  @override
  String get productColumnsHsnSacLabel => 'HSN/SAC';

  @override
  String get productColumnsHsnSacSubtitle => 'HSN ཡང་ན་ SAC ཨང་རྟགས་ཡིག་ཆ།';

  @override
  String get productColumnsDescriptionLabel => 'འགྲེལ་བཤད།';

  @override
  String get productColumnsDescriptionSubtitle =>
      'ཐོན་རིགས་རང་དབང་ཡི་གེའི་འགྲེལ་བཤད།';

  @override
  String get productColumnsPurchasePriceLabel => 'ཉོ་གོང་།';

  @override
  String get productColumnsPurchasePriceSubtitle =>
      'ཁེ་འབབ་རྗེས་འདེད་ཆེད་གོང་རྐང་།';

  @override
  String get productColumnsPurchasePriceAdminOnlyLabel =>
      'ཉོ་གོང་། དོ་དམ་པ་ཁོ་ན།';

  @override
  String get productColumnsPurchasePriceAdminOnlySubtitle =>
      'དོ་དམ་པ་མ་ཡིན་པའི་སྤྱོད་མཁན་ལ་ཉོ་གོང་དང་ཁེ་འབབ། ཚོང་ཟོག་གི་རིན་ཐང་སྦས།';

  @override
  String get productColumnsStockEditAdminOnlyLabel =>
      'ཚོང་ཟོག་བཟོ་བཅོས། དོ་དམ་པ་ཁོ་ན།';

  @override
  String get productColumnsStockEditAdminOnlySubtitle =>
      'དོ་དམ་པ་མ་ཡིན་པའི་སྤྱོད་མཁན་གྱིས་ཚོང་ཟོག་གི་གྲངས་འབོར་གཏན་འཁེལ་དང་བསྒྱུར་བཅོས། CSV ནས་ཐོན་རྫས་ནང་འདྲེན་བྱེད་མི་ཆོག';

  @override
  String get productColumnsDefaultDiscountLabel => 'སྔར་སྒྲིག་ཐོ་ཆད།';

  @override
  String get productColumnsDefaultDiscountSubtitle =>
      'ཐོན་རིགས་འདི་ཁྲལ་ཤོག་ལ་སྣོན་སྐབས་སྔོན་བཀང་ཐོ་ཆད།';

  @override
  String get productColumnsUnitLabel => 'ཆ་ཚད།';

  @override
  String get productColumnsUnitSubtitle => 'ཆེ་ཆུང་ཆ་ཚད (ཆ། ཀི་ལོ། ཆུ་ཚོད...)།';

  @override
  String get productColumnsProductServiceTypeLabel => 'ཐོན་རིགས/ཞབས་ཞུའི་རིགས།';

  @override
  String get productColumnsProductServiceTypeSubtitle =>
      'ཐོན་རིགས་དང་ཞབས་ཞུ་འདེམས་བྱེད།';

  @override
  String get productColumnsMetadataLabel => 'ཐོན་རིགས་གནས་ཚུལ།';

  @override
  String get productColumnsMetadataSubtitle =>
      'ཉར་ཚགས་ས་ཆ། སྣོད་/ཚན་པའི་ཨང་། དུས་ཚད། བཟོ་བསྐྲུན་ཚེས། སྤྲོད་མཁན། SKU། མཆན།';

  @override
  String get productColumnsMetaStorageLocationLabel => 'ཉར་ཚགས་ས་ཆ།';

  @override
  String get productColumnsMetaContainerNumberLabel => 'སྣོད་ཨང་།';

  @override
  String get productColumnsMetaBatchNumberLabel => 'ཚན་པའི་ཨང་།';

  @override
  String get productColumnsMetaExpiryDateLabel => 'དུས་ཚད་ཚེས་གྲངས།';

  @override
  String get productColumnsMetaManufactureDateLabel => 'བཟོ་བསྐྲུན་ཚེས་གྲངས།';

  @override
  String get productColumnsMetaManufactureNameLabel => 'Manufacturer Name';

  @override
  String get productColumnsMetaSupplierNameLabel => 'སྤྲོད་མཁན་མིང་།';

  @override
  String get productColumnsMetaSkuCodeLabel => 'SKU ཨང་རྟགས།';

  @override
  String get productColumnsMetaNotesLabel => 'མཆན།';

  @override
  String get productColumnsMetaMrpLabel => 'MRP';

  @override
  String get productColumnsExtraCostLabel => 'འཕར་མའི་གོང་རྐང་།';

  @override
  String get productColumnsExtraCostSubtitle =>
      'ཁྲལ་ཤོག་གྲངས་རྐྱང་སྟེང་གདམ་གསེས་འཕར་མའི་གོང་རྐང་།';

  @override
  String get settingsOptionsComingSoonMessage =>
      'གདམ་ག་མང་པོ་མགྱོགས་པོར་འོང་གི་རེད།...';

  @override
  String get settingsNavCompanyInfoLabel => 'ཚོང་ལས་ཆ་འཕྲིན།';

  @override
  String get settingsNavCompaniesLabel => 'ཚོང་ལས་ཁག';

  @override
  String get settingsNavTeamLabel => 'སྡེ་ཚན།';

  @override
  String get settingsNavBackupLabel => 'ཉར་ཚགས་གཉིས་པ།';

  @override
  String get settingsNavUsersLabel => 'བེད་སྤྱོད་པ།';

  @override
  String get settingsNavProductDetailsLabel => 'ཐོན་སྐྱེད་ཞིབ་ཕྲ།';

  @override
  String get settingsNavCustomerDetailsLabel => 'Customer Details';

  @override
  String get customerDetailsScreenTitle => 'Customize Customer Details';

  @override
  String get customerDetailsSavedMessage => 'Customer details saved.';

  @override
  String get settingsNavCustomizeLabel => 'སྒེར་སྒྲིག';

  @override
  String get settingsNavAccessibilityLabel => 'ཐོབ་ཐང་།';

  @override
  String get settingsNavSoftwareInfoLabel => 'མཉེན་ཆས་ཆ་འཕྲིན།';

  @override
  String get companyMgmtTitle => 'ཚོང་ལས་དོ་དམ།';

  @override
  String get companyMgmtActiveBadge => 'ད་ལྟ་བཀོལ་བཞིན་པ།';

  @override
  String get companyMgmtSwitchButton => 'བརྗེ་བ།';

  @override
  String get companyMgmtSwitchConfirmTitle => 'ཚོང་ལས་བརྗེ་དགོས་སམ།';

  @override
  String companyMgmtSwitchConfirmBody(String name) {
    return '\"$name\" ལ་བརྗེ་བར་ Invoiso ཡང་བསྐྱར་འགོ་འཛུགས་འགྲོ།';
  }

  @override
  String get companyMgmtNewCompanyButton => '+ ཚོང་ལས་གསར་པ།';

  @override
  String get companyMgmtNewCompanyTitle => 'ཚོང་ལས་གསར་པ།';

  @override
  String get companyMgmtAdminAccountSectionLabel => 'དོ་དམ་པའི་ཞིབ་ཕྲ།';

  @override
  String get companyMgmtCreateButton => 'གསར་བཟོ།';

  @override
  String get companyMgmtDeleteButton => 'ཚོང་ལས་འདི་བསུབ།';

  @override
  String companyMgmtDeleteConfirmTitle(String name) {
    return '\"$name\" བསུབ་དགོས་སམ།';
  }

  @override
  String get companyMgmtDeleteConfirmBody =>
      'འདིས་ཚོང་ལས་འདིའི་ཆ་འཕྲིན་ཡོངས་རྫོགས་གཏན་གྱིས་བསུབ་གྱི་རེད། ངེས་གཏན་བྱེད་ཆེད་ཚོང་ལས་མིང་འཇུག་རོགས།';

  @override
  String get companyMgmtRenameTooltip => 'མིང་བསྒྱུར།';

  @override
  String get companyMgmtRenameTitle => 'ཚོང་ལས་མིང་བསྒྱུར།';

  @override
  String get companyMgmtNameTakenMessage => 'མིང་འདི་ཐོག་ཚོང་ལས་ཡོད་ཟིན།';

  @override
  String companyMgmtSwitchErrorMessage(String error) {
    return 'ཚོང་ལས་བརྗེས་བ་མ་གྲུབ། $error';
  }

  @override
  String get companyMgmtSwitchRestartTitle => 'ཚོང་ལས་བརྗེས་ཟིན།';

  @override
  String get companyMgmtSwitchRestartBody =>
      'ཚོང་ལས་བརྗེ་བ་མཇུག་སྐྱོང་ཆེད་ Invoiso ཡང་བསྐྱར་འགོ་འཛུགས་དགོས། ཐུགས་རྗེས་ཉར་ཚགས་ཁ་བརྒྱབ་ནས་ཡང་བསྐྱར་ཕྱེ་རོགས།';

  @override
  String get companyMgmtCreateRestartTitle => 'ཚོང་ལས་གསར་བཟོས་ཟིན།';

  @override
  String get companyMgmtCreateRestartBody =>
      'ཁྱེད་ཀྱི་ཚོང་ལས་གསར་པ་གྲ་སྒྲིག་ཟིན། མུ་མཐུད་ཆེད་ཐུགས་རྗེས་ཉར་ཚགས་ཁ་བརྒྱབ་ནས་ཡང་བསྐྱར་ཕྱེ་རོགས།';

  @override
  String get companyMgmtDeletedMessage => 'ཚོང་ལས་བསུབས་ཟིན།';

  @override
  String get companyMgmtDeleteRestartTitle => 'ཚོང་ལས་བསུབས་ཟིན།';

  @override
  String get companyMgmtDeleteRestartBody =>
      'ཚོང་ལས་བསུབས་ཤིང་ Invoiso ཚོང་ལས་གཞན་ཞིག་ལ་བརྗེས་སོང་། མུ་མཐུད་ཆེད་ཐུགས་རྗེས་ཉར་ཚགས་ཁ་བརྒྱབ་ནས་ཡང་བསྐྱར་ཕྱེ་རོགས།';

  @override
  String get companyMgmtOnlyCompanyTooltip =>
      'འདི་བསུབ་གོང་ཁྱེད་ལ་ཚོང་ལས་གཞན་ཞིག་དགོས།';

  @override
  String get companyMgmtHeading => 'ཚོང་ཁང་།';

  @override
  String get companyMgmtSubtitle =>
      'ཚོང་ཁང་རེ་རེས་རང་གི་འཛིན་ཤོག་དང་། ཉོ་མཁན། ཉར་ཚགས། སྒྲིག་འགོད་བཅས་སོ་སོར་ཉར་གྱི་ཡོད།';

  @override
  String get companyMgmtPickTitle => 'ཚོང་ཁང་གདམ་པ།';

  @override
  String get companyMgmtPickSubtitle =>
      'ནང་འཛུལ་བྱེད་པའི་ཚོང་ཁང་གདམ་རོགས། ཚོང་ཁང་རེ་རེར་རང་གི་སྤྱོད་མཁན་དང་གཞི་གྲངས་ཡོད།';

  @override
  String get companyMgmtSignedInTo => 'ནང་འཛུལ་བྱས་ཡོད།';

  @override
  String get companyMgmtOtherCompanies => 'ཚོང་ཁང་གཞན།';

  @override
  String get companyMgmtAddAnother => 'ཚོང་ཁང་གཞན་ཞིག་སྣོན་པ།';

  @override
  String companyMgmtCreatedOn(String date) {
    return '$date ལ་བཟོས།';
  }

  @override
  String get companyMgmtSwitchSignsOutNote =>
      'ཚོང་ཁང་བརྗེ་བའམ་གསར་བཟོ་བྱས་ན་ཕྱིར་ཐོན་ནས་ནང་འཛུལ་ངོས་སུ་ལོག་ཡོང་།';

  @override
  String get companyMgmtSelected => 'གདམ་ཟིན།';

  @override
  String companyMgmtReadyToSignIn(String name) {
    return '$name ལ་ནང་འཛུལ་བྱེད་པར་གྲ་སྒྲིག་ཡོད།';
  }

  @override
  String get companyMgmtContinueToSignIn => 'ནང་འཛུལ་མུ་མཐུད།';

  @override
  String get companyMgmtRenameDeleteHint =>
      'མིང་བསྒྱུར་བའམ་བསུབ་པར་ཚོང་ཁང་གི་དོ་དམ་པའི་ཐོག་ནས་ནང་འཛུལ་གྱིས།';

  @override
  String get loginCompanyGearTooltip => 'ཚོང་ལས་དོ་དམ།';

  @override
  String get loginCompanySelectorLabel => 'ཚོང་ལས།';

  @override
  String get customizationEyebrowLabel => 'སྒེར་སྒྲིག';

  @override
  String get customizationHeadline => 'ཁྱེད་ཀྱི་ཚོང་ལས་ལ་སྒེར་སྒྲིག་བྱས་པ།';

  @override
  String get customizationSubtitle =>
      'ཁྱེད་ལ་དགོས་པ་འདེམས་ནས་ཞུ་ཡིག་སྐུར་རོགས། ང་ཚོས་ཆུ་ཚོད ༢༤ ནང་ལན་འདེབས་བྱེད་ངེས།';

  @override
  String get customizationRecommendedBadge => 'འོས་སྦྱོར།';

  @override
  String customizationDeliveryLabel(String delivery) {
    return 'སྤྲོད་དུས། $delivery';
  }

  @override
  String get customizationRequestButton => 'ཞུ་བ།';

  @override
  String get customizationFormOpenErrorMessage =>
      'ཐོ་འགོད་ཤོག་ངོས་ཁ་ཕྱེ་མ་ཐུབ། ཁྱེད་ཀྱི་བརའུ་ཟར་ནང་ forms.gle/LyX6Z2kBNR2BpwVu7 ལ་ལྟ་རོགས།';

  @override
  String get customizationDisclaimerMessage =>
      'རིན་གོང་ནི་དཔེ་མཚོན་ཙམ་ཡིན། འདི་ནི་དཀའ་ཚེགས་ཀྱི་ཆེ་ཆུང་ལ་བརྟེན་ནས་འགྱུར་བ་འགྲོ་སྲིད། ཁྱབ་ཁོངས་མོས་མཐུན་བྱས་རྗེས་དངུལ་བསྡུ་བ་ཡིན།';

  @override
  String get customizationPdfTemplateTitle => 'སྒེར་སྒྲིག PDF དཔེ་གཞི།';

  @override
  String get customizationPdfTemplateDescription =>
      'ཁྱེད་ཀྱི་མཚན་བརྗོད་དང་མཐུན་པའི་ཁྲལ་ཤོག་དཔེ་གཞི་ལེན་རོགས། — ཁྱེད་ཀྱི་ཚོན་མདོག ཡིག་གཟུགས མཚོན་རྟགས་གནས་ས་དང་བཀོད་པ།';

  @override
  String get customizationPdfTemplateDelivery => 'ཉིན་ ༢–༥';

  @override
  String get customizationCustomFieldsTitle => 'སྒེར་སྒྲིག་ཡིག་ཆ།';

  @override
  String get customizationCustomFieldsDescription =>
      'ཁྱེད་ཀྱི་ཁྲལ་ཤོག་ལ་ཡིག་ཆ་གཞན་དགོས་སམ? (ཉོ་སྒྲིག་ཨང་གྲངས་ལས་གཞིའི་ཨང་གྲངས་ལས་ཁུངས་སོགས) ང་ཚོས་ཁྱེད་ལ་སྣོན་འཇུག་བྱེད་ངེས།';

  @override
  String get customizationCustomFieldsDelivery => 'ཉིན་ ༡–༣';

  @override
  String get customizationWhiteLabelTitle => 'དཀར་ཅག / མཚན་བརྗོད་བསུབ་པ།';

  @override
  String get customizationWhiteLabelDescription =>
      'མཉེན་ཆས་དང PDF ནང་གི Invoiso མཚན་བརྗོད་ཡོངས་རྫོགས་བསུབ་ནས་ཁྱེད་རང་གི་ཚོང་ལས་ངོ་བོས་ཚབ་བྱེད།';

  @override
  String get customizationWhiteLabelDelivery => 'ཉིན་ ༣–༦';

  @override
  String get customizationIndustryBuildTitle => 'ལས་སྡེའི་སྒེར་སྒྲིག';

  @override
  String get customizationIndustryBuildDescription =>
      'ཁྱེད་ཀྱི་ལས་སྡེ་ལ་སྒེར་སྒྲིག་བྱས་པའི་པར་གཞི་དགོས་སམ? (བརྒྱབ་སྐྲུན་བསམ་འཆར་ཚོང་ལས་སོགས) ང་ཚོས་ཁྱེད་ཀྱི་དགོས་མཁོ་ལྟར་ལས་འགུལ་སྒེར་སྒྲིག་བྱེད་ངེས།';

  @override
  String get customizationIndustryBuildDelivery => 'ཉིན་ ༥–༡༠';

  @override
  String get accessibilityCreateInvoiceLayoutSectionTitle =>
      'ཁྲལ་ཤོག་གསར་བཟོའི་ཤོག་ངོས་བཀོད་པ་གསར་པ།';

  @override
  String get accessibilityClassicLayoutLabel => 'བཀོད་པ་རྙིང་པ།';

  @override
  String get accessibilityNewLayoutLabel => 'བཀོད་པ་གསར་པ།';

  @override
  String get accessibilityLayoutDescription =>
      '\"ཁྲལ་ཤོག་གསར་པ\" བརྙན་ཤོག་བཟོ་བཀོད་གང་བེད་སྤྱོད་བྱེད་མིན་འདེམས་རོགས།';

  @override
  String get accessibilityShortcutsSubtitle =>
      'མཱའུསི་མ་བརྡབས་པར་ཁྲལ་ཤོག་གསར་བཟོ་མགྱོགས་སུ་གཏོང་རོགས།';

  @override
  String paymentDialogInvoiceRefLabel(String number, String customer) {
    return '#$number — $customer';
  }

  @override
  String get paymentDialogInvoiceTotalLabel => 'ཁྲལ་ཤོག་བསྡོམས།';

  @override
  String get paymentDialogAmountPaidLabel => 'འཇལ་ཟིན་གྲངས་འབོར།';

  @override
  String get paymentDialogHistoryTitle => 'འཇལ་བའི་ལོ་རྒྱུས།';

  @override
  String get paymentDialogNoPaymentsMessage => 'ད་ལྟའི་བར་འཇལ་བ་ཐོ་འགོད་མ་བྱས།';

  @override
  String get paymentDialogFullyPaidExclaimMessage => 'ཁྲལ་ཤོག་ཚང་མ་འཇལ་ཟིན།';

  @override
  String get paymentDialogFullyPaidBannerLabel => 'ཁྲལ་ཤོག་ཚང་མ་འཇལ་ཟིན།';

  @override
  String paymentDialogRecordedMessage(String symbol, String amount) {
    return 'འཇལ་བ་ཐོ་འགོད་བྱས། ཐེབས་ཆག: $symbol $amount';
  }

  @override
  String paymentDialogRecordFailedMessage(String error) {
    return 'འཇལ་བ་ཐོ་འགོད་མ་ཐུབ།: $error';
  }

  @override
  String get paymentWriteOffAction => 'Write off';

  @override
  String get paymentWriteOffTitle => 'Write off balance';

  @override
  String paymentWriteOffBody(String amount) {
    return '$amount will be closed as bad debt — not received. The invoice and its payments are kept, and you can cancel the write-off later.';
  }

  @override
  String get paymentWriteOffReasonLabel => 'Reason (optional)';

  @override
  String get paymentWrittenOffLabel => 'Written off';

  @override
  String get paymentPartlyWrittenOffLabel => 'Partly written off';

  @override
  String get paymentCancelWriteOffAction => 'Cancel write-off';

  @override
  String paymentCancelWriteOffBody(String amount) {
    return '$amount goes back to outstanding.';
  }

  @override
  String get paymentWriteOffDoneMessage => 'Balance written off';

  @override
  String get paymentDialogDeleteTitle => 'འཇལ་བ་བསུབ།';

  @override
  String paymentDialogDeleteConfirmBody(String receiptNumber) {
    return 'ཐོ་ཨང་ $receiptNumber བསུབ་ངེས་སམ།\n\nའདི་ཕྱིར་ལོག་མི་ཐུབ།';
  }

  @override
  String get paymentDialogNewPaymentTitle => 'འཇལ་བ་གསར་པ།';

  @override
  String paymentDialogAmountFieldLabel(String symbol) {
    return 'གྲངས་འབོར། ($symbol)';
  }

  @override
  String paymentDialogMaxHelperText(String symbol, String amount) {
    return 'མང་ཤོས: $symbol $amount';
  }

  @override
  String get paymentDialogInvalidAmountError =>
      'ནུས་པ་ཡོད་པའི་གྲངས་འབོར་འཇུག་རོགས།';

  @override
  String get paymentDialogExceedsOutstandingError => 'ཐེབས་ཆག་ལས་མང་བ།';

  @override
  String get paymentDialogMethodFieldLabel => 'འཇལ་ཐབས།';

  @override
  String get paymentDialogSelectMethodHint => 'ཐབས་ལམ་འདེམས་རོགས།';

  @override
  String get paymentDialogTaxCoveredLabel => 'ཁྲལ་ཚུད་པ།';

  @override
  String get paymentDialogAutoCalculatedHelper => 'རང་འགུལ་རྩིས་བཏོན།';

  @override
  String get paymentDialogNotesFieldLabel => 'གནས་ཚུལ། / མཆན (དགའ་མོས)';

  @override
  String get paymentDialogNotesHint => 'དཔེར་ན: ཙེག་ཨང་། སྤོ་སྒྱུར་ID...';

  @override
  String get paymentDialogReceiptColLabel => 'ཐོ་ཨང་ #';

  @override
  String get paymentDialogMethodColLabel => 'ཐབས་ལམ།';

  @override
  String get paymentDialogDownloadReceiptTooltip => 'ཐོ་ཡིག་ཕབ་ལེན།';

  @override
  String get paymentDialogDeletePaymentTooltip => 'འཇལ་བ་བསུབ།';

  @override
  String get paymentMethodCash => 'སྔ་དངུལ།';

  @override
  String get paymentMethodBankTransfer => 'དངུལ་ཁང་སྤོ་སྒྱུར།';

  @override
  String get paymentMethodCheck => 'ཙེག།';

  @override
  String get paymentMethodOnline => 'དྲ་ཐོག';

  @override
  String get paymentMethodUpi => 'UPI';

  @override
  String get paymentMethodCard => 'Card';

  @override
  String get paymentMethodOther => 'གཞན།';

  @override
  String get accessibilityOptionalFeaturesSectionTitle => 'འདེམས་རུང་ནུས་པ།';

  @override
  String get accessibilityCashExchangeLabel => 'དངུལ་ལག / UPI བརྗེ་རེས་ཞབས་ཞུ།';

  @override
  String get accessibilityCashExchangeSubtitle =>
      'ཐོ་ཡིག་གསར་པའི་རྗེས་སུ་དངུལ་ལག་བརྗེ་རེས་ཞབས་ཞུའི་འདེམས་ཐོ་སྣོན་ནས། UPI ↔ དངུལ་ལག་བརྗེ་རེས་དང་ཞབས་ཞུའི་གླ་ཆ། དངུལ་ལག་འགྲོ་སོང་བཅས་ཐོ་འགོད་བྱེད། དངུལ་ལག་དང་ UPI/དངུལ་ཁང་གི་ལྷག་བསགས་དང་མཉམ་དུ།';

  @override
  String get accessibilityReportsAdminOnlyLabel => 'སྙན་ཐོ། དོ་དམ་པ་ཁོ་ན།';

  @override
  String get accessibilityReportsAdminOnlySubtitle =>
      'དོ་དམ་པ་མ་ཡིན་པའི་སྤྱོད་མཁན་ལ་སྙན་ཐོའི་འདེམས་ཐོ་སྦས།';

  @override
  String get accessibilityAttachmentsLabel => 'ཐོ་ཡིག་གི་ཟུར་སྦྱར།';

  @override
  String get accessibilityAttachmentsSubtitle =>
      'ཐོ་ཡིག་ལ་པར་རིས་སྣོན་པར་ཐོ་ཡིག་གི་རེའུ་མིག་དང་ཐོ་ཡིག་ཐོ་གཞུང་ནང་ཟུར་སྦྱར་གྱི་འདེམས་ཁ་སྟོན།';

  @override
  String get accessibilityPurchaseBillsAdminOnlyLabel =>
      'Purchase Bills & Suppliers: Admins Only';

  @override
  String get accessibilityPurchaseBillsAdminOnlySubtitle =>
      'Hides the Purchase Bills and Suppliers menus from non-admin users.';

  @override
  String get cashExchangeCashLabel => 'དངུལ་ལག';

  @override
  String get cashExchangeUpiBankLabel => 'UPI/དངུལ་ཁང་།';

  @override
  String get cashExchangeTotalLabel => 'ལྷག་བསགས་ཡོངས་བསྡོམས།';

  @override
  String get cashExchangeIncomeTodayLabel => 'ཞབས་ཞུའི་ཡོང་འབབ། (དེ་རིང་)';

  @override
  String get cashExchangeIncomeMonthLabel => 'ཞབས་ཞུའི་ཡོང་འབབ། (ཟླ་བ་འདི)';

  @override
  String get reportsServiceIncomeLabel => 'ཞབས་ཞུའི་ཡོང་འབབ།';

  @override
  String get reportsTxnsLabel => 'ལས་འགན།';

  @override
  String get reportsInvoiceProfitLabel => 'ཁྲལ་ཤོག་གི་ཁེ་སྐྱེད།';

  @override
  String get reportsTransactionsLabel => 'ལས་འགན།';

  @override
  String get reportsCashExchangeTypeLabel => 'དངུལ་སྒོར་བརྗེ་རེས།';

  @override
  String get reportsCountColumnLabel => 'གྲངས།';

  @override
  String get cashExchangeExpensesMonthLabel => 'འགྲོ་སོང་། (ཟླ་བ་འདི)';

  @override
  String get cashExchangeSetupTitle => 'འགོ་འཛུགས་ལྷག་བསགས་གཏན་འཁེལ།';

  @override
  String get cashExchangeSetupMessage =>
      'ཚེས་གྲངས་འདིར་ཁྱེད་ལ་ཡོད་པའི་དངུལ་ལག་དང་ UPI/དངུལ་ཁང་གི་དངུལ་འབོར་འཇུག་རོགས། ཚེས་གྲངས་འདི་ནས་བཟུང་ཐོ་ཡིག་གི་དངུལ་སྤྲོད་ལྷག་བསགས་ནང་སྣོན་གྱི་ཡོད།';

  @override
  String get cashExchangeSetupAdminOnlyMessage =>
      'འགོ་འཛུགས་ལྷག་བསགས་གཏན་འཁེལ་བྱེད་པར་དོ་དམ་པར་ཞུ་རོགས།';

  @override
  String get cashExchangeUpiToCash => 'UPI → དངུལ་ལག';

  @override
  String get cashExchangeCashToUpi => 'དངུལ་ལག → UPI';

  @override
  String get cashExchangeExpense => 'འགྲོ་སོང་།';

  @override
  String get cashExchangeWithdrawal => 'དངུལ་ཕྱིར་འདོན།';

  @override
  String get cashExchangeBankDeposit => 'དངུལ་ཁང་དུ་འཇོག་པ།';

  @override
  String get cashExchangeOpeningBalance => 'འགོ་འཛུགས་ལྷག་བསགས།';

  @override
  String get cashExchangeAdjustment => 'བསྒྱུར་བཅོས།';

  @override
  String get cashExchangeInvoicePayment => 'ཐོ་ཡིག་གི་དངུལ་སྤྲོད།';

  @override
  String get cashExchangeAmountLabel => 'དངུལ་འབོར།';

  @override
  String get cashExchangeFeeLabel => 'ཞབས་ཞུའི་གླ་ཆ།';

  @override
  String get cashExchangeFeePaidByLabel => 'ཞབས་ཞུའི་གླ་ཆ་སྤྲོད་ཐབས།';

  @override
  String get cashExchangeFromAccountLabel => 'སྤྲོད་ས།';

  @override
  String get cashExchangeCustomerNameLabel => 'ཚོང་པའི་མིང་། (འདེམས་རུང་)';

  @override
  String get cashExchangeCustomerSearchHint => 'ཚོང་པ་འཚོལ་བའམ་མིང་གསར་པ་འབྲི།';

  @override
  String get cashExchangeCustomerPhoneLabel => 'ཁ་པར། (འདེམས་རུང་)';

  @override
  String get cashExchangeNotesLabel => 'མཆན། (འདེམས་རུང་)';

  @override
  String get cashExchangeDateTimeLabel => 'ཚེས་གྲངས་དང་དུས་ཚོད།';

  @override
  String get cashExchangeDateLabel => 'ཚེས་གྲངས།';

  @override
  String get cashExchangeCashDeltaLabel => 'དངུལ་ལག་འགྱུར་བ། (+ / −)';

  @override
  String get cashExchangeUpiDeltaLabel => 'UPI/དངུལ་ཁང་འགྱུར་བ། (+ / −)';

  @override
  String get cashExchangeDeleteTitle => 'ཐོ་འགོད་སུབ་པ།';

  @override
  String get cashExchangeDeleteMessage =>
      'ཐོ་འགོད་འདི་སུབ་བམ། ལྷག་བསགས་བསྐྱར་རྩིས་བྱེད་ངེས།';

  @override
  String get cashExchangeEditTitle => 'ཐོ་འགོད་བཟོ་བཅོས།';

  @override
  String get cashExchangeEdited => 'བཟོ་བཅོས་བྱས་ཟིན།';

  @override
  String get cashExchangeHistoryTitle => 'བཟོ་བཅོས་ལོ་རྒྱུས།';

  @override
  String get cashExchangeHistoryCurrent => 'ད་ལྟའི།';

  @override
  String cashExchangeHistoryEdited(String user, String date) {
    return '$user ཡིས་བཟོ་བཅོས་བྱས། · $date';
  }

  @override
  String cashExchangeHistoryDeleted(String user, String date) {
    return '$user ཡིས་སུབ་པ། · $date';
  }

  @override
  String get cashExchangeChangeLog => 'བཟོ་བཅོས་ཐོ་གཞུང་།';

  @override
  String get cashExchangeDeleted => 'སུབ་ཟིན།';

  @override
  String get cashExchangeNoChanges => 'བཟོ་བཅོས་ཐོ་འགོད་མེད།';

  @override
  String get cashExchangeChangeFailed =>
      'ཐོ་འགོད་འདི་ད་ནས་བཟོ་བཅོས་བྱེད་མི་ཐུབ། སུབ་ཟིན་པའམ། ཡང་ན་ཆུ་ཚོད་ ༢༤ ཡི་བཟོ་བཅོས་དུས་ཚོད་འདས་ཟིན།';

  @override
  String get cashExchangeEmpty => 'དུས་ཡུན་འདིར་ཐོ་འགོད་མེད།';

  @override
  String get cashExchangePeriodToday => 'དེ་རིང་།';

  @override
  String get cashExchangePeriodMonth => 'ཟླ་བ་འདི།';

  @override
  String get cashExchangePeriodAll => 'དུས་ཡོངས།';

  @override
  String get cashExchangePeriodCustom => 'རང་འདེམས་ཚེས་གྲངས།';

  @override
  String get cashExchangeShowingLabel => 'སྟོན་བཞིན་པ།';

  @override
  String get cashExchangeChangeDates => 'ཚེས་གྲངས་བསྒྱུར།';

  @override
  String get cashExchangeClosingBalance => 'མཇུག་གི་ལྷག་བསགས།';

  @override
  String get cashExchangeShowBalances => 'ལྷག་བསགས་སྟོན།';

  @override
  String get cashExchangeHideBalances => 'ལྷག་བསགས་སྦས།';

  @override
  String get cashExchangeAllTypes => 'རིགས་ཡོངས།';

  @override
  String cashExchangeSummaryUpiToCash(
      String amount, String fee, String method) {
    return 'ཚོང་པས་ UPI/དངུལ་ཁང་ནས་ $amount གཏོང་། • ཁྱེད་ཀྱིས་དངུལ་ལག་ $amount སྤྲོད། • གླ་ཆ་ $fee $method ནས།';
  }

  @override
  String cashExchangeSummaryCashToUpi(
      String amount, String fee, String method) {
    return 'ཚོང་པས་དངུལ་ལག་ $amount སྤྲོད། • ཁྱེད་ཀྱིས་ UPI/དངུལ་ཁང་ནས་ $amount གཏོང་། • གླ་ཆ་ $fee $method ནས།';
  }

  @override
  String cashExchangeLowBalanceWarning(String balance, String account) {
    return '$account ནང་ $balance ཁོ་ན་ཡོད།';
  }

  @override
  String get customerInfoButtonTooltip => 'འབྲེལ་གནས་ཞིབ་ཕྲ་སྟོན།';

  @override
  String get customerInfoButtonNoContactMessage => 'འབྲེལ་གནས་ཞིབ་ཕྲ་མེད།';

  @override
  String get updateDialogTitle => 'གསར་བཅོས་ཐོན་ཡོད།';

  @override
  String get updateDialogBodyMessage =>
      'invoiso གི་པར་གཞི་གསར་པ་ཐོན་ཡོད། གསར་ཤོས་བླང་ཆེད་ཕབ་ལེན་ཤོག་ངོས་སུ་གཟིགས་རོགས།';

  @override
  String get pageSizeA4Label => 'སྤྱི་ཚད་ A4';

  @override
  String get pageSizeA5Label => 'སྤྱི་ཚད་ A5';

  @override
  String get pageSizeA6Label => 'སྤྱི་ཚད་ A6';

  @override
  String get pageSizeThermal80Label => 'དྲོད་ཤོག་ 80mm';

  @override
  String get pageSizeThermal58Label => 'དྲོད་ཤོག་ 58mm';

  @override
  String get dateFormatDdmmyyyyLabel => 'DD/MM/YYYY  (དཔེར་ན 15/04/2026)';

  @override
  String get dateFormatMmddyyyyLabel => 'MM/DD/YYYY  (དཔེར་ན 04/15/2026)';

  @override
  String get dateFormatDdMmmyyyyLabel => 'DD MMM YYYY  (དཔེར་ན 15 Apr 2026)';

  @override
  String get dateFormatYyyymmddLabel => 'YYYY-MM-DD  (དཔེར་ན 2026-04-15)';

  @override
  String get sizeXSmallLabel => 'ཧ་ཅང་ཆུང་བ།';

  @override
  String get sizeSmallLabel => 'ཆུང་བ།';

  @override
  String get sizeMediumLabel => 'འབྲིང་།';

  @override
  String get sizeLargeLabel => 'ཆེན་པོ།';

  @override
  String get sizeXLargeLabel => 'ཧ་ཅང་ཆེན་པོ།';

  @override
  String get shortcutNewInvoiceDescription =>
      'ཁྲལ་ཤོག་གསར་པ (ཌེཤ་བོརྡ་ནས) / ཡིག་ཆ་སླར་སྒྲིག (ཁྲལ་ཤོག་བཟོ་བའི་ནང་)';

  @override
  String get shortcutSaveInvoiceDescription => 'ཁྲལ་ཤོག་ཉར་ཚགས/བཟོ་བ།';

  @override
  String get shortcutAddProductDescription => 'ཁྲལ་ཤོག་ལ་ཐོན་རྫས་སྣོན་པ།';

  @override
  String get shortcutAddCustomItemDescription => 'རང་སྒྲིག་ཅ་ལག་སྣོན་པ།';

  @override
  String get shortcutPreviewPdfDescription => 'ཁྲལ་ཤོག PDF སྔོན་བལྟ།';

  @override
  String get shortcutPrintPdfDescription => 'ཁྲལ་ཤོག PDF བཟོ/པར་སྐྲུན།';

  @override
  String supplierMgmtLoadErrorMessage(String error) {
    return 'སྤྲོད་མཁན་འདྲེན་སྐབས་ནོར་འཁྲུལ།: $error';
  }

  @override
  String get supplierMgmtAddedMessage => 'སྤྲོད་མཁན་ལེགས་གྲུབ་ངང་སྣོན་སོང་།';

  @override
  String get supplierMgmtUpdatedMessage =>
      'སྤྲོད་མཁན་གསར་བཅོས་ལེགས་གྲུབ་བྱུང་།';

  @override
  String supplierMgmtSaveErrorMessage(String error) {
    return 'སྤྲོད་མཁན་ཉར་ཚགས་སྐབས་ནོར་འཁྲུལ།: $error';
  }

  @override
  String supplierMgmtOutstandingLabel(String amount) {
    return 'ལྷག་ལུས།: $amount';
  }

  @override
  String supplierMgmtMoveToTrashBody(String name) {
    return '\"$name\" ཕྱགས་སྣོད་དུ་སྤོ་དགོས་སམ། ད་ཡོད་ཉོ་ཐོ་རྣམས་ཀྱིས་སྔར་གྱི་སྤྲོད་མཁན་མིང་སྟོན་གྱི་རེད།';
  }

  @override
  String get supplierMgmtMovedToTrashMessage =>
      'སྤྲོད་མཁན་ཕྱགས་སྣོད་དུ་སྤོས་སོང་།';

  @override
  String get supplierMgmtRestoredMessage => 'སྤྲོད་མཁན་སླར་གསོ་བྱས་སོང་།';

  @override
  String get supplierMgmtAddSupplierButton => 'སྤྲོད་མཁན་སྣོན་པ།';

  @override
  String get supplierMgmtTitle => 'སྤྲོད་མཁན།';

  @override
  String get supplierMgmtSubtitle =>
      'ཁྱེད་ཀྱིས་ཆ་ཚང་ཉོ་སའི་སྤྲོད་མཁན་རྣམས་དོ་དམ་བྱེད།';

  @override
  String get supplierMgmtSearchHint =>
      'མིང་, ཁ་པར་, ཡང་ན GSTIN ཐོག་ནས་སྤྲོད་མཁན་འཚོལ...';

  @override
  String get supplierMgmtColSupplier => 'སྤྲོད་མཁན།';

  @override
  String get supplierMgmtColGstin => 'GSTIN';

  @override
  String supplierMgmtTotalCountLabel(int count) {
    return 'བསྡོམས།: $count';
  }

  @override
  String get supplierMgmtNoSuppliersYetMessage => 'དེང་སང་སྤྲོད་མཁན་མེད།';

  @override
  String get supplierMgmtNoSuppliersMatchMessage =>
      'ཁྱེད་ཀྱི་འཚོལ་བར་མཐུན་པའི་སྤྲོད་མཁན་མི་འདུག';

  @override
  String get supplierMgmtAddNewTitle => 'སྤྲོད་མཁན་གསར་པ་སྣོན་པ།';

  @override
  String get supplierMgmtEditTitle => 'སྤྲོད་མཁན་ཞུ་དག';

  @override
  String get supplierMgmtSaveChangesButton => 'བསྒྱུར་བཅོས་ཉར་ཚགས།';

  @override
  String get supplierMgmtTaxVatNumberLabel => 'ཁྲལ་/ཝི་ཨེ་ཊི་ཨང་གྲངས། (GSTIN)';

  @override
  String purchaseBillMgmtLoadErrorMessage(String error) {
    return 'ཉོ་ཐོ་འདྲེན་སྐབས་ནོར་འཁྲུལ།: $error';
  }

  @override
  String get purchaseBillMgmtAlreadyFullyPaidMessage =>
      'ཐོ་འདི་སྔོན་ནས་ཆ་ཚང་འཇལ་ཟིན།';

  @override
  String purchaseBillMgmtMoveToTrashBody(String billNumber) {
    return 'ཐོ་ \"$billNumber\" ཕྱགས་སྣོད་དུ་སྤོ་དགོས་སམ། ཆ་ཚང་ཚད་ལྡོག་འགྱུར་གྱི་རེད།';
  }

  @override
  String get purchaseBillMgmtMovedToTrashMessage =>
      'ཉོ་ཐོ་ཕྱགས་སྣོད་དུ་སྤོས་སོང་།';

  @override
  String get purchaseBillMgmtRestoredMessage => 'ཉོ་ཐོ་སླར་གསོ་བྱས་སོང་།';

  @override
  String get purchaseBillMgmtSortByTitle => 'གོ་རིམ';

  @override
  String get purchaseBillMgmtSortDateNewest => 'ཚེས་གྲངས། (གསར་ཤོས་སྔོན་ལ)';

  @override
  String get purchaseBillMgmtSortDateOldest => 'ཚེས་གྲངས། (རྙིང་ཤོས་སྔོན་ལ)';

  @override
  String get purchaseBillMgmtSortSupplierAZ => 'སྤྲོད་མཁན། (A-Z)';

  @override
  String get purchaseBillMgmtSortSupplierZA => 'སྤྲོད་མཁན། (Z-A)';

  @override
  String get purchaseBillMgmtSortAmountHighest => 'གྲངས་འབོར། (མང་ཤོས་སྔོན་ལ)';

  @override
  String get purchaseBillMgmtSortAmountLowest => 'གྲངས་འབོར། (ཉུང་ཤོས་སྔོན་ལ)';

  @override
  String get purchaseBillMgmtFilterTitle => 'ཉོ་ཐོ་འདེམས་སྒྲུག';

  @override
  String get purchaseBillMgmtPaymentStatusLabel => 'འཇལ་བའི་གནས་བབ།';

  @override
  String get purchaseBillMgmtSearchHint => 'ཐོ་ཨང་ངམ་སྤྲོད་མཁན་ཐོག་ནས་འཚོལ...';

  @override
  String get purchaseBillMgmtNewBillButton => 'ཉོ་ཐོ་གསར་པ།';

  @override
  String get purchaseBillMgmtColBill => 'ཐོ།';

  @override
  String get purchaseBillMgmtColBalance => 'ལྷག་ལུས།';

  @override
  String purchaseBillMgmtTotalCountLabel(int count) {
    return 'བསྡོམས།: $count';
  }

  @override
  String get purchaseBillMgmtNoBillsFoundTitle => 'ཉོ་ཐོ་མ་རྙེད།';

  @override
  String get purchaseBillMgmtCreateFirstMessage =>
      'འགོ་འཛུགས་ཆེད་ཁྱེད་ཀྱི་ཉོ་ཐོ་དང་པོ་བཟོས།';

  @override
  String get purchaseBillMgmtTryAdjustingMessage =>
      'འཚོལ་བ་ཡང་ན་འདེམས་སྒྲུག་བསྒྱུར་བཅོས་གྱིས།';

  @override
  String get purchaseBillMgmtTitle => 'ཉོ་ཐོ།';

  @override
  String get purchaseBillMgmtUnknownSupplierLabel => 'སྤྲོད་མཁན་མི་ཤེས།';

  @override
  String get purchaseBillMgmtNotesSectionLabel => 'ཟིན་བྲིས།';

  @override
  String get purchaseBillMgmtItemsSectionLabel => 'རས་ཆས།';

  @override
  String get purchaseBillMgmtGrandTotalLabel => 'སྤྱིའི་བསྡོམས།';

  @override
  String get purchaseBillMgmtBillDetailsTitle => 'ཐོ་ཡིག་ཞིབ་ཕྲ།';

  @override
  String get purchaseBillMgmtExistingSupplierLabel => 'ད་ཡོད་སྤྲོད་མཁན།';

  @override
  String get purchaseBillMgmtWalkInSupplierLabel => 'འགྲོ་འོང་སྤྲོད་མཁན།';

  @override
  String get purchaseBillMgmtSupplierRequiredLabel => 'སྤྲོད་མཁན། *';

  @override
  String get purchaseBillMgmtBillNumberOptionalLabel => 'ཐོ་ཨང་། (འདེམས་ཐང་)';

  @override
  String get purchaseBillMgmtAutoGenerateHint => 'རང་འགུལ་བཟོ་བ།';

  @override
  String get purchaseBillMgmtBillDateRequiredLabel => 'ཐོའི་ཚེས་གྲངས། *';

  @override
  String get purchaseBillMgmtPickDateTooltip => 'ཚེས་གྲངས་འདེམས་པ།';

  @override
  String get purchaseBillMgmtAddAnyNotesHint => 'ཟིན་བྲིས་གང་རུང་སྣོན་པ།';

  @override
  String get purchaseBillMgmtAttachmentOptionalLabel => 'སྦྲེལ་ཡིག (འདེམས་ཐང་)';

  @override
  String get purchaseBillMgmtAttachFileHint => 'ཡིག་ཆ་སྦྲེལ་བ།';

  @override
  String get purchaseBillMgmtBrowseTooltip => 'བལྟ་ཞིབ';

  @override
  String get purchaseBillMgmtSelectSupplierMessage =>
      'སྤྲོད་མཁན་ཞིག་འདེམས་རོགས་ཡང་ན་འགྲོ་འོང་སྤྲོད་མཁན་ལ་བརྗེ་རོགས།';

  @override
  String get purchaseBillMgmtEnterSupplierNameMessage =>
      'སྤྲོད་མཁན་གྱི་མིང་འཇུག་རོགས།';

  @override
  String get purchaseBillMgmtAddAtLeastOneItemMessage =>
      'རས་ཆས་གཅིག་ཙམ་ཡང་སྣོན་རོགས།';

  @override
  String get purchaseBillMgmtUpdatedMessage =>
      'ཉོ་ཐོ་གསར་བཅོས་ལེགས་གྲུབ་བྱུང་།';

  @override
  String get purchaseBillMgmtCreatedMessage => 'ཉོ་ཐོ་ལེགས་གྲུབ་ངང་བཟོས་སོང་།';

  @override
  String get purchaseBillMgmtDraftSavedMessage =>
      'ཟིན་བྲིས་ཉར་ཚགས་བྱས་སོང་། — ཚོང་ཟོག་གསར་བཅོས་མ་བྱས།';

  @override
  String purchaseBillMgmtSaveErrorMessage(String error) {
    return 'ཉོ་ཐོ་ཉར་ཚགས་སྐབས་ནོར་འཁྲུལ།: $error';
  }

  @override
  String get purchaseBillMgmtEnterNameMessage => 'མིང་ཞིག་འཇུག་རོགས།';

  @override
  String get purchaseBillMgmtAddCustomItemTitle => 'རང་བཟོའི་རས་ཆས་སྣོན་པ།';

  @override
  String get purchaseBillMgmtDescriptionOptionalLabel =>
      'འགྲེལ་བཤད། (འདེམས་ཐང་)';

  @override
  String get purchaseBillMgmtQuantityLabel => 'གྲངས་ཀ།';

  @override
  String get purchaseBillMgmtCostPerUnitLabel => 'ཆ་རེའི་གོང་ཚད།';

  @override
  String get purchaseBillMgmtCostIncludesTaxLabel =>
      'ཆ་རེའི་གོང་ཚད་ནང་ཁྲལ་ཚུད་ཡོད།';

  @override
  String get purchaseBillMgmtDiscountPercentLabel => 'ཆག་ཡང་ %';

  @override
  String get purchaseBillMgmtSaleRateLabel => 'འཚོང་གོང་ (PTR)';

  @override
  String get purchaseBillMgmtBatchAutoTooltip => 'ཚན་ཁག་ཨང་གྲངས་བཟོ།';

  @override
  String get purchaseBillMgmtBatchRequiredMessage => 'ཚན་ཁག་ཨང་གྲངས་འགོད་རོགས།';

  @override
  String get invoiceBatchPickerTitle => 'ཚན་ཁག་འདེམས།';

  @override
  String invoiceBatchExpiredConfirm(String batch, String expiry) {
    return 'ཚན་ཁག $batch དུས་ཚོད་རྫོགས་ཟིན། ($expiry)། ད་དུང་འཚོང་ངམ།';
  }

  @override
  String invoiceBatchShortMessage(String batch, num stock, num qty) {
    return 'ཚན་ཁག $batch ནང་ $qty ཡི་ཆེད་དུ་ $stock ཁོ་ན་ལྷག་ཡོད། ལྷག་མ་ཚན་ཁག་རྗེས་མར་བགོ་བའམ། ཡང་ན་ཇི་ལྟར་ཡང་སྣོན་ནམ།';
  }

  @override
  String get invoiceBatchSplitButton => 'ཚན་ཁག་ཁག་ཏུ་བགོ';

  @override
  String get invoiceBatchChangeButton => 'ཚན་ཁག་བརྗེ';

  @override
  String get productBatchesTitle => 'ཚན་ཁག';

  @override
  String get productBatchesAddButton => 'ཚན་ཁག་སྣོན།';

  @override
  String get productBatchesEditTitle => 'ཚན་ཁག་བཟོ་བཅོས།';

  @override
  String get productBatchesAdjustTitle => 'ཉར་ཚགས་སྙོམས་སྒྲིག';

  @override
  String get productBatchesNewStockLabel => 'ཉར་ཚགས་གསར་པ།';

  @override
  String get productBatchesReasonLabel => 'རྒྱུ་མཚན། (འདེམས་རུང་)';

  @override
  String get productBatchesOpeningStockLabel => 'ཐོག་མའི་ཉར་ཚགས།';

  @override
  String get productBatchesNumberTakenMessage =>
      'ཐོན་རྫས་འདི་ལ་ཨང་གྲངས་འདིའི་ཚན་ཁག་ཡོད་ཟིན།';

  @override
  String get productBatchesTrackLabel => 'ཐོན་རྫས་འདིའི་ཚན་ཁག་ཉར་ཚགས།';

  @override
  String get productBatchesEmptyMessage => 'ད་དུང་ཚན་ཁག་མེད།';

  @override
  String get productBatchesNegativeTooltip =>
      'ཀླད་ཀོར་ལས་ཉུང་། ཚན་ཁག་འདི་ལ་བརྟག་དཔྱད་བྱེད་པའམ་ཉར་ཚགས་སྙོམས་སྒྲིག་བྱོས།';

  @override
  String get productBatchesManagedHelper =>
      'ཚན་ཁག་ཡོངས་བསྡོམས། — ཚན་ཁག་ནང་བཟོ་བཅོས་བྱོས།';

  @override
  String get productBatchesMrpHelper =>
      'ཉར་ཚགས་ཡོད་པའི་དུས་ཚོད་སྔོན་ལ་རྫོགས་པའི་ཚན་ཁག་ནས། — འདིར་བཟོ་བཅོས་བྱེད་མི་ཐུབ། 0 ཡང་ན་སྟོང་པ་སྟོན་ན། ཚན་ཁག་ནང་ཚན་ཁག་དེའི་ MRP འཇུག་རོགས།';

  @override
  String productBatchesFilterWithStock(int count) {
    return 'ཉར་ཚགས་ཡོད་པ། ($count)';
  }

  @override
  String productBatchesFilterExpired(int count) {
    return 'དུས་ཚོད་རྫོགས་ཟིན། ($count)';
  }

  @override
  String productBatchesFilterAll(int count) {
    return 'ཡོངས་རྫོགས། ($count)';
  }

  @override
  String get productBatchesSearchHint => 'ཚན་ཁག་ཨང་གྲངས་འཚོལ།';

  @override
  String get productBatchesNoMatchMessage => 'ཚན་ཁག་མཐུན་པ་མེད།';

  @override
  String get productBatchesTrackOffTitle =>
      'ཐོན་རྫས་འདིའི་ཚན་ཁག་ཉར་བ་མཚམས་འཇོག་གམ།';

  @override
  String get productBatchesTrackOffBody =>
      'དེའི་ཉར་ཚགས་ཨང་གྲངས་གཅིག་ཏུ་འགྱུར། ཚན་ཁག་ཉར་ཡོད། བསྐྱར་དུ་ཁ་ཕྱེ་ན་ཁྱད་པར་ OPENING ནང་འགྲོ།';

  @override
  String get productBatchesTrackOffButton => 'ཚན་ཁག་ཉར་བ་མཚམས་འཇོག';

  @override
  String get productBatchesNotTrackedMessage =>
      'ཐོན་རྫས་འདིའི་ཚན་ཁག་མི་ཉར། ཉར་ཚགས་ཨང་གྲངས་གཅིག་རེད།';

  @override
  String get productBatchesTrackOnButton => 'ཚན་ཁག་ཉར།';

  @override
  String get invoiceBatchNewButton => 'ཚན་ཁག་གསར་པ།';

  @override
  String get productMgmtExportBatchesButton => 'ཚན་ཁག་ཕྱིར་འདོན།';

  @override
  String get productMgmtCsvBatchStockNote =>
      'ཚན་ཁག་ལྟར་ཉར་བའི་ཐོན་རྫས་ཡོད་པའི་ཉར་ཚགས་དོ་སྣང་མི་བྱེད། ཐོན་རྫས་གསར་པའི་ཉར་ཚགས་ནི་དེའི་ཚན་ཁག་དང་པོ་ཡིན།';

  @override
  String get reportsInventoryValuationTab => 'རིན་གཞལ།';

  @override
  String get reportsNearExpiryTab => 'དུས་ཚོད་རྫོགས་ཉེ།';

  @override
  String get reportsBatchStockTab => 'ཚན་ཁག་ཉར་ཚགས།';

  @override
  String reportsExpiringWithinDaysLabel(int days) {
    return 'ཉིན་ $days ནང་དུས་ཚོད་རྫོགས།';
  }

  @override
  String get reportsExpiredBatchesLabel => 'དུས་ཚོད་རྫོགས་ཟིན།';

  @override
  String reportsNearExpiryTitle(int days) {
    return 'ཉིན་ $days ནང་དུས་ཚོད་རྫོགས་པའམ་རྫོགས་ཟིན་པའི་ཚན་ཁག';
  }

  @override
  String reportsDaysOption(int days) {
    return 'ཉིན་ $days';
  }

  @override
  String get reportsNoNearExpiryMessage =>
      'དུས་ཡུན་འདིའི་ནང་ཚན་ཁག་གང་ཡང་དུས་ཚོད་རྫོགས་མེད།';

  @override
  String get reportsBatchStockTitle => 'ཚན་ཁག་ལྟར་ཉར་ཚགས།';

  @override
  String get reportsNoBatchStockMessage => 'ཚན་ཁག་གང་ལའང་ཉར་ཚགས་མེད།';

  @override
  String get dashboardBatchExpiryTitle => 'ཚན་ཁག་དུས་ཚོད་རྫོགས་པ།';

  @override
  String dashboardBatchesExpiringLabel(int count) {
    return '$count ཉིན་ ༣༠ ནང་དུས་ཚོད་རྫོགས།';
  }

  @override
  String dashboardBatchesExpiredLabel(int count) {
    return '$count དུས་ཚོད་རྫོགས་ཟིན།';
  }

  @override
  String get purchaseBillMgmtEnterItemNameMessage => 'རས་ཆས་ཀྱི་མིང་འཇུག་རོགས།';

  @override
  String get purchaseBillMgmtInvalidValueMessage => 'མི་འཐད།';

  @override
  String get purchaseBillMgmtEditItemTitle => 'རས་ཆས་ཞུ་དག';

  @override
  String get purchaseBillMgmtEditItemTooltip => 'རས་ཆས་ཞུ་དག';

  @override
  String get purchaseBillMgmtRemoveItemTooltip => 'རས་ཆས་བསུབ་པ།';

  @override
  String get purchaseBillMgmtNoItemsAddedMessage => 'དེང་སང་རས་ཆས་སྣོན་མེད།';

  @override
  String purchaseBillMgmtLastCostLabel(String amount) {
    return 'མཐའ་མའི་ཉོ་གོང་།: $amount';
  }

  @override
  String get purchaseBillMgmtSearchProductsHint => 'སྣོན་ཆེད་ཐོན་རྫས་འཚོལ...';

  @override
  String get purchaseBillMgmtCustomBadgeLabel => 'རང་བཟོ།';

  @override
  String get purchaseBillMgmtQtyDetailLabel => 'གྲངས་ཀ།';

  @override
  String get purchaseBillMgmtUnitCostDetailLabel => 'ཆ་རེའི་གོང་ཚད།';

  @override
  String purchaseBillMgmtTaxInclusiveLabel(String rate) {
    return '$rate% ཁྲལ་ཚུད།';
  }

  @override
  String get purchaseBillMgmtNetCostDetailLabel => 'རྩ་བའི་གོང་ཚད།';

  @override
  String get purchaseBillMgmtEditPurchaseBillTitle => 'ཉོ་ཐོ་ཞུ་དག';

  @override
  String get purchaseBillMgmtUpdateSubtitle => 'ཉོ་ཐོ་འདི་གསར་བཅོས་གྱིས།';

  @override
  String get purchaseBillMgmtCreateSubtitle =>
      'ཁྱེད་ཀྱི་སྤྲོད་མཁན་ཆེད་ཉོ་ཐོ་གསར་པ་བཟོས།';

  @override
  String get purchaseBillMgmtSaveDraftButton => 'ཟིན་བྲིས་ཉར་ཚགས།';

  @override
  String get purchaseBillMgmtSavePurchaseBillButton => 'ཉོ་ཐོ་ཉར་ཚགས།';

  @override
  String get purchaseBillMgmtSelectSupplierFromListMessage =>
      'ཐོ་གནས་ནས་སྤྲོད་མཁན་ཞིག་འདེམས།';

  @override
  String get purchaseBillMgmtSearchSupplierHint => 'སྤྲོད་མཁན་འཚོལ';

  @override
  String get purchaseBillMgmtColItem => 'རས་ཆས།';

  @override
  String get purchaseBillMgmtColCost => 'ཉོ་གོང་།';

  @override
  String get purchaseBillMgmtColTaxPercent => 'ཁྲལ། %';

  @override
  String get purchaseBillMgmtPaymentRecordedMessage =>
      'འཇལ་བ་ཐོ་འགོད་བྱས་སོང་།';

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
  String get deliveryNotesSettingTitle => 'སྐྱེལ་འདྲེན་ཡིག་ཆ།';

  @override
  String get deliveryNotesSettingSubtitle =>
      'ཚོང་ཉོ་མཁན་ལ་བསྐུར་བའི་ཅ་ལག་ཐོ་འགོད་བྱེད་པར་སྐྱེལ་འདྲེན་ཡིག་ཆའི་ཐོ་གཞུང་སྣོན། ཁྲལ་ཤོག་ལ་བསྒྱུར་ཆོག';

  @override
  String get accessibilityBatchStockLabel => 'ཚན་ཁག་ལྟར་གྱི་ཅ་ལག་མཛོད།';

  @override
  String get accessibilityBatchStockSubtitle =>
      'ཚན་ཁག་རེ་རེའི་ཅ་ལག་དེ་རང་གི་དུས་ཚོད་རྫོགས་ཚེས་དང་ MRP བཅས་ཉར་ཚགས་བྱེད། ཉོ་སྒྲུབ་ནང་ཚན་ཁག་འགོད་པ་དང་། ཁྲལ་ཤོག་འབྲི་སྐབས་ཚན་ཁག་འདེམས། (དུས་ཚོད་སྔ་ཤོས་རྫོགས་རྒྱུ་དེ་སྔོན་ལ།)';

  @override
  String get batchStockEnableDialogTitle =>
      'ཚན་ཁག་ལྟར་གྱི་ཅ་ལག་མཛོད་འགོ་འཛུགས་སམ།';

  @override
  String get batchStockEnableDialogMessage =>
      'ཐོན་རྫས་རེ་རེའི་ད་ལྟའི་ཅ་ལག་དེ་ཚན་ཁག་དང་པོ་ཆགས་ཡོང་། (དེའི་ཚན་ཁག་ཨང་། ཡང་ན་ OPENING) ཞབས་ཞུ་དང་ཚད་མེད་ཅ་ལག་ཐོན་རྫས་ལ་ཤུགས་རྐྱེན་མེད། རྗེས་སུ་སྒོ་རྒྱག་ཆོག ཚན་ཁག་ཉར་ཚགས་བྱེད།';

  @override
  String get batchStockEnableButton => 'འགོ་འཛུགས།';

  @override
  String batchStockEnabledMessage(int count) {
    return 'ཐོན་རྫས་ $count ལ་ཚན་ཁག་ལྟར་གྱི་ཅ་ལག་མཛོད་འགོ་བཙུགས་ཟིན།';
  }

  @override
  String get deliveryNotePrefixLabel => 'སྐྱེལ་འདྲེན་ཡིག་ཆའི་སྔོན་སྦྱོར།';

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
  String get invoiceMgmtCancelVoidAction => 'Cancel / Void';

  @override
  String get invoiceMgmtDeclineReturnStockLabel => 'Return all items to stock';

  @override
  String get invoiceMgmtDeclineReturnStockHint =>
      'Untick if the goods didn\'t come back (damaged, used or kept).';

  @override
  String get invoiceMgmtDeclinedNoStockMessage =>
      'Sale cancelled (void). Stock unchanged.';

  @override
  String get invoiceMgmtTrashNoStockHint =>
      'Trash doesn\'t return stock. To cancel a sale, use Cancel / Void.';

  @override
  String get amountSeparatorLabel => 'Number format';

  @override
  String get amountSeparatorNoneLabel => 'No separator  (1234567.89)';

  @override
  String get amountSeparatorInternationalLabel =>
      'International  (1,234,567.89)';

  @override
  String get amountSeparatorIndianLabel => 'Indian  (12,34,567.89)';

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
      'སྔོན་ལྟ་བཟོ་བཞིན་ཡོད། ཅུང་ཙམ་སྒུག་རོགས།';

  @override
  String pdfLayoutPrintError(String error) {
    return 'པར་སྐྲུན་ནོར་འཁྲུལ། $error';
  }

  @override
  String get pdfLayoutRemoveTitle => 'རང་སྒྲིག་བཀོད་པ་འདོར་བ།';

  @override
  String pdfLayoutRemoveConfirm(String name) {
    return '\'$name\' འདོར་རྒྱུ་གཏན་འཁེལ་ལམ། སྔར་སྒྲིག་དཔེ་གཞི་འདོར་མི་ཐུབ།';
  }

  @override
  String pdfLayoutRemovedSnackbar(String name) {
    return 'བཀོད་པ་ \'$name\' འདོར་ཟིན།';
  }

  @override
  String get pdfLayoutAddTitle => 'དཔེ་གཞི་སྣོན་པ།';

  @override
  String get pdfLayoutAddSubtitle =>
      'བཀོད་པ་ནང་འདྲེན་ནམ་གསར་བཟོ་བྱེད་པ། Invoiso Template འཇུག་པ། ཡང་ན་ཆོག་མཆན་ལྡེ་མིག་འཇུག་པ།';

  @override
  String get pdfLayoutCreateEditJsonTitle => 'JSON བཟོ་བ། / བཅོས་སྒྲིག';

  @override
  String get pdfLayoutCreateEditJsonSubtitle =>
      'བཀོད་པའི་སྒྲིག་འགོད་སྦྱར་བའམ་བཅོས་སྒྲིག་བྱེད། ཐད་ཀར་ཞིབ་བཤེར་བཅས།';

  @override
  String get pdfLayoutImportFileTitle => 'JSON ཡིག་ཆ་ནས་ནང་འདྲེན།';

  @override
  String get pdfLayoutImportFileSubtitle =>
      'ཁྱེད་ཀྱི་སྒྲིག་ཆས་ནས་ .json ཡིག་ཆ་འདེམས།';

  @override
  String get pdfLayoutSaveCurrentTitle =>
      'ད་ལྟའི་སྒྲིག་འགོད་བཀོད་པ་ལྟར་ཉར་ཚགས།';

  @override
  String get pdfLayoutSaveCurrentSubtitle =>
      'ད་ལྟའི་གདམ་ག་ནས་ཡང་བསྐྱར་བཀོལ་རུང་བའི་དཔེ་གཞི་བཟོ།';

  @override
  String get pdfLayoutDefaultName => 'ངའི་རང་སྒྲིག་བཀོད་པ།';

  @override
  String get pdfLayoutDefaultDescription =>
      'སྒེར་གྱི་བཟོ་ལྟ་ཅན་གྱི་རང་སྒྲིག་དཔེ་གཞི།';

  @override
  String get pdfLayoutTooLarge => 'བཀོད་པ་ཆེ་དྲགས་འདུག (མང་ཤོས་ 512 KB)།';

  @override
  String get pdfLayoutCreateFromJsonTitle => 'JSON ནས་བཀོད་པ་བཟོ་བ།';

  @override
  String get pdfLayoutEditJsonTitle => 'བཀོད་པའི་ JSON བཅོས་སྒྲིག';

  @override
  String get pdfLayoutEditJsonHelp =>
      'JSON སྒྲིག་འགོད་བཅོས་སྒྲིག་བྱེད། ནོར་བའི་ JSON དང་ལེན་མི་བྱེད་ལ། ཉར་ཚགས་བྱས་པའི་བཀོད་པ་ཚབ་མི་བྱེད།';

  @override
  String get pdfLayoutPreviewButton => 'སྔོན་ལྟ།';

  @override
  String get pdfLayoutSaveApplyButton => 'ཉར་ཚགས་དང་ལག་བསྟར།';

  @override
  String get pdfLayoutAppliedToPreview =>
      'བཀོད་པ་སྔོན་ལྟར་ལག་བསྟར་བྱས་ཟིན། སྤྱོད་པར་སྒྲིག་འགོད་ཉར་ཚགས་བྱེད་རོགས།';

  @override
  String pdfLayoutCouldNotSave(String error) {
    return 'བཀོད་པ་ཉར་ཚགས་བྱེད་མ་ཐུབ། $error';
  }

  @override
  String get pdfLayoutJsonError => 'JSON ཡིག་ཆར་ནོར་འཁྲུལ་འདུག';

  @override
  String pdfLayoutImportedSnackbar(String name) {
    return 'རང་སྒྲིག་བཀོད་པ་ \'$name\' ལེགས་པར་ནང་འདྲེན་བྱས་ཟིན།';
  }

  @override
  String get pdfLayoutSaveAsTitle => 'རང་སྒྲིག་བཀོད་པ་ལྟར་ཉར་ཚགས།';

  @override
  String get pdfLayoutNameLabel => 'བཀོད་པའི་མིང་།';

  @override
  String get pdfLayoutDescriptionLabel => 'འགྲེལ་བཤད།';

  @override
  String get pdfLayoutSaveButton => 'བཀོད་པ་ཉར་ཚགས།';

  @override
  String get pdfLayoutFallbackName => 'རང་སྒྲིག་བཀོད་པ།';

  @override
  String pdfLayoutSavedSnackbar(String name) {
    return 'རང་སྒྲིག་བཀོད་པ་ \'$name\' ཉར་ཚགས་བྱས་ཟིན།';
  }

  @override
  String get pdfLayoutAddButton => 'དཔེ་གཞི་སྣོན་པ།';

  @override
  String get pdfLayoutInsertedSection => 'ཁྱེད་ཀྱིས་བསྣན་པའི་བཀོད་པ།';

  @override
  String get pdfLayoutDefaultSection => 'སྔར་སྒྲིག་དཔེ་གཞི།';

  @override
  String get pdfLayoutInsertButton => 'བཀོད་པ་བཙུད་པ།';

  @override
  String get pdfLayoutPreviewModePdf => 'PDF';

  @override
  String get pdfLayoutPreviewModeMock => 'དཔེ་རིས།';

  @override
  String get pdfLayoutGeneratingPreview =>
      'པར་སྐྲུན་སྔོན་ལྟ་ཏག་ཏག་བཟོ་བཞིན་ཡོད།...';

  @override
  String get pdfLayoutEditTooltip => 'བཀོད་པའི་ JSON བཅོས་སྒྲིག';

  @override
  String get pdfLayoutRemoveTooltip => 'བསྣན་པའི་བཀོད་པ་འདོར་བ།';

  @override
  String get pdfLayoutInsertedBadge => 'བསྣན་ཟིན།';

  @override
  String get pdfLayoutPaperSizeLocked =>
      'ཤོག་བུའི་ཆེ་ཆུང་ནི་འདེམས་པའི་རང་སྒྲིག་དཔེ་གཞི་ནས་ཡོང་།';

  @override
  String get pdfSettingsRepeatTableHeaderLabel =>
      'ཤོག་ངོས་རེ་རེར་རེའུ་མིག་གི་མགོ་ཡང་བསྐྱར་སྟོན།';

  @override
  String get licencesTitle => 'ཆོག་མཆན།';

  @override
  String get licencesThisComputer => 'གློག་ཀླད་འདི།';

  @override
  String get licencesActivationCodeLabel => 'སྤྱོད་འགོ་ཚབ་རྟགས།';

  @override
  String get licencesActivationCodeHelp =>
      'དཔེ་གཞི་ཉོ་སྐབས་ཚབ་རྟགས་འདི་མཉམ་དུ་གཏོང་རོགས། ཆོག་མཆན་གཅིག་གློག་ཀླད་འདིའི་ཚོང་ཁང་ཡོངས་ལ་སྤྱོད་ཆོག';

  @override
  String get licencesCopy => 'འདྲ་བཤུས།';

  @override
  String get licencesEnterKey => 'ཆོག་མཆན་ལྡེ་མིག་འཇུག་པ།';

  @override
  String get licencesGetMore => 'དཔེ་གཞི་མང་བ་ལེན་པ…';

  @override
  String get licencesEmpty => 'གློག་ཀླད་འདིར་ད་དུང་དཔེ་གཞིའི་ཆོག་མཆན་མེད།';

  @override
  String get licencesOverdueBanner =>
      'ཉིན་ ༣༠ རིང་ཁྱེད་ཀྱི་དཔེ་གཞིའི་ཆོག་མཆན་བདེན་དཔང་བྱེད་ཐུབ་མེད། དྲ་བར་མཐུད་ནས་ད་ལྟ་ཞིབ་བཤེར་བྱོས། ཡང་ན་དྲ་མེད་གསར་བཅོས་བྱོས།';

  @override
  String get licencesPendingBanner =>
      'ཆོག་མཆན་བདེན་དཔང་སྒུག་བཞིན་པ། ཞིབ་བཤེར་ལེགས་འགྲུབ་མ་བྱུང་བར་དུ་རིན་ཅན་དཔེ་གཞི་ཆུ་རྟགས་དང་བཅས་པར་སྐྲུན་ངེས།';

  @override
  String get licencesTemplatesAll =>
      'Invoiso Templates ཡོངས་རྫོགས། (Template Pass)';

  @override
  String licencesLastCheck(String date) {
    return 'ཞིབ་བཤེར་མཐའ་མ། $date';
  }

  @override
  String licencesValidUntil(String date) {
    return '$date བར་ནུས་ལྡན།';
  }

  @override
  String get licencesCheckNow => 'ད་ལྟ་ཞིབ་བཤེར།';

  @override
  String get licencesRenewOffline => 'དྲ་མེད་གསར་བཅོས།';

  @override
  String get licencesDeactivate => 'ནུས་མེད་གཏོང་བ།';

  @override
  String get licencesRemove => 'སུབ་པ།';

  @override
  String get licencesDeactivateConfirm =>
      'ཆོག་མཆན་འདི་གློག་ཀླད་འདི་ནས་སུབ་བམ། དེ་རྗེས་ལྡེ་མིག་གློག་ཀླད་གཞན་ཞིག་ཏུ་སྤྱོད་འགོ་འཛུགས་ཆོག';

  @override
  String get licencesDeactivated => 'ཆོག་མཆན་གློག་ཀླད་འདི་ནས་སུབ་ཟིན།';

  @override
  String get licencesStatusActive => 'ནུས་ལྡན།';

  @override
  String get licencesStatusOverdue => 'ཞིབ་བཤེར་དུས་ཡོལ།';

  @override
  String get licencesStatusPending => 'བདེན་དཔང་སྒུག་བཞིན།';

  @override
  String get licencesStatusRevoked => 'ཕྱིར་བསྡུས།';

  @override
  String get licencesStatusRefunded => 'དངུལ་ཕྱིར་སློག';

  @override
  String get licencesStatusExpired => 'དུས་ཚོད་རྫོགས།';

  @override
  String get licencesStatusMoved => 'གློག་ཀླད་གཞན་དུ་སྤོས།';

  @override
  String get licencesKeyDialogTitle => 'ཆོག་མཆན་ལྡེ་མིག་འཇུག་པ།';

  @override
  String get licencesKeyLabel => 'ཆོག་མཆན་ལྡེ་མིག';

  @override
  String get licencesEmailLabel =>
      'ཉོ་སྐབས་བེད་སྤྱོད་བྱས་པའི་གློག་འཕྲིན་ཁ་བྱང་།';

  @override
  String get licencesEmailHelp => 'ཆོག་མཆན་བསྐུར་ས་ཡི་གློག་འཕྲིན་ཁ་བྱང་།';

  @override
  String get licencesKeyHelp =>
      'ཉོས་རྗེས་ཐོབ་པའི་ལྡེ་མིག་སྦྱར་ནས་ཉོ་སྐབས་བེད་སྤྱོད་བྱས་པའི་གློག་འཕྲིན་ཁ་བྱང་འཇུག་རོགས། དེས་གློག་ཀླད་འདི་སྤྱོད་འགོ་འཛུགས།';

  @override
  String get licencesActivate => 'སྤྱོད་འགོ་འཛུགས།';

  @override
  String get licencesActivated => 'ཆོག་མཆན་སྤྱོད་འགོ་བཙུགས་ཟིན།';

  @override
  String get licencesChecked => 'ཆོག་མཆན་ཞིབ་བཤེར་ཚར།';

  @override
  String get licencesRenewTitle => 'དྲ་མེད་གསར་བཅོས།';

  @override
  String get licencesRenewStep1 =>
      '༡. རེ་ཞུའི་ཚབ་རྟགས་འདི་ང་ཚོར་གློག་འཕྲིན་ཐོག་གཏོང་རོགས།';

  @override
  String get licencesRenewStep2 => '༢. ཐོབ་པའི་གསར་བཅོས་ཚབ་རྟགས་སྦྱར་རོགས།';

  @override
  String get licencesRenewCodeLabel => 'གསར་བཅོས་ཚབ་རྟགས།';

  @override
  String get licencesRenewed => 'ཆོག་མཆན་གསར་བཅོས་ཟིན།';

  @override
  String get licencesStartupReminder =>
      'ཉིན་ ༣༠ རིང་ཁྱེད་ཀྱི་དཔེ་གཞིའི་ཆོག་མཆན་བདེན་དཔང་བྱེད་ཐུབ་མེད། སྒྲིག་འགོད། → ཆོག་མཆན་ཁ་ཕྱེ་ནས་ཞིབ་བཤེར་རམ་དྲ་མེད་གསར་བཅོས་བྱོས།';

  @override
  String get licenceErrInvalidKey =>
      'ཆོག་མཆན་ལྡེ་མིག་གམ་གློག་འཕྲིན་ཁ་བྱང་ནོར་འདུག གཉིས་ཀ་ཞིབ་བཤེར་བྱས་ནས་ཡང་བསྐྱར་ཚོད་ལྟ་བྱོས།';

  @override
  String get licenceErrActiveElsewhere =>
      'ལྡེ་མིག་འདི་གློག་ཀླད་གཞན་ཞིག་ཏུ་སྤྱོད་བཞིན་འདུག སྔོན་ལ་དེར་རམ་ཁྱེད་ཀྱི་རྩིས་ཐོའི་ཤོག་ངོས་སུ་ནུས་མེད་གཏོང་རོགས།';

  @override
  String get licenceErrBadGstin =>
      'ཚོང་ཁང་གི་ཆ་འཕྲིན་ནང་གི་ GSTIN ནུས་མེད་རེད། བཅོས་ནས་ཡང་བསྐྱར་ཚོད་ལྟ་བྱོས།';

  @override
  String get licenceErrBadActivationCode =>
      'གློག་ཀླད་འདིའི་སྤྱོད་འགོ་ཚབ་རྟགས་ངོས་ལེན་མ་བྱུང་། ང་ཚོར་འབྲེལ་བ་གནང་རོགས།';

  @override
  String get licenceErrTooManyMoves =>
      'ལྡེ་མིག་འདི་གློག་ཀླད་བར་ཐེངས་མང་དྲགས་པར་སྤོས་འདུག ང་ཚོར་འབྲེལ་བ་གནང་རོགས།';

  @override
  String get licenceErrRevoked => 'ཆོག་མཆན་འདི་ཕྱིར་བསྡུས་ཟིན།';

  @override
  String get licenceErrInvalidLicence =>
      'ཆོག་མཆན་འདི་བདེན་དཔང་བྱེད་ཐུབ་མ་སོང་། ང་ཚོར་འབྲེལ་བ་གནང་རོགས།';

  @override
  String get licenceErrRefunded => 'ཆོག་མཆན་འདིའི་དངུལ་ཕྱིར་སློག་ཟིན།';

  @override
  String get licenceErrExpired => 'ཆོག་མཆན་འདིའི་དུས་ཚོད་རྫོགས་ཟིན།';

  @override
  String get licenceErrMoved =>
      'ཆོག་མཆན་འདི་ད་ལྟ་གློག་ཀླད་གཞན་ཞིག་ཏུ་ནུས་ལྡན་ཡིན།';

  @override
  String get licenceErrRateLimited =>
      'ཚོད་ལྟ་མང་དྲགས་སོང་། སྐར་མ་ཁ་ཤས་སྒུག་ནས་ཡང་བསྐྱར་ཚོད་ལྟ་བྱོས།';

  @override
  String get licenceErrNetwork =>
      'ཆོག་མཆན་ཞབས་ཞུ་འཕྲུལ་ཆས་ལ་སླེབས་ཐུབ་མ་སོང་། དྲ་བའི་མཐུད་ལམ་ཞིབ་བཤེར་བྱས་ནས་ཡང་བསྐྱར་ཚོད་ལྟ་བྱོས།';

  @override
  String get licenceErrInvalidRenewal => 'གསར་བཅོས་ཚབ་རྟགས་འདི་ནུས་མེད་རེད།';

  @override
  String get licenceErrWrongLicence =>
      'གསར་བཅོས་ཚབ་རྟགས་འདི་ཆོག་མཆན་ནམ་གློག་ཀླད་གཞན་ཞིག་གི་ཡིན།';

  @override
  String licenceErrUnknown(String code) {
    return 'ནོར་འཁྲུལ་ཞིག་བྱུང་། ($code)';
  }

  @override
  String get storeTitle => 'Invoiso Templates';

  @override
  String get marketplaceTabTemplates => 'དཔེ་གཞི།';

  @override
  String get storeDownload => 'ཕབ་ལེན།';

  @override
  String get storeSubtitle =>
      'གྲ་སྒྲིག་ཟིན་པའི་ཚོང་ཐོ་བཀོད་པ། རིན་མེད། དཔེ་གཞིའི་ཤོག་ངོས་ནས་ཕབ་ལེན་བྱས་རྗེས། འདི་ནས་ དཔེ་གཞི་སྣོན་པ། → དཔེ་གཞི་འཇུག་པ… འདེམས། རིན་ཡོད། དཔེ་གཞིའི་ཤོག་ངོས་སུ་རེ་ཞུ་གཏོང་། ང་ཚོས་དངུལ་སྤྲོད་ཆ་འཕྲིན་དང་ཆོག་མཆན་ལྡེ་མིག་ལན་དུ་གཏོང་།';

  @override
  String get storeOffline =>
      'དཔེ་གཞིའི་ཐོ་གཞུང་འཇུག་ཐུབ་མ་སོང་། དྲ་བའི་མཐུད་ལམ་ཞིབ་བཤེར་བྱོས།';

  @override
  String get storeOfflineCached =>
      'ཁྱེད་དྲ་ཐོག་མ་ཡིན། — མཐའ་མའི་ཉར་ཚགས་བྱས་པའི་ཐོ་གཞུང་སྟོན་བཞིན་ཡོད།';

  @override
  String get marketplaceSubtitle =>
      'ཁྱེད་ཀྱི་ཚོང་ལས་ཆེད་ཀྱི་ཆེད་ལས་འགྲོ་སྤྲོད་དཔེ་གཞི།';

  @override
  String get marketplaceTabMine => 'ངའི་དཔེ་གཞི།';

  @override
  String get storeSearchHint => 'དཔེ་གཞི་འཚོལ།…';

  @override
  String get storeFilterAll => 'དཔེ་གཞི་ཡོངས།';

  @override
  String get storeFilterPaid => 'རིན་ཡོད།';

  @override
  String get storeFeatured => 'གདམ་ཁ།';

  @override
  String get storePreview => 'སྔོན་ལྟ།';

  @override
  String get storeNoMatches => 'ཁྱེད་ཀྱི་འཚོལ་བ་དང་མཐུན་པའི་དཔེ་གཞི་མེད།';

  @override
  String get storeMineEmpty =>
      'ཁྱེད་ཀྱིས་ཉོས་པའམ་འཇུག་སྒྲིག་བྱས་པའི་དཔེ་གཞི་འདིར་མངོན།';

  @override
  String get storeSamplePdf => 'དཔེ་མཚོན་ PDF';

  @override
  String storeReviewCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'བསམ་ཚུལ་ $count',
    );
    return '$_temp0';
  }

  @override
  String storeDownloadCount(String count) {
    return 'ཕབ་ལེན་ $count';
  }

  @override
  String get storeOpenWebsite => 'དྲ་ཚིགས་ཁ་ཕྱེ།';

  @override
  String get storeFree => 'རིན་མེད།';

  @override
  String storeOfferUntil(String date) {
    return 'རིན་གཅོག $date བར།';
  }

  @override
  String get storeLicensed => 'ཆོག་མཆན་ཡོད།';

  @override
  String get storeComingSoon => 'མྱུར་དུ་འབྱོར་ངེས།';

  @override
  String get storeBuy => 'ཉོ་བ།';

  @override
  String get storeGetFree => 'རིན་མེད་ཕབ་ལེན།';

  @override
  String get storeViewOnWebsite => 'དྲ་ཚིགས་སུ་ལྟ་བ།';

  @override
  String storeNoEmailApp(String email) {
    return 'གློག་འཕྲིན་མཉེན་ཆས་མ་རྙེད། $email ལ་འབྲི་རོགས།';
  }

  @override
  String get pdfLayoutGetMoreTitle => 'དཔེ་གཞི་མང་བ་ལེན་པ…';

  @override
  String get pdfLayoutGetMoreSubtitle =>
      'Invoiso Templates ལ་ལྟ་ཞིང་བཀོད་པ་ཞིག་ཉོ་བ།';

  @override
  String get pdfStoreCardTitle => 'དཔེ་གཞི་མང་བ་ལེན།';

  @override
  String pdfStoreCardSubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'སྣོན་རུང་བའི་བཀོད་པ་ $count',
      zero: 'རིན་མེད་དང་རིན་ཡོད་ཀྱི་ཚོང་ཐོ་བཀོད་པ།',
    );
    return '$_temp0';
  }

  @override
  String get pdfLayoutEnterKeyTitle => 'ཆོག་མཆན་ལྡེ་མིག་འཇུག་པ…';

  @override
  String get pdfLayoutEnterKeySubtitle =>
      'ཉོས་ཟིན་པའི་དཔེ་གཞི་སྤྱོད་འགོ་འཛུགས།';

  @override
  String get pdfPackInstallTitle => 'དཔེ་གཞི་འཇུག་པ…';

  @override
  String get pdfPackInstallSubtitle =>
      'Invoiso Template ཡིག་ཆ (.invoiso) སྣོན་པ།';

  @override
  String get pdfPackStatusFree => 'རིན་མེད།';

  @override
  String get pdfPackStatusLicensed => 'ཆོག་མཆན་ཡོད།';

  @override
  String get pdfPackStatusPending => 'ཆོག་མཆན་བདེན་དཔང་སྒུག་བཞིན།';

  @override
  String get pdfPackStatusUnavailable => 'ཁ་ཕྱེ་མི་ཐུབ།';

  @override
  String pdfPackVersion(int version) {
    return 'པར་གཞི་ $version';
  }

  @override
  String get pdfFixedSignatureNote =>
      'དཔེ་གཞི་འདིའི་མིང་རྟགས་གནས་ས་གཏན་འཁེལ་ཡིན། མིང་རྟགས་གནས་ས་སྒྲིག་འགོད་མི་འཇུག';

  @override
  String pdfPackUpdated(String name, int version) {
    return '$name པར་གཞི་ $version ལ་གསར་བསྒྱུར་བྱས་ཟིན།';
  }

  @override
  String pdfPackAlreadyInstalled(String name) {
    return '$name སྔོན་ནས་བཙུགས་ཟིན།';
  }

  @override
  String pdfPackOlderThanInstalled(String name) {
    return '$name ཡི་པར་གཞི་གསར་བ་སྔོན་ནས་བཙུགས་ཟིན།';
  }

  @override
  String get pdfPackNotSupported =>
      'Invoiso ཡི་པར་གཞི་འདིས་ Invoiso Templates ཁ་ཕྱེ་མི་ཐུབ། invoiso.co.in ནས་གཞུང་འབྲེལ་མཉེན་ཆས་ཕབ་ལེན་བྱོས།';

  @override
  String get pdfPackNotGenuine => 'འདི་ Invoiso ཡི་དཔེ་གཞི་ཡིག་ཆ་ངོ་མ་མ་རེད།';

  @override
  String get pdfPackNeedsAppUpdate =>
      'དཔེ་གཞི་འདི་ལ་ Invoiso ཡི་པར་གཞི་གསར་བ་དགོས། མཉེན་ཆས་གསར་བསྒྱུར་བྱོས།';

  @override
  String pdfPackLicenceNeeded(String name) {
    return '$name གསར་བསྒྱུར་བྱེད་པར་ཆོག་མཆན་དགོས། བཙུགས་ཟིན་པའི་པར་གཞི་ཉར་ཡོད།';
  }

  @override
  String get pdfPackInstalledTitle => 'དཔེ་གཞི་བཙུགས་ཟིན།';

  @override
  String pdfPackUseNow(String name) {
    return '$name བཙུགས་ཟིན། ད་ལྟ་བེད་སྤྱོད་བྱེད་དམ།';
  }

  @override
  String get pdfPackUseButton => 'བེད་སྤྱོད།';

  @override
  String get pdfPackLaterButton => 'རྗེས་སུ།';

  @override
  String get pdfPackRemoveTooltip => 'དཔེ་གཞི་སུབ་པ།';

  @override
  String pdfPackRemoveConfirm(String name) {
    return '$name གློག་ཀླད་འདི་ནས་སུབ་བམ། དེ་བེད་སྤྱོད་བྱེད་པའི་ཚོང་ཁང་རྣམས་ཀྱིས་ནང་འདྲེས་དཔེ་གཞི་ཐོག་པར་སྐྲུན་བྱེད། རྗེས་སུ་ཡང་བསྐྱར་འཇུག་ཆོག';
  }

  @override
  String pdfPackRemoved(String name) {
    return '$name སུབ་ཟིན།';
  }

  @override
  String get storeInstalled => 'བཙུགས་ཟིན།';

  @override
  String get pdfPackNoJsonCopy =>
      'Invoiso Template འདེམས་ཡོད་སྐབས་སྤྱོད་མི་ཐུབ།';

  @override
  String get storeDownloadFromAccount => 'རྩིས་ཐོའི་ཤོག་ངོས་ནས་ཕབ་ལེན།';

  @override
  String licencesEndedReminder(String names, String reason) {
    return '$names ཡི་ཆོག་མཆན། $reason། དེ་ད་ནས་བེད་སྤྱོད་བྱེད་མི་ཐུབ། ཚོང་ཐོར་ནང་འདྲེས་དཔེ་གཞི་སྤྱོད། སྒྲིག་འགོད། → ཆོག་མཆན་ལ་ལྟོས།';
  }

  @override
  String get licencesStatusTrialNeedsCheck => 'ཚོད་ལྟ། – དྲ་བ་དགོས།';

  @override
  String get pdfPackStatusNeedsLicence => 'ཆོག་མཆན་དགོས།';

  @override
  String get pdfPackStatusTrialEnded => 'ཚོད་ལྟ་རྫོགས་སོང་།';

  @override
  String pdfPackStatusTrialUntil(String date) {
    return 'ཚོད་ལྟ། · $date ལ་རྫོགས།';
  }

  @override
  String licencesTrialOfflineReminder(String names) {
    return '$names ཡི་ཚོད་ལྟར་དྲ་བ་དགོས། མུ་མཐུད་དུ་བེད་སྤྱོད་བྱེད་པར་གློག་ཀླད་འདི་དྲ་བར་མཐུད་རོགས།';
  }

  @override
  String get settingsNavColumnLabelsLabel => 'ཀ་ཐིག་གི་མིང་།';

  @override
  String get columnLabelsScreenTitle => 'ཀ་ཐིག་གི་མིང་རང་སྒྲིག';

  @override
  String get columnLabelsIntro =>
      'ཐོ་ཁྲ་དང་། གོང་ཚད་ཐོ། འཛིན་ཤོག ཁེ་ཕན/བུ་ལོན་ཐོ་ཡིག་ནང་གི་རྒྱུ་ཆའི་རེའུ་མིག་གི་ཀ་ཐིག་ཁ་བྱང་བསྒྱུར། སྔར་སྒྲིག་མིང་ཉར་བར་སྟོང་པར་བཞག';

  @override
  String get columnLabelsWarning =>
      'མིང་ཐུང་ངུ་བཞག (ཡི་གེ་ ༢༠ ལས་མི་མང་།)། མིང་རིང་པོ་ཀ་ཐིག་ནང་མི་ཤོང་བར་ཐོ་ཁྲའི་བཀོད་པ་འཐོར་སྲིད། ལྷག་པར་ A5 དང་ A6 དྲོད་ཤུགས་འཛིན་ཤོག་ཐོག';

  @override
  String get columnLabelsScopeNote =>
      'དཔེ་གཞི་ཡོངས་ (ཚོང་ར་དཔེ་གཞི་ཚུད་) དང་དྲོད་ཤུགས་འཛིན་ཤོག་ལ་འཇུག སྟོང་པར་བཞག་པའི་ས་ཁོངས་ལ་དཔེ་གཞིས་རང་གི་ཁ་བྱང་ཉར།';

  @override
  String get columnLabelsMetadataNote =>
      'ཚོང་ཁྲའི་སྒྲིག་འགོད → ཐོན་རྫས་ཀྱི་གནས་ཚུལ་སྟར་པའི་ནང་ཁ་ཕྱེ་བའི་ཐོན་རྫས་སྟར་པ་ཁ་སྣོན། A4 དཔེ་གཞི་ཁོ་ནར་པར་འདེབས།';

  @override
  String get columnLabelsQtyNote =>
      'གྲངས་འབོར་གྱི་མིང་ཐོ་ཁྲ་གསར་པ་རེ་རེར་ཉར། མིང་གཞན་དག་ PDF ཡོངས་ལ་འཇུག ཐོ་ཁྲ་རྙིང་པ་ཡང་ཚུད།';

  @override
  String get columnLabelsSavedMessage => 'ཀ་ཐིག་གི་མིང་ཉར་ཟིན།';

  @override
  String get columnLabelsSuggestionsTooltip => 'གྲོས་འགོ';

  @override
  String columnLabelsDefaultHint(String name) {
    return 'སྔར་སྒྲིག: $name';
  }

  @override
  String get columnLabelsSlNoLabel => 'ཨང་རིམ་ཀ་ཐིག';

  @override
  String get columnLabelsItemLabel => 'རྒྱུ་ཆའི་ཀ་ཐིག';

  @override
  String get columnLabelsHsnLabel => 'HSN/SAC ཀ་ཐིག';

  @override
  String get columnLabelsPriceLabel => 'གོང་ཚད་ཀ་ཐིག';

  @override
  String get columnLabelsTaxLabel => 'ཁྲལ་ཀ་ཐིག';

  @override
  String get columnLabelsDiscountLabel => 'གོང་ཆག་ཀ་ཐིག';

  @override
  String get columnLabelsTotalLabel => 'བསྡོམས་ཀ་ཐིག';

  @override
  String get authInstallationIdCopied =>
      'སྒྲིག་འཇུག་ ID སྦྱར་སྡེར་དུ་འདྲ་བཤུས་བྱས་ཟིན།';

  @override
  String get authCopyInstallationIdTooltip => 'སྒྲིག་འཇུག་ ID འདྲ་བཤུས།';

  @override
  String get authShareInstallationId =>
      'ལན་གྱི་ཨང་རྟགས་ཐོབ་ཆེད་འོག་གི་སྒྲིག་འཇུག་ ID རོགས་རམ་ཚོགས་པར་སྐུར།';

  @override
  String get authInvalidOrExpiredCode => 'ཨང་རྟགས་ནོར་འདུག་གམ་དུས་ཚོད་འདས་ཟིན།';

  @override
  String authTooManyTries(String time) {
    return 'ནོར་འཁྲུལ་ཚོད་ལྟ་མང་དྲགས་འདུག $time རྗེས་སུ་ཡང་བསྐྱར་ཚོད་ལྟ་གནང་།';
  }

  @override
  String get authBackToLogin => 'ནང་འཛུལ་ལ་ཕྱིར་ལོག';

  @override
  String get authLoading => 'ནང་འཇུག་བྱེད་བཞིན་པ།...';

  @override
  String get authResponseCodeLabel => 'ལན་གྱི་ཨང་རྟགས།';

  @override
  String get authRecoveryCodeLabel => 'སླར་གསོའི་ཨང་རྟགས།';

  @override
  String get authUsernameLabel => 'བེད་སྤྱོད་པའི་མིང་།';

  @override
  String get authNewPasswordMinLabel => 'གསང་ཚིག་གསར་པ། (ཉུང་མཐར་ཡིག་འབྲུ་ 8)';

  @override
  String get authConfirmNewPasswordLabel => 'གསང་ཚིག་གསར་པ་གཏན་འཁེལ།';

  @override
  String get authPasswordTooShort => 'གསང་ཚིག་གསར་པར་ཉུང་མཐར་ཡིག་འབྲུ་ 8 དགོས།';

  @override
  String get authPasswordSameAsUsername =>
      'གསང་ཚིག་དེ་བེད་སྤྱོད་པའི་མིང་དང་གཅིག་མཚུངས་ཡིན་མི་ཆོག';

  @override
  String get authPasswordsDoNotMatch => 'གསང་ཚིག་མཐུན་མི་འདུག';

  @override
  String authCompanyLine(String name) {
    return 'ཚོང་ལས། $name';
  }

  @override
  String get loginForgotUsername => 'བེད་སྤྱོད་པའི་མིང་བརྗེད་སོང་ངམ།';

  @override
  String get loginForgotPassword => 'གསང་ཚིག་བརྗེད་སོང་ངམ།';

  @override
  String get loginCantSignIn => 'ནང་འཛུལ་བྱེད་མ་ཐུབ་བམ།';

  @override
  String get loginFindMyUsername => 'ངའི་བེད་སྤྱོད་པའི་མིང་འཚོལ།';

  @override
  String get loginResetMyPassword => 'ངའི་གསང་ཚིག་བསྐྱར་སྒྲིག';

  @override
  String get forgotUsernameTitle => 'ཁྱེད་ཀྱི་བེད་སྤྱོད་པའི་མིང་འཚོལ།';

  @override
  String get forgotUsernameIntro =>
      'ཁྱེད་རང་གིས་བཀང་བའི་ཆ་འཕྲིན་གཅིག་འབྲི་རོགས། ཚོང་ལས་ཆ་འཕྲིན་ནང་གི་ཚོང་ལས་གློག་འཕྲིན་ནམ་ཁ་པར། ཡང་ན་ཁྱེད་ཀྱི་གསང་ཚིག';

  @override
  String get forgotUsernameEmailTab => 'གློག་འཕྲིན།';

  @override
  String get forgotUsernamePhoneTab => 'ཁ་པར།';

  @override
  String get forgotUsernamePasswordTab => 'གསང་ཚིག';

  @override
  String get forgotUsernameEmailLabel => 'ཚོང་ལས་ཀྱི་གློག་འཕྲིན།';

  @override
  String get forgotUsernamePhoneLabel => 'ཚོང་ལས་ཀྱི་ཁ་པར།';

  @override
  String get forgotUsernamePasswordLabel => 'ཁྱེད་ཀྱི་གསང་ཚིག';

  @override
  String get forgotUsernameFillField => 'ས་སྟོང་འདི་ཁ་སྐོང་རོགས།';

  @override
  String get forgotUsernameNoMatch =>
      'ཚོང་ལས་འདིའི་ནང་མཐུན་པ་མ་རྙེད། ནང་འཛུལ་ངོས་སུ་འདེམས་པའི་ཚོང་ལས་ལ་ཞིབ་བཤེར་གནང་།';

  @override
  String get forgotUsernameFoundOne => 'ཁྱེད་ཀྱི་བེད་སྤྱོད་པའི་མིང་ནི།';

  @override
  String get forgotUsernameFoundMany => 'རྙེད་པའི་བེད་སྤྱོད་པའི་མིང་།';

  @override
  String get forgotUsernameUseThis => 'བེད་སྤྱོད་པའི་མིང་འདི་བེད་སྤྱོད།';

  @override
  String get forgotUsernameFindButton => 'བེད་སྤྱོད་པའི་མིང་འཚོལ།';

  @override
  String get forgotUsernameAskSupportLink =>
      'འདི་དག་གང་ཡང་དྲན་གྱི་མི་འདུག་གམ། རོགས་རམ་ཚོགས་པ་ནས་ཨང་རྟགས་ལེན།';

  @override
  String get forgotUsernameUseOtherLink =>
      'གློག་འཕྲིན་དང་ཁ་པར། ཡང་ན་གསང་ཚིག་བེད་སྤྱོད།';

  @override
  String get forgotPasswordTitle => 'གསང་ཚིག་བསྐྱར་སྒྲིག';

  @override
  String get forgotPasswordRecoveryTab => 'སླར་གསོའི་ཨང་རྟགས།';

  @override
  String get forgotPasswordSupportTab => 'རོགས་རམ་ཞུ།';

  @override
  String get forgotPasswordRecoveryIntro =>
      'ཁྱེད་ཀྱི་བེད་སྤྱོད་པའི་མིང་དང་ཉར་བའི་སླར་གསོའི་ཨང་རྟགས་འབྲི། ཨང་རྟགས་མེད་ན། \"རོགས་རམ་ཞུ།\" འདེམས།';

  @override
  String get forgotPasswordEnterUsernameAndResponse =>
      'བེད་སྤྱོད་པའི་མིང་དང་ལན་གྱི་ཨང་རྟགས་འབྲི་རོགས།';

  @override
  String get forgotPasswordEnterUsernameAndRecovery =>
      'བེད་སྤྱོད་པའི་མིང་དང་སླར་གསོའི་ཨང་རྟགས་འབྲི་རོགས།';

  @override
  String get forgotPasswordStillLoading =>
      'སྒུག་རོགས། སྒྲིག་འཇུག་ཆ་འཕྲིན་ནང་འཇུག་བྱེད་བཞིན་ཡོད།';

  @override
  String get forgotPasswordWrongRecovery =>
      'བེད་སྤྱོད་པའི་མིང་ངམ་སླར་གསོའི་ཨང་རྟགས་ནོར་འདུག';

  @override
  String get forgotPasswordVerified =>
      'ར་སྤྲོད་ལེགས་གྲུབ། གསང་ཚིག་གསར་པ་འབྲི་རོགས།';

  @override
  String forgotPasswordResettingFor(String name) {
    return 'འདིའི་ནང་འཛུལ་བསྐྱར་སྒྲིག་བྱེད་བཞིན། $name';
  }

  @override
  String get forgotPasswordVerify => 'ར་སྤྲོད།';

  @override
  String get forgotPasswordSetNew => 'གསང་ཚིག་གསར་པ་སྒྲིག';

  @override
  String get forgotPasswordResetDone =>
      'གསང་ཚིག་བསྐྱར་སྒྲིག་ལེགས་གྲུབ། ནང་འཛུལ་གནང་རོགས།';

  @override
  String get forgotPasswordResetFailed =>
      'གསང་ཚིག་བསྐྱར་སྒྲིག་མ་ཐུབ། ཡང་བསྐྱར་ཚོད་ལྟ་གནང་།';

  @override
  String get recoveryCodePromptTitle => 'ཁྱེད་ཀྱི་སླར་གསོའི་ཨང་རྟགས་བཟོ།';

  @override
  String get recoveryCodePromptBody =>
      'གལ་ཏེ་གསང་ཚིག་བརྗེད་ན། སླར་གསོའི་ཨང་རྟགས་ཀྱིས་རོགས་རམ་ཚོགས་པར་འབྲེལ་བ་མི་དགོས་པར་རང་ཉིད་ཀྱིས་བསྐྱར་སྒྲིག་བྱེད་ཐུབ། སྐར་མ་གཅིག་ཙམ་ལས་མི་དགོས།';

  @override
  String get recoveryCodeLater => 'རྗེས་སུ།';

  @override
  String get recoveryCodeCreateNow => 'ད་ལྟ་བཟོ།';

  @override
  String get recoveryCodeTitle => 'ཁྱེད་ཀྱི་སླར་གསོའི་ཨང་རྟགས།';

  @override
  String recoveryCodeIntro(String username) {
    return 'གལ་ཏེ་\"$username\"ཡི་གསང་ཚིག་བརྗེད་ན། \"གསང་ཚིག་བརྗེད་སོང་ངམ།\" ནང་ཨང་རྟགས་འདི་བེད་སྤྱད་དེ་གསང་ཚིག་གསར་པ་སྒྲིག ཨང་རྟགས་འདི་ཐེངས་གཅིག་ཁོ་ན་མངོན། ད་ལྟ་ཉར་རོགས།';
  }

  @override
  String get recoveryCodeCopy => 'ཨང་རྟགས་འདྲ་བཤུས།';

  @override
  String get recoveryCodeCopied =>
      'སླར་གསོའི་ཨང་རྟགས་སྦྱར་སྡེར་དུ་འདྲ་བཤུས་བྱས་ཟིན།';

  @override
  String get recoveryCodeSaveTxt => '.txt ལ་ཉར།';

  @override
  String get recoveryCodeSaveDialogTitle => 'སླར་གསོའི་ཨང་རྟགས་ཉར།';

  @override
  String get recoveryCodeSaved => 'ཉར་ཟིན།';

  @override
  String recoveryCodeSaveFailed(String error) {
    return 'ཡིག་ཆ་ཉར་མ་ཐུབ། $error';
  }

  @override
  String recoveryCodePrintFailed(String error) {
    return 'པར་སྐྲུན་མ་ཐུབ། $error';
  }

  @override
  String get recoveryCodeWarning =>
      'གསང་བར་ཉར་རོགས། ཨང་རྟགས་འདི་ཡོད་མཁན་སུས་ཀྱང་གསང་ཚིག་འདི་བསྐྱར་སྒྲིག་བྱེད་ཐུབ། ཨང་རྟགས་གསར་པ་བཟོས་ན་འདི་ནུས་མེད་དུ་འགྱུར།';

  @override
  String get recoveryCodeSavedCheckbox => 'ངས་ཨང་རྟགས་འདི་ཉར་ཟིན།';

  @override
  String get recoveryCodeContinue => 'མུ་མཐུད།';

  @override
  String get recoveryCodeFileTitle => 'Invoiso སླར་གསོའི་ཨང་རྟགས།';

  @override
  String recoveryCodeFileUsername(String name) {
    return 'བེད་སྤྱོད་པའི་མིང་། $name';
  }

  @override
  String recoveryCodeFileCode(String code) {
    return 'ཨང་རྟགས། $code';
  }

  @override
  String recoveryCodeFileCreated(String date) {
    return 'བཟོས་པའི་ཚེས། $date';
  }

  @override
  String get recoveryCodeFileHowTo =>
      'གསང་ཚིག་བརྗེད་སོང་ངམ། ནང་འཛུལ་ངོས་སུ་\"གསང་ཚིག་བརྗེད་སོང་ངམ།\" ལ་མནན་ནས་ཨང་རྟགས་འདི་བེད་སྤྱོད།';

  @override
  String get recoveryCodeFilePrivate =>
      'གསང་བར་ཉར་རོགས། ཨང་རྟགས་འདི་ཡོད་མཁན་སུས་ཀྱང་གསང་ཚིག་འདི་བསྐྱར་སྒྲིག་བྱེད་ཐུབ།';

  @override
  String get userMgmtRecoveryCodeButton => 'སླར་གསོའི་ཨང་རྟགས།';

  @override
  String get userMgmtNewRecoveryCodeTitle => 'སླར་གསོའི་ཨང་རྟགས་གསར་པ་བཟོ་འམ།';

  @override
  String get userMgmtNewRecoveryCodeBody =>
      'ཁྱེད་ལ་སླར་གསོའི་ཨང་རྟགས་ཡོད་ཟིན། གསར་པ་བཟོས་ན་རྙིང་པ་ནུས་མེད་དུ་འགྱུར།';

  @override
  String get userMgmtNewRecoveryCodeConfirm => 'ཨང་རྟགས་གསར་པ་བཟོ།';

  @override
  String invoiceMgmtRestoreSourceCancelledDeliveryNote(String number) {
    return 'ཐོ་ཁྲ་འདི་སྙིགས་སྣོད་དུ་བཅུག་རྗེས་སྐྱེལ་འདྲེན་ཡིག་ཆ་ #$number མེད་པར་བཟོས་ཟིན། ཐོ་ཁྲ་སླར་གསོ་བྱེད་ངེས། འོན་ཀྱང་སྐྱེལ་འདྲེན་ཡིག་ཆ་མེད་པར་བཟོས་པ་ལྟར་གནས་ཤིང་འདི་དང་འབྲེལ་མི་སྲིད།';
  }

  @override
  String invoiceMgmtRestoreSourceDeclinedQuotation(String number) {
    return 'ཐོ་ཁྲ་འདི་སྙིགས་སྣོད་དུ་བཅུག་རྗེས་རིན་གོང་ཚད་འཇོག་ #$number ངོས་ལེན་མ་བྱས། ཐོ་ཁྲ་སླར་གསོ་བྱེད་ངེས། འོན་ཀྱང་རིན་གོང་ཚད་འཇོག་ངོས་ལེན་མ་བྱས་པ་ལྟར་གནས་ཤིང་འདི་དང་འབྲེལ་མི་སྲིད།';
  }

  @override
  String get cloudOfflineBanner =>
      'དྲ་རྒྱའི་འབྲེལ་མཐུད་མེད། ད་ལྟ་བཟོ་བཅོས་ཉར་ཚགས་བྱེད་མི་ཐུབ།';

  @override
  String get cloudNotSentMessage =>
      'དྲ་རྒྱའི་འབྲེལ་མཐུད་མེད། ཅི་ཡང་བསྐུར་མེད། དྲ་ཐོག་ཏུ་ཡོང་རྗེས་ཡང་བསྐྱར་ཚོད་ལྟ་བྱོས།';

  @override
  String get cloudUnknownOutcomeMessage =>
      'ཞབས་ཞུ་འཕྲུལ་ཆས་ཀྱི་ལན་མ་ཐོབ་གོང་འབྲེལ་མཐུད་ཆད། ཁྱེད་ཀྱིས་ཅི་ཞིག་ཉར་ཚགས་བྱེད་བཞིན་ཡོད་ན། ཡང་བསྐྱར་ཚོད་ལྟ་མ་བྱས་གོང་དེ་ཉར་ཚགས་བྱས་མིན་ཞིབ་བཤེར་བྱོས།';

  @override
  String cloudImportStoppedMessage(int done, int total) {
    return 'འབྲེལ་མཐུད་མ་ཆད་གོང་ $total ནང་ནས་ $done ནང་འདྲེན་བྱས།';
  }

  @override
  String cloudImportStoppedAtLeastMessage(int done, int total) {
    return 'འབྲེལ་མཐུད་མ་ཆད་གོང་ $total ནང་ནས་ཉུང་མཐར་ $done ནང་འདྲེན་བྱས།';
  }

  @override
  String get cloudImportAgainMessage =>
      'དྲ་ཐོག་ཏུ་ཡོང་རྗེས་ཡིག་ཆ་དེ་ཉིད་ཡང་བསྐྱར་ནང་འདྲེན་བྱོས། སྔར་ནང་འདྲེན་བྱས་པའི་ཕྲེང་རྣམས་བསྐྱར་ཟློས་སུ་མངོན། དེ་དག་གི་ཞིབ་ཕྲ་ཆ་ཚང་ཉར་ཚགས་ཡོང་ཆེད་ «ཚབ་བརྗེ།» འདེམས་རོགས།';

  @override
  String get cloudImportUnmatchedCustomersMessage =>
      'གློག་འཕྲིན་ནམ་ཁ་པར་མེད་པའི་ཚོང་ཉོ་བ་རྣམས་མཐུན་སྒྲིག་བྱེད་མི་ཐུབ། དེས་ན་སྔོན་ལ་ཐོ་གཞུང་ཞིབ་བཤེར་བྱོས།';

  @override
  String get cloudImportUnmatchedSuppliersMessage =>
      'GSTIN དང་ཁ་པར། གློག་འཕྲིན་མེད་པའི་མཁོ་སྤྲོད་པ་རྣམས་མཐུན་སྒྲིག་བྱེད་མི་ཐུབ། དེས་ན་སྔོན་ལ་ཐོ་གཞུང་ཞིབ་བཤེར་བྱོས།';

  @override
  String get accessibilityMarkupLabel => 'མ་གནས་དང་ཁེ་སྣོན།';

  @override
  String get accessibilityMarkupSubtitle =>
      'མ་གནས་ལས་འཚོང་གོང་རྩིས་རྒྱག ཁེ་སྣོན་ % བྲིས་ན་གོང་ཚད་རང་འགུལ་གྱིས་འགོད། ཁྲལ་ཤོག་ཐོག་ནམ་ཡང་མི་པར།';

  @override
  String get fieldMarkupPercentLabel => 'ཁེ་སྣོན་ %';

  @override
  String get fieldLineCostLabel => 'མ་གནས། (ཁྲལ་མ་ཚུད།)';

  @override
  String get fieldNotOnInvoiceHelper => 'ཁྲལ་ཤོག་ཐོག་མི་མངོན།';

  @override
  String get accessibilityIdleLogoutLabel => 'ལས་མི་བྱེད་སྐབས་ཕྱིར་འཐེན།';

  @override
  String get accessibilityIdleLogoutSubtitle =>
      'དུས་ཡུན་འདིའི་རིང་ལས་ཀ་གང་ཡང་མ་བྱས་ན་ཕྱིར་འཐེན་བྱེད། ཉར་ཚགས་མ་བྱས་པའི་ལས་ཀ་བརླག་འགྲོ། གང་ཡང་མེད། = ནང་འཛུལ་གནས་སྐབས་མུ་མཐུད།';

  @override
  String accessibilityIdleLogoutMinutes(int count) {
    return 'སྐར་མ་ $count';
  }

  @override
  String get accessibilityIdleLogoutOneHour => 'ཆུ་ཚོད་ ༡';

  @override
  String get backupAutoTitle => 'རང་འགུལ་ཉར་ཚགས།';

  @override
  String get backupAutoOff => 'སྒོ་རྒྱག';

  @override
  String get backupAutoHourly => 'ཆུ་ཚོད་རེ་རེ།';

  @override
  String get backupAutoDaily => 'ཉིན་རེ།';

  @override
  String get backupAutoWeekly => 'བདུན་ཕྲག་རེ།';

  @override
  String get backupAutoMonthly => 'ཟླ་བ་རེ།';

  @override
  String backupAutoDayOfMonth(int day) {
    return 'ཚེས་ $day';
  }

  @override
  String get backupAutoNote =>
      'མཉེན་ཆས་ཁ་ཕྱེ་ཡོད་སྐབས་ལས་ཀ་བྱེད། ཉར་ཚགས་ཆད་ན་ནང་འཛུལ་རྗེས་མའི་སྐབས་འདྲི། གསར་ཤོས་ ༥ དང་ཉིན་ ༧ རྗེས་མའི་ཉིན་རེར་གཅིག་ཉར། ཁྱེད་རང་གིས་བཟོས་པ་རྣམས་ནམ་ཡང་མི་བསུབ།';

  @override
  String get backupAutoNoneYet => 'ད་ལྟ་རང་འགུལ་ཉར་ཚགས་མེད།';

  @override
  String backupAutoLast(String date) {
    return 'རང་འགུལ་ཉར་ཚགས་མཐའ་མ། $date';
  }

  @override
  String backupAutoFailedMessage(String error) {
    return 'རང་འགུལ་ཉར་ཚགས་མ་ཐུབ། $error';
  }

  @override
  String get backupMissedTitle => 'ཉར་ཚགས་ཆད་སོང་།';

  @override
  String get backupFailedTitle => 'ཉར་ཚགས་མ་ཐུབ།';

  @override
  String backupMissedBody(String date) {
    return '$date ལ་འཆར་བའི་རང་འགུལ་ཉར་ཚགས་མ་བྱུང་། དུས་དེར་ཀུང་སི་འདི་མཉེན་ཆས་ནང་ཁ་ཕྱེ་མེད་པས་རེད།';
  }

  @override
  String get backupNowQuestion => 'ད་ལྟ་ཉར་ཚགས་བྱེད་དམ།';

  @override
  String get backupNowButton => 'ད་ལྟ་ཉར་ཚགས་བྱོས།';
}
