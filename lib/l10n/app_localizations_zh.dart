// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class AppLocalizationsZh extends AppLocalizations {
  AppLocalizationsZh([String locale = 'zh']) : super(locale);

  @override
  String get appTitle => 'Invoiso';

  @override
  String get actionSave => '保存';

  @override
  String get actionCancel => '取消';

  @override
  String get actionSkip => '跳过';

  @override
  String get actionNext => '下一步';

  @override
  String get actionBack => '返回';

  @override
  String get actionGetStarted => '开始使用';

  @override
  String get commonLanguage => '语言';

  @override
  String get commonBeta => '测试版';

  @override
  String get commonSystemDefault => '系统默认';

  @override
  String get commonTheme => '主题';

  @override
  String get themeLight => '浅色';

  @override
  String get themeDark => '深色';

  @override
  String get themeSystem => '跟随系统';

  @override
  String get onboardingStepCompanyTitle => '公司';

  @override
  String get onboardingStepCompanySubtitle => '介绍一下您的公司';

  @override
  String get onboardingStepInvoiceTitle => '发票设置';

  @override
  String get onboardingStepInvoiceSubtitle => '设置发票的工作方式';

  @override
  String get onboardingStepPurchaseBillsTitle => '采购账单与供应商';

  @override
  String get onboardingStepPurchaseBillsSubtitle => '追踪供应商账单与库存采购（可选）';

  @override
  String get onboardingStepAppearanceTitle => '发票外观';

  @override
  String get onboardingStepAppearanceSubtitle => '选择页面大小和模板';

  @override
  String get onboardingStepDoneTitle => '全部完成';

  @override
  String get onboardingCompanyNameLabel => '公司名称';

  @override
  String get onboardingCountryLabel => '国家';

  @override
  String get onboardingLogoLabel => '公司徽标';

  @override
  String get onboardingCurrencyLabel => '货币';

  @override
  String get onboardingDateFormatLabel => '日期格式';

  @override
  String get onboardingInvoiceStartingNumberLabel => '发票起始编号';

  @override
  String get onboardingLeadingZerosLabel => '前导零';

  @override
  String get onboardingLeadingZerosSubtitle => '将发票编号补齐为8位数字（如 00000007）';

  @override
  String get onboardingDefaultTaxRateLabel => '默认税率 (%)';

  @override
  String get onboardingEnablePurchaseBillsSuppliersLabel => '启用采购账单与供应商';

  @override
  String get onboardingEnablePurchaseBillsSuppliersSubtitle =>
      '在仪表盘菜单中添加采购账单与供应商。您可以随时在设置中更改此项。';

  @override
  String get onboardingPageSizeLabel => '页面大小';

  @override
  String get onboardingTemplateLabel => '发票模板';

  @override
  String get onboardingDoneHeadline => '一切就绪！';

  @override
  String get onboardingDoneBody => '您的公司、发票和模板信息已保存。您可以随时在设置中更新这些信息。';

  @override
  String get splashInitErrorTitle => '初始化错误';

  @override
  String splashInitErrorMessage(String error) {
    return '数据库初始化失败。\n\n$error';
  }

  @override
  String get actionRetry => '重试';

  @override
  String loadFailedMessage(String error) {
    return '无法加载数据：$error';
  }

  @override
  String get splashInitializingMessage => '正在初始化应用...';

  @override
  String get testGateNoInternetTitle => '测试安装程序需要联网才能验证。';

  @override
  String get testGateExpiredTitle => '此测试版本已过期。';

  @override
  String get testGateNoInternetSubtitle => '请连接网络后重试。';

  @override
  String testGateExpiredSubtitle(String email) {
    return '联系支持：$email';
  }

  @override
  String get dashboardSessionExpiredMessage => '由于长时间未操作，会话已过期。';

  @override
  String get dashboardUnknownTabLabel => '未知标签页';

  @override
  String dashboardInvoiceLayoutTooltip(String layout) {
    return '发票布局：$layout — 点击查看详情';
  }

  @override
  String get dashboardLayoutNew => '新版';

  @override
  String get dashboardLayoutClassic => '经典版';

  @override
  String get dashboardInvoiceLayoutDialogTitle => '发票布局';

  @override
  String dashboardInvoiceLayoutDialogBody(String layout) {
    return '您正在使用$layout版\"新建发票\"布局。您可以在 设置 > 辅助功能 中切换。注意：编辑过程中切换将丢失此表单未保存的更改。';
  }

  @override
  String get actionClose => '关闭';

  @override
  String get dashboardOpenSettingsAction => '打开设置';

  @override
  String get dashboardCollapseSidebarTooltip => '收起侧边栏';

  @override
  String get dashboardExpandSidebarTooltip => '展开侧边栏';

  @override
  String get navDashboard => '仪表盘';

  @override
  String get navNewInvoice => '新建发票';

  @override
  String get navInvoices => '发票';

  @override
  String get navServices => '现金兑换服务';

  @override
  String get navQuotations => '报价单';

  @override
  String get navReceipts => '收据';

  @override
  String get navCreditNotes => '贷记单';

  @override
  String get navDebitNotes => '借记单';

  @override
  String get navCustomers => '客户';

  @override
  String get navProducts => '产品';

  @override
  String get navReports => '报表';

  @override
  String get navPurchaseBills => '采购账单';

  @override
  String get navSuppliers => '供应商';

  @override
  String get navSettings => '设置';

  @override
  String get navMarketplace => '市场';

  @override
  String get navNewBadge => '新';

  @override
  String get dashboardMarketplaceBannerTitle => '新功能：模板市场';

  @override
  String get dashboardMarketplaceBannerSubtitle => '适合您业务的专业发票设计，免费和高级版，即装即用。';

  @override
  String get dashboardMarketplaceBannerAction => '浏览模板';

  @override
  String get dashboardRoleAdmin => '管理员';

  @override
  String get dashboardRoleUser => '用户';

  @override
  String get dashboardSupportTooltip => '支持';

  @override
  String get buyMeCoffeeLabel => 'Buy me a coffee';

  @override
  String get supportInvoisoTitle => '帮助 Invoiso 成长';

  @override
  String get supportInvoisoMessage =>
      '如果 Invoiso 让您的工作更轻松，欢迎为它的开发出一份力。每一份捐助都能帮助我们改进项目，并让它对所有人保持免费。';

  @override
  String get supportCoffeeHint => '银行卡付款，任何国家/地区';

  @override
  String get supportGithubLabel => '在 GitHub 上赞助';

  @override
  String get supportGithubHint => '需要 GitHub 账号';

  @override
  String get supportUpiLabel => '通过 UPI 捐助';

  @override
  String get supportUpiHint => '印度，任意 UPI 应用';

  @override
  String get supportLinkFailedMessage => '无法打开浏览器。请复制此链接并自行打开：';

  @override
  String get dashboardLogoutTooltip => '退出登录';

  @override
  String get dashboardTestBuildBadge => '测试版本';

  @override
  String get dashboardTestBadgeShort => '测试';

  @override
  String get dashboardKeyboardShortcutsTitle => '键盘快捷键';

  @override
  String get dashboardShortcutsBannerTitle => '新功能：键盘快捷键';

  @override
  String get dashboardShortcutsBannerSubtitle => 'Ctrl+Q 新建发票，Ctrl+S 保存，还有更多。';

  @override
  String get dashboardPurchaseBannerTitle => '新功能：采购账单与供应商';

  @override
  String get dashboardPurchaseBannerSubtitle => '记录供应商账单，自动更新库存，并跟踪欠每个供应商的款项。';

  @override
  String get dashboardPurchaseBannerAction => '启用';

  @override
  String get dashboardViewAllAction => '查看全部';

  @override
  String get dashboardLayoutBannerTitle => '新功能：多种仪表盘布局';

  @override
  String get dashboardLayoutBannerSubtitle =>
      '使用右上角的网格图标在默认、经典、Bento 和简约信息流布局之间切换。';

  @override
  String get actionGotIt => '知道了';

  @override
  String get dashboardThemeBannerTitle => '新功能：深色模式';

  @override
  String get dashboardThemeBannerSubtitle =>
      '我们仍在完善中 — 可在 设置 > 公司信息 中开启，并告诉我们哪里看起来不对。';

  @override
  String dashboardSupportBannerTitle(String count) {
    return '您已创建 $count 张发票！';
  }

  @override
  String get dashboardSupportBannerReviewSubtitle =>
      '喜欢 Invoiso 吗？一个简单的好评会有很大帮助。';

  @override
  String get dashboardSupportBannerSupportSubtitle =>
      '看起来 Invoiso 已成为您工作流程的一部分。如果它对您有帮助，欢迎在方便的时候支持这个项目。';

  @override
  String get dashboardReviewAction => '评价';

  @override
  String get dashboardSupportAction => '捐助';

  @override
  String get dashboardOverviewTitle => '仪表盘概览';

  @override
  String get actionRefresh => '刷新';

  @override
  String get helpSearchTooltip => 'Search Help & Settings';

  @override
  String dashboardOutOfStockCountLabel(int count) {
    return '$count 件缺货';
  }

  @override
  String get dashboardRevenueCollectedLabel => '已收入';

  @override
  String get dashboardOutstandingLabel => '未结清';

  @override
  String dashboardOverdueCountLabel(int count) {
    return '$count 张逾期';
  }

  @override
  String get dashboardRecentInvoicesTitle => '最近文档';

  @override
  String get dashboardLastFiveInvoicesLabel => '最近 5 个文档';

  @override
  String get dashboardColDocumentNo => '单据编号';

  @override
  String get dashboardColType => '类型';

  @override
  String get dashboardNoInvoicesYetTitle => '暂无发票';

  @override
  String get dashboardNoInvoicesYetSubtitle => '创建您的第一张发票后将显示在此处';

  @override
  String get actionView => '查看';

  @override
  String get actionEdit => '编辑';

  @override
  String get actionDuplicate => '复制';

  @override
  String get actionPdfPreview => 'PDF 预览';

  @override
  String get actionDownloadPdf => '下载 PDF';

  @override
  String get actionPrint => '打印';

  @override
  String get actionPayment => '付款';

  @override
  String get actionDelete => '删除';

  @override
  String get actionRecordPayment => '记录付款';

  @override
  String dashboardDueDateLabel(String date) {
    return '到期：$date';
  }

  @override
  String get labelInvoice => '发票';

  @override
  String get labelQuotation => '报价单';

  @override
  String get labelReceipt => '收据';

  @override
  String get labelDeliveryNote => '送货单';

  @override
  String get deliveryNoteAgainstInvoiceLabel => '关联发票号';

  @override
  String get deliveryNoteTitleChallanLabel => '送货单（发货单）';

  @override
  String get createInvoiceDeliveryNoteTitleLabel => '送货单标题';

  @override
  String get invoiceSettingsDefaultDeliveryNoteTitleLabel => '默认送货单标题';

  @override
  String get invoiceSettingsDeliveryNoteLayoutLabel => '送货单版式';

  @override
  String get deliveryNoteLayoutSameAsInvoice => '与发票相同（含价格）';

  @override
  String get deliveryNoteLayoutSimpleChallan => '简易送货单（含金额，GST）';

  @override
  String get deliveryNoteLayoutChallanNoPrices => '简易送货单（无价格）';

  @override
  String get navDeliveryNotes => '送货单';

  @override
  String get deliveryNoteStatusOpen => '待送';

  @override
  String get deliveryNoteStatusDelivered => '已送达';

  @override
  String get deliveryNoteStatusCancelled => '已取消';

  @override
  String get deliveryNoteStatusInvoiced => '已开票';

  @override
  String get deliveryNoteMarkDeliveredAction => '标记为已送达';

  @override
  String get deliveryNoteCancelAction => '取消送货单';

  @override
  String get deliveryNoteHideCancelledLabel => '隐藏已取消的送货单';

  @override
  String deliveryNoteCancelConfirmBody(String number) {
    return '取消送货单 #$number？此操作无法撤销，库存不变。';
  }

  @override
  String deliveryNoteRestoreBlocked(String number) {
    return '送货单 #$number 仍留在回收站：其发票已取消或在回收站中，或已有另一张有效送货单。';
  }

  @override
  String get deliveryNoteCreateAction => '创建送货单';

  @override
  String deliveryNoteBadge(String number) {
    return '送货单 #$number';
  }

  @override
  String deliveryNoteBlocksInvoiceMessage(String invoice, String note) {
    return '发票 #$invoice 有送货单 #$note。请先取消该送货单。';
  }

  @override
  String deliveryNoteAlreadyExists(String invoice, String note) {
    return '发票 #$invoice 已有送货单 #$note。';
  }

  @override
  String dashboardWelcomeBackMessage(String username) {
    return '欢迎回来，$username';
  }

  @override
  String get dashboardBusinessGlanceSubtitle => '这里是您业务的概览';

  @override
  String get dashboardDueSoonTitle => '即将到期';

  @override
  String dashboardInvoiceCountLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 张发票',
    );
    return '$_temp0';
  }

  @override
  String get dashboardTodayTomorrowLabel => '今天和明天';

  @override
  String get dashboardDueTodayBadge => '今天到期';

  @override
  String get dashboardDueTomorrowBadge => '明天到期';

  @override
  String get dashboardOverdueSectionTitle => '逾期';

  @override
  String get dashboardOldestFirstLabel => '最早的在前';

  @override
  String dashboardDaysOverdueLabel(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '逾期 $days 天',
    );
    return '$_temp0';
  }

  @override
  String get dashboardNewStockQuantityLabel => '新库存数量';

  @override
  String get actionUpdate => '更新';

  @override
  String get labelService => '服务';

  @override
  String get labelProduct => '产品';

  @override
  String dashboardStockLabel(num count) {
    return '库存：$count';
  }

  @override
  String get actionUpdateStock => '更新库存';

  @override
  String get paymentStatusPaid => '已付款';

  @override
  String get paymentStatusPartial => '部分付款';

  @override
  String get paymentStatusUnpaid => '未付款';

  @override
  String get dashboardDuplicateInvoiceTitle => '复制发票';

  @override
  String dashboardDuplicateInvoiceBody(String number, String customerName) {
    return '将发票 #$number\n（$customerName）复制为：';
  }

  @override
  String get dashboardDeleteInvoiceTitle => '删除发票';

  @override
  String dashboardDeleteInvoiceBody(String number) {
    return '确定要删除发票 #$number 吗？此操作无法撤销。';
  }

  @override
  String get dashboardLayoutTooltip => '仪表盘布局';

  @override
  String get dashboardLayoutDefaultTitle => '默认';

  @override
  String get dashboardLayoutDefaultSubtitle => '原始布局';

  @override
  String get dashboardLayoutClassicSubtitle => '图表 + KPI 网格';

  @override
  String get dashboardLayoutBentoTitle => 'Bento';

  @override
  String get dashboardLayoutBentoSubtitle => '主图表 + 卡片网格';

  @override
  String get dashboardLayoutSimpleTitle => '简约信息流';

  @override
  String get dashboardLayoutSimpleSubtitle => '简洁列表视图';

  @override
  String get dashboardTotalInvoicesLabel => '发票总数';

  @override
  String get dashboardRevenueLast6MonthsTitle => '收入 — 近 6 个月';

  @override
  String get dashboardNoPaymentDataYetLabel => '暂无付款数据';

  @override
  String get dashboardFinancialOverviewTitle => '财务概览';

  @override
  String get dashboardCollectedLabel => '已收款';

  @override
  String dashboardInvoiceCountOverdueLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 张发票逾期',
    );
    return '$_temp0';
  }

  @override
  String dashboardLastNLabel(int n) {
    return '最近 $n 张';
  }

  @override
  String get labelCustomer => '客户';

  @override
  String get labelAmount => '金额';

  @override
  String get dashboardZeroLeftLabel => '剩余 0';

  @override
  String get labelStock => '库存';

  @override
  String get actionPay => '付款';

  @override
  String get dashboardQuickActionsTitle => '快捷操作';

  @override
  String get dashboardPdfActionsTooltip => 'PDF 操作';

  @override
  String get dashboardActionsTooltip => '操作';

  @override
  String get dashboardTopCustomersTitle => '重要客户';

  @override
  String get dashboardTopProductsTitle => '热销产品';

  @override
  String dashboardUnitsLabel(String qty) {
    return '$qty 件';
  }

  @override
  String get dashboardBetaBadge => '测试版';

  @override
  String get dashboardOutOfStockSectionTitle => '缺货';

  @override
  String dashboardItemCountLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 件商品',
    );
    return '$_temp0';
  }

  @override
  String get dashboardTapToRestockLabel => '点击补货';

  @override
  String get createInvoiceUnsavedChangesTitle => '未保存的更改';

  @override
  String get createInvoiceUnsavedChangesMessage => '此发票中有未保存的更改。是否在离开前保存？';

  @override
  String get createInvoiceKeepEditingButton => '继续编辑';

  @override
  String get actionDiscard => '放弃';

  @override
  String createInvoiceErrorLoadingDataMessage(String e) {
    return '加载数据出错：$e';
  }

  @override
  String get createInvoiceInsufficientStockTitle => '库存不足';

  @override
  String createInvoiceInsufficientStockMessage(num stock, double qty) {
    return '仅有 $stock 件库存。仍要添加 $qty 件吗？';
  }

  @override
  String get createInvoiceAddAnywayButton => '仍然添加';

  @override
  String get createInvoiceOutOfStockTitle => '缺货';

  @override
  String createInvoiceOutOfStockMessage(String name) {
    return '$name 已缺货。仍要添加吗？';
  }

  @override
  String get createInvoiceUnlimitedStockLabel => '无限库存';

  @override
  String createInvoiceAvailableStockLabel(num stock) {
    return '可用库存：$stock';
  }

  @override
  String get fieldDiscountLabel => '折扣';

  @override
  String get fieldUnitPriceOverrideLabel => '单价（覆盖）';

  @override
  String get fieldExtraCostLabel => '额外费用（可选）';

  @override
  String get fieldInsertAtPositionLabel => '插入位置';

  @override
  String get actionAdd => '添加';

  @override
  String get createInvoiceProductAlreadyAddedMessage => '此产品已添加';

  @override
  String get createInvoiceCustomerNameRequiredMessage => '请提供客户名称';

  @override
  String get createInvoiceAtLeastOneItemRequiredMessage => '请至少添加一个项目';

  @override
  String createInvoiceCreatedSuccessMessage(String invoiceTypeLabel) {
    return '$invoiceTypeLabel创建成功！';
  }

  @override
  String createInvoiceErrorCreatingMessage(String e) {
    return '创建发票时出错：$e';
  }

  @override
  String get createInvoiceEditItemTitle => '编辑项目';

  @override
  String get createInvoiceCustomItemTitle => '自定义项目';

  @override
  String get fieldItemNameLabel => '项目名称';

  @override
  String get fieldAliasForPdfLabel => '别名（用于 PDF）';

  @override
  String get fieldUnitPriceLabel => '单价';

  @override
  String get fieldRateLabel => '费率';

  @override
  String get fieldTaxRateLabel => '税率 (%)';

  @override
  String get fieldPriceIncludesTaxLabel => '价格含税';

  @override
  String get createInvoicePhoneAlreadyInUseTitle => '电话号码已被使用';

  @override
  String createInvoicePhoneAlreadyInUseMessage(String ownerName) {
    return '此电话号码属于“$ownerName”。\n\n无法使用已属于他人的电话号码保存此客户。';
  }

  @override
  String get actionOk => '确定';

  @override
  String get createInvoiceCustomerNameRequiredBeforeSavingMessage =>
      '保存前请输入客户名称';

  @override
  String get createInvoicePhoneChangedTitle => '电话号码已更改';

  @override
  String createInvoicePhoneChangedMessage(String name) {
    return '“$name”的电话号码已更改。\n\n是要更新其现有记录，还是将这些信息另存为新客户？';
  }

  @override
  String get createInvoiceSaveAsNewButton => '另存为新客户';

  @override
  String get createInvoiceUpdateExistingButton => '更新现有客户';

  @override
  String createInvoiceCustomerUpdatedMessage(String name) {
    return '已在客户列表中更新 $name';
  }

  @override
  String get createInvoiceCustomerAlreadyExistsTitle => '客户已存在';

  @override
  String createInvoiceCustomerAlreadyExistsMessage(String name) {
    return '“$name”已使用此电话号码保存。\n\n是使用其现有信息，还是用当前信息更新其记录？';
  }

  @override
  String get createInvoiceUseExistingButton => '使用现有客户';

  @override
  String createInvoiceUsingExistingCustomerMessage(String name) {
    return '正在使用现有客户“$name”';
  }

  @override
  String createInvoiceCustomerSavedMessage(String name) {
    return '$name 已保存到客户列表';
  }

  @override
  String get createInvoiceCustomerRecordGoneMessage => '客户记录已不存在';

  @override
  String get createInvoiceCustomerRefreshedMessage => '客户信息已刷新';

  @override
  String get fieldLabelLabel => '标签';

  @override
  String get hintLabelExample => '例如：运费';

  @override
  String get tooltipRemove => '移除';

  @override
  String get createInvoiceAddRowButton => '添加行';

  @override
  String get fieldDiscountPerUnitLabel => '每单位折扣';

  @override
  String get createInvoiceDiscountPerUnitFormulaOn => '（单价 − 折扣）× 数量';

  @override
  String get createInvoiceDiscountPerUnitFormulaOff => '（单价 × 数量）− 折扣';

  @override
  String get createInvoicePrevBalanceShortLabel => '上期余额';

  @override
  String get createInvoicePreviousBalanceDueLabel => '上期应付余额';

  @override
  String get createInvoicePaymentSectionLabel => '付款';

  @override
  String get createInvoiceBalanceDueLabel => '应付余额';

  @override
  String createInvoicePaymentNotRecordedMessage(String error) {
    return '发票已保存，但付款未记录：$error。请从发票列表中添加。';
  }

  @override
  String createInvoiceSavedEarlierMessage(String number) {
    return '$number 已在您上次尝试时保存（收到回复前连接中断）。之后所做的更改未保存——请编辑它以添加这些更改。';
  }

  @override
  String get createInvoiceDueShortLabel => '应付';

  @override
  String get createInvoiceTotalDueLabel => '应付总额';

  @override
  String createInvoiceUpdatedSuccessMessage(String invoiceTypeLabel) {
    return '$invoiceTypeLabel更新成功！';
  }

  @override
  String createInvoiceTotalBelowPaidMessage(String paid) {
    return '新的总额低于已支付的 $paid。请先在“应用付款”中删除付款，或将总额保持在该金额或以上。';
  }

  @override
  String createInvoiceErrorUpdatingMessage(String e) {
    return '更新发票时出错：$e';
  }

  @override
  String createInvoiceCreatedHeadline(String invoiceTypeLabel) {
    return '$invoiceTypeLabel创建成功！';
  }

  @override
  String createInvoiceIdLabel(String invoiceTypeLabel, String invoiceNumber) {
    return '$invoiceTypeLabel 编号：$invoiceNumber';
  }

  @override
  String get createInvoiceViewDetailsLabel => '查看详情';

  @override
  String get createInvoicePreviewPdfLabel => '预览 PDF';

  @override
  String get createInvoicePreviewPdfTooltip => '预览 PDF（快捷键：Ctrl+o）';

  @override
  String get createInvoicePrintPdfLabel => '打印 PDF';

  @override
  String get createInvoicePrintPdfTooltip => '打印 PDF（快捷键：Ctrl+p）';

  @override
  String get actionDismiss => '关闭';

  @override
  String get createInvoiceCreateNewInvoiceButton => '创建新发票（快捷键：Ctrl+q）';

  @override
  String createInvoiceAppBarTitle(String invoiceTypeLabel) {
    return '创建新$invoiceTypeLabel';
  }

  @override
  String get commonLoadingDataMessage => '正在加载数据…';

  @override
  String get createInvoiceAddItemBeforeCreatingMessage => '创建发票前请至少添加一个项目。';

  @override
  String createInvoiceCreatedTitleShort(String invoiceTypeLabel) {
    return '$invoiceTypeLabel已创建';
  }

  @override
  String createInvoiceEditTitle(String invoiceTypeLabel) {
    return '编辑$invoiceTypeLabel';
  }

  @override
  String createInvoiceDuplicateAsTitle(String invoiceTypeLabel) {
    return '复制为$invoiceTypeLabel';
  }

  @override
  String get createInvoiceNewShortLabel => '新建';

  @override
  String get createInvoiceNewInvoiceShortcutLabel => '新发票（快捷键：Ctrl+q）';

  @override
  String get createInvoiceSavingEllipsisLabel => '正在保存…';

  @override
  String get createInvoiceSaveCustomerLabel => '保存客户';

  @override
  String get createInvoiceSelectExistingCustomerButton => '从现有客户中选择';

  @override
  String get createInvoiceRefreshCustomerTooltip => '从已保存客户刷新';

  @override
  String get createInvoiceClearCustomerTooltip => '清除客户选择';

  @override
  String get fieldCustomerNameRequiredLabel => '客户名称 *';

  @override
  String get fieldBusinessNameLabel => '企业名称';

  @override
  String get fieldPhoneLabel => '电话';

  @override
  String get fieldGstinVatLabel => 'GSTIN / 增值税号';

  @override
  String get fieldEmailLabel => '电子邮箱';

  @override
  String get fieldAddressLabel => '地址';

  @override
  String get tooltipEditInLargerView => '在放大视图中编辑';

  @override
  String get createInvoiceChooseCustomerTitle => '选择客户';

  @override
  String get createInvoiceSearchCustomerLabel => '搜索客户';

  @override
  String get createInvoiceNoCustomersFoundMessage => '未找到客户';

  @override
  String createInvoiceDetailsHeading(String invoiceTypeLabel) {
    return '$invoiceTypeLabel详情';
  }

  @override
  String get createInvoiceTypeFieldLabel => '发票类型';

  @override
  String get createInvoiceTypeLockedHelperText => '创建后无法更改类型';

  @override
  String get createInvoiceOrderDateLabel => '订单日期';

  @override
  String get createInvoiceOrderTimeLabel => '订单时间';

  @override
  String get createInvoiceDueDateLabel => '到期日期';

  @override
  String get createInvoiceGstTitleLabel => 'GST 标题';

  @override
  String get createInvoiceTaxTitleLabel => '税务标题';

  @override
  String get gstTitleTaxInvoiceLabel => '税务发票';

  @override
  String get gstTitleBillOfSupplyLabel => '供货单';

  @override
  String get gstTitleInvoiceCumBillLabel => '发票兼供货单';

  @override
  String get gstTitleCashBillLabel => 'Cash Bill';

  @override
  String get gstTitleCreditNoteLabel => '贷项通知单';

  @override
  String get gstTitleDebitNoteLabel => '借项通知单';

  @override
  String get gstTitleRevisedInvoiceLabel => '修订发票';

  @override
  String get createInvoiceSearchProductLabel => '搜索并添加产品或服务（Ctrl+F）';

  @override
  String get createInvoiceCustomItemButton => '自定义项目（Ctrl+M）';

  @override
  String get createInvoiceNoProductsFoundMessage => '未找到产品';

  @override
  String createInvoiceItemAlreadyInProductListMessage(String name) {
    return '“$name”已存在于产品列表中';
  }

  @override
  String createInvoiceProductSavedMessage(String name) {
    return '$name 已保存到产品列表';
  }

  @override
  String get createInvoiceSaveToProductListTooltip => '保存到产品列表';

  @override
  String get tooltipEditItem => '编辑项目';

  @override
  String get tooltipRemoveItem => '移除项目';

  @override
  String get createInvoiceNoItemsAddedMessage => '尚未添加任何项目';

  @override
  String get createInvoiceSearchHintMessage => '在下方搜索或按 Ctrl+F';

  @override
  String get createInvoiceDiscountFieldLabel => '发票折扣';

  @override
  String get discountTypeAmountShortLabel => '金额';

  @override
  String get createInvoiceNotesOptionalLabel => '备注（可选）';

  @override
  String get createInvoiceNotesHint => '付款条款、感谢信息……';

  @override
  String get createInvoiceNotesTitle => '备注';

  @override
  String get createInvoicePrivateNotesLabel => '私人备注（仅您可见）';

  @override
  String get createInvoicePrivateNotesHint => '绝不会打印在发票或收据上';

  @override
  String get invoiceDetailsPrivateNotesTitle => '私人备注';

  @override
  String get invoiceCsvColumnsDialogTitle => '选择 CSV 列';

  @override
  String get invoiceCsvColumnsSelectAll => '全选';

  @override
  String get invoiceCsvColumnsPrivateHint => '仅您可见——分享文件时请取消勾选';

  @override
  String get attachmentsTitle => '附件';

  @override
  String get backupPhotosNote => '数据库备份包含发票照片。JSON 导出仅包含数据——不含照片。';

  @override
  String get pdfSettingsAttachmentLayoutLabel => '附件照片布局';

  @override
  String get pdfSettingsAttachmentLayoutGrid => '网格';

  @override
  String get pdfSettingsAttachmentLayoutList => '列表';

  @override
  String get pdfSettingsAttachmentLayoutHelpText =>
      '客户照片在附件部分的打印方式。列表模式每行显示一张照片及其说明。';

  @override
  String attachmentsTabCustomer(int count, int limit) {
    return '客户 ($count/$limit)';
  }

  @override
  String attachmentsTabPrivate(int count) {
    return '私人 ($count)';
  }

  @override
  String get attachmentsCustomerSubtitle => '显示在发票 PDF 上';

  @override
  String get attachmentsPrivateSubtitle => '仅您可见——绝不会出现在发票上';

  @override
  String get attachmentsEmptyHint => '暂无照片——点击 + 添加';

  @override
  String get attachmentsAddTitle => '添加照片';

  @override
  String get attachmentsAddAsLabel => '添加为';

  @override
  String get attachmentsAddAsCustomer => '客户可见';

  @override
  String get attachmentsAddAsPrivate => '私人';

  @override
  String attachmentsCustomerFullHint(int limit) {
    return '$limit/$limit 已满';
  }

  @override
  String get attachmentsTakePhoto => '拍照';

  @override
  String get attachmentsChooseGallery => '从相册选择';

  @override
  String get attachmentsChooseFiles => '选择文件';

  @override
  String get attachmentsCaptionHint => '添加说明';

  @override
  String get attachmentsMoveToPrivate => '移至私人';

  @override
  String get attachmentsMoveToCustomer => '移至客户';

  @override
  String get attachmentsMoveLeft => '左移';

  @override
  String get attachmentsMoveRight => '右移';

  @override
  String get attachmentsDeleteTitle => '删除这张照片？';

  @override
  String attachmentsLimitReachedMessage(int limit, int skipped) {
    return '客户照片最多 $limit 张——$skipped 张未添加';
  }

  @override
  String get attachmentsDiscardTitle => '放弃附件更改？';

  @override
  String get attachmentsDiscardBody => '在此添加、删除或编辑的照片将会丢失。';

  @override
  String get attachmentsMissingFile => '文件丢失';

  @override
  String attachmentsSaveFailedMessage(String error) {
    return '无法保存附件：$error';
  }

  @override
  String attachmentsSummary(int publicCount, int privateCount) {
    return '客户 $publicCount · 私人 $privateCount';
  }

  @override
  String get attachmentsNone => '无照片';

  @override
  String get attachmentsManage => '管理';

  @override
  String get attachmentsDone => '完成';

  @override
  String attachmentsMenuLabel(int count) {
    return '附件 ($count)';
  }

  @override
  String get createInvoiceHideNumberInPdfLabel => '在 PDF 中隐藏发票编号';

  @override
  String get createInvoiceCustomNumberLabel => '自定义编号（可选）';

  @override
  String get createInvoiceCustomNumberHint => '例如 QUO-2026-014 — 将在 PDF 中显示此编号';

  @override
  String get createInvoiceEnableTaxLabel => '启用税费';

  @override
  String get createInvoiceGlobalRateTooltip => '统一税率';

  @override
  String get createInvoicePerItemRateTooltip => '按项目税率';

  @override
  String get createInvoiceDefaultTaxRateLabel => '默认税率';

  @override
  String get createInvoiceTaxRateFromProductMessage => '使用各产品自身的税率';

  @override
  String get createInvoiceInterStateLabel => 'Interstate supply (IGST)';

  @override
  String get createInvoicePaymentUpiAccountLabel => '收款 UPI 账户';

  @override
  String get commonNoneLabel => '无';

  @override
  String get createInvoiceBankAccountLabel => '银行账户';

  @override
  String get fieldSubtotalLabel => '小计';

  @override
  String get createInvoiceDiscountColonLabel => '折扣：';

  @override
  String get fieldTaxLabel => '税费';

  @override
  String get createInvoiceExtraCostFallbackLabel => '额外费用';

  @override
  String createInvoiceDiscountPercentLabel(String toStringAsFixed) {
    return '发票折扣（$toStringAsFixed%）：';
  }

  @override
  String get createInvoiceInvoiceDiscountColonLabel => '发票折扣：';

  @override
  String get fieldTotalLabel => '合计';

  @override
  String get createInvoicePreviewLabel => '预览';

  @override
  String get createInvoicePreviewTooltip => '预览（快捷键：Ctrl+o）';

  @override
  String get createInvoiceDownloadLabel => '下载';

  @override
  String get createInvoicePrintTooltip => '打印（快捷键：Ctrl+p）';

  @override
  String get fieldUnitOverrideLabel => '单位（覆盖）';

  @override
  String get commonCustomEllipsisLabel => '自定义…';

  @override
  String get fieldCustomUnitLabel => '自定义单位';

  @override
  String get invoiceMgmtMoveToTrashTitle => '移至回收站';

  @override
  String invoiceMgmtMoveToTrashBody(String number) {
    return '将发票 #$number 移至回收站？';
  }

  @override
  String get invoiceMgmtMovedToTrashMessage => '发票已移至回收站。';

  @override
  String invoiceMgmtFailedToLoadMessage(String error) {
    return '加载发票失败：$error';
  }

  @override
  String invoiceMgmtExportToCsvTitle(String type) {
    return '将$type导出为 CSV';
  }

  @override
  String get invoiceMgmtExportAllRecordsLabel => '导出所有记录';

  @override
  String get invoiceMgmtFilterByDateRangeLabel => '或按日期范围筛选：';

  @override
  String get invoiceMgmtFromDateLabel => '起始日期';

  @override
  String get invoiceMgmtToDateLabel => '结束日期';

  @override
  String get invoiceMgmtDateRangeInvalidMessage => '结束日期必须晚于起始日期。';

  @override
  String get actionExport => '导出';

  @override
  String invoiceMgmtExportedRecordsMessage(int count, String path) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '已导出 $count 条记录到：$path',
    );
    return '$_temp0';
  }

  @override
  String invoiceMgmtExportFailedMessage(String error) {
    return '导出失败：$error';
  }

  @override
  String invoiceMgmtBulkMoveToTrashBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '将 $count 张发票移至回收站？',
    );
    return '$_temp0';
  }

  @override
  String invoiceMgmtBulkMovedToTrashMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '已将 $count 张发票移至回收站。',
    );
    return '$_temp0';
  }

  @override
  String invoiceMgmtBulkDeleteFailedMessage(String error) {
    return '批量删除失败：$error';
  }

  @override
  String invoiceMgmtBulkExportedCsvMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '已将 $count 张发票导出为 CSV',
    );
    return '$_temp0';
  }

  @override
  String invoiceMgmtCsvExportFailedMessage(String error) {
    return 'CSV 导出失败：$error';
  }

  @override
  String get invoiceMgmtDownloadPdfsTitle => '下载 PDF';

  @override
  String invoiceMgmtSavePdfsPromptMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '您希望如何保存 $count 个 PDF？',
    );
    return '$_temp0';
  }

  @override
  String get invoiceMgmtSaveToFolderLabel => '保存到文件夹';

  @override
  String get invoiceMgmtSaveAsZipLabel => '保存为 ZIP';

  @override
  String get invoiceMgmtChooseFolderDialogTitle => '选择保存 PDF 的文件夹';

  @override
  String get invoiceMgmtSaveZipDialogTitle => '保存 ZIP 文件';

  @override
  String get invoiceMgmtCreatingZipLabel => '正在创建 ZIP';

  @override
  String get invoiceMgmtGeneratingPdfsLabel => '正在生成 PDF';

  @override
  String invoiceMgmtProcessingPdfsMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '正在处理 $count 个 PDF...',
    );
    return '$_temp0';
  }

  @override
  String invoiceMgmtSavedToMessage(String path) {
    return '已保存到：$path';
  }

  @override
  String invoiceMgmtPdfExportFailedMessage(String error) {
    return 'PDF 导出失败：$error';
  }

  @override
  String get invoiceMgmtDownloadByFilterTitle => '按筛选条件下载 PDF';

  @override
  String get invoiceMgmtByDateLabel => '按日期';

  @override
  String get invoiceMgmtByInvoiceNumberLabel => '按发票编号';

  @override
  String get invoiceMgmtFromInvoiceNumberLabel => '起始发票 #';

  @override
  String get invoiceMgmtToInvoiceNumberLabel => '结束发票 #';

  @override
  String get invoiceMgmtCheckCountLabel => '查看数量';

  @override
  String invoiceMgmtInvoicesExceedLimitMessage(int count, int limit) {
    return '$count 张发票 — 超出 $limit 的限制';
  }

  @override
  String invoiceMgmtInvoicesMatchMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 张发票匹配',
    );
    return '$_temp0';
  }

  @override
  String invoiceMgmtMaxPdfsPerDownloadMessage(int limit) {
    return '每次下载最多 $limit 个 PDF。请缩小筛选范围。';
  }

  @override
  String get invoiceMgmtNoInvoicesForFilterMessage => '未找到符合所选筛选条件的发票。';

  @override
  String invoiceMgmtFilterExceedsLimitMessage(int count, int limit) {
    return '筛选结果为 $count 张发票 — 最多为 $limit 张。';
  }

  @override
  String get invoiceMgmtFilterInvoicesTitle => '筛选发票';

  @override
  String get invoiceMgmtHideFullyPaidLabel => '隐藏已全额付款的发票';

  @override
  String get invoiceMgmtHideDeclinedLabel => '隐藏已拒绝的发票';

  @override
  String get invoiceMgmtPaymentStatusLabel => '付款状态';

  @override
  String get invoiceMgmtDueDateLabel => '到期日';

  @override
  String get invoiceMgmtInvoiceDateRangeLabel => '发票日期范围';

  @override
  String get invoiceMgmtInvoiceNumberRangeLabel => '发票编号范围';

  @override
  String get invoiceMgmtFromHashLabel => '起始 #';

  @override
  String get invoiceMgmtToHashLabel => '结束 #';

  @override
  String get actionReset => '重置';

  @override
  String get actionApply => '应用';

  @override
  String get invoiceMgmtSortByTitle => '排序方式';

  @override
  String get invoiceMgmtSearchHintMessage => '按发票编号或客户名称搜索…';

  @override
  String get invoiceMgmtFilterLabel => '筛选';

  @override
  String get invoiceMgmtSortLabel => '排序';

  @override
  String invoiceMgmtTotalPageStatusLabel(int total, int page, int totalPages) {
    return '总计：$total   ·   第 $page/$totalPages 页';
  }

  @override
  String invoiceMgmtSelectedCountLabel(int count) {
    return '已选择 $count 项';
  }

  @override
  String get invoiceMgmtDeselectLabel => '取消选择';

  @override
  String get invoiceMgmtSelectPageLabel => '选择本页';

  @override
  String get invoiceMgmtMarkPaidLabel => '标记为已付款';

  @override
  String get invoiceMgmtCsvLabel => 'CSV';

  @override
  String get invoiceMgmtPdfsLabel => 'PDF';

  @override
  String get invoiceMgmtTrashLabel => '回收站';

  @override
  String get actionApplyPayment => '应用付款';

  @override
  String get invoiceMgmtMoreActionsTooltip => '更多操作';

  @override
  String get invoiceMgmtColSlNo => '序号';

  @override
  String get invoiceMgmtColInvoiceCustomer => '发票 / 客户';

  @override
  String get invoiceMgmtColTitle => '标题';

  @override
  String get invoiceMgmtColDate => '日期';

  @override
  String get invoiceMgmtColItems => '项目';

  @override
  String get invoiceMgmtColStatus => '状态';

  @override
  String get invoiceMgmtColOutstanding => '未结余额';

  @override
  String get invoiceMgmtColActions => '操作';

  @override
  String get invoiceMgmtRowsPerPageLabel => '每页行数：';

  @override
  String get actionPrevious => '上一页';

  @override
  String invoiceMgmtPageOfLabel(int page, int totalPages) {
    return '第 $page 页，共 $totalPages 页';
  }

  @override
  String invoiceMgmtNoResultsForQueryMessage(String query) {
    return '未找到“$query”的结果';
  }

  @override
  String invoiceMgmtNoFilteredTypeFoundMessage(String type) {
    return '未找到$type';
  }

  @override
  String invoiceMgmtCreateFirstTypeMessage(String type) {
    return '创建您的第一个$type以在此处查看';
  }

  @override
  String get invoiceMgmtTryAdjustingFiltersMessage => '请尝试调整搜索或筛选条件';

  @override
  String get invoiceMgmtDownloadByRangeTooltip => '按日期或发票范围下载 PDF';

  @override
  String get invoiceMgmtExportAllCsvTooltip => '全部导出为 CSV';

  @override
  String get invoiceMgmtDownloadByRangeMenuLabel => '按范围下载 PDF';

  @override
  String invoiceMgmtManagementTitle(String type) {
    return '$type管理';
  }

  @override
  String invoiceMgmtNewDocumentButton(String type) {
    return '新建$type';
  }

  @override
  String get invoiceMgmtConvertToInvoiceAction => '转换为发票';

  @override
  String get invoiceMgmtConvertAgainTitle => '再次转换？';

  @override
  String invoiceMgmtConvertAgainBody(String number) {
    return '报价单 $number 已转换为发票。要从它再创建一张发票吗？';
  }

  @override
  String get invoiceMgmtMarkAsSent => '标记为已发送';

  @override
  String get invoiceMgmtMarkAsAccepted => '标记为已接受';

  @override
  String get invoiceMgmtMarkAsDeclined => '标记为已拒绝';

  @override
  String get quotationStatusDraft => '草稿';

  @override
  String get quotationStatusSent => '已发送';

  @override
  String get quotationStatusAccepted => '已接受';

  @override
  String get quotationStatusDeclined => '已拒绝';

  @override
  String get quotationStatusConverted => '已转换';

  @override
  String get invoiceMgmtDeclineInvoiceTitle => '取消 / 作废此笔销售？';

  @override
  String invoiceMgmtDeclineInvoiceBody(String number) {
    return '#$number 将被标记为已拒绝。它仍保留在列表中，但不再计入报表或余额。此操作无法撤销。';
  }

  @override
  String invoiceMgmtDeclineHasPaymentsMessage(String number) {
    return '发票 #$number 已有付款记录。拒绝前请先在“应用付款”中删除这些付款。';
  }

  @override
  String get invoiceMgmtDeclinedSuccessMessage => '销售已作废，库存已归还。';

  @override
  String get invoiceStatusDeclinedBadge => '已拒绝';

  @override
  String get createInvoiceConvertTitle => '转换为发票';

  @override
  String createInvoiceConvertedSuccessMessage(String invoiceNumber) {
    return '已转换为发票 #$invoiceNumber';
  }

  @override
  String get createInvoiceTrashQuotationAction => '删除报价';

  @override
  String get createInvoiceQuotationTrashedMessage => '报价单已移至回收站';

  @override
  String get invoiceMgmtOverdueBadge => '已逾期';

  @override
  String get invoiceMgmtTodayBadge => '今天';

  @override
  String get invoiceMgmtTrashIsEmptyLabel => '回收站为空';

  @override
  String get actionRestore => '恢复';

  @override
  String get invoiceMgmtPermanentlyDeleteTitle => '永久删除';

  @override
  String invoiceMgmtPermanentlyDeleteBody(String number) {
    return '永久删除发票 #$number？此操作无法撤销。';
  }

  @override
  String get invoiceMgmtInvoiceRestoredMessage => '发票已恢复。';

  @override
  String get invoiceMgmtAnyDateLabel => '任意';

  @override
  String get invoiceMgmtStatusAllLabel => '全部';

  @override
  String get invoiceMgmtDueAllLabel => '所有到期';

  @override
  String get invoiceMgmtDueTodayLabel => '今日到期';

  @override
  String get invoiceMgmtDueWeekLabel => '本周到期';

  @override
  String get invoiceMgmtDueMonthLabel => '本月到期';

  @override
  String get invoiceMgmtSortRecentlyAdded => '最近添加';

  @override
  String get invoiceMgmtSortOldestAdded => '最早添加';

  @override
  String get invoiceMgmtSortDateNewest => '发票日期（最新优先）';

  @override
  String get invoiceMgmtSortDateOldest => '发票日期（最早优先）';

  @override
  String get invoiceMgmtSortCustomerAZ => '客户名称 (A–Z)';

  @override
  String get invoiceMgmtSortCustomerZA => '客户名称 (Z–A)';

  @override
  String get invoiceMgmtMarkAsPaidTitle => '标记为已付款';

  @override
  String invoiceMgmtMarkAsPaidBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '将 $count 张发票标记为已全额付款？',
    );
    return '$_temp0';
  }

  @override
  String invoiceMgmtAlreadyPaidNoteMessage(int count) {
    return '\n（$count 张已付款 — 将被跳过）';
  }

  @override
  String get invoiceMgmtAllAlreadyPaidMessage => '所选发票均已全额付款。';

  @override
  String invoiceMgmtMarkedAsPaidMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 张发票已标记为已付款。',
    );
    return '$_temp0';
  }

  @override
  String invoiceMgmtMarkAsPaidFailedMessage(String error) {
    return '标记为已付款失败：$error';
  }

  @override
  String get fieldNameLabel => '姓名';

  @override
  String get customerMgmtEditCustomerTitle => '编辑客户';

  @override
  String get customerMgmtViewCustomerTitle => '查看客户';

  @override
  String fieldTaxVatNumberLabel(String taxWord) {
    return '$taxWord / 增值税号';
  }

  @override
  String get customerMgmtUpdatedMessage => '客户更新成功！';

  @override
  String fieldRequiredMessage(String field) {
    return '请输入$field';
  }

  @override
  String get customerMgmtConfirmDeleteTitle => '确认删除';

  @override
  String customerMgmtDeleteConfirmBody(String name) {
    return '确定要删除“$name”吗？';
  }

  @override
  String get customerMgmtDeletedMessage => '客户删除成功！';

  @override
  String get customerMgmtSaveSampleCsvDialogTitle => '保存示例 CSV';

  @override
  String get customerMgmtSampleSavedMessage => '示例 CSV 保存成功！';

  @override
  String customerMgmtErrorSavingSampleMessage(String error) {
    return '保存示例时出错：$error';
  }

  @override
  String get customerMgmtImportCsvDialogTitle => '从 CSV 导入客户';

  @override
  String get customerMgmtCsvFormatInstructionMessage =>
      '您的 CSV 文件必须使用以下列标题（拼写须准确，顺序不限）：';

  @override
  String get customerMgmtCsvColColumnHeader => '列';

  @override
  String get customerMgmtCsvColRequiredHeader => '必填';

  @override
  String get customerMgmtCsvColDescriptionHeader => '说明';

  @override
  String get commonYesLabel => '是';

  @override
  String get commonNoLabel => '否';

  @override
  String get customerMgmtCsvDescName => '客户全名';

  @override
  String get customerMgmtCsvDescEmail => '电子邮件地址';

  @override
  String get customerMgmtCsvDescPhone => '电话号码';

  @override
  String get customerMgmtCsvDescAddress => '详细地址';

  @override
  String get customerMgmtCsvDescBusinessName => '公司 / 企业名称';

  @override
  String get customerMgmtCsvDescTaxNumber => '税号 / 增值税号 / GSTIN';

  @override
  String get customerMgmtCsvDescStateCode =>
      'GST state code, e.g. 33 or 33-Tamil Nadu (used when there is no GSTIN)';

  @override
  String customerMgmtCsvMaxRowsNote(int max) {
    return '每次导入最多 $max 行。';
  }

  @override
  String get customerMgmtCsvDuplicatesNote =>
      '系统会通过电子邮件或电话检测重复项，并要求您选择覆盖或跳过每一项。';

  @override
  String get customerMgmtCsvMissingNameNote => '缺少姓名的行将被跳过，并在最后报告。';

  @override
  String get customerMgmtCsvEncodingNote => '建议使用 UTF-8 编码。Excel 的 BOM 会自动处理。';

  @override
  String get customerMgmtDownloadSampleCsvButton => '下载示例 CSV';

  @override
  String get customerMgmtChooseFileButton => '选择文件';

  @override
  String get customerMgmtSelectCsvDialogTitle => '选择客户 CSV';

  @override
  String get customerMgmtCsvEmptyMessage => 'CSV 文件为空。';

  @override
  String get customerMgmtCsvMissingNameColumnMessage => 'CSV 缺少必需的列：“name”';

  @override
  String customerMgmtUnknownColumnMessage(String col, String expected) {
    return '未知列“$col”。应为：$expected';
  }

  @override
  String customerMgmtCsvTooManyRowsMessage(int count, int max) {
    return 'CSV 有 $count 行，超出上限 $max 行，请拆分文件。';
  }

  @override
  String get customerMgmtImportingTitle => '正在导入客户';

  @override
  String customerMgmtValidatingRowsMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '正在检查重复项并验证 $count 行...',
      one: '正在检查重复项并验证 1 行...',
    );
    return '$_temp0';
  }

  @override
  String customerMgmtRowMissingNameMessage(int n) {
    return '第 $n 行：缺少姓名 — 已跳过';
  }

  @override
  String customerMgmtRowDuplicateInFileMessage(int n, int first) {
    return 'Row $n: same as row $first in this file — skipped';
  }

  @override
  String customerMgmtCsvReadErrorMessage(String error) {
    return '读取 CSV 时出错：$error';
  }

  @override
  String get customerMgmtImportPreviewTitle => '导入预览';

  @override
  String customerMgmtNewCountChip(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 个新增',
    );
    return '$_temp0';
  }

  @override
  String customerMgmtDuplicatesCountChip(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 个重复',
    );
    return '$_temp0';
  }

  @override
  String customerMgmtErrorsCountChip(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 个错误',
    );
    return '$_temp0';
  }

  @override
  String get customerMgmtDuplicatesMatchedLabel => '重复项（按电子邮件或电话匹配）：';

  @override
  String get customerMgmtOverwriteAllButton => '全部覆盖';

  @override
  String get customerMgmtSkipAllButton => '全部跳过';

  @override
  String get customerMgmtOverwriteLabel => '覆盖';

  @override
  String get customerMgmtSkippedRowsLabel => '已跳过的行（错误）：';

  @override
  String customerMgmtErrorBulletLabel(String error) {
    return '• $error';
  }

  @override
  String customerMgmtWillImportMessage(int total) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '将导入 $total 个客户。',
    );
    return '$_temp0';
  }

  @override
  String customerMgmtImportCountButton(int total) {
    return '导入 $total 个';
  }

  @override
  String get customerMgmtDeleteAllTitle => '删除所有客户';

  @override
  String get customerMgmtNoCustomersToDeleteMessage => '没有可删除的客户。';

  @override
  String customerMgmtDeleteAllBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '这将永久删除全部 $count 个客户。现有发票不受影响。此操作无法撤销。',
    );
    return '$_temp0';
  }

  @override
  String get customerMgmtDeleteAllButton => '全部删除';

  @override
  String get customerMgmtAllDeletedMessage => '所有客户已删除。';

  @override
  String customerMgmtDeleteAllErrorMessage(String error) {
    return '删除客户时出错：$error';
  }

  @override
  String get customerMgmtSaveCsvDialogTitle => '保存客户 CSV';

  @override
  String get customerMgmtCsvExportedMessage => 'CSV 导出成功！';

  @override
  String customerMgmtCsvExportErrorMessage(String error) {
    return '导出 CSV 时出错：$error';
  }

  @override
  String get customerMgmtSavePdfDialogTitle => '保存客户 PDF';

  @override
  String get customerMgmtPdfExportedMessage => 'PDF 导出成功！';

  @override
  String customerMgmtPdfExportErrorMessage(String error) {
    return '导出 PDF 时出错：$error';
  }

  @override
  String get customerMgmtTotalCustomersLabel => '客户总数';

  @override
  String get customerMgmtAllCustomersSubtitle => '所有客户';

  @override
  String get customerMgmtBusinessesLabel => '企业';

  @override
  String get customerMgmtRegisteredBusinessesSubtitle => '已注册企业';

  @override
  String get customerMgmtIndividualsLabel => '个人';

  @override
  String get customerMgmtIndividualCustomersSubtitle => '个人客户';

  @override
  String customerMgmtTaxRegisteredLabel(String taxWord) {
    return '已$taxWord注册';
  }

  @override
  String customerMgmtWithTaxNumberSubtitle(String taxWord) {
    return '含$taxWord号';
  }

  @override
  String customerMgmtWithoutTaxLabel(String taxWord) {
    return '无$taxWord';
  }

  @override
  String get customerMgmtTitle => '客户管理';

  @override
  String get customerMgmtSubtitle => '管理您的客户及联系方式';

  @override
  String get actionImport => '导入';

  @override
  String get customerMgmtExportPdfMenuLabel => '导出 PDF';

  @override
  String get customerMgmtNewCustomerButton => '新建客户';

  @override
  String get customerMgmtSortNameAZ => '姓名 A-Z';

  @override
  String get customerMgmtSortNameZA => '姓名 Z-A';

  @override
  String get customerMgmtSortIdOldest => 'ID（最早优先）';

  @override
  String get customerMgmtSortIdNewest => 'ID（最新优先）';

  @override
  String get customerMgmtSortOutstandingHighLow => '未结余额（从高到低）';

  @override
  String get customerMgmtSortOutstandingLowHigh => '未结余额（从低到高）';

  @override
  String get customerMgmtWithOutstandingLabel => '有未结余额';

  @override
  String customerMgmtSearchHint(String taxWord) {
    return '按姓名、企业、电话、$taxWord、邮箱搜索客户…';
  }

  @override
  String customerMgmtAllTaxStatusesLabel(String taxWord) {
    return '所有$taxWord状态';
  }

  @override
  String customerMgmtTaxRegisteredLowerLabel(String taxWord) {
    return '已$taxWord注册';
  }

  @override
  String customerMgmtSortWithLabel(String label) {
    return '排序：$label';
  }

  @override
  String get customerMgmtColumnsLabel => '列';

  @override
  String customerMgmtTaxVatNoColumnLabel(String taxWord) {
    return '$taxWord / 增值税号';
  }

  @override
  String get customerMgmtHideStatCardsTooltip => '隐藏统计卡片';

  @override
  String get customerMgmtShowStatCardsTooltip => '显示统计卡片';

  @override
  String customerMgmtTabChipLabel(String label, int count) {
    return '$label（$count）';
  }

  @override
  String get customerMgmtColSlNo => '序号';

  @override
  String get customerMgmtColNameBusiness => '姓名 / 企业';

  @override
  String get customerMgmtColPhone => '电话';

  @override
  String get customerMgmtColEmail => '邮箱';

  @override
  String customerMgmtColTaxVatNo(String taxWord) {
    return '$taxWord / 增值税号';
  }

  @override
  String get customerMgmtColAddress => '地址';

  @override
  String get customerMgmtColActions => '操作';

  @override
  String get customerMgmtViewStatementTooltip => '查看对账单（在报表中）';

  @override
  String customerMgmtShowingRangeLabel(int from, int to, int total) {
    return '显示第 $from 至 $to 条，共 $total 位客户';
  }

  @override
  String get customerMgmtRowsPerPageLabel => '每页行数';

  @override
  String customerMgmtOfTotalPagesLabel(int totalPages) {
    return '共 $totalPages 页';
  }

  @override
  String get customerMgmtAddAnotherLabel => '保存后继续添加';

  @override
  String get customerMgmtSaveCustomerButton => '保存客户';

  @override
  String get customerMgmtAddFirstCustomerSubtitle => '添加您的第一位客户以开始使用';

  @override
  String get customerMgmtTryAdjustingSearchSubtitle => '请尝试调整您的搜索条件';

  @override
  String customerMgmtLoadErrorMessage(String error) {
    return '加载客户时出错：$error';
  }

  @override
  String get customerMgmtAddedMessage => '客户添加成功！';

  @override
  String customerMgmtSaveErrorMessage(String error) {
    return '保存客户时出错：$error';
  }

  @override
  String customerMgmtImportedMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '成功导入 $count 位客户！',
    );
    return '$_temp0';
  }

  @override
  String customerMgmtImportErrorMessage(String error) {
    return '导入错误：$error';
  }

  @override
  String get taxWordGst => 'GST';

  @override
  String get taxWordTax => '税';

  @override
  String get commonMoreLabel => '更多';

  @override
  String get productMgmtSellingAtLossTitle => '亏本销售';

  @override
  String productMgmtSellingAtLossMessage(String purchase, String sale) {
    return '采购价（$purchase）高于销售价（$sale）。仍要保存吗？';
  }

  @override
  String get actionSaveAnyway => '仍然保存';

  @override
  String get productMgmtAdvancedInformationLabel => '高级信息';

  @override
  String get productMgmtStorageLocationLabel => '存储位置';

  @override
  String get productMgmtContainerNumberLabel => '容器编号';

  @override
  String get productMgmtBatchNumberLabel => '批次号';

  @override
  String get productMgmtExpiryDateLabel => '有效期至';

  @override
  String get productMgmtManufactureDateLabel => '生产日期';

  @override
  String get productMgmtManufactureNameLabel => 'Manufacturer Name';

  @override
  String get productMgmtSupplierNameLabel => '供应商名称';

  @override
  String get productMgmtSkuCodeLabel => 'SKU 代码';

  @override
  String get productMgmtNotesLabel => '备注';

  @override
  String get productMgmtMrpLabel => '建议零售价';

  @override
  String get fieldEnterValidPriceMessage => '请输入有效价格';

  @override
  String get fieldEnterValidStockMessage => '请输入有效库存';

  @override
  String get fieldTaxRangeMessage => '税率必须在 0-100 之间';

  @override
  String get productMgmtImportProductsCsvTitle => '从 CSV 导入产品';

  @override
  String get productMgmtCsvDescName => '产品名称';

  @override
  String get productMgmtCsvDescPrice => '单价（数字）';

  @override
  String get productMgmtCsvDescHsnCode => 'HSN / SAC 代码';

  @override
  String get productMgmtCsvDescDescription => '简短描述';

  @override
  String get productMgmtCsvDescTaxRate => '税率 %（0–100），默认 0';

  @override
  String get productMgmtCsvDescStock => '库存数量，默认 0';

  @override
  String get productMgmtCsvDescType => '“product”或“service”，默认 product';

  @override
  String get productMgmtCsvDescDefaultDiscount => '固定折扣金额（货币），默认 0';

  @override
  String get productMgmtCsvDescPurchasePrice => '成本价（数字），默认 0';

  @override
  String get productMgmtCsvDescAliasName => '用于 PDF 的本地语言显示名称';

  @override
  String get productMgmtCsvDescUnit => '计量单位（如 kg、bag、pcs），默认 pcs';

  @override
  String get productMgmtCsvDescUnlimitedStock => '1/true 表示无限库存，默认 0';

  @override
  String get productMgmtCsvDescPriceIncludesTax => '1/true 表示价格已含税，默认 0';

  @override
  String get productMgmtCsvDescLowStockLimit => '该产品的低库存阈值，留空 = 默认 10';

  @override
  String get productMgmtCsvDescUqc =>
      'GST unit code (UQC), e.g. PCS, KGS; NA for services';

  @override
  String get productMgmtCsvDescGstCategory =>
      '0% tax only: blank = nil-rated, exempt, or non_gst';

  @override
  String get productMgmtCsvDescStorageLocation => '仓库/货架位置';

  @override
  String get productMgmtCsvDescContainerNumber => '容器/箱号';

  @override
  String get productMgmtCsvDescBatchNumber => '批次号';

  @override
  String get productMgmtCsvDescExpiryDate => '有效期';

  @override
  String get productMgmtCsvDescManufactureDate => '生产日期';

  @override
  String get productMgmtCsvDescManufactureName => 'Manufacturer name';

  @override
  String get productMgmtCsvDescSupplierName => '供应商名称';

  @override
  String get productMgmtCsvDescSkuCode => 'SKU 代码';

  @override
  String get productMgmtCsvDescNotes => '自由文本备注';

  @override
  String get productMgmtCsvDescMrp => '建议零售价（数字），留空 = 无';

  @override
  String get productMgmtCsvDuplicateNote =>
      '系统按产品名称（不区分大小写）检测重复项。将逐一询问是否覆盖或跳过。';

  @override
  String get productMgmtCsvMissingRequiredNote => '缺少名称或价格的行将被跳过并报告。';

  @override
  String get productMgmtSelectCsvDialogTitle => '选择产品 CSV';

  @override
  String get productMgmtCsvMissingPriceColumnMessage => 'CSV 缺少必需列：“price”';

  @override
  String productMgmtRowInvalidPriceMessage(int n, String price) {
    return '第 $n 行：价格无效“$price”— 已跳过';
  }

  @override
  String productMgmtRowValueTooLargeMessage(
      int n, String column, String value) {
    return '第 $n 行：$column“$value”过大（最多 10 位数字）— 已跳过';
  }

  @override
  String get productMgmtImportingTitle => '正在导入产品';

  @override
  String get productMgmtDuplicatesMatchedByNameLabel => '重复项（按名称匹配）：';

  @override
  String productMgmtWillImportMessage(int total) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '将导入 $total 个产品。',
      one: '将导入 1 个产品。',
    );
    return '$_temp0';
  }

  @override
  String get productMgmtNoProductsToDeleteMessage => '没有可删除的产品。';

  @override
  String get productMgmtDeleteAllTitle => '删除所有产品';

  @override
  String productMgmtDeleteAllBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '这将永久删除全部 $count 个产品。现有发票不受影响。此操作无法撤销。',
      one: '这将永久删除全部 1 个产品。现有发票不受影响。此操作无法撤销。',
    );
    return '$_temp0';
  }

  @override
  String get productMgmtAllDeletedMessage => '已删除所有产品。';

  @override
  String productMgmtDeleteAllErrorMessage(String error) {
    return '删除产品时出错：$error';
  }

  @override
  String get productMgmtSaveProductsCsvDialogTitle => '保存产品 CSV';

  @override
  String get productMgmtExportToPdfTitle => '导出为 PDF';

  @override
  String productMgmtExportPdfChoiceMessage(int pageSize, int allCount) {
    return '导出当前页面（$pageSize 个产品）还是全部 $allCount 个产品？';
  }

  @override
  String get productMgmtCurrentPageLabel => '当前页面';

  @override
  String get productMgmtAllProductsLabel => '所有产品';

  @override
  String get productMgmtSaveProductsPdfDialogTitle => '保存产品 PDF';

  @override
  String get productMgmtTitle => '产品管理';

  @override
  String get productMgmtSubtitle => '管理您的产品和服务';

  @override
  String get productMgmtNewProductButton => '新产品';

  @override
  String get productMgmtSearchHint => '按名称、别名、HSN/SAC、SKU 搜索产品…';

  @override
  String get productMgmtFilterByStockStatusTooltip => '按库存状态筛选';

  @override
  String get productMgmtAllStockLevelsLabel => '所有库存水平';

  @override
  String get productMgmtLowStockLabel => '库存不足';

  @override
  String get productMgmtLowStockTabLabel => '库存不足';

  @override
  String get productMgmtOutOfStockLabel => '缺货';

  @override
  String get productMgmtOutOfStockTabLabel => '缺货';

  @override
  String get productMgmtExpiredLabel => '已过期';

  @override
  String get productMgmtSortPriceLowHigh => '价格从低到高';

  @override
  String get productMgmtSortPriceHighLow => '价格从高到低';

  @override
  String get productMgmtSortStockLowHigh => '库存从低到高';

  @override
  String get productMgmtSortStockHighLow => '库存从高到低';

  @override
  String get productMgmtServicesTabLabel => '服务';

  @override
  String get productMgmtColSlNo => '序号';

  @override
  String get productMgmtColNameAlias => '名称/别名';

  @override
  String get productMgmtColHsnSac => 'HSN / SAC';

  @override
  String get productMgmtColPrice => '价格';

  @override
  String get productMgmtColPurchase => '采购';

  @override
  String get productMgmtColStock => '库存';

  @override
  String get productMgmtColTaxPercent => '税率 %';

  @override
  String get productMgmtColExpiryDate => '有效期';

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
    return '显示第 $from 至 $to 项，共 $total 个产品';
  }

  @override
  String get productMgmtAddFirstProductSubtitle => '添加您的第一个产品以开始使用';

  @override
  String get productMgmtColumnsBannerTitle => '新功能：自定义产品字段';

  @override
  String get productMgmtColumnsBannerSubtitle =>
      '选择要显示的字段，简化产品目录。设置 > 自定义产品详情。';

  @override
  String get productMgmtConfigureAction => '配置';

  @override
  String get customerMgmtDetailsBannerTitle => 'New: Customize customer fields';

  @override
  String get customerMgmtDetailsBannerSubtitle =>
      'Add shipping address, date of birth, age, gender or your own fields. Settings > Customer Details.';

  @override
  String productMgmtAddNewItemTitle(String type) {
    return '添加新$type';
  }

  @override
  String get productMgmtEnterProductDetailsSubtitle => '输入产品详情';

  @override
  String get productMgmtSaveProductButton => '保存产品';

  @override
  String get productMgmtAliasNameLabel => '别名（用于发票 PDF）';

  @override
  String get productMgmtAliasHelperText => '仅用于 PDF 发票的可选本地语言显示名称。';

  @override
  String get productMgmtDescriptionLabel => '描述';

  @override
  String get productMgmtHsnSacLabel => 'HSN/SAC';

  @override
  String get productMgmtSalePriceLabel => '销售价';

  @override
  String get productMgmtPurchasePriceLabel => '采购价';

  @override
  String get productMgmtDefaultDiscountLabel => '默认折扣';

  @override
  String get productMgmtTaxPercentLabel => '税率 (%)';

  @override
  String get productMgmtPerItemTaxModeOnlyLabel => '仅限逐项税模式';

  @override
  String get productMgmtSectionGeneral => '常规';

  @override
  String get productMgmtSectionPricing => '定价';

  @override
  String get productMgmtSectionInventory => '库存';

  @override
  String get productMgmtUnlimitedStockLabel => '无限库存';

  @override
  String get productMgmtTrackInfiniteStockSubtitle => '为此产品跟踪无限库存';

  @override
  String get productMgmtLowStockLimitLabel => '低库存阈值';

  @override
  String get productMgmtLowStockLimitHelper =>
      '库存小于或等于此数量时显示在低库存中。留空则使用默认值（10）。';

  @override
  String get productMgmtTipEnableCustomFieldsMessage =>
      '提示：在“列”中启用自定义字段以添加更多详情。';

  @override
  String get productMgmtEditProductTitle => '编辑产品';

  @override
  String get productMgmtViewProductTitle => '查看产品';

  @override
  String get productMgmtUpdateProductDetailsSubtitle => '更新产品详情';

  @override
  String get productMgmtProductDetailsSubtitle => '产品详情';

  @override
  String get productMgmtUpdatedMessage => '产品/服务更新成功！';

  @override
  String get productMgmtDeleteProductButton => '删除产品';

  @override
  String get productMgmtSaveChangesButton => '保存更改';

  @override
  String get fieldUnitLabel => '单位';

  @override
  String get productMgmtAddedMessage => '产品添加成功！';

  @override
  String productMgmtAddErrorMessage(String error) {
    return '添加产品时出错：$error';
  }

  @override
  String productMgmtLoadErrorMessage(String error) {
    return '加载产品时出错：$error';
  }

  @override
  String get productMgmtDeletedMessage => '产品删除成功！';

  @override
  String productMgmtImportedMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '已成功导入 $count 个产品！',
      one: '已成功导入 1 个产品！',
    );
    return '$_temp0';
  }

  @override
  String get productMgmtTotalItemsSubtitle => '总项目数';

  @override
  String get productMgmtTangibleProductsSubtitle => '实体产品';

  @override
  String get productMgmtNonTangibleServicesSubtitle => '非实体服务';

  @override
  String get productMgmtNeedAttentionSubtitle => '需要关注';

  @override
  String get productMgmtProductNameLabel => '产品名称';

  @override
  String get productMgmtPriceLabel => '价格';

  @override
  String get actionClear => '清除';

  @override
  String get reportsAboutConversionRateTitle => '关于转化率';

  @override
  String reportsAgedReceivablesTitle(int count) {
    return '账龄应收账款（$count）';
  }

  @override
  String get reportsAllCurrenciesLabel => '所有货币';

  @override
  String get reportsArAgingSummaryTitle => '应收账款账龄摘要';

  @override
  String get reportsAvgInvoiceValueLabel => '平均发票金额';

  @override
  String get reportsBalanceColumnLabel => '余额';

  @override
  String get reportsBilledLabel => '已开票';

  @override
  String get reportsBucket0to30Label => '0–30 天';

  @override
  String get reportsBucket31to60Label => '31–60 天';

  @override
  String get reportsBucket61to90Label => '61–90 天';

  @override
  String get reportsBucket90PlusLabel => '90天以上';

  @override
  String get reportsBucketLabel => '分组';

  @override
  String get reportsClosingLabel => '期末余额';

  @override
  String get reportsCogsColumnLabel => '销售成本';

  @override
  String get reportsConversionRateExplanationBody =>
      '转化率 = 已创建发票 ÷ 已开具报价单 × 100。\n转化率超过100%表示在所选期间内开出的发票多于报价单（当发票不经过报价单直接创建时很常见）。\n\n注意：这是period级别的比率，不是逐个报价单到发票的追踪。';

  @override
  String get reportsConversionRateLabel => '转化率';

  @override
  String get reportsCreditColumnLabel => '贷方';

  @override
  String get reportsCurrencySectionLabel => '货币';

  @override
  String get reportsCurrentBucketLabel => '当前';

  @override
  String reportsCurrentSelectedCurrencyLabel(String currency) {
    return '当前选择的货币（$currency）';
  }

  @override
  String get reportsCustomRangeLabel => '自定义范围';

  @override
  String get reportsDailySalesProfitTitle => '每日销售与利润';

  @override
  String reportsDaysCountLabel(int d) {
    return '$d 天';
  }

  @override
  String get reportsDaysOverdueLabel => '逾期天数';

  @override
  String get reportsDebitColumnLabel => '借方';

  @override
  String get reportsDiscountGivenColumnLabel => '已给折扣';

  @override
  String get reportsExportCsvLabel => '导出 CSV';

  @override
  String reportsFilteredToDateLabel(String date) {
    return '已筛选至 $date';
  }

  @override
  String reportsInvoiceCountInPeriodLabel(int count, String scope) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '此期间 $countString 张发票 · $scope',
    );
    return '$_temp0';
  }

  @override
  String get reportsInvoiceIdLabel => '发票编号';

  @override
  String get reportsInvoicedLabel => '已开票';

  @override
  String get reportsInvoicesColumnLabel => '发票';

  @override
  String get reportsInvoicesInPeriodLabel => '期间内发票';

  @override
  String reportsLabelWithCountLabel(String label, int count) {
    return '$label（$count）';
  }

  @override
  String get reportsMarginColumnLabel => '利润率';

  @override
  String get reportsMaxRangeOneYearMessage => '最大范围为1年。结束日期已被限制。';

  @override
  String get reportsMaxRangeThirtyOneDaysMessage => '最大范围为31天。结束日期已被限制。';

  @override
  String reportsMissingCostBannerMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '此期间售出的 $count 件商品未设置采购价 — 在为该产品添加采购价之前，这些商品的利润/利润率将被低估。',
    );
    return '$_temp0';
  }

  @override
  String get reportsMonthYearLabel => '月份和年份';

  @override
  String get reportsMonthlyRevenueTrendTitle => '月度收入趋势';

  @override
  String get reportsMonthlyBreakdownTitle => '月度明细';

  @override
  String get reportsMonthColumnLabel => '月份';

  @override
  String get reportsTotalRowLabel => '合计';

  @override
  String get reportsNavDailyReportLabel => '每日报告';

  @override
  String get reportsNavWrittenOffLabel => '已核销';

  @override
  String get reportsWrittenOffHint => '坏账 / 无法收回的余额，按核销日期。不计入已收款。';

  @override
  String get reportsWrittenOffEmptyMessage => '此期间没有核销';

  @override
  String get reportsWrittenOffDateLabel => '核销日期';

  @override
  String get reportsNavCollectionsLabel => '收款';

  @override
  String get reportsCollectionsTitle => '每日收款';

  @override
  String get reportsCollectionsHint => '付款按收到当天计入，即使是较早的账单。点按某一天查看当天的付款。';

  @override
  String get reportsCollectionsReceivedLabel => '已收';

  @override
  String get reportsCollectionsRefundsLabel => '退款';

  @override
  String get reportsCollectionsNetLabel => '净收款';

  @override
  String get reportsCollectionsEmptyMessage => '此期间未收到付款';

  @override
  String reportsCollectionsBillDateLabel(String date) {
    return '账单 $date';
  }

  @override
  String get reportsNavInventoryLabel => 'Inventory';

  @override
  String get reportsNavInvoiceStatusLabel => '发票状态';

  @override
  String get reportsNavReceivablesLabel => '应收账款';

  @override
  String get reportsNavRevenueLabel => '收入';

  @override
  String get reportsNavTaxLabel => '税';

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
  String get reportsNoCustomerDataMessage => '此期间无客户数据';

  @override
  String get reportsNoCustomersMatchSearchMessage => '没有客户与此搜索匹配';

  @override
  String get reportsNoCustomersWithInvoicesMessage => '没有带发票的客户';

  @override
  String get reportsNoDueDateLabel => '无到期日';

  @override
  String get reportsNoInvoiceDataMessage => '此期间无发票数据';

  @override
  String get reportsNoInvoicesInPeriodMessage => '此期间无发票';

  @override
  String get reportsNoInvoicesMatchFilterMessage => '没有发票与此筛选条件匹配';

  @override
  String get reportsNoOutstandingInvoicesMessage => '没有未结发票';

  @override
  String get reportsNoProductDataMessage => '此期间无产品数据';

  @override
  String get reportsNoSalesInPeriodMessage => '此期间无销售';

  @override
  String get reportsNoStatementActivityMessage => '该客户无对账单活动';

  @override
  String get reportsNoTaxableItemsMessage => '此期间无应税项目';

  @override
  String get reportsNoTransactionsMessage => '此期间无交易';

  @override
  String get reportsOpeningLabel => '期初余额';

  @override
  String get reportsOverviewLabel => '概览';

  @override
  String get reportsPaymentStatusBreakdownTitle => '付款状态细分';

  @override
  String get reportsPeriodSectionLabel => '周期';

  @override
  String get reportsPresetLast30DaysLabel => '最近30天';

  @override
  String get reportsPresetLast3MonthsLabel => '最近3个月';

  @override
  String get reportsPresetLast6MonthsLabel => '最近6个月';

  @override
  String get reportsPresetLastFYLabel => '上一财年';

  @override
  String get reportsPresetThisFYLabel => '本财年';

  @override
  String get reportsPresetThisYearLabel => '今年';

  @override
  String get reportsProductServiceColumnLabel => '产品/服务';

  @override
  String get reportsProfitLabel => '利润';

  @override
  String get reportsQuotationsIssuedLabel => '已开报价单';

  @override
  String get reportsRankByProfitLabel => '排序：利润';

  @override
  String get reportsRankByRevenueLabel => '排序：收入';

  @override
  String get reportsReferenceColumnLabel => '单据编号';

  @override
  String get reportsSalesColumnLabel => '销售额';

  @override
  String get reportsSaveCsvReportTitle => '保存CSV报告';

  @override
  String get reportsSavePdfReportTitle => '保存PDF报告';

  @override
  String reportsSavedAtMessage(String path) {
    return '已保存：$path';
  }

  @override
  String get reportsSelectCustomerTitle => '选择客户';

  @override
  String get reportsSelectDailyRangeMaxDaysHelpText => '选择日期或日期范围（最多31天）';

  @override
  String get reportsSelectDateRangeMaxYearHelpText => '选择日期范围（最多1年）';

  @override
  String get reportsShareLabel => '占比';

  @override
  String reportsShowingInvoicesDatedLabel(String range) {
    return '正在显示 $range 的发票';
  }

  @override
  String reportsShowingRangeLabel(int start, int end, int total) {
    return '$start – $end，共 $total';
  }

  @override
  String get reportsSlColumnLabel => '序号';

  @override
  String get reportsStatementsLabel => '对账单';

  @override
  String get reportsTaxCollectedByRateTitle => '按税率收取的税款';

  @override
  String get reportsTaxCollectedLabel => '已收税款';

  @override
  String get reportsTaxableAmountLabel => '应税金额';

  @override
  String get reportsGrossAmountLabel => '总额';

  @override
  String get reportsTaxAccrualNote => '按本期开票日期计提的税款 — 权责发生制，付款前。';

  @override
  String get reportsTaxRateBucketsLabel => '税率分组';

  @override
  String get reportsTodayLabel => '今天';

  @override
  String reportsTopCustomersByRevenueTitle(int count) {
    return '按收入排名前 $count 名客户';
  }

  @override
  String reportsTopProductsByMetricTitle(int count, String metric) {
    return '按$metric排名前 $count 名产品/服务';
  }

  @override
  String get reportsTotalBilledLabel => '开票总额';

  @override
  String get reportsTotalCollectedLabel => '已收总额';

  @override
  String reportsTotalInvoicesCountLabel(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '共 $countString 张发票',
    );
    return '$_temp0';
  }

  @override
  String get reportsTotalInvoicesLabel => '发票总数';

  @override
  String get reportsRealizedProfitLabel => '已实现利润';

  @override
  String get reportsTotalProfitLabel => '总利润';

  @override
  String get reportsTotalTaxCollectedLabel => '已收税款总额';

  @override
  String get reportsTypeColumnLabel => '类型';

  @override
  String get reportsUnitsSoldColumnLabel => '已售数量';

  @override
  String userMgmtLoadErrorMessage(String error) {
    return '加载用户时出错：$error';
  }

  @override
  String get userMgmtAddedMessage => '用户添加成功';

  @override
  String get userMgmtUpdatedMessage => '用户更新成功';

  @override
  String userMgmtSaveErrorMessage(String error) {
    return '保存用户时出错：$error';
  }

  @override
  String get userMgmtChangePasswordTitle => '修改密码';

  @override
  String userMgmtUserColonLabel(String username) {
    return '用户：$username';
  }

  @override
  String get userMgmtCurrentPasswordLabel => '当前密码';

  @override
  String get userMgmtCurrentPasswordRequiredMessage => '需要当前密码';

  @override
  String get userMgmtNewPasswordLabel => '新密码';

  @override
  String get userMgmtNewPasswordRequiredMessage => '需要新密码';

  @override
  String get userMgmtPasswordMinLengthMessage => '密码至少需要6个字符';

  @override
  String get userMgmtConfirmNewPasswordLabel => '确认新密码';

  @override
  String get userMgmtConfirmPasswordRequiredMessage => '请确认您的密码';

  @override
  String get userMgmtPasswordsDoNotMatchMessage => '密码不匹配';

  @override
  String get userMgmtPasswordChangedMessage => '密码修改成功';

  @override
  String get userMgmtCurrentPasswordIncorrectMessage => '当前密码不正确';

  @override
  String get userMgmtDeleteUserTitle => '删除用户';

  @override
  String get userMgmtDeleteUserConfirmLabel => '您确定要删除该用户吗：';

  @override
  String get userMgmtActionCannotBeUndoneMessage => '此操作无法撤销。';

  @override
  String get userMgmtDeletedMessage => '用户删除成功';

  @override
  String get userMgmtCantDeleteOwnAccountMessage => '您不能删除自己的账户';

  @override
  String get userMgmtCantDemoteLastAdminMessage => '您不能更改唯一管理员的角色';

  @override
  String get userMgmtCantChangeOwnRoleMessage => '您不能更改自己的角色';

  @override
  String get userMgmtUsernameTakenMessage => '该用户名已被使用';

  @override
  String get userMgmtDeleteSelectedTitle => '删除选中的用户？';

  @override
  String userMgmtBulkDeleteBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '这将永久删除$count个用户。此操作无法撤销。',
      one: '这将永久删除1个用户。此操作无法撤销。',
    );
    return '$_temp0';
  }

  @override
  String get userMgmtOwnAccountSkippedMessage => '您自己的账户在所选范围内，但将被跳过。';

  @override
  String userMgmtBulkDeletedMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '已删除$count个用户',
      one: '已删除1个用户',
    );
    return '$_temp0';
  }

  @override
  String userMgmtBulkDeleteErrorMessage(String error) {
    return '删除用户时出错：$error';
  }

  @override
  String get userMgmtTitle => '用户管理';

  @override
  String get userMgmtSubtitle => '管理应用程序用户和访问权限';

  @override
  String get userMgmtAddUserButton => '添加用户';

  @override
  String get userMgmtSearchHint => '按姓名或角色搜索用户…';

  @override
  String get userMgmtFilterByRoleTooltip => '按角色筛选';

  @override
  String get userMgmtAllRolesLabel => '所有角色';

  @override
  String get userMgmtAllLabel => '全部';

  @override
  String userMgmtRoleColonLabel(String role) {
    return '角色：$role';
  }

  @override
  String get userMgmtColUser => '用户';

  @override
  String get userMgmtColRole => '角色';

  @override
  String get userMgmtYouBadgeLabel => '你';

  @override
  String get userMgmtDeleteSelectedMenuLabel => '删除所选';

  @override
  String get userMgmtBulkActionsTooltip => '批量操作';

  @override
  String get userMgmtBulkActionsLabel => '批量操作';

  @override
  String userMgmtShowingRangeLabel(int from, int to, int total) {
    return '显示第 $from 至 $to 项，共 $total 个用户';
  }

  @override
  String get userMgmtNoUsersFoundMessage => '未找到用户';

  @override
  String get userMgmtAddNewUserTitle => '添加新用户';

  @override
  String get userMgmtEditUserTitle => '编辑用户';

  @override
  String get userMgmtUsernameRequiredLabel => '用户名 *';

  @override
  String get userMgmtEnterUsernameHint => '输入用户名';

  @override
  String get userMgmtUsernameRequiredMessage => '用户名为必填项';

  @override
  String get userMgmtUsernameMinLengthMessage => '用户名至少需要3个字符';

  @override
  String get userMgmtPasswordRequiredLabel => '密码 *';

  @override
  String get userMgmtEnterPasswordHint => '输入密码';

  @override
  String get userMgmtPasswordRequiredMessage => '密码为必填项';

  @override
  String get userMgmtMinimum6CharsMessage => '至少6个字符';

  @override
  String get userMgmtRoleRequiredLabel => '角色 *';

  @override
  String get userMgmtRoleRequiredMessage => '角色为必填项';

  @override
  String get userMgmtSaveUserButton => '保存用户';

  @override
  String get userMgmtThisIsYourAccountMessage => '这是您的账户';

  @override
  String get invoiceSettingsAppBarTitle => '发票设置';

  @override
  String get invoiceSettingsSavedMessage => '发票设置已成功保存！';

  @override
  String get invoiceSettingsSignatureTooLargeMessage => '签名图片必须小于 2 MB。';

  @override
  String get invoiceSettingsWatermarkTooLargeMessage => '水印图片必须小于 2 MB。';

  @override
  String get invoiceSettingsSectionGeneral => '常规';

  @override
  String get invoiceSettingsSectionBranding => '品牌';

  @override
  String get invoiceSettingsSectionTax => '税费与 GST';

  @override
  String get invoiceSettingsSectionTitlesLayouts => '标题与版式';

  @override
  String get invoiceSettingsSectionItems => '发票项目';

  @override
  String get invoiceSettingsSectionSuppliers => '供应商';

  @override
  String get settingsEnablePurchaseBillsSuppliersLabel => '启用采购账单与供应商';

  @override
  String get settingsEnablePurchaseBillsSuppliersSubtitle =>
      '在仪表盘菜单中显示采购账单与供应商';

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
  String get invoiceSettingsCustomerFieldsHeader => '客户字段';

  @override
  String get invoiceSettingsCustomerFieldsHint =>
      '可在客户和发票中记录的额外信息。每项仅在开启后才会显示在客户和发票表单中并打印到 PDF 上。';

  @override
  String get invoiceSettingsShippingAddressLabel => '单独的收货地址';

  @override
  String get invoiceSettingsShippingAddressSubtitle =>
      '添加收货人姓名、电话和地址。与账单地址相同时只打印一个区块';

  @override
  String get invoiceSettingsCustomerDobLabel => '出生日期';

  @override
  String get invoiceSettingsCustomerDobSubtitle => '记录客户的出生日期。填写后将据此计算年龄';

  @override
  String get invoiceSettingsCustomerAgeLabel => '年龄';

  @override
  String get invoiceSettingsCustomerAgeSubtitle => '记录客户的年龄。仅在未填写出生日期时使用';

  @override
  String get invoiceSettingsCustomerGenderLabel => '性别';

  @override
  String get invoiceSettingsCustomerGenderSubtitle => '记录客户的性别（男 / 女 / 其他）';

  @override
  String get invoiceSettingsCustomerCustomFieldsLabel => '客户自定义字段';

  @override
  String get invoiceSettingsCustomerCustomFieldsSubtitle =>
      '定义您自己的客户字段（如患者编号、血型），并为每位客户填写';

  @override
  String get invoiceSettingsCustomerCustomFieldHint => '如：患者编号';

  @override
  String get invoiceSettingsPrintOnPdfLabel => '打印到 PDF';

  @override
  String get invoiceSettingsPrintOnPdfSubtitle => '在发票 PDF 和热敏小票上显示此字段';

  @override
  String get customFieldPrintedOnPdfTooltip => '会打印到 PDF — 点击隐藏';

  @override
  String get customFieldNotPrintedOnPdfTooltip => '不打印到 PDF — 点击打印';

  @override
  String customFieldMaxReachedHint(int max) {
    return '最多可添加 $max 个字段。';
  }

  @override
  String get customerFieldDobLabel => '出生日期';

  @override
  String get customerFieldClearDobTooltip => '清除出生日期';

  @override
  String get customerFieldAgeLabel => '年龄';

  @override
  String get customerFieldAgeFromDobHelper => '根据出生日期计算';

  @override
  String get customerFieldAgeInvalidMessage => '请输入 0 到 150 之间的年龄';

  @override
  String get customerFieldGenderLabel => '性别';

  @override
  String get customerFieldGenderNotSpecified => '未指定';

  @override
  String get customerFieldGenderMale => '男';

  @override
  String get customerFieldGenderFemale => '女';

  @override
  String get customerFieldGenderOther => '其他';

  @override
  String get customerFieldShippingSameAsBillingLabel => '收货地址与账单地址相同';

  @override
  String get customerFieldShipToNotPrintedHint => '勾选此项时，PDF 上只打印账单地址。';

  @override
  String get customerFieldShipToHeader => '收货信息';

  @override
  String get createInvoiceCustomerDetailsDialogTitle => '客户信息';

  @override
  String get customerFieldPersonalDetailsHeader => '个人信息';

  @override
  String get customerFieldAdditionalDetailsHeader => '附加信息';

  @override
  String get customerFieldCopyFromBillingButton => '从账单信息复制';

  @override
  String get customerFieldRecipientNameLabel => '收货人姓名';

  @override
  String get customerFieldRecipientPhoneLabel => '收货人电话';

  @override
  String get customerFieldShippingAddressLabel => '收货地址';

  @override
  String get customerFieldShippingAddressRequiredMessage =>
      '请输入收货地址，或勾选“与账单地址相同”';

  @override
  String get customerMgmtCsvDescShippingName => '收货人姓名';

  @override
  String get customerMgmtCsvDescShippingPhone => '收货人电话';

  @override
  String get customerMgmtCsvDescShippingAddress => '收货地址。留空 = 与账单地址相同';

  @override
  String get customerMgmtCsvDescDob => '出生日期，格式 yyyy-MM-dd（如 1990-06-15）';

  @override
  String get customerMgmtCsvDescAge => '年龄（周岁，仅在 dob 为空时使用）';

  @override
  String get customerMgmtCsvDescGender => 'male、female 或 other';

  @override
  String get customerMgmtCsvDescCustomField =>
      '每个客户自定义字段一列，表头为 custom:<字段名称>（如 custom:Patient ID）';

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
  String get invoiceSettingsPrefixLabel => '发票前缀';

  @override
  String get invoiceSettingsStartingNumberHelper => '第一张发票将从此编号开始';

  @override
  String get invoiceSettingsStartingNumberLockedMessage =>
      '存在发票时无法更改起始编号。请永久删除所有发票/报价单（包括回收站）后重试。';

  @override
  String get invoiceSettingsQuantityColumnLabel => '数量列标签';

  @override
  String get invoiceSettingsAdditionalInfoLabel => '附加信息';

  @override
  String get invoiceSettingsThankYouNoteLabel => '感谢语';

  @override
  String get invoiceSettingsHideInvoiceNumberLabel => '默认隐藏发票编号';

  @override
  String get invoiceSettingsHideInvoiceNumberSubtitle =>
      '创建新发票时默认启用「在 PDF 中隐藏发票编号」。';

  @override
  String get invoiceSettingsTaxRateHint => '例如 18';

  @override
  String get invoiceSettingsTaxRateHelper => '适用于新发票';

  @override
  String get invoiceSettingsTaxEnabledLabel => '默认启用税费';

  @override
  String get invoiceSettingsTaxEnabledSubtitle => '创建新发票时默认启用税费开关。';

  @override
  String get invoiceSettingsTaxModeLabel => '默认税率模式';

  @override
  String get invoiceSettingsAppliesNewInvoicesOnly => '仅适用于新发票';

  @override
  String get invoiceSettingsTaxModeGlobal => '整体';

  @override
  String get invoiceSettingsTaxModePerItem => '按项目';

  @override
  String get invoiceSettingsShowGstFieldsLabel => '启用 GST';

  @override
  String get invoiceSettingsShowGstFieldsSubtitle =>
      '适用于在印度注册 GST 的企业：邦、供应地、反向征收、CGST/SGST、GST 单位和 GST 报表';

  @override
  String get invoiceSettingsShowCgstSgstLabel => '显示 CGST/SGST';

  @override
  String get invoiceSettingsShowCgstSgstSubtitle =>
      '在发票上将税费拆分为 CGST + SGST（仅限印度）。';

  @override
  String get invoiceSettingsDefaultGstTitleLabel => '默认 GST 发票标题';

  @override
  String get invoiceSettingsDefaultTaxTitleLabel => '默认税费发票标题';

  @override
  String get invoiceSettingsGstTitleHelperGst =>
      '在新发票上预选 — 例如 GST 综合计税方案商家使用 \"Bill of Supply\"';

  @override
  String get invoiceSettingsGstTitleHelperGeneric => '在新发票上预选';

  @override
  String get quotationTitleEstimateLabel => '估价单';

  @override
  String get quotationTitleProformaLabel => '形式发票';

  @override
  String get createInvoiceQuotationTitleLabel => '单据标题';

  @override
  String get invoiceSettingsDefaultQuotationTitleLabel => '默认报价单标题';

  @override
  String get invoiceSettingsQuotationTitleHelper => '在新报价单上预选';

  @override
  String get invoiceSettingsShowRoundOffLabel => '显示取整';

  @override
  String get invoiceSettingsComputerGeneratedNoteLabel => '“电脑生成”声明';

  @override
  String get invoiceSettingsComputerGeneratedNoteSubtitle =>
      '在每份 PDF 和收据末尾打印 “This is a computer-generated invoice.”（使用单据标题），适用于所有模板。';

  @override
  String get invoiceSettingsShowRoundOffSubtitle =>
      '在发票 PDF 上显示取整行 + 净额（就近取整）及大写金额。';

  @override
  String get invoiceSettingsShowAliasNameLabel => '在 PDF 中显示别名';

  @override
  String get invoiceSettingsShowAliasNameSubtitle =>
      '在 PDF 上打印产品的本地语言别名（如已设置）而非其实际名称';

  @override
  String get invoiceSettingsShowDescriptionLabel => '显示产品描述';

  @override
  String get invoiceSettingsShowDescriptionSubtitle =>
      '在 A4 PDF 中将每个项目的描述作为其下方的一行打印（不适用于热敏收据）';

  @override
  String get invoiceSettingsDescriptionNewLineLabel => '描述另起一行';

  @override
  String get invoiceSettingsDescriptionNewLineSubtitle =>
      '将描述作为项目下方的整行打印，而不是名称下方的一行';

  @override
  String get invoiceSettingsAllowFractionalQtyLabel => '允许小数数量';

  @override
  String get invoiceSettingsAllowFractionalQtySubtitle =>
      '启用小数数量（例如 1.5 小时、0.5 千克）';

  @override
  String get invoiceSettingsShowQuantityLabel => '显示数量字段';

  @override
  String get invoiceSettingsShowQuantitySubtitle => '为基于服务的计费隐藏数量；价格列变为「单价」';

  @override
  String get invoiceSettingsShowDiscountLabel => '显示折扣列';

  @override
  String get invoiceSettingsShowDiscountSubtitle => '为不使用逐项折扣的客户隐藏折扣列';

  @override
  String get invoiceSettingsShowTypeTagLabel => '显示产品/服务标签';

  @override
  String get invoiceSettingsShowTypeTagSubtitle => '在每个发票项目上显示或隐藏产品/服务标签';

  @override
  String get invoiceSettingsAllowDuplicateItemsLabel => '允许重复的发票项目';

  @override
  String get invoiceSettingsAllowDuplicateItemsSubtitle => '允许将同一产品多次添加到发票中';

  @override
  String get invoiceSettingsShowPrevBalanceLabel => '显示以前的欠款余额';

  @override
  String get invoiceSettingsShowPrevBalanceSubtitle => '在发票 PDF 上显示计算出的先前未结余额';

  @override
  String get invoiceSettingsLogoPositionLabel => '公司徽标位置';

  @override
  String get invoiceSettingsLogoSizeLabel => '公司徽标大小';

  @override
  String get commonLeftLabel => '左';

  @override
  String get commonRightLabel => '右';

  @override
  String get invoiceSettingsSignatureImageLabel => '签名图片';

  @override
  String get invoiceSettingsSignatureImageSubtitle => '作为授权签名打印在发票上';

  @override
  String get invoiceSettingsImageFormatHint => 'PNG、JPG 或 JPEG — 最大 2 MB';

  @override
  String get invoiceSettingsChangeSignatureButton => '更换签名';

  @override
  String get invoiceSettingsUploadSignatureButton => '上传签名';

  @override
  String get invoiceSettingsSignatureSizeLabel => '签名大小';

  @override
  String get invoiceSettingsSignaturePositionLabel => '签名位置';

  @override
  String get invoiceSettingsWatermarkImageLabel => '水印图片';

  @override
  String get invoiceSettingsWatermarkImageSubtitle => '显示在发票 PDF 上（不会打印在热敏小票上）';

  @override
  String get invoiceSettingsChangeWatermarkButton => '更换水印';

  @override
  String get invoiceSettingsUploadWatermarkButton => '上传水印';

  @override
  String get invoiceSettingsWatermarkPlacementLabel => '水印位置';

  @override
  String get invoiceSettingsWatermarkPlacementItemsTable => '商品表格';

  @override
  String get invoiceSettingsWatermarkPlacementFullPage => '整页';

  @override
  String invoiceSettingsOpacityLabel(int value) {
    return '不透明度：$value%';
  }

  @override
  String invoiceSettingsPercentValueLabel(int value) {
    return '$value%';
  }

  @override
  String get invoiceSettingsPromoTitle => '需要在发票上添加更多字段吗？';

  @override
  String get invoiceSettingsPromoBody => '添加采购单号、项目代码、部门或任何自定义字段。';

  @override
  String get invoiceSettingsPromoButton => '查看选项';

  @override
  String get pdfSettingsTitle => 'PDF 设置';

  @override
  String get pdfSettingsSubtitle => '自定义发票、报价单和收据的 PDF 模板';

  @override
  String get pdfSettingsResetToDefaultButton => '恢复默认';

  @override
  String get pdfSettingsSaveSettingsButton => '保存设置';

  @override
  String get pdfSettingsTemplatesLabel => '模板';

  @override
  String pdfSettingsNoTemplatesForPageSizeMessage(String pageSize) {
    return '$pageSize 没有可用模板';
  }

  @override
  String get pdfSettingsSavedSnackbar => 'PDF 设置已保存';

  @override
  String get commonActiveLabel => '使用中';

  @override
  String get commonUnavailableLabel => '不可用';

  @override
  String get pdfSettingsDisplayOptionsLabel => '显示选项';

  @override
  String get pdfSettingsShowTotalQtyRowLabel => '显示总数量行';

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
  String get pdfSettingsItemLayoutLabel => '项目布局';

  @override
  String get pdfSettingsItemLayoutTableLabel => '表格';

  @override
  String get pdfSettingsItemLayoutDetailedLabel => '详细';

  @override
  String get pdfSettingsItemLayoutHelpText =>
      '表格：每个项目一行（序号/名称/数量/单价/总计）。详细：名称单独一行，下方显示数量/单价/总计。';

  @override
  String get pdfSettingsCompanyNameSizeLabel => '公司名称大小';

  @override
  String get pdfSettingsFontSizeLabel => 'PDF 文字大小';

  @override
  String get pdfMarginLabel => '页边距';

  @override
  String get pdfMarginTemplate => '模板默认';

  @override
  String get pdfMarginNarrow => '窄（5 毫米）';

  @override
  String get pdfMarginNormal => '标准（8 毫米）';

  @override
  String get pdfMarginWide => '宽（15 毫米）';

  @override
  String get pdfLetterheadTopLabel => '信头顶部留白';

  @override
  String pdfLetterheadTopHelp(int max) {
    return '每页顶部额外留白，用于预印信头纸（0–$max 毫米）。不适用于热敏小票。';
  }

  @override
  String get pdfSettingsSectionSizesLabel => '分区大小';

  @override
  String get pdfSettingsDocTitleSizeLabel => '单据标题大小';

  @override
  String get pdfSettingsTableHeaderSizeLabel => '表头大小';

  @override
  String get pdfSettingsTableItemsSizeLabel => '表格项目大小';

  @override
  String get pdfSettingsTotalsSizeLabel => '合计大小';

  @override
  String get pdfFontSizeSameAsOverallLabel => '与整体相同';

  @override
  String get pdfSettingsThemeColorLabel => '主题颜色';

  @override
  String get pdfSettingsHexErrorText => '请使用 #RRGGBB 格式';

  @override
  String get pdfSettingsPickColorTooltip => '打开取色器';

  @override
  String get pdfSettingsPickThemeColorDialogTitle => '选择主题颜色';

  @override
  String get pdfSettingsPreviewDisclaimer => '预览可能与最终 PDF 略有差异。';

  @override
  String get pdfSettingsCustomTemplatePromoTitle => '需要自定义模板吗？';

  @override
  String get pdfSettingsCustomTemplatePromoBody => '获取与您品牌相匹配的设计——颜色、字体和布局。';

  @override
  String get pdfSettingsCustomizationOptionsButton => '自定义选项';

  @override
  String get pdfTemplateClassicName => '经典';

  @override
  String get pdfTemplateClassicDescription => '结构简洁的传统布局';

  @override
  String get pdfTemplateModernName => '现代';

  @override
  String get pdfTemplateModernDescription => '具有现代风格的醒目页眉';

  @override
  String get pdfTemplateMinimalName => '简约';

  @override
  String get pdfTemplateMinimalDescription => '简单、无干扰';

  @override
  String get pdfTemplateExecutiveName => '行政';

  @override
  String get pdfTemplateExecutiveDescription => '带有结构化账单模块的高端商务布局';

  @override
  String get pdfTemplateCompactName => '紧凑';

  @override
  String get pdfTemplateCompactDescription => '节省空间的收据布局，适合 A6 打印';

  @override
  String get pdfTemplateThermalName => '热敏';

  @override
  String get pdfTemplateThermalDescription => '适用于 80mm 和 58mm 热敏打印机的窄幅收据布局';

  @override
  String get pdfTemplateGridClassicName => '经典网格';

  @override
  String get pdfTemplateGridClassicDescription => '旧式带边框表格账单，适用于 A4、A5 和 A6';

  @override
  String get companyInfoAppBarTitle => '公司信息';

  @override
  String get companyInfoUploadLogoLabel => '上传徽标';

  @override
  String get companyInfoClickToBrowseLabel => '点击浏览';

  @override
  String get companyInfoRemoveLogoButton => '移除徽标';

  @override
  String get companyInfoShowOnPdfLabel => '在PDF中显示';

  @override
  String get companyInfoLogoRequirementsHint =>
      '最大 1080×1080 px · 2 MB\n仅限 PNG 或 JPG';

  @override
  String get companyInfoLogoSectionLabel => '公司徽标';

  @override
  String get companyInfoDetailsSectionLabel => '公司详情';

  @override
  String get companyInfoBusinessTypeSectionLabel => '业务类型';

  @override
  String get companyInfoPaymentSettingsSectionLabel => '付款设置';

  @override
  String get companyInfoUpiAccountsSectionLabel => 'UPI账户';

  @override
  String get companyInfoBankAccountsSectionLabel => '银行账户';

  @override
  String get fieldGstinLabel => 'GSTIN';

  @override
  String get fieldTaxVatNoLabel => '税号/增值税号';

  @override
  String get fieldPanLabel => 'PAN';

  @override
  String get fieldTinLabel => 'TIN';

  @override
  String get fieldVatRegNoLabel => '增值税登记号';

  @override
  String get companyInfoFssaiCodeLabel => 'FSSAI 代码';

  @override
  String get companyInfoRegistrationsSectionLabel => '其他登记';

  @override
  String get companyInfoRegistrationsHint =>
      '打印在税号下方的许可证或登记号码，例如 CIN、Udyam 号、药品许可证号。最多 4 个。';

  @override
  String get companyInfoRegistrationNumberLabel => '号码';

  @override
  String get companyInfoAddRegistrationButton => '添加登记';

  @override
  String get companyInfoPhoneHelperText => '多个号码请用逗号分隔';

  @override
  String get fieldWebsiteLabel => '网站';

  @override
  String get companyInfoBusinessTypeTitle => '业务类型';

  @override
  String get companyInfoBusinessTypeSubtitle => '控制产品列表和发票中的项目类型选项';

  @override
  String get labelBoth => '两者';

  @override
  String get companyInfoSetAsDefaultTooltip => '设为默认';

  @override
  String get companyInfoUpiIdLabel => 'UPI ID';

  @override
  String get companyInfoAddUpiAccountButton => '添加UPI账户';

  @override
  String get paymentQrSourceUpi => '根据 UPI ID 生成';

  @override
  String get paymentQrSourceImage => '上传二维码图片';

  @override
  String get paymentQrSourceHelp =>
      '使用您自己的二维码（PayPal、Wise、银行二维码等）代替 UPI 二维码。每张发票选择一个。';

  @override
  String get paymentQrSourceUpiHelp =>
      '根据您的 UPI ID 生成已填入发票金额的 UPI 二维码。每张发票选择一个。';

  @override
  String get companyInfoPaymentQrSectionLabel => '付款二维码图片';

  @override
  String get companyInfoAddPaymentQrButton => '添加二维码图片';

  @override
  String get companyInfoPaymentQrLabelHint => '例如：通过 PayPal 付款';

  @override
  String get createInvoicePaymentQrLabel => '付款二维码';

  @override
  String get paymentQrDefaultTitle => '扫码付款';

  @override
  String get companyInfoShowQrToggleTitle => '在发票上显示二维码';

  @override
  String get companyInfoShowQrToggleSubtitle => '在生成的PDF中添加可扫描的付款二维码';

  @override
  String get companyInfoShowBankDetailsToggleTitle => '在发票上显示银行信息';

  @override
  String get companyInfoShowBankDetailsToggleSubtitle => '在生成的PDF上打印银行账户信息';

  @override
  String get fieldBankNameLabel => '银行名称';

  @override
  String get fieldAccountNumberLabel => '账号';

  @override
  String get fieldIfscCodeLabel => 'IFSC 代码';

  @override
  String get fieldIbanLabel => 'IBAN';

  @override
  String get companyInfoAddBankAccountButton => '添加银行账户';

  @override
  String get companyInfoEditBankAccountTitle => '编辑银行账户';

  @override
  String get fieldBankAccountNameLabel => '账户名称';

  @override
  String get tooltipShowOnInvoicePdf => '在发票PDF中显示';

  @override
  String get companyInfoSavedSuccessMessage => '公司信息保存成功';

  @override
  String get companyInfoImageTooLargeMessage => '图片文件必须小于2 MB。';

  @override
  String get companyInfoInvalidImageMessage => '图片文件无效。';

  @override
  String get companyInfoCmykImageMessage =>
      '此图片使用 CMYK 颜色，不受支持。请另存为 PNG 后重新上传。';

  @override
  String get companyInfoImageDimensionsMessage => '图片最大尺寸必须为1080x1080像素。';

  @override
  String get companyInfoHintExampleBankName => '例如 HDFC银行';

  @override
  String get companyInfoHintExampleAccountLabel => '例如 主账户';

  @override
  String get actionConfirm => '确认';

  @override
  String get actionShare => '分享';

  @override
  String get appInfoTitle => '软件信息';

  @override
  String get appInfoAppDetailsTitle => '应用详情';

  @override
  String get appInfoAppNameLabel => '应用名称';

  @override
  String get appInfoVersionLabel => '版本';

  @override
  String get appInfoLicenseLabel => '许可证';

  @override
  String get appInfoDeveloperTitle => '开发者';

  @override
  String get appInfoDeveloperLabel => '开发者';

  @override
  String get appInfoSupportEmailLabel => '支持邮箱';

  @override
  String appInfoFooterCopyright(int year, String developer, String license) {
    return '© $year $developer  |  基于 $license 许可证发布';
  }

  @override
  String get appInfoCheckingLabel => '检查中...';

  @override
  String get appInfoUpdateAvailableLabel => '有可用更新';

  @override
  String get appInfoUpToDateLabel => '已是最新版本';

  @override
  String get appInfoCheckFailedLabel => '检查失败';

  @override
  String get appInfoUpdatesTitle => '更新';

  @override
  String get appInfoCurrentVersionLabel => '当前版本';

  @override
  String get appInfoLatestVersionLabel => '最新版本';

  @override
  String get appInfoCheckNowButton => '立即检查';

  @override
  String get backupManagementTitle => '备份管理';

  @override
  String get backupCreateDbButton => '创建数据库备份';

  @override
  String get backupExportJsonButton => '导出 JSON';

  @override
  String get backupImportButton => '导入备份';

  @override
  String get backupNoBackupsFoundMessage => '未找到备份';

  @override
  String backupSizeLabel(String size) {
    return '大小：$size';
  }

  @override
  String backupCreatedLabel(String date) {
    return '创建时间：$date';
  }

  @override
  String backupLoadErrorMessage(String error) {
    return '加载备份失败：$error';
  }

  @override
  String get backupCreatedSuccessMessage => '备份创建成功！';

  @override
  String backupCreateErrorMessage(String error) {
    return '创建备份失败：$error';
  }

  @override
  String get backupRestoreConfirmTitle => '恢复备份';

  @override
  String get backupRestoreConfirmBody => '这将用备份替换所有当前数据。确定要继续吗？';

  @override
  String backupRestoreErrorMessage(String error) {
    return '恢复备份失败：$error';
  }

  @override
  String get backupDeleteConfirmTitle => '删除备份';

  @override
  String get backupDeleteConfirmBody => '确定要删除此备份吗？';

  @override
  String get backupDeletedSuccessMessage => '备份删除成功！';

  @override
  String get backupDeleteFailedMessage => '删除备份失败';

  @override
  String backupDeleteErrorMessage(String error) {
    return '删除备份失败：$error';
  }

  @override
  String get backupSavedToDownloadsMessage => '备份已保存到下载文件夹。';

  @override
  String backupDownloadErrorMessage(String error) {
    return '下载备份失败：$error';
  }

  @override
  String backupShareErrorMessage(String error) {
    return '分享备份失败：$error';
  }

  @override
  String backupImportErrorMessage(String error) {
    return '导入备份失败：$error';
  }

  @override
  String get backupRestoreSuccessTitle => '恢复成功';

  @override
  String get backupRestoreSuccessBody =>
      '数据库已成功恢复。\n\n应用需要重启以应用更改。请关闭并重新打开应用程序。';

  @override
  String get backupCloseLaterButton => '稍后关闭';

  @override
  String get backupCloseAppNowButton => '立即关闭应用';

  @override
  String get commonSuccessTitle => '成功';

  @override
  String get commonErrorTitle => '错误';

  @override
  String get productColumnsScreenTitle => '自定义产品详情';

  @override
  String get productColumnsSavedMessage => '产品列已保存。';

  @override
  String get productColumnsIntroText =>
      '选择在产品新增/编辑表单、产品列表和发票明细项中显示哪些字段。名称和价格始终为必填项。';

  @override
  String get productColumnsNameLabel => '名称';

  @override
  String get productColumnsPriceLabel => '价格';

  @override
  String get productColumnsAlwaysRequiredSubtitle => '始终显示 — 必填。';

  @override
  String get productColumnsStockLabel => '库存';

  @override
  String get productColumnsStockSubtitle => '如果您从不追踪库存，请关闭此项 — 产品将默认为无限库存。';

  @override
  String get productColumnsProductFieldsSectionTitle => '产品字段';

  @override
  String get productColumnsAliasNameLabel => '别名';

  @override
  String get productColumnsAliasNameSubtitle => '用于 PDF/打印的本地语言显示名称。';

  @override
  String get productColumnsTaxRateLabel => '税率';

  @override
  String get productColumnsTaxRateSubtitle => '按产品设置的税率百分比。';

  @override
  String get productColumnsHsnSacLabel => 'HSN/SAC';

  @override
  String get productColumnsHsnSacSubtitle => 'HSN 或 SAC 代码字段。';

  @override
  String get productColumnsDescriptionLabel => '描述';

  @override
  String get productColumnsDescriptionSubtitle => '自由文本产品描述。';

  @override
  String get productColumnsPurchasePriceLabel => '采购价';

  @override
  String get productColumnsPurchasePriceSubtitle => '成本价，用于利润追踪。';

  @override
  String get productColumnsPurchasePriceAdminOnlyLabel => '采购价：仅管理员可见';

  @override
  String get productColumnsPurchasePriceAdminOnlySubtitle =>
      '对非管理员用户隐藏采购价、利润和库存价值。';

  @override
  String get productColumnsStockEditAdminOnlyLabel => '库存编辑：仅管理员';

  @override
  String get productColumnsStockEditAdminOnlySubtitle =>
      '非管理员用户无法设置或更改库存数量，也无法从 CSV 导入产品。';

  @override
  String get productColumnsDefaultDiscountLabel => '默认折扣';

  @override
  String get productColumnsDefaultDiscountSubtitle => '将此产品添加到发票时预填的折扣。';

  @override
  String get productColumnsUnitLabel => '单位';

  @override
  String get productColumnsUnitSubtitle => '计量单位（个、公斤、小时……）。';

  @override
  String get productColumnsProductServiceTypeLabel => '产品/服务类型';

  @override
  String get productColumnsProductServiceTypeSubtitle => '产品与服务的分段选择器。';

  @override
  String get productColumnsMetadataLabel => '产品元数据';

  @override
  String get productColumnsMetadataSubtitle =>
      '存储位置、集装箱/批次号、有效期、生产日期、供应商、SKU、备注。';

  @override
  String get productColumnsMetaStorageLocationLabel => '存储位置';

  @override
  String get productColumnsMetaContainerNumberLabel => '集装箱号';

  @override
  String get productColumnsMetaBatchNumberLabel => '批次号';

  @override
  String get productColumnsMetaExpiryDateLabel => '有效期';

  @override
  String get productColumnsMetaManufactureDateLabel => '生产日期';

  @override
  String get productColumnsMetaManufactureNameLabel => 'Manufacturer Name';

  @override
  String get productColumnsMetaSupplierNameLabel => '供应商名称';

  @override
  String get productColumnsMetaSkuCodeLabel => 'SKU 代码';

  @override
  String get productColumnsMetaNotesLabel => '备注';

  @override
  String get productColumnsMetaMrpLabel => '建议零售价';

  @override
  String get productColumnsExtraCostLabel => '额外费用';

  @override
  String get productColumnsExtraCostSubtitle => '发票明细项上可选的固定额外费用。';

  @override
  String get settingsOptionsComingSoonMessage => '更多选项即将推出...';

  @override
  String get settingsNavCompanyInfoLabel => '公司信息';

  @override
  String get settingsNavCompaniesLabel => '公司';

  @override
  String get settingsNavTeamLabel => '团队';

  @override
  String get settingsNavBackupLabel => '备份';

  @override
  String get settingsNavUsersLabel => '用户';

  @override
  String get settingsNavProductDetailsLabel => '产品详情';

  @override
  String get settingsNavCustomerDetailsLabel => 'Customer Details';

  @override
  String get customerDetailsScreenTitle => 'Customize Customer Details';

  @override
  String get customerDetailsSavedMessage => 'Customer details saved.';

  @override
  String get settingsNavCustomizeLabel => '自定义';

  @override
  String get settingsNavAccessibilityLabel => '无障碍';

  @override
  String get settingsNavSoftwareInfoLabel => '软件信息';

  @override
  String get companyMgmtTitle => '管理公司';

  @override
  String get companyMgmtActiveBadge => '当前';

  @override
  String get companyMgmtSwitchButton => '切换';

  @override
  String get companyMgmtSwitchConfirmTitle => '切换公司？';

  @override
  String companyMgmtSwitchConfirmBody(String name) {
    return 'Invoiso 将重启以切换到“$name”。';
  }

  @override
  String get companyMgmtNewCompanyButton => '+ 新建公司';

  @override
  String get companyMgmtNewCompanyTitle => '新建公司';

  @override
  String get companyMgmtAdminAccountSectionLabel => '管理员账户';

  @override
  String get companyMgmtCreateButton => '创建';

  @override
  String get companyMgmtDeleteButton => '删除此公司';

  @override
  String companyMgmtDeleteConfirmTitle(String name) {
    return '删除“$name”？';
  }

  @override
  String get companyMgmtDeleteConfirmBody =>
      '此操作将永久删除该公司的所有数据，且无法撤销。请输入公司名称以确认。';

  @override
  String get companyMgmtRenameTooltip => '重命名';

  @override
  String get companyMgmtRenameTitle => '重命名公司';

  @override
  String get companyMgmtNameTakenMessage => '已存在同名公司';

  @override
  String companyMgmtSwitchErrorMessage(String error) {
    return '切换公司失败：$error';
  }

  @override
  String get companyMgmtSwitchRestartTitle => '公司已切换';

  @override
  String get companyMgmtSwitchRestartBody =>
      'Invoiso 需要重启才能完成公司切换。请关闭并重新打开应用程序。';

  @override
  String get companyMgmtCreateRestartTitle => '公司已创建';

  @override
  String get companyMgmtCreateRestartBody => '您的新公司已准备就绪。请关闭并重新打开应用程序以继续。';

  @override
  String get companyMgmtDeletedMessage => '公司已删除';

  @override
  String get companyMgmtDeleteRestartTitle => '公司已删除';

  @override
  String get companyMgmtDeleteRestartBody =>
      '该公司已被删除，Invoiso 已切换到另一家公司。请关闭并重新打开应用程序以继续。';

  @override
  String get companyMgmtOnlyCompanyTooltip => '删除此公司前，您至少需要另一家公司';

  @override
  String get companyMgmtHeading => '公司';

  @override
  String get companyMgmtSubtitle => '每家公司分别保存自己的发票、客户、库存和设置。';

  @override
  String get companyMgmtPickTitle => '选择公司';

  @override
  String get companyMgmtPickSubtitle => '选择要登录的公司。每家公司都有自己的用户和数据。';

  @override
  String get companyMgmtSignedInTo => '当前登录';

  @override
  String get companyMgmtOtherCompanies => '其他公司';

  @override
  String get companyMgmtAddAnother => '添加其他公司';

  @override
  String companyMgmtCreatedOn(String date) {
    return '创建于 $date';
  }

  @override
  String get companyMgmtSwitchSignsOutNote => '切换或创建公司会让您退出登录并返回登录界面。';

  @override
  String get companyMgmtSelected => '已选择';

  @override
  String companyMgmtReadyToSignIn(String name) {
    return '准备登录 $name';
  }

  @override
  String get companyMgmtContinueToSignIn => '继续登录';

  @override
  String get companyMgmtRenameDeleteHint => '以公司管理员身份登录后即可重命名或删除该公司。';

  @override
  String get loginCompanyGearTooltip => '管理公司';

  @override
  String get loginCompanySelectorLabel => '公司';

  @override
  String get customizationEyebrowLabel => '定制服务';

  @override
  String get customizationHeadline => '为您的业务量身定制';

  @override
  String get customizationSubtitle => '选择您需要的内容并发送请求。我们将在24小时内回复您。';

  @override
  String get customizationRecommendedBadge => '推荐';

  @override
  String customizationDeliveryLabel(String delivery) {
    return '交付时间：$delivery';
  }

  @override
  String get customizationRequestButton => '申请';

  @override
  String get customizationFormOpenErrorMessage =>
      '无法打开表单。请在浏览器中访问 forms.gle/LyX6Z2kBNR2BpwVu7。';

  @override
  String get customizationDisclaimerMessage =>
      '价格仅供参考。最终报价可能因复杂程度而异。付款将在确认范围后收取。';

  @override
  String get customizationPdfTemplateTitle => '定制PDF模板';

  @override
  String get customizationPdfTemplateDescription =>
      '获取符合您品牌的发票模板——您的颜色、字体、徽标位置和布局。';

  @override
  String get customizationPdfTemplateDelivery => '2–5 天';

  @override
  String get customizationCustomFieldsTitle => '自定义字段';

  @override
  String get customizationCustomFieldsDescription =>
      '需要在发票上添加额外字段吗？（采购订单号、项目代码、部门等）我们将为您添加。';

  @override
  String get customizationCustomFieldsDelivery => '1–3 天';

  @override
  String get customizationWhiteLabelTitle => '白标 / 移除品牌标识';

  @override
  String get customizationWhiteLabelDescription =>
      '从应用和PDF输出中移除所有Invoiso品牌标识，替换为您自己的企业标识。';

  @override
  String get customizationWhiteLabelDelivery => '3–6 天';

  @override
  String get customizationIndustryBuildTitle => '行业定制版本';

  @override
  String get customizationIndustryBuildDescription =>
      '需要针对您行业定制的版本吗？（建筑、咨询、零售等）我们将根据您的需求定制工作流程。';

  @override
  String get customizationIndustryBuildDelivery => '5–10 天';

  @override
  String get accessibilityCreateInvoiceLayoutSectionTitle => '新建发票页面布局';

  @override
  String get accessibilityClassicLayoutLabel => '经典布局';

  @override
  String get accessibilityNewLayoutLabel => '新布局';

  @override
  String get accessibilityLayoutDescription => '选择要使用的“新建发票”界面设计。';

  @override
  String get accessibilityShortcutsSubtitle => '无需使用鼠标即可加快发票创建速度。';

  @override
  String paymentDialogInvoiceRefLabel(String number, String customer) {
    return '#$number — $customer';
  }

  @override
  String get paymentDialogInvoiceTotalLabel => '发票总额';

  @override
  String get paymentDialogAmountPaidLabel => '已付金额';

  @override
  String get paymentDialogHistoryTitle => '付款历史';

  @override
  String get paymentDialogNoPaymentsMessage => '尚未记录任何付款';

  @override
  String get paymentDialogFullyPaidExclaimMessage => '发票已全部付清!';

  @override
  String get paymentDialogFullyPaidBannerLabel => '发票已全部付清';

  @override
  String paymentDialogRecordedMessage(String symbol, String amount) {
    return '付款已记录。未结清: $symbol $amount';
  }

  @override
  String paymentDialogRecordFailedMessage(String error) {
    return '记录付款失败: $error';
  }

  @override
  String get paymentWriteOffAction => '核销';

  @override
  String get paymentWriteOffTitle => '核销余额';

  @override
  String paymentWriteOffBody(String amount) {
    return '$amount 将作为坏账关闭——并未收到。发票及其付款记录会保留，之后可以取消核销。';
  }

  @override
  String get paymentWriteOffReasonLabel => '原因（可选）';

  @override
  String get paymentWrittenOffLabel => '已核销';

  @override
  String get paymentPartlyWrittenOffLabel => '部分核销';

  @override
  String get paymentCancelWriteOffAction => '取消核销';

  @override
  String paymentCancelWriteOffBody(String amount) {
    return '$amount 将重新计入未结金额。';
  }

  @override
  String get paymentWriteOffDoneMessage => '余额已核销';

  @override
  String get paymentDialogDeleteTitle => '删除付款';

  @override
  String paymentDialogDeleteConfirmBody(String receiptNumber) {
    return '删除收据 $receiptNumber？\n\n此操作无法撤销。';
  }

  @override
  String get paymentDialogNewPaymentTitle => '新付款';

  @override
  String paymentDialogAmountFieldLabel(String symbol) {
    return '金额 ($symbol)';
  }

  @override
  String paymentDialogMaxHelperText(String symbol, String amount) {
    return '最多: $symbol $amount';
  }

  @override
  String get paymentDialogInvalidAmountError => '请输入有效金额';

  @override
  String get paymentDialogExceedsOutstandingError => '超过未结清余额';

  @override
  String get paymentDialogMethodFieldLabel => '付款方式';

  @override
  String get paymentDialogSelectMethodHint => '选择方式';

  @override
  String get paymentDialogTaxCoveredLabel => '已含税额';

  @override
  String get paymentDialogAutoCalculatedHelper => '自动计算';

  @override
  String get paymentDialogNotesFieldLabel => '备注 (可选)';

  @override
  String get paymentDialogNotesHint => '例如：支票号、交易 ID...';

  @override
  String get paymentDialogReceiptColLabel => '收据编号';

  @override
  String get paymentDialogMethodColLabel => '方式';

  @override
  String get paymentDialogDownloadReceiptTooltip => '下载收据';

  @override
  String get paymentDialogDeletePaymentTooltip => '删除付款';

  @override
  String get paymentMethodCash => '现金';

  @override
  String get paymentMethodBankTransfer => '银行转账';

  @override
  String get paymentMethodCheck => '支票';

  @override
  String get paymentMethodOnline => '在线支付';

  @override
  String get paymentMethodUpi => 'UPI';

  @override
  String get paymentMethodCard => '银行卡';

  @override
  String get paymentMethodOther => '其他';

  @override
  String get accessibilityOptionalFeaturesSectionTitle => '可选功能';

  @override
  String get accessibilityCashExchangeLabel => '现金 / UPI 兑换服务';

  @override
  String get accessibilityCashExchangeSubtitle =>
      '在“新建发票”之后添加“现金兑换服务”菜单，用于记录 UPI ↔ 现金兑换、服务费和现金收支，并显示现金与 UPI/银行余额。';

  @override
  String get accessibilityReportsAdminOnlyLabel => '报表：仅管理员';

  @override
  String get accessibilityReportsAdminOnlySubtitle => '对非管理员用户隐藏报表菜单。';

  @override
  String get accessibilityAttachmentsLabel => '发票附件';

  @override
  String get accessibilityAttachmentsSubtitle =>
      '在发票表单和发票列表中显示“附件”选项，用于为发票添加照片。';

  @override
  String get accessibilityPurchaseBillsAdminOnlyLabel =>
      'Purchase Bills & Suppliers: Admins Only';

  @override
  String get accessibilityPurchaseBillsAdminOnlySubtitle =>
      'Hides the Purchase Bills and Suppliers menus from non-admin users.';

  @override
  String get cashExchangeCashLabel => '现金';

  @override
  String get cashExchangeUpiBankLabel => 'UPI/银行';

  @override
  String get cashExchangeTotalLabel => '总余额';

  @override
  String get cashExchangeIncomeTodayLabel => '服务收入（今天）';

  @override
  String get cashExchangeIncomeMonthLabel => '服务收入（本月）';

  @override
  String get reportsServiceIncomeLabel => '服务收入';

  @override
  String get reportsTxnsLabel => '交易笔数';

  @override
  String get reportsInvoiceProfitLabel => '发票利润';

  @override
  String get reportsTransactionsLabel => '交易';

  @override
  String get reportsCashExchangeTypeLabel => '现金兑换';

  @override
  String get reportsCountColumnLabel => '数量';

  @override
  String get cashExchangeExpensesMonthLabel => '支出（本月）';

  @override
  String get cashExchangeSetupTitle => '设置期初余额';

  @override
  String get cashExchangeSetupMessage =>
      '输入您在此日期持有的现金和 UPI/银行金额。自此日期起的发票付款将计入余额。';

  @override
  String get cashExchangeSetupAdminOnlyMessage => '请管理员设置期初余额。';

  @override
  String get cashExchangeUpiToCash => 'UPI → 现金';

  @override
  String get cashExchangeCashToUpi => '现金 → UPI';

  @override
  String get cashExchangeExpense => '支出';

  @override
  String get cashExchangeWithdrawal => '提取';

  @override
  String get cashExchangeBankDeposit => '银行存款';

  @override
  String get cashExchangeOpeningBalance => '期初余额';

  @override
  String get cashExchangeAdjustment => '调整';

  @override
  String get cashExchangeInvoicePayment => '发票付款';

  @override
  String get cashExchangeAmountLabel => '金额';

  @override
  String get cashExchangeFeeLabel => '服务费';

  @override
  String get cashExchangeFeePaidByLabel => '服务费支付方式';

  @override
  String get cashExchangeFromAccountLabel => '支付账户';

  @override
  String get cashExchangeCustomerNameLabel => '客户名称（可选）';

  @override
  String get cashExchangeCustomerSearchHint => '搜索客户或输入新名称';

  @override
  String get cashExchangeCustomerPhoneLabel => '电话（可选）';

  @override
  String get cashExchangeNotesLabel => '备注（可选）';

  @override
  String get cashExchangeDateTimeLabel => '日期和时间';

  @override
  String get cashExchangeDateLabel => '日期';

  @override
  String get cashExchangeCashDeltaLabel => '现金变动（+ / −）';

  @override
  String get cashExchangeUpiDeltaLabel => 'UPI/银行变动（+ / −）';

  @override
  String get cashExchangeDeleteTitle => '删除记录';

  @override
  String get cashExchangeDeleteMessage => '删除此记录？余额将重新计算。';

  @override
  String get cashExchangeEditTitle => '编辑记录';

  @override
  String get cashExchangeEdited => '已编辑';

  @override
  String get cashExchangeHistoryTitle => '修改历史';

  @override
  String get cashExchangeHistoryCurrent => '当前';

  @override
  String cashExchangeHistoryEdited(String user, String date) {
    return '$user 编辑 · $date';
  }

  @override
  String cashExchangeHistoryDeleted(String user, String date) {
    return '$user 删除 · $date';
  }

  @override
  String get cashExchangeChangeLog => '更改记录';

  @override
  String get cashExchangeDeleted => '已删除';

  @override
  String get cashExchangeNoChanges => '没有更改记录。';

  @override
  String get cashExchangeChangeFailed => '此记录已无法更改。它可能已被删除，或已超过 24 小时的编辑期限。';

  @override
  String get cashExchangeEmpty => '此期间没有记录。';

  @override
  String get cashExchangePeriodToday => '今天';

  @override
  String get cashExchangePeriodMonth => '本月';

  @override
  String get cashExchangePeriodAll => '全部时间';

  @override
  String get cashExchangePeriodCustom => '自定义日期';

  @override
  String get cashExchangeShowingLabel => '显示';

  @override
  String get cashExchangeChangeDates => '更改日期';

  @override
  String get cashExchangeClosingBalance => '期末余额';

  @override
  String get cashExchangeShowBalances => '显示余额';

  @override
  String get cashExchangeHideBalances => '隐藏余额';

  @override
  String get cashExchangeAllTypes => '所有类型';

  @override
  String cashExchangeSummaryUpiToCash(
      String amount, String fee, String method) {
    return '客户通过 UPI/银行发送 $amount • 您支付现金 $amount • 服务费 $fee，通过 $method';
  }

  @override
  String cashExchangeSummaryCashToUpi(
      String amount, String fee, String method) {
    return '客户支付现金 $amount • 您通过 UPI/银行发送 $amount • 服务费 $fee，通过 $method';
  }

  @override
  String cashExchangeLowBalanceWarning(String balance, String account) {
    return '$account 中仅有 $balance 可用。';
  }

  @override
  String get customerInfoButtonTooltip => '查看联系方式';

  @override
  String get customerInfoButtonNoContactMessage => '暂无联系方式。';

  @override
  String get updateDialogTitle => '有可用更新';

  @override
  String get updateDialogBodyMessage => 'invoiso 有新版本可用。请访问下载页面获取最新版本。';

  @override
  String get pageSizeA4Label => '标准 A4';

  @override
  String get pageSizeA5Label => '标准 A5';

  @override
  String get pageSizeA6Label => '标准 A6';

  @override
  String get pageSizeThermal80Label => '热敏纸 80mm';

  @override
  String get pageSizeThermal58Label => '热敏纸 58mm';

  @override
  String get dateFormatDdmmyyyyLabel => 'DD/MM/YYYY（例如 15/04/2026）';

  @override
  String get dateFormatMmddyyyyLabel => 'MM/DD/YYYY（例如 04/15/2026）';

  @override
  String get dateFormatDdMmmyyyyLabel => 'DD MMM YYYY（例如 15 Apr 2026）';

  @override
  String get dateFormatYyyymmddLabel => 'YYYY-MM-DD（例如 2026-04-15）';

  @override
  String get sizeXSmallLabel => '特小';

  @override
  String get sizeSmallLabel => '小';

  @override
  String get sizeMediumLabel => '中';

  @override
  String get sizeLargeLabel => '大';

  @override
  String get sizeXLargeLabel => '特大';

  @override
  String get shortcutNewInvoiceDescription => '新建发票（从仪表盘）／重置表单（在创建发票中）';

  @override
  String get shortcutSaveInvoiceDescription => '保存／创建发票';

  @override
  String get shortcutAddProductDescription => '向发票添加产品';

  @override
  String get shortcutAddCustomItemDescription => '添加自定义项目';

  @override
  String get shortcutPreviewPdfDescription => '预览发票 PDF';

  @override
  String get shortcutPrintPdfDescription => '生成／打印发票 PDF';

  @override
  String supplierMgmtLoadErrorMessage(String error) {
    return '加载供应商失败：$error';
  }

  @override
  String get supplierMgmtAddedMessage => '供应商添加成功！';

  @override
  String get supplierMgmtUpdatedMessage => '供应商更新成功！';

  @override
  String supplierMgmtSaveErrorMessage(String error) {
    return '保存供应商时出错：$error';
  }

  @override
  String supplierMgmtOutstandingLabel(String amount) {
    return '未结：$amount';
  }

  @override
  String supplierMgmtMoveToTrashBody(String name) {
    return '将“$name”移至回收站？现有采购账单仍会显示已保存的供应商名称。';
  }

  @override
  String get supplierMgmtMovedToTrashMessage => '供应商已移至回收站。';

  @override
  String get supplierMgmtRestoredMessage => '供应商已恢复。';

  @override
  String get supplierMgmtAddSupplierButton => '添加供应商';

  @override
  String get supplierMgmtTitle => '供应商';

  @override
  String get supplierMgmtSubtitle => '管理您向其采购库存的供应商';

  @override
  String get supplierMgmtSearchHint => '按名称、电话或GSTIN搜索供应商…';

  @override
  String get supplierMgmtColSupplier => '供应商';

  @override
  String get supplierMgmtColGstin => 'GSTIN';

  @override
  String supplierMgmtTotalCountLabel(int count) {
    return '共计：$count';
  }

  @override
  String get supplierMgmtNoSuppliersYetMessage => '尚无供应商';

  @override
  String get supplierMgmtNoSuppliersMatchMessage => '没有符合搜索条件的供应商';

  @override
  String get supplierMgmtAddNewTitle => '添加新供应商';

  @override
  String get supplierMgmtEditTitle => '编辑供应商';

  @override
  String get supplierMgmtSaveChangesButton => '保存更改';

  @override
  String get supplierMgmtTaxVatNumberLabel => '税务/增值税号（GSTIN）';

  @override
  String purchaseBillMgmtLoadErrorMessage(String error) {
    return '加载采购账单失败：$error';
  }

  @override
  String get purchaseBillMgmtAlreadyFullyPaidMessage => '此账单已全部付清。';

  @override
  String purchaseBillMgmtMoveToTrashBody(String billNumber) {
    return '将账单“$billNumber”移至回收站？库存将被冲销。';
  }

  @override
  String get purchaseBillMgmtMovedToTrashMessage => '采购账单已移至回收站。';

  @override
  String get purchaseBillMgmtRestoredMessage => '采购账单已恢复。';

  @override
  String get purchaseBillMgmtSortByTitle => '排序方式';

  @override
  String get purchaseBillMgmtSortDateNewest => '日期（最新在前）';

  @override
  String get purchaseBillMgmtSortDateOldest => '日期（最早在前）';

  @override
  String get purchaseBillMgmtSortSupplierAZ => '供应商（A-Z）';

  @override
  String get purchaseBillMgmtSortSupplierZA => '供应商（Z-A）';

  @override
  String get purchaseBillMgmtSortAmountHighest => '金额（从高到低）';

  @override
  String get purchaseBillMgmtSortAmountLowest => '金额（从低到高）';

  @override
  String get purchaseBillMgmtFilterTitle => '筛选采购账单';

  @override
  String get purchaseBillMgmtPaymentStatusLabel => '付款状态';

  @override
  String get purchaseBillMgmtSearchHint => '按账单号或供应商搜索…';

  @override
  String get purchaseBillMgmtNewBillButton => '新建采购账单';

  @override
  String get purchaseBillMgmtColBill => '账单';

  @override
  String get purchaseBillMgmtColBalance => '余额';

  @override
  String purchaseBillMgmtTotalCountLabel(int count) {
    return '共计：$count';
  }

  @override
  String get purchaseBillMgmtNoBillsFoundTitle => '未找到采购账单';

  @override
  String get purchaseBillMgmtCreateFirstMessage => '创建您的第一张采购账单以开始使用';

  @override
  String get purchaseBillMgmtTryAdjustingMessage => '请尝试调整搜索或筛选条件';

  @override
  String get purchaseBillMgmtTitle => '采购账单';

  @override
  String get purchaseBillMgmtUnknownSupplierLabel => '未知供应商';

  @override
  String get purchaseBillMgmtNotesSectionLabel => '备注';

  @override
  String get purchaseBillMgmtItemsSectionLabel => '项目';

  @override
  String get purchaseBillMgmtGrandTotalLabel => '总计';

  @override
  String get purchaseBillMgmtBillDetailsTitle => '账单详情';

  @override
  String get purchaseBillMgmtExistingSupplierLabel => '现有供应商';

  @override
  String get purchaseBillMgmtWalkInSupplierLabel => '临时供应商';

  @override
  String get purchaseBillMgmtSupplierRequiredLabel => '供应商 *';

  @override
  String get purchaseBillMgmtBillNumberOptionalLabel => '账单号（可选）';

  @override
  String get purchaseBillMgmtAutoGenerateHint => '自动生成';

  @override
  String get purchaseBillMgmtBillDateRequiredLabel => '账单日期 *';

  @override
  String get purchaseBillMgmtPickDateTooltip => '选择日期';

  @override
  String get purchaseBillMgmtAddAnyNotesHint => '添加备注';

  @override
  String get purchaseBillMgmtAttachmentOptionalLabel => '附件（可选）';

  @override
  String get purchaseBillMgmtAttachFileHint => '附加文件';

  @override
  String get purchaseBillMgmtBrowseTooltip => '浏览';

  @override
  String get purchaseBillMgmtSelectSupplierMessage => '请选择供应商或切换为临时供应商。';

  @override
  String get purchaseBillMgmtEnterSupplierNameMessage => '请输入供应商名称。';

  @override
  String get purchaseBillMgmtAddAtLeastOneItemMessage => '请至少添加一个项目。';

  @override
  String get purchaseBillMgmtUpdatedMessage => '采购账单已更新！';

  @override
  String get purchaseBillMgmtCreatedMessage => '采购账单已创建！';

  @override
  String get purchaseBillMgmtDraftSavedMessage => '草稿已保存 — 库存未更新';

  @override
  String purchaseBillMgmtSaveErrorMessage(String error) {
    return '保存采购账单时出错：$error';
  }

  @override
  String get purchaseBillMgmtEnterNameMessage => '请输入名称';

  @override
  String get purchaseBillMgmtAddCustomItemTitle => '添加自定义项目';

  @override
  String get purchaseBillMgmtDescriptionOptionalLabel => '描述（可选）';

  @override
  String get purchaseBillMgmtQuantityLabel => '数量';

  @override
  String get purchaseBillMgmtCostPerUnitLabel => '单位成本';

  @override
  String get purchaseBillMgmtCostIncludesTaxLabel => '单位成本已含税';

  @override
  String get purchaseBillMgmtDiscountPercentLabel => '折扣 %';

  @override
  String get purchaseBillMgmtSaleRateLabel => '销售价 (PTR)';

  @override
  String get purchaseBillMgmtBatchAutoTooltip => '生成批号';

  @override
  String get purchaseBillMgmtBatchRequiredMessage => '请输入批号';

  @override
  String get invoiceBatchPickerTitle => '选择批次';

  @override
  String invoiceBatchExpiredConfirm(String batch, String expiry) {
    return '批次 $batch 已过期（$expiry）。仍要销售吗？';
  }

  @override
  String invoiceBatchShortMessage(String batch, num stock, num qty) {
    return '批次 $batch 仅剩 $stock，需要 $qty。将其余数量分配到后续批次（先到期的优先），还是仍然添加？';
  }

  @override
  String get invoiceBatchSplitButton => '分配到多个批次';

  @override
  String get invoiceBatchChangeButton => '更换批次';

  @override
  String get productBatchesTitle => '批次';

  @override
  String get productBatchesAddButton => '添加批次';

  @override
  String get productBatchesEditTitle => '编辑批次';

  @override
  String get productBatchesAdjustTitle => '调整库存';

  @override
  String get productBatchesNewStockLabel => '新库存';

  @override
  String get productBatchesReasonLabel => '原因（可选）';

  @override
  String get productBatchesOpeningStockLabel => '期初库存';

  @override
  String get productBatchesNumberTakenMessage => '此产品已有该编号的批次';

  @override
  String get productBatchesTrackLabel => '为此产品记录批次';

  @override
  String get productBatchesEmptyMessage => '暂无批次';

  @override
  String get productBatchesNegativeTooltip => '低于零：此批次出库多于入库——请检查或调整库存';

  @override
  String get productBatchesManagedHelper => '各批次合计——请在“批次”中修改';

  @override
  String get productBatchesMrpHelper =>
      '取自最先到期且有库存的批次——此处不可编辑。显示 0 或空白？请在“批次”中为该批次设置 MRP。';

  @override
  String productBatchesFilterWithStock(int count) {
    return '有库存 ($count)';
  }

  @override
  String productBatchesFilterExpired(int count) {
    return '已过期 ($count)';
  }

  @override
  String productBatchesFilterAll(int count) {
    return '全部 ($count)';
  }

  @override
  String get productBatchesSearchHint => '搜索批号';

  @override
  String get productBatchesNoMatchMessage => '没有匹配的批次。';

  @override
  String get productBatchesTrackOffTitle => '停止为此产品按批次管理？';

  @override
  String get productBatchesTrackOffBody =>
      '其库存将变为可在产品上编辑的单个数字。批次会保留；重新开启时差额计入 OPENING。';

  @override
  String get productBatchesTrackOffButton => '停止按批次管理';

  @override
  String get productBatchesNotTrackedMessage => '此产品不按批次管理——库存为单个数字。';

  @override
  String get productBatchesTrackOnButton => '按批次管理';

  @override
  String get invoiceBatchNewButton => '新批次';

  @override
  String get productMgmtExportBatchesButton => '导出批次';

  @override
  String get productMgmtCsvBatchStockNote =>
      '已按批次管理的现有产品将忽略库存（按批次记录）；新产品的库存将成为其第一个批次。';

  @override
  String get reportsInventoryValuationTab => '估值';

  @override
  String get reportsNearExpiryTab => '临近过期';

  @override
  String get reportsBatchStockTab => '批次库存';

  @override
  String reportsExpiringWithinDaysLabel(int days) {
    return '$days 天内过期';
  }

  @override
  String get reportsExpiredBatchesLabel => '已过期';

  @override
  String reportsNearExpiryTitle(int days) {
    return '已过期或 $days 天内过期的批次';
  }

  @override
  String reportsDaysOption(int days) {
    return '$days 天';
  }

  @override
  String get reportsNoNearExpiryMessage => '此期间没有已过期或临近过期的批次。';

  @override
  String get reportsBatchStockTitle => '按批次库存';

  @override
  String get reportsNoBatchStockMessage => '没有批次有库存。';

  @override
  String get dashboardBatchExpiryTitle => '批次过期';

  @override
  String dashboardBatchesExpiringLabel(int count) {
    return '$count 个 30 天内过期';
  }

  @override
  String dashboardBatchesExpiredLabel(int count) {
    return '$count 个已过期';
  }

  @override
  String get purchaseBillMgmtEnterItemNameMessage => '请输入项目名称';

  @override
  String get purchaseBillMgmtInvalidValueMessage => '无效';

  @override
  String get purchaseBillMgmtEditItemTitle => '编辑项目';

  @override
  String get purchaseBillMgmtEditItemTooltip => '编辑项目';

  @override
  String get purchaseBillMgmtRemoveItemTooltip => '删除项目';

  @override
  String get purchaseBillMgmtNoItemsAddedMessage => '尚未添加任何项目';

  @override
  String purchaseBillMgmtLastCostLabel(String amount) {
    return '最近成本：$amount';
  }

  @override
  String get purchaseBillMgmtSearchProductsHint => '搜索要添加的产品…';

  @override
  String get purchaseBillMgmtCustomBadgeLabel => '自定义';

  @override
  String get purchaseBillMgmtQtyDetailLabel => '数量';

  @override
  String get purchaseBillMgmtUnitCostDetailLabel => '单位成本';

  @override
  String purchaseBillMgmtTaxInclusiveLabel(String rate) {
    return '$rate% 含税';
  }

  @override
  String get purchaseBillMgmtNetCostDetailLabel => '净成本';

  @override
  String get purchaseBillMgmtEditPurchaseBillTitle => '编辑采购账单';

  @override
  String get purchaseBillMgmtUpdateSubtitle => '更新此采购账单';

  @override
  String get purchaseBillMgmtCreateSubtitle => '为您的供应商创建新的采购账单';

  @override
  String get purchaseBillMgmtSaveDraftButton => '保存草稿';

  @override
  String get purchaseBillMgmtSavePurchaseBillButton => '保存采购账单';

  @override
  String get purchaseBillMgmtSelectSupplierFromListMessage => '从列表中选择供应商';

  @override
  String get purchaseBillMgmtSearchSupplierHint => '搜索供应商';

  @override
  String get purchaseBillMgmtColItem => '项目';

  @override
  String get purchaseBillMgmtColCost => '成本';

  @override
  String get purchaseBillMgmtColTaxPercent => '税率 %';

  @override
  String get purchaseBillMgmtPaymentRecordedMessage => '付款已记录。';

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
  String get deliveryNotesSettingTitle => '送货单';

  @override
  String get deliveryNotesSettingSubtitle =>
      '添加送货单菜单，用于记录发给客户的货物（可从发票创建或在开票前创建），并可转换为发票。';

  @override
  String get accessibilityBatchStockLabel => '按批次管理库存';

  @override
  String get accessibilityBatchStockSubtitle =>
      '按批次记录库存，每个批次有自己的有效期和 MRP。采购时录入批次，开票时选择批次（最早到期的优先）。';

  @override
  String get batchStockEnableDialogTitle => '开启按批次管理库存？';

  @override
  String get batchStockEnableDialogMessage =>
      '每个产品的当前库存将成为它的第一个批次（使用其批号，或 OPENING）。服务和无限库存产品不受影响。之后可以关闭；批次会保留。';

  @override
  String get batchStockEnableButton => '开启';

  @override
  String batchStockEnabledMessage(int count) {
    return '已为 $count 个产品开启按批次管理库存';
  }

  @override
  String get deliveryNotePrefixLabel => '送货单前缀';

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
  String get invoiceMgmtCancelVoidAction => '取消 / 作废';

  @override
  String get invoiceMgmtDeclineReturnStockLabel => '将所有商品归还库存';

  @override
  String get invoiceMgmtDeclineReturnStockHint => '如果货物未退回（损坏、已使用或客户保留），请取消勾选。';

  @override
  String get invoiceMgmtDeclinedNoStockMessage => '销售已作废，库存未变。';

  @override
  String get invoiceMgmtTrashNoStockHint => '移至回收站不会归还库存。要取消销售，请使用“取消 / 作废”。';

  @override
  String get amountSeparatorLabel => '数字格式';

  @override
  String get amountSeparatorNoneLabel => '无分隔符（1234567.89）';

  @override
  String get amountSeparatorInternationalLabel => '国际（1,234,567.89）';

  @override
  String get amountSeparatorIndianLabel => '印度（12,34,567.89）';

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
  String get pdfLayoutPreviewGenerating => '预览仍在生成中，请稍候...';

  @override
  String pdfLayoutPrintError(String error) {
    return '打印错误：$error';
  }

  @override
  String get pdfLayoutRemoveTitle => '移除自定义布局';

  @override
  String pdfLayoutRemoveConfirm(String name) {
    return '确定要移除“$name”吗？默认模板无法移除。';
  }

  @override
  String pdfLayoutRemovedSnackbar(String name) {
    return '已移除布局“$name”';
  }

  @override
  String get pdfLayoutAddTitle => '添加模板';

  @override
  String get pdfLayoutAddSubtitle => '导入或创建布局、安装 Invoiso Template，或输入许可证密钥。';

  @override
  String get pdfLayoutCreateEditJsonTitle => '创建 / 编辑 JSON';

  @override
  String get pdfLayoutCreateEditJsonSubtitle => '粘贴或编辑布局配置，并实时校验';

  @override
  String get pdfLayoutImportFileTitle => '从 JSON 文件导入';

  @override
  String get pdfLayoutImportFileSubtitle => '从设备中选择 .json 文件';

  @override
  String get pdfLayoutSaveCurrentTitle => '将当前设置保存为布局';

  @override
  String get pdfLayoutSaveCurrentSubtitle => '根据当前选项创建可重复使用的模板';

  @override
  String get pdfLayoutDefaultName => '我的自定义布局';

  @override
  String get pdfLayoutDefaultDescription => '具有个人风格的自定义模板';

  @override
  String get pdfLayoutTooLarge => '布局过大（最大 512 KB）。';

  @override
  String get pdfLayoutCreateFromJsonTitle => '从 JSON 创建布局';

  @override
  String get pdfLayoutEditJsonTitle => '编辑布局 JSON';

  @override
  String get pdfLayoutEditJsonHelp => '编辑 JSON 配置。无效的 JSON 会被拒绝，且不会替换已保存的布局。';

  @override
  String get pdfLayoutPreviewButton => '预览';

  @override
  String get pdfLayoutSaveApplyButton => '保存并应用';

  @override
  String get pdfLayoutAppliedToPreview => '布局已应用到预览。请保存设置以启用。';

  @override
  String pdfLayoutCouldNotSave(String error) {
    return '无法保存布局：$error';
  }

  @override
  String get pdfLayoutJsonError => 'JSON 文件有误';

  @override
  String pdfLayoutImportedSnackbar(String name) {
    return '已成功导入自定义布局“$name”！';
  }

  @override
  String get pdfLayoutSaveAsTitle => '另存为自定义布局';

  @override
  String get pdfLayoutNameLabel => '布局名称';

  @override
  String get pdfLayoutDescriptionLabel => '描述';

  @override
  String get pdfLayoutSaveButton => '保存布局';

  @override
  String get pdfLayoutFallbackName => '自定义布局';

  @override
  String pdfLayoutSavedSnackbar(String name) {
    return '已保存自定义布局“$name”！';
  }

  @override
  String get pdfLayoutAddButton => '添加模板';

  @override
  String get pdfLayoutInsertedSection => '您添加的布局';

  @override
  String get pdfLayoutDefaultSection => '默认模板';

  @override
  String get pdfLayoutInsertButton => '插入布局';

  @override
  String get pdfLayoutPreviewModePdf => 'PDF';

  @override
  String get pdfLayoutPreviewModeMock => '示意图';

  @override
  String get pdfLayoutGeneratingPreview => '正在生成精确的打印预览...';

  @override
  String get pdfLayoutEditTooltip => '编辑布局 JSON';

  @override
  String get pdfLayoutRemoveTooltip => '移除添加的布局';

  @override
  String get pdfLayoutInsertedBadge => '已添加';

  @override
  String get pdfLayoutPaperSizeLocked => '纸张尺寸由所选的自定义模板决定。';

  @override
  String get pdfSettingsRepeatTableHeaderLabel => '在每页重复表头';

  @override
  String get licencesTitle => '许可证';

  @override
  String get licencesThisComputer => '本机';

  @override
  String get licencesActivationCodeLabel => '激活码';

  @override
  String get licencesActivationCodeHelp => '购买模板时请附上此代码。一个许可证适用于本机上的所有公司。';

  @override
  String get licencesCopy => '复制';

  @override
  String get licencesEnterKey => '输入许可证密钥';

  @override
  String get licencesGetMore => '获取更多模板…';

  @override
  String get licencesEmpty => '本机还没有模板许可证。';

  @override
  String get licencesOverdueBanner => '已有 30 天无法验证您的模板许可证。请连接互联网立即检查，或离线续期。';

  @override
  String get licencesPendingBanner => '许可证待验证：在检查成功之前，付费模板打印时会带有水印。';

  @override
  String get licencesTemplatesAll => '全部 Invoiso Templates（Template Pass）';

  @override
  String licencesLastCheck(String date) {
    return '上次检查：$date';
  }

  @override
  String licencesValidUntil(String date) {
    return '有效期至 $date';
  }

  @override
  String get licencesCheckNow => '立即检查';

  @override
  String get licencesRenewOffline => '离线续期';

  @override
  String get licencesDeactivate => '停用';

  @override
  String get licencesRemove => '移除';

  @override
  String get licencesDeactivateConfirm => '要从本机移除此许可证吗？之后可在另一台电脑上激活该密钥。';

  @override
  String get licencesDeactivated => '已从本机移除许可证';

  @override
  String get licencesStatusActive => '有效';

  @override
  String get licencesStatusOverdue => '检查逾期';

  @override
  String get licencesStatusPending => '待验证';

  @override
  String get licencesStatusRevoked => '已撤销';

  @override
  String get licencesStatusRefunded => '已退款';

  @override
  String get licencesStatusExpired => '已过期';

  @override
  String get licencesStatusMoved => '已转移到另一台电脑';

  @override
  String get licencesKeyDialogTitle => '输入许可证密钥';

  @override
  String get licencesKeyLabel => '许可证密钥';

  @override
  String get licencesEmailLabel => '购买时使用的电子邮件';

  @override
  String get licencesEmailHelp => '许可证发送到的电子邮件';

  @override
  String get licencesKeyHelp => '粘贴购买后收到的密钥，并输入购买时使用的电子邮件。它将激活本机。';

  @override
  String get licencesActivate => '激活';

  @override
  String get licencesActivated => '许可证已激活';

  @override
  String get licencesChecked => '许可证检查完成';

  @override
  String get licencesRenewTitle => '离线续期';

  @override
  String get licencesRenewStep1 => '1. 将此请求码通过电子邮件发送给我们：';

  @override
  String get licencesRenewStep2 => '2. 粘贴您收到的续期码：';

  @override
  String get licencesRenewCodeLabel => '续期码';

  @override
  String get licencesRenewed => '许可证已续期';

  @override
  String get licencesStartupReminder =>
      '已有 30 天无法验证您的模板许可证。请打开 设置 → 许可证 立即检查或离线续期。';

  @override
  String get licenceErrInvalidKey => '许可证密钥或电子邮件不正确。请检查两者后重试。';

  @override
  String get licenceErrActiveElsewhere => '此密钥正在另一台电脑上使用。请先在那台电脑或您的账户页面上停用它。';

  @override
  String get licenceErrBadGstin => '公司信息中的 GSTIN 无效。请更正后重试。';

  @override
  String get licenceErrBadActivationCode => '本机的激活码被拒绝。请联系我们。';

  @override
  String get licenceErrTooManyMoves => '此密钥在电脑之间转移次数过多。请联系我们。';

  @override
  String get licenceErrRevoked => '此许可证已被撤销。';

  @override
  String get licenceErrInvalidLicence => '无法验证此许可证。请联系我们。';

  @override
  String get licenceErrRefunded => '此许可证已退款。';

  @override
  String get licenceErrExpired => '此许可证已过期。';

  @override
  String get licenceErrMoved => '此许可证现已在另一台电脑上激活。';

  @override
  String get licenceErrRateLimited => '尝试次数过多。请等待几分钟后重试。';

  @override
  String get licenceErrNetwork => '无法连接许可证服务器。请检查网络连接后重试。';

  @override
  String get licenceErrInvalidRenewal => '此续期码无效。';

  @override
  String get licenceErrWrongLicence => '此续期码属于其他许可证或电脑。';

  @override
  String licenceErrUnknown(String code) {
    return '出现问题（$code）。';
  }

  @override
  String get storeTitle => 'Invoiso Templates';

  @override
  String get marketplaceTabTemplates => '模板';

  @override
  String get storeDownload => '下载';

  @override
  String get storeSubtitle =>
      '现成的发票设计。免费：在模板页面下载，然后在这里选择 添加模板 → 安装模板…。付费：在模板页面提交申请，我们会回复付款信息和您的许可证密钥。';

  @override
  String get storeOffline => '无法加载模板列表。请检查网络连接。';

  @override
  String get storeOfflineCached => '您已离线 — 显示上次保存的列表。';

  @override
  String get marketplaceSubtitle => '适合您业务的专业发票模板';

  @override
  String get marketplaceTabMine => '我的模板';

  @override
  String get storeSearchHint => '搜索模板…';

  @override
  String get storeFilterAll => '全部模板';

  @override
  String get storeFilterPaid => '付费';

  @override
  String get storeFeatured => '精选';

  @override
  String get storePreview => '预览';

  @override
  String get storeNoMatches => '没有符合搜索条件的模板。';

  @override
  String get storeMineEmpty => '您购买或安装的模板会显示在这里。';

  @override
  String get storeSamplePdf => '示例 PDF';

  @override
  String storeReviewCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 条评价',
    );
    return '$_temp0';
  }

  @override
  String storeDownloadCount(String count) {
    return '$count 次下载';
  }

  @override
  String get storeOpenWebsite => '打开网站';

  @override
  String get storeFree => '免费';

  @override
  String storeOfferUntil(String date) {
    return '优惠截至 $date';
  }

  @override
  String get storeLicensed => '已授权';

  @override
  String get storeComingSoon => '即将推出';

  @override
  String get storeBuy => '购买';

  @override
  String get storeGetFree => '免费下载';

  @override
  String get storeViewOnWebsite => '在网站上查看';

  @override
  String storeNoEmailApp(String email) {
    return '未找到电子邮件应用。请写信至 $email。';
  }

  @override
  String get pdfLayoutGetMoreTitle => '获取更多模板…';

  @override
  String get pdfLayoutGetMoreSubtitle => '浏览 Invoiso Templates 并购买设计';

  @override
  String get pdfStoreCardTitle => '获取更多模板';

  @override
  String pdfStoreCardSubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '可添加 $count 个设计',
      zero: '免费和付费发票设计',
    );
    return '$_temp0';
  }

  @override
  String get pdfLayoutEnterKeyTitle => '输入许可证密钥…';

  @override
  String get pdfLayoutEnterKeySubtitle => '激活您购买的模板';

  @override
  String get pdfPackInstallTitle => '安装模板…';

  @override
  String get pdfPackInstallSubtitle => '添加 Invoiso Template 文件（.invoiso）';

  @override
  String get pdfPackStatusFree => '免费';

  @override
  String get pdfPackStatusLicensed => '已授权';

  @override
  String get pdfPackStatusPending => '许可证待验证';

  @override
  String get pdfPackStatusUnavailable => '无法打开';

  @override
  String pdfPackVersion(int version) {
    return '版本 $version';
  }

  @override
  String get pdfFixedSignatureNote => '此模板的签名位置固定，“签名位置”设置不适用。';

  @override
  String pdfPackUpdated(String name, int version) {
    return '$name 已更新到版本 $version';
  }

  @override
  String pdfPackAlreadyInstalled(String name) {
    return '$name 已安装';
  }

  @override
  String pdfPackOlderThanInstalled(String name) {
    return '已安装更新版本的 $name';
  }

  @override
  String get pdfPackNotSupported =>
      '此版本的 Invoiso 无法打开 Invoiso Templates。请从 invoiso.co.in 下载官方应用。';

  @override
  String get pdfPackNotGenuine => '这不是正版 Invoiso 模板文件。';

  @override
  String get pdfPackNeedsAppUpdate => '此模板需要更新版本的 Invoiso。请更新应用。';

  @override
  String pdfPackLicenceNeeded(String name) {
    return '更新 $name 需要许可证。已保留已安装的版本。';
  }

  @override
  String get pdfPackInstalledTitle => '模板已安装';

  @override
  String pdfPackUseNow(String name) {
    return '$name 已安装。现在使用吗？';
  }

  @override
  String get pdfPackUseButton => '使用';

  @override
  String get pdfPackLaterButton => '稍后';

  @override
  String get pdfPackRemoveTooltip => '移除模板';

  @override
  String pdfPackRemoveConfirm(String name) {
    return '要从本机移除 $name 吗？使用它的公司将改用内置模板打印。您以后可以重新安装。';
  }

  @override
  String pdfPackRemoved(String name) {
    return '已移除 $name';
  }

  @override
  String get storeInstalled => '已安装';

  @override
  String get pdfPackNoJsonCopy => '选中 Invoiso Template 时不可用';

  @override
  String get storeDownloadFromAccount => '从账户页面下载';

  @override
  String licencesEndedReminder(String names, String reason) {
    return '$names 的许可证：$reason。该模板已无法使用；发票将使用内置模板。请查看 设置 → 许可证。';
  }

  @override
  String get licencesStatusTrialNeedsCheck => '试用 – 需要联网';

  @override
  String get pdfPackStatusNeedsLicence => '需要许可证';

  @override
  String get pdfPackStatusTrialEnded => '试用已结束';

  @override
  String pdfPackStatusTrialUntil(String date) {
    return '试用 · $date 结束';
  }

  @override
  String licencesTrialOfflineReminder(String names) {
    return '$names 的试用需要联网。请连接此电脑以继续使用。';
  }

  @override
  String get settingsNavColumnLabelsLabel => '列名称';

  @override
  String get columnLabelsScreenTitle => '自定义列名称';

  @override
  String get columnLabelsIntro => '重命名发票、报价单、收据和贷项/借项通知单中商品表格的列标题。留空则使用默认名称。';

  @override
  String get columnLabelsWarning =>
      '请使用简短的名称（最多 20 个字符）。过长的名称可能放不进列中，并破坏发票版面，尤其是 A5、A6 和热敏小票。';

  @override
  String get columnLabelsScopeNote => '适用于所有模板（包括市场模板）和热敏小票。留空的项目，模板保留其自己的标题。';

  @override
  String get columnLabelsMetadataNote => '在发票设置 → 产品元数据列中开启的额外产品列。仅在 A4 模板上打印。';

  @override
  String get columnLabelsQtyNote => '数量名称会随每张新发票保存。其他名称适用于所有 PDF，包括已有发票。';

  @override
  String get columnLabelsSavedMessage => '列名称已保存。';

  @override
  String get columnLabelsSuggestionsTooltip => '建议';

  @override
  String columnLabelsDefaultHint(String name) {
    return '默认：$name';
  }

  @override
  String get columnLabelsSlNoLabel => '序号列';

  @override
  String get columnLabelsItemLabel => '商品列';

  @override
  String get columnLabelsHsnLabel => 'HSN/SAC 列';

  @override
  String get columnLabelsPriceLabel => '价格列';

  @override
  String get columnLabelsTaxLabel => '税额列';

  @override
  String get columnLabelsDiscountLabel => '折扣列';

  @override
  String get columnLabelsTotalLabel => '合计列';

  @override
  String get authInstallationIdCopied => '安装 ID 已复制到剪贴板。';

  @override
  String get authCopyInstallationIdTooltip => '复制安装 ID';

  @override
  String get authShareInstallationId => '请将下方的安装 ID 发给客服，以获取响应码。';

  @override
  String get authInvalidOrExpiredCode => '代码无效或已过期。';

  @override
  String authTooManyTries(String time) {
    return '错误次数过多，请在 $time 后重试。';
  }

  @override
  String get authBackToLogin => '返回登录';

  @override
  String get authLoading => '加载中...';

  @override
  String get authResponseCodeLabel => '响应码';

  @override
  String get authRecoveryCodeLabel => '恢复码';

  @override
  String get authUsernameLabel => '用户名';

  @override
  String get authNewPasswordMinLabel => '新密码（至少 8 个字符）';

  @override
  String get authConfirmNewPasswordLabel => '确认新密码';

  @override
  String get authPasswordTooShort => '新密码至少需要 8 个字符。';

  @override
  String get authPasswordSameAsUsername => '密码不能与用户名相同。';

  @override
  String get authPasswordsDoNotMatch => '两次输入的密码不一致。';

  @override
  String authCompanyLine(String name) {
    return '公司：$name';
  }

  @override
  String get loginForgotUsername => '忘记用户名？';

  @override
  String get loginForgotPassword => '忘记密码？';

  @override
  String get loginCantSignIn => '无法登录？';

  @override
  String get loginFindMyUsername => '找回用户名';

  @override
  String get loginResetMyPassword => '重置密码';

  @override
  String get forgotUsernameTitle => '找回用户名';

  @override
  String get forgotUsernameIntro => '请输入一项您自己填写过的信息：公司信息中的公司邮箱或电话，或您的密码。';

  @override
  String get forgotUsernameEmailTab => '邮箱';

  @override
  String get forgotUsernamePhoneTab => '电话';

  @override
  String get forgotUsernamePasswordTab => '密码';

  @override
  String get forgotUsernameEmailLabel => '公司邮箱';

  @override
  String get forgotUsernamePhoneLabel => '公司电话';

  @override
  String get forgotUsernamePasswordLabel => '您的密码';

  @override
  String get forgotUsernameFillField => '请填写此项。';

  @override
  String get forgotUsernameNoMatch => '此公司下未找到匹配项。请检查登录界面所选的公司。';

  @override
  String get forgotUsernameFoundOne => '您的用户名是：';

  @override
  String get forgotUsernameFoundMany => '找到的用户名：';

  @override
  String get forgotUsernameUseThis => '使用此用户名';

  @override
  String get forgotUsernameFindButton => '查找用户名';

  @override
  String get forgotUsernameAskSupportLink => '以上都不记得？向客服获取代码';

  @override
  String get forgotUsernameUseOtherLink => '改用邮箱、电话或密码';

  @override
  String get forgotPasswordTitle => '重置密码';

  @override
  String get forgotPasswordRecoveryTab => '恢复码';

  @override
  String get forgotPasswordSupportTab => '联系客服';

  @override
  String get forgotPasswordRecoveryIntro => '请输入用户名和您保存的恢复码。没有恢复码？请选择“联系客服”。';

  @override
  String get forgotPasswordEnterUsernameAndResponse => '请输入用户名和响应码。';

  @override
  String get forgotPasswordEnterUsernameAndRecovery => '请输入用户名和恢复码。';

  @override
  String get forgotPasswordStillLoading => '请稍候，正在加载安装信息。';

  @override
  String get forgotPasswordWrongRecovery => '用户名或恢复码错误。';

  @override
  String get forgotPasswordVerified => '验证成功。请输入新密码。';

  @override
  String forgotPasswordResettingFor(String name) {
    return '正在重置以下公司的登录：$name';
  }

  @override
  String get forgotPasswordVerify => '验证';

  @override
  String get forgotPasswordSetNew => '设置新密码';

  @override
  String get forgotPasswordResetDone => '密码已重置，请登录。';

  @override
  String get forgotPasswordResetFailed => '重置密码失败，请重试。';

  @override
  String get recoveryCodePromptTitle => '创建恢复码';

  @override
  String get recoveryCodePromptBody => '如果您忘记了密码，可以用恢复码自行重置，无需联系客服。只需一分钟。';

  @override
  String get recoveryCodeLater => '稍后';

  @override
  String get recoveryCodeCreateNow => '立即创建';

  @override
  String get recoveryCodeTitle => '您的恢复码';

  @override
  String recoveryCodeIntro(String username) {
    return '如果您忘记了“$username”的密码，可在“忘记密码？”中使用此代码设置新密码。此代码只显示一次，请立即保存。';
  }

  @override
  String get recoveryCodeCopy => '复制代码';

  @override
  String get recoveryCodeCopied => '恢复码已复制到剪贴板。';

  @override
  String get recoveryCodeSaveTxt => '另存为 .txt';

  @override
  String get recoveryCodeSaveDialogTitle => '保存恢复码';

  @override
  String get recoveryCodeSaved => '已保存。';

  @override
  String recoveryCodeSaveFailed(String error) {
    return '无法保存文件：$error';
  }

  @override
  String recoveryCodePrintFailed(String error) {
    return '无法打印：$error';
  }

  @override
  String get recoveryCodeWarning => '请妥善保管：任何拥有此代码的人都能重置该密码。创建新代码后，此代码将失效。';

  @override
  String get recoveryCodeSavedCheckbox => '我已保存此代码';

  @override
  String get recoveryCodeContinue => '继续';

  @override
  String get recoveryCodeFileTitle => 'Invoiso 恢复码';

  @override
  String recoveryCodeFileUsername(String name) {
    return '用户名：$name';
  }

  @override
  String recoveryCodeFileCode(String code) {
    return '代码：$code';
  }

  @override
  String recoveryCodeFileCreated(String date) {
    return '创建日期：$date';
  }

  @override
  String get recoveryCodeFileHowTo => '忘记密码？在登录界面点击“忘记密码？”并使用此代码。';

  @override
  String get recoveryCodeFilePrivate => '请妥善保管：任何拥有此代码的人都能重置该密码。';

  @override
  String get userMgmtRecoveryCodeButton => '恢复码';

  @override
  String get userMgmtNewRecoveryCodeTitle => '创建新的恢复码？';

  @override
  String get userMgmtNewRecoveryCodeBody => '您已有恢复码。创建新码后，旧码将失效。';

  @override
  String get userMgmtNewRecoveryCodeConfirm => '创建新代码';

  @override
  String invoiceMgmtRestoreSourceCancelledDeliveryNote(String number) {
    return '此发票移入回收站后，送货单 #$number 已被取消。发票将被恢复，但送货单仍为已取消状态，且不会与其关联。';
  }

  @override
  String invoiceMgmtRestoreSourceDeclinedQuotation(String number) {
    return '此发票移入回收站后，报价单 #$number 已被拒绝。发票将被恢复，但报价单仍为已拒绝状态，且不会与其关联。';
  }

  @override
  String get cloudOfflineBanner => '无网络连接——目前无法保存更改';

  @override
  String get cloudNotSentMessage => '无网络连接——未发送任何内容。恢复联网后请重试。';

  @override
  String get cloudUnknownOutcomeMessage =>
      '服务器回复前连接已断开。如果您正在保存内容，请先确认是否已保存，再重试。';

  @override
  String cloudImportStoppedMessage(int done, int total) {
    return '连接断开前已导入 $done/$total 条。';
  }

  @override
  String cloudImportStoppedAtLeastMessage(int done, int total) {
    return '连接断开前至少已导入 $done/$total 条。';
  }

  @override
  String get cloudImportAgainMessage =>
      '恢复联网后请再次导入同一文件：已导入的行会显示为重复项——请为它们选择“覆盖”，以保存其全部信息。';

  @override
  String get cloudImportUnmatchedCustomersMessage => '没有邮箱或电话的客户无法匹配，请先检查列表。';

  @override
  String get cloudImportUnmatchedSuppliersMessage =>
      '没有 GSTIN、电话或邮箱的供应商无法匹配，请先检查列表。';

  @override
  String get accessibilityMarkupLabel => '成本与加价';

  @override
  String get accessibilityMarkupSubtitle =>
      '根据成本计算售价：输入加价百分比，售价会自动填入。不会打印在发票上。';

  @override
  String get fieldMarkupPercentLabel => '加价 %';

  @override
  String get fieldLineCostLabel => '成本（不含税）';

  @override
  String get fieldNotOnInvoiceHelper => '不显示在发票上';

  @override
  String get accessibilityIdleLogoutLabel => '闲置时自动退出登录';

  @override
  String get accessibilityIdleLogoutSubtitle =>
      '在此时间内没有点击、按键或滚动则退出登录，未保存的内容会丢失。无 = 保持登录。';

  @override
  String accessibilityIdleLogoutMinutes(int count) {
    return '$count 分钟';
  }

  @override
  String get accessibilityIdleLogoutOneHour => '1 小时';

  @override
  String get backupAutoTitle => '自动备份';

  @override
  String get backupAutoOff => '关闭';

  @override
  String get backupAutoHourly => '每小时';

  @override
  String get backupAutoDaily => '每天';

  @override
  String get backupAutoWeekly => '每周';

  @override
  String get backupAutoMonthly => '每月';

  @override
  String backupAutoDayOfMonth(int day) {
    return '$day 日';
  }

  @override
  String get backupAutoNote =>
      '应用打开时运行；如果错过备份，下次登录时会询问您。保留最新的 5 个，以及最近 7 天每天各一个。您自己创建的备份永远不会被删除。';

  @override
  String get backupAutoNoneYet => '尚无自动备份';

  @override
  String backupAutoLast(String date) {
    return '上次自动备份：$date';
  }

  @override
  String backupAutoFailedMessage(String error) {
    return '自动备份失败：$error';
  }

  @override
  String get backupMissedTitle => '错过了备份';

  @override
  String get backupFailedTitle => '备份失败';

  @override
  String backupMissedBody(String date) {
    return '计划于 $date 的自动备份未完成，因为当时应用中未打开此公司。';
  }

  @override
  String get backupNowQuestion => '现在要备份吗？';

  @override
  String get backupNowButton => '立即备份';
}
