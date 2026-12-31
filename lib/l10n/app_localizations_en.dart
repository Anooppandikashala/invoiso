// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Invoiso';

  @override
  String get actionSave => 'Save';

  @override
  String get actionCancel => 'Cancel';

  @override
  String get actionSkip => 'Skip';

  @override
  String get actionNext => 'Next';

  @override
  String get actionBack => 'Back';

  @override
  String get actionGetStarted => 'Get Started';

  @override
  String get commonLanguage => 'Language';

  @override
  String get commonBeta => 'Beta';

  @override
  String get commonSystemDefault => 'System Default';

  @override
  String get commonTheme => 'Theme';

  @override
  String get themeLight => 'Light';

  @override
  String get themeDark => 'Dark';

  @override
  String get themeSystem => 'System';

  @override
  String get onboardingStepCompanyTitle => 'Company';

  @override
  String get onboardingStepCompanySubtitle => 'Tell us about your business';

  @override
  String get onboardingStepInvoiceTitle => 'Invoice Settings';

  @override
  String get onboardingStepInvoiceSubtitle => 'Set up how your invoices work';

  @override
  String get onboardingStepPurchaseBillsTitle => 'Purchase Bills & Suppliers';

  @override
  String get onboardingStepPurchaseBillsSubtitle =>
      'Track supplier bills and stock purchases (optional)';

  @override
  String get onboardingStepAppearanceTitle => 'Invoice Appearance';

  @override
  String get onboardingStepAppearanceSubtitle =>
      'Pick a page size and template';

  @override
  String get onboardingStepDoneTitle => 'All Set';

  @override
  String get onboardingCompanyNameLabel => 'Company Name';

  @override
  String get onboardingCountryLabel => 'Country';

  @override
  String get onboardingLogoLabel => 'Company Logo';

  @override
  String get onboardingCurrencyLabel => 'Currency';

  @override
  String get onboardingDateFormatLabel => 'Date Format';

  @override
  String get onboardingInvoiceStartingNumberLabel => 'Invoice Starting Number';

  @override
  String get onboardingLeadingZerosLabel => 'Leading Zeros';

  @override
  String get onboardingLeadingZerosSubtitle =>
      'Pad invoice numbers to 8 digits (e.g. 00000007)';

  @override
  String get onboardingDefaultTaxRateLabel => 'Default Tax Rate (%)';

  @override
  String get onboardingEnablePurchaseBillsSuppliersLabel =>
      'Enable Purchase Bills & Suppliers';

  @override
  String get onboardingEnablePurchaseBillsSuppliersSubtitle =>
      'Adds Purchase Bills and Suppliers to the dashboard menu. You can change this anytime in Settings.';

  @override
  String get onboardingPageSizeLabel => 'Page Size';

  @override
  String get onboardingTemplateLabel => 'Invoice Template';

  @override
  String get onboardingDoneHeadline => 'You\'re all set!';

  @override
  String get onboardingDoneBody =>
      'Your company, invoice and template details are saved. You can update any of these later from Settings.';

  @override
  String get splashInitErrorTitle => 'Initialization Error';

  @override
  String splashInitErrorMessage(String error) {
    return 'Failed to initialize the database.\n\n$error';
  }

  @override
  String get actionRetry => 'Retry';

  @override
  String loadFailedMessage(String error) {
    return 'Could not load the data: $error';
  }

  @override
  String get splashInitializingMessage => 'Initializing App...';

  @override
  String get testGateNoInternetTitle =>
      'Test installer needs internet access to verify.';

  @override
  String get testGateExpiredTitle => 'This test build has expired.';

  @override
  String get testGateNoInternetSubtitle => 'Connect to the internet and retry.';

  @override
  String testGateExpiredSubtitle(String email) {
    return 'Contact support: $email';
  }

  @override
  String get dashboardSessionExpiredMessage =>
      'Session expired due to inactivity.';

  @override
  String get dashboardUnknownTabLabel => 'Unknown tab';

  @override
  String dashboardInvoiceLayoutTooltip(String layout) {
    return 'Invoice layout: $layout — tap for info';
  }

  @override
  String get dashboardLayoutNew => 'New';

  @override
  String get dashboardLayoutClassic => 'Classic';

  @override
  String get dashboardInvoiceLayoutDialogTitle => 'Invoice layout';

  @override
  String dashboardInvoiceLayoutDialogBody(String layout) {
    return 'You\'re using the $layout \"New Invoice\" layout. You can switch it from Settings > Accessibility. Note: switching mid-edit discards any unsaved changes on this form.';
  }

  @override
  String get actionClose => 'Close';

  @override
  String get dashboardOpenSettingsAction => 'Open Settings';

  @override
  String get dashboardCollapseSidebarTooltip => 'Collapse sidebar';

  @override
  String get dashboardExpandSidebarTooltip => 'Expand sidebar';

  @override
  String get navDashboard => 'Dashboard';

  @override
  String get navNewInvoice => 'New Document';

  @override
  String get navInvoices => 'Invoices';

  @override
  String get navServices => 'Cash Exchange Services';

  @override
  String get navQuotations => 'Quotations';

  @override
  String get navReceipts => 'Receipts';

  @override
  String get navCreditNotes => 'Credit Notes';

  @override
  String get navDebitNotes => 'Debit Notes';

  @override
  String get navCustomers => 'Customers';

  @override
  String get navProducts => 'Products';

  @override
  String get navReports => 'Reports';

  @override
  String get navPurchaseBills => 'Purchase Bills';

  @override
  String get navSuppliers => 'Suppliers';

  @override
  String get navSettings => 'Settings';

  @override
  String get navMarketplace => 'Marketplace';

  @override
  String get navNewBadge => 'NEW';

  @override
  String get dashboardMarketplaceBannerTitle => 'New: Template Marketplace';

  @override
  String get dashboardMarketplaceBannerSubtitle =>
      'Professional invoice designs for your business, free and premium, ready to install.';

  @override
  String get dashboardMarketplaceBannerAction => 'Browse templates';

  @override
  String get dashboardRoleAdmin => 'Admin';

  @override
  String get dashboardRoleUser => 'User';

  @override
  String get dashboardSupportTooltip => 'Support';

  @override
  String get buyMeCoffeeLabel => 'Buy me a coffee';

  @override
  String get supportInvoisoTitle => 'Help Invoiso Grow';

  @override
  String get supportInvoisoMessage =>
      'If Invoiso makes your work easier, consider contributing to its development. Every contribution helps us improve the project and keep it free for everyone.';

  @override
  String get supportCoffeeHint => 'Card payment, any country';

  @override
  String get supportGithubLabel => 'Sponsor on GitHub';

  @override
  String get supportGithubHint => 'Needs a GitHub account';

  @override
  String get supportUpiLabel => 'Contribute via UPI';

  @override
  String get supportUpiHint => 'India, any UPI app';

  @override
  String get supportLinkFailedMessage =>
      'Couldn\'t open the browser. Copy this link and open it yourself:';

  @override
  String get dashboardLogoutTooltip => 'Logout';

  @override
  String get dashboardTestBuildBadge => 'TEST BUILD';

  @override
  String get dashboardTestBadgeShort => 'TEST';

  @override
  String get dashboardKeyboardShortcutsTitle => 'Keyboard Shortcuts';

  @override
  String get dashboardShortcutsBannerTitle => 'New: Keyboard shortcuts';

  @override
  String get dashboardShortcutsBannerSubtitle =>
      'Ctrl+Q for a new invoice, Ctrl+S to save, and more.';

  @override
  String get dashboardPurchaseBannerTitle => 'New: Purchase Bills & Suppliers';

  @override
  String get dashboardPurchaseBannerSubtitle =>
      'Record supplier bills, update stock automatically, and track what you owe each supplier.';

  @override
  String get dashboardPurchaseBannerAction => 'Enable';

  @override
  String get dashboardViewAllAction => 'View all';

  @override
  String get dashboardLayoutBannerTitle => 'New: Multiple dashboard layouts';

  @override
  String get dashboardLayoutBannerSubtitle =>
      'Switch between Default, Classic, Bento, and Simple Feed using the grid icon in the top-right.';

  @override
  String get actionGotIt => 'Got it';

  @override
  String get dashboardThemeBannerTitle => 'New: Dark mode';

  @override
  String get dashboardThemeBannerSubtitle =>
      'We\'re still polishing it — switch it on from Settings > Company Info and let us know what looks off.';

  @override
  String dashboardSupportBannerTitle(String count) {
    return 'You\'ve created $count invoices!';
  }

  @override
  String get dashboardSupportBannerReviewSubtitle =>
      'Enjoying Invoiso? A quick review helps a lot.';

  @override
  String get dashboardSupportBannerSupportSubtitle =>
      'Looks like Invoiso is part of your workflow. If it\'s been helpful, consider supporting the project — whenever it feels right.';

  @override
  String get dashboardReviewAction => 'Review';

  @override
  String get dashboardSupportAction => 'Contribute';

  @override
  String get dashboardOverviewTitle => 'Dashboard Overview';

  @override
  String get actionRefresh => 'Refresh';

  @override
  String get helpSearchTooltip => 'Search Help & Settings';

  @override
  String dashboardOutOfStockCountLabel(int count) {
    return '$count out of stock';
  }

  @override
  String get dashboardRevenueCollectedLabel => 'Revenue Collected';

  @override
  String get dashboardOutstandingLabel => 'Outstanding';

  @override
  String dashboardOverdueCountLabel(int count) {
    return '$count overdue';
  }

  @override
  String get dashboardRecentInvoicesTitle => 'Recent Documents';

  @override
  String get dashboardLastFiveInvoicesLabel => 'Last 5 documents';

  @override
  String get dashboardColDocumentNo => 'Document no.';

  @override
  String get dashboardColType => 'Type';

  @override
  String get dashboardNoInvoicesYetTitle => 'No invoices yet';

  @override
  String get dashboardNoInvoicesYetSubtitle =>
      'Create your first invoice to see it here';

  @override
  String get actionView => 'View';

  @override
  String get actionEdit => 'Edit';

  @override
  String get actionDuplicate => 'Duplicate';

  @override
  String get actionPdfPreview => 'PDF Preview';

  @override
  String get actionDownloadPdf => 'Download PDF';

  @override
  String get actionPrint => 'Print';

  @override
  String get actionPayment => 'Payment';

  @override
  String get actionDelete => 'Delete';

  @override
  String get actionRecordPayment => 'Record Payment';

  @override
  String dashboardDueDateLabel(String date) {
    return 'Due: $date';
  }

  @override
  String get labelInvoice => 'Invoice';

  @override
  String get labelQuotation => 'Quotation';

  @override
  String get labelReceipt => 'Receipt';

  @override
  String get labelDeliveryNote => 'Delivery Note';

  @override
  String get deliveryNoteAgainstInvoiceLabel => 'Against invoice #';

  @override
  String get deliveryNoteTitleChallanLabel => 'Delivery Challan';

  @override
  String get createInvoiceDeliveryNoteTitleLabel => 'Delivery note title';

  @override
  String get invoiceSettingsDefaultDeliveryNoteTitleLabel =>
      'Default delivery note title';

  @override
  String get invoiceSettingsDeliveryNoteLayoutLabel => 'Delivery note layout';

  @override
  String get deliveryNoteLayoutSameAsInvoice => 'Same as invoice (with prices)';

  @override
  String get deliveryNoteLayoutSimpleChallan =>
      'Simple challan (with values, GST)';

  @override
  String get deliveryNoteLayoutChallanNoPrices => 'Simple challan (no prices)';

  @override
  String get navDeliveryNotes => 'Delivery Notes';

  @override
  String get deliveryNoteStatusOpen => 'Open';

  @override
  String get deliveryNoteStatusDelivered => 'Delivered';

  @override
  String get deliveryNoteStatusCancelled => 'Cancelled';

  @override
  String get deliveryNoteStatusInvoiced => 'Invoiced';

  @override
  String get deliveryNoteMarkDeliveredAction => 'Mark as Delivered';

  @override
  String get deliveryNoteCancelAction => 'Cancel Delivery Note';

  @override
  String get deliveryNoteHideCancelledLabel => 'Hide cancelled delivery notes';

  @override
  String deliveryNoteCancelConfirmBody(String number) {
    return 'Cancel delivery note #$number? This can\'t be undone. Stock doesn\'t change.';
  }

  @override
  String deliveryNoteRestoreBlocked(String number) {
    return 'Delivery note #$number stays in trash: its invoice is cancelled or in trash, or already has another active delivery note.';
  }

  @override
  String get deliveryNoteCreateAction => 'Create Delivery Note';

  @override
  String deliveryNoteBadge(String number) {
    return 'DC #$number';
  }

  @override
  String deliveryNoteBlocksInvoiceMessage(String invoice, String note) {
    return 'Invoice #$invoice has delivery note #$note. Cancel the delivery note first.';
  }

  @override
  String deliveryNoteAlreadyExists(String invoice, String note) {
    return 'Invoice #$invoice already has delivery note #$note.';
  }

  @override
  String dashboardWelcomeBackMessage(String username) {
    return 'Welcome back, $username';
  }

  @override
  String get dashboardBusinessGlanceSubtitle =>
      'Here\'s your business at a glance';

  @override
  String get dashboardDueSoonTitle => 'Due Soon';

  @override
  String dashboardInvoiceCountLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count invoices',
      one: '1 invoice',
    );
    return '$_temp0';
  }

  @override
  String get dashboardTodayTomorrowLabel => 'Today & Tomorrow';

  @override
  String get dashboardDueTodayBadge => 'Due Today';

  @override
  String get dashboardDueTomorrowBadge => 'Due Tomorrow';

  @override
  String get dashboardOverdueSectionTitle => 'Overdue';

  @override
  String get dashboardOldestFirstLabel => 'Oldest first';

  @override
  String dashboardDaysOverdueLabel(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days days overdue',
      one: '1 day overdue',
    );
    return '$_temp0';
  }

  @override
  String get dashboardNewStockQuantityLabel => 'New Stock Quantity';

  @override
  String get actionUpdate => 'Update';

  @override
  String get labelService => 'Service';

  @override
  String get labelProduct => 'Product';

  @override
  String dashboardStockLabel(num count) {
    return 'Stock: $count';
  }

  @override
  String get actionUpdateStock => 'Update Stock';

  @override
  String get paymentStatusPaid => 'Paid';

  @override
  String get paymentStatusPartial => 'Partial';

  @override
  String get paymentStatusUnpaid => 'Unpaid';

  @override
  String get dashboardDuplicateInvoiceTitle => 'Duplicate Invoice';

  @override
  String dashboardDuplicateInvoiceBody(String number, String customerName) {
    return 'Create a copy of Invoice #$number\n($customerName) as:';
  }

  @override
  String get dashboardDeleteInvoiceTitle => 'Delete Invoice';

  @override
  String dashboardDeleteInvoiceBody(String number) {
    return 'Are you sure you want to delete Invoice #$number? This action cannot be undone.';
  }

  @override
  String get dashboardLayoutTooltip => 'Dashboard Layout';

  @override
  String get dashboardLayoutDefaultTitle => 'Default';

  @override
  String get dashboardLayoutDefaultSubtitle => 'Original layout';

  @override
  String get dashboardLayoutClassicSubtitle => 'Charts + KPI grid';

  @override
  String get dashboardLayoutBentoTitle => 'Bento';

  @override
  String get dashboardLayoutBentoSubtitle => 'Hero chart + card grid';

  @override
  String get dashboardLayoutSimpleTitle => 'Simple Feed';

  @override
  String get dashboardLayoutSimpleSubtitle => 'Clean list view';

  @override
  String get dashboardTotalInvoicesLabel => 'Total Invoices';

  @override
  String get dashboardRevenueLast6MonthsTitle => 'Revenue — Last 6 Months';

  @override
  String get dashboardNoPaymentDataYetLabel => 'No payment data yet';

  @override
  String get dashboardFinancialOverviewTitle => 'Financial Overview';

  @override
  String get dashboardCollectedLabel => 'Collected';

  @override
  String dashboardInvoiceCountOverdueLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count invoices overdue',
      one: '1 invoice overdue',
    );
    return '$_temp0';
  }

  @override
  String dashboardLastNLabel(int n) {
    return 'Last $n';
  }

  @override
  String get labelCustomer => 'Customer';

  @override
  String get labelAmount => 'Amount';

  @override
  String get dashboardZeroLeftLabel => '0 left';

  @override
  String get labelStock => 'Stock';

  @override
  String get actionPay => 'Pay';

  @override
  String get dashboardQuickActionsTitle => 'Quick Actions';

  @override
  String get dashboardPdfActionsTooltip => 'PDF Actions';

  @override
  String get dashboardActionsTooltip => 'Actions';

  @override
  String get dashboardTopCustomersTitle => 'Top Customers';

  @override
  String get dashboardTopProductsTitle => 'Top Products';

  @override
  String dashboardUnitsLabel(String qty) {
    return '$qty units';
  }

  @override
  String get dashboardBetaBadge => 'BETA';

  @override
  String get dashboardOutOfStockSectionTitle => 'Out of Stock';

  @override
  String dashboardItemCountLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items',
      one: '1 item',
    );
    return '$_temp0';
  }

  @override
  String get dashboardTapToRestockLabel => 'Tap to restock';

  @override
  String get createInvoiceUnsavedChangesTitle => 'Unsaved changes';

  @override
  String get createInvoiceUnsavedChangesMessage =>
      'You have unsaved changes in this invoice. Save them before leaving?';

  @override
  String get createInvoiceKeepEditingButton => 'Keep Editing';

  @override
  String get actionDiscard => 'Discard';

  @override
  String createInvoiceErrorLoadingDataMessage(String e) {
    return 'Error loading data: $e';
  }

  @override
  String get createInvoiceInsufficientStockTitle => 'Insufficient Stock';

  @override
  String createInvoiceInsufficientStockMessage(num stock, double qty) {
    return 'Only $stock unit(s) available. Add $qty anyway?';
  }

  @override
  String get createInvoiceAddAnywayButton => 'Add Anyway';

  @override
  String get createInvoiceOutOfStockTitle => 'Out of Stock';

  @override
  String createInvoiceOutOfStockMessage(String name) {
    return '$name is out of stock. Add anyway?';
  }

  @override
  String get createInvoiceUnlimitedStockLabel => 'Unlimited Stock';

  @override
  String createInvoiceAvailableStockLabel(num stock) {
    return 'Available Stock: $stock';
  }

  @override
  String get fieldDiscountLabel => 'Discount';

  @override
  String get fieldUnitPriceOverrideLabel => 'Unit Price (override)';

  @override
  String get fieldExtraCostLabel => 'Extra Cost (optional)';

  @override
  String get fieldInsertAtPositionLabel => 'Insert at position';

  @override
  String get actionAdd => 'Add';

  @override
  String get createInvoiceProductAlreadyAddedMessage =>
      'This product has already been added';

  @override
  String get createInvoiceCustomerNameRequiredMessage =>
      'Please provide customer name';

  @override
  String get createInvoiceAtLeastOneItemRequiredMessage =>
      'Please add at least one item';

  @override
  String createInvoiceCreatedSuccessMessage(String invoiceTypeLabel) {
    return '$invoiceTypeLabel created successfully!';
  }

  @override
  String createInvoiceErrorCreatingMessage(String e) {
    return 'Error creating invoice: $e';
  }

  @override
  String get createInvoiceEditItemTitle => 'Edit Item';

  @override
  String get createInvoiceCustomItemTitle => 'Custom Item';

  @override
  String get fieldItemNameLabel => 'Item Name';

  @override
  String get fieldAliasForPdfLabel => 'Alias (for PDF)';

  @override
  String get fieldUnitPriceLabel => 'Unit Price';

  @override
  String get fieldRateLabel => 'Rate';

  @override
  String get fieldTaxRateLabel => 'Tax Rate (%)';

  @override
  String get fieldPriceIncludesTaxLabel => 'Price includes tax';

  @override
  String get createInvoicePhoneAlreadyInUseTitle =>
      'Phone Number Already In Use';

  @override
  String createInvoicePhoneAlreadyInUseMessage(String ownerName) {
    return 'This phone number belongs to \"$ownerName\".\n\nCannot save this customer with a phone number that already belongs to someone else.';
  }

  @override
  String get actionOk => 'OK';

  @override
  String get createInvoiceCustomerNameRequiredBeforeSavingMessage =>
      'Please enter a customer name before saving';

  @override
  String get createInvoicePhoneChangedTitle => 'Phone Number Changed';

  @override
  String createInvoicePhoneChangedMessage(String name) {
    return 'The phone number for \"$name\" was changed.\n\nUpdate their existing record, or save these details as a new customer?';
  }

  @override
  String get createInvoiceSaveAsNewButton => 'Save as New';

  @override
  String get createInvoiceUpdateExistingButton => 'Update Existing';

  @override
  String createInvoiceCustomerUpdatedMessage(String name) {
    return '$name updated in customer list';
  }

  @override
  String get createInvoiceCustomerAlreadyExistsTitle =>
      'Customer Already Exists';

  @override
  String createInvoiceCustomerAlreadyExistsMessage(String name) {
    return '\"$name\" is already saved with this phone number.\n\nUse their existing details, or update their record with the current information?';
  }

  @override
  String get createInvoiceUseExistingButton => 'Use Existing';

  @override
  String createInvoiceUsingExistingCustomerMessage(String name) {
    return 'Using existing customer \"$name\"';
  }

  @override
  String createInvoiceCustomerSavedMessage(String name) {
    return '$name saved to customer list';
  }

  @override
  String get createInvoiceCustomerRecordGoneMessage =>
      'Customer record no longer exists';

  @override
  String get createInvoiceCustomerRefreshedMessage =>
      'Customer details refreshed';

  @override
  String get fieldLabelLabel => 'Label';

  @override
  String get hintLabelExample => 'e.g. Shipping';

  @override
  String get tooltipRemove => 'Remove';

  @override
  String get createInvoiceAddRowButton => 'Add Row';

  @override
  String get fieldDiscountPerUnitLabel => 'Discount per unit';

  @override
  String get createInvoiceDiscountPerUnitFormulaOn =>
      '(price − discount) × qty';

  @override
  String get createInvoiceDiscountPerUnitFormulaOff =>
      '(price × qty) − discount';

  @override
  String get createInvoicePrevBalanceShortLabel => 'Prev. Balance';

  @override
  String get createInvoicePreviousBalanceDueLabel => 'Previous Balance Due';

  @override
  String get createInvoicePaymentSectionLabel => 'Payment';

  @override
  String get createInvoiceBalanceDueLabel => 'Balance Due';

  @override
  String createInvoicePaymentNotRecordedMessage(String error) {
    return 'Invoice saved, but the payment was not recorded: $error. Add it from the Invoices list.';
  }

  @override
  String createInvoiceSavedEarlierMessage(String number) {
    return '$number was already saved by your earlier try (the connection dropped before the app got the answer). Changes made after that weren\'t saved — edit it to add them.';
  }

  @override
  String get createInvoiceDueShortLabel => 'Due';

  @override
  String get createInvoiceTotalDueLabel => 'Total Due';

  @override
  String createInvoiceUpdatedSuccessMessage(String invoiceTypeLabel) {
    return '$invoiceTypeLabel updated successfully!';
  }

  @override
  String createInvoiceTotalBelowPaidMessage(String paid) {
    return 'The new total is less than the $paid already paid. Delete payments in Apply Payment first, or keep the total at or above that amount.';
  }

  @override
  String createInvoiceErrorUpdatingMessage(String e) {
    return 'Error updating invoice: $e';
  }

  @override
  String createInvoiceCreatedHeadline(String invoiceTypeLabel) {
    return '$invoiceTypeLabel Created Successfully!';
  }

  @override
  String createInvoiceIdLabel(String invoiceTypeLabel, String invoiceNumber) {
    return '$invoiceTypeLabel ID: $invoiceNumber';
  }

  @override
  String get createInvoiceViewDetailsLabel => 'View Details';

  @override
  String get createInvoicePreviewPdfLabel => 'Preview PDF';

  @override
  String get createInvoicePreviewPdfTooltip => 'Preview PDF (Shortcut: Ctrl+o)';

  @override
  String get createInvoicePrintPdfLabel => 'Print PDF';

  @override
  String get createInvoicePrintPdfTooltip => 'Print PDF (Shortcut: Ctrl+p)';

  @override
  String get actionDismiss => 'Dismiss';

  @override
  String get createInvoiceCreateNewInvoiceButton =>
      'Create New Document (Shortcut: Ctrl+q)';

  @override
  String createInvoiceAppBarTitle(String invoiceTypeLabel) {
    return 'Create New $invoiceTypeLabel';
  }

  @override
  String get commonLoadingDataMessage => 'Loading data...';

  @override
  String get createInvoiceAddItemBeforeCreatingMessage =>
      'Add at least one item before creating the invoice.';

  @override
  String createInvoiceCreatedTitleShort(String invoiceTypeLabel) {
    return '$invoiceTypeLabel Created';
  }

  @override
  String createInvoiceEditTitle(String invoiceTypeLabel) {
    return 'Edit $invoiceTypeLabel';
  }

  @override
  String createInvoiceDuplicateAsTitle(String invoiceTypeLabel) {
    return 'Duplicate as $invoiceTypeLabel';
  }

  @override
  String get createInvoiceNewShortLabel => 'New';

  @override
  String get createInvoiceNewInvoiceShortcutLabel =>
      'New Document (Shortcut: Ctrl+q)';

  @override
  String get createInvoiceSavingEllipsisLabel => 'Saving...';

  @override
  String get createInvoiceSaveCustomerLabel => 'Save customer';

  @override
  String get createInvoiceSelectExistingCustomerButton =>
      'Select from existing';

  @override
  String get createInvoiceRefreshCustomerTooltip =>
      'Refresh from saved customer';

  @override
  String get createInvoiceClearCustomerTooltip => 'Clear customer selection';

  @override
  String get fieldCustomerNameRequiredLabel => 'Customer Name *';

  @override
  String get fieldBusinessNameLabel => 'Business Name';

  @override
  String get fieldPhoneLabel => 'Phone';

  @override
  String get fieldGstinVatLabel => 'GSTIN / VAT';

  @override
  String get fieldEmailLabel => 'Email';

  @override
  String get fieldAddressLabel => 'Address';

  @override
  String get tooltipEditInLargerView => 'Edit in larger view';

  @override
  String get createInvoiceChooseCustomerTitle => 'Choose a customer';

  @override
  String get createInvoiceSearchCustomerLabel => 'Search customer';

  @override
  String get createInvoiceNoCustomersFoundMessage => 'No customers found';

  @override
  String createInvoiceDetailsHeading(String invoiceTypeLabel) {
    return '$invoiceTypeLabel DETAILS';
  }

  @override
  String get createInvoiceTypeFieldLabel => 'Document type';

  @override
  String get createInvoiceTypeLockedHelperText =>
      'Type can\'t be changed after creation';

  @override
  String get createInvoiceOrderDateLabel => 'Order date';

  @override
  String get createInvoiceOrderTimeLabel => 'Order time';

  @override
  String get createInvoiceDueDateLabel => 'Due date';

  @override
  String get createInvoiceGstTitleLabel => 'GST title';

  @override
  String get createInvoiceTaxTitleLabel => 'Tax title';

  @override
  String get gstTitleTaxInvoiceLabel => 'Tax Invoice';

  @override
  String get gstTitleBillOfSupplyLabel => 'Bill of Supply';

  @override
  String get gstTitleInvoiceCumBillLabel => 'Invoice-cum-Bill of Supply';

  @override
  String get gstTitleCashBillLabel => 'Cash Bill';

  @override
  String get gstTitleCreditNoteLabel => 'Credit Note';

  @override
  String get gstTitleDebitNoteLabel => 'Debit Note';

  @override
  String get gstTitleRevisedInvoiceLabel => 'Revised Invoice';

  @override
  String get createInvoiceSearchProductLabel =>
      'Search & add a product or service (Ctrl+F)';

  @override
  String get createInvoiceCustomItemButton => 'Custom item (Ctrl+M)';

  @override
  String get createInvoiceNoProductsFoundMessage => 'No products found';

  @override
  String createInvoiceItemAlreadyInProductListMessage(String name) {
    return '\"$name\" already exists in product list';
  }

  @override
  String createInvoiceProductSavedMessage(String name) {
    return '$name saved to product list';
  }

  @override
  String get createInvoiceSaveToProductListTooltip => 'Save to product list';

  @override
  String get tooltipEditItem => 'Edit item';

  @override
  String get tooltipRemoveItem => 'Remove item';

  @override
  String get createInvoiceNoItemsAddedMessage => 'No items added yet';

  @override
  String get createInvoiceSearchHintMessage => 'Search below or press Ctrl+F';

  @override
  String get createInvoiceDiscountFieldLabel => 'Invoice Discount';

  @override
  String get discountTypeAmountShortLabel => 'Amt';

  @override
  String get createInvoiceNotesOptionalLabel => 'Notes (optional)';

  @override
  String get createInvoiceNotesHint => 'Payment terms, thank-you note…';

  @override
  String get createInvoiceNotesTitle => 'Notes';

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
  String get createInvoiceHideNumberInPdfLabel => 'Hide document number in PDF';

  @override
  String get createInvoiceCustomNumberLabel => 'Custom number (optional)';

  @override
  String get createInvoiceCustomNumberHint =>
      'e.g. QUO-2026-014 — shown in PDF instead';

  @override
  String get createInvoiceEnableTaxLabel => 'Enable tax';

  @override
  String get createInvoiceGlobalRateTooltip => 'Global rate';

  @override
  String get createInvoicePerItemRateTooltip => 'Per item rate';

  @override
  String get createInvoiceDefaultTaxRateLabel => 'Default tax rate';

  @override
  String get createInvoiceTaxRateFromProductMessage =>
      'Tax rate from each product';

  @override
  String get createInvoiceInterStateLabel => 'Interstate supply (IGST)';

  @override
  String get createInvoicePaymentUpiAccountLabel => 'Payment UPI account';

  @override
  String get commonNoneLabel => 'None';

  @override
  String get createInvoiceBankAccountLabel => 'Bank account';

  @override
  String get fieldSubtotalLabel => 'Subtotal';

  @override
  String get createInvoiceDiscountColonLabel => 'Discount:';

  @override
  String get fieldTaxLabel => 'Tax';

  @override
  String get createInvoiceExtraCostFallbackLabel => 'Extra Cost';

  @override
  String createInvoiceDiscountPercentLabel(String toStringAsFixed) {
    return 'Invoice Discount ($toStringAsFixed%):';
  }

  @override
  String get createInvoiceInvoiceDiscountColonLabel => 'Invoice Discount:';

  @override
  String get fieldTotalLabel => 'Total';

  @override
  String get createInvoicePreviewLabel => 'Preview';

  @override
  String get createInvoicePreviewTooltip => 'Preview (Shortcut: Ctrl+o)';

  @override
  String get createInvoiceDownloadLabel => 'Download';

  @override
  String get createInvoicePrintTooltip => 'Print (Shortcut: Ctrl+p)';

  @override
  String get fieldUnitOverrideLabel => 'Unit (override)';

  @override
  String get commonCustomEllipsisLabel => 'Custom…';

  @override
  String get fieldCustomUnitLabel => 'Custom unit';

  @override
  String get invoiceMgmtMoveToTrashTitle => 'Move to Trash';

  @override
  String invoiceMgmtMoveToTrashBody(String number) {
    return 'Move Invoice #$number to trash?';
  }

  @override
  String get invoiceMgmtMovedToTrashMessage => 'Invoice moved to trash.';

  @override
  String invoiceMgmtFailedToLoadMessage(String error) {
    return 'Failed to load invoices: $error';
  }

  @override
  String invoiceMgmtExportToCsvTitle(String type) {
    return 'Export $type to CSV';
  }

  @override
  String get invoiceMgmtExportAllRecordsLabel => 'Export All Records';

  @override
  String get invoiceMgmtFilterByDateRangeLabel => 'Or filter by date range:';

  @override
  String get invoiceMgmtFromDateLabel => 'From Date';

  @override
  String get invoiceMgmtToDateLabel => 'To Date';

  @override
  String get invoiceMgmtDateRangeInvalidMessage =>
      'To date must be after From date.';

  @override
  String get actionExport => 'Export';

  @override
  String invoiceMgmtExportedRecordsMessage(int count, String path) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Exported $count records to: $path',
      one: 'Exported 1 record to: $path',
    );
    return '$_temp0';
  }

  @override
  String invoiceMgmtExportFailedMessage(String error) {
    return 'Export failed: $error';
  }

  @override
  String invoiceMgmtBulkMoveToTrashBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Move $count invoices to trash?',
      one: 'Move 1 invoice to trash?',
    );
    return '$_temp0';
  }

  @override
  String invoiceMgmtBulkMovedToTrashMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count invoices moved to trash.',
      one: '1 invoice moved to trash.',
    );
    return '$_temp0';
  }

  @override
  String invoiceMgmtBulkDeleteFailedMessage(String error) {
    return 'Bulk delete failed: $error';
  }

  @override
  String invoiceMgmtBulkExportedCsvMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Exported $count invoices to CSV',
      one: 'Exported 1 invoice to CSV',
    );
    return '$_temp0';
  }

  @override
  String invoiceMgmtCsvExportFailedMessage(String error) {
    return 'CSV export failed: $error';
  }

  @override
  String get invoiceMgmtDownloadPdfsTitle => 'Download PDFs';

  @override
  String invoiceMgmtSavePdfsPromptMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'How would you like to save $count PDFs?',
      one: 'How would you like to save 1 PDF?',
    );
    return '$_temp0';
  }

  @override
  String get invoiceMgmtSaveToFolderLabel => 'Save to Folder';

  @override
  String get invoiceMgmtSaveAsZipLabel => 'Save as ZIP';

  @override
  String get invoiceMgmtChooseFolderDialogTitle => 'Choose folder to save PDFs';

  @override
  String get invoiceMgmtSaveZipDialogTitle => 'Save ZIP file';

  @override
  String get invoiceMgmtCreatingZipLabel => 'Creating ZIP';

  @override
  String get invoiceMgmtGeneratingPdfsLabel => 'Generating PDFs';

  @override
  String invoiceMgmtProcessingPdfsMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Processing $count PDFs...',
      one: 'Processing 1 PDF...',
    );
    return '$_temp0';
  }

  @override
  String invoiceMgmtSavedToMessage(String path) {
    return 'Saved to: $path';
  }

  @override
  String invoiceMgmtPdfExportFailedMessage(String error) {
    return 'PDF export failed: $error';
  }

  @override
  String get invoiceMgmtDownloadByFilterTitle => 'Download PDFs by Filter';

  @override
  String get invoiceMgmtByDateLabel => 'By Date';

  @override
  String get invoiceMgmtByInvoiceNumberLabel => 'By Invoice Number';

  @override
  String get invoiceMgmtFromInvoiceNumberLabel => 'From invoice #';

  @override
  String get invoiceMgmtToInvoiceNumberLabel => 'To invoice #';

  @override
  String get invoiceMgmtCheckCountLabel => 'Check count';

  @override
  String invoiceMgmtInvoicesExceedLimitMessage(int count, int limit) {
    return '$count invoices — exceeds limit of $limit';
  }

  @override
  String invoiceMgmtInvoicesMatchMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count invoices match',
      one: '1 invoice match',
    );
    return '$_temp0';
  }

  @override
  String invoiceMgmtMaxPdfsPerDownloadMessage(int limit) {
    return 'Max $limit PDFs per download. Narrow your filter.';
  }

  @override
  String get invoiceMgmtNoInvoicesForFilterMessage =>
      'No invoices found for the selected filter.';

  @override
  String invoiceMgmtFilterExceedsLimitMessage(int count, int limit) {
    return 'Filter returned $count invoices — max is $limit.';
  }

  @override
  String get invoiceMgmtFilterInvoicesTitle => 'Filter Invoices';

  @override
  String get invoiceMgmtHideFullyPaidLabel => 'Hide fully paid invoices';

  @override
  String get invoiceMgmtHideDeclinedLabel => 'Hide declined invoices';

  @override
  String get invoiceMgmtPaymentStatusLabel => 'Payment status';

  @override
  String get invoiceMgmtDueDateLabel => 'Due date';

  @override
  String get invoiceMgmtInvoiceDateRangeLabel => 'Invoice date range';

  @override
  String get invoiceMgmtInvoiceNumberRangeLabel => 'Invoice # range';

  @override
  String get invoiceMgmtFromHashLabel => 'From #';

  @override
  String get invoiceMgmtToHashLabel => 'To #';

  @override
  String get actionReset => 'Reset';

  @override
  String get actionApply => 'Apply';

  @override
  String get invoiceMgmtSortByTitle => 'Sort By';

  @override
  String get invoiceMgmtSearchHintMessage =>
      'Search by Invoice ID or Customer Name…';

  @override
  String get invoiceMgmtFilterLabel => 'Filter';

  @override
  String get invoiceMgmtSortLabel => 'Sort';

  @override
  String invoiceMgmtTotalPageStatusLabel(int total, int page, int totalPages) {
    return 'Total: $total   ·   Page $page/$totalPages';
  }

  @override
  String invoiceMgmtSelectedCountLabel(int count) {
    return '$count selected';
  }

  @override
  String get invoiceMgmtDeselectLabel => 'Deselect';

  @override
  String get invoiceMgmtSelectPageLabel => 'Select Page';

  @override
  String get invoiceMgmtMarkPaidLabel => 'Mark Paid';

  @override
  String get invoiceMgmtCsvLabel => 'CSV';

  @override
  String get invoiceMgmtPdfsLabel => 'PDFs';

  @override
  String get invoiceMgmtTrashLabel => 'Trash';

  @override
  String get actionApplyPayment => 'Apply Payment';

  @override
  String get invoiceMgmtMoreActionsTooltip => 'More actions';

  @override
  String get invoiceMgmtColSlNo => 'Sl No';

  @override
  String get invoiceMgmtColInvoiceCustomer => 'Invoice / Customer';

  @override
  String get invoiceMgmtColTitle => 'Title';

  @override
  String get invoiceMgmtColDate => 'Date';

  @override
  String get invoiceMgmtColItems => 'Items';

  @override
  String get invoiceMgmtColStatus => 'Status';

  @override
  String get invoiceMgmtColOutstanding => 'Outstanding';

  @override
  String get invoiceMgmtColActions => 'Actions';

  @override
  String get invoiceMgmtRowsPerPageLabel => 'Rows per page:';

  @override
  String get actionPrevious => 'Previous';

  @override
  String invoiceMgmtPageOfLabel(int page, int totalPages) {
    return 'Page $page of $totalPages';
  }

  @override
  String invoiceMgmtNoResultsForQueryMessage(String query) {
    return 'No results for \"$query\"';
  }

  @override
  String invoiceMgmtNoFilteredTypeFoundMessage(String type) {
    return 'No $type found';
  }

  @override
  String invoiceMgmtCreateFirstTypeMessage(String type) {
    return 'Create your first $type to see it here';
  }

  @override
  String get invoiceMgmtTryAdjustingFiltersMessage =>
      'Try adjusting your search or filters';

  @override
  String get invoiceMgmtDownloadByRangeTooltip =>
      'Download PDFs by date or invoice range';

  @override
  String get invoiceMgmtExportAllCsvTooltip => 'Export all to CSV';

  @override
  String get invoiceMgmtDownloadByRangeMenuLabel => 'Download PDFs by range';

  @override
  String invoiceMgmtManagementTitle(String type) {
    return '$type Management';
  }

  @override
  String invoiceMgmtNewDocumentButton(String type) {
    return 'New $type';
  }

  @override
  String get invoiceMgmtConvertToInvoiceAction => 'Convert to Invoice';

  @override
  String get invoiceMgmtConvertAgainTitle => 'Convert again?';

  @override
  String invoiceMgmtConvertAgainBody(String number) {
    return 'Quotation $number was already converted to an invoice. Create another invoice from it?';
  }

  @override
  String get invoiceMgmtMarkAsSent => 'Mark as sent';

  @override
  String get invoiceMgmtMarkAsAccepted => 'Mark as accepted';

  @override
  String get invoiceMgmtMarkAsDeclined => 'Mark as declined';

  @override
  String get quotationStatusDraft => 'Draft';

  @override
  String get quotationStatusSent => 'Sent';

  @override
  String get quotationStatusAccepted => 'Accepted';

  @override
  String get quotationStatusDeclined => 'Declined';

  @override
  String get quotationStatusConverted => 'Converted';

  @override
  String get invoiceMgmtDeclineInvoiceTitle => 'Cancel / void this sale?';

  @override
  String invoiceMgmtDeclineInvoiceBody(String number) {
    return '#$number will be marked as declined. It stays in the list but no longer counts in reports or balances. This can\'t be undone.';
  }

  @override
  String invoiceMgmtDeclineHasPaymentsMessage(String number) {
    return 'Invoice #$number has payments recorded. Delete them in Apply Payment before declining.';
  }

  @override
  String get invoiceMgmtDeclinedSuccessMessage =>
      'Sale cancelled (void), stock returned.';

  @override
  String get invoiceStatusDeclinedBadge => 'Declined';

  @override
  String get createInvoiceConvertTitle => 'Convert to Invoice';

  @override
  String createInvoiceConvertedSuccessMessage(String invoiceNumber) {
    return 'Converted to Invoice #$invoiceNumber';
  }

  @override
  String get createInvoiceTrashQuotationAction => 'Trash quote';

  @override
  String get createInvoiceQuotationTrashedMessage => 'Quotation moved to trash';

  @override
  String get invoiceMgmtOverdueBadge => 'Overdue';

  @override
  String get invoiceMgmtTodayBadge => 'Today';

  @override
  String get invoiceMgmtTrashIsEmptyLabel => 'Trash is empty';

  @override
  String get actionRestore => 'Restore';

  @override
  String get invoiceMgmtPermanentlyDeleteTitle => 'Permanently Delete';

  @override
  String invoiceMgmtPermanentlyDeleteBody(String number) {
    return 'Permanently delete Invoice #$number? This cannot be undone.';
  }

  @override
  String get invoiceMgmtInvoiceRestoredMessage => 'Invoice restored.';

  @override
  String get invoiceMgmtAnyDateLabel => 'Any';

  @override
  String get invoiceMgmtStatusAllLabel => 'All';

  @override
  String get invoiceMgmtDueAllLabel => 'All Dues';

  @override
  String get invoiceMgmtDueTodayLabel => 'Due Today';

  @override
  String get invoiceMgmtDueWeekLabel => 'Due This Week';

  @override
  String get invoiceMgmtDueMonthLabel => 'Due This Month';

  @override
  String get invoiceMgmtSortRecentlyAdded => 'Recently Added';

  @override
  String get invoiceMgmtSortOldestAdded => 'Oldest Added';

  @override
  String get invoiceMgmtSortDateNewest => 'Invoice Date (Newest First)';

  @override
  String get invoiceMgmtSortDateOldest => 'Invoice Date (Oldest First)';

  @override
  String get invoiceMgmtSortCustomerAZ => 'Customer Name (A–Z)';

  @override
  String get invoiceMgmtSortCustomerZA => 'Customer Name (Z–A)';

  @override
  String get invoiceMgmtMarkAsPaidTitle => 'Mark as Paid';

  @override
  String invoiceMgmtMarkAsPaidBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Mark $count invoices as fully paid?',
      one: 'Mark 1 invoice as fully paid?',
    );
    return '$_temp0';
  }

  @override
  String invoiceMgmtAlreadyPaidNoteMessage(int count) {
    return '\n($count already paid — will be skipped)';
  }

  @override
  String get invoiceMgmtAllAlreadyPaidMessage =>
      'All selected invoices are already fully paid.';

  @override
  String invoiceMgmtMarkedAsPaidMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count invoices marked as paid.',
      one: '1 invoice marked as paid.',
    );
    return '$_temp0';
  }

  @override
  String invoiceMgmtMarkAsPaidFailedMessage(String error) {
    return 'Failed to mark as paid: $error';
  }

  @override
  String get fieldNameLabel => 'Name';

  @override
  String get customerMgmtEditCustomerTitle => 'Edit Customer';

  @override
  String get customerMgmtViewCustomerTitle => 'View Customer';

  @override
  String fieldTaxVatNumberLabel(String taxWord) {
    return '$taxWord / VAT Number';
  }

  @override
  String get customerMgmtUpdatedMessage => 'Customer updated successfully!';

  @override
  String fieldRequiredMessage(String field) {
    return 'Please enter $field';
  }

  @override
  String get customerMgmtConfirmDeleteTitle => 'Confirm Delete';

  @override
  String customerMgmtDeleteConfirmBody(String name) {
    return 'Are you sure you want to delete \"$name\"?';
  }

  @override
  String get customerMgmtDeletedMessage => 'Customer deleted successfully!';

  @override
  String get customerMgmtSaveSampleCsvDialogTitle => 'Save Sample CSV';

  @override
  String get customerMgmtSampleSavedMessage => 'Sample CSV saved successfully!';

  @override
  String customerMgmtErrorSavingSampleMessage(String error) {
    return 'Error saving sample: $error';
  }

  @override
  String get customerMgmtImportCsvDialogTitle => 'Import Customers from CSV';

  @override
  String get customerMgmtCsvFormatInstructionMessage =>
      'Your CSV file must use the following column headers (exact spelling, any order):';

  @override
  String get customerMgmtCsvColColumnHeader => 'Column';

  @override
  String get customerMgmtCsvColRequiredHeader => 'Required';

  @override
  String get customerMgmtCsvColDescriptionHeader => 'Description';

  @override
  String get commonYesLabel => 'Yes';

  @override
  String get commonNoLabel => 'No';

  @override
  String get customerMgmtCsvDescName => 'Customer full name';

  @override
  String get customerMgmtCsvDescEmail => 'Email address';

  @override
  String get customerMgmtCsvDescPhone => 'Phone number';

  @override
  String get customerMgmtCsvDescAddress => 'Full address';

  @override
  String get customerMgmtCsvDescBusinessName => 'Company / business name';

  @override
  String get customerMgmtCsvDescTaxNumber => 'Tax / VAT / GSTIN number';

  @override
  String get customerMgmtCsvDescStateCode =>
      'GST state code, e.g. 33 or 33-Tamil Nadu (used when there is no GSTIN)';

  @override
  String customerMgmtCsvMaxRowsNote(int max) {
    return 'Maximum $max rows per import.';
  }

  @override
  String get customerMgmtCsvDuplicatesNote =>
      'Duplicates are detected by email or phone. You will be asked to overwrite or skip each one.';

  @override
  String get customerMgmtCsvMissingNameNote =>
      'Rows missing a name are skipped and reported at the end.';

  @override
  String get customerMgmtCsvEncodingNote =>
      'UTF-8 encoding recommended. Excel BOM is handled automatically.';

  @override
  String get customerMgmtDownloadSampleCsvButton => 'Download Sample CSV';

  @override
  String get customerMgmtChooseFileButton => 'Choose File';

  @override
  String get customerMgmtSelectCsvDialogTitle => 'Select Customer CSV';

  @override
  String get customerMgmtCsvEmptyMessage => 'CSV file is empty.';

  @override
  String get customerMgmtCsvMissingNameColumnMessage =>
      'CSV missing required column: \"name\"';

  @override
  String customerMgmtUnknownColumnMessage(String col, String expected) {
    return 'Unknown column \"$col\". Expected: $expected';
  }

  @override
  String customerMgmtCsvTooManyRowsMessage(int count, int max) {
    return 'CSV has $count rows. Maximum is $max. Please split the file.';
  }

  @override
  String get customerMgmtImportingTitle => 'Importing Customers';

  @override
  String customerMgmtValidatingRowsMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Checking for duplicates and validating $count rows...',
      one: 'Checking for duplicates and validating 1 row...',
    );
    return '$_temp0';
  }

  @override
  String customerMgmtRowMissingNameMessage(int n) {
    return 'Row $n: missing name — skipped';
  }

  @override
  String customerMgmtRowDuplicateInFileMessage(int n, int first) {
    return 'Row $n: same as row $first in this file — skipped';
  }

  @override
  String customerMgmtCsvReadErrorMessage(String error) {
    return 'Error reading CSV: $error';
  }

  @override
  String get customerMgmtImportPreviewTitle => 'Import Preview';

  @override
  String customerMgmtNewCountChip(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count new',
      one: '1 new',
    );
    return '$_temp0';
  }

  @override
  String customerMgmtDuplicatesCountChip(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count duplicates',
      one: '1 duplicate',
    );
    return '$_temp0';
  }

  @override
  String customerMgmtErrorsCountChip(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count errors',
      one: '1 error',
    );
    return '$_temp0';
  }

  @override
  String get customerMgmtDuplicatesMatchedLabel =>
      'Duplicates (matched by email or phone):';

  @override
  String get customerMgmtOverwriteAllButton => 'Overwrite All';

  @override
  String get customerMgmtSkipAllButton => 'Skip All';

  @override
  String get customerMgmtOverwriteLabel => 'Overwrite';

  @override
  String get customerMgmtSkippedRowsLabel => 'Skipped rows (errors):';

  @override
  String customerMgmtErrorBulletLabel(String error) {
    return '• $error';
  }

  @override
  String customerMgmtWillImportMessage(int total) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: 'Will import $total customers.',
      one: 'Will import 1 customer.',
    );
    return '$_temp0';
  }

  @override
  String customerMgmtImportCountButton(int total) {
    return 'Import $total';
  }

  @override
  String get customerMgmtDeleteAllTitle => 'Delete All Customers';

  @override
  String get customerMgmtNoCustomersToDeleteMessage =>
      'No customers to delete.';

  @override
  String customerMgmtDeleteAllBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'This will permanently delete all $count customers. Existing invoices are not affected. This cannot be undone.',
      one:
          'This will permanently delete all 1 customer. Existing invoices are not affected. This cannot be undone.',
    );
    return '$_temp0';
  }

  @override
  String get customerMgmtDeleteAllButton => 'Delete All';

  @override
  String get customerMgmtAllDeletedMessage => 'All customers deleted.';

  @override
  String customerMgmtDeleteAllErrorMessage(String error) {
    return 'Error deleting customers: $error';
  }

  @override
  String get customerMgmtSaveCsvDialogTitle => 'Save Customer CSV';

  @override
  String get customerMgmtCsvExportedMessage => 'CSV exported successfully!';

  @override
  String customerMgmtCsvExportErrorMessage(String error) {
    return 'Error exporting CSV: $error';
  }

  @override
  String get customerMgmtSavePdfDialogTitle => 'Save Customer PDF';

  @override
  String get customerMgmtPdfExportedMessage => 'PDF exported successfully!';

  @override
  String customerMgmtPdfExportErrorMessage(String error) {
    return 'Error exporting PDF: $error';
  }

  @override
  String get customerMgmtTotalCustomersLabel => 'Total Customers';

  @override
  String get customerMgmtAllCustomersSubtitle => 'All customers';

  @override
  String get customerMgmtBusinessesLabel => 'Businesses';

  @override
  String get customerMgmtRegisteredBusinessesSubtitle =>
      'Registered businesses';

  @override
  String get customerMgmtIndividualsLabel => 'Individuals';

  @override
  String get customerMgmtIndividualCustomersSubtitle => 'Individual customers';

  @override
  String customerMgmtTaxRegisteredLabel(String taxWord) {
    return '$taxWord Registered';
  }

  @override
  String customerMgmtWithTaxNumberSubtitle(String taxWord) {
    return 'With $taxWord number';
  }

  @override
  String customerMgmtWithoutTaxLabel(String taxWord) {
    return 'Without $taxWord';
  }

  @override
  String get customerMgmtTitle => 'Customer Management';

  @override
  String get customerMgmtSubtitle =>
      'Manage your customers and contact details';

  @override
  String get actionImport => 'Import';

  @override
  String get customerMgmtExportPdfMenuLabel => 'Export PDF';

  @override
  String get customerMgmtNewCustomerButton => 'New Customer';

  @override
  String get customerMgmtSortNameAZ => 'Name A-Z';

  @override
  String get customerMgmtSortNameZA => 'Name Z-A';

  @override
  String get customerMgmtSortIdOldest => 'ID (oldest first)';

  @override
  String get customerMgmtSortIdNewest => 'ID (newest first)';

  @override
  String get customerMgmtSortOutstandingHighLow => 'Outstanding (high-low)';

  @override
  String get customerMgmtSortOutstandingLowHigh => 'Outstanding (low-high)';

  @override
  String get customerMgmtWithOutstandingLabel => 'With Outstanding';

  @override
  String customerMgmtSearchHint(String taxWord) {
    return 'Search customers by name, business, phone, $taxWord, email…';
  }

  @override
  String customerMgmtAllTaxStatusesLabel(String taxWord) {
    return 'All $taxWord statuses';
  }

  @override
  String customerMgmtTaxRegisteredLowerLabel(String taxWord) {
    return '$taxWord registered';
  }

  @override
  String customerMgmtSortWithLabel(String label) {
    return 'Sort: $label';
  }

  @override
  String get customerMgmtColumnsLabel => 'Columns';

  @override
  String customerMgmtTaxVatNoColumnLabel(String taxWord) {
    return '$taxWord / VAT No';
  }

  @override
  String get customerMgmtHideStatCardsTooltip => 'Hide stat cards';

  @override
  String get customerMgmtShowStatCardsTooltip => 'Show stat cards';

  @override
  String customerMgmtTabChipLabel(String label, int count) {
    return '$label ($count)';
  }

  @override
  String get customerMgmtColSlNo => 'SL. NO.';

  @override
  String get customerMgmtColNameBusiness => 'NAME / BUSINESS';

  @override
  String get customerMgmtColPhone => 'PHONE';

  @override
  String get customerMgmtColEmail => 'EMAIL';

  @override
  String customerMgmtColTaxVatNo(String taxWord) {
    return '$taxWord / VAT NO';
  }

  @override
  String get customerMgmtColAddress => 'ADDRESS';

  @override
  String get customerMgmtColActions => 'ACTIONS';

  @override
  String get customerMgmtViewStatementTooltip => 'View Statement (in Reports)';

  @override
  String customerMgmtShowingRangeLabel(int from, int to, int total) {
    return 'Showing $from to $to of $total customers';
  }

  @override
  String get customerMgmtRowsPerPageLabel => 'Rows per page';

  @override
  String customerMgmtOfTotalPagesLabel(int totalPages) {
    return 'of $totalPages';
  }

  @override
  String get customerMgmtAddAnotherLabel => 'Add another after saving';

  @override
  String get customerMgmtSaveCustomerButton => 'Save Customer';

  @override
  String get customerMgmtAddFirstCustomerSubtitle =>
      'Add your first customer to get started';

  @override
  String get customerMgmtTryAdjustingSearchSubtitle =>
      'Try adjusting your search';

  @override
  String customerMgmtLoadErrorMessage(String error) {
    return 'Error loading customers: $error';
  }

  @override
  String get customerMgmtAddedMessage => 'Customer added successfully!';

  @override
  String customerMgmtSaveErrorMessage(String error) {
    return 'Error saving customer: $error';
  }

  @override
  String customerMgmtImportedMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Imported $count customers successfully!',
      one: 'Imported 1 customer successfully!',
    );
    return '$_temp0';
  }

  @override
  String customerMgmtImportErrorMessage(String error) {
    return 'Import error: $error';
  }

  @override
  String get taxWordGst => 'GST';

  @override
  String get taxWordTax => 'Tax';

  @override
  String get commonMoreLabel => 'More';

  @override
  String get productMgmtSellingAtLossTitle => 'Selling at a loss';

  @override
  String productMgmtSellingAtLossMessage(String purchase, String sale) {
    return 'Purchase price ($purchase) is higher than sale price ($sale). Save anyway?';
  }

  @override
  String get actionSaveAnyway => 'Save Anyway';

  @override
  String get productMgmtAdvancedInformationLabel => 'Advanced Information';

  @override
  String get productMgmtStorageLocationLabel => 'Storage Location';

  @override
  String get productMgmtContainerNumberLabel => 'Container Number';

  @override
  String get productMgmtBatchNumberLabel => 'Batch Number';

  @override
  String get productMgmtExpiryDateLabel => 'Expiry Date';

  @override
  String get productMgmtManufactureDateLabel => 'Manufacture Date';

  @override
  String get productMgmtManufactureNameLabel => 'Manufacturer Name';

  @override
  String get productMgmtSupplierNameLabel => 'Supplier Name';

  @override
  String get productMgmtSkuCodeLabel => 'SKU Code';

  @override
  String get productMgmtNotesLabel => 'Notes';

  @override
  String get productMgmtMrpLabel => 'MRP';

  @override
  String get fieldEnterValidPriceMessage => 'Enter valid price';

  @override
  String get fieldEnterValidStockMessage => 'Enter valid stock';

  @override
  String get fieldTaxRangeMessage => 'Tax must be between 0-100';

  @override
  String get productMgmtImportProductsCsvTitle => 'Import Products from CSV';

  @override
  String get productMgmtCsvDescName => 'Product name';

  @override
  String get productMgmtCsvDescPrice => 'Unit price (numeric)';

  @override
  String get productMgmtCsvDescHsnCode => 'HSN / SAC code';

  @override
  String get productMgmtCsvDescDescription => 'Short description';

  @override
  String get productMgmtCsvDescTaxRate => 'Tax % (0–100), default 0';

  @override
  String get productMgmtCsvDescStock => 'Stock quantity, default 0';

  @override
  String get productMgmtCsvDescType =>
      '\"product\" or \"service\", default product';

  @override
  String get productMgmtCsvDescDefaultDiscount =>
      'Flat discount amount (currency), default 0';

  @override
  String get productMgmtCsvDescPurchasePrice =>
      'Cost price (numeric), default 0';

  @override
  String get productMgmtCsvDescAliasName =>
      'Local-language display name for PDFs';

  @override
  String get productMgmtCsvDescUnit =>
      'Unit of measure (e.g. kg, bag, pcs), default pcs';

  @override
  String get productMgmtCsvDescUnlimitedStock =>
      '1/true for unlimited stock, default 0';

  @override
  String get productMgmtCsvDescPriceIncludesTax =>
      '1/true if price already includes tax, default 0';

  @override
  String get productMgmtCsvDescLowStockLimit =>
      'Low-stock threshold for this product, blank = default 10';

  @override
  String get productMgmtCsvDescUqc =>
      'GST unit code (UQC), e.g. PCS, KGS; NA for services';

  @override
  String get productMgmtCsvDescGstCategory =>
      '0% tax only: blank = nil-rated, exempt, or non_gst';

  @override
  String get productMgmtCsvDescStorageLocation => 'Warehouse/shelf location';

  @override
  String get productMgmtCsvDescContainerNumber => 'Container/box number';

  @override
  String get productMgmtCsvDescBatchNumber => 'Batch/lot number';

  @override
  String get productMgmtCsvDescExpiryDate => 'Expiry date';

  @override
  String get productMgmtCsvDescManufactureDate => 'Manufacture date';

  @override
  String get productMgmtCsvDescManufactureName => 'Manufacturer name';

  @override
  String get productMgmtCsvDescSupplierName => 'Supplier name';

  @override
  String get productMgmtCsvDescSkuCode => 'SKU code';

  @override
  String get productMgmtCsvDescNotes => 'Free-text notes';

  @override
  String get productMgmtCsvDescMrp =>
      'Maximum retail price (numeric), blank = none';

  @override
  String get productMgmtCsvDuplicateNote =>
      'Duplicates are detected by product name (case-insensitive). You will be asked to overwrite or skip each one.';

  @override
  String get productMgmtCsvMissingRequiredNote =>
      'Rows missing name or price are skipped and reported.';

  @override
  String get productMgmtSelectCsvDialogTitle => 'Select Product CSV';

  @override
  String get productMgmtCsvMissingPriceColumnMessage =>
      'CSV missing required column: \"price\"';

  @override
  String productMgmtRowInvalidPriceMessage(int n, String price) {
    return 'Row $n: invalid price \"$price\" — skipped';
  }

  @override
  String productMgmtRowValueTooLargeMessage(
      int n, String column, String value) {
    return 'Row $n: $column \"$value\" is too large (max 10 digits) — skipped';
  }

  @override
  String get productMgmtImportingTitle => 'Importing Products';

  @override
  String get productMgmtDuplicatesMatchedByNameLabel =>
      'Duplicates (matched by name):';

  @override
  String productMgmtWillImportMessage(int total) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: 'Will import $total products.',
      one: 'Will import 1 product.',
    );
    return '$_temp0';
  }

  @override
  String get productMgmtNoProductsToDeleteMessage => 'No products to delete.';

  @override
  String get productMgmtDeleteAllTitle => 'Delete All Products';

  @override
  String productMgmtDeleteAllBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'This will permanently delete all $count products. Existing invoices are not affected. This cannot be undone.',
      one:
          'This will permanently delete all 1 product. Existing invoices are not affected. This cannot be undone.',
    );
    return '$_temp0';
  }

  @override
  String get productMgmtAllDeletedMessage => 'All products deleted.';

  @override
  String productMgmtDeleteAllErrorMessage(String error) {
    return 'Error deleting products: $error';
  }

  @override
  String get productMgmtSaveProductsCsvDialogTitle => 'Save Products CSV';

  @override
  String get productMgmtExportToPdfTitle => 'Export to PDF';

  @override
  String productMgmtExportPdfChoiceMessage(int pageSize, int allCount) {
    return 'Export the current page ($pageSize products) or all $allCount products?';
  }

  @override
  String get productMgmtCurrentPageLabel => 'Current Page';

  @override
  String get productMgmtAllProductsLabel => 'All Products';

  @override
  String get productMgmtSaveProductsPdfDialogTitle => 'Save Products PDF';

  @override
  String get productMgmtTitle => 'Product Management';

  @override
  String get productMgmtSubtitle => 'Manage your products and services';

  @override
  String get productMgmtNewProductButton => 'New Product';

  @override
  String get productMgmtSearchHint =>
      'Search products by name, alias, HSN/SAC, SKU…';

  @override
  String get productMgmtFilterByStockStatusTooltip => 'Filter by stock status';

  @override
  String get productMgmtAllStockLevelsLabel => 'All stock levels';

  @override
  String get productMgmtLowStockLabel => 'Low stock';

  @override
  String get productMgmtLowStockTabLabel => 'Low Stock';

  @override
  String get productMgmtOutOfStockLabel => 'Out of stock';

  @override
  String get productMgmtOutOfStockTabLabel => 'Out of Stock';

  @override
  String get productMgmtExpiredLabel => 'Expired';

  @override
  String get productMgmtSortPriceLowHigh => 'Price Low-High';

  @override
  String get productMgmtSortPriceHighLow => 'Price High-Low';

  @override
  String get productMgmtSortStockLowHigh => 'Stock Low-High';

  @override
  String get productMgmtSortStockHighLow => 'Stock High-Low';

  @override
  String get productMgmtServicesTabLabel => 'Services';

  @override
  String get productMgmtColSlNo => 'SL. NO.';

  @override
  String get productMgmtColNameAlias => 'NAME / ALIAS';

  @override
  String get productMgmtColHsnSac => 'HSN / SAC';

  @override
  String get productMgmtColPrice => 'PRICE';

  @override
  String get productMgmtColPurchase => 'PURCHASE';

  @override
  String get productMgmtColStock => 'STOCK';

  @override
  String get productMgmtColTaxPercent => 'TAX %';

  @override
  String get productMgmtColExpiryDate => 'EXPIRY DATE';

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
    return 'Showing $from to $to of $total products';
  }

  @override
  String get productMgmtAddFirstProductSubtitle =>
      'Add your first product to get started';

  @override
  String get productMgmtColumnsBannerTitle => 'New: Customize product fields';

  @override
  String get productMgmtColumnsBannerSubtitle =>
      'Choose which fields show for a simpler catalog. Settings > Customize Product Details.';

  @override
  String get productMgmtConfigureAction => 'Configure';

  @override
  String get customerMgmtDetailsBannerTitle => 'New: Customize customer fields';

  @override
  String get customerMgmtDetailsBannerSubtitle =>
      'Add shipping address, date of birth, age, gender or your own fields. Settings > Customer Details.';

  @override
  String productMgmtAddNewItemTitle(String type) {
    return 'Add New $type';
  }

  @override
  String get productMgmtEnterProductDetailsSubtitle => 'Enter product details';

  @override
  String get productMgmtSaveProductButton => 'Save Product';

  @override
  String get productMgmtAliasNameLabel => 'Alias Name (for invoice PDF)';

  @override
  String get productMgmtAliasHelperText =>
      'Optional local-language display name used only on PDF invoices.';

  @override
  String get productMgmtDescriptionLabel => 'Description';

  @override
  String get productMgmtHsnSacLabel => 'HSN/SAC';

  @override
  String get productMgmtSalePriceLabel => 'Sale Price';

  @override
  String get productMgmtPurchasePriceLabel => 'Purchase Price';

  @override
  String get productMgmtDefaultDiscountLabel => 'Default Discount';

  @override
  String get productMgmtTaxPercentLabel => 'Tax (%)';

  @override
  String get productMgmtPerItemTaxModeOnlyLabel => 'Per-item tax mode only';

  @override
  String get productMgmtSectionGeneral => 'General';

  @override
  String get productMgmtSectionPricing => 'Pricing';

  @override
  String get productMgmtSectionInventory => 'Inventory';

  @override
  String get productMgmtUnlimitedStockLabel => 'Unlimited stock';

  @override
  String get productMgmtTrackInfiniteStockSubtitle =>
      'Track infinite stock for this product';

  @override
  String get productMgmtLowStockLimitLabel => 'Low-stock limit';

  @override
  String get productMgmtLowStockLimitHelper =>
      'Shown in Low Stock when stock is at or below this number (default 10).';

  @override
  String get productMgmtTipEnableCustomFieldsMessage =>
      'Tip: Enable custom fields from Columns to add more details.';

  @override
  String get productMgmtEditProductTitle => 'Edit Product';

  @override
  String get productMgmtViewProductTitle => 'View Product';

  @override
  String get productMgmtUpdateProductDetailsSubtitle =>
      'Update product details';

  @override
  String get productMgmtProductDetailsSubtitle => 'Product details';

  @override
  String get productMgmtUpdatedMessage =>
      'Product/Service updated successfully!';

  @override
  String get productMgmtDeleteProductButton => 'Delete Product';

  @override
  String get productMgmtSaveChangesButton => 'Save Changes';

  @override
  String get fieldUnitLabel => 'Unit';

  @override
  String get productMgmtAddedMessage => 'Product added successfully!';

  @override
  String productMgmtAddErrorMessage(String error) {
    return 'Error adding product: $error';
  }

  @override
  String productMgmtLoadErrorMessage(String error) {
    return 'Error loading products: $error';
  }

  @override
  String get productMgmtDeletedMessage => 'Product deleted successfully!';

  @override
  String productMgmtImportedMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Imported $count products successfully!',
      one: 'Imported 1 product successfully!',
    );
    return '$_temp0';
  }

  @override
  String get productMgmtTotalItemsSubtitle => 'Total items';

  @override
  String get productMgmtTangibleProductsSubtitle => 'Tangible products';

  @override
  String get productMgmtNonTangibleServicesSubtitle => 'Non-tangible services';

  @override
  String get productMgmtNeedAttentionSubtitle => 'Need attention';

  @override
  String get productMgmtProductNameLabel => 'Product Name';

  @override
  String get productMgmtPriceLabel => 'Price';

  @override
  String get actionClear => 'Clear';

  @override
  String get reportsAboutConversionRateTitle => 'About Conversion Rate';

  @override
  String reportsAgedReceivablesTitle(int count) {
    return 'Aged Receivables ($count)';
  }

  @override
  String get reportsAllCurrenciesLabel => 'All currencies';

  @override
  String get reportsArAgingSummaryTitle => 'A/R Aging Summary';

  @override
  String get reportsAvgInvoiceValueLabel => 'Avg Invoice Value';

  @override
  String get reportsBalanceColumnLabel => 'Balance';

  @override
  String get reportsBilledLabel => 'Billed';

  @override
  String get reportsBucket0to30Label => '0–30 days';

  @override
  String get reportsBucket31to60Label => '31–60 days';

  @override
  String get reportsBucket61to90Label => '61–90 days';

  @override
  String get reportsBucket90PlusLabel => '90+ days';

  @override
  String get reportsBucketLabel => 'Bucket';

  @override
  String get reportsClosingLabel => 'Closing';

  @override
  String get reportsCogsColumnLabel => 'COGS';

  @override
  String get reportsConversionRateExplanationBody =>
      'Conversion rate = Invoices created ÷ Quotations issued × 100.\nA rate above 100% means more invoices were raised than quotations in the selected period (common when invoices are created directly without a prior quotation).\n\nNote: this is a period-level ratio, not individual quote-to-invoice tracking.';

  @override
  String get reportsConversionRateLabel => 'Conversion Rate';

  @override
  String get reportsCreditColumnLabel => 'Credit';

  @override
  String get reportsCurrencySectionLabel => 'CURRENCY';

  @override
  String get reportsCurrentBucketLabel => 'Current';

  @override
  String reportsCurrentSelectedCurrencyLabel(String currency) {
    return 'Current selected currency ($currency)';
  }

  @override
  String get reportsCustomRangeLabel => 'Custom Range';

  @override
  String get reportsDailySalesProfitTitle => 'Daily Sales & Profit';

  @override
  String reportsDaysCountLabel(int d) {
    return '$d days';
  }

  @override
  String get reportsDaysOverdueLabel => 'Days Overdue';

  @override
  String get reportsDebitColumnLabel => 'Debit';

  @override
  String get reportsDiscountGivenColumnLabel => 'Discount Given';

  @override
  String get reportsExportCsvLabel => 'Export CSV';

  @override
  String reportsFilteredToDateLabel(String date) {
    return 'Filtered to $date';
  }

  @override
  String reportsInvoiceCountInPeriodLabel(int count, String scope) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString invoices in period · $scope',
      one: '1 invoice in period · $scope',
    );
    return '$_temp0';
  }

  @override
  String get reportsInvoiceIdLabel => 'Invoice Number';

  @override
  String get reportsInvoicedLabel => 'Invoiced';

  @override
  String get reportsInvoicesColumnLabel => 'Invoices';

  @override
  String get reportsInvoicesInPeriodLabel => 'Invoices in Period';

  @override
  String reportsLabelWithCountLabel(String label, int count) {
    return '$label ($count)';
  }

  @override
  String get reportsMarginColumnLabel => 'Margin';

  @override
  String get reportsMaxRangeOneYearMessage =>
      'Maximum range is 1 year. End date clamped.';

  @override
  String get reportsMaxRangeThirtyOneDaysMessage =>
      'Maximum range is 31 days. End date clamped.';

  @override
  String reportsMissingCostBannerMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count items sold in this period have no purchase price set — profit/margin is understated for those items until a purchase price is added to the product.',
      one:
          '1 item sold in this period has no purchase price set — profit/margin is understated for that item until a purchase price is added to the product.',
    );
    return '$_temp0';
  }

  @override
  String get reportsMonthYearLabel => 'Month & Year';

  @override
  String get reportsMonthlyRevenueTrendTitle => 'Monthly Revenue Trend';

  @override
  String get reportsMonthlyBreakdownTitle => 'Monthly Breakdown';

  @override
  String get reportsMonthColumnLabel => 'Month';

  @override
  String get reportsTotalRowLabel => 'Total';

  @override
  String get reportsNavDailyReportLabel => 'Daily Report';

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
  String get reportsNavInvoiceStatusLabel => 'Invoice Status';

  @override
  String get reportsNavReceivablesLabel => 'Receivables';

  @override
  String get reportsNavRevenueLabel => 'Revenue';

  @override
  String get reportsNavTaxLabel => 'Tax';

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
  String get reportsNoCustomerDataMessage => 'No customer data in this period';

  @override
  String get reportsNoCustomersMatchSearchMessage =>
      'No customers match this search';

  @override
  String get reportsNoCustomersWithInvoicesMessage =>
      'No customers with invoices';

  @override
  String get reportsNoDueDateLabel => 'No Due Date';

  @override
  String get reportsNoInvoiceDataMessage => 'No invoice data in this period';

  @override
  String get reportsNoInvoicesInPeriodMessage => 'No invoices in this period';

  @override
  String get reportsNoInvoicesMatchFilterMessage =>
      'No invoices match this filter';

  @override
  String get reportsNoOutstandingInvoicesMessage => 'No outstanding invoices';

  @override
  String get reportsNoProductDataMessage => 'No product data in this period';

  @override
  String get reportsNoSalesInPeriodMessage => 'No sales in this period';

  @override
  String get reportsNoStatementActivityMessage =>
      'No statement activity for this customer';

  @override
  String get reportsNoTaxableItemsMessage => 'No taxable items in this period';

  @override
  String get reportsNoTransactionsMessage => 'No transactions in this period';

  @override
  String get reportsOpeningLabel => 'Opening';

  @override
  String get reportsOverviewLabel => 'Overview';

  @override
  String get reportsPaymentStatusBreakdownTitle => 'Payment Status Breakdown';

  @override
  String get reportsPeriodSectionLabel => 'PERIOD';

  @override
  String get reportsPresetLast30DaysLabel => 'Last 30 days';

  @override
  String get reportsPresetLast3MonthsLabel => 'Last 3 months';

  @override
  String get reportsPresetLast6MonthsLabel => 'Last 6 months';

  @override
  String get reportsPresetLastFYLabel => 'Last FY';

  @override
  String get reportsPresetThisFYLabel => 'This FY';

  @override
  String get reportsPresetThisYearLabel => 'This year';

  @override
  String get reportsProductServiceColumnLabel => 'Product / Service';

  @override
  String get reportsProfitLabel => 'Profit';

  @override
  String get reportsQuotationsIssuedLabel => 'Quotations Issued';

  @override
  String get reportsRankByProfitLabel => 'Rank: Profit';

  @override
  String get reportsRankByRevenueLabel => 'Rank: Revenue';

  @override
  String get reportsReferenceColumnLabel => 'Document Number';

  @override
  String get reportsSalesColumnLabel => 'Sales';

  @override
  String get reportsSaveCsvReportTitle => 'Save CSV Report';

  @override
  String get reportsSavePdfReportTitle => 'Save PDF Report';

  @override
  String reportsSavedAtMessage(String path) {
    return 'Saved: $path';
  }

  @override
  String get reportsSelectCustomerTitle => 'Select customer';

  @override
  String get reportsSelectDailyRangeMaxDaysHelpText =>
      'Select date or date range (max 31 days)';

  @override
  String get reportsSelectDateRangeMaxYearHelpText =>
      'Select date range (max 1 year)';

  @override
  String get reportsShareLabel => 'Share';

  @override
  String reportsShowingInvoicesDatedLabel(String range) {
    return 'Showing invoices dated $range';
  }

  @override
  String reportsShowingRangeLabel(int start, int end, int total) {
    return '$start – $end of $total';
  }

  @override
  String get reportsSlColumnLabel => 'SL';

  @override
  String get reportsStatementsLabel => 'Statements';

  @override
  String get reportsTaxCollectedByRateTitle => 'Tax by Rate';

  @override
  String get reportsTaxCollectedLabel => 'Tax';

  @override
  String get reportsTaxableAmountLabel => 'Taxable Amount';

  @override
  String get reportsGrossAmountLabel => 'Gross';

  @override
  String get reportsTaxAccrualNote =>
      'Tax charged on invoices dated in this period — accrual basis, before payment.';

  @override
  String get reportsTaxRateBucketsLabel => 'Tax Rate Buckets';

  @override
  String get reportsTodayLabel => 'Today';

  @override
  String reportsTopCustomersByRevenueTitle(int count) {
    return 'Top $count Customers by Revenue';
  }

  @override
  String reportsTopProductsByMetricTitle(int count, String metric) {
    return 'Top $count Products / Services by $metric';
  }

  @override
  String get reportsTotalBilledLabel => 'Total Billed';

  @override
  String get reportsTotalCollectedLabel => 'Total Collected';

  @override
  String reportsTotalInvoicesCountLabel(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString total invoices',
      one: '1 total invoice',
    );
    return '$_temp0';
  }

  @override
  String get reportsTotalInvoicesLabel => 'Total Invoices';

  @override
  String get reportsRealizedProfitLabel => 'Realized Profit';

  @override
  String get reportsTotalProfitLabel => 'Total Profit';

  @override
  String get reportsTotalTaxCollectedLabel => 'Total Tax Charged';

  @override
  String get reportsTypeColumnLabel => 'Type';

  @override
  String get reportsUnitsSoldColumnLabel => 'Units Sold';

  @override
  String userMgmtLoadErrorMessage(String error) {
    return 'Error loading users: $error';
  }

  @override
  String get userMgmtAddedMessage => 'User added successfully';

  @override
  String get userMgmtUpdatedMessage => 'User updated successfully';

  @override
  String userMgmtSaveErrorMessage(String error) {
    return 'Error saving user: $error';
  }

  @override
  String get userMgmtChangePasswordTitle => 'Change Password';

  @override
  String userMgmtUserColonLabel(String username) {
    return 'User: $username';
  }

  @override
  String get userMgmtCurrentPasswordLabel => 'Current Password';

  @override
  String get userMgmtCurrentPasswordRequiredMessage =>
      'Current password is required';

  @override
  String get userMgmtNewPasswordLabel => 'New Password';

  @override
  String get userMgmtNewPasswordRequiredMessage => 'New password is required';

  @override
  String get userMgmtPasswordMinLengthMessage =>
      'Password must be at least 6 characters';

  @override
  String get userMgmtConfirmNewPasswordLabel => 'Confirm New Password';

  @override
  String get userMgmtConfirmPasswordRequiredMessage =>
      'Please confirm your password';

  @override
  String get userMgmtPasswordsDoNotMatchMessage => 'Passwords do not match';

  @override
  String get userMgmtPasswordChangedMessage => 'Password changed successfully';

  @override
  String get userMgmtCurrentPasswordIncorrectMessage =>
      'Current password is incorrect';

  @override
  String get userMgmtDeleteUserTitle => 'Delete User';

  @override
  String get userMgmtDeleteUserConfirmLabel =>
      'Are you sure you want to delete user:';

  @override
  String get userMgmtActionCannotBeUndoneMessage =>
      'This action cannot be undone.';

  @override
  String get userMgmtDeletedMessage => 'User deleted successfully';

  @override
  String get userMgmtCantDeleteOwnAccountMessage =>
      'You can\'t delete your own account';

  @override
  String get userMgmtCantDemoteLastAdminMessage =>
      'You can\'t change the role of the only admin';

  @override
  String get userMgmtCantChangeOwnRoleMessage =>
      'You can\'t change your own role';

  @override
  String get userMgmtUsernameTakenMessage => 'That username is already taken';

  @override
  String get userMgmtDeleteSelectedTitle => 'Delete selected users?';

  @override
  String userMgmtBulkDeleteBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'This will permanently delete $count users. This action cannot be undone.',
      one: 'This will permanently delete 1 user. This action cannot be undone.',
    );
    return '$_temp0';
  }

  @override
  String get userMgmtOwnAccountSkippedMessage =>
      'Your own account was in the selection but will be skipped.';

  @override
  String userMgmtBulkDeletedMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count users deleted',
      one: '1 user deleted',
    );
    return '$_temp0';
  }

  @override
  String userMgmtBulkDeleteErrorMessage(String error) {
    return 'Error deleting users: $error';
  }

  @override
  String get userMgmtTitle => 'User Management';

  @override
  String get userMgmtSubtitle =>
      'Manage application users and access permissions';

  @override
  String get userMgmtAddUserButton => 'Add User';

  @override
  String get userMgmtSearchHint => 'Search users by name or role…';

  @override
  String get userMgmtFilterByRoleTooltip => 'Filter by role';

  @override
  String get userMgmtAllRolesLabel => 'All roles';

  @override
  String get userMgmtAllLabel => 'All';

  @override
  String userMgmtRoleColonLabel(String role) {
    return 'Role: $role';
  }

  @override
  String get userMgmtColUser => 'USER';

  @override
  String get userMgmtColRole => 'ROLE';

  @override
  String get userMgmtYouBadgeLabel => 'You';

  @override
  String get userMgmtDeleteSelectedMenuLabel => 'Delete selected';

  @override
  String get userMgmtBulkActionsTooltip => 'Bulk actions';

  @override
  String get userMgmtBulkActionsLabel => 'Bulk Actions';

  @override
  String userMgmtShowingRangeLabel(int from, int to, int total) {
    return 'Showing $from to $to of $total users';
  }

  @override
  String get userMgmtNoUsersFoundMessage => 'No users found';

  @override
  String get userMgmtAddNewUserTitle => 'Add New User';

  @override
  String get userMgmtEditUserTitle => 'Edit User';

  @override
  String get userMgmtUsernameRequiredLabel => 'Username *';

  @override
  String get userMgmtEnterUsernameHint => 'Enter username';

  @override
  String get userMgmtUsernameRequiredMessage => 'Username is required';

  @override
  String get userMgmtUsernameMinLengthMessage =>
      'Username must be at least 3 characters';

  @override
  String get userMgmtPasswordRequiredLabel => 'Password *';

  @override
  String get userMgmtEnterPasswordHint => 'Enter password';

  @override
  String get userMgmtPasswordRequiredMessage => 'Password is required';

  @override
  String get userMgmtMinimum6CharsMessage => 'Minimum 6 characters';

  @override
  String get userMgmtRoleRequiredLabel => 'Role *';

  @override
  String get userMgmtRoleRequiredMessage => 'Role is required';

  @override
  String get userMgmtSaveUserButton => 'Save User';

  @override
  String get userMgmtThisIsYourAccountMessage => 'This is your account';

  @override
  String get invoiceSettingsAppBarTitle => 'Invoice Settings';

  @override
  String get invoiceSettingsSavedMessage =>
      'Invoice settings saved successfully!';

  @override
  String get invoiceSettingsSignatureTooLargeMessage =>
      'Signature image must be less than 2 MB.';

  @override
  String get invoiceSettingsWatermarkTooLargeMessage =>
      'Watermark image must be less than 2 MB.';

  @override
  String get invoiceSettingsSectionGeneral => 'General';

  @override
  String get invoiceSettingsSectionBranding => 'Branding';

  @override
  String get invoiceSettingsSectionTax => 'Tax & GST';

  @override
  String get invoiceSettingsSectionTitlesLayouts => 'Titles & Layouts';

  @override
  String get invoiceSettingsSectionItems => 'Invoice Items';

  @override
  String get invoiceSettingsSectionSuppliers => 'Suppliers';

  @override
  String get settingsEnablePurchaseBillsSuppliersLabel =>
      'Enable Purchase Bills & Suppliers';

  @override
  String get settingsEnablePurchaseBillsSuppliersSubtitle =>
      'Shows Purchase Bills and Suppliers in the dashboard menu';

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
  String get invoiceSettingsCustomerFieldsHeader => 'Customer Fields';

  @override
  String get invoiceSettingsCustomerFieldsHint =>
      'Extra details you can record on customers and invoices. Each one appears on the customer and invoice forms and prints on PDFs only when switched on.';

  @override
  String get invoiceSettingsShippingAddressLabel => 'Separate Shipping Address';

  @override
  String get invoiceSettingsShippingAddressSubtitle =>
      'Add a Ship To name, phone and address. When it\'s the same as billing, only one block prints';

  @override
  String get invoiceSettingsCustomerDobLabel => 'Date of Birth';

  @override
  String get invoiceSettingsCustomerDobSubtitle =>
      'Record the customer\'s date of birth. When set, age is calculated from it';

  @override
  String get invoiceSettingsCustomerAgeLabel => 'Age';

  @override
  String get invoiceSettingsCustomerAgeSubtitle =>
      'Record the customer\'s age. Used only when no date of birth is entered';

  @override
  String get invoiceSettingsCustomerGenderLabel => 'Gender';

  @override
  String get invoiceSettingsCustomerGenderSubtitle =>
      'Record the customer\'s gender (Male / Female / Other)';

  @override
  String get invoiceSettingsCustomerCustomFieldsLabel =>
      'Customer Custom Fields';

  @override
  String get invoiceSettingsCustomerCustomFieldsSubtitle =>
      'Define your own customer fields (e.g. Patient ID, Blood Group) and fill them in on each customer';

  @override
  String get invoiceSettingsCustomerCustomFieldHint => 'e.g. Patient ID';

  @override
  String get invoiceSettingsPrintOnPdfLabel => 'Print on PDF';

  @override
  String get invoiceSettingsPrintOnPdfSubtitle =>
      'Show this field on invoice PDFs and thermal receipts';

  @override
  String get customFieldPrintedOnPdfTooltip => 'Printed on PDF — click to hide';

  @override
  String get customFieldNotPrintedOnPdfTooltip =>
      'Not printed on PDF — click to print';

  @override
  String customFieldMaxReachedHint(int max) {
    return 'You can add up to $max fields.';
  }

  @override
  String get customerFieldDobLabel => 'Date of Birth';

  @override
  String get customerFieldClearDobTooltip => 'Clear date of birth';

  @override
  String get customerFieldAgeLabel => 'Age';

  @override
  String get customerFieldAgeFromDobHelper => 'Calculated from date of birth';

  @override
  String get customerFieldAgeInvalidMessage => 'Enter an age between 0 and 150';

  @override
  String get customerFieldGenderLabel => 'Gender';

  @override
  String get customerFieldGenderNotSpecified => 'Not specified';

  @override
  String get customerFieldGenderMale => 'Male';

  @override
  String get customerFieldGenderFemale => 'Female';

  @override
  String get customerFieldGenderOther => 'Other';

  @override
  String get customerFieldShippingSameAsBillingLabel =>
      'Shipping address same as billing';

  @override
  String get customerFieldShipToNotPrintedHint =>
      'Only the Bill To address prints on the PDF while this is ticked.';

  @override
  String get customerFieldShipToHeader => 'Ship To';

  @override
  String get createInvoiceCustomerDetailsDialogTitle => 'Customer Details';

  @override
  String get customerFieldPersonalDetailsHeader => 'Personal Details';

  @override
  String get customerFieldAdditionalDetailsHeader => 'Additional Details';

  @override
  String get customerFieldCopyFromBillingButton => 'Copy from billing';

  @override
  String get customerFieldRecipientNameLabel => 'Recipient Name';

  @override
  String get customerFieldRecipientPhoneLabel => 'Recipient Phone';

  @override
  String get customerFieldShippingAddressLabel => 'Shipping Address';

  @override
  String get customerFieldShippingAddressRequiredMessage =>
      'Enter a shipping address, or tick \"same as billing\"';

  @override
  String get customerMgmtCsvDescShippingName => 'Ship To recipient name';

  @override
  String get customerMgmtCsvDescShippingPhone => 'Ship To recipient phone';

  @override
  String get customerMgmtCsvDescShippingAddress =>
      'Ship To address. Empty = same as billing';

  @override
  String get customerMgmtCsvDescDob =>
      'Date of birth, yyyy-MM-dd (e.g. 1990-06-15)';

  @override
  String get customerMgmtCsvDescAge =>
      'Age in years (used only when dob is empty)';

  @override
  String get customerMgmtCsvDescGender => 'male, female or other';

  @override
  String get customerMgmtCsvDescCustomField =>
      'One column per customer custom field, header custom:<field label> (e.g. custom:Patient ID)';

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
  String get invoiceSettingsPrefixLabel => 'Invoice Prefix';

  @override
  String get invoiceSettingsStartingNumberHelper =>
      'First invoice will start from this number';

  @override
  String get invoiceSettingsStartingNumberLockedMessage =>
      'Invoice starting number cannot be changed while invoices exist. Please permanently delete all invoices/quotations (including trash) and try again.';

  @override
  String get invoiceSettingsQuantityColumnLabel => 'Quantity Column Label';

  @override
  String get invoiceSettingsAdditionalInfoLabel => 'Additional Information';

  @override
  String get invoiceSettingsThankYouNoteLabel => 'Thank You Note';

  @override
  String get invoiceSettingsHideInvoiceNumberLabel =>
      'Hide Document Number by Default';

  @override
  String get invoiceSettingsHideInvoiceNumberSubtitle =>
      'Enable \"Hide document number in PDF\" by default when creating new documents.';

  @override
  String get invoiceSettingsTaxRateHint => 'e.g. 18';

  @override
  String get invoiceSettingsTaxRateHelper => 'Applied to new invoices';

  @override
  String get invoiceSettingsTaxEnabledLabel => 'Tax Enabled by Default';

  @override
  String get invoiceSettingsTaxEnabledSubtitle =>
      'Enable the Tax toggle by default when creating new invoices.';

  @override
  String get invoiceSettingsTaxModeLabel => 'Default Tax Rate Mode';

  @override
  String get invoiceSettingsAppliesNewInvoicesOnly =>
      'Applies to new invoices only';

  @override
  String get invoiceSettingsTaxModeGlobal => 'Global';

  @override
  String get invoiceSettingsTaxModePerItem => 'Per Item';

  @override
  String get invoiceSettingsShowGstFieldsLabel => 'Enable GST';

  @override
  String get invoiceSettingsShowGstFieldsSubtitle =>
      'For GST-registered businesses in India: state, place of supply, reverse charge, CGST/SGST, GST unit and GST reports. Your tax ID and the HSN/SAC column have their own switches';

  @override
  String get invoiceSettingsShowCgstSgstLabel => 'Show CGST/SGST/IGST';

  @override
  String get invoiceSettingsShowCgstSgstSubtitle =>
      'Split tax into CGST + SGST, or IGST for interstate invoices (India only).';

  @override
  String get invoiceSettingsDefaultGstTitleLabel => 'Default GST Invoice Title';

  @override
  String get invoiceSettingsDefaultTaxTitleLabel => 'Default TAX Invoice Title';

  @override
  String get invoiceSettingsGstTitleHelperGst =>
      'Preselected on new invoices — e.g. \"Bill of Supply\" for GST Composition Scheme dealers';

  @override
  String get invoiceSettingsGstTitleHelperGeneric =>
      'Preselected on new invoices';

  @override
  String get quotationTitleEstimateLabel => 'Estimate';

  @override
  String get quotationTitleProformaLabel => 'Proforma Invoice';

  @override
  String get createInvoiceQuotationTitleLabel => 'Document title';

  @override
  String get invoiceSettingsDefaultQuotationTitleLabel =>
      'Default Quotation Title';

  @override
  String get invoiceSettingsQuotationTitleHelper =>
      'Preselected on new quotations';

  @override
  String get invoiceSettingsShowRoundOffLabel => 'Show Round Off';

  @override
  String get invoiceSettingsComputerGeneratedNoteLabel =>
      'Computer-generated line';

  @override
  String get invoiceSettingsComputerGeneratedNoteSubtitle =>
      'Print \"This is a computer-generated invoice.\" (with the document\'s title) at the end of every PDF and receipt, in all templates.';

  @override
  String get invoiceSettingsShowRoundOffSubtitle =>
      'Show a Round Off row + Net Amount (rounded to nearest) and amount in words on invoice PDFs.';

  @override
  String get invoiceSettingsShowAliasNameLabel => 'Show Alias Name in PDF';

  @override
  String get invoiceSettingsShowAliasNameSubtitle =>
      'Print a product\'s local-language alias (if set) instead of its actual name on PDFs';

  @override
  String get invoiceSettingsShowDescriptionLabel => 'Show Product Description';

  @override
  String get invoiceSettingsShowDescriptionSubtitle =>
      'Print each item\'s description as a row under it on A4 PDFs (not on thermal receipts)';

  @override
  String get invoiceSettingsDescriptionNewLineLabel =>
      'Description on a New Line';

  @override
  String get invoiceSettingsDescriptionNewLineSubtitle =>
      'Print the description as a full-width row below the item instead of a line under its name';

  @override
  String get invoiceSettingsAllowFractionalQtyLabel =>
      'Allow Fractional Quantities';

  @override
  String get invoiceSettingsAllowFractionalQtySubtitle =>
      'Enable decimal quantities (e.g. 1.5 hrs, 0.5 kg)';

  @override
  String get invoiceSettingsShowQuantityLabel => 'Show Quantity Field';

  @override
  String get invoiceSettingsShowQuantitySubtitle =>
      'Hide quantity for service-based billing; price column becomes \"Rate\"';

  @override
  String get invoiceSettingsShowDiscountLabel => 'Show Discount Column';

  @override
  String get invoiceSettingsShowDiscountSubtitle =>
      'Hide discount column for clients who don\'t use item-level discounts';

  @override
  String get invoiceSettingsShowTypeTagLabel => 'Show Product/Service Tag';

  @override
  String get invoiceSettingsShowTypeTagSubtitle =>
      'Show or hide the Product/Service label on each invoice item';

  @override
  String get invoiceSettingsAllowDuplicateItemsLabel =>
      'Allow Duplicate Invoice Items';

  @override
  String get invoiceSettingsAllowDuplicateItemsSubtitle =>
      'Allow adding the same product more than once to an invoice';

  @override
  String get invoiceSettingsShowPrevBalanceLabel => 'Show Previous Balance Due';

  @override
  String get invoiceSettingsShowPrevBalanceSubtitle =>
      'Show calculated prior outstanding balance on invoice PDFs';

  @override
  String get invoiceSettingsLogoPositionLabel => 'Company Logo Position';

  @override
  String get invoiceSettingsLogoSizeLabel => 'Company Logo Size';

  @override
  String get commonLeftLabel => 'Left';

  @override
  String get commonRightLabel => 'Right';

  @override
  String get invoiceSettingsSignatureImageLabel => 'Signature Image';

  @override
  String get invoiceSettingsSignatureImageSubtitle =>
      'Printed on invoices as Authorised Signature';

  @override
  String get invoiceSettingsImageFormatHint => 'PNG, JPG or JPEG — max 2 MB';

  @override
  String get invoiceSettingsChangeSignatureButton => 'Change Signature';

  @override
  String get invoiceSettingsUploadSignatureButton => 'Upload Signature';

  @override
  String get invoiceSettingsSignatureSizeLabel => 'Signature Size';

  @override
  String get invoiceSettingsSignaturePositionLabel => 'Signature Position';

  @override
  String get invoiceSettingsWatermarkImageLabel => 'Watermark Image';

  @override
  String get invoiceSettingsWatermarkImageSubtitle =>
      'Shown on invoice PDFs (not printed on thermal receipts)';

  @override
  String get invoiceSettingsChangeWatermarkButton => 'Change Watermark';

  @override
  String get invoiceSettingsUploadWatermarkButton => 'Upload Watermark';

  @override
  String get invoiceSettingsWatermarkPlacementLabel => 'Watermark placement';

  @override
  String get invoiceSettingsWatermarkPlacementItemsTable => 'Items table';

  @override
  String get invoiceSettingsWatermarkPlacementFullPage => 'Full page';

  @override
  String invoiceSettingsOpacityLabel(int value) {
    return 'Opacity: $value%';
  }

  @override
  String invoiceSettingsPercentValueLabel(int value) {
    return '$value%';
  }

  @override
  String get invoiceSettingsPromoTitle => 'Need more fields on your invoices?';

  @override
  String get invoiceSettingsPromoBody =>
      'Add PO number, project code, department, or any custom field.';

  @override
  String get invoiceSettingsPromoButton => 'See Options';

  @override
  String get pdfSettingsTitle => 'PDF Settings';

  @override
  String get pdfSettingsSubtitle =>
      'Customize invoice, quotation and receipt PDF templates';

  @override
  String get pdfSettingsResetToDefaultButton => 'Reset to Default';

  @override
  String get pdfSettingsSaveSettingsButton => 'Save Settings';

  @override
  String get pdfSettingsTemplatesLabel => 'Templates';

  @override
  String pdfSettingsNoTemplatesForPageSizeMessage(String pageSize) {
    return 'No templates for $pageSize';
  }

  @override
  String get pdfSettingsSavedSnackbar => 'PDF settings saved';

  @override
  String get commonActiveLabel => 'Active';

  @override
  String get commonUnavailableLabel => 'Unavailable';

  @override
  String get pdfSettingsDisplayOptionsLabel => 'Display Options';

  @override
  String get pdfSettingsShowTotalQtyRowLabel => 'Show total quantity row';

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
  String get pdfSettingsItemLayoutLabel => 'Item layout';

  @override
  String get pdfSettingsItemLayoutTableLabel => 'Table';

  @override
  String get pdfSettingsItemLayoutDetailedLabel => 'Detailed';

  @override
  String get pdfSettingsItemLayoutHelpText =>
      'Table: one line per item (Sl/Name/Qty/Rate/Total). Detailed: name on its own line, then Qty/Rate/Total below it.';

  @override
  String get pdfSettingsCompanyNameSizeLabel => 'Company name size';

  @override
  String get pdfSettingsFontSizeLabel => 'PDF text size';

  @override
  String get pdfMarginLabel => 'Page margins';

  @override
  String get pdfMarginTemplate => 'Template\'s own';

  @override
  String get pdfMarginNarrow => 'Narrow (5 mm)';

  @override
  String get pdfMarginNormal => 'Normal (8 mm)';

  @override
  String get pdfMarginWide => 'Wide (15 mm)';

  @override
  String get pdfLetterheadTopLabel => 'Letterhead space at top';

  @override
  String pdfLetterheadTopHelp(int max) {
    return 'Extra space on every page for pre-printed letterhead paper (0–$max mm). Not used for thermal receipts.';
  }

  @override
  String get pdfSettingsSectionSizesLabel => 'Section sizes';

  @override
  String get pdfSettingsDocTitleSizeLabel => 'Document title size';

  @override
  String get pdfSettingsTableHeaderSizeLabel => 'Table header size';

  @override
  String get pdfSettingsTableItemsSizeLabel => 'Table items size';

  @override
  String get pdfSettingsTotalsSizeLabel => 'Totals size';

  @override
  String get pdfFontSizeSameAsOverallLabel => 'Same as overall';

  @override
  String get pdfSettingsThemeColorLabel => 'Theme Color';

  @override
  String get pdfSettingsHexErrorText => 'Use #RRGGBB';

  @override
  String get pdfSettingsPickColorTooltip => 'Open color picker';

  @override
  String get pdfSettingsPickThemeColorDialogTitle => 'Pick theme color';

  @override
  String get pdfSettingsPreviewDisclaimer =>
      'Preview may slightly differ in the final PDF.';

  @override
  String get pdfSettingsCustomTemplatePromoTitle => 'Want a custom template?';

  @override
  String get pdfSettingsCustomTemplatePromoBody =>
      'Get a design that matches your brand — colors, fonts, and layout.';

  @override
  String get pdfSettingsCustomizationOptionsButton => 'Customization Options';

  @override
  String get pdfTemplateClassicName => 'Classic';

  @override
  String get pdfTemplateClassicDescription =>
      'Traditional layout with clean structure';

  @override
  String get pdfTemplateModernName => 'Modern';

  @override
  String get pdfTemplateModernDescription =>
      'Bold header with contemporary styling';

  @override
  String get pdfTemplateMinimalName => 'Minimal';

  @override
  String get pdfTemplateMinimalDescription => 'Simple and distraction-free';

  @override
  String get pdfTemplateExecutiveName => 'Executive';

  @override
  String get pdfTemplateExecutiveDescription =>
      'Premium business layout with structured billing blocks';

  @override
  String get pdfTemplateCompactName => 'Compact';

  @override
  String get pdfTemplateCompactDescription =>
      'Space-efficient receipt layout, ideal for A6 printing';

  @override
  String get pdfTemplateThermalName => 'Thermal';

  @override
  String get pdfTemplateThermalDescription =>
      'Narrow receipt layout for 80mm and 58mm thermal printers';

  @override
  String get pdfTemplateGridClassicName => 'Grid Classic';

  @override
  String get pdfTemplateGridClassicDescription =>
      'Old-style bordered tabular bill, for A4, A5 and A6';

  @override
  String get companyInfoAppBarTitle => 'Company Information';

  @override
  String get companyInfoUploadLogoLabel => 'Upload Logo';

  @override
  String get companyInfoClickToBrowseLabel => 'Click to browse';

  @override
  String get companyInfoRemoveLogoButton => 'Remove Logo';

  @override
  String get companyInfoShowOnPdfLabel => 'Show on PDF';

  @override
  String get companyInfoLogoRequirementsHint =>
      'Max 1080×1080 px · 2 MB\nPNG or JPG only';

  @override
  String get companyInfoLogoSectionLabel => 'COMPANY LOGO';

  @override
  String get companyInfoDetailsSectionLabel => 'COMPANY DETAILS';

  @override
  String get companyInfoBusinessTypeSectionLabel => 'BUSINESS TYPE';

  @override
  String get companyInfoPaymentSettingsSectionLabel => 'PAYMENT SETTINGS';

  @override
  String get companyInfoUpiAccountsSectionLabel => 'UPI ACCOUNTS';

  @override
  String get companyInfoBankAccountsSectionLabel => 'BANK ACCOUNTS';

  @override
  String get fieldGstinLabel => 'GSTIN';

  @override
  String get fieldTaxVatNoLabel => 'Tax/VAT No';

  @override
  String get fieldPanLabel => 'PAN';

  @override
  String get fieldTinLabel => 'TIN';

  @override
  String get fieldVatRegNoLabel => 'VAT Registration Number';

  @override
  String get companyInfoFssaiCodeLabel => 'FSSAI Code';

  @override
  String get companyInfoRegistrationsSectionLabel => 'Other registrations';

  @override
  String get companyInfoRegistrationsHint =>
      'Licence or registration numbers printed under the tax ID, e.g. CIN, Udyam No., Drug Licence No. Up to 4.';

  @override
  String get companyInfoRegistrationNumberLabel => 'Number';

  @override
  String get companyInfoAddRegistrationButton => 'Add registration';

  @override
  String get companyInfoPhoneHelperText =>
      'Multiple numbers: separate with comma';

  @override
  String get fieldWebsiteLabel => 'Website';

  @override
  String get companyInfoBusinessTypeTitle => 'Business Type';

  @override
  String get companyInfoBusinessTypeSubtitle =>
      'Controls item type options in the product list and invoices';

  @override
  String get labelBoth => 'Both';

  @override
  String get companyInfoSetAsDefaultTooltip => 'Set as Default';

  @override
  String get companyInfoUpiIdLabel => 'UPI ID';

  @override
  String get companyInfoAddUpiAccountButton => 'Add UPI Account';

  @override
  String get paymentQrSourceUpi => 'Generate from UPI ID';

  @override
  String get paymentQrSourceImage => 'Upload QR images';

  @override
  String get paymentQrSourceHelp =>
      'Use your own QR codes (PayPal, Wise, bank QR...) instead of a UPI QR. Pick one per invoice.';

  @override
  String get paymentQrSourceUpiHelp =>
      'Generates a UPI QR with the invoice amount filled in, from your UPI ID. Pick one per invoice.';

  @override
  String get companyInfoPaymentQrSectionLabel => 'PAYMENT QR IMAGES';

  @override
  String get companyInfoAddPaymentQrButton => 'Add QR Image';

  @override
  String get companyInfoPaymentQrLabelHint => 'e.g. Pay via PayPal';

  @override
  String get createInvoicePaymentQrLabel => 'Payment QR';

  @override
  String get paymentQrDefaultTitle => 'Scan to Pay';

  @override
  String get companyInfoShowQrToggleTitle => 'Show QR Code on Invoices';

  @override
  String get companyInfoShowQrToggleSubtitle =>
      'Adds a scannable payment QR code to generated PDFs';

  @override
  String get companyInfoShowBankDetailsToggleTitle =>
      'Show Bank Details on Invoices';

  @override
  String get companyInfoShowBankDetailsToggleSubtitle =>
      'Prints bank account details on generated PDFs';

  @override
  String get fieldBankNameLabel => 'Bank Name';

  @override
  String get fieldAccountNumberLabel => 'Account Number';

  @override
  String get fieldIfscCodeLabel => 'IFSC Code';

  @override
  String get fieldIbanLabel => 'IBAN';

  @override
  String get companyInfoAddBankAccountButton => 'Add Bank Account';

  @override
  String get companyInfoEditBankAccountTitle => 'Edit Bank Account';

  @override
  String get fieldBankAccountNameLabel => 'Account Name';

  @override
  String get tooltipShowOnInvoicePdf => 'Show on invoice PDF';

  @override
  String get companyInfoSavedSuccessMessage =>
      'Company info saved successfully';

  @override
  String get companyInfoImageTooLargeMessage =>
      'Image file must be less than 2 MB.';

  @override
  String get companyInfoInvalidImageMessage => 'Invalid image file.';

  @override
  String get companyInfoCmykImageMessage =>
      'This image uses CMYK colour, which is not supported. Please save it as PNG and upload again.';

  @override
  String get companyInfoImageDimensionsMessage =>
      'Image must be max 1080x1080 pixels.';

  @override
  String get companyInfoHintExampleBankName => 'e.g. HDFC Bank';

  @override
  String get companyInfoHintExampleAccountLabel => 'e.g. Main Account';

  @override
  String get actionConfirm => 'Confirm';

  @override
  String get actionShare => 'Share';

  @override
  String get appInfoTitle => 'Software Information';

  @override
  String get appInfoAppDetailsTitle => 'APP DETAILS';

  @override
  String get appInfoAppNameLabel => 'App Name';

  @override
  String get appInfoVersionLabel => 'Version';

  @override
  String get appInfoLicenseLabel => 'License';

  @override
  String get appInfoDeveloperTitle => 'DEVELOPER';

  @override
  String get appInfoDeveloperLabel => 'Developer';

  @override
  String get appInfoSupportEmailLabel => 'Support Email';

  @override
  String appInfoFooterCopyright(int year, String developer, String license) {
    return '© $year $developer  |  Released under the $license License';
  }

  @override
  String get appInfoCheckingLabel => 'Checking...';

  @override
  String get appInfoUpdateAvailableLabel => 'Update Available';

  @override
  String get appInfoUpToDateLabel => 'Up to date';

  @override
  String get appInfoCheckFailedLabel => 'Check failed';

  @override
  String get appInfoUpdatesTitle => 'UPDATES';

  @override
  String get appInfoCurrentVersionLabel => 'Current Version';

  @override
  String get appInfoLatestVersionLabel => 'Latest Version';

  @override
  String get appInfoCheckNowButton => 'Check Now';

  @override
  String get backupManagementTitle => 'Backup Management';

  @override
  String get backupCreateDbButton => 'Create DB Backup';

  @override
  String get backupExportJsonButton => 'Export JSON';

  @override
  String get backupImportButton => 'Import Backup';

  @override
  String get backupNoBackupsFoundMessage => 'No backups found';

  @override
  String backupSizeLabel(String size) {
    return 'Size: $size';
  }

  @override
  String backupCreatedLabel(String date) {
    return 'Created: $date';
  }

  @override
  String backupLoadErrorMessage(String error) {
    return 'Failed to load backups: $error';
  }

  @override
  String get backupCreatedSuccessMessage => 'Backup created successfully!';

  @override
  String backupCreateErrorMessage(String error) {
    return 'Failed to create backup: $error';
  }

  @override
  String get backupRestoreConfirmTitle => 'Restore Backup';

  @override
  String get backupRestoreConfirmBody =>
      'This will replace all current data with the backup. Are you sure?';

  @override
  String backupRestoreErrorMessage(String error) {
    return 'Failed to restore backup: $error';
  }

  @override
  String get backupDeleteConfirmTitle => 'Delete Backup';

  @override
  String get backupDeleteConfirmBody =>
      'Are you sure you want to delete this backup?';

  @override
  String get backupDeletedSuccessMessage => 'Backup deleted successfully!';

  @override
  String get backupDeleteFailedMessage => 'Failed to delete backup';

  @override
  String backupDeleteErrorMessage(String error) {
    return 'Failed to delete backup: $error';
  }

  @override
  String get backupSavedToDownloadsMessage =>
      'Backup saved to Downloads folder.';

  @override
  String backupDownloadErrorMessage(String error) {
    return 'Failed to download backup: $error';
  }

  @override
  String backupShareErrorMessage(String error) {
    return 'Failed to share backup: $error';
  }

  @override
  String backupImportErrorMessage(String error) {
    return 'Failed to import backup: $error';
  }

  @override
  String get backupRestoreSuccessTitle => 'Restore Successful';

  @override
  String get backupRestoreSuccessBody =>
      'The database has been restored successfully.\n\nThe app needs to restart to apply the changes. Please close and reopen the application.';

  @override
  String get backupCloseLaterButton => 'Close Later';

  @override
  String get backupCloseAppNowButton => 'Close App Now';

  @override
  String get commonSuccessTitle => 'Success';

  @override
  String get commonErrorTitle => 'Error';

  @override
  String get productColumnsScreenTitle => 'Customize Product Details';

  @override
  String get productColumnsSavedMessage => 'Product columns saved.';

  @override
  String get productColumnsIntroText =>
      'Choose which fields appear on the product add/edit forms, the product list, and invoice line items. Name and Price are always required.';

  @override
  String get productColumnsNameLabel => 'Name';

  @override
  String get productColumnsPriceLabel => 'Price';

  @override
  String get productColumnsAlwaysRequiredSubtitle => 'Always shown — required.';

  @override
  String get productColumnsStockLabel => 'Stock';

  @override
  String get productColumnsStockSubtitle =>
      'Turn off if you never track stock — products default to unlimited stock instead.';

  @override
  String get productColumnsProductFieldsSectionTitle => 'Product fields';

  @override
  String get productColumnsAliasNameLabel => 'Alias Name';

  @override
  String get productColumnsAliasNameSubtitle =>
      'Local-language display name for PDFs/printing.';

  @override
  String get productColumnsTaxRateLabel => 'Tax Rate';

  @override
  String get productColumnsTaxRateSubtitle => 'Per-product tax percentage.';

  @override
  String get productColumnsHsnSacLabel => 'HSN/SAC';

  @override
  String get productColumnsHsnSacSubtitle => 'HSN or SAC code field.';

  @override
  String get productColumnsDescriptionLabel => 'Description';

  @override
  String get productColumnsDescriptionSubtitle =>
      'Free-text product description.';

  @override
  String get productColumnsPurchasePriceLabel => 'Purchase Price';

  @override
  String get productColumnsPurchasePriceSubtitle =>
      'Cost price, for margin tracking.';

  @override
  String get productColumnsPurchasePriceAdminOnlyLabel =>
      'Purchase Price: Admins Only';

  @override
  String get productColumnsPurchasePriceAdminOnlySubtitle =>
      'Hide purchase price, profit and stock value from non-admin users.';

  @override
  String get productColumnsStockEditAdminOnlyLabel =>
      'Stock Editing: Admins Only';

  @override
  String get productColumnsStockEditAdminOnlySubtitle =>
      'Non-admin users can\'t set or change stock quantities, or import products from CSV.';

  @override
  String get productColumnsDefaultDiscountLabel => 'Default Discount';

  @override
  String get productColumnsDefaultDiscountSubtitle =>
      'Pre-filled discount when adding this product to an invoice.';

  @override
  String get productColumnsUnitLabel => 'Unit';

  @override
  String get productColumnsUnitSubtitle => 'Unit of measure (pcs, kg, hrs...).';

  @override
  String get productColumnsProductServiceTypeLabel => 'Product/Service Type';

  @override
  String get productColumnsProductServiceTypeSubtitle =>
      'Segmented Product vs Service selector.';

  @override
  String get productColumnsMetadataLabel => 'Product Metadata';

  @override
  String get productColumnsMetadataSubtitle =>
      'Storage location, container/batch number, expiry, manufacture date, manufacturer, supplier, SKU, notes.';

  @override
  String get productColumnsMetaStorageLocationLabel => 'Storage Location';

  @override
  String get productColumnsMetaContainerNumberLabel => 'Container Number';

  @override
  String get productColumnsMetaBatchNumberLabel => 'Batch Number';

  @override
  String get productColumnsMetaExpiryDateLabel => 'Expiry Date';

  @override
  String get productColumnsMetaManufactureDateLabel => 'Manufacture Date';

  @override
  String get productColumnsMetaManufactureNameLabel => 'Manufacturer Name';

  @override
  String get productColumnsMetaSupplierNameLabel => 'Supplier Name';

  @override
  String get productColumnsMetaSkuCodeLabel => 'SKU Code';

  @override
  String get productColumnsMetaNotesLabel => 'Notes';

  @override
  String get productColumnsMetaMrpLabel => 'MRP';

  @override
  String get productColumnsExtraCostLabel => 'Extra Cost';

  @override
  String get productColumnsExtraCostSubtitle =>
      'Optional flat extra charge on an invoice line item.';

  @override
  String get settingsOptionsComingSoonMessage => 'Options coming soon...';

  @override
  String get settingsNavCompanyInfoLabel => 'Company Info';

  @override
  String get settingsNavCompaniesLabel => 'Companies';

  @override
  String get settingsNavTeamLabel => 'Team';

  @override
  String get settingsNavBackupLabel => 'Backup';

  @override
  String get settingsNavUsersLabel => 'Users';

  @override
  String get settingsNavProductDetailsLabel => 'Product Details';

  @override
  String get settingsNavCustomerDetailsLabel => 'Customer Details';

  @override
  String get customerDetailsScreenTitle => 'Customize Customer Details';

  @override
  String get customerDetailsSavedMessage => 'Customer details saved.';

  @override
  String get settingsNavCustomizeLabel => 'Customize';

  @override
  String get settingsNavAccessibilityLabel => 'Accessibility';

  @override
  String get settingsNavSoftwareInfoLabel => 'Software Info';

  @override
  String get companyMgmtTitle => 'Manage Companies';

  @override
  String get companyMgmtActiveBadge => 'Active';

  @override
  String get companyMgmtSwitchButton => 'Switch';

  @override
  String get companyMgmtSwitchConfirmTitle => 'Switch Company?';

  @override
  String companyMgmtSwitchConfirmBody(String name) {
    return 'Invoiso will restart to switch to \"$name\".';
  }

  @override
  String get companyMgmtNewCompanyButton => '+ New Company';

  @override
  String get companyMgmtNewCompanyTitle => 'New Company';

  @override
  String get companyMgmtAdminAccountSectionLabel => 'Admin Account';

  @override
  String get companyMgmtCreateButton => 'Create';

  @override
  String get companyMgmtDeleteButton => 'Delete This Company';

  @override
  String companyMgmtDeleteConfirmTitle(String name) {
    return 'Delete \"$name\"?';
  }

  @override
  String get companyMgmtDeleteConfirmBody =>
      'This permanently deletes all of this company\'s data and cannot be undone. Type the company name to confirm.';

  @override
  String get companyMgmtRenameTooltip => 'Rename';

  @override
  String get companyMgmtRenameTitle => 'Rename Company';

  @override
  String get companyMgmtNameTakenMessage =>
      'A company with this name already exists';

  @override
  String companyMgmtSwitchErrorMessage(String error) {
    return 'Failed to switch company: $error';
  }

  @override
  String get companyMgmtSwitchRestartTitle => 'Company Switched';

  @override
  String get companyMgmtSwitchRestartBody =>
      'Invoiso needs to restart to finish switching companies. Please close and reopen the application.';

  @override
  String get companyMgmtCreateRestartTitle => 'Company Created';

  @override
  String get companyMgmtCreateRestartBody =>
      'Your new company is ready. Please close and reopen the application to continue.';

  @override
  String get companyMgmtDeletedMessage => 'Company deleted';

  @override
  String get companyMgmtDeleteRestartTitle => 'Company Deleted';

  @override
  String get companyMgmtDeleteRestartBody =>
      'The company was deleted and Invoiso switched to another one. Please close and reopen the application to continue.';

  @override
  String get companyMgmtOnlyCompanyTooltip =>
      'You need at least one other company before you can delete this one';

  @override
  String get companyMgmtHeading => 'Companies';

  @override
  String get companyMgmtSubtitle =>
      'Each company keeps its own invoices, customers, stock and settings separately.';

  @override
  String get companyMgmtPickTitle => 'Choose a company';

  @override
  String get companyMgmtPickSubtitle =>
      'Pick the company to sign in to. Each one has its own users and data.';

  @override
  String get companyMgmtSignedInTo => 'Signed in to';

  @override
  String get companyMgmtOtherCompanies => 'Other companies';

  @override
  String get companyMgmtAddAnother => 'Add another company';

  @override
  String companyMgmtCreatedOn(String date) {
    return 'Created $date';
  }

  @override
  String get companyMgmtSwitchSignsOutNote =>
      'Switching or creating a company signs you out and returns to the login screen.';

  @override
  String get companyMgmtSelected => 'Selected';

  @override
  String companyMgmtReadyToSignIn(String name) {
    return 'Ready to sign in to $name';
  }

  @override
  String get companyMgmtContinueToSignIn => 'Continue to sign in';

  @override
  String get companyMgmtRenameDeleteHint =>
      'Sign in as a company\'s admin to rename or delete it.';

  @override
  String get loginCompanyGearTooltip => 'Manage companies';

  @override
  String get loginCompanySelectorLabel => 'Company';

  @override
  String get customizationEyebrowLabel => 'CUSTOMIZATION';

  @override
  String get customizationHeadline => 'Tailored just for your business';

  @override
  String get customizationSubtitle =>
      'Pick what you need and send a request. We\'ll get back to you within 24 hours.';

  @override
  String get customizationRecommendedBadge => 'Recommended';

  @override
  String customizationDeliveryLabel(String delivery) {
    return 'Delivery: $delivery';
  }

  @override
  String get customizationRequestButton => 'Request';

  @override
  String get customizationFormOpenErrorMessage =>
      'Could not open the form. Please visit forms.gle/LyX6Z2kBNR2BpwVu7 in your browser.';

  @override
  String get customizationDisclaimerMessage =>
      'Prices are indicative. Final quote may vary based on complexity. Payment is collected after scope agreement.';

  @override
  String get customizationPdfTemplateTitle => 'Custom PDF Template';

  @override
  String get customizationPdfTemplateDescription =>
      'Get an invoice template designed to match your brand — your colors, fonts, logo placement, and layout.';

  @override
  String get customizationPdfTemplateDelivery => '2–5 days';

  @override
  String get customizationCustomFieldsTitle => 'Custom Fields';

  @override
  String get customizationCustomFieldsDescription =>
      'Need extra fields on your invoices? (PO number, project code, department, etc.) We\'ll add them for you.';

  @override
  String get customizationCustomFieldsDelivery => '1–3 days';

  @override
  String get customizationWhiteLabelTitle => 'White-label / Remove Branding';

  @override
  String get customizationWhiteLabelDescription =>
      'Remove all Invoiso branding from the app and PDF outputs, and replace it with your own company identity.';

  @override
  String get customizationWhiteLabelDelivery => '3–6 days';

  @override
  String get customizationIndustryBuildTitle => 'Industry-specific Build';

  @override
  String get customizationIndustryBuildDescription =>
      'Need a version tailored to your industry? (construction, consulting, retail, etc.) We\'ll customise the workflow to fit your needs.';

  @override
  String get customizationIndustryBuildDelivery => '5–10 days';

  @override
  String get accessibilityCreateInvoiceLayoutSectionTitle =>
      'New Create Invoice Page Layout';

  @override
  String get accessibilityClassicLayoutLabel => 'Classic layout';

  @override
  String get accessibilityNewLayoutLabel => 'New layout';

  @override
  String get accessibilityLayoutDescription =>
      'Choose which \"New Invoice\" screen design to use.';

  @override
  String get accessibilityShortcutsSubtitle =>
      'Speed up invoice creation without touching the mouse.';

  @override
  String paymentDialogInvoiceRefLabel(String number, String customer) {
    return '#$number — $customer';
  }

  @override
  String get paymentDialogInvoiceTotalLabel => 'Invoice Total';

  @override
  String get paymentDialogAmountPaidLabel => 'Amount Paid';

  @override
  String get paymentDialogHistoryTitle => 'Payment History';

  @override
  String get paymentDialogNoPaymentsMessage => 'No payments recorded yet';

  @override
  String get paymentDialogFullyPaidExclaimMessage => 'Invoice fully paid!';

  @override
  String get paymentDialogFullyPaidBannerLabel => 'Invoice fully paid';

  @override
  String paymentDialogRecordedMessage(String symbol, String amount) {
    return 'Payment recorded. Outstanding: $symbol $amount';
  }

  @override
  String paymentDialogRecordFailedMessage(String error) {
    return 'Failed to record payment: $error';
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
  String get paymentDialogDeleteTitle => 'Delete Payment';

  @override
  String paymentDialogDeleteConfirmBody(String receiptNumber) {
    return 'Delete receipt $receiptNumber?\n\nThis cannot be undone.';
  }

  @override
  String get paymentDialogNewPaymentTitle => 'New Payment';

  @override
  String paymentDialogAmountFieldLabel(String symbol) {
    return 'Amount ($symbol)';
  }

  @override
  String paymentDialogMaxHelperText(String symbol, String amount) {
    return 'Max: $symbol $amount';
  }

  @override
  String get paymentDialogInvalidAmountError => 'Enter a valid amount';

  @override
  String get paymentDialogExceedsOutstandingError =>
      'Exceeds outstanding balance';

  @override
  String get paymentDialogMethodFieldLabel => 'Payment Method';

  @override
  String get paymentDialogSelectMethodHint => 'Select method';

  @override
  String get paymentDialogTaxCoveredLabel => 'Tax Covered';

  @override
  String get paymentDialogAutoCalculatedHelper => 'Auto-calculated';

  @override
  String get paymentDialogNotesFieldLabel => 'Reference / Notes (optional)';

  @override
  String get paymentDialogNotesHint => 'e.g. cheque no., transaction ID...';

  @override
  String get paymentDialogReceiptColLabel => 'Receipt #';

  @override
  String get paymentDialogMethodColLabel => 'Method';

  @override
  String get paymentDialogDownloadReceiptTooltip => 'Download receipt';

  @override
  String get paymentDialogDeletePaymentTooltip => 'Delete payment';

  @override
  String get paymentMethodCash => 'Cash';

  @override
  String get paymentMethodBankTransfer => 'Bank Transfer';

  @override
  String get paymentMethodCheck => 'Check';

  @override
  String get paymentMethodOnline => 'Online';

  @override
  String get paymentMethodUpi => 'UPI';

  @override
  String get paymentMethodCard => 'Card';

  @override
  String get paymentMethodOther => 'Other';

  @override
  String get accessibilityOptionalFeaturesSectionTitle => 'Optional features';

  @override
  String get accessibilityCashExchangeLabel => 'Cash / UPI Exchange Service';

  @override
  String get accessibilityCashExchangeSubtitle =>
      'Adds a Cash Exchange Services menu after New Document to record UPI ↔ Cash exchanges, service fees and cash movements, with Cash and UPI/Bank balances.';

  @override
  String get accessibilityReportsAdminOnlyLabel => 'Reports: Admins Only';

  @override
  String get accessibilityReportsAdminOnlySubtitle =>
      'Hides the Reports menu from non-admin users.';

  @override
  String get accessibilityAttachmentsLabel => 'Invoice Attachments';

  @override
  String get accessibilityAttachmentsSubtitle =>
      'Shows the Attachments option in the invoice form and invoice list to add photos to invoices.';

  @override
  String get accessibilityPurchaseBillsAdminOnlyLabel =>
      'Purchase Bills & Suppliers: Admins Only';

  @override
  String get accessibilityPurchaseBillsAdminOnlySubtitle =>
      'Hides the Purchase Bills and Suppliers menus from non-admin users.';

  @override
  String get cashExchangeCashLabel => 'Cash';

  @override
  String get cashExchangeUpiBankLabel => 'UPI/Bank';

  @override
  String get cashExchangeTotalLabel => 'Total balance';

  @override
  String get cashExchangeIncomeTodayLabel => 'Service income (today)';

  @override
  String get cashExchangeIncomeMonthLabel => 'Service income (this month)';

  @override
  String get reportsServiceIncomeLabel => 'Service income';

  @override
  String get reportsTxnsLabel => 'Txns';

  @override
  String get reportsInvoiceProfitLabel => 'Invoice profit';

  @override
  String get reportsTransactionsLabel => 'Transactions';

  @override
  String get reportsCashExchangeTypeLabel => 'Cash exchange';

  @override
  String get reportsCountColumnLabel => 'Count';

  @override
  String get cashExchangeExpensesMonthLabel => 'Expenses (this month)';

  @override
  String get cashExchangeSetupTitle => 'Set opening balances';

  @override
  String get cashExchangeSetupMessage =>
      'Enter the cash and UPI/Bank money you have on this date. Invoice payments from this date on are added to the balances.';

  @override
  String get cashExchangeSetupAdminOnlyMessage =>
      'Ask an admin to set the opening balances.';

  @override
  String get cashExchangeUpiToCash => 'UPI → Cash';

  @override
  String get cashExchangeCashToUpi => 'Cash → UPI';

  @override
  String get cashExchangeExpense => 'Expense';

  @override
  String get cashExchangeWithdrawal => 'Withdrawal';

  @override
  String get cashExchangeBankDeposit => 'Bank deposit';

  @override
  String get cashExchangeOpeningBalance => 'Opening balance';

  @override
  String get cashExchangeAdjustment => 'Adjustment';

  @override
  String get cashExchangeInvoicePayment => 'Invoice payment';

  @override
  String get cashExchangeAmountLabel => 'Amount';

  @override
  String get cashExchangeFeeLabel => 'Service fee';

  @override
  String get cashExchangeFeePaidByLabel => 'Service fee paid by';

  @override
  String get cashExchangeFromAccountLabel => 'Paid from';

  @override
  String get cashExchangeCustomerNameLabel => 'Customer name (optional)';

  @override
  String get cashExchangeCustomerSearchHint =>
      'Search customers or type a new name';

  @override
  String get cashExchangeCustomerPhoneLabel => 'Phone (optional)';

  @override
  String get cashExchangeNotesLabel => 'Notes (optional)';

  @override
  String get cashExchangeDateTimeLabel => 'Date & time';

  @override
  String get cashExchangeDateLabel => 'Date';

  @override
  String get cashExchangeCashDeltaLabel => 'Cash change (+ / −)';

  @override
  String get cashExchangeUpiDeltaLabel => 'UPI/Bank change (+ / −)';

  @override
  String get cashExchangeDeleteTitle => 'Delete entry';

  @override
  String get cashExchangeDeleteMessage =>
      'Delete this entry? Balances will be recalculated.';

  @override
  String get cashExchangeEditTitle => 'Edit entry';

  @override
  String get cashExchangeEdited => 'Edited';

  @override
  String get cashExchangeHistoryTitle => 'Change history';

  @override
  String get cashExchangeHistoryCurrent => 'Current';

  @override
  String cashExchangeHistoryEdited(String user, String date) {
    return 'Edited by $user · $date';
  }

  @override
  String cashExchangeHistoryDeleted(String user, String date) {
    return 'Deleted by $user · $date';
  }

  @override
  String get cashExchangeChangeLog => 'Change log';

  @override
  String get cashExchangeDeleted => 'Deleted';

  @override
  String get cashExchangeNoChanges => 'No changes recorded.';

  @override
  String get cashExchangeChangeFailed =>
      'This entry can no longer be changed. It may have been deleted, or the 24-hour edit window has passed.';

  @override
  String get cashExchangeEmpty => 'No entries for this period.';

  @override
  String get cashExchangePeriodToday => 'Today';

  @override
  String get cashExchangePeriodMonth => 'This month';

  @override
  String get cashExchangePeriodAll => 'All time';

  @override
  String get cashExchangePeriodCustom => 'Custom date';

  @override
  String get cashExchangeShowingLabel => 'Showing';

  @override
  String get cashExchangeChangeDates => 'Change dates';

  @override
  String get cashExchangeClosingBalance => 'Closing balance';

  @override
  String get cashExchangeShowBalances => 'Show balances';

  @override
  String get cashExchangeHideBalances => 'Hide balances';

  @override
  String get cashExchangeAllTypes => 'All types';

  @override
  String cashExchangeSummaryUpiToCash(
      String amount, String fee, String method) {
    return 'Customer sends $amount by UPI/Bank • You give $amount cash • Fee $fee by $method';
  }

  @override
  String cashExchangeSummaryCashToUpi(
      String amount, String fee, String method) {
    return 'Customer gives $amount cash • You send $amount by UPI/Bank • Fee $fee by $method';
  }

  @override
  String cashExchangeLowBalanceWarning(String balance, String account) {
    return 'Only $balance available in $account.';
  }

  @override
  String get customerInfoButtonTooltip => 'View contact details';

  @override
  String get customerInfoButtonNoContactMessage =>
      'No contact details available.';

  @override
  String get updateDialogTitle => 'Update Available';

  @override
  String get updateDialogBodyMessage =>
      'A new version of invoiso is available. Visit the download page to get the latest release.';

  @override
  String get pageSizeA4Label => 'Standard A4';

  @override
  String get pageSizeA5Label => 'Standard A5';

  @override
  String get pageSizeA6Label => 'Standard A6';

  @override
  String get pageSizeThermal80Label => 'Thermal Paper 80mm';

  @override
  String get pageSizeThermal58Label => 'Thermal Paper 58mm';

  @override
  String get dateFormatDdmmyyyyLabel => 'DD/MM/YYYY  (e.g. 15/04/2026)';

  @override
  String get dateFormatMmddyyyyLabel => 'MM/DD/YYYY  (e.g. 04/15/2026)';

  @override
  String get dateFormatDdMmmyyyyLabel => 'DD MMM YYYY  (e.g. 15 Apr 2026)';

  @override
  String get dateFormatYyyymmddLabel => 'YYYY-MM-DD  (e.g. 2026-04-15)';

  @override
  String get sizeXSmallLabel => 'X-Small';

  @override
  String get sizeSmallLabel => 'Small';

  @override
  String get sizeMediumLabel => 'Medium';

  @override
  String get sizeLargeLabel => 'Large';

  @override
  String get sizeXLargeLabel => 'Extra Large';

  @override
  String get shortcutNewInvoiceDescription =>
      'New Document (from Dashboard) / Reset form (in Create Invoice)';

  @override
  String get shortcutSaveInvoiceDescription => 'Save / create the invoice';

  @override
  String get shortcutAddProductDescription => 'Add product to invoice';

  @override
  String get shortcutAddCustomItemDescription => 'Add custom (ad-hoc) item';

  @override
  String get shortcutPreviewPdfDescription => 'Preview invoice PDF';

  @override
  String get shortcutPrintPdfDescription => 'Generate / print invoice PDF';

  @override
  String supplierMgmtLoadErrorMessage(String error) {
    return 'Failed to load suppliers: $error';
  }

  @override
  String get supplierMgmtAddedMessage => 'Supplier added successfully!';

  @override
  String get supplierMgmtUpdatedMessage => 'Supplier updated successfully!';

  @override
  String supplierMgmtSaveErrorMessage(String error) {
    return 'Error saving supplier: $error';
  }

  @override
  String supplierMgmtOutstandingLabel(String amount) {
    return 'Outstanding: $amount';
  }

  @override
  String supplierMgmtMoveToTrashBody(String name) {
    return 'Move \"$name\" to trash? Existing purchase bills keep showing their snapshotted supplier name.';
  }

  @override
  String get supplierMgmtMovedToTrashMessage => 'Supplier moved to trash.';

  @override
  String get supplierMgmtRestoredMessage => 'Supplier restored.';

  @override
  String get supplierMgmtAddSupplierButton => 'Add Supplier';

  @override
  String get supplierMgmtTitle => 'Suppliers';

  @override
  String get supplierMgmtSubtitle =>
      'Manage the suppliers you purchase stock from';

  @override
  String get supplierMgmtSearchHint =>
      'Search suppliers by name, phone, or GSTIN...';

  @override
  String get supplierMgmtColSupplier => 'Supplier';

  @override
  String get supplierMgmtColGstin => 'GSTIN';

  @override
  String supplierMgmtTotalCountLabel(int count) {
    return 'Total: $count';
  }

  @override
  String get supplierMgmtNoSuppliersYetMessage => 'No suppliers yet';

  @override
  String get supplierMgmtNoSuppliersMatchMessage =>
      'No suppliers match your search';

  @override
  String get supplierMgmtAddNewTitle => 'Add New Supplier';

  @override
  String get supplierMgmtEditTitle => 'Edit Supplier';

  @override
  String get supplierMgmtSaveChangesButton => 'Save Changes';

  @override
  String get supplierMgmtTaxVatNumberLabel => 'Tax/VAT Number (GSTIN)';

  @override
  String purchaseBillMgmtLoadErrorMessage(String error) {
    return 'Failed to load purchase bills: $error';
  }

  @override
  String get purchaseBillMgmtAlreadyFullyPaidMessage =>
      'This bill is already fully paid.';

  @override
  String purchaseBillMgmtMoveToTrashBody(String billNumber) {
    return 'Move bill \"$billNumber\" to trash? Stock will be reversed.';
  }

  @override
  String get purchaseBillMgmtMovedToTrashMessage =>
      'Purchase bill moved to trash.';

  @override
  String get purchaseBillMgmtRestoredMessage => 'Purchase bill restored.';

  @override
  String get purchaseBillMgmtSortByTitle => 'Sort By';

  @override
  String get purchaseBillMgmtSortDateNewest => 'Date (Newest First)';

  @override
  String get purchaseBillMgmtSortDateOldest => 'Date (Oldest First)';

  @override
  String get purchaseBillMgmtSortSupplierAZ => 'Supplier (A-Z)';

  @override
  String get purchaseBillMgmtSortSupplierZA => 'Supplier (Z-A)';

  @override
  String get purchaseBillMgmtSortAmountHighest => 'Amount (Highest First)';

  @override
  String get purchaseBillMgmtSortAmountLowest => 'Amount (Lowest First)';

  @override
  String get purchaseBillMgmtFilterTitle => 'Filter Purchase Bills';

  @override
  String get purchaseBillMgmtPaymentStatusLabel => 'Payment Status';

  @override
  String get purchaseBillMgmtSearchHint =>
      'Search by bill number or supplier...';

  @override
  String get purchaseBillMgmtNewBillButton => 'New Purchase Bill';

  @override
  String get purchaseBillMgmtColBill => 'Bill';

  @override
  String get purchaseBillMgmtColBalance => 'Balance';

  @override
  String purchaseBillMgmtTotalCountLabel(int count) {
    return 'Total: $count';
  }

  @override
  String get purchaseBillMgmtNoBillsFoundTitle => 'No purchase bills found';

  @override
  String get purchaseBillMgmtCreateFirstMessage =>
      'Create your first purchase bill to get started';

  @override
  String get purchaseBillMgmtTryAdjustingMessage =>
      'Try adjusting your search or filters';

  @override
  String get purchaseBillMgmtTitle => 'Purchase Bills';

  @override
  String get purchaseBillMgmtUnknownSupplierLabel => 'Unknown supplier';

  @override
  String get purchaseBillMgmtNotesSectionLabel => 'Notes';

  @override
  String get purchaseBillMgmtItemsSectionLabel => 'Items';

  @override
  String get purchaseBillMgmtGrandTotalLabel => 'Grand Total';

  @override
  String get purchaseBillMgmtBillDetailsTitle => 'Bill Details';

  @override
  String get purchaseBillMgmtExistingSupplierLabel => 'Existing Supplier';

  @override
  String get purchaseBillMgmtWalkInSupplierLabel => 'Walk-in Supplier';

  @override
  String get purchaseBillMgmtSupplierRequiredLabel => 'Supplier *';

  @override
  String get purchaseBillMgmtBillNumberOptionalLabel =>
      'Bill Number (optional)';

  @override
  String get purchaseBillMgmtAutoGenerateHint => 'Auto generate';

  @override
  String get purchaseBillMgmtBillDateRequiredLabel => 'Bill Date *';

  @override
  String get purchaseBillMgmtPickDateTooltip => 'Pick date';

  @override
  String get purchaseBillMgmtAddAnyNotesHint => 'Add any notes';

  @override
  String get purchaseBillMgmtAttachmentOptionalLabel => 'Attachment (optional)';

  @override
  String get purchaseBillMgmtAttachFileHint => 'Attach file';

  @override
  String get purchaseBillMgmtBrowseTooltip => 'Browse';

  @override
  String get purchaseBillMgmtSelectSupplierMessage =>
      'Please select a supplier or switch to walk-in.';

  @override
  String get purchaseBillMgmtEnterSupplierNameMessage =>
      'Please enter a supplier name.';

  @override
  String get purchaseBillMgmtAddAtLeastOneItemMessage =>
      'Add at least one item.';

  @override
  String get purchaseBillMgmtUpdatedMessage => 'Purchase bill updated!';

  @override
  String get purchaseBillMgmtCreatedMessage => 'Purchase bill created!';

  @override
  String get purchaseBillMgmtDraftSavedMessage =>
      'Draft saved — stock not updated';

  @override
  String purchaseBillMgmtSaveErrorMessage(String error) {
    return 'Error saving purchase bill: $error';
  }

  @override
  String get purchaseBillMgmtEnterNameMessage => 'Enter a name';

  @override
  String get purchaseBillMgmtAddCustomItemTitle => 'Add Custom Item';

  @override
  String get purchaseBillMgmtDescriptionOptionalLabel =>
      'Description (optional)';

  @override
  String get purchaseBillMgmtQuantityLabel => 'Quantity';

  @override
  String get purchaseBillMgmtCostPerUnitLabel => 'Cost/unit';

  @override
  String get purchaseBillMgmtCostIncludesTaxLabel => 'Cost/unit includes tax';

  @override
  String get purchaseBillMgmtDiscountPercentLabel => 'Discount %';

  @override
  String get purchaseBillMgmtSaleRateLabel => 'Sale rate (PTR)';

  @override
  String get purchaseBillMgmtBatchAutoTooltip => 'Generate a batch number';

  @override
  String get purchaseBillMgmtBatchRequiredMessage => 'Enter a batch number';

  @override
  String get invoiceBatchPickerTitle => 'Select batch';

  @override
  String invoiceBatchExpiredConfirm(String batch, String expiry) {
    return 'Batch $batch expired ($expiry). Sell from it anyway?';
  }

  @override
  String invoiceBatchShortMessage(String batch, num stock, num qty) {
    return 'Batch $batch has only $stock left for $qty. Split the rest across the next batches (earliest expiry first), or add anyway?';
  }

  @override
  String get invoiceBatchSplitButton => 'Split across batches';

  @override
  String get invoiceBatchChangeButton => 'Change batch';

  @override
  String get productBatchesTitle => 'Batches';

  @override
  String get productBatchesAddButton => 'Add batch';

  @override
  String get productBatchesEditTitle => 'Edit batch';

  @override
  String get productBatchesAdjustTitle => 'Adjust stock';

  @override
  String get productBatchesNewStockLabel => 'New stock';

  @override
  String get productBatchesReasonLabel => 'Reason (optional)';

  @override
  String get productBatchesOpeningStockLabel => 'Opening stock';

  @override
  String get productBatchesNumberTakenMessage =>
      'This product already has a batch with this number';

  @override
  String get productBatchesTrackLabel => 'Keep batches for this product';

  @override
  String get productBatchesEmptyMessage => 'No batches yet';

  @override
  String get productBatchesNegativeTooltip =>
      'Below zero: more went out than this batch received — check it or adjust its stock';

  @override
  String get productBatchesManagedHelper =>
      'Total of the batches — change it in Batches';

  @override
  String get productBatchesMrpHelper =>
      'From the first-expiring batch with stock — can\'t be edited here. Shows 0 or blank? Set the MRP on that batch in Batches.';

  @override
  String productBatchesFilterWithStock(int count) {
    return 'With stock ($count)';
  }

  @override
  String productBatchesFilterExpired(int count) {
    return 'Expired ($count)';
  }

  @override
  String productBatchesFilterAll(int count) {
    return 'All ($count)';
  }

  @override
  String get productBatchesSearchHint => 'Search batch number';

  @override
  String get productBatchesNoMatchMessage => 'No batch matches.';

  @override
  String get productBatchesTrackOffTitle =>
      'Stop keeping batches for this product?';

  @override
  String get productBatchesTrackOffBody =>
      'Its stock becomes one number you can edit on the product. The batches are kept; turning this back on puts any difference into OPENING.';

  @override
  String get productBatchesTrackOffButton => 'Stop keeping batches';

  @override
  String get productBatchesNotTrackedMessage =>
      'Batches aren\'t kept for this product — its stock is one number.';

  @override
  String get productBatchesTrackOnButton => 'Keep batches';

  @override
  String get invoiceBatchNewButton => 'New batch';

  @override
  String get productMgmtExportBatchesButton => 'Export batches';

  @override
  String get productMgmtCsvBatchStockNote =>
      'Stock is ignored for existing batch-tracked products (it is kept per batch); a new product\'s stock becomes its first batch.';

  @override
  String get reportsInventoryValuationTab => 'Valuation';

  @override
  String get reportsNearExpiryTab => 'Near expiry';

  @override
  String get reportsBatchStockTab => 'Batch stock';

  @override
  String reportsExpiringWithinDaysLabel(int days) {
    return 'Expiring in $days days';
  }

  @override
  String get reportsExpiredBatchesLabel => 'Expired';

  @override
  String reportsNearExpiryTitle(int days) {
    return 'Batches expired or expiring within $days days';
  }

  @override
  String reportsDaysOption(int days) {
    return '$days days';
  }

  @override
  String get reportsNoNearExpiryMessage =>
      'No batch is expired or expiring in this period.';

  @override
  String get reportsBatchStockTitle => 'Stock by batch';

  @override
  String get reportsNoBatchStockMessage => 'No batch holds stock.';

  @override
  String get dashboardBatchExpiryTitle => 'Batch expiry';

  @override
  String dashboardBatchesExpiringLabel(int count) {
    return '$count expiring in 30 days';
  }

  @override
  String dashboardBatchesExpiredLabel(int count) {
    return '$count expired';
  }

  @override
  String get purchaseBillMgmtEnterItemNameMessage => 'Enter an item name';

  @override
  String get purchaseBillMgmtInvalidValueMessage => 'Invalid';

  @override
  String get purchaseBillMgmtEditItemTitle => 'Edit Item';

  @override
  String get purchaseBillMgmtEditItemTooltip => 'Edit item';

  @override
  String get purchaseBillMgmtRemoveItemTooltip => 'Remove item';

  @override
  String get purchaseBillMgmtNoItemsAddedMessage => 'No items added yet';

  @override
  String purchaseBillMgmtLastCostLabel(String amount) {
    return 'Last cost: $amount';
  }

  @override
  String get purchaseBillMgmtSearchProductsHint => 'Search products to add...';

  @override
  String get purchaseBillMgmtCustomBadgeLabel => 'Custom';

  @override
  String get purchaseBillMgmtQtyDetailLabel => 'Qty';

  @override
  String get purchaseBillMgmtUnitCostDetailLabel => 'Unit Cost';

  @override
  String purchaseBillMgmtTaxInclusiveLabel(String rate) {
    return '$rate% Inclusive';
  }

  @override
  String get purchaseBillMgmtNetCostDetailLabel => 'Net Cost';

  @override
  String get purchaseBillMgmtEditPurchaseBillTitle => 'Edit Purchase Bill';

  @override
  String get purchaseBillMgmtUpdateSubtitle => 'Update this purchase bill';

  @override
  String get purchaseBillMgmtCreateSubtitle =>
      'Create a new purchase bill for your supplier';

  @override
  String get purchaseBillMgmtSaveDraftButton => 'Save Draft';

  @override
  String get purchaseBillMgmtSavePurchaseBillButton => 'Save Purchase Bill';

  @override
  String get purchaseBillMgmtSelectSupplierFromListMessage =>
      'Select a supplier from the list';

  @override
  String get purchaseBillMgmtSearchSupplierHint => 'Search supplier';

  @override
  String get purchaseBillMgmtColItem => 'Item';

  @override
  String get purchaseBillMgmtColCost => 'Cost';

  @override
  String get purchaseBillMgmtColTaxPercent => 'Tax %';

  @override
  String get purchaseBillMgmtPaymentRecordedMessage => 'Payment recorded.';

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
  String get deliveryNotesSettingTitle => 'Delivery Notes / Challans';

  @override
  String get deliveryNotesSettingSubtitle =>
      'Adds a Delivery Notes menu to record goods sent to customers, from an invoice or before billing, and convert them to invoices.';

  @override
  String get accessibilityBatchStockLabel => 'Batch-wise Stock';

  @override
  String get accessibilityBatchStockSubtitle =>
      'Keep stock per batch with its own expiry and MRP. Enter batches on purchases and pick the batch while billing (earliest expiry first).';

  @override
  String get batchStockEnableDialogTitle => 'Turn on batch-wise stock?';

  @override
  String get batchStockEnableDialogMessage =>
      'Each product\'s current stock becomes its first batch (its batch number, or OPENING). Services and unlimited-stock products are not affected. You can turn this off later; batches are kept.';

  @override
  String get batchStockEnableButton => 'Turn on';

  @override
  String batchStockEnabledMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count products',
      one: '1 product',
    );
    return 'Batch-wise stock is on for $_temp0';
  }

  @override
  String get deliveryNotePrefixLabel => 'Delivery note prefix';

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
      'Preview is still generating, please wait...';

  @override
  String pdfLayoutPrintError(String error) {
    return 'Print error: $error';
  }

  @override
  String get pdfLayoutRemoveTitle => 'Remove Custom Layout';

  @override
  String pdfLayoutRemoveConfirm(String name) {
    return 'Are you sure you want to remove \'$name\'? Default templates cannot be removed.';
  }

  @override
  String pdfLayoutRemovedSnackbar(String name) {
    return 'Removed layout \'$name\'';
  }

  @override
  String get pdfLayoutAddTitle => 'Add Template';

  @override
  String get pdfLayoutAddSubtitle =>
      'Import or create a layout, install an Invoiso Template, or enter a licence key.';

  @override
  String get pdfLayoutCreateEditJsonTitle => 'Create / Edit JSON';

  @override
  String get pdfLayoutCreateEditJsonSubtitle =>
      'Paste or edit the layout configuration with a live validation check';

  @override
  String get pdfLayoutImportFileTitle => 'Import from JSON File';

  @override
  String get pdfLayoutImportFileSubtitle =>
      'Select a .json file from your device';

  @override
  String get pdfLayoutSaveCurrentTitle => 'Save Current Settings as Layout';

  @override
  String get pdfLayoutSaveCurrentSubtitle =>
      'Create a reusable template from currently configured options';

  @override
  String get pdfLayoutDefaultName => 'My Custom Layout';

  @override
  String get pdfLayoutDefaultDescription =>
      'Custom template with personal styling';

  @override
  String get pdfLayoutTooLarge => 'Layout is too large (max 512 KB).';

  @override
  String get pdfLayoutCreateFromJsonTitle => 'Create Layout from JSON';

  @override
  String get pdfLayoutEditJsonTitle => 'Edit Layout JSON';

  @override
  String get pdfLayoutEditJsonHelp =>
      'Edit the JSON configuration. Invalid JSON is rejected and never replaces the saved layout.';

  @override
  String get pdfLayoutPreviewButton => 'Preview';

  @override
  String get pdfLayoutSaveApplyButton => 'Save & Apply';

  @override
  String get pdfLayoutAppliedToPreview =>
      'Layout applied to preview. Use Save Settings to activate it.';

  @override
  String pdfLayoutCouldNotSave(String error) {
    return 'Could not save layout: $error';
  }

  @override
  String get pdfLayoutJsonError => 'Error on JSON file';

  @override
  String pdfLayoutImportedSnackbar(String name) {
    return 'Imported custom layout \'$name\' successfully!';
  }

  @override
  String get pdfLayoutSaveAsTitle => 'Save as Custom Layout';

  @override
  String get pdfLayoutNameLabel => 'Layout Name';

  @override
  String get pdfLayoutDescriptionLabel => 'Description';

  @override
  String get pdfLayoutSaveButton => 'Save Layout';

  @override
  String get pdfLayoutFallbackName => 'Custom Layout';

  @override
  String pdfLayoutSavedSnackbar(String name) {
    return 'Saved custom layout \'$name\'!';
  }

  @override
  String get pdfLayoutAddButton => 'Add Template';

  @override
  String get pdfLayoutInsertedSection => 'YOUR INSERTED LAYOUTS';

  @override
  String get pdfLayoutDefaultSection => 'DEFAULT TEMPLATES';

  @override
  String get pdfLayoutInsertButton => 'Insert Layout';

  @override
  String get pdfLayoutPreviewModePdf => 'PDF';

  @override
  String get pdfLayoutPreviewModeMock => 'Mock';

  @override
  String get pdfLayoutGeneratingPreview =>
      'Generating accurate print preview...';

  @override
  String get pdfLayoutEditTooltip => 'Edit layout JSON';

  @override
  String get pdfLayoutRemoveTooltip => 'Remove inserted layout';

  @override
  String get pdfLayoutInsertedBadge => 'Inserted';

  @override
  String get pdfLayoutPaperSizeLocked =>
      'Paper size comes from the selected custom template.';

  @override
  String get pdfSettingsRepeatTableHeaderLabel =>
      'Repeat table header on every page';

  @override
  String get licencesTitle => 'Licences';

  @override
  String get licencesThisComputer => 'This computer';

  @override
  String get licencesActivationCodeLabel => 'Activation code';

  @override
  String get licencesActivationCodeHelp =>
      'Include this code when you buy a template. A licence works for every company on this computer.';

  @override
  String get licencesCopy => 'Copy';

  @override
  String get licencesEnterKey => 'Enter licence key';

  @override
  String get licencesGetMore => 'Get more templates…';

  @override
  String get licencesEmpty => 'No template licences on this computer yet.';

  @override
  String get licencesOverdueBanner =>
      'Couldn\'t verify your template licence for 30 days. Connect to the internet and check now, or renew offline.';

  @override
  String get licencesPendingBanner =>
      'Licence verification pending: paid templates print with a watermark until a check succeeds.';

  @override
  String get licencesTemplatesAll => 'All Invoiso Templates (Template Pass)';

  @override
  String licencesLastCheck(String date) {
    return 'Last check: $date';
  }

  @override
  String licencesValidUntil(String date) {
    return 'Valid until $date';
  }

  @override
  String get licencesCheckNow => 'Check now';

  @override
  String get licencesRenewOffline => 'Renew offline';

  @override
  String get licencesDeactivate => 'Deactivate';

  @override
  String get licencesRemove => 'Remove';

  @override
  String get licencesDeactivateConfirm =>
      'Remove this licence from this computer? The key can then be activated on another computer.';

  @override
  String get licencesDeactivated => 'Licence removed from this computer';

  @override
  String get licencesStatusActive => 'Active';

  @override
  String get licencesStatusOverdue => 'Check overdue';

  @override
  String get licencesStatusPending => 'Verification pending';

  @override
  String get licencesStatusRevoked => 'Revoked';

  @override
  String get licencesStatusRefunded => 'Refunded';

  @override
  String get licencesStatusExpired => 'Expired';

  @override
  String get licencesStatusMoved => 'Moved to another computer';

  @override
  String get licencesKeyDialogTitle => 'Enter licence key';

  @override
  String get licencesKeyLabel => 'Licence key';

  @override
  String get licencesEmailLabel => 'Email used to buy';

  @override
  String get licencesEmailHelp => 'The email the licence was sent to';

  @override
  String get licencesKeyHelp =>
      'Paste the key you received after buying and enter the email you bought it with. It activates this computer.';

  @override
  String get licencesActivate => 'Activate';

  @override
  String get licencesActivated => 'Licence activated';

  @override
  String get licencesChecked => 'Licence check finished';

  @override
  String get licencesRenewTitle => 'Renew offline';

  @override
  String get licencesRenewStep1 => '1. Email us this request code:';

  @override
  String get licencesRenewStep2 => '2. Paste the renewal code you receive:';

  @override
  String get licencesRenewCodeLabel => 'Renewal code';

  @override
  String get licencesRenewed => 'Licence renewed';

  @override
  String get licencesStartupReminder =>
      'Couldn\'t verify your template licence for 30 days. Open Settings → Licences to check now or renew offline.';

  @override
  String get licenceErrInvalidKey =>
      'This licence key or email is not correct. Check both and try again.';

  @override
  String get licenceErrActiveElsewhere =>
      'This key is in use on another computer. Deactivate it there or on your account page first.';

  @override
  String get licenceErrBadGstin =>
      'The GSTIN in Company Info is not valid. Correct it and try again.';

  @override
  String get licenceErrBadActivationCode =>
      'This computer\'s activation code was refused. Please contact us.';

  @override
  String get licenceErrTooManyMoves =>
      'This key was moved between computers too often. Please contact us.';

  @override
  String get licenceErrRevoked => 'This licence was revoked.';

  @override
  String get licenceErrInvalidLicence =>
      'This licence could not be verified. Please contact us.';

  @override
  String get licenceErrRefunded => 'This licence was refunded.';

  @override
  String get licenceErrExpired => 'This licence has expired.';

  @override
  String get licenceErrMoved =>
      'This licence is now active on another computer.';

  @override
  String get licenceErrRateLimited =>
      'Too many attempts. Wait a few minutes and try again.';

  @override
  String get licenceErrNetwork =>
      'Couldn\'t reach the licence server. Check the internet connection and try again.';

  @override
  String get licenceErrInvalidRenewal => 'This renewal code is not valid.';

  @override
  String get licenceErrWrongLicence =>
      'This renewal code is for another licence or computer.';

  @override
  String licenceErrUnknown(String code) {
    return 'Something went wrong ($code).';
  }

  @override
  String get storeTitle => 'Invoiso Templates';

  @override
  String get marketplaceTabTemplates => 'Templates';

  @override
  String get storeDownload => 'Download';

  @override
  String get storeSubtitle =>
      'Ready-made invoice designs. Free: download it on the template\'s page, then choose Add Template → Install template… here. Paid: send a request on the template\'s page; we reply with payment details and your licence key.';

  @override
  String get storeOffline =>
      'Couldn\'t load the template list. Check the internet connection.';

  @override
  String get storeOfflineCached =>
      'You\'re offline — showing the last saved list.';

  @override
  String get marketplaceSubtitle =>
      'Professional invoice templates for your business';

  @override
  String get marketplaceTabMine => 'My Templates';

  @override
  String get storeSearchHint => 'Search templates…';

  @override
  String get storeFilterAll => 'All templates';

  @override
  String get storeFilterPaid => 'Paid';

  @override
  String get storeFeatured => 'Featured';

  @override
  String get storePreview => 'Preview';

  @override
  String get storeNoMatches => 'No templates match your search.';

  @override
  String get storeMineEmpty => 'Templates you buy or install show here.';

  @override
  String get storeSamplePdf => 'Sample PDF';

  @override
  String storeReviewCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count reviews',
      one: '1 review',
    );
    return '$_temp0';
  }

  @override
  String storeDownloadCount(String count) {
    return '$count downloads';
  }

  @override
  String get storeOpenWebsite => 'Open website';

  @override
  String get storeFree => 'Free';

  @override
  String storeOfferUntil(String date) {
    return 'Offer until $date';
  }

  @override
  String get storeLicensed => 'Licensed';

  @override
  String get storeComingSoon => 'Coming soon';

  @override
  String get storeBuy => 'Buy';

  @override
  String get storeGetFree => 'Download free';

  @override
  String get storeViewOnWebsite => 'View on website';

  @override
  String storeNoEmailApp(String email) {
    return 'No email app found. Write to $email.';
  }

  @override
  String get pdfLayoutGetMoreTitle => 'Get more templates…';

  @override
  String get pdfLayoutGetMoreSubtitle =>
      'Browse Invoiso Templates and buy a design';

  @override
  String get pdfStoreCardTitle => 'Get more templates';

  @override
  String pdfStoreCardSubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count designs you can add',
      one: '1 design you can add',
      zero: 'Free and paid invoice designs',
    );
    return '$_temp0';
  }

  @override
  String get pdfLayoutEnterKeyTitle => 'Enter licence key…';

  @override
  String get pdfLayoutEnterKeySubtitle => 'Activate a template you bought';

  @override
  String get pdfPackInstallTitle => 'Install template…';

  @override
  String get pdfPackInstallSubtitle =>
      'Add an Invoiso Template file (.invoiso)';

  @override
  String get pdfPackStatusFree => 'Free';

  @override
  String get pdfPackStatusLicensed => 'Licensed';

  @override
  String get pdfPackStatusPending => 'Licence verification pending';

  @override
  String get pdfPackStatusUnavailable => 'Can\'t be opened';

  @override
  String pdfPackVersion(int version) {
    return 'Version $version';
  }

  @override
  String get pdfFixedSignatureNote =>
      'This template keeps the signature in a fixed spot — the Signature Position setting doesn\'t apply.';

  @override
  String pdfPackUpdated(String name, int version) {
    return '$name updated to version $version';
  }

  @override
  String pdfPackAlreadyInstalled(String name) {
    return '$name is already installed';
  }

  @override
  String pdfPackOlderThanInstalled(String name) {
    return 'A newer version of $name is already installed';
  }

  @override
  String get pdfPackNotSupported =>
      'This version of Invoiso can\'t open Invoiso Templates. Download the official app from invoiso.co.in.';

  @override
  String get pdfPackNotGenuine =>
      'This is not a genuine Invoiso template file.';

  @override
  String get pdfPackNeedsAppUpdate =>
      'This template needs a newer version of Invoiso. Please update the app.';

  @override
  String pdfPackLicenceNeeded(String name) {
    return 'A licence is needed to update $name. The installed version is kept.';
  }

  @override
  String get pdfPackInstalledTitle => 'Template installed';

  @override
  String pdfPackUseNow(String name) {
    return '$name is installed. Use it now?';
  }

  @override
  String get pdfPackUseButton => 'Use';

  @override
  String get pdfPackLaterButton => 'Later';

  @override
  String get pdfPackRemoveTooltip => 'Remove template';

  @override
  String pdfPackRemoveConfirm(String name) {
    return 'Remove $name from this computer? Companies using it will print with the built-in template. You can install it again later.';
  }

  @override
  String pdfPackRemoved(String name) {
    return 'Removed $name';
  }

  @override
  String get storeInstalled => 'Installed';

  @override
  String get pdfPackNoJsonCopy =>
      'Not available while an Invoiso Template is selected';

  @override
  String get storeDownloadFromAccount => 'Download from Account page';

  @override
  String licencesEndedReminder(String names, String reason) {
    return 'Licence for $names: $reason. It can\'t be used any more; invoices use the built-in template. See Settings → Licences.';
  }

  @override
  String get licencesStatusTrialNeedsCheck => 'Trial – needs internet';

  @override
  String get pdfPackStatusNeedsLicence => 'Needs a licence';

  @override
  String get pdfPackStatusTrialEnded => 'Trial ended';

  @override
  String pdfPackStatusTrialUntil(String date) {
    return 'Trial · ends $date';
  }

  @override
  String licencesTrialOfflineReminder(String names) {
    return 'Your trial of $names needs an internet connection. Connect this computer to keep using it.';
  }

  @override
  String get settingsNavColumnLabelsLabel => 'Column Labels';

  @override
  String get columnLabelsScreenTitle => 'Customize Column Labels';

  @override
  String get columnLabelsIntro =>
      'Rename the item table column headings on invoices, quotations, receipts and credit/debit notes. Leave a field blank to keep the default.';

  @override
  String get columnLabelsWarning =>
      'Keep names short (max 20 characters). Long names may not fit the column and can break the invoice layout, especially on A5, A6 and thermal receipts.';

  @override
  String get columnLabelsScopeNote =>
      'Applies to all templates, including Marketplace templates, and to thermal receipts. A template keeps its own heading for any field left blank.';

  @override
  String get columnLabelsMetadataNote =>
      'Extra product columns switched on in Invoice Settings → Product metadata columns. They print on A4 templates only.';

  @override
  String get columnLabelsQtyNote =>
      'The quantity label is saved with each new invoice. The other labels apply to every PDF, including existing invoices.';

  @override
  String get columnLabelsSavedMessage => 'Column labels saved.';

  @override
  String get columnLabelsSuggestionsTooltip => 'Suggestions';

  @override
  String columnLabelsDefaultHint(String name) {
    return 'Default: $name';
  }

  @override
  String get columnLabelsSlNoLabel => 'Serial number column';

  @override
  String get columnLabelsItemLabel => 'Item column';

  @override
  String get columnLabelsHsnLabel => 'HSN/SAC column';

  @override
  String get columnLabelsPriceLabel => 'Price column';

  @override
  String get columnLabelsTaxLabel => 'Tax column';

  @override
  String get columnLabelsDiscountLabel => 'Discount column';

  @override
  String get columnLabelsTotalLabel => 'Total column';

  @override
  String get authInstallationIdCopied => 'Installation ID copied to clipboard.';

  @override
  String get authCopyInstallationIdTooltip => 'Copy Installation ID';

  @override
  String get authShareInstallationId =>
      'Share the Installation ID below with support to get a response code.';

  @override
  String get authInvalidOrExpiredCode => 'Invalid or expired code.';

  @override
  String authTooManyTries(String time) {
    return 'Too many wrong tries. Try again in $time.';
  }

  @override
  String get authBackToLogin => 'Back to Login';

  @override
  String get authLoading => 'Loading...';

  @override
  String get authResponseCodeLabel => 'Response Code';

  @override
  String get authRecoveryCodeLabel => 'Recovery Code';

  @override
  String get authUsernameLabel => 'Username';

  @override
  String get authNewPasswordMinLabel => 'New Password (min 8 characters)';

  @override
  String get authConfirmNewPasswordLabel => 'Confirm New Password';

  @override
  String get authPasswordTooShort =>
      'New password must be at least 8 characters.';

  @override
  String get authPasswordSameAsUsername =>
      'Password cannot be the same as your username.';

  @override
  String get authPasswordsDoNotMatch => 'Passwords do not match.';

  @override
  String authCompanyLine(String name) {
    return 'Company: $name';
  }

  @override
  String get loginForgotUsername => 'Forgot username?';

  @override
  String get loginForgotPassword => 'Forgot password?';

  @override
  String get loginCantSignIn => 'Can\'t sign in?';

  @override
  String get loginFindMyUsername => 'Find my username';

  @override
  String get loginResetMyPassword => 'Reset my password';

  @override
  String get forgotUsernameTitle => 'Find Your Username';

  @override
  String get forgotUsernameIntro =>
      'Enter one thing you filled in yourself: the company email or phone from Company Info, or your password.';

  @override
  String get forgotUsernameEmailTab => 'Email';

  @override
  String get forgotUsernamePhoneTab => 'Phone';

  @override
  String get forgotUsernamePasswordTab => 'Password';

  @override
  String get forgotUsernameEmailLabel => 'Company email';

  @override
  String get forgotUsernamePhoneLabel => 'Company phone';

  @override
  String get forgotUsernamePasswordLabel => 'Your password';

  @override
  String get forgotUsernameFillField => 'Please fill in the field.';

  @override
  String get forgotUsernameNoMatch =>
      'No match for this company. Check the company selected on the login screen.';

  @override
  String get forgotUsernameFoundOne => 'Your username is:';

  @override
  String get forgotUsernameFoundMany => 'Usernames found:';

  @override
  String get forgotUsernameUseThis => 'Use this username';

  @override
  String get forgotUsernameFindButton => 'Find Username';

  @override
  String get forgotUsernameAskSupportLink =>
      'Don\'t remember any of these? Get a code from support';

  @override
  String get forgotUsernameUseOtherLink =>
      'Use email, phone or password instead';

  @override
  String get forgotPasswordTitle => 'Reset Password';

  @override
  String get forgotPasswordRecoveryTab => 'Recovery code';

  @override
  String get forgotPasswordSupportTab => 'Ask support';

  @override
  String get forgotPasswordRecoveryIntro =>
      'Enter your username and the recovery code you saved. No code? Choose \"Ask support\".';

  @override
  String get forgotPasswordEnterUsernameAndResponse =>
      'Please enter username and response code.';

  @override
  String get forgotPasswordEnterUsernameAndRecovery =>
      'Please enter username and recovery code.';

  @override
  String get forgotPasswordStillLoading =>
      'Please wait, still loading installation info.';

  @override
  String get forgotPasswordWrongRecovery => 'Wrong username or recovery code.';

  @override
  String get forgotPasswordVerified =>
      'Successfully verified. Enter your new password.';

  @override
  String forgotPasswordResettingFor(String name) {
    return 'Resetting a login for: $name';
  }

  @override
  String get forgotPasswordVerify => 'Verify';

  @override
  String get forgotPasswordSetNew => 'Set New Password';

  @override
  String get forgotPasswordResetDone =>
      'Password reset successfully. Please log in.';

  @override
  String get forgotPasswordResetFailed =>
      'Failed to reset password. Please try again.';

  @override
  String get recoveryCodePromptTitle => 'Create your recovery code';

  @override
  String get recoveryCodePromptBody =>
      'If you ever forget your password, a recovery code lets you reset it yourself, without contacting support. It takes a minute.';

  @override
  String get recoveryCodeLater => 'Later';

  @override
  String get recoveryCodeCreateNow => 'Create now';

  @override
  String get recoveryCodeTitle => 'Your Recovery Code';

  @override
  String recoveryCodeIntro(String username) {
    return 'If you forget the password for \"$username\", use this code on Forgot password to set a new one. It is shown only once — save it now.';
  }

  @override
  String get recoveryCodeCopy => 'Copy code';

  @override
  String get recoveryCodeCopied => 'Recovery code copied to clipboard.';

  @override
  String get recoveryCodeSaveTxt => 'Save as .txt';

  @override
  String get recoveryCodeSaveDialogTitle => 'Save recovery code';

  @override
  String get recoveryCodeSaved => 'Saved.';

  @override
  String recoveryCodeSaveFailed(String error) {
    return 'Could not save the file: $error';
  }

  @override
  String recoveryCodePrintFailed(String error) {
    return 'Could not print: $error';
  }

  @override
  String get recoveryCodeWarning =>
      'Keep it private: anyone with this code can reset this password. Making a new code stops this one working.';

  @override
  String get recoveryCodeSavedCheckbox => 'I have saved this code';

  @override
  String get recoveryCodeContinue => 'Continue';

  @override
  String get recoveryCodeFileTitle => 'Invoiso recovery code';

  @override
  String recoveryCodeFileUsername(String name) {
    return 'Username: $name';
  }

  @override
  String recoveryCodeFileCode(String code) {
    return 'Code: $code';
  }

  @override
  String recoveryCodeFileCreated(String date) {
    return 'Created: $date';
  }

  @override
  String get recoveryCodeFileHowTo =>
      'Forgot your password? On the login screen tap \"Forgot password?\" and use this code.';

  @override
  String get recoveryCodeFilePrivate =>
      'Keep it private: anyone with this code can reset this password.';

  @override
  String get userMgmtRecoveryCodeButton => 'Recovery code';

  @override
  String get userMgmtNewRecoveryCodeTitle => 'Make a new recovery code?';

  @override
  String get userMgmtNewRecoveryCodeBody =>
      'You already have a recovery code. A new one stops the old code working.';

  @override
  String get userMgmtNewRecoveryCodeConfirm => 'Make new code';

  @override
  String invoiceMgmtRestoreSourceCancelledDeliveryNote(String number) {
    return 'Delivery note #$number was cancelled after this invoice went to trash. The invoice will be restored, but the delivery note stays cancelled and won\'t be linked to it.';
  }

  @override
  String invoiceMgmtRestoreSourceDeclinedQuotation(String number) {
    return 'Quotation #$number was declined after this invoice went to trash. The invoice will be restored, but the quotation stays declined and won\'t be linked to it.';
  }

  @override
  String get cloudOfflineBanner =>
      'No internet connection — changes can\'t be saved right now';

  @override
  String get cloudNotSentMessage =>
      'No internet connection — nothing was sent. Try again when you are back online.';

  @override
  String get cloudUnknownOutcomeMessage =>
      'Connection lost before the server replied. If you were saving something, check whether it was saved before trying again.';

  @override
  String cloudImportStoppedMessage(int done, int total) {
    return 'Imported $done of $total before the connection dropped.';
  }

  @override
  String cloudImportStoppedAtLeastMessage(int done, int total) {
    return 'Imported at least $done of $total before the connection dropped.';
  }

  @override
  String get cloudImportAgainMessage =>
      'Import the same file again when you are back online: rows already in are listed as duplicates — choose Overwrite for them so all their details are saved.';

  @override
  String get cloudImportUnmatchedCustomersMessage =>
      'Customers without email or phone can\'t be matched, so check the list first.';

  @override
  String get cloudImportUnmatchedSuppliersMessage =>
      'Suppliers without GSTIN, phone or email can\'t be matched, so check the list first.';

  @override
  String get accessibilityMarkupLabel => 'Cost & Markup';

  @override
  String get accessibilityMarkupSubtitle =>
      'Works out sale prices from cost: type a markup % and the price is filled in. Never printed on invoices.';

  @override
  String get fieldMarkupPercentLabel => 'Markup %';

  @override
  String get fieldLineCostLabel => 'Cost (excl. tax)';

  @override
  String get fieldNotOnInvoiceHelper => 'Not shown on invoice';

  @override
  String get accessibilityIdleLogoutLabel => 'Log Out When Idle';

  @override
  String get accessibilityIdleLogoutSubtitle =>
      'Logs out after this long without a click, key press or scroll. Unsaved work is lost. None = stay logged in.';

  @override
  String accessibilityIdleLogoutMinutes(int count) {
    return '$count minutes';
  }

  @override
  String get accessibilityIdleLogoutOneHour => '1 hour';

  @override
  String get backupAutoTitle => 'Automatic backup';

  @override
  String get backupAutoOff => 'Off';

  @override
  String get backupAutoHourly => 'Every hour';

  @override
  String get backupAutoDaily => 'Every day';

  @override
  String get backupAutoWeekly => 'Every week';

  @override
  String get backupAutoMonthly => 'Every month';

  @override
  String backupAutoDayOfMonth(int day) {
    return 'Day $day';
  }

  @override
  String get backupAutoNote =>
      'Runs while the app is open; if one is missed, you are asked at the next login. The newest 5 are kept, plus one for each of the last 7 days. Backups you create yourself are never deleted.';

  @override
  String get backupAutoNoneYet => 'No automatic backup yet';

  @override
  String backupAutoLast(String date) {
    return 'Last automatic backup: $date';
  }

  @override
  String backupAutoFailedMessage(String error) {
    return 'Automatic backup failed: $error';
  }

  @override
  String get backupMissedTitle => 'Backup missed';

  @override
  String get backupFailedTitle => 'Backup failed';

  @override
  String backupMissedBody(String date) {
    return 'The automatic backup planned for $date was not made, because this company was not open in the app at that time.';
  }

  @override
  String get backupNowQuestion => 'Do you want to back up now?';

  @override
  String get backupNowButton => 'Back Up Now';
}
