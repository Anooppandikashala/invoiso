// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appTitle => 'Invoiso';

  @override
  String get actionSave => 'Guardar';

  @override
  String get actionCancel => 'Cancelar';

  @override
  String get actionSkip => 'Omitir';

  @override
  String get actionNext => 'Siguiente';

  @override
  String get actionBack => 'Atrás';

  @override
  String get actionGetStarted => 'Comenzar';

  @override
  String get commonLanguage => 'Idioma';

  @override
  String get commonBeta => 'Beta';

  @override
  String get commonSystemDefault => 'Predeterminado del sistema';

  @override
  String get commonTheme => 'Tema';

  @override
  String get themeLight => 'Claro';

  @override
  String get themeDark => 'Oscuro';

  @override
  String get themeSystem => 'Sistema';

  @override
  String get onboardingStepCompanyTitle => 'Empresa';

  @override
  String get onboardingStepCompanySubtitle => 'Cuéntanos sobre tu empresa';

  @override
  String get onboardingStepInvoiceTitle => 'Configuración de facturas';

  @override
  String get onboardingStepInvoiceSubtitle =>
      'Configura cómo funcionan tus facturas';

  @override
  String get onboardingStepPurchaseBillsTitle =>
      'Facturas de compra y proveedores';

  @override
  String get onboardingStepPurchaseBillsSubtitle =>
      'Registra facturas de proveedores y compras de stock (opcional)';

  @override
  String get onboardingStepAppearanceTitle => 'Apariencia de la factura';

  @override
  String get onboardingStepAppearanceSubtitle =>
      'Elige un tamaño de página y una plantilla';

  @override
  String get onboardingStepDoneTitle => 'Todo listo';

  @override
  String get onboardingCompanyNameLabel => 'Nombre de la empresa';

  @override
  String get onboardingCountryLabel => 'País';

  @override
  String get onboardingLogoLabel => 'Logo de la empresa';

  @override
  String get onboardingCurrencyLabel => 'Moneda';

  @override
  String get onboardingDateFormatLabel => 'Formato de fecha';

  @override
  String get onboardingInvoiceStartingNumberLabel =>
      'Número inicial de factura';

  @override
  String get onboardingLeadingZerosLabel => 'Ceros a la izquierda';

  @override
  String get onboardingLeadingZerosSubtitle =>
      'Rellenar los números de factura a 8 dígitos (ej. 00000007)';

  @override
  String get onboardingDefaultTaxRateLabel =>
      'Tasa de impuesto predeterminada (%)';

  @override
  String get onboardingEnablePurchaseBillsSuppliersLabel =>
      'Habilitar Facturas de compra y Proveedores';

  @override
  String get onboardingEnablePurchaseBillsSuppliersSubtitle =>
      'Añade Facturas de compra y Proveedores al menú del panel. Puedes cambiarlo en cualquier momento en Configuración.';

  @override
  String get onboardingPageSizeLabel => 'Tamaño de página';

  @override
  String get onboardingTemplateLabel => 'Plantilla de factura';

  @override
  String get onboardingDoneHeadline => '¡Todo listo!';

  @override
  String get onboardingDoneBody =>
      'Los datos de tu empresa, facturas y plantilla están guardados. Puedes actualizarlos en cualquier momento desde Configuración.';

  @override
  String get splashInitErrorTitle => 'Error de inicialización';

  @override
  String splashInitErrorMessage(String error) {
    return 'Error al inicializar la base de datos.\n\n$error';
  }

  @override
  String get actionRetry => 'Reintentar';

  @override
  String loadFailedMessage(String error) {
    return 'No se pudieron cargar los datos: $error';
  }

  @override
  String get splashInitializingMessage => 'Inicializando la aplicación...';

  @override
  String get testGateNoInternetTitle =>
      'El instalador de prueba necesita acceso a internet para verificar.';

  @override
  String get testGateExpiredTitle => 'Esta compilación de prueba ha caducado.';

  @override
  String get testGateNoInternetSubtitle =>
      'Conéctate a internet e inténtalo de nuevo.';

  @override
  String testGateExpiredSubtitle(String email) {
    return 'Contacta con soporte: $email';
  }

  @override
  String get dashboardSessionExpiredMessage =>
      'Sesión expirada por inactividad.';

  @override
  String get dashboardUnknownTabLabel => 'Pestaña desconocida';

  @override
  String dashboardInvoiceLayoutTooltip(String layout) {
    return 'Diseño de factura: $layout — toca para más información';
  }

  @override
  String get dashboardLayoutNew => 'Nuevo';

  @override
  String get dashboardLayoutClassic => 'Clásico';

  @override
  String get dashboardInvoiceLayoutDialogTitle => 'Diseño de factura';

  @override
  String dashboardInvoiceLayoutDialogBody(String layout) {
    return 'Estás usando el diseño $layout de \"Nueva factura\". Puedes cambiarlo desde Configuración > Accesibilidad. Nota: cambiarlo a mitad de edición descarta los cambios no guardados de este formulario.';
  }

  @override
  String get actionClose => 'Cerrar';

  @override
  String get dashboardOpenSettingsAction => 'Abrir configuración';

  @override
  String get dashboardCollapseSidebarTooltip => 'Contraer barra lateral';

  @override
  String get dashboardExpandSidebarTooltip => 'Expandir barra lateral';

  @override
  String get navDashboard => 'Panel';

  @override
  String get navNewInvoice => 'Nueva factura';

  @override
  String get navInvoices => 'Facturas';

  @override
  String get navServices => 'Servicios de cambio de efectivo';

  @override
  String get navQuotations => 'Presupuestos';

  @override
  String get navReceipts => 'Recibos';

  @override
  String get navCreditNotes => 'Notas de crédito';

  @override
  String get navDebitNotes => 'Notas de débito';

  @override
  String get navCustomers => 'Clientes';

  @override
  String get navProducts => 'Productos';

  @override
  String get navReports => 'Informes';

  @override
  String get navPurchaseBills => 'Facturas de compra';

  @override
  String get navSuppliers => 'Proveedores';

  @override
  String get navSettings => 'Configuración';

  @override
  String get navMarketplace => 'Marketplace';

  @override
  String get navNewBadge => 'NUEVO';

  @override
  String get dashboardMarketplaceBannerTitle => 'Nuevo: tienda de plantillas';

  @override
  String get dashboardMarketplaceBannerSubtitle =>
      'Diseños de factura profesionales para su negocio, gratuitos y premium, listos para instalar.';

  @override
  String get dashboardMarketplaceBannerAction => 'Ver plantillas';

  @override
  String get dashboardRoleAdmin => 'Administrador';

  @override
  String get dashboardRoleUser => 'Usuario';

  @override
  String get dashboardSupportTooltip => 'Soporte';

  @override
  String get buyMeCoffeeLabel => 'Buy me a coffee';

  @override
  String get supportInvoisoTitle => 'Ayuda a Invoiso a crecer';

  @override
  String get supportInvoisoMessage =>
      'Si Invoiso te facilita el trabajo, considera contribuir a su desarrollo. Cada contribución nos ayuda a mejorar el proyecto y a mantenerlo gratis para todos.';

  @override
  String get supportCoffeeHint => 'Pago con tarjeta, cualquier país';

  @override
  String get supportGithubLabel => 'Patrocinar en GitHub';

  @override
  String get supportGithubHint => 'Requiere una cuenta de GitHub';

  @override
  String get supportUpiLabel => 'Contribuir por UPI';

  @override
  String get supportUpiHint => 'India, cualquier app UPI';

  @override
  String get supportLinkFailedMessage =>
      'No se pudo abrir el navegador. Copia este enlace y ábrelo tú mismo:';

  @override
  String get dashboardLogoutTooltip => 'Cerrar sesión';

  @override
  String get dashboardTestBuildBadge => 'VERSIÓN DE PRUEBA';

  @override
  String get dashboardTestBadgeShort => 'PRUEBA';

  @override
  String get dashboardKeyboardShortcutsTitle => 'Atajos de teclado';

  @override
  String get dashboardShortcutsBannerTitle => 'Nuevo: atajos de teclado';

  @override
  String get dashboardShortcutsBannerSubtitle =>
      'Ctrl+Q para una nueva factura, Ctrl+S para guardar, y más.';

  @override
  String get dashboardPurchaseBannerTitle =>
      'Nuevo: Facturas de compra y Proveedores';

  @override
  String get dashboardPurchaseBannerSubtitle =>
      'Registra facturas de proveedores, actualiza el stock automáticamente y controla lo que debes a cada proveedor.';

  @override
  String get dashboardPurchaseBannerAction => 'Activar';

  @override
  String get dashboardViewAllAction => 'Ver todo';

  @override
  String get dashboardLayoutBannerTitle => 'Nuevo: múltiples diseños de panel';

  @override
  String get dashboardLayoutBannerSubtitle =>
      'Cambia entre Predeterminado, Clásico, Bento y Feed simple usando el icono de cuadrícula arriba a la derecha.';

  @override
  String get actionGotIt => 'Entendido';

  @override
  String get dashboardThemeBannerTitle => 'Nuevo: modo oscuro';

  @override
  String get dashboardThemeBannerSubtitle =>
      'Seguimos puliéndolo — actívalo desde Configuración > Datos de la empresa y cuéntanos qué no se ve bien.';

  @override
  String dashboardSupportBannerTitle(String count) {
    return '¡Has creado $count facturas!';
  }

  @override
  String get dashboardSupportBannerReviewSubtitle =>
      '¿Te gusta Invoiso? Una reseña rápida ayuda mucho.';

  @override
  String get dashboardSupportBannerSupportSubtitle =>
      'Parece que Invoiso forma parte de tu flujo de trabajo. Si te ha resultado útil, considera apoyar el proyecto — cuando te parezca bien.';

  @override
  String get dashboardReviewAction => 'Reseñar';

  @override
  String get dashboardSupportAction => 'Contribuir';

  @override
  String get dashboardOverviewTitle => 'Resumen del panel';

  @override
  String get actionRefresh => 'Actualizar';

  @override
  String get helpSearchTooltip => 'Search Help & Settings';

  @override
  String dashboardOutOfStockCountLabel(int count) {
    return '$count sin stock';
  }

  @override
  String get dashboardRevenueCollectedLabel => 'Ingresos cobrados';

  @override
  String get dashboardOutstandingLabel => 'Pendiente';

  @override
  String dashboardOverdueCountLabel(int count) {
    return '$count vencidas';
  }

  @override
  String get dashboardRecentInvoicesTitle => 'Documentos recientes';

  @override
  String get dashboardLastFiveInvoicesLabel => 'Últimos 5 documentos';

  @override
  String get dashboardColDocumentNo => 'N.º de documento';

  @override
  String get dashboardColType => 'Tipo';

  @override
  String get dashboardNoInvoicesYetTitle => 'Aún no hay facturas';

  @override
  String get dashboardNoInvoicesYetSubtitle =>
      'Crea tu primera factura para verla aquí';

  @override
  String get actionView => 'Ver';

  @override
  String get actionEdit => 'Editar';

  @override
  String get actionDuplicate => 'Duplicar';

  @override
  String get actionPdfPreview => 'Vista previa del PDF';

  @override
  String get actionDownloadPdf => 'Descargar PDF';

  @override
  String get actionPrint => 'Imprimir';

  @override
  String get actionPayment => 'Pago';

  @override
  String get actionDelete => 'Eliminar';

  @override
  String get actionRecordPayment => 'Registrar pago';

  @override
  String dashboardDueDateLabel(String date) {
    return 'Vence: $date';
  }

  @override
  String get labelInvoice => 'Factura';

  @override
  String get labelQuotation => 'Presupuesto';

  @override
  String get labelReceipt => 'Recibo';

  @override
  String get labelDeliveryNote => 'Nota de entrega';

  @override
  String get deliveryNoteAgainstInvoiceLabel => 'Contra factura n.º';

  @override
  String get deliveryNoteTitleChallanLabel => 'Albarán';

  @override
  String get createInvoiceDeliveryNoteTitleLabel =>
      'Título de la nota de entrega';

  @override
  String get invoiceSettingsDefaultDeliveryNoteTitleLabel =>
      'Título predeterminado de la nota de entrega';

  @override
  String get invoiceSettingsDeliveryNoteLayoutLabel =>
      'Diseño de la nota de entrega';

  @override
  String get deliveryNoteLayoutSameAsInvoice =>
      'Igual que la factura (con precios)';

  @override
  String get deliveryNoteLayoutSimpleChallan =>
      'Albarán simple (con valores, GST)';

  @override
  String get deliveryNoteLayoutChallanNoPrices =>
      'Albarán simple (sin precios)';

  @override
  String get navDeliveryNotes => 'Notas de entrega';

  @override
  String get deliveryNoteStatusOpen => 'Abierta';

  @override
  String get deliveryNoteStatusDelivered => 'Entregada';

  @override
  String get deliveryNoteStatusCancelled => 'Cancelada';

  @override
  String get deliveryNoteStatusInvoiced => 'Facturada';

  @override
  String get deliveryNoteMarkDeliveredAction => 'Marcar como entregada';

  @override
  String get deliveryNoteCancelAction => 'Cancelar nota de entrega';

  @override
  String get deliveryNoteHideCancelledLabel =>
      'Ocultar notas de entrega canceladas';

  @override
  String deliveryNoteCancelConfirmBody(String number) {
    return '¿Cancelar la nota de entrega #$number? No se puede deshacer. El stock no cambia.';
  }

  @override
  String deliveryNoteRestoreBlocked(String number) {
    return 'La nota de entrega #$number sigue en la papelera: su factura está cancelada o en la papelera, o ya tiene otra nota de entrega activa.';
  }

  @override
  String get deliveryNoteCreateAction => 'Crear nota de entrega';

  @override
  String deliveryNoteBadge(String number) {
    return 'NE #$number';
  }

  @override
  String deliveryNoteBlocksInvoiceMessage(String invoice, String note) {
    return 'La factura #$invoice tiene la nota de entrega #$note. Cancele primero la nota de entrega.';
  }

  @override
  String deliveryNoteAlreadyExists(String invoice, String note) {
    return 'La factura #$invoice ya tiene la nota de entrega #$note.';
  }

  @override
  String dashboardWelcomeBackMessage(String username) {
    return 'Bienvenido de nuevo, $username';
  }

  @override
  String get dashboardBusinessGlanceSubtitle =>
      'Aquí tienes un vistazo de tu negocio';

  @override
  String get dashboardDueSoonTitle => 'Próximas a vencer';

  @override
  String dashboardInvoiceCountLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count facturas',
      one: '1 factura',
    );
    return '$_temp0';
  }

  @override
  String get dashboardTodayTomorrowLabel => 'Hoy y mañana';

  @override
  String get dashboardDueTodayBadge => 'Vence hoy';

  @override
  String get dashboardDueTomorrowBadge => 'Vence mañana';

  @override
  String get dashboardOverdueSectionTitle => 'Vencidas';

  @override
  String get dashboardOldestFirstLabel => 'Más antiguas primero';

  @override
  String dashboardDaysOverdueLabel(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days días de retraso',
      one: '1 día de retraso',
    );
    return '$_temp0';
  }

  @override
  String get dashboardNewStockQuantityLabel => 'Nueva cantidad en stock';

  @override
  String get actionUpdate => 'Actualizar';

  @override
  String get labelService => 'Servicio';

  @override
  String get labelProduct => 'Producto';

  @override
  String dashboardStockLabel(num count) {
    return 'Stock: $count';
  }

  @override
  String get actionUpdateStock => 'Actualizar stock';

  @override
  String get paymentStatusPaid => 'Pagada';

  @override
  String get paymentStatusPartial => 'Parcial';

  @override
  String get paymentStatusUnpaid => 'Impagada';

  @override
  String get dashboardDuplicateInvoiceTitle => 'Duplicar factura';

  @override
  String dashboardDuplicateInvoiceBody(String number, String customerName) {
    return 'Crear una copia de la factura n.º $number\n($customerName) como:';
  }

  @override
  String get dashboardDeleteInvoiceTitle => 'Eliminar factura';

  @override
  String dashboardDeleteInvoiceBody(String number) {
    return '¿Seguro que deseas eliminar la factura n.º $number? Esta acción no se puede deshacer.';
  }

  @override
  String get dashboardLayoutTooltip => 'Diseño del panel';

  @override
  String get dashboardLayoutDefaultTitle => 'Predeterminado';

  @override
  String get dashboardLayoutDefaultSubtitle => 'Diseño original';

  @override
  String get dashboardLayoutClassicSubtitle => 'Gráficos + cuadrícula de KPI';

  @override
  String get dashboardLayoutBentoTitle => 'Bento';

  @override
  String get dashboardLayoutBentoSubtitle =>
      'Gráfico principal + cuadrícula de tarjetas';

  @override
  String get dashboardLayoutSimpleTitle => 'Feed simple';

  @override
  String get dashboardLayoutSimpleSubtitle => 'Vista de lista simple';

  @override
  String get dashboardTotalInvoicesLabel => 'Total de facturas';

  @override
  String get dashboardRevenueLast6MonthsTitle => 'Ingresos — últimos 6 meses';

  @override
  String get dashboardNoPaymentDataYetLabel => 'Aún no hay datos de pagos';

  @override
  String get dashboardFinancialOverviewTitle => 'Resumen financiero';

  @override
  String get dashboardCollectedLabel => 'Cobrado';

  @override
  String dashboardInvoiceCountOverdueLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count facturas vencidas',
      one: '1 factura vencida',
    );
    return '$_temp0';
  }

  @override
  String dashboardLastNLabel(int n) {
    return 'Últimas $n';
  }

  @override
  String get labelCustomer => 'Cliente';

  @override
  String get labelAmount => 'Importe';

  @override
  String get dashboardZeroLeftLabel => '0 restantes';

  @override
  String get labelStock => 'Stock';

  @override
  String get actionPay => 'Pagar';

  @override
  String get dashboardQuickActionsTitle => 'Acciones rápidas';

  @override
  String get dashboardPdfActionsTooltip => 'Acciones de PDF';

  @override
  String get dashboardActionsTooltip => 'Acciones';

  @override
  String get dashboardTopCustomersTitle => 'Mejores clientes';

  @override
  String get dashboardTopProductsTitle => 'Mejores productos';

  @override
  String dashboardUnitsLabel(String qty) {
    return '$qty unidades';
  }

  @override
  String get dashboardBetaBadge => 'BETA';

  @override
  String get dashboardOutOfStockSectionTitle => 'Sin stock';

  @override
  String dashboardItemCountLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count artículos',
      one: '1 artículo',
    );
    return '$_temp0';
  }

  @override
  String get dashboardTapToRestockLabel => 'Toca para reponer';

  @override
  String get createInvoiceUnsavedChangesTitle => 'Cambios sin guardar';

  @override
  String get createInvoiceUnsavedChangesMessage =>
      'Tiene cambios sin guardar en esta factura. ¿Guardarlos antes de salir?';

  @override
  String get createInvoiceKeepEditingButton => 'Seguir editando';

  @override
  String get actionDiscard => 'Descartar';

  @override
  String createInvoiceErrorLoadingDataMessage(String e) {
    return 'Error al cargar los datos: $e';
  }

  @override
  String get createInvoiceInsufficientStockTitle => 'Stock insuficiente';

  @override
  String createInvoiceInsufficientStockMessage(num stock, double qty) {
    return 'Solo hay $stock unidad(es) disponible(s). ¿Agregar $qty de todos modos?';
  }

  @override
  String get createInvoiceAddAnywayButton => 'Agregar de todos modos';

  @override
  String get createInvoiceOutOfStockTitle => 'Sin stock';

  @override
  String createInvoiceOutOfStockMessage(String name) {
    return '$name está sin stock. ¿Agregar de todos modos?';
  }

  @override
  String get createInvoiceUnlimitedStockLabel => 'Stock ilimitado';

  @override
  String createInvoiceAvailableStockLabel(num stock) {
    return 'Stock disponible: $stock';
  }

  @override
  String get fieldDiscountLabel => 'Descuento';

  @override
  String get fieldUnitPriceOverrideLabel => 'Precio unitario (anular)';

  @override
  String get fieldExtraCostLabel => 'Costo adicional (opcional)';

  @override
  String get fieldInsertAtPositionLabel => 'Insertar en la posición';

  @override
  String get actionAdd => 'Agregar';

  @override
  String get createInvoiceProductAlreadyAddedMessage =>
      'Este producto ya fue agregado';

  @override
  String get createInvoiceCustomerNameRequiredMessage =>
      'Indique el nombre del cliente';

  @override
  String get createInvoiceAtLeastOneItemRequiredMessage =>
      'Agregue al menos un artículo';

  @override
  String createInvoiceCreatedSuccessMessage(String invoiceTypeLabel) {
    return '¡$invoiceTypeLabel creado(a) con éxito!';
  }

  @override
  String createInvoiceErrorCreatingMessage(String e) {
    return 'Error al crear la factura: $e';
  }

  @override
  String get createInvoiceEditItemTitle => 'Editar artículo';

  @override
  String get createInvoiceCustomItemTitle => 'Artículo personalizado';

  @override
  String get fieldItemNameLabel => 'Nombre del artículo';

  @override
  String get fieldAliasForPdfLabel => 'Alias (para el PDF)';

  @override
  String get fieldUnitPriceLabel => 'Precio unitario';

  @override
  String get fieldRateLabel => 'Tarifa';

  @override
  String get fieldTaxRateLabel => 'Tasa de impuesto (%)';

  @override
  String get fieldPriceIncludesTaxLabel => 'El precio incluye impuesto';

  @override
  String get createInvoicePhoneAlreadyInUseTitle =>
      'Número de teléfono ya en uso';

  @override
  String createInvoicePhoneAlreadyInUseMessage(String ownerName) {
    return 'Este número de teléfono pertenece a \"$ownerName\".\n\nNo se puede guardar este cliente con un número de teléfono que ya pertenece a otra persona.';
  }

  @override
  String get actionOk => 'Aceptar';

  @override
  String get createInvoiceCustomerNameRequiredBeforeSavingMessage =>
      'Ingrese un nombre de cliente antes de guardar';

  @override
  String get createInvoicePhoneChangedTitle => 'Número de teléfono cambiado';

  @override
  String createInvoicePhoneChangedMessage(String name) {
    return 'El número de teléfono de \"$name\" cambió.\n\n¿Actualizar su registro existente o guardar estos datos como un nuevo cliente?';
  }

  @override
  String get createInvoiceSaveAsNewButton => 'Guardar como nuevo';

  @override
  String get createInvoiceUpdateExistingButton => 'Actualizar existente';

  @override
  String createInvoiceCustomerUpdatedMessage(String name) {
    return '$name actualizado en la lista de clientes';
  }

  @override
  String get createInvoiceCustomerAlreadyExistsTitle => 'El cliente ya existe';

  @override
  String createInvoiceCustomerAlreadyExistsMessage(String name) {
    return '\"$name\" ya está guardado con este número de teléfono.\n\n¿Usar sus datos existentes o actualizar su registro con la información actual?';
  }

  @override
  String get createInvoiceUseExistingButton => 'Usar existente';

  @override
  String createInvoiceUsingExistingCustomerMessage(String name) {
    return 'Usando cliente existente \"$name\"';
  }

  @override
  String createInvoiceCustomerSavedMessage(String name) {
    return '$name guardado en la lista de clientes';
  }

  @override
  String get createInvoiceCustomerRecordGoneMessage =>
      'El registro del cliente ya no existe';

  @override
  String get createInvoiceCustomerRefreshedMessage =>
      'Datos del cliente actualizados';

  @override
  String get fieldLabelLabel => 'Etiqueta';

  @override
  String get hintLabelExample => 'ej. Envío';

  @override
  String get tooltipRemove => 'Quitar';

  @override
  String get createInvoiceAddRowButton => 'Agregar fila';

  @override
  String get fieldDiscountPerUnitLabel => 'Descuento por unidad';

  @override
  String get createInvoiceDiscountPerUnitFormulaOn =>
      '(precio − descuento) × cant.';

  @override
  String get createInvoiceDiscountPerUnitFormulaOff =>
      '(precio × cant.) − descuento';

  @override
  String get createInvoicePrevBalanceShortLabel => 'Saldo ant.';

  @override
  String get createInvoicePreviousBalanceDueLabel => 'Saldo anterior pendiente';

  @override
  String get createInvoicePaymentSectionLabel => 'Pago';

  @override
  String get createInvoiceBalanceDueLabel => 'Saldo pendiente';

  @override
  String createInvoicePaymentNotRecordedMessage(String error) {
    return 'Factura guardada, pero el pago no se registró: $error. Agréguelo desde la lista de facturas.';
  }

  @override
  String createInvoiceSavedEarlierMessage(String number) {
    return '$number ya se guardó en su intento anterior (la conexión se cortó antes de recibir la respuesta). Los cambios posteriores no se guardaron: edítela para añadirlos.';
  }

  @override
  String get createInvoiceDueShortLabel => 'Vence';

  @override
  String get createInvoiceTotalDueLabel => 'Total adeudado';

  @override
  String createInvoiceUpdatedSuccessMessage(String invoiceTypeLabel) {
    return '¡$invoiceTypeLabel actualizado(a) con éxito!';
  }

  @override
  String createInvoiceTotalBelowPaidMessage(String paid) {
    return 'El nuevo total es menor que los $paid ya pagados. Elimine pagos en Aplicar pago primero o mantenga el total igual o superior a ese importe.';
  }

  @override
  String createInvoiceErrorUpdatingMessage(String e) {
    return 'Error al actualizar la factura: $e';
  }

  @override
  String createInvoiceCreatedHeadline(String invoiceTypeLabel) {
    return '¡$invoiceTypeLabel creado(a) con éxito!';
  }

  @override
  String createInvoiceIdLabel(String invoiceTypeLabel, String invoiceNumber) {
    return 'N.º de $invoiceTypeLabel: $invoiceNumber';
  }

  @override
  String get createInvoiceViewDetailsLabel => 'Ver detalles';

  @override
  String get createInvoicePreviewPdfLabel => 'Vista previa del PDF';

  @override
  String get createInvoicePreviewPdfTooltip =>
      'Vista previa del PDF (Atajo: Ctrl+o)';

  @override
  String get createInvoicePrintPdfLabel => 'Imprimir PDF';

  @override
  String get createInvoicePrintPdfTooltip => 'Imprimir PDF (Atajo: Ctrl+p)';

  @override
  String get actionDismiss => 'Descartar';

  @override
  String get createInvoiceCreateNewInvoiceButton =>
      'Crear nueva factura (Atajo: Ctrl+q)';

  @override
  String createInvoiceAppBarTitle(String invoiceTypeLabel) {
    return 'Crear nuevo(a) $invoiceTypeLabel';
  }

  @override
  String get commonLoadingDataMessage => 'Cargando datos…';

  @override
  String get createInvoiceAddItemBeforeCreatingMessage =>
      'Agregue al menos un artículo antes de crear la factura.';

  @override
  String createInvoiceCreatedTitleShort(String invoiceTypeLabel) {
    return '$invoiceTypeLabel creado(a)';
  }

  @override
  String createInvoiceEditTitle(String invoiceTypeLabel) {
    return 'Editar $invoiceTypeLabel';
  }

  @override
  String createInvoiceDuplicateAsTitle(String invoiceTypeLabel) {
    return 'Duplicar como $invoiceTypeLabel';
  }

  @override
  String get createInvoiceNewShortLabel => 'Nuevo';

  @override
  String get createInvoiceNewInvoiceShortcutLabel =>
      'Nueva factura (Atajo: Ctrl+q)';

  @override
  String get createInvoiceSavingEllipsisLabel => 'Guardando…';

  @override
  String get createInvoiceSaveCustomerLabel => 'Guardar cliente';

  @override
  String get createInvoiceSelectExistingCustomerButton =>
      'Seleccionar de los existentes';

  @override
  String get createInvoiceRefreshCustomerTooltip =>
      'Actualizar desde cliente guardado';

  @override
  String get createInvoiceClearCustomerTooltip => 'Borrar selección de cliente';

  @override
  String get fieldCustomerNameRequiredLabel => 'Nombre del cliente *';

  @override
  String get fieldBusinessNameLabel => 'Nombre de la empresa';

  @override
  String get fieldPhoneLabel => 'Teléfono';

  @override
  String get fieldGstinVatLabel => 'GSTIN / NIF-IVA';

  @override
  String get fieldEmailLabel => 'Correo electrónico';

  @override
  String get fieldAddressLabel => 'Dirección';

  @override
  String get tooltipEditInLargerView => 'Editar en vista ampliada';

  @override
  String get createInvoiceChooseCustomerTitle => 'Elegir un cliente';

  @override
  String get createInvoiceSearchCustomerLabel => 'Buscar cliente';

  @override
  String get createInvoiceNoCustomersFoundMessage =>
      'No se encontraron clientes';

  @override
  String createInvoiceDetailsHeading(String invoiceTypeLabel) {
    return 'DETALLES DE $invoiceTypeLabel';
  }

  @override
  String get createInvoiceTypeFieldLabel => 'Tipo de factura';

  @override
  String get createInvoiceTypeLockedHelperText =>
      'El tipo no se puede cambiar después de crearla';

  @override
  String get createInvoiceOrderDateLabel => 'Fecha del pedido';

  @override
  String get createInvoiceOrderTimeLabel => 'Hora del pedido';

  @override
  String get createInvoiceDueDateLabel => 'Fecha de vencimiento';

  @override
  String get createInvoiceGstTitleLabel => 'Título GST';

  @override
  String get createInvoiceTaxTitleLabel => 'Título del impuesto';

  @override
  String get gstTitleTaxInvoiceLabel => 'Factura fiscal';

  @override
  String get gstTitleBillOfSupplyLabel => 'Nota de entrega';

  @override
  String get gstTitleInvoiceCumBillLabel => 'Factura y nota de entrega';

  @override
  String get gstTitleCashBillLabel => 'Cash Bill';

  @override
  String get gstTitleCreditNoteLabel => 'Nota de crédito';

  @override
  String get gstTitleDebitNoteLabel => 'Nota de débito';

  @override
  String get gstTitleRevisedInvoiceLabel => 'Factura revisada';

  @override
  String get createInvoiceSearchProductLabel =>
      'Buscar y agregar un producto o servicio (Ctrl+F)';

  @override
  String get createInvoiceCustomItemButton => 'Artículo personalizado (Ctrl+M)';

  @override
  String get createInvoiceNoProductsFoundMessage =>
      'No se encontraron productos';

  @override
  String createInvoiceItemAlreadyInProductListMessage(String name) {
    return '\"$name\" ya existe en la lista de productos';
  }

  @override
  String createInvoiceProductSavedMessage(String name) {
    return '$name guardado en la lista de productos';
  }

  @override
  String get createInvoiceSaveToProductListTooltip =>
      'Guardar en la lista de productos';

  @override
  String get tooltipEditItem => 'Editar artículo';

  @override
  String get tooltipRemoveItem => 'Quitar artículo';

  @override
  String get createInvoiceNoItemsAddedMessage =>
      'Aún no se agregaron artículos';

  @override
  String get createInvoiceSearchHintMessage => 'Busque abajo o presione Ctrl+F';

  @override
  String get createInvoiceDiscountFieldLabel => 'Descuento de la factura';

  @override
  String get discountTypeAmountShortLabel => 'Mto';

  @override
  String get createInvoiceNotesOptionalLabel => 'Notas (opcional)';

  @override
  String get createInvoiceNotesHint =>
      'Condiciones de pago, nota de agradecimiento…';

  @override
  String get createInvoiceNotesTitle => 'Notas';

  @override
  String get createInvoicePrivateNotesLabel =>
      'Notas privadas (solo visibles para ti)';

  @override
  String get createInvoicePrivateNotesHint =>
      'Nunca se imprimen en la factura ni en el recibo';

  @override
  String get invoiceDetailsPrivateNotesTitle => 'Notas privadas';

  @override
  String get invoiceCsvColumnsDialogTitle => 'Elegir columnas del CSV';

  @override
  String get invoiceCsvColumnsSelectAll => 'Seleccionar todo';

  @override
  String get invoiceCsvColumnsPrivateHint =>
      'Solo visibles para ti — desmárcalas al compartir el archivo';

  @override
  String get attachmentsTitle => 'Adjuntos';

  @override
  String get backupPhotosNote =>
      'Las copias de seguridad de la base de datos incluyen las fotos de las facturas. Las exportaciones JSON solo contienen datos — sin fotos.';

  @override
  String get pdfSettingsAttachmentLayoutLabel => 'Diseño de fotos adjuntas';

  @override
  String get pdfSettingsAttachmentLayoutGrid => 'Cuadrícula';

  @override
  String get pdfSettingsAttachmentLayoutList => 'Lista';

  @override
  String get pdfSettingsAttachmentLayoutHelpText =>
      'Cómo se imprimen las fotos del cliente en la sección Adjuntos. Lista muestra una foto por fila con su leyenda.';

  @override
  String attachmentsTabCustomer(int count, int limit) {
    return 'Cliente ($count/$limit)';
  }

  @override
  String attachmentsTabPrivate(int count) {
    return 'Privado ($count)';
  }

  @override
  String get attachmentsCustomerSubtitle =>
      'Se muestran en el PDF de la factura';

  @override
  String get attachmentsPrivateSubtitle =>
      'Solo visibles para ti — nunca en la factura';

  @override
  String get attachmentsEmptyHint => 'Aún no hay fotos — toca + para añadir';

  @override
  String get attachmentsAddTitle => 'Añadir fotos';

  @override
  String get attachmentsAddAsLabel => 'Añadir como';

  @override
  String get attachmentsAddAsCustomer => 'Visible para el cliente';

  @override
  String get attachmentsAddAsPrivate => 'Privado';

  @override
  String attachmentsCustomerFullHint(int limit) {
    return '$limit/$limit completo';
  }

  @override
  String get attachmentsTakePhoto => 'Tomar foto';

  @override
  String get attachmentsChooseGallery => 'Elegir de la galería';

  @override
  String get attachmentsChooseFiles => 'Elegir archivos';

  @override
  String get attachmentsCaptionHint => 'Añadir leyenda';

  @override
  String get attachmentsMoveToPrivate => 'Mover a Privado';

  @override
  String get attachmentsMoveToCustomer => 'Mover a Cliente';

  @override
  String get attachmentsMoveLeft => 'Mover a la izquierda';

  @override
  String get attachmentsMoveRight => 'Mover a la derecha';

  @override
  String get attachmentsDeleteTitle => '¿Eliminar esta foto?';

  @override
  String attachmentsLimitReachedMessage(int limit, int skipped) {
    return 'Solo se permiten $limit fotos para el cliente — $skipped no añadidas';
  }

  @override
  String get attachmentsDiscardTitle => '¿Descartar los cambios de adjuntos?';

  @override
  String get attachmentsDiscardBody =>
      'Se perderán las fotos añadidas, eliminadas o editadas aquí.';

  @override
  String get attachmentsMissingFile => 'Archivo no encontrado';

  @override
  String attachmentsSaveFailedMessage(String error) {
    return 'No se pudieron guardar los adjuntos: $error';
  }

  @override
  String attachmentsSummary(int publicCount, int privateCount) {
    return '$publicCount cliente · $privateCount privadas';
  }

  @override
  String get attachmentsNone => 'Sin fotos';

  @override
  String get attachmentsManage => 'Gestionar';

  @override
  String get attachmentsDone => 'Listo';

  @override
  String attachmentsMenuLabel(int count) {
    return 'Adjuntos ($count)';
  }

  @override
  String get createInvoiceHideNumberInPdfLabel =>
      'Ocultar número de factura en el PDF';

  @override
  String get createInvoiceCustomNumberLabel =>
      'Número personalizado (opcional)';

  @override
  String get createInvoiceCustomNumberHint =>
      'ej. QUO-2026-014 — se muestra en el PDF en su lugar';

  @override
  String get createInvoiceEnableTaxLabel => 'Activar impuesto';

  @override
  String get createInvoiceGlobalRateTooltip => 'Tasa global';

  @override
  String get createInvoicePerItemRateTooltip => 'Tasa por artículo';

  @override
  String get createInvoiceDefaultTaxRateLabel =>
      'Tasa de impuesto predeterminada';

  @override
  String get createInvoiceTaxRateFromProductMessage =>
      'Tasa de impuesto de cada producto';

  @override
  String get createInvoiceInterStateLabel => 'Interstate supply (IGST)';

  @override
  String get createInvoicePaymentUpiAccountLabel => 'Cuenta UPI de pago';

  @override
  String get commonNoneLabel => 'Ninguno';

  @override
  String get createInvoiceBankAccountLabel => 'Cuenta bancaria';

  @override
  String get fieldSubtotalLabel => 'Subtotal';

  @override
  String get createInvoiceDiscountColonLabel => 'Descuento:';

  @override
  String get fieldTaxLabel => 'Impuesto';

  @override
  String get createInvoiceExtraCostFallbackLabel => 'Costo adicional';

  @override
  String createInvoiceDiscountPercentLabel(String toStringAsFixed) {
    return 'Descuento de la factura ($toStringAsFixed%):';
  }

  @override
  String get createInvoiceInvoiceDiscountColonLabel =>
      'Descuento de la factura:';

  @override
  String get fieldTotalLabel => 'Total';

  @override
  String get createInvoicePreviewLabel => 'Vista previa';

  @override
  String get createInvoicePreviewTooltip => 'Vista previa (Atajo: Ctrl+o)';

  @override
  String get createInvoiceDownloadLabel => 'Descargar';

  @override
  String get createInvoicePrintTooltip => 'Imprimir (Atajo: Ctrl+p)';

  @override
  String get fieldUnitOverrideLabel => 'Unidad (anular)';

  @override
  String get commonCustomEllipsisLabel => 'Personalizado…';

  @override
  String get fieldCustomUnitLabel => 'Unidad personalizada';

  @override
  String get invoiceMgmtMoveToTrashTitle => 'Mover a la papelera';

  @override
  String invoiceMgmtMoveToTrashBody(String number) {
    return '¿Mover la factura #$number a la papelera?';
  }

  @override
  String get invoiceMgmtMovedToTrashMessage => 'Factura movida a la papelera.';

  @override
  String invoiceMgmtFailedToLoadMessage(String error) {
    return 'Error al cargar las facturas: $error';
  }

  @override
  String invoiceMgmtExportToCsvTitle(String type) {
    return 'Exportar $type a CSV';
  }

  @override
  String get invoiceMgmtExportAllRecordsLabel => 'Exportar todos los registros';

  @override
  String get invoiceMgmtFilterByDateRangeLabel =>
      'O filtrar por rango de fechas:';

  @override
  String get invoiceMgmtFromDateLabel => 'Fecha desde';

  @override
  String get invoiceMgmtToDateLabel => 'Fecha hasta';

  @override
  String get invoiceMgmtDateRangeInvalidMessage =>
      'La fecha hasta debe ser posterior a la fecha desde.';

  @override
  String get actionExport => 'Exportar';

  @override
  String invoiceMgmtExportedRecordsMessage(int count, String path) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count registros exportados a: $path',
      one: '1 registro exportado a: $path',
    );
    return '$_temp0';
  }

  @override
  String invoiceMgmtExportFailedMessage(String error) {
    return 'Error al exportar: $error';
  }

  @override
  String invoiceMgmtBulkMoveToTrashBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '¿Mover $count facturas a la papelera?',
      one: '¿Mover 1 factura a la papelera?',
    );
    return '$_temp0';
  }

  @override
  String invoiceMgmtBulkMovedToTrashMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count facturas movidas a la papelera.',
      one: '1 factura movida a la papelera.',
    );
    return '$_temp0';
  }

  @override
  String invoiceMgmtBulkDeleteFailedMessage(String error) {
    return 'Error al eliminar en lote: $error';
  }

  @override
  String invoiceMgmtBulkExportedCsvMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count facturas exportadas a CSV',
      one: '1 factura exportada a CSV',
    );
    return '$_temp0';
  }

  @override
  String invoiceMgmtCsvExportFailedMessage(String error) {
    return 'Error al exportar CSV: $error';
  }

  @override
  String get invoiceMgmtDownloadPdfsTitle => 'Descargar PDF';

  @override
  String invoiceMgmtSavePdfsPromptMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '¿Cómo desea guardar $count PDF?',
      one: '¿Cómo desea guardar 1 PDF?',
    );
    return '$_temp0';
  }

  @override
  String get invoiceMgmtSaveToFolderLabel => 'Guardar en carpeta';

  @override
  String get invoiceMgmtSaveAsZipLabel => 'Guardar como ZIP';

  @override
  String get invoiceMgmtChooseFolderDialogTitle =>
      'Elegir carpeta para guardar los PDF';

  @override
  String get invoiceMgmtSaveZipDialogTitle => 'Guardar archivo ZIP';

  @override
  String get invoiceMgmtCreatingZipLabel => 'Creando ZIP';

  @override
  String get invoiceMgmtGeneratingPdfsLabel => 'Generando PDF';

  @override
  String invoiceMgmtProcessingPdfsMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Procesando $count PDF...',
      one: 'Procesando 1 PDF...',
    );
    return '$_temp0';
  }

  @override
  String invoiceMgmtSavedToMessage(String path) {
    return 'Guardado en: $path';
  }

  @override
  String invoiceMgmtPdfExportFailedMessage(String error) {
    return 'Error al exportar PDF: $error';
  }

  @override
  String get invoiceMgmtDownloadByFilterTitle => 'Descargar PDF por filtro';

  @override
  String get invoiceMgmtByDateLabel => 'Por fecha';

  @override
  String get invoiceMgmtByInvoiceNumberLabel => 'Por número de factura';

  @override
  String get invoiceMgmtFromInvoiceNumberLabel => 'Desde factura n.°';

  @override
  String get invoiceMgmtToInvoiceNumberLabel => 'Hasta factura n.°';

  @override
  String get invoiceMgmtCheckCountLabel => 'Verificar cantidad';

  @override
  String invoiceMgmtInvoicesExceedLimitMessage(int count, int limit) {
    return '$count facturas — supera el límite de $limit';
  }

  @override
  String invoiceMgmtInvoicesMatchMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count facturas coinciden',
      one: '1 factura coincide',
    );
    return '$_temp0';
  }

  @override
  String invoiceMgmtMaxPdfsPerDownloadMessage(int limit) {
    return 'Máximo $limit PDF por descarga. Reduzca su filtro.';
  }

  @override
  String get invoiceMgmtNoInvoicesForFilterMessage =>
      'No se encontraron facturas para el filtro seleccionado.';

  @override
  String invoiceMgmtFilterExceedsLimitMessage(int count, int limit) {
    return 'El filtro devolvió $count facturas — el máximo es $limit.';
  }

  @override
  String get invoiceMgmtFilterInvoicesTitle => 'Filtrar facturas';

  @override
  String get invoiceMgmtHideFullyPaidLabel =>
      'Ocultar facturas totalmente pagadas';

  @override
  String get invoiceMgmtHideDeclinedLabel => 'Ocultar facturas rechazadas';

  @override
  String get invoiceMgmtPaymentStatusLabel => 'Estado de pago';

  @override
  String get invoiceMgmtDueDateLabel => 'Fecha de vencimiento';

  @override
  String get invoiceMgmtInvoiceDateRangeLabel => 'Rango de fechas de factura';

  @override
  String get invoiceMgmtInvoiceNumberRangeLabel =>
      'Rango de números de factura';

  @override
  String get invoiceMgmtFromHashLabel => 'Desde n.°';

  @override
  String get invoiceMgmtToHashLabel => 'Hasta n.°';

  @override
  String get actionReset => 'Restablecer';

  @override
  String get actionApply => 'Aplicar';

  @override
  String get invoiceMgmtSortByTitle => 'Ordenar por';

  @override
  String get invoiceMgmtSearchHintMessage =>
      'Buscar por N.° de factura o nombre del cliente…';

  @override
  String get invoiceMgmtFilterLabel => 'Filtrar';

  @override
  String get invoiceMgmtSortLabel => 'Ordenar';

  @override
  String invoiceMgmtTotalPageStatusLabel(int total, int page, int totalPages) {
    return 'Total: $total   ·   Página $page/$totalPages';
  }

  @override
  String invoiceMgmtSelectedCountLabel(int count) {
    return '$count seleccionado(s)';
  }

  @override
  String get invoiceMgmtDeselectLabel => 'Deseleccionar';

  @override
  String get invoiceMgmtSelectPageLabel => 'Seleccionar página';

  @override
  String get invoiceMgmtMarkPaidLabel => 'Marcar como pagado';

  @override
  String get invoiceMgmtCsvLabel => 'CSV';

  @override
  String get invoiceMgmtPdfsLabel => 'PDF';

  @override
  String get invoiceMgmtTrashLabel => 'Papelera';

  @override
  String get actionApplyPayment => 'Aplicar pago';

  @override
  String get invoiceMgmtMoreActionsTooltip => 'Más acciones';

  @override
  String get invoiceMgmtColSlNo => 'N.°';

  @override
  String get invoiceMgmtColInvoiceCustomer => 'Factura / Cliente';

  @override
  String get invoiceMgmtColTitle => 'Título';

  @override
  String get invoiceMgmtColDate => 'Fecha';

  @override
  String get invoiceMgmtColItems => 'Artículos';

  @override
  String get invoiceMgmtColStatus => 'Estado';

  @override
  String get invoiceMgmtColOutstanding => 'Saldo pendiente';

  @override
  String get invoiceMgmtColActions => 'Acciones';

  @override
  String get invoiceMgmtRowsPerPageLabel => 'Filas por página:';

  @override
  String get actionPrevious => 'Anterior';

  @override
  String invoiceMgmtPageOfLabel(int page, int totalPages) {
    return 'Página $page de $totalPages';
  }

  @override
  String invoiceMgmtNoResultsForQueryMessage(String query) {
    return 'Sin resultados para \"$query\"';
  }

  @override
  String invoiceMgmtNoFilteredTypeFoundMessage(String type) {
    return 'No se encontró(aron) $type';
  }

  @override
  String invoiceMgmtCreateFirstTypeMessage(String type) {
    return 'Crea tu primer(a) $type para verlo(a) aquí';
  }

  @override
  String get invoiceMgmtTryAdjustingFiltersMessage =>
      'Intenta ajustar tu búsqueda o filtros';

  @override
  String get invoiceMgmtDownloadByRangeTooltip =>
      'Descargar PDF por fecha o rango de facturas';

  @override
  String get invoiceMgmtExportAllCsvTooltip => 'Exportar todo a CSV';

  @override
  String get invoiceMgmtDownloadByRangeMenuLabel => 'Descargar PDF por rango';

  @override
  String invoiceMgmtManagementTitle(String type) {
    return 'Gestión de $type';
  }

  @override
  String invoiceMgmtNewDocumentButton(String type) {
    return 'Crear $type';
  }

  @override
  String get invoiceMgmtConvertToInvoiceAction => 'Convertir en factura';

  @override
  String get invoiceMgmtConvertAgainTitle => '¿Convertir de nuevo?';

  @override
  String invoiceMgmtConvertAgainBody(String number) {
    return 'La cotización $number ya se convirtió en una factura. ¿Crear otra factura a partir de ella?';
  }

  @override
  String get invoiceMgmtMarkAsSent => 'Marcar como enviada';

  @override
  String get invoiceMgmtMarkAsAccepted => 'Marcar como aceptada';

  @override
  String get invoiceMgmtMarkAsDeclined => 'Marcar como rechazada';

  @override
  String get quotationStatusDraft => 'Borrador';

  @override
  String get quotationStatusSent => 'Enviada';

  @override
  String get quotationStatusAccepted => 'Aceptada';

  @override
  String get quotationStatusDeclined => 'Rechazada';

  @override
  String get quotationStatusConverted => 'Convertida';

  @override
  String get invoiceMgmtDeclineInvoiceTitle => '¿Cancelar / anular esta venta?';

  @override
  String invoiceMgmtDeclineInvoiceBody(String number) {
    return '#$number se marcará como rechazada. Seguirá en la lista, pero ya no contará en informes ni saldos. Esta acción no se puede deshacer.';
  }

  @override
  String invoiceMgmtDeclineHasPaymentsMessage(String number) {
    return 'La factura #$number tiene pagos registrados. Elimínelos en Aplicar pago antes de rechazarla.';
  }

  @override
  String get invoiceMgmtDeclinedSuccessMessage =>
      'Venta anulada, stock devuelto.';

  @override
  String get invoiceStatusDeclinedBadge => 'Rechazada';

  @override
  String get createInvoiceConvertTitle => 'Convertir en factura';

  @override
  String createInvoiceConvertedSuccessMessage(String invoiceNumber) {
    return 'Convertida en factura n.º $invoiceNumber';
  }

  @override
  String get createInvoiceTrashQuotationAction => 'Eliminar cotización';

  @override
  String get createInvoiceQuotationTrashedMessage =>
      'Cotización movida a la papelera';

  @override
  String get invoiceMgmtOverdueBadge => 'Vencida';

  @override
  String get invoiceMgmtTodayBadge => 'Hoy';

  @override
  String get invoiceMgmtTrashIsEmptyLabel => 'La papelera está vacía';

  @override
  String get actionRestore => 'Restaurar';

  @override
  String get invoiceMgmtPermanentlyDeleteTitle => 'Eliminar permanentemente';

  @override
  String invoiceMgmtPermanentlyDeleteBody(String number) {
    return '¿Eliminar permanentemente la factura #$number? Esto no se puede deshacer.';
  }

  @override
  String get invoiceMgmtInvoiceRestoredMessage => 'Factura restaurada.';

  @override
  String get invoiceMgmtAnyDateLabel => 'Cualquiera';

  @override
  String get invoiceMgmtStatusAllLabel => 'Todos';

  @override
  String get invoiceMgmtDueAllLabel => 'Todos los vencimientos';

  @override
  String get invoiceMgmtDueTodayLabel => 'Vence hoy';

  @override
  String get invoiceMgmtDueWeekLabel => 'Vence esta semana';

  @override
  String get invoiceMgmtDueMonthLabel => 'Vence este mes';

  @override
  String get invoiceMgmtSortRecentlyAdded => 'Agregado recientemente';

  @override
  String get invoiceMgmtSortOldestAdded => 'Agregado hace más tiempo';

  @override
  String get invoiceMgmtSortDateNewest =>
      'Fecha de factura (más reciente primero)';

  @override
  String get invoiceMgmtSortDateOldest =>
      'Fecha de factura (más antigua primero)';

  @override
  String get invoiceMgmtSortCustomerAZ => 'Nombre del cliente (A–Z)';

  @override
  String get invoiceMgmtSortCustomerZA => 'Nombre del cliente (Z–A)';

  @override
  String get invoiceMgmtMarkAsPaidTitle => 'Marcar como pagado';

  @override
  String invoiceMgmtMarkAsPaidBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '¿Marcar $count facturas como totalmente pagadas?',
      one: '¿Marcar 1 factura como totalmente pagada?',
    );
    return '$_temp0';
  }

  @override
  String invoiceMgmtAlreadyPaidNoteMessage(int count) {
    return '\n($count ya pagada(s) — se omitirá(n))';
  }

  @override
  String get invoiceMgmtAllAlreadyPaidMessage =>
      'Todas las facturas seleccionadas ya están totalmente pagadas.';

  @override
  String invoiceMgmtMarkedAsPaidMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count facturas marcadas como pagadas.',
      one: '1 factura marcada como pagada.',
    );
    return '$_temp0';
  }

  @override
  String invoiceMgmtMarkAsPaidFailedMessage(String error) {
    return 'Error al marcar como pagado: $error';
  }

  @override
  String get fieldNameLabel => 'Nombre';

  @override
  String get customerMgmtEditCustomerTitle => 'Editar cliente';

  @override
  String get customerMgmtViewCustomerTitle => 'Ver cliente';

  @override
  String fieldTaxVatNumberLabel(String taxWord) {
    return '$taxWord / Número de IVA';
  }

  @override
  String get customerMgmtUpdatedMessage =>
      '¡Cliente actualizado correctamente!';

  @override
  String fieldRequiredMessage(String field) {
    return 'Por favor ingrese $field';
  }

  @override
  String get customerMgmtConfirmDeleteTitle => 'Confirmar eliminación';

  @override
  String customerMgmtDeleteConfirmBody(String name) {
    return '¿Está seguro de que desea eliminar \"$name\"?';
  }

  @override
  String get customerMgmtDeletedMessage => '¡Cliente eliminado correctamente!';

  @override
  String get customerMgmtSaveSampleCsvDialogTitle => 'Guardar CSV de ejemplo';

  @override
  String get customerMgmtSampleSavedMessage =>
      '¡CSV de ejemplo guardado correctamente!';

  @override
  String customerMgmtErrorSavingSampleMessage(String error) {
    return 'Error al guardar el ejemplo: $error';
  }

  @override
  String get customerMgmtImportCsvDialogTitle => 'Importar clientes desde CSV';

  @override
  String get customerMgmtCsvFormatInstructionMessage =>
      'Su archivo CSV debe usar los siguientes encabezados de columna (ortografía exacta, cualquier orden):';

  @override
  String get customerMgmtCsvColColumnHeader => 'Columna';

  @override
  String get customerMgmtCsvColRequiredHeader => 'Requerido';

  @override
  String get customerMgmtCsvColDescriptionHeader => 'Descripción';

  @override
  String get commonYesLabel => 'Sí';

  @override
  String get commonNoLabel => 'No';

  @override
  String get customerMgmtCsvDescName => 'Nombre completo del cliente';

  @override
  String get customerMgmtCsvDescEmail => 'Dirección de correo electrónico';

  @override
  String get customerMgmtCsvDescPhone => 'Número de teléfono';

  @override
  String get customerMgmtCsvDescAddress => 'Dirección completa';

  @override
  String get customerMgmtCsvDescBusinessName => 'Nombre de la empresa';

  @override
  String get customerMgmtCsvDescTaxNumber => 'Número de impuesto / IVA / GSTIN';

  @override
  String get customerMgmtCsvDescStateCode =>
      'GST state code, e.g. 33 or 33-Tamil Nadu (used when there is no GSTIN)';

  @override
  String customerMgmtCsvMaxRowsNote(int max) {
    return 'Máximo $max filas por importación.';
  }

  @override
  String get customerMgmtCsvDuplicatesNote =>
      'Los duplicados se detectan por correo electrónico o teléfono. Se le pedirá que sobrescriba u omita cada uno.';

  @override
  String get customerMgmtCsvMissingNameNote =>
      'Las filas sin nombre se omiten y se informan al final.';

  @override
  String get customerMgmtCsvEncodingNote =>
      'Se recomienda codificación UTF-8. El BOM de Excel se maneja automáticamente.';

  @override
  String get customerMgmtDownloadSampleCsvButton => 'Descargar CSV de ejemplo';

  @override
  String get customerMgmtChooseFileButton => 'Elegir archivo';

  @override
  String get customerMgmtSelectCsvDialogTitle => 'Seleccionar CSV de clientes';

  @override
  String get customerMgmtCsvEmptyMessage => 'El archivo CSV está vacío.';

  @override
  String get customerMgmtCsvMissingNameColumnMessage =>
      'Falta la columna requerida en el CSV: \"name\"';

  @override
  String customerMgmtUnknownColumnMessage(String col, String expected) {
    return 'Columna desconocida \"$col\". Se esperaba: $expected';
  }

  @override
  String customerMgmtCsvTooManyRowsMessage(int count, int max) {
    return 'El CSV tiene $count filas. El máximo es $max. Por favor divida el archivo.';
  }

  @override
  String get customerMgmtImportingTitle => 'Importando clientes';

  @override
  String customerMgmtValidatingRowsMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Comprobando duplicados y validando $count filas...',
      one: 'Comprobando duplicados y validando 1 fila...',
    );
    return '$_temp0';
  }

  @override
  String customerMgmtRowMissingNameMessage(int n) {
    return 'Fila $n: falta el nombre — omitida';
  }

  @override
  String customerMgmtRowDuplicateInFileMessage(int n, int first) {
    return 'Row $n: same as row $first in this file — skipped';
  }

  @override
  String customerMgmtCsvReadErrorMessage(String error) {
    return 'Error al leer el CSV: $error';
  }

  @override
  String get customerMgmtImportPreviewTitle => 'Vista previa de importación';

  @override
  String customerMgmtNewCountChip(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nuevos',
      one: '1 nuevo',
    );
    return '$_temp0';
  }

  @override
  String customerMgmtDuplicatesCountChip(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count duplicados',
      one: '1 duplicado',
    );
    return '$_temp0';
  }

  @override
  String customerMgmtErrorsCountChip(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count errores',
      one: '1 error',
    );
    return '$_temp0';
  }

  @override
  String get customerMgmtDuplicatesMatchedLabel =>
      'Duplicados (coincidencia por correo o teléfono):';

  @override
  String get customerMgmtOverwriteAllButton => 'Sobrescribir todo';

  @override
  String get customerMgmtSkipAllButton => 'Omitir todo';

  @override
  String get customerMgmtOverwriteLabel => 'Sobrescribir';

  @override
  String get customerMgmtSkippedRowsLabel => 'Filas omitidas (errores):';

  @override
  String customerMgmtErrorBulletLabel(String error) {
    return '• $error';
  }

  @override
  String customerMgmtWillImportMessage(int total) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: 'Se importarán $total clientes.',
      one: 'Se importará 1 cliente.',
    );
    return '$_temp0';
  }

  @override
  String customerMgmtImportCountButton(int total) {
    return 'Importar $total';
  }

  @override
  String get customerMgmtDeleteAllTitle => 'Eliminar todos los clientes';

  @override
  String get customerMgmtNoCustomersToDeleteMessage =>
      'No hay clientes para eliminar.';

  @override
  String customerMgmtDeleteAllBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Esto eliminará permanentemente los $count clientes. Las facturas existentes no se ven afectadas. Esto no se puede deshacer.',
      one:
          'Esto eliminará permanentemente 1 cliente. Las facturas existentes no se ven afectadas. Esto no se puede deshacer.',
    );
    return '$_temp0';
  }

  @override
  String get customerMgmtDeleteAllButton => 'Eliminar todo';

  @override
  String get customerMgmtAllDeletedMessage =>
      'Todos los clientes han sido eliminados.';

  @override
  String customerMgmtDeleteAllErrorMessage(String error) {
    return 'Error al eliminar clientes: $error';
  }

  @override
  String get customerMgmtSaveCsvDialogTitle => 'Guardar CSV de clientes';

  @override
  String get customerMgmtCsvExportedMessage => '¡CSV exportado correctamente!';

  @override
  String customerMgmtCsvExportErrorMessage(String error) {
    return 'Error al exportar el CSV: $error';
  }

  @override
  String get customerMgmtSavePdfDialogTitle => 'Guardar PDF de clientes';

  @override
  String get customerMgmtPdfExportedMessage => '¡PDF exportado correctamente!';

  @override
  String customerMgmtPdfExportErrorMessage(String error) {
    return 'Error al exportar el PDF: $error';
  }

  @override
  String get customerMgmtTotalCustomersLabel => 'Total de clientes';

  @override
  String get customerMgmtAllCustomersSubtitle => 'Todos los clientes';

  @override
  String get customerMgmtBusinessesLabel => 'Empresas';

  @override
  String get customerMgmtRegisteredBusinessesSubtitle => 'Empresas registradas';

  @override
  String get customerMgmtIndividualsLabel => 'Particulares';

  @override
  String get customerMgmtIndividualCustomersSubtitle => 'Clientes particulares';

  @override
  String customerMgmtTaxRegisteredLabel(String taxWord) {
    return '$taxWord registrados';
  }

  @override
  String customerMgmtWithTaxNumberSubtitle(String taxWord) {
    return 'Con número de $taxWord';
  }

  @override
  String customerMgmtWithoutTaxLabel(String taxWord) {
    return 'Sin $taxWord';
  }

  @override
  String get customerMgmtTitle => 'Gestión de clientes';

  @override
  String get customerMgmtSubtitle =>
      'Gestione sus clientes y datos de contacto';

  @override
  String get actionImport => 'Importar';

  @override
  String get customerMgmtExportPdfMenuLabel => 'Exportar PDF';

  @override
  String get customerMgmtNewCustomerButton => 'Nuevo cliente';

  @override
  String get customerMgmtSortNameAZ => 'Nombre A-Z';

  @override
  String get customerMgmtSortNameZA => 'Nombre Z-A';

  @override
  String get customerMgmtSortIdOldest => 'ID (más antiguo primero)';

  @override
  String get customerMgmtSortIdNewest => 'ID (más reciente primero)';

  @override
  String get customerMgmtSortOutstandingHighLow =>
      'Saldo pendiente (mayor a menor)';

  @override
  String get customerMgmtSortOutstandingLowHigh =>
      'Saldo pendiente (menor a mayor)';

  @override
  String get customerMgmtWithOutstandingLabel => 'Con saldo pendiente';

  @override
  String customerMgmtSearchHint(String taxWord) {
    return 'Buscar clientes por nombre, empresa, teléfono, $taxWord, correo…';
  }

  @override
  String customerMgmtAllTaxStatusesLabel(String taxWord) {
    return 'Todos los estados de $taxWord';
  }

  @override
  String customerMgmtTaxRegisteredLowerLabel(String taxWord) {
    return '$taxWord registrados';
  }

  @override
  String customerMgmtSortWithLabel(String label) {
    return 'Ordenar: $label';
  }

  @override
  String get customerMgmtColumnsLabel => 'Columnas';

  @override
  String customerMgmtTaxVatNoColumnLabel(String taxWord) {
    return '$taxWord / N.º IVA';
  }

  @override
  String get customerMgmtHideStatCardsTooltip =>
      'Ocultar tarjetas de estadísticas';

  @override
  String get customerMgmtShowStatCardsTooltip =>
      'Mostrar tarjetas de estadísticas';

  @override
  String customerMgmtTabChipLabel(String label, int count) {
    return '$label ($count)';
  }

  @override
  String get customerMgmtColSlNo => 'N.º';

  @override
  String get customerMgmtColNameBusiness => 'NOMBRE / EMPRESA';

  @override
  String get customerMgmtColPhone => 'TELÉFONO';

  @override
  String get customerMgmtColEmail => 'CORREO';

  @override
  String customerMgmtColTaxVatNo(String taxWord) {
    return '$taxWord / N.º IVA';
  }

  @override
  String get customerMgmtColAddress => 'DIRECCIÓN';

  @override
  String get customerMgmtColActions => 'ACCIONES';

  @override
  String get customerMgmtViewStatementTooltip =>
      'Ver estado de cuenta (en Informes)';

  @override
  String customerMgmtShowingRangeLabel(int from, int to, int total) {
    return 'Mostrando $from a $to de $total clientes';
  }

  @override
  String get customerMgmtRowsPerPageLabel => 'Filas por página';

  @override
  String customerMgmtOfTotalPagesLabel(int totalPages) {
    return 'de $totalPages';
  }

  @override
  String get customerMgmtAddAnotherLabel => 'Agregar otro después de guardar';

  @override
  String get customerMgmtSaveCustomerButton => 'Guardar cliente';

  @override
  String get customerMgmtAddFirstCustomerSubtitle =>
      'Agregue su primer cliente para comenzar';

  @override
  String get customerMgmtTryAdjustingSearchSubtitle =>
      'Intente ajustar su búsqueda';

  @override
  String customerMgmtLoadErrorMessage(String error) {
    return 'Error al cargar clientes: $error';
  }

  @override
  String get customerMgmtAddedMessage => '¡Cliente agregado correctamente!';

  @override
  String customerMgmtSaveErrorMessage(String error) {
    return 'Error al guardar el cliente: $error';
  }

  @override
  String customerMgmtImportedMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '¡$count clientes importados correctamente!',
      one: '¡1 cliente importado correctamente!',
    );
    return '$_temp0';
  }

  @override
  String customerMgmtImportErrorMessage(String error) {
    return 'Error de importación: $error';
  }

  @override
  String get taxWordGst => 'GST';

  @override
  String get taxWordTax => 'Impuesto';

  @override
  String get commonMoreLabel => 'Más';

  @override
  String get productMgmtSellingAtLossTitle => 'Venta con pérdida';

  @override
  String productMgmtSellingAtLossMessage(String purchase, String sale) {
    return 'El precio de compra ($purchase) es mayor que el precio de venta ($sale). ¿Guardar de todos modos?';
  }

  @override
  String get actionSaveAnyway => 'Guardar de todos modos';

  @override
  String get productMgmtAdvancedInformationLabel => 'Información avanzada';

  @override
  String get productMgmtStorageLocationLabel => 'Ubicación de almacenamiento';

  @override
  String get productMgmtContainerNumberLabel => 'Número de contenedor';

  @override
  String get productMgmtBatchNumberLabel => 'Número de lote';

  @override
  String get productMgmtExpiryDateLabel => 'Fecha de caducidad';

  @override
  String get productMgmtManufactureDateLabel => 'Fecha de fabricación';

  @override
  String get productMgmtManufactureNameLabel => 'Manufacturer Name';

  @override
  String get productMgmtSupplierNameLabel => 'Nombre del proveedor';

  @override
  String get productMgmtSkuCodeLabel => 'Código SKU';

  @override
  String get productMgmtNotesLabel => 'Notas';

  @override
  String get productMgmtMrpLabel => 'PVP';

  @override
  String get fieldEnterValidPriceMessage => 'Introduce un precio válido';

  @override
  String get fieldEnterValidStockMessage => 'Introduce un stock válido';

  @override
  String get fieldTaxRangeMessage => 'El impuesto debe estar entre 0 y 100';

  @override
  String get productMgmtImportProductsCsvTitle =>
      'Importar productos desde CSV';

  @override
  String get productMgmtCsvDescName => 'Nombre del producto';

  @override
  String get productMgmtCsvDescPrice => 'Precio unitario (numérico)';

  @override
  String get productMgmtCsvDescHsnCode => 'Código HSN / SAC';

  @override
  String get productMgmtCsvDescDescription => 'Descripción breve';

  @override
  String get productMgmtCsvDescTaxRate =>
      'Impuesto % (0–100), predeterminado 0';

  @override
  String get productMgmtCsvDescStock => 'Cantidad en stock, predeterminado 0';

  @override
  String get productMgmtCsvDescType =>
      '«product» o «service», predeterminado product';

  @override
  String get productMgmtCsvDescDefaultDiscount =>
      'Importe de descuento fijo (moneda), predeterminado 0';

  @override
  String get productMgmtCsvDescPurchasePrice =>
      'Precio de costo (numérico), predeterminado 0';

  @override
  String get productMgmtCsvDescAliasName =>
      'Nombre de visualización en idioma local para los PDF';

  @override
  String get productMgmtCsvDescUnit =>
      'Unidad de medida (ej. kg, bolsa, uds), predeterminado pcs';

  @override
  String get productMgmtCsvDescUnlimitedStock =>
      '1/true para stock ilimitado, predeterminado 0';

  @override
  String get productMgmtCsvDescPriceIncludesTax =>
      '1/true si el precio ya incluye impuestos, predeterminado 0';

  @override
  String get productMgmtCsvDescLowStockLimit =>
      'Umbral de stock bajo del producto, vacío = 10 por defecto';

  @override
  String get productMgmtCsvDescUqc =>
      'GST unit code (UQC), e.g. PCS, KGS; NA for services';

  @override
  String get productMgmtCsvDescGstCategory =>
      '0% tax only: blank = nil-rated, exempt, or non_gst';

  @override
  String get productMgmtCsvDescStorageLocation =>
      'Ubicación de almacén/estante';

  @override
  String get productMgmtCsvDescContainerNumber => 'Número de contenedor/caja';

  @override
  String get productMgmtCsvDescBatchNumber => 'Número de lote';

  @override
  String get productMgmtCsvDescExpiryDate => 'Fecha de caducidad';

  @override
  String get productMgmtCsvDescManufactureDate => 'Fecha de fabricación';

  @override
  String get productMgmtCsvDescManufactureName => 'Manufacturer name';

  @override
  String get productMgmtCsvDescSupplierName => 'Nombre del proveedor';

  @override
  String get productMgmtCsvDescSkuCode => 'Código SKU';

  @override
  String get productMgmtCsvDescNotes => 'Notas de texto libre';

  @override
  String get productMgmtCsvDescMrp =>
      'Precio de venta al público máximo (numérico), vacío = ninguno';

  @override
  String get productMgmtCsvDuplicateNote =>
      'Los duplicados se detectan por el nombre del producto (sin distinguir mayúsculas). Se te preguntará si deseas sobrescribir u omitir cada uno.';

  @override
  String get productMgmtCsvMissingRequiredNote =>
      'Las filas sin nombre o precio se omiten y se informan.';

  @override
  String get productMgmtSelectCsvDialogTitle => 'Seleccionar CSV de productos';

  @override
  String get productMgmtCsvMissingPriceColumnMessage =>
      'Falta la columna requerida en el CSV: «price»';

  @override
  String productMgmtRowInvalidPriceMessage(int n, String price) {
    return 'Fila $n: precio inválido «$price» — omitida';
  }

  @override
  String productMgmtRowValueTooLargeMessage(
      int n, String column, String value) {
    return 'Fila $n: $column «$value» es demasiado grande (máx. 10 dígitos) — omitida';
  }

  @override
  String get productMgmtImportingTitle => 'Importando productos';

  @override
  String get productMgmtDuplicatesMatchedByNameLabel =>
      'Duplicados (coincidentes por nombre):';

  @override
  String productMgmtWillImportMessage(int total) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: 'Se importarán $total productos.',
      one: 'Se importará 1 producto.',
    );
    return '$_temp0';
  }

  @override
  String get productMgmtNoProductsToDeleteMessage =>
      'No hay productos para eliminar.';

  @override
  String get productMgmtDeleteAllTitle => 'Eliminar todos los productos';

  @override
  String productMgmtDeleteAllBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Esto eliminará permanentemente los $count productos. Las facturas existentes no se ven afectadas. Esto no se puede deshacer.',
      one:
          'Esto eliminará permanentemente el único producto. Las facturas existentes no se ven afectadas. Esto no se puede deshacer.',
    );
    return '$_temp0';
  }

  @override
  String get productMgmtAllDeletedMessage =>
      'Todos los productos han sido eliminados.';

  @override
  String productMgmtDeleteAllErrorMessage(String error) {
    return 'Error al eliminar productos: $error';
  }

  @override
  String get productMgmtSaveProductsCsvDialogTitle =>
      'Guardar CSV de productos';

  @override
  String get productMgmtExportToPdfTitle => 'Exportar a PDF';

  @override
  String productMgmtExportPdfChoiceMessage(int pageSize, int allCount) {
    return '¿Exportar la página actual ($pageSize productos) o los $allCount productos?';
  }

  @override
  String get productMgmtCurrentPageLabel => 'Página actual';

  @override
  String get productMgmtAllProductsLabel => 'Todos los productos';

  @override
  String get productMgmtSaveProductsPdfDialogTitle =>
      'Guardar PDF de productos';

  @override
  String get productMgmtTitle => 'Gestión de productos';

  @override
  String get productMgmtSubtitle => 'Gestiona tus productos y servicios';

  @override
  String get productMgmtNewProductButton => 'Nuevo producto';

  @override
  String get productMgmtSearchHint =>
      'Buscar productos por nombre, alias, HSN/SAC, SKU…';

  @override
  String get productMgmtFilterByStockStatusTooltip =>
      'Filtrar por estado de stock';

  @override
  String get productMgmtAllStockLevelsLabel => 'Todos los niveles de stock';

  @override
  String get productMgmtLowStockLabel => 'Stock bajo';

  @override
  String get productMgmtLowStockTabLabel => 'Stock bajo';

  @override
  String get productMgmtOutOfStockLabel => 'Sin stock';

  @override
  String get productMgmtOutOfStockTabLabel => 'Sin stock';

  @override
  String get productMgmtExpiredLabel => 'Caducado';

  @override
  String get productMgmtSortPriceLowHigh => 'Precio ascendente';

  @override
  String get productMgmtSortPriceHighLow => 'Precio descendente';

  @override
  String get productMgmtSortStockLowHigh => 'Stock ascendente';

  @override
  String get productMgmtSortStockHighLow => 'Stock descendente';

  @override
  String get productMgmtServicesTabLabel => 'Servicios';

  @override
  String get productMgmtColSlNo => 'N.° SEC.';

  @override
  String get productMgmtColNameAlias => 'NOMBRE / ALIAS';

  @override
  String get productMgmtColHsnSac => 'HSN / SAC';

  @override
  String get productMgmtColPrice => 'PRECIO';

  @override
  String get productMgmtColPurchase => 'COMPRA';

  @override
  String get productMgmtColStock => 'STOCK';

  @override
  String get productMgmtColTaxPercent => 'IMPUESTO %';

  @override
  String get productMgmtColExpiryDate => 'FECHA DE CADUCIDAD';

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
    return 'Mostrando $from a $to de $total productos';
  }

  @override
  String get productMgmtAddFirstProductSubtitle =>
      'Agrega tu primer producto para comenzar';

  @override
  String get productMgmtColumnsBannerTitle =>
      'Nuevo: personaliza los campos del producto';

  @override
  String get productMgmtColumnsBannerSubtitle =>
      'Elige qué campos mostrar para un catálogo más simple. Configuración > Personalizar detalles del producto.';

  @override
  String get productMgmtConfigureAction => 'Configurar';

  @override
  String get customerMgmtDetailsBannerTitle => 'New: Customize customer fields';

  @override
  String get customerMgmtDetailsBannerSubtitle =>
      'Add shipping address, date of birth, age, gender or your own fields. Settings > Customer Details.';

  @override
  String productMgmtAddNewItemTitle(String type) {
    return 'Agregar nuevo $type';
  }

  @override
  String get productMgmtEnterProductDetailsSubtitle =>
      'Introduce los detalles del producto';

  @override
  String get productMgmtSaveProductButton => 'Guardar producto';

  @override
  String get productMgmtAliasNameLabel =>
      'Nombre de alias (para el PDF de la factura)';

  @override
  String get productMgmtAliasHelperText =>
      'Nombre de visualización opcional en idioma local usado solo en facturas PDF.';

  @override
  String get productMgmtDescriptionLabel => 'Descripción';

  @override
  String get productMgmtHsnSacLabel => 'HSN/SAC';

  @override
  String get productMgmtSalePriceLabel => 'Precio de venta';

  @override
  String get productMgmtPurchasePriceLabel => 'Precio de compra';

  @override
  String get productMgmtDefaultDiscountLabel => 'Descuento predeterminado';

  @override
  String get productMgmtTaxPercentLabel => 'Impuesto (%)';

  @override
  String get productMgmtPerItemTaxModeOnlyLabel =>
      'Solo modo de impuesto por artículo';

  @override
  String get productMgmtSectionGeneral => 'General';

  @override
  String get productMgmtSectionPricing => 'Precios';

  @override
  String get productMgmtSectionInventory => 'Inventario';

  @override
  String get productMgmtUnlimitedStockLabel => 'Stock ilimitado';

  @override
  String get productMgmtTrackInfiniteStockSubtitle =>
      'Rastrear stock infinito para este producto';

  @override
  String get productMgmtLowStockLimitLabel => 'Límite de stock bajo';

  @override
  String get productMgmtLowStockLimitHelper =>
      'Aparece en Stock bajo cuando el stock es igual o menor a este número. Déjelo vacío para usar el valor predeterminado (10).';

  @override
  String get productMgmtTipEnableCustomFieldsMessage =>
      'Consejo: habilita campos personalizados desde Columnas para agregar más detalles.';

  @override
  String get productMgmtEditProductTitle => 'Editar producto';

  @override
  String get productMgmtViewProductTitle => 'Ver producto';

  @override
  String get productMgmtUpdateProductDetailsSubtitle =>
      'Actualizar detalles del producto';

  @override
  String get productMgmtProductDetailsSubtitle => 'Detalles del producto';

  @override
  String get productMgmtUpdatedMessage =>
      '¡Producto/Servicio actualizado con éxito!';

  @override
  String get productMgmtDeleteProductButton => 'Eliminar producto';

  @override
  String get productMgmtSaveChangesButton => 'Guardar cambios';

  @override
  String get fieldUnitLabel => 'Unidad';

  @override
  String get productMgmtAddedMessage => '¡Producto agregado con éxito!';

  @override
  String productMgmtAddErrorMessage(String error) {
    return 'Error al agregar el producto: $error';
  }

  @override
  String productMgmtLoadErrorMessage(String error) {
    return 'Error al cargar los productos: $error';
  }

  @override
  String get productMgmtDeletedMessage => '¡Producto eliminado con éxito!';

  @override
  String productMgmtImportedMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '¡$count productos importados con éxito!',
      one: '¡1 producto importado con éxito!',
    );
    return '$_temp0';
  }

  @override
  String get productMgmtTotalItemsSubtitle => 'Total de artículos';

  @override
  String get productMgmtTangibleProductsSubtitle => 'Productos tangibles';

  @override
  String get productMgmtNonTangibleServicesSubtitle => 'Servicios intangibles';

  @override
  String get productMgmtNeedAttentionSubtitle => 'Requiere atención';

  @override
  String get productMgmtProductNameLabel => 'Nombre del producto';

  @override
  String get productMgmtPriceLabel => 'Precio';

  @override
  String get actionClear => 'Borrar';

  @override
  String get reportsAboutConversionRateTitle =>
      'Acerca de la tasa de conversión';

  @override
  String reportsAgedReceivablesTitle(int count) {
    return 'Cuentas por cobrar vencidas ($count)';
  }

  @override
  String get reportsAllCurrenciesLabel => 'Todas las monedas';

  @override
  String get reportsArAgingSummaryTitle =>
      'Resumen de antigüedad de cuentas por cobrar';

  @override
  String get reportsAvgInvoiceValueLabel => 'Valor promedio de factura';

  @override
  String get reportsBalanceColumnLabel => 'Saldo';

  @override
  String get reportsBilledLabel => 'Facturado';

  @override
  String get reportsBucket0to30Label => '0 a 30 días';

  @override
  String get reportsBucket31to60Label => '31 a 60 días';

  @override
  String get reportsBucket61to90Label => '61 a 90 días';

  @override
  String get reportsBucket90PlusLabel => '90+ días';

  @override
  String get reportsBucketLabel => 'Categoría';

  @override
  String get reportsClosingLabel => 'Saldo final';

  @override
  String get reportsCogsColumnLabel => 'Costo de ventas';

  @override
  String get reportsConversionRateExplanationBody =>
      'Tasa de conversión = Facturas creadas ÷ Presupuestos emitidos × 100.\nUna tasa superior al 100% significa que se generaron más facturas que presupuestos en el período seleccionado (habitual cuando las facturas se crean directamente sin un presupuesto previo).\n\nNota: esta es una relación a nivel de período, no un seguimiento individual de presupuesto a factura.';

  @override
  String get reportsConversionRateLabel => 'Tasa de conversión';

  @override
  String get reportsCreditColumnLabel => 'Crédito';

  @override
  String get reportsCurrencySectionLabel => 'MONEDA';

  @override
  String get reportsCurrentBucketLabel => 'Corriente';

  @override
  String reportsCurrentSelectedCurrencyLabel(String currency) {
    return 'Moneda actualmente seleccionada ($currency)';
  }

  @override
  String get reportsCustomRangeLabel => 'Rango personalizado';

  @override
  String get reportsDailySalesProfitTitle => 'Ventas y ganancias diarias';

  @override
  String reportsDaysCountLabel(int d) {
    return '$d días';
  }

  @override
  String get reportsDaysOverdueLabel => 'Días de atraso';

  @override
  String get reportsDebitColumnLabel => 'Débito';

  @override
  String get reportsDiscountGivenColumnLabel => 'Descuento otorgado';

  @override
  String get reportsExportCsvLabel => 'Exportar CSV';

  @override
  String reportsFilteredToDateLabel(String date) {
    return 'Filtrado al $date';
  }

  @override
  String reportsInvoiceCountInPeriodLabel(int count, String scope) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString facturas en el período · $scope',
      one: '1 factura en el período · $scope',
    );
    return '$_temp0';
  }

  @override
  String get reportsInvoiceIdLabel => 'Número de factura';

  @override
  String get reportsInvoicedLabel => 'Facturado';

  @override
  String get reportsInvoicesColumnLabel => 'Facturas';

  @override
  String get reportsInvoicesInPeriodLabel => 'Facturas en el período';

  @override
  String reportsLabelWithCountLabel(String label, int count) {
    return '$label ($count)';
  }

  @override
  String get reportsMarginColumnLabel => 'Margen';

  @override
  String get reportsMaxRangeOneYearMessage =>
      'El rango máximo es de 1 año. La fecha final se limitó.';

  @override
  String get reportsMaxRangeThirtyOneDaysMessage =>
      'El rango máximo es de 31 días. La fecha final se limitó.';

  @override
  String reportsMissingCostBannerMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count artículos vendidos en este período no tienen precio de compra definido — la ganancia/margen está subestimado para esos artículos hasta que se agregue un precio de compra al producto.',
      one:
          '1 artículo vendido en este período no tiene precio de compra definido — la ganancia/margen está subestimado para ese artículo hasta que se agregue un precio de compra al producto.',
    );
    return '$_temp0';
  }

  @override
  String get reportsMonthYearLabel => 'Mes y año';

  @override
  String get reportsMonthlyRevenueTrendTitle =>
      'Tendencia de ingresos mensuales';

  @override
  String get reportsMonthlyBreakdownTitle => 'Desglose mensual';

  @override
  String get reportsMonthColumnLabel => 'Mes';

  @override
  String get reportsTotalRowLabel => 'Total';

  @override
  String get reportsNavDailyReportLabel => 'Informe diario';

  @override
  String get reportsNavWrittenOffLabel => 'Castigados';

  @override
  String get reportsWrittenOffHint =>
      'Deudas incobrables / saldos irrecuperables, por fecha de castigo. No cuentan como dinero recibido.';

  @override
  String get reportsWrittenOffEmptyMessage => 'No hay castigos en este período';

  @override
  String get reportsWrittenOffDateLabel => 'Castigado el';

  @override
  String get reportsNavCollectionsLabel => 'Cobros';

  @override
  String get reportsCollectionsTitle => 'Dinero recibido por día';

  @override
  String get reportsCollectionsHint =>
      'Los pagos cuentan el día en que se reciben, incluso de facturas anteriores. Toca un día para ver sus pagos.';

  @override
  String get reportsCollectionsReceivedLabel => 'Recibido';

  @override
  String get reportsCollectionsRefundsLabel => 'Reembolsos';

  @override
  String get reportsCollectionsNetLabel => 'Neto recibido';

  @override
  String get reportsCollectionsEmptyMessage =>
      'No se recibieron pagos en este período';

  @override
  String reportsCollectionsBillDateLabel(String date) {
    return 'Factura $date';
  }

  @override
  String get reportsNavInventoryLabel => 'Inventory';

  @override
  String get reportsNavInvoiceStatusLabel => 'Estado de facturas';

  @override
  String get reportsNavReceivablesLabel => 'Cuentas por cobrar';

  @override
  String get reportsNavRevenueLabel => 'Ingresos';

  @override
  String get reportsNavTaxLabel => 'Impuesto';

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
  String get reportsNoCustomerDataMessage =>
      'Sin datos de clientes en este período';

  @override
  String get reportsNoCustomersMatchSearchMessage =>
      'Ningún cliente coincide con esta búsqueda';

  @override
  String get reportsNoCustomersWithInvoicesMessage =>
      'No hay clientes con facturas';

  @override
  String get reportsNoDueDateLabel => 'Sin fecha de vencimiento';

  @override
  String get reportsNoInvoiceDataMessage =>
      'Sin datos de facturas en este período';

  @override
  String get reportsNoInvoicesInPeriodMessage => 'Sin facturas en este período';

  @override
  String get reportsNoInvoicesMatchFilterMessage =>
      'Ninguna factura coincide con este filtro';

  @override
  String get reportsNoOutstandingInvoicesMessage =>
      'No hay facturas pendientes';

  @override
  String get reportsNoProductDataMessage =>
      'Sin datos de productos en este período';

  @override
  String get reportsNoSalesInPeriodMessage => 'Sin ventas en este período';

  @override
  String get reportsNoStatementActivityMessage =>
      'Sin actividad de estado de cuenta para este cliente';

  @override
  String get reportsNoTaxableItemsMessage =>
      'Sin artículos gravables en este período';

  @override
  String get reportsNoTransactionsMessage =>
      'Sin transacciones en este período';

  @override
  String get reportsOpeningLabel => 'Saldo inicial';

  @override
  String get reportsOverviewLabel => 'Resumen';

  @override
  String get reportsPaymentStatusBreakdownTitle =>
      'Desglose del estado de pago';

  @override
  String get reportsPeriodSectionLabel => 'PERÍODO';

  @override
  String get reportsPresetLast30DaysLabel => 'Últimos 30 días';

  @override
  String get reportsPresetLast3MonthsLabel => 'Últimos 3 meses';

  @override
  String get reportsPresetLast6MonthsLabel => 'Últimos 6 meses';

  @override
  String get reportsPresetLastFYLabel => 'Año fiscal anterior';

  @override
  String get reportsPresetThisFYLabel => 'Año fiscal actual';

  @override
  String get reportsPresetThisYearLabel => 'Este año';

  @override
  String get reportsProductServiceColumnLabel => 'Producto / Servicio';

  @override
  String get reportsProfitLabel => 'Ganancia';

  @override
  String get reportsQuotationsIssuedLabel => 'Presupuestos emitidos';

  @override
  String get reportsRankByProfitLabel => 'Clasificación: Ganancia';

  @override
  String get reportsRankByRevenueLabel => 'Clasificación: Ingresos';

  @override
  String get reportsReferenceColumnLabel => 'Número de documento';

  @override
  String get reportsSalesColumnLabel => 'Ventas';

  @override
  String get reportsSaveCsvReportTitle => 'Guardar informe CSV';

  @override
  String get reportsSavePdfReportTitle => 'Guardar informe PDF';

  @override
  String reportsSavedAtMessage(String path) {
    return 'Guardado: $path';
  }

  @override
  String get reportsSelectCustomerTitle => 'Seleccionar cliente';

  @override
  String get reportsSelectDailyRangeMaxDaysHelpText =>
      'Seleccione una fecha o rango de fechas (máx. 31 días)';

  @override
  String get reportsSelectDateRangeMaxYearHelpText =>
      'Seleccione un rango de fechas (máx. 1 año)';

  @override
  String get reportsShareLabel => 'Parte';

  @override
  String reportsShowingInvoicesDatedLabel(String range) {
    return 'Mostrando facturas con fecha $range';
  }

  @override
  String reportsShowingRangeLabel(int start, int end, int total) {
    return '$start – $end de $total';
  }

  @override
  String get reportsSlColumnLabel => 'N.°';

  @override
  String get reportsStatementsLabel => 'Estados de cuenta';

  @override
  String get reportsTaxCollectedByRateTitle => 'Impuesto recaudado por tasa';

  @override
  String get reportsTaxCollectedLabel => 'Impuesto recaudado';

  @override
  String get reportsTaxableAmountLabel => 'Base imponible';

  @override
  String get reportsGrossAmountLabel => 'Bruto';

  @override
  String get reportsTaxAccrualNote =>
      'Impuesto cargado en facturas con fecha de este período — base devengo, antes del pago.';

  @override
  String get reportsTaxRateBucketsLabel => 'Rangos de tasa de impuesto';

  @override
  String get reportsTodayLabel => 'Hoy';

  @override
  String reportsTopCustomersByRevenueTitle(int count) {
    return 'Los $count principales clientes por ingresos';
  }

  @override
  String reportsTopProductsByMetricTitle(int count, String metric) {
    return 'Los $count principales productos / servicios por $metric';
  }

  @override
  String get reportsTotalBilledLabel => 'Total facturado';

  @override
  String get reportsTotalCollectedLabel => 'Total cobrado';

  @override
  String reportsTotalInvoicesCountLabel(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString facturas en total',
      one: '1 factura en total',
    );
    return '$_temp0';
  }

  @override
  String get reportsTotalInvoicesLabel => 'Total de facturas';

  @override
  String get reportsRealizedProfitLabel => 'Ganancia realizada';

  @override
  String get reportsTotalProfitLabel => 'Ganancia total';

  @override
  String get reportsTotalTaxCollectedLabel => 'Total de impuestos recaudados';

  @override
  String get reportsTypeColumnLabel => 'Tipo';

  @override
  String get reportsUnitsSoldColumnLabel => 'Unidades vendidas';

  @override
  String userMgmtLoadErrorMessage(String error) {
    return 'Error al cargar usuarios: $error';
  }

  @override
  String get userMgmtAddedMessage => 'Usuario añadido correctamente';

  @override
  String get userMgmtUpdatedMessage => 'Usuario actualizado correctamente';

  @override
  String userMgmtSaveErrorMessage(String error) {
    return 'Error al guardar el usuario: $error';
  }

  @override
  String get userMgmtChangePasswordTitle => 'Cambiar contraseña';

  @override
  String userMgmtUserColonLabel(String username) {
    return 'Usuario: $username';
  }

  @override
  String get userMgmtCurrentPasswordLabel => 'Contraseña actual';

  @override
  String get userMgmtCurrentPasswordRequiredMessage =>
      'Se requiere la contraseña actual';

  @override
  String get userMgmtNewPasswordLabel => 'Nueva contraseña';

  @override
  String get userMgmtNewPasswordRequiredMessage =>
      'Se requiere la nueva contraseña';

  @override
  String get userMgmtPasswordMinLengthMessage =>
      'La contraseña debe tener al menos 6 caracteres';

  @override
  String get userMgmtConfirmNewPasswordLabel => 'Confirmar nueva contraseña';

  @override
  String get userMgmtConfirmPasswordRequiredMessage =>
      'Por favor confirme su contraseña';

  @override
  String get userMgmtPasswordsDoNotMatchMessage =>
      'Las contraseñas no coinciden';

  @override
  String get userMgmtPasswordChangedMessage =>
      'Contraseña cambiada correctamente';

  @override
  String get userMgmtCurrentPasswordIncorrectMessage =>
      'La contraseña actual es incorrecta';

  @override
  String get userMgmtDeleteUserTitle => 'Eliminar usuario';

  @override
  String get userMgmtDeleteUserConfirmLabel =>
      '¿Está seguro de que desea eliminar al usuario:';

  @override
  String get userMgmtActionCannotBeUndoneMessage =>
      'Esta acción no se puede deshacer.';

  @override
  String get userMgmtDeletedMessage => 'Usuario eliminado correctamente';

  @override
  String get userMgmtCantDeleteOwnAccountMessage =>
      'No puede eliminar su propia cuenta';

  @override
  String get userMgmtCantDemoteLastAdminMessage =>
      'No puede cambiar el rol del único administrador';

  @override
  String get userMgmtCantChangeOwnRoleMessage =>
      'No puede cambiar su propio rol';

  @override
  String get userMgmtUsernameTakenMessage =>
      'Ese nombre de usuario ya está en uso';

  @override
  String get userMgmtDeleteSelectedTitle =>
      '¿Eliminar los usuarios seleccionados?';

  @override
  String userMgmtBulkDeleteBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Esto eliminará permanentemente $count usuarios. Esta acción no se puede deshacer.',
      one:
          'Esto eliminará permanentemente 1 usuario. Esta acción no se puede deshacer.',
    );
    return '$_temp0';
  }

  @override
  String get userMgmtOwnAccountSkippedMessage =>
      'Su propia cuenta estaba en la selección, pero se omitirá.';

  @override
  String userMgmtBulkDeletedMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count usuarios eliminados',
      one: '1 usuario eliminado',
    );
    return '$_temp0';
  }

  @override
  String userMgmtBulkDeleteErrorMessage(String error) {
    return 'Error al eliminar usuarios: $error';
  }

  @override
  String get userMgmtTitle => 'Gestión de usuarios';

  @override
  String get userMgmtSubtitle =>
      'Gestione los usuarios de la aplicación y los permisos de acceso';

  @override
  String get userMgmtAddUserButton => 'Añadir usuario';

  @override
  String get userMgmtSearchHint => 'Buscar usuarios por nombre o rol…';

  @override
  String get userMgmtFilterByRoleTooltip => 'Filtrar por rol';

  @override
  String get userMgmtAllRolesLabel => 'Todos los roles';

  @override
  String get userMgmtAllLabel => 'Todos';

  @override
  String userMgmtRoleColonLabel(String role) {
    return 'Rol: $role';
  }

  @override
  String get userMgmtColUser => 'USUARIO';

  @override
  String get userMgmtColRole => 'ROL';

  @override
  String get userMgmtYouBadgeLabel => 'Tú';

  @override
  String get userMgmtDeleteSelectedMenuLabel => 'Eliminar seleccionados';

  @override
  String get userMgmtBulkActionsTooltip => 'Acciones masivas';

  @override
  String get userMgmtBulkActionsLabel => 'Acciones masivas';

  @override
  String userMgmtShowingRangeLabel(int from, int to, int total) {
    return 'Mostrando $from a $to de $total usuarios';
  }

  @override
  String get userMgmtNoUsersFoundMessage => 'No se encontraron usuarios';

  @override
  String get userMgmtAddNewUserTitle => 'Añadir nuevo usuario';

  @override
  String get userMgmtEditUserTitle => 'Editar usuario';

  @override
  String get userMgmtUsernameRequiredLabel => 'Nombre de usuario *';

  @override
  String get userMgmtEnterUsernameHint => 'Ingrese el nombre de usuario';

  @override
  String get userMgmtUsernameRequiredMessage =>
      'El nombre de usuario es obligatorio';

  @override
  String get userMgmtUsernameMinLengthMessage =>
      'El nombre de usuario debe tener al menos 3 caracteres';

  @override
  String get userMgmtPasswordRequiredLabel => 'Contraseña *';

  @override
  String get userMgmtEnterPasswordHint => 'Ingrese la contraseña';

  @override
  String get userMgmtPasswordRequiredMessage => 'La contraseña es obligatoria';

  @override
  String get userMgmtMinimum6CharsMessage => 'Mínimo 6 caracteres';

  @override
  String get userMgmtRoleRequiredLabel => 'Rol *';

  @override
  String get userMgmtRoleRequiredMessage => 'El rol es obligatorio';

  @override
  String get userMgmtSaveUserButton => 'Guardar usuario';

  @override
  String get userMgmtThisIsYourAccountMessage => 'Esta es tu cuenta';

  @override
  String get invoiceSettingsAppBarTitle => 'Configuración de facturas';

  @override
  String get invoiceSettingsSavedMessage =>
      '¡Configuración de facturas guardada correctamente!';

  @override
  String get invoiceSettingsSignatureTooLargeMessage =>
      'La imagen de la firma debe ser menor de 2 MB.';

  @override
  String get invoiceSettingsWatermarkTooLargeMessage =>
      'La imagen de la marca de agua debe ser menor de 2 MB.';

  @override
  String get invoiceSettingsSectionGeneral => 'General';

  @override
  String get invoiceSettingsSectionBranding => 'Marca';

  @override
  String get invoiceSettingsSectionTax => 'Impuesto y GST';

  @override
  String get invoiceSettingsSectionTitlesLayouts => 'Títulos y diseños';

  @override
  String get invoiceSettingsSectionItems => 'Artículos de la factura';

  @override
  String get invoiceSettingsSectionSuppliers => 'Proveedores';

  @override
  String get settingsEnablePurchaseBillsSuppliersLabel =>
      'Habilitar Facturas de compra y Proveedores';

  @override
  String get settingsEnablePurchaseBillsSuppliersSubtitle =>
      'Muestra Facturas de compra y Proveedores en el menú del panel';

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
  String get invoiceSettingsCustomerFieldsHeader => 'Campos del cliente';

  @override
  String get invoiceSettingsCustomerFieldsHint =>
      'Datos adicionales que puedes registrar en clientes y facturas. Cada uno aparece en los formularios de cliente y factura, y se imprime en los PDF, solo cuando está activado.';

  @override
  String get invoiceSettingsShippingAddressLabel =>
      'Dirección de envío separada';

  @override
  String get invoiceSettingsShippingAddressSubtitle =>
      'Añade nombre, teléfono y dirección de envío. Si es la misma que la de facturación, solo se imprime un bloque';

  @override
  String get invoiceSettingsCustomerDobLabel => 'Fecha de nacimiento';

  @override
  String get invoiceSettingsCustomerDobSubtitle =>
      'Registra la fecha de nacimiento del cliente. Si se indica, la edad se calcula a partir de ella';

  @override
  String get invoiceSettingsCustomerAgeLabel => 'Edad';

  @override
  String get invoiceSettingsCustomerAgeSubtitle =>
      'Registra la edad del cliente. Solo se usa si no hay fecha de nacimiento';

  @override
  String get invoiceSettingsCustomerGenderLabel => 'Género';

  @override
  String get invoiceSettingsCustomerGenderSubtitle =>
      'Registra el género del cliente (Masculino / Femenino / Otro)';

  @override
  String get invoiceSettingsCustomerCustomFieldsLabel =>
      'Campos personalizados del cliente';

  @override
  String get invoiceSettingsCustomerCustomFieldsSubtitle =>
      'Define tus propios campos de cliente (p. ej., ID de paciente, grupo sanguíneo) y rellénalos en cada cliente';

  @override
  String get invoiceSettingsCustomerCustomFieldHint => 'p. ej., ID de paciente';

  @override
  String get invoiceSettingsPrintOnPdfLabel => 'Imprimir en PDF';

  @override
  String get invoiceSettingsPrintOnPdfSubtitle =>
      'Mostrar este campo en los PDF de factura y en los recibos térmicos';

  @override
  String get customFieldPrintedOnPdfTooltip =>
      'Se imprime en el PDF: haz clic para ocultarlo';

  @override
  String get customFieldNotPrintedOnPdfTooltip =>
      'No se imprime en el PDF: haz clic para imprimirlo';

  @override
  String customFieldMaxReachedHint(int max) {
    return 'Puedes añadir hasta $max campos.';
  }

  @override
  String get customerFieldDobLabel => 'Fecha de nacimiento';

  @override
  String get customerFieldClearDobTooltip => 'Borrar fecha de nacimiento';

  @override
  String get customerFieldAgeLabel => 'Edad';

  @override
  String get customerFieldAgeFromDobHelper =>
      'Calculada a partir de la fecha de nacimiento';

  @override
  String get customerFieldAgeInvalidMessage =>
      'Introduce una edad entre 0 y 150';

  @override
  String get customerFieldGenderLabel => 'Género';

  @override
  String get customerFieldGenderNotSpecified => 'Sin especificar';

  @override
  String get customerFieldGenderMale => 'Masculino';

  @override
  String get customerFieldGenderFemale => 'Femenino';

  @override
  String get customerFieldGenderOther => 'Otro';

  @override
  String get customerFieldShippingSameAsBillingLabel =>
      'Dirección de envío igual a la de facturación';

  @override
  String get customerFieldShipToNotPrintedHint =>
      'Mientras esté marcado, solo la dirección de facturación se imprime en el PDF.';

  @override
  String get customerFieldShipToHeader => 'Enviar a';

  @override
  String get createInvoiceCustomerDetailsDialogTitle => 'Datos del cliente';

  @override
  String get customerFieldPersonalDetailsHeader => 'Datos personales';

  @override
  String get customerFieldAdditionalDetailsHeader => 'Datos adicionales';

  @override
  String get customerFieldCopyFromBillingButton => 'Copiar de facturación';

  @override
  String get customerFieldRecipientNameLabel => 'Nombre del destinatario';

  @override
  String get customerFieldRecipientPhoneLabel => 'Teléfono del destinatario';

  @override
  String get customerFieldShippingAddressLabel => 'Dirección de envío';

  @override
  String get customerFieldShippingAddressRequiredMessage =>
      'Introduce una dirección de envío o marca \"igual a la de facturación\"';

  @override
  String get customerMgmtCsvDescShippingName =>
      'Nombre del destinatario del envío';

  @override
  String get customerMgmtCsvDescShippingPhone =>
      'Teléfono del destinatario del envío';

  @override
  String get customerMgmtCsvDescShippingAddress =>
      'Dirección de envío. Vacío = igual a la de facturación';

  @override
  String get customerMgmtCsvDescDob =>
      'Fecha de nacimiento, yyyy-MM-dd (p. ej., 1990-06-15)';

  @override
  String get customerMgmtCsvDescAge =>
      'Edad en años (solo se usa si dob está vacío)';

  @override
  String get customerMgmtCsvDescGender => 'male, female u other';

  @override
  String get customerMgmtCsvDescCustomField =>
      'Una columna por cada campo personalizado del cliente, encabezado custom:<nombre del campo> (p. ej., custom:Patient ID)';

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
  String get invoiceSettingsPrefixLabel => 'Prefijo de factura';

  @override
  String get invoiceSettingsStartingNumberHelper =>
      'La primera factura comenzará con este número';

  @override
  String get invoiceSettingsStartingNumberLockedMessage =>
      'El número inicial de factura no se puede cambiar mientras existan facturas. Elimine permanentemente todas las facturas/cotizaciones (incluida la papelera) y vuelva a intentarlo.';

  @override
  String get invoiceSettingsQuantityColumnLabel =>
      'Etiqueta de la columna Cantidad';

  @override
  String get invoiceSettingsAdditionalInfoLabel => 'Información adicional';

  @override
  String get invoiceSettingsThankYouNoteLabel => 'Nota de agradecimiento';

  @override
  String get invoiceSettingsHideInvoiceNumberLabel =>
      'Ocultar número de factura por defecto';

  @override
  String get invoiceSettingsHideInvoiceNumberSubtitle =>
      'Activar \"Ocultar número de factura en el PDF\" por defecto al crear nuevas facturas.';

  @override
  String get invoiceSettingsTaxRateHint => 'ej. 18';

  @override
  String get invoiceSettingsTaxRateHelper => 'Se aplica a las nuevas facturas';

  @override
  String get invoiceSettingsTaxEnabledLabel => 'Impuesto activado por defecto';

  @override
  String get invoiceSettingsTaxEnabledSubtitle =>
      'Activar el interruptor de impuesto por defecto al crear nuevas facturas.';

  @override
  String get invoiceSettingsTaxModeLabel =>
      'Modo de tasa de impuesto por defecto';

  @override
  String get invoiceSettingsAppliesNewInvoicesOnly =>
      'Solo se aplica a las nuevas facturas';

  @override
  String get invoiceSettingsTaxModeGlobal => 'Global';

  @override
  String get invoiceSettingsTaxModePerItem => 'Por artículo';

  @override
  String get invoiceSettingsShowGstFieldsLabel => 'Activar GST';

  @override
  String get invoiceSettingsShowGstFieldsSubtitle =>
      'Para empresas registradas en GST en India: estado, lugar de suministro, inversión del sujeto pasivo, CGST/SGST, unidad GST e informes GST';

  @override
  String get invoiceSettingsShowCgstSgstLabel => 'Mostrar CGST/SGST';

  @override
  String get invoiceSettingsShowCgstSgstSubtitle =>
      'Dividir el impuesto en CGST + SGST en las facturas (solo India).';

  @override
  String get invoiceSettingsDefaultGstTitleLabel =>
      'Título de factura GST por defecto';

  @override
  String get invoiceSettingsDefaultTaxTitleLabel =>
      'Título de factura de impuesto por defecto';

  @override
  String get invoiceSettingsGstTitleHelperGst =>
      'Preseleccionado en las nuevas facturas — ej. \"Bill of Supply\" para comerciantes del Régimen de Composición GST';

  @override
  String get invoiceSettingsGstTitleHelperGeneric =>
      'Preseleccionado en las nuevas facturas';

  @override
  String get quotationTitleEstimateLabel => 'Estimación';

  @override
  String get quotationTitleProformaLabel => 'Factura proforma';

  @override
  String get createInvoiceQuotationTitleLabel => 'Título del documento';

  @override
  String get invoiceSettingsDefaultQuotationTitleLabel =>
      'Título predeterminado del presupuesto';

  @override
  String get invoiceSettingsQuotationTitleHelper =>
      'Preseleccionado en los nuevos presupuestos';

  @override
  String get invoiceSettingsShowRoundOffLabel => 'Mostrar redondeo';

  @override
  String get invoiceSettingsComputerGeneratedNoteLabel =>
      'Línea «generado por computadora»';

  @override
  String get invoiceSettingsComputerGeneratedNoteSubtitle =>
      'Imprime «This is a computer-generated invoice.» (con el título del documento) al final de cada PDF y recibo, en todas las plantillas.';

  @override
  String get invoiceSettingsShowRoundOffSubtitle =>
      'Mostrar una fila de redondeo + el importe neto (redondeado al más cercano) y el importe en palabras en los PDF de factura.';

  @override
  String get invoiceSettingsShowAliasNameLabel =>
      'Mostrar nombre de alias en el PDF';

  @override
  String get invoiceSettingsShowAliasNameSubtitle =>
      'Imprimir el alias en el idioma local de un producto (si está definido) en lugar de su nombre real en los PDF';

  @override
  String get invoiceSettingsShowDescriptionLabel =>
      'Mostrar descripción del producto';

  @override
  String get invoiceSettingsShowDescriptionSubtitle =>
      'Imprimir la descripción de cada artículo como una fila debajo de él en los PDF A4 (no en recibos térmicos)';

  @override
  String get invoiceSettingsDescriptionNewLineLabel =>
      'Descripción en una línea nueva';

  @override
  String get invoiceSettingsDescriptionNewLineSubtitle =>
      'Imprimir la descripción como una fila de ancho completo debajo del artículo en lugar de una línea bajo su nombre';

  @override
  String get invoiceSettingsAllowFractionalQtyLabel =>
      'Permitir cantidades fraccionarias';

  @override
  String get invoiceSettingsAllowFractionalQtySubtitle =>
      'Activar cantidades decimales (ej. 1.5 h, 0.5 kg)';

  @override
  String get invoiceSettingsShowQuantityLabel => 'Mostrar campo de cantidad';

  @override
  String get invoiceSettingsShowQuantitySubtitle =>
      'Ocultar cantidad para facturación basada en servicios; la columna de precio se convierte en \"Tarifa\"';

  @override
  String get invoiceSettingsShowDiscountLabel => 'Mostrar columna de descuento';

  @override
  String get invoiceSettingsShowDiscountSubtitle =>
      'Ocultar la columna de descuento para clientes que no usan descuentos por artículo';

  @override
  String get invoiceSettingsShowTypeTagLabel =>
      'Mostrar etiqueta de Producto/Servicio';

  @override
  String get invoiceSettingsShowTypeTagSubtitle =>
      'Mostrar u ocultar la etiqueta Producto/Servicio en cada artículo de la factura';

  @override
  String get invoiceSettingsAllowDuplicateItemsLabel =>
      'Permitir artículos de factura duplicados';

  @override
  String get invoiceSettingsAllowDuplicateItemsSubtitle =>
      'Permitir agregar el mismo producto más de una vez a una factura';

  @override
  String get invoiceSettingsShowPrevBalanceLabel =>
      'Mostrar saldo pendiente anterior';

  @override
  String get invoiceSettingsShowPrevBalanceSubtitle =>
      'Mostrar el saldo pendiente anterior calculado en los PDF de factura';

  @override
  String get invoiceSettingsLogoPositionLabel =>
      'Posición del logo de la empresa';

  @override
  String get invoiceSettingsLogoSizeLabel => 'Tamaño del logo de la empresa';

  @override
  String get commonLeftLabel => 'Izquierda';

  @override
  String get commonRightLabel => 'Derecha';

  @override
  String get invoiceSettingsSignatureImageLabel => 'Imagen de firma';

  @override
  String get invoiceSettingsSignatureImageSubtitle =>
      'Impresa en las facturas como Firma Autorizada';

  @override
  String get invoiceSettingsImageFormatHint => 'PNG, JPG o JPEG — máx. 2 MB';

  @override
  String get invoiceSettingsChangeSignatureButton => 'Cambiar firma';

  @override
  String get invoiceSettingsUploadSignatureButton => 'Subir firma';

  @override
  String get invoiceSettingsSignatureSizeLabel => 'Tamaño de la firma';

  @override
  String get invoiceSettingsSignaturePositionLabel => 'Posición de la firma';

  @override
  String get invoiceSettingsWatermarkImageLabel => 'Imagen de marca de agua';

  @override
  String get invoiceSettingsWatermarkImageSubtitle =>
      'Se muestra en los PDF de factura (no se imprime en recibos térmicos)';

  @override
  String get invoiceSettingsChangeWatermarkButton => 'Cambiar marca de agua';

  @override
  String get invoiceSettingsUploadWatermarkButton => 'Subir marca de agua';

  @override
  String get invoiceSettingsWatermarkPlacementLabel =>
      'Ubicación de la marca de agua';

  @override
  String get invoiceSettingsWatermarkPlacementItemsTable =>
      'Tabla de artículos';

  @override
  String get invoiceSettingsWatermarkPlacementFullPage => 'Página completa';

  @override
  String invoiceSettingsOpacityLabel(int value) {
    return 'Opacidad: $value%';
  }

  @override
  String invoiceSettingsPercentValueLabel(int value) {
    return '$value%';
  }

  @override
  String get invoiceSettingsPromoTitle =>
      '¿Necesitas más campos en tus facturas?';

  @override
  String get invoiceSettingsPromoBody =>
      'Agrega número de orden de compra, código de proyecto, departamento o cualquier campo personalizado.';

  @override
  String get invoiceSettingsPromoButton => 'Ver opciones';

  @override
  String get pdfSettingsTitle => 'Configuración de PDF';

  @override
  String get pdfSettingsSubtitle =>
      'Personaliza las plantillas PDF de facturas, presupuestos y recibos';

  @override
  String get pdfSettingsResetToDefaultButton =>
      'Restablecer valores predeterminados';

  @override
  String get pdfSettingsSaveSettingsButton => 'Guardar configuración';

  @override
  String get pdfSettingsTemplatesLabel => 'Plantillas';

  @override
  String pdfSettingsNoTemplatesForPageSizeMessage(String pageSize) {
    return 'No hay plantillas para $pageSize';
  }

  @override
  String get pdfSettingsSavedSnackbar => 'Configuración de PDF guardada';

  @override
  String get commonActiveLabel => 'Activo';

  @override
  String get commonUnavailableLabel => 'No disponible';

  @override
  String get pdfSettingsDisplayOptionsLabel => 'Opciones de visualización';

  @override
  String get pdfSettingsShowTotalQtyRowLabel =>
      'Mostrar fila de cantidad total';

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
  String get pdfSettingsItemLayoutLabel => 'Diseño de artículos';

  @override
  String get pdfSettingsItemLayoutTableLabel => 'Tabla';

  @override
  String get pdfSettingsItemLayoutDetailedLabel => 'Detallado';

  @override
  String get pdfSettingsItemLayoutHelpText =>
      'Tabla: una línea por artículo (Sl/Nombre/Cant/Precio/Total). Detallado: nombre en su propia línea, luego Cant/Precio/Total debajo.';

  @override
  String get pdfSettingsCompanyNameSizeLabel =>
      'Tamaño del nombre de la empresa';

  @override
  String get pdfSettingsFontSizeLabel => 'Tamaño del texto del PDF';

  @override
  String get pdfMarginLabel => 'Márgenes de página';

  @override
  String get pdfMarginTemplate => 'Los de la plantilla';

  @override
  String get pdfMarginNarrow => 'Estrechos (5 mm)';

  @override
  String get pdfMarginNormal => 'Normales (8 mm)';

  @override
  String get pdfMarginWide => 'Anchos (15 mm)';

  @override
  String get pdfLetterheadTopLabel => 'Espacio superior para membrete';

  @override
  String pdfLetterheadTopHelp(int max) {
    return 'Espacio extra en cada página para papel con membrete preimpreso (0–$max mm). No se usa en recibos térmicos.';
  }

  @override
  String get pdfSettingsSectionSizesLabel => 'Tamaños por sección';

  @override
  String get pdfSettingsDocTitleSizeLabel => 'Tamaño del título del documento';

  @override
  String get pdfSettingsTableHeaderSizeLabel =>
      'Tamaño del encabezado de la tabla';

  @override
  String get pdfSettingsTableItemsSizeLabel =>
      'Tamaño de los artículos de la tabla';

  @override
  String get pdfSettingsTotalsSizeLabel => 'Tamaño de los totales';

  @override
  String get pdfFontSizeSameAsOverallLabel => 'Igual que el general';

  @override
  String get pdfSettingsThemeColorLabel => 'Color del tema';

  @override
  String get pdfSettingsHexErrorText => 'Usa #RRGGBB';

  @override
  String get pdfSettingsPickColorTooltip => 'Abrir selector de color';

  @override
  String get pdfSettingsPickThemeColorDialogTitle => 'Elegir color del tema';

  @override
  String get pdfSettingsPreviewDisclaimer =>
      'La vista previa puede diferir ligeramente del PDF final.';

  @override
  String get pdfSettingsCustomTemplatePromoTitle =>
      '¿Quieres una plantilla personalizada?';

  @override
  String get pdfSettingsCustomTemplatePromoBody =>
      'Obtén un diseño que combine con tu marca: colores, fuentes y diseño.';

  @override
  String get pdfSettingsCustomizationOptionsButton =>
      'Opciones de personalización';

  @override
  String get pdfTemplateClassicName => 'Clásico';

  @override
  String get pdfTemplateClassicDescription =>
      'Diseño tradicional con estructura limpia';

  @override
  String get pdfTemplateModernName => 'Moderno';

  @override
  String get pdfTemplateModernDescription =>
      'Encabezado destacado con estilo contemporáneo';

  @override
  String get pdfTemplateMinimalName => 'Minimalista';

  @override
  String get pdfTemplateMinimalDescription => 'Simple y sin distracciones';

  @override
  String get pdfTemplateExecutiveName => 'Ejecutivo';

  @override
  String get pdfTemplateExecutiveDescription =>
      'Diseño empresarial premium con bloques de facturación estructurados';

  @override
  String get pdfTemplateCompactName => 'Compacto';

  @override
  String get pdfTemplateCompactDescription =>
      'Diseño de recibo eficiente en espacio, ideal para impresión A6';

  @override
  String get pdfTemplateThermalName => 'Térmico';

  @override
  String get pdfTemplateThermalDescription =>
      'Diseño de recibo estrecho para impresoras térmicas de 80mm y 58mm';

  @override
  String get pdfTemplateGridClassicName => 'Cuadrícula clásica';

  @override
  String get pdfTemplateGridClassicDescription =>
      'Factura tabular con bordes al estilo antiguo, para A4, A5 y A6';

  @override
  String get companyInfoAppBarTitle => 'Información de la empresa';

  @override
  String get companyInfoUploadLogoLabel => 'Subir logo';

  @override
  String get companyInfoClickToBrowseLabel => 'Haga clic para buscar';

  @override
  String get companyInfoRemoveLogoButton => 'Eliminar logo';

  @override
  String get companyInfoShowOnPdfLabel => 'Mostrar en el PDF';

  @override
  String get companyInfoLogoRequirementsHint =>
      'Máx. 1080×1080 px · 2 MB\nSolo PNG o JPG';

  @override
  String get companyInfoLogoSectionLabel => 'LOGO DE LA EMPRESA';

  @override
  String get companyInfoDetailsSectionLabel => 'DATOS DE LA EMPRESA';

  @override
  String get companyInfoBusinessTypeSectionLabel => 'TIPO DE NEGOCIO';

  @override
  String get companyInfoPaymentSettingsSectionLabel => 'CONFIGURACIÓN DE PAGO';

  @override
  String get companyInfoUpiAccountsSectionLabel => 'CUENTAS UPI';

  @override
  String get companyInfoBankAccountsSectionLabel => 'CUENTAS BANCARIAS';

  @override
  String get fieldGstinLabel => 'GSTIN';

  @override
  String get fieldTaxVatNoLabel => 'N.º de Impuesto/IVA';

  @override
  String get fieldPanLabel => 'PAN';

  @override
  String get fieldTinLabel => 'TIN';

  @override
  String get fieldVatRegNoLabel => 'Número de registro de IVA';

  @override
  String get companyInfoFssaiCodeLabel => 'Código FSSAI';

  @override
  String get companyInfoRegistrationsSectionLabel => 'Otros registros';

  @override
  String get companyInfoRegistrationsHint =>
      'Números de licencia o registro que se imprimen bajo el ID fiscal, p. ej. CIN, Udyam No., licencia de medicamentos. Hasta 4.';

  @override
  String get companyInfoRegistrationNumberLabel => 'Número';

  @override
  String get companyInfoAddRegistrationButton => 'Añadir registro';

  @override
  String get companyInfoPhoneHelperText =>
      'Varios números: sepárelos con una coma';

  @override
  String get fieldWebsiteLabel => 'Sitio web';

  @override
  String get companyInfoBusinessTypeTitle => 'Tipo de negocio';

  @override
  String get companyInfoBusinessTypeSubtitle =>
      'Controla las opciones de tipo de artículo en la lista de productos y facturas';

  @override
  String get labelBoth => 'Ambos';

  @override
  String get companyInfoSetAsDefaultTooltip => 'Establecer como predeterminado';

  @override
  String get companyInfoUpiIdLabel => 'ID de UPI';

  @override
  String get companyInfoAddUpiAccountButton => 'Añadir cuenta UPI';

  @override
  String get paymentQrSourceUpi => 'Generar desde ID de UPI';

  @override
  String get paymentQrSourceImage => 'Subir imágenes QR';

  @override
  String get paymentQrSourceHelp =>
      'Usa tus propios códigos QR (PayPal, Wise, QR bancario...) en lugar de un QR de UPI. Elige uno por factura.';

  @override
  String get paymentQrSourceUpiHelp =>
      'Genera un QR de UPI con el importe de la factura ya incluido, a partir de tu ID de UPI. Elige uno por factura.';

  @override
  String get companyInfoPaymentQrSectionLabel => 'IMÁGENES QR DE PAGO';

  @override
  String get companyInfoAddPaymentQrButton => 'Añadir imagen QR';

  @override
  String get companyInfoPaymentQrLabelHint => 'p. ej. Pagar con PayPal';

  @override
  String get createInvoicePaymentQrLabel => 'QR de pago';

  @override
  String get paymentQrDefaultTitle => 'Escanea para pagar';

  @override
  String get companyInfoShowQrToggleTitle =>
      'Mostrar código QR en las facturas';

  @override
  String get companyInfoShowQrToggleSubtitle =>
      'Añade un código QR de pago escaneable a los PDF generados';

  @override
  String get companyInfoShowBankDetailsToggleTitle =>
      'Mostrar datos bancarios en las facturas';

  @override
  String get companyInfoShowBankDetailsToggleSubtitle =>
      'Imprime los datos de la cuenta bancaria en los PDF generados';

  @override
  String get fieldBankNameLabel => 'Nombre del banco';

  @override
  String get fieldAccountNumberLabel => 'Número de cuenta';

  @override
  String get fieldIfscCodeLabel => 'Código IFSC';

  @override
  String get fieldIbanLabel => 'IBAN';

  @override
  String get companyInfoAddBankAccountButton => 'Añadir cuenta bancaria';

  @override
  String get companyInfoEditBankAccountTitle => 'Editar cuenta bancaria';

  @override
  String get fieldBankAccountNameLabel => 'Nombre de la cuenta';

  @override
  String get tooltipShowOnInvoicePdf => 'Mostrar en el PDF de la factura';

  @override
  String get companyInfoSavedSuccessMessage =>
      'Información de la empresa guardada correctamente';

  @override
  String get companyInfoImageTooLargeMessage =>
      'El archivo de imagen debe ser menor de 2 MB.';

  @override
  String get companyInfoInvalidImageMessage => 'Archivo de imagen no válido.';

  @override
  String get companyInfoCmykImageMessage =>
      'Esta imagen usa color CMYK, que no es compatible. Guárdela como PNG y súbala de nuevo.';

  @override
  String get companyInfoImageDimensionsMessage =>
      'La imagen debe ser de máximo 1080x1080 píxeles.';

  @override
  String get companyInfoHintExampleBankName => 'ej. Banco HDFC';

  @override
  String get companyInfoHintExampleAccountLabel => 'ej. Cuenta principal';

  @override
  String get actionConfirm => 'Confirmar';

  @override
  String get actionShare => 'Compartir';

  @override
  String get appInfoTitle => 'Información del software';

  @override
  String get appInfoAppDetailsTitle => 'DETALLES DE LA APLICACIÓN';

  @override
  String get appInfoAppNameLabel => 'Nombre de la aplicación';

  @override
  String get appInfoVersionLabel => 'Versión';

  @override
  String get appInfoLicenseLabel => 'Licencia';

  @override
  String get appInfoDeveloperTitle => 'DESARROLLADOR';

  @override
  String get appInfoDeveloperLabel => 'Desarrollador';

  @override
  String get appInfoSupportEmailLabel => 'Correo de soporte';

  @override
  String appInfoFooterCopyright(int year, String developer, String license) {
    return '© $year $developer  |  Publicado bajo la licencia $license';
  }

  @override
  String get appInfoCheckingLabel => 'Comprobando...';

  @override
  String get appInfoUpdateAvailableLabel => 'Actualización disponible';

  @override
  String get appInfoUpToDateLabel => 'Actualizado';

  @override
  String get appInfoCheckFailedLabel => 'Error al comprobar';

  @override
  String get appInfoUpdatesTitle => 'ACTUALIZACIONES';

  @override
  String get appInfoCurrentVersionLabel => 'Versión actual';

  @override
  String get appInfoLatestVersionLabel => 'Última versión';

  @override
  String get appInfoCheckNowButton => 'Comprobar ahora';

  @override
  String get backupManagementTitle => 'Gestión de copias de seguridad';

  @override
  String get backupCreateDbButton => 'Crear copia de la BD';

  @override
  String get backupExportJsonButton => 'Exportar JSON';

  @override
  String get backupImportButton => 'Importar copia de seguridad';

  @override
  String get backupNoBackupsFoundMessage =>
      'No se encontraron copias de seguridad';

  @override
  String backupSizeLabel(String size) {
    return 'Tamaño: $size';
  }

  @override
  String backupCreatedLabel(String date) {
    return 'Creada: $date';
  }

  @override
  String backupLoadErrorMessage(String error) {
    return 'Error al cargar las copias de seguridad: $error';
  }

  @override
  String get backupCreatedSuccessMessage =>
      '¡Copia de seguridad creada correctamente!';

  @override
  String backupCreateErrorMessage(String error) {
    return 'Error al crear la copia de seguridad: $error';
  }

  @override
  String get backupRestoreConfirmTitle => 'Restaurar copia de seguridad';

  @override
  String get backupRestoreConfirmBody =>
      'Esto reemplazará todos los datos actuales con la copia de seguridad. ¿Está seguro?';

  @override
  String backupRestoreErrorMessage(String error) {
    return 'Error al restaurar la copia de seguridad: $error';
  }

  @override
  String get backupDeleteConfirmTitle => 'Eliminar copia de seguridad';

  @override
  String get backupDeleteConfirmBody =>
      '¿Está seguro de que desea eliminar esta copia de seguridad?';

  @override
  String get backupDeletedSuccessMessage =>
      '¡Copia de seguridad eliminada correctamente!';

  @override
  String get backupDeleteFailedMessage =>
      'Error al eliminar la copia de seguridad';

  @override
  String backupDeleteErrorMessage(String error) {
    return 'Error al eliminar la copia de seguridad: $error';
  }

  @override
  String get backupSavedToDownloadsMessage =>
      'Copia de seguridad guardada en la carpeta Descargas.';

  @override
  String backupDownloadErrorMessage(String error) {
    return 'Error al descargar la copia de seguridad: $error';
  }

  @override
  String backupShareErrorMessage(String error) {
    return 'Error al compartir la copia de seguridad: $error';
  }

  @override
  String backupImportErrorMessage(String error) {
    return 'Error al importar la copia de seguridad: $error';
  }

  @override
  String get backupRestoreSuccessTitle => 'Restauración exitosa';

  @override
  String get backupRestoreSuccessBody =>
      'La base de datos se ha restaurado correctamente.\n\nLa aplicación debe reiniciarse para aplicar los cambios. Cierre y vuelva a abrir la aplicación.';

  @override
  String get backupCloseLaterButton => 'Cerrar más tarde';

  @override
  String get backupCloseAppNowButton => 'Cerrar aplicación ahora';

  @override
  String get commonSuccessTitle => 'Éxito';

  @override
  String get commonErrorTitle => 'Error';

  @override
  String get productColumnsScreenTitle => 'Personalizar detalles del producto';

  @override
  String get productColumnsSavedMessage => 'Columnas de producto guardadas.';

  @override
  String get productColumnsIntroText =>
      'Elija qué campos aparecen en los formularios de agregar/editar producto, la lista de productos y las líneas de factura. El nombre y el precio siempre son obligatorios.';

  @override
  String get productColumnsNameLabel => 'Nombre';

  @override
  String get productColumnsPriceLabel => 'Precio';

  @override
  String get productColumnsAlwaysRequiredSubtitle =>
      'Siempre visible — obligatorio.';

  @override
  String get productColumnsStockLabel => 'Existencias';

  @override
  String get productColumnsStockSubtitle =>
      'Desactive si nunca controla existencias — los productos tendrán existencias ilimitadas de forma predeterminada.';

  @override
  String get productColumnsProductFieldsSectionTitle => 'Campos del producto';

  @override
  String get productColumnsAliasNameLabel => 'Nombre alternativo';

  @override
  String get productColumnsAliasNameSubtitle =>
      'Nombre de visualización en idioma local para PDF/impresión.';

  @override
  String get productColumnsTaxRateLabel => 'Tasa de impuesto';

  @override
  String get productColumnsTaxRateSubtitle =>
      'Porcentaje de impuesto por producto.';

  @override
  String get productColumnsHsnSacLabel => 'HSN/SAC';

  @override
  String get productColumnsHsnSacSubtitle => 'Campo de código HSN o SAC.';

  @override
  String get productColumnsDescriptionLabel => 'Descripción';

  @override
  String get productColumnsDescriptionSubtitle =>
      'Descripción de texto libre del producto.';

  @override
  String get productColumnsPurchasePriceLabel => 'Precio de compra';

  @override
  String get productColumnsPurchasePriceSubtitle =>
      'Precio de costo, para el seguimiento de márgenes.';

  @override
  String get productColumnsPurchasePriceAdminOnlyLabel =>
      'Precio de compra: solo administradores';

  @override
  String get productColumnsPurchasePriceAdminOnlySubtitle =>
      'Oculta el precio de compra, las ganancias y el valor de inventario a los usuarios que no son administradores.';

  @override
  String get productColumnsStockEditAdminOnlyLabel =>
      'Edición de stock: solo administradores';

  @override
  String get productColumnsStockEditAdminOnlySubtitle =>
      'Los usuarios que no son administradores no pueden establecer ni cambiar las cantidades de stock ni importar productos desde CSV.';

  @override
  String get productColumnsDefaultDiscountLabel => 'Descuento predeterminado';

  @override
  String get productColumnsDefaultDiscountSubtitle =>
      'Descuento prellenado al agregar este producto a una factura.';

  @override
  String get productColumnsUnitLabel => 'Unidad';

  @override
  String get productColumnsUnitSubtitle =>
      'Unidad de medida (uds, kg, horas...).';

  @override
  String get productColumnsProductServiceTypeLabel => 'Tipo Producto/Servicio';

  @override
  String get productColumnsProductServiceTypeSubtitle =>
      'Selector segmentado Producto vs Servicio.';

  @override
  String get productColumnsMetadataLabel => 'Metadatos del producto';

  @override
  String get productColumnsMetadataSubtitle =>
      'Ubicación de almacenamiento, número de contenedor/lote, caducidad, fecha de fabricación, proveedor, SKU, notas.';

  @override
  String get productColumnsMetaStorageLocationLabel =>
      'Ubicación de almacenamiento';

  @override
  String get productColumnsMetaContainerNumberLabel => 'Número de contenedor';

  @override
  String get productColumnsMetaBatchNumberLabel => 'Número de lote';

  @override
  String get productColumnsMetaExpiryDateLabel => 'Fecha de caducidad';

  @override
  String get productColumnsMetaManufactureDateLabel => 'Fecha de fabricación';

  @override
  String get productColumnsMetaManufactureNameLabel => 'Manufacturer Name';

  @override
  String get productColumnsMetaSupplierNameLabel => 'Nombre del proveedor';

  @override
  String get productColumnsMetaSkuCodeLabel => 'Código SKU';

  @override
  String get productColumnsMetaNotesLabel => 'Notas';

  @override
  String get productColumnsMetaMrpLabel => 'PVP';

  @override
  String get productColumnsExtraCostLabel => 'Costo adicional';

  @override
  String get productColumnsExtraCostSubtitle =>
      'Cargo adicional fijo opcional en una línea de factura.';

  @override
  String get settingsOptionsComingSoonMessage => 'Opciones próximamente...';

  @override
  String get settingsNavCompanyInfoLabel => 'Info. de la empresa';

  @override
  String get settingsNavCompaniesLabel => 'Empresas';

  @override
  String get settingsNavTeamLabel => 'Equipo';

  @override
  String get settingsNavBackupLabel => 'Copia de seguridad';

  @override
  String get settingsNavUsersLabel => 'Usuarios';

  @override
  String get settingsNavProductDetailsLabel => 'Detalles del producto';

  @override
  String get settingsNavCustomerDetailsLabel => 'Customer Details';

  @override
  String get customerDetailsScreenTitle => 'Customize Customer Details';

  @override
  String get customerDetailsSavedMessage => 'Customer details saved.';

  @override
  String get settingsNavCustomizeLabel => 'Personalizar';

  @override
  String get settingsNavAccessibilityLabel => 'Accesibilidad';

  @override
  String get settingsNavSoftwareInfoLabel => 'Info. del software';

  @override
  String get companyMgmtTitle => 'Gestionar empresas';

  @override
  String get companyMgmtActiveBadge => 'Activa';

  @override
  String get companyMgmtSwitchButton => 'Cambiar';

  @override
  String get companyMgmtSwitchConfirmTitle => '¿Cambiar de empresa?';

  @override
  String companyMgmtSwitchConfirmBody(String name) {
    return 'Invoiso se reiniciará para cambiar a \"$name\".';
  }

  @override
  String get companyMgmtNewCompanyButton => '+ Nueva empresa';

  @override
  String get companyMgmtNewCompanyTitle => 'Nueva empresa';

  @override
  String get companyMgmtAdminAccountSectionLabel => 'Cuenta de administrador';

  @override
  String get companyMgmtCreateButton => 'Crear';

  @override
  String get companyMgmtDeleteButton => 'Eliminar esta empresa';

  @override
  String companyMgmtDeleteConfirmTitle(String name) {
    return '¿Eliminar \"$name\"?';
  }

  @override
  String get companyMgmtDeleteConfirmBody =>
      'Esto elimina permanentemente todos los datos de esta empresa y no se puede deshacer. Escriba el nombre de la empresa para confirmar.';

  @override
  String get companyMgmtRenameTooltip => 'Renombrar';

  @override
  String get companyMgmtRenameTitle => 'Renombrar empresa';

  @override
  String get companyMgmtNameTakenMessage =>
      'Ya existe una empresa con este nombre';

  @override
  String companyMgmtSwitchErrorMessage(String error) {
    return 'Error al cambiar de empresa: $error';
  }

  @override
  String get companyMgmtSwitchRestartTitle => 'Empresa cambiada';

  @override
  String get companyMgmtSwitchRestartBody =>
      'Invoiso necesita reiniciarse para completar el cambio de empresa. Cierre y vuelva a abrir la aplicación.';

  @override
  String get companyMgmtCreateRestartTitle => 'Empresa creada';

  @override
  String get companyMgmtCreateRestartBody =>
      'Su nueva empresa está lista. Cierre y vuelva a abrir la aplicación para continuar.';

  @override
  String get companyMgmtDeletedMessage => 'Empresa eliminada';

  @override
  String get companyMgmtDeleteRestartTitle => 'Empresa eliminada';

  @override
  String get companyMgmtDeleteRestartBody =>
      'La empresa fue eliminada e Invoiso cambió a otra. Cierre y vuelva a abrir la aplicación para continuar.';

  @override
  String get companyMgmtOnlyCompanyTooltip =>
      'Necesita al menos otra empresa antes de poder eliminar esta';

  @override
  String get companyMgmtHeading => 'Empresas';

  @override
  String get companyMgmtSubtitle =>
      'Cada empresa guarda por separado sus propias facturas, clientes, inventario y ajustes.';

  @override
  String get companyMgmtPickTitle => 'Elija una empresa';

  @override
  String get companyMgmtPickSubtitle =>
      'Elija la empresa en la que desea iniciar sesión. Cada una tiene sus propios usuarios y datos.';

  @override
  String get companyMgmtSignedInTo => 'Sesión iniciada en';

  @override
  String get companyMgmtOtherCompanies => 'Otras empresas';

  @override
  String get companyMgmtAddAnother => 'Añadir otra empresa';

  @override
  String companyMgmtCreatedOn(String date) {
    return 'Creada el $date';
  }

  @override
  String get companyMgmtSwitchSignsOutNote =>
      'Cambiar o crear una empresa cierra su sesión y vuelve a la pantalla de inicio de sesión.';

  @override
  String get companyMgmtSelected => 'Seleccionada';

  @override
  String companyMgmtReadyToSignIn(String name) {
    return 'Listo para iniciar sesión en $name';
  }

  @override
  String get companyMgmtContinueToSignIn => 'Continuar al inicio de sesión';

  @override
  String get companyMgmtRenameDeleteHint =>
      'Inicie sesión como administrador de una empresa para cambiarle el nombre o eliminarla.';

  @override
  String get loginCompanyGearTooltip => 'Gestionar empresas';

  @override
  String get loginCompanySelectorLabel => 'Empresa';

  @override
  String get customizationEyebrowLabel => 'PERSONALIZACIÓN';

  @override
  String get customizationHeadline => 'Adaptado a tu negocio';

  @override
  String get customizationSubtitle =>
      'Elige lo que necesitas y envía una solicitud. Te responderemos dentro de 24 horas.';

  @override
  String get customizationRecommendedBadge => 'Recomendado';

  @override
  String customizationDeliveryLabel(String delivery) {
    return 'Entrega: $delivery';
  }

  @override
  String get customizationRequestButton => 'Solicitar';

  @override
  String get customizationFormOpenErrorMessage =>
      'No se pudo abrir el formulario. Visita forms.gle/LyX6Z2kBNR2BpwVu7 en tu navegador.';

  @override
  String get customizationDisclaimerMessage =>
      'Los precios son indicativos. La cotización final puede variar según la complejidad. El pago se cobra tras acordar el alcance.';

  @override
  String get customizationPdfTemplateTitle => 'Plantilla PDF personalizada';

  @override
  String get customizationPdfTemplateDescription =>
      'Obtén una plantilla de factura diseñada para tu marca: tus colores, fuentes, ubicación del logo y diseño.';

  @override
  String get customizationPdfTemplateDelivery => '2 – 5 días';

  @override
  String get customizationCustomFieldsTitle => 'Campos personalizados';

  @override
  String get customizationCustomFieldsDescription =>
      '¿Necesitas campos adicionales en tus facturas? (número de orden de compra, código de proyecto, departamento, etc.) Los añadiremos por ti.';

  @override
  String get customizationCustomFieldsDelivery => '1 – 3 días';

  @override
  String get customizationWhiteLabelTitle => 'Marca blanca / Eliminar marca';

  @override
  String get customizationWhiteLabelDescription =>
      'Elimina toda la marca Invoiso de la app y los PDF, y reemplázala con la identidad de tu empresa.';

  @override
  String get customizationWhiteLabelDelivery => '3 – 6 días';

  @override
  String get customizationIndustryBuildTitle =>
      'Versión específica por industria';

  @override
  String get customizationIndustryBuildDescription =>
      '¿Necesitas una versión adaptada a tu industria? (construcción, consultoría, comercio minorista, etc.) Personalizaremos el flujo de trabajo según tus necesidades.';

  @override
  String get customizationIndustryBuildDelivery => '5 – 10 días';

  @override
  String get accessibilityCreateInvoiceLayoutSectionTitle =>
      'Nuevo diseño de la página de creación de facturas';

  @override
  String get accessibilityClassicLayoutLabel => 'Diseño clásico';

  @override
  String get accessibilityNewLayoutLabel => 'Nuevo diseño';

  @override
  String get accessibilityLayoutDescription =>
      'Elige qué diseño de pantalla \"Nueva factura\" usar.';

  @override
  String get accessibilityShortcutsSubtitle =>
      'Agiliza la creación de facturas sin tocar el ratón.';

  @override
  String paymentDialogInvoiceRefLabel(String number, String customer) {
    return '#$number — $customer';
  }

  @override
  String get paymentDialogInvoiceTotalLabel => 'Total de la factura';

  @override
  String get paymentDialogAmountPaidLabel => 'Importe pagado';

  @override
  String get paymentDialogHistoryTitle => 'Historial de pagos';

  @override
  String get paymentDialogNoPaymentsMessage => 'Aún no se han registrado pagos';

  @override
  String get paymentDialogFullyPaidExclaimMessage =>
      '¡Factura pagada por completo!';

  @override
  String get paymentDialogFullyPaidBannerLabel => 'Factura pagada por completo';

  @override
  String paymentDialogRecordedMessage(String symbol, String amount) {
    return 'Pago registrado. Pendiente: $symbol $amount';
  }

  @override
  String paymentDialogRecordFailedMessage(String error) {
    return 'Error al registrar el pago: $error';
  }

  @override
  String get paymentWriteOffAction => 'Castigar';

  @override
  String get paymentWriteOffTitle => 'Castigar saldo';

  @override
  String paymentWriteOffBody(String amount) {
    return '$amount se cerrará como deuda incobrable — no recibido. La factura y sus pagos se conservan, y puedes anular el castigo más tarde.';
  }

  @override
  String get paymentWriteOffReasonLabel => 'Motivo (opcional)';

  @override
  String get paymentWrittenOffLabel => 'Castigado';

  @override
  String get paymentPartlyWrittenOffLabel => 'Castigado en parte';

  @override
  String get paymentCancelWriteOffAction => 'Anular castigo';

  @override
  String paymentCancelWriteOffBody(String amount) {
    return '$amount vuelve a estar pendiente.';
  }

  @override
  String get paymentWriteOffDoneMessage => 'Saldo castigado';

  @override
  String get paymentDialogDeleteTitle => 'Eliminar pago';

  @override
  String paymentDialogDeleteConfirmBody(String receiptNumber) {
    return '¿Eliminar el recibo $receiptNumber?\n\nEsta acción no se puede deshacer.';
  }

  @override
  String get paymentDialogNewPaymentTitle => 'Nuevo pago';

  @override
  String paymentDialogAmountFieldLabel(String symbol) {
    return 'Importe ($symbol)';
  }

  @override
  String paymentDialogMaxHelperText(String symbol, String amount) {
    return 'Máx.: $symbol $amount';
  }

  @override
  String get paymentDialogInvalidAmountError => 'Introduce un importe válido';

  @override
  String get paymentDialogExceedsOutstandingError =>
      'Supera el saldo pendiente';

  @override
  String get paymentDialogMethodFieldLabel => 'Método de pago';

  @override
  String get paymentDialogSelectMethodHint => 'Selecciona un método';

  @override
  String get paymentDialogTaxCoveredLabel => 'Impuesto cubierto';

  @override
  String get paymentDialogAutoCalculatedHelper => 'Calculado automáticamente';

  @override
  String get paymentDialogNotesFieldLabel => 'Referencia / Notas (opcional)';

  @override
  String get paymentDialogNotesHint =>
      'ej. n.º de cheque, ID de transacción...';

  @override
  String get paymentDialogReceiptColLabel => 'N.º de recibo';

  @override
  String get paymentDialogMethodColLabel => 'Método';

  @override
  String get paymentDialogDownloadReceiptTooltip => 'Descargar recibo';

  @override
  String get paymentDialogDeletePaymentTooltip => 'Eliminar pago';

  @override
  String get paymentMethodCash => 'Efectivo';

  @override
  String get paymentMethodBankTransfer => 'Transferencia bancaria';

  @override
  String get paymentMethodCheck => 'Cheque';

  @override
  String get paymentMethodOnline => 'En línea';

  @override
  String get paymentMethodUpi => 'UPI';

  @override
  String get paymentMethodCard => 'Tarjeta';

  @override
  String get paymentMethodOther => 'Otro';

  @override
  String get accessibilityOptionalFeaturesSectionTitle =>
      'Funciones opcionales';

  @override
  String get accessibilityCashExchangeLabel =>
      'Servicio de cambio de efectivo / UPI';

  @override
  String get accessibilityCashExchangeSubtitle =>
      'Añade un menú Servicios de cambio de efectivo después de Nueva factura para registrar cambios UPI ↔ efectivo, comisiones de servicio y movimientos de efectivo, con saldos de efectivo y UPI/Banco.';

  @override
  String get accessibilityReportsAdminOnlyLabel =>
      'Informes: solo administradores';

  @override
  String get accessibilityReportsAdminOnlySubtitle =>
      'Oculta el menú Informes a los usuarios que no son administradores.';

  @override
  String get accessibilityAttachmentsLabel => 'Adjuntos de factura';

  @override
  String get accessibilityAttachmentsSubtitle =>
      'Muestra la opción Adjuntos en el formulario y la lista de facturas para añadir fotos a las facturas.';

  @override
  String get accessibilityPurchaseBillsAdminOnlyLabel =>
      'Purchase Bills & Suppliers: Admins Only';

  @override
  String get accessibilityPurchaseBillsAdminOnlySubtitle =>
      'Hides the Purchase Bills and Suppliers menus from non-admin users.';

  @override
  String get cashExchangeCashLabel => 'Efectivo';

  @override
  String get cashExchangeUpiBankLabel => 'UPI/Banco';

  @override
  String get cashExchangeTotalLabel => 'Saldo total';

  @override
  String get cashExchangeIncomeTodayLabel => 'Ingresos por servicio (hoy)';

  @override
  String get cashExchangeIncomeMonthLabel => 'Ingresos por servicio (este mes)';

  @override
  String get reportsServiceIncomeLabel => 'Ingresos por servicio';

  @override
  String get reportsTxnsLabel => 'Trans.';

  @override
  String get reportsInvoiceProfitLabel => 'Ganancia de facturas';

  @override
  String get reportsTransactionsLabel => 'Transacciones';

  @override
  String get reportsCashExchangeTypeLabel => 'Cambio de efectivo';

  @override
  String get reportsCountColumnLabel => 'Cantidad';

  @override
  String get cashExchangeExpensesMonthLabel => 'Gastos (este mes)';

  @override
  String get cashExchangeSetupTitle => 'Establecer saldos iniciales';

  @override
  String get cashExchangeSetupMessage =>
      'Introduzca el efectivo y el dinero en UPI/Banco que tiene en esta fecha. Los pagos de facturas desde esta fecha se suman a los saldos.';

  @override
  String get cashExchangeSetupAdminOnlyMessage =>
      'Pida a un administrador que establezca los saldos iniciales.';

  @override
  String get cashExchangeUpiToCash => 'UPI → Efectivo';

  @override
  String get cashExchangeCashToUpi => 'Efectivo → UPI';

  @override
  String get cashExchangeExpense => 'Gasto';

  @override
  String get cashExchangeWithdrawal => 'Retiro';

  @override
  String get cashExchangeBankDeposit => 'Depósito bancario';

  @override
  String get cashExchangeOpeningBalance => 'Saldo inicial';

  @override
  String get cashExchangeAdjustment => 'Ajuste';

  @override
  String get cashExchangeInvoicePayment => 'Pago de factura';

  @override
  String get cashExchangeAmountLabel => 'Importe';

  @override
  String get cashExchangeFeeLabel => 'Comisión de servicio';

  @override
  String get cashExchangeFeePaidByLabel => 'Comisión pagada con';

  @override
  String get cashExchangeFromAccountLabel => 'Pagado desde';

  @override
  String get cashExchangeCustomerNameLabel => 'Nombre del cliente (opcional)';

  @override
  String get cashExchangeCustomerSearchHint =>
      'Busque clientes o escriba un nombre nuevo';

  @override
  String get cashExchangeCustomerPhoneLabel => 'Teléfono (opcional)';

  @override
  String get cashExchangeNotesLabel => 'Notas (opcional)';

  @override
  String get cashExchangeDateTimeLabel => 'Fecha y hora';

  @override
  String get cashExchangeDateLabel => 'Fecha';

  @override
  String get cashExchangeCashDeltaLabel => 'Cambio en efectivo (+ / −)';

  @override
  String get cashExchangeUpiDeltaLabel => 'Cambio en UPI/Banco (+ / −)';

  @override
  String get cashExchangeDeleteTitle => 'Eliminar registro';

  @override
  String get cashExchangeDeleteMessage =>
      '¿Eliminar este registro? Los saldos se recalcularán.';

  @override
  String get cashExchangeEditTitle => 'Editar registro';

  @override
  String get cashExchangeEdited => 'Editado';

  @override
  String get cashExchangeHistoryTitle => 'Historial de cambios';

  @override
  String get cashExchangeHistoryCurrent => 'Actual';

  @override
  String cashExchangeHistoryEdited(String user, String date) {
    return 'Editado por $user · $date';
  }

  @override
  String cashExchangeHistoryDeleted(String user, String date) {
    return 'Eliminado por $user · $date';
  }

  @override
  String get cashExchangeChangeLog => 'Registro de cambios';

  @override
  String get cashExchangeDeleted => 'Eliminado';

  @override
  String get cashExchangeNoChanges => 'No hay cambios registrados.';

  @override
  String get cashExchangeChangeFailed =>
      'Este registro ya no se puede cambiar. Puede que se haya eliminado o que haya pasado el plazo de 24 horas para editarlo.';

  @override
  String get cashExchangeEmpty => 'No hay registros en este período.';

  @override
  String get cashExchangePeriodToday => 'Hoy';

  @override
  String get cashExchangePeriodMonth => 'Este mes';

  @override
  String get cashExchangePeriodAll => 'Todo el tiempo';

  @override
  String get cashExchangePeriodCustom => 'Fecha personalizada';

  @override
  String get cashExchangeShowingLabel => 'Mostrando';

  @override
  String get cashExchangeChangeDates => 'Cambiar fechas';

  @override
  String get cashExchangeClosingBalance => 'Saldo final';

  @override
  String get cashExchangeShowBalances => 'Mostrar saldos';

  @override
  String get cashExchangeHideBalances => 'Ocultar saldos';

  @override
  String get cashExchangeAllTypes => 'Todos los tipos';

  @override
  String cashExchangeSummaryUpiToCash(
      String amount, String fee, String method) {
    return 'El cliente envía $amount por UPI/Banco • Usted entrega $amount en efectivo • Comisión $fee en $method';
  }

  @override
  String cashExchangeSummaryCashToUpi(
      String amount, String fee, String method) {
    return 'El cliente entrega $amount en efectivo • Usted envía $amount por UPI/Banco • Comisión $fee en $method';
  }

  @override
  String cashExchangeLowBalanceWarning(String balance, String account) {
    return 'Solo hay $balance disponible en $account.';
  }

  @override
  String get customerInfoButtonTooltip => 'Ver datos de contacto';

  @override
  String get customerInfoButtonNoContactMessage =>
      'No hay datos de contacto disponibles.';

  @override
  String get updateDialogTitle => 'Actualización disponible';

  @override
  String get updateDialogBodyMessage =>
      'Hay una nueva versión de invoiso disponible. Visita la página de descargas para obtener la última versión.';

  @override
  String get pageSizeA4Label => 'A4 estándar';

  @override
  String get pageSizeA5Label => 'A5 estándar';

  @override
  String get pageSizeA6Label => 'A6 estándar';

  @override
  String get pageSizeThermal80Label => 'Papel térmico 80mm';

  @override
  String get pageSizeThermal58Label => 'Papel térmico 58mm';

  @override
  String get dateFormatDdmmyyyyLabel => 'DD/MM/AAAA  (ej. 15/04/2026)';

  @override
  String get dateFormatMmddyyyyLabel => 'MM/DD/AAAA  (ej. 04/15/2026)';

  @override
  String get dateFormatDdMmmyyyyLabel => 'DD MMM AAAA  (ej. 15 abr 2026)';

  @override
  String get dateFormatYyyymmddLabel => 'AAAA-MM-DD  (ej. 2026-04-15)';

  @override
  String get sizeXSmallLabel => 'Muy pequeño';

  @override
  String get sizeSmallLabel => 'Pequeño';

  @override
  String get sizeMediumLabel => 'Mediano';

  @override
  String get sizeLargeLabel => 'Grande';

  @override
  String get sizeXLargeLabel => 'Extra grande';

  @override
  String get shortcutNewInvoiceDescription =>
      'Nueva factura (desde el Panel) / Restablecer formulario (en Crear factura)';

  @override
  String get shortcutSaveInvoiceDescription => 'Guardar / crear la factura';

  @override
  String get shortcutAddProductDescription => 'Agregar producto a la factura';

  @override
  String get shortcutAddCustomItemDescription =>
      'Agregar artículo personalizado';

  @override
  String get shortcutPreviewPdfDescription =>
      'Vista previa del PDF de la factura';

  @override
  String get shortcutPrintPdfDescription =>
      'Generar / imprimir el PDF de la factura';

  @override
  String supplierMgmtLoadErrorMessage(String error) {
    return 'Error al cargar proveedores: $error';
  }

  @override
  String get supplierMgmtAddedMessage => '¡Proveedor agregado correctamente!';

  @override
  String get supplierMgmtUpdatedMessage =>
      '¡Proveedor actualizado correctamente!';

  @override
  String supplierMgmtSaveErrorMessage(String error) {
    return 'Error al guardar el proveedor: $error';
  }

  @override
  String supplierMgmtOutstandingLabel(String amount) {
    return 'Pendiente: $amount';
  }

  @override
  String supplierMgmtMoveToTrashBody(String name) {
    return '¿Mover \"$name\" a la papelera? Las facturas de compra existentes seguirán mostrando el nombre del proveedor guardado.';
  }

  @override
  String get supplierMgmtMovedToTrashMessage =>
      'Proveedor movido a la papelera.';

  @override
  String get supplierMgmtRestoredMessage => 'Proveedor restaurado.';

  @override
  String get supplierMgmtAddSupplierButton => 'Agregar proveedor';

  @override
  String get supplierMgmtTitle => 'Proveedores';

  @override
  String get supplierMgmtSubtitle =>
      'Administra los proveedores a quienes les compras stock';

  @override
  String get supplierMgmtSearchHint =>
      'Buscar proveedores por nombre, teléfono o GSTIN...';

  @override
  String get supplierMgmtColSupplier => 'Proveedor';

  @override
  String get supplierMgmtColGstin => 'GSTIN';

  @override
  String supplierMgmtTotalCountLabel(int count) {
    return 'Total: $count';
  }

  @override
  String get supplierMgmtNoSuppliersYetMessage => 'Aún no hay proveedores';

  @override
  String get supplierMgmtNoSuppliersMatchMessage =>
      'Ningún proveedor coincide con tu búsqueda';

  @override
  String get supplierMgmtAddNewTitle => 'Agregar nuevo proveedor';

  @override
  String get supplierMgmtEditTitle => 'Editar proveedor';

  @override
  String get supplierMgmtSaveChangesButton => 'Guardar cambios';

  @override
  String get supplierMgmtTaxVatNumberLabel => 'Número de impuesto/IVA (GSTIN)';

  @override
  String purchaseBillMgmtLoadErrorMessage(String error) {
    return 'Error al cargar las facturas de compra: $error';
  }

  @override
  String get purchaseBillMgmtAlreadyFullyPaidMessage =>
      'Esta factura ya está totalmente pagada.';

  @override
  String purchaseBillMgmtMoveToTrashBody(String billNumber) {
    return '¿Mover la factura \"$billNumber\" a la papelera? El stock se revertirá.';
  }

  @override
  String get purchaseBillMgmtMovedToTrashMessage =>
      'Factura de compra movida a la papelera.';

  @override
  String get purchaseBillMgmtRestoredMessage => 'Factura de compra restaurada.';

  @override
  String get purchaseBillMgmtSortByTitle => 'Ordenar por';

  @override
  String get purchaseBillMgmtSortDateNewest => 'Fecha (más reciente primero)';

  @override
  String get purchaseBillMgmtSortDateOldest => 'Fecha (más antigua primero)';

  @override
  String get purchaseBillMgmtSortSupplierAZ => 'Proveedor (A-Z)';

  @override
  String get purchaseBillMgmtSortSupplierZA => 'Proveedor (Z-A)';

  @override
  String get purchaseBillMgmtSortAmountHighest => 'Monto (mayor primero)';

  @override
  String get purchaseBillMgmtSortAmountLowest => 'Monto (menor primero)';

  @override
  String get purchaseBillMgmtFilterTitle => 'Filtrar facturas de compra';

  @override
  String get purchaseBillMgmtPaymentStatusLabel => 'Estado de pago';

  @override
  String get purchaseBillMgmtSearchHint =>
      'Buscar por número de factura o proveedor...';

  @override
  String get purchaseBillMgmtNewBillButton => 'Nueva factura de compra';

  @override
  String get purchaseBillMgmtColBill => 'Factura';

  @override
  String get purchaseBillMgmtColBalance => 'Saldo';

  @override
  String purchaseBillMgmtTotalCountLabel(int count) {
    return 'Total: $count';
  }

  @override
  String get purchaseBillMgmtNoBillsFoundTitle =>
      'No se encontraron facturas de compra';

  @override
  String get purchaseBillMgmtCreateFirstMessage =>
      'Crea tu primera factura de compra para comenzar';

  @override
  String get purchaseBillMgmtTryAdjustingMessage =>
      'Intenta ajustar tu búsqueda o filtros';

  @override
  String get purchaseBillMgmtTitle => 'Facturas de compra';

  @override
  String get purchaseBillMgmtUnknownSupplierLabel => 'Proveedor desconocido';

  @override
  String get purchaseBillMgmtNotesSectionLabel => 'Notas';

  @override
  String get purchaseBillMgmtItemsSectionLabel => 'Artículos';

  @override
  String get purchaseBillMgmtGrandTotalLabel => 'Total general';

  @override
  String get purchaseBillMgmtBillDetailsTitle => 'Detalles de la factura';

  @override
  String get purchaseBillMgmtExistingSupplierLabel => 'Proveedor existente';

  @override
  String get purchaseBillMgmtWalkInSupplierLabel => 'Proveedor ocasional';

  @override
  String get purchaseBillMgmtSupplierRequiredLabel => 'Proveedor *';

  @override
  String get purchaseBillMgmtBillNumberOptionalLabel =>
      'Número de factura (opcional)';

  @override
  String get purchaseBillMgmtAutoGenerateHint => 'Generar automáticamente';

  @override
  String get purchaseBillMgmtBillDateRequiredLabel => 'Fecha de factura *';

  @override
  String get purchaseBillMgmtPickDateTooltip => 'Elegir fecha';

  @override
  String get purchaseBillMgmtAddAnyNotesHint => 'Agregar notas';

  @override
  String get purchaseBillMgmtAttachmentOptionalLabel => 'Adjunto (opcional)';

  @override
  String get purchaseBillMgmtAttachFileHint => 'Adjuntar archivo';

  @override
  String get purchaseBillMgmtBrowseTooltip => 'Explorar';

  @override
  String get purchaseBillMgmtSelectSupplierMessage =>
      'Selecciona un proveedor o cambia a proveedor ocasional.';

  @override
  String get purchaseBillMgmtEnterSupplierNameMessage =>
      'Ingresa el nombre del proveedor.';

  @override
  String get purchaseBillMgmtAddAtLeastOneItemMessage =>
      'Agrega al menos un artículo.';

  @override
  String get purchaseBillMgmtUpdatedMessage =>
      '¡Factura de compra actualizada!';

  @override
  String get purchaseBillMgmtCreatedMessage => '¡Factura de compra creada!';

  @override
  String get purchaseBillMgmtDraftSavedMessage =>
      'Borrador guardado — stock no actualizado';

  @override
  String purchaseBillMgmtSaveErrorMessage(String error) {
    return 'Error al guardar la factura de compra: $error';
  }

  @override
  String get purchaseBillMgmtEnterNameMessage => 'Ingresa un nombre';

  @override
  String get purchaseBillMgmtAddCustomItemTitle =>
      'Agregar artículo personalizado';

  @override
  String get purchaseBillMgmtDescriptionOptionalLabel =>
      'Descripción (opcional)';

  @override
  String get purchaseBillMgmtQuantityLabel => 'Cantidad';

  @override
  String get purchaseBillMgmtCostPerUnitLabel => 'Costo/unidad';

  @override
  String get purchaseBillMgmtCostIncludesTaxLabel =>
      'El costo/unidad incluye impuesto';

  @override
  String get purchaseBillMgmtDiscountPercentLabel => 'Descuento %';

  @override
  String get purchaseBillMgmtSaleRateLabel => 'Precio de venta (PTR)';

  @override
  String get purchaseBillMgmtBatchAutoTooltip => 'Generar un número de lote';

  @override
  String get purchaseBillMgmtBatchRequiredMessage =>
      'Introduce un número de lote';

  @override
  String get invoiceBatchPickerTitle => 'Seleccionar lote';

  @override
  String invoiceBatchExpiredConfirm(String batch, String expiry) {
    return 'El lote $batch venció ($expiry). ¿Venderlo de todos modos?';
  }

  @override
  String invoiceBatchShortMessage(String batch, num stock, num qty) {
    return 'El lote $batch solo tiene $stock para $qty. ¿Repartir el resto entre los siguientes lotes (primero el que vence antes) o añadir de todos modos?';
  }

  @override
  String get invoiceBatchSplitButton => 'Repartir entre lotes';

  @override
  String get invoiceBatchChangeButton => 'Cambiar lote';

  @override
  String get productBatchesTitle => 'Lotes';

  @override
  String get productBatchesAddButton => 'Añadir lote';

  @override
  String get productBatchesEditTitle => 'Editar lote';

  @override
  String get productBatchesAdjustTitle => 'Ajustar stock';

  @override
  String get productBatchesNewStockLabel => 'Nuevo stock';

  @override
  String get productBatchesReasonLabel => 'Motivo (opcional)';

  @override
  String get productBatchesOpeningStockLabel => 'Stock inicial';

  @override
  String get productBatchesNumberTakenMessage =>
      'Este producto ya tiene un lote con este número';

  @override
  String get productBatchesTrackLabel => 'Llevar lotes para este producto';

  @override
  String get productBatchesEmptyMessage => 'Aún no hay lotes';

  @override
  String get productBatchesNegativeTooltip =>
      'Bajo cero: salió más de lo que recibió este lote; revísalo o ajusta su stock';

  @override
  String get productBatchesManagedHelper =>
      'Total de los lotes: cámbialo en Lotes';

  @override
  String get productBatchesMrpHelper =>
      'Del lote con stock que vence primero; no se puede editar aquí. ¿Muestra 0 o vacío? Pon el PVP en ese lote en Lotes.';

  @override
  String productBatchesFilterWithStock(int count) {
    return 'Con stock ($count)';
  }

  @override
  String productBatchesFilterExpired(int count) {
    return 'Vencidos ($count)';
  }

  @override
  String productBatchesFilterAll(int count) {
    return 'Todos ($count)';
  }

  @override
  String get productBatchesSearchHint => 'Buscar número de lote';

  @override
  String get productBatchesNoMatchMessage => 'Ningún lote coincide.';

  @override
  String get productBatchesTrackOffTitle =>
      '¿Dejar de llevar lotes para este producto?';

  @override
  String get productBatchesTrackOffBody =>
      'Su stock pasa a ser un solo número editable en el producto. Los lotes se conservan; al volver a activarlo, la diferencia va a OPENING.';

  @override
  String get productBatchesTrackOffButton => 'Dejar de llevar lotes';

  @override
  String get productBatchesNotTrackedMessage =>
      'Este producto no lleva lotes: su stock es un solo número.';

  @override
  String get productBatchesTrackOnButton => 'Llevar lotes';

  @override
  String get invoiceBatchNewButton => 'Nuevo lote';

  @override
  String get productMgmtExportBatchesButton => 'Exportar lotes';

  @override
  String get productMgmtCsvBatchStockNote =>
      'El stock se ignora en productos existentes con lotes (se lleva por lote); el stock de un producto nuevo pasa a su primer lote.';

  @override
  String get reportsInventoryValuationTab => 'Valoración';

  @override
  String get reportsNearExpiryTab => 'Próximos a vencer';

  @override
  String get reportsBatchStockTab => 'Stock por lote';

  @override
  String reportsExpiringWithinDaysLabel(int days) {
    return 'Vencen en $days días';
  }

  @override
  String get reportsExpiredBatchesLabel => 'Vencidos';

  @override
  String reportsNearExpiryTitle(int days) {
    return 'Lotes vencidos o que vencen en $days días';
  }

  @override
  String reportsDaysOption(int days) {
    return '$days días';
  }

  @override
  String get reportsNoNearExpiryMessage =>
      'Ningún lote vencido ni por vencer en este periodo.';

  @override
  String get reportsBatchStockTitle => 'Stock por lote';

  @override
  String get reportsNoBatchStockMessage => 'Ningún lote tiene stock.';

  @override
  String get dashboardBatchExpiryTitle => 'Vencimiento de lotes';

  @override
  String dashboardBatchesExpiringLabel(int count) {
    return '$count vencen en 30 días';
  }

  @override
  String dashboardBatchesExpiredLabel(int count) {
    return '$count vencidos';
  }

  @override
  String get purchaseBillMgmtEnterItemNameMessage =>
      'Ingresa el nombre del artículo';

  @override
  String get purchaseBillMgmtInvalidValueMessage => 'Inválido';

  @override
  String get purchaseBillMgmtEditItemTitle => 'Editar artículo';

  @override
  String get purchaseBillMgmtEditItemTooltip => 'Editar artículo';

  @override
  String get purchaseBillMgmtRemoveItemTooltip => 'Quitar artículo';

  @override
  String get purchaseBillMgmtNoItemsAddedMessage =>
      'Aún no se han agregado artículos';

  @override
  String purchaseBillMgmtLastCostLabel(String amount) {
    return 'Último costo: $amount';
  }

  @override
  String get purchaseBillMgmtSearchProductsHint =>
      'Buscar productos para agregar...';

  @override
  String get purchaseBillMgmtCustomBadgeLabel => 'Personalizado';

  @override
  String get purchaseBillMgmtQtyDetailLabel => 'Cant.';

  @override
  String get purchaseBillMgmtUnitCostDetailLabel => 'Costo unitario';

  @override
  String purchaseBillMgmtTaxInclusiveLabel(String rate) {
    return '$rate% incluido';
  }

  @override
  String get purchaseBillMgmtNetCostDetailLabel => 'Costo neto';

  @override
  String get purchaseBillMgmtEditPurchaseBillTitle =>
      'Editar factura de compra';

  @override
  String get purchaseBillMgmtUpdateSubtitle =>
      'Actualiza esta factura de compra';

  @override
  String get purchaseBillMgmtCreateSubtitle =>
      'Crea una nueva factura de compra para tu proveedor';

  @override
  String get purchaseBillMgmtSaveDraftButton => 'Guardar borrador';

  @override
  String get purchaseBillMgmtSavePurchaseBillButton =>
      'Guardar factura de compra';

  @override
  String get purchaseBillMgmtSelectSupplierFromListMessage =>
      'Selecciona un proveedor de la lista';

  @override
  String get purchaseBillMgmtSearchSupplierHint => 'Buscar proveedor';

  @override
  String get purchaseBillMgmtColItem => 'Artículo';

  @override
  String get purchaseBillMgmtColCost => 'Costo';

  @override
  String get purchaseBillMgmtColTaxPercent => 'Impuesto %';

  @override
  String get purchaseBillMgmtPaymentRecordedMessage => 'Pago registrado.';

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
  String get deliveryNotesSettingTitle => 'Notas de entrega / Albaranes';

  @override
  String get deliveryNotesSettingSubtitle =>
      'Añade un menú de Notas de entrega para registrar mercancías enviadas a clientes, desde una factura o antes de facturar, y convertirlas en facturas.';

  @override
  String get accessibilityBatchStockLabel => 'Stock por lote';

  @override
  String get accessibilityBatchStockSubtitle =>
      'Lleva el stock por lote, cada uno con su caducidad y PVP. Introduce los lotes en las compras y elige el lote al facturar (primero el que caduca antes).';

  @override
  String get batchStockEnableDialogTitle => '¿Activar el stock por lote?';

  @override
  String get batchStockEnableDialogMessage =>
      'El stock actual de cada producto pasa a ser su primer lote (su número de lote, u OPENING). Los servicios y productos con stock ilimitado no cambian. Puedes desactivarlo más tarde; los lotes se conservan.';

  @override
  String get batchStockEnableButton => 'Activar';

  @override
  String batchStockEnabledMessage(int count) {
    return 'Stock por lote activado para $count productos';
  }

  @override
  String get deliveryNotePrefixLabel => 'Prefijo de nota de entrega';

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
  String get invoiceMgmtCancelVoidAction => 'Cancelar / Anular';

  @override
  String get invoiceMgmtDeclineReturnStockLabel =>
      'Devolver todos los artículos al stock';

  @override
  String get invoiceMgmtDeclineReturnStockHint =>
      'Desmárquelo si la mercancía no se devolvió (dañada, usada o conservada).';

  @override
  String get invoiceMgmtDeclinedNoStockMessage =>
      'Venta anulada. Stock sin cambios.';

  @override
  String get invoiceMgmtTrashNoStockHint =>
      'La papelera no devuelve el stock. Para cancelar una venta, use Cancelar / Anular.';

  @override
  String get amountSeparatorLabel => 'Formato de número';

  @override
  String get amountSeparatorNoneLabel => 'Sin separador  (1234567.89)';

  @override
  String get amountSeparatorInternationalLabel =>
      'Internacional  (1,234,567.89)';

  @override
  String get amountSeparatorIndianLabel => 'Indio  (12,34,567.89)';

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
      'La vista previa aún se está generando, espera...';

  @override
  String pdfLayoutPrintError(String error) {
    return 'Error de impresión: $error';
  }

  @override
  String get pdfLayoutRemoveTitle => 'Quitar diseño personalizado';

  @override
  String pdfLayoutRemoveConfirm(String name) {
    return '¿Seguro que quieres quitar \'$name\'? Las plantillas predeterminadas no se pueden quitar.';
  }

  @override
  String pdfLayoutRemovedSnackbar(String name) {
    return 'Diseño \'$name\' quitado';
  }

  @override
  String get pdfLayoutAddTitle => 'Añadir plantilla';

  @override
  String get pdfLayoutAddSubtitle =>
      'Importe o cree un diseño, instale una Invoiso Template o introduzca una clave de licencia.';

  @override
  String get pdfLayoutCreateEditJsonTitle => 'Crear / editar JSON';

  @override
  String get pdfLayoutCreateEditJsonSubtitle =>
      'Pega o edita la configuración del diseño con validación en tiempo real';

  @override
  String get pdfLayoutImportFileTitle => 'Importar desde archivo JSON';

  @override
  String get pdfLayoutImportFileSubtitle =>
      'Selecciona un archivo .json de tu dispositivo';

  @override
  String get pdfLayoutSaveCurrentTitle =>
      'Guardar la configuración actual como diseño';

  @override
  String get pdfLayoutSaveCurrentSubtitle =>
      'Crea una plantilla reutilizable con las opciones configuradas';

  @override
  String get pdfLayoutDefaultName => 'Mi diseño personalizado';

  @override
  String get pdfLayoutDefaultDescription =>
      'Plantilla personalizada con estilo propio';

  @override
  String get pdfLayoutTooLarge =>
      'El diseño es demasiado grande (máx. 512 KB).';

  @override
  String get pdfLayoutCreateFromJsonTitle => 'Crear diseño desde JSON';

  @override
  String get pdfLayoutEditJsonTitle => 'Editar JSON del diseño';

  @override
  String get pdfLayoutEditJsonHelp =>
      'Edita la configuración JSON. Un JSON no válido se rechaza y nunca reemplaza el diseño guardado.';

  @override
  String get pdfLayoutPreviewButton => 'Vista previa';

  @override
  String get pdfLayoutSaveApplyButton => 'Guardar y aplicar';

  @override
  String get pdfLayoutAppliedToPreview =>
      'Diseño aplicado a la vista previa. Usa Guardar configuración para activarlo.';

  @override
  String pdfLayoutCouldNotSave(String error) {
    return 'No se pudo guardar el diseño: $error';
  }

  @override
  String get pdfLayoutJsonError => 'Error en el archivo JSON';

  @override
  String pdfLayoutImportedSnackbar(String name) {
    return '¡Diseño personalizado \'$name\' importado correctamente!';
  }

  @override
  String get pdfLayoutSaveAsTitle => 'Guardar como diseño personalizado';

  @override
  String get pdfLayoutNameLabel => 'Nombre del diseño';

  @override
  String get pdfLayoutDescriptionLabel => 'Descripción';

  @override
  String get pdfLayoutSaveButton => 'Guardar diseño';

  @override
  String get pdfLayoutFallbackName => 'Diseño personalizado';

  @override
  String pdfLayoutSavedSnackbar(String name) {
    return '¡Diseño personalizado \'$name\' guardado!';
  }

  @override
  String get pdfLayoutAddButton => 'Añadir plantilla';

  @override
  String get pdfLayoutInsertedSection => 'TUS DISEÑOS AÑADIDOS';

  @override
  String get pdfLayoutDefaultSection => 'PLANTILLAS PREDETERMINADAS';

  @override
  String get pdfLayoutInsertButton => 'Insertar diseño';

  @override
  String get pdfLayoutPreviewModePdf => 'PDF';

  @override
  String get pdfLayoutPreviewModeMock => 'Boceto';

  @override
  String get pdfLayoutGeneratingPreview =>
      'Generando una vista previa de impresión exacta...';

  @override
  String get pdfLayoutEditTooltip => 'Editar JSON del diseño';

  @override
  String get pdfLayoutRemoveTooltip => 'Quitar diseño añadido';

  @override
  String get pdfLayoutInsertedBadge => 'Añadido';

  @override
  String get pdfLayoutPaperSizeLocked =>
      'El tamaño del papel lo define la plantilla personalizada seleccionada.';

  @override
  String get pdfSettingsRepeatTableHeaderLabel =>
      'Repetir el encabezado de la tabla en cada página';

  @override
  String get licencesTitle => 'Licencias';

  @override
  String get licencesThisComputer => 'Este equipo';

  @override
  String get licencesActivationCodeLabel => 'Código de activación';

  @override
  String get licencesActivationCodeHelp =>
      'Incluya este código al comprar una plantilla. Una licencia sirve para todas las empresas de este equipo.';

  @override
  String get licencesCopy => 'Copiar';

  @override
  String get licencesEnterKey => 'Introducir clave de licencia';

  @override
  String get licencesGetMore => 'Obtener más plantillas…';

  @override
  String get licencesEmpty =>
      'Aún no hay licencias de plantillas en este equipo.';

  @override
  String get licencesOverdueBanner =>
      'No se pudo verificar su licencia de plantilla durante 30 días. Conéctese a internet y compruébela ahora, o renuévela sin conexión.';

  @override
  String get licencesPendingBanner =>
      'Verificación de licencia pendiente: las plantillas de pago se imprimen con marca de agua hasta que la comprobación tenga éxito.';

  @override
  String get licencesTemplatesAll =>
      'Todas las Invoiso Templates (Template Pass)';

  @override
  String licencesLastCheck(String date) {
    return 'Última comprobación: $date';
  }

  @override
  String licencesValidUntil(String date) {
    return 'Válida hasta $date';
  }

  @override
  String get licencesCheckNow => 'Comprobar ahora';

  @override
  String get licencesRenewOffline => 'Renovar sin conexión';

  @override
  String get licencesDeactivate => 'Desactivar';

  @override
  String get licencesRemove => 'Quitar';

  @override
  String get licencesDeactivateConfirm =>
      '¿Quitar esta licencia de este equipo? Después la clave se podrá activar en otro equipo.';

  @override
  String get licencesDeactivated => 'Licencia quitada de este equipo';

  @override
  String get licencesStatusActive => 'Activa';

  @override
  String get licencesStatusOverdue => 'Comprobación atrasada';

  @override
  String get licencesStatusPending => 'Verificación pendiente';

  @override
  String get licencesStatusRevoked => 'Revocada';

  @override
  String get licencesStatusRefunded => 'Reembolsada';

  @override
  String get licencesStatusExpired => 'Caducada';

  @override
  String get licencesStatusMoved => 'Movida a otro equipo';

  @override
  String get licencesKeyDialogTitle => 'Introducir clave de licencia';

  @override
  String get licencesKeyLabel => 'Clave de licencia';

  @override
  String get licencesEmailLabel => 'Correo usado en la compra';

  @override
  String get licencesEmailHelp => 'El correo al que se envió la licencia';

  @override
  String get licencesKeyHelp =>
      'Pegue la clave que recibió tras la compra e introduzca el correo con el que compró. Activa este equipo.';

  @override
  String get licencesActivate => 'Activar';

  @override
  String get licencesActivated => 'Licencia activada';

  @override
  String get licencesChecked => 'Comprobación de licencias terminada';

  @override
  String get licencesRenewTitle => 'Renovar sin conexión';

  @override
  String get licencesRenewStep1 =>
      '1. Envíenos por correo este código de solicitud:';

  @override
  String get licencesRenewStep2 =>
      '2. Pegue el código de renovación que reciba:';

  @override
  String get licencesRenewCodeLabel => 'Código de renovación';

  @override
  String get licencesRenewed => 'Licencia renovada';

  @override
  String get licencesStartupReminder =>
      'No se pudo verificar su licencia de plantilla durante 30 días. Abra Ajustes → Licencias para comprobarla o renovarla sin conexión.';

  @override
  String get licenceErrInvalidKey =>
      'La clave de licencia o el correo no son correctos. Revise ambos e inténtelo de nuevo.';

  @override
  String get licenceErrActiveElsewhere =>
      'Esta clave se usa en otro equipo. Desactívela allí o en la página de su cuenta primero.';

  @override
  String get licenceErrBadGstin =>
      'El GSTIN de la información de la empresa no es válido. Corríjalo e inténtelo de nuevo.';

  @override
  String get licenceErrBadActivationCode =>
      'Se rechazó el código de activación de este equipo. Contacte con nosotros.';

  @override
  String get licenceErrTooManyMoves =>
      'Esta clave se ha movido entre equipos demasiadas veces. Contacte con nosotros.';

  @override
  String get licenceErrRevoked => 'Esta licencia fue revocada.';

  @override
  String get licenceErrInvalidLicence =>
      'No se pudo verificar esta licencia. Contacte con nosotros.';

  @override
  String get licenceErrRefunded => 'Esta licencia fue reembolsada.';

  @override
  String get licenceErrExpired => 'Esta licencia ha caducado.';

  @override
  String get licenceErrMoved =>
      'Esta licencia ahora está activa en otro equipo.';

  @override
  String get licenceErrRateLimited =>
      'Demasiados intentos. Espere unos minutos e inténtelo de nuevo.';

  @override
  String get licenceErrNetwork =>
      'No se pudo conectar con el servidor de licencias. Revise la conexión a internet e inténtelo de nuevo.';

  @override
  String get licenceErrInvalidRenewal =>
      'Este código de renovación no es válido.';

  @override
  String get licenceErrWrongLicence =>
      'Este código de renovación es para otra licencia u otro equipo.';

  @override
  String licenceErrUnknown(String code) {
    return 'Algo salió mal ($code).';
  }

  @override
  String get storeTitle => 'Invoiso Templates';

  @override
  String get marketplaceTabTemplates => 'Plantillas';

  @override
  String get storeDownload => 'Descargar';

  @override
  String get storeSubtitle =>
      'Diseños de factura listos. Gratis: descárguela en la página de la plantilla y luego elija Añadir plantilla → Instalar plantilla… aquí. De pago: envíe una solicitud en la página de la plantilla; le respondemos con los datos de pago y su clave de licencia.';

  @override
  String get storeOffline =>
      'No se pudo cargar la lista de plantillas. Revise la conexión a internet.';

  @override
  String get storeOfflineCached =>
      'Sin conexión: se muestra la última lista guardada.';

  @override
  String get marketplaceSubtitle =>
      'Plantillas de factura profesionales para su negocio';

  @override
  String get marketplaceTabMine => 'Mis plantillas';

  @override
  String get storeSearchHint => 'Buscar plantillas…';

  @override
  String get storeFilterAll => 'Todas las plantillas';

  @override
  String get storeFilterPaid => 'De pago';

  @override
  String get storeFeatured => 'Destacada';

  @override
  String get storePreview => 'Vista previa';

  @override
  String get storeNoMatches => 'Ninguna plantilla coincide con su búsqueda.';

  @override
  String get storeMineEmpty =>
      'Las plantillas que compre o instale aparecen aquí.';

  @override
  String get storeSamplePdf => 'PDF de ejemplo';

  @override
  String storeReviewCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count reseñas',
      one: '1 reseña',
    );
    return '$_temp0';
  }

  @override
  String storeDownloadCount(String count) {
    return '$count descargas';
  }

  @override
  String get storeOpenWebsite => 'Abrir sitio web';

  @override
  String get storeFree => 'Gratis';

  @override
  String storeOfferUntil(String date) {
    return 'Oferta hasta el $date';
  }

  @override
  String get storeLicensed => 'Con licencia';

  @override
  String get storeComingSoon => 'Próximamente';

  @override
  String get storeBuy => 'Comprar';

  @override
  String get storeGetFree => 'Descargar gratis';

  @override
  String get storeViewOnWebsite => 'Ver en el sitio web';

  @override
  String storeNoEmailApp(String email) {
    return 'No se encontró ninguna app de correo. Escriba a $email.';
  }

  @override
  String get pdfLayoutGetMoreTitle => 'Obtener más plantillas…';

  @override
  String get pdfLayoutGetMoreSubtitle =>
      'Explore Invoiso Templates y compre un diseño';

  @override
  String get pdfStoreCardTitle => 'Más plantillas';

  @override
  String pdfStoreCardSubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count diseños que puede añadir',
      one: '1 diseño que puede añadir',
      zero: 'Diseños de factura gratis y de pago',
    );
    return '$_temp0';
  }

  @override
  String get pdfLayoutEnterKeyTitle => 'Introducir clave de licencia…';

  @override
  String get pdfLayoutEnterKeySubtitle => 'Active una plantilla que compró';

  @override
  String get pdfPackInstallTitle => 'Instalar plantilla…';

  @override
  String get pdfPackInstallSubtitle =>
      'Añadir un archivo de Invoiso Template (.invoiso)';

  @override
  String get pdfPackStatusFree => 'Gratis';

  @override
  String get pdfPackStatusLicensed => 'Con licencia';

  @override
  String get pdfPackStatusPending => 'Verificación de licencia pendiente';

  @override
  String get pdfPackStatusUnavailable => 'No se puede abrir';

  @override
  String pdfPackVersion(int version) {
    return 'Versión $version';
  }

  @override
  String get pdfFixedSignatureNote =>
      'Esta plantilla deja la firma en un lugar fijo: el ajuste Posición de la firma no se aplica.';

  @override
  String pdfPackUpdated(String name, int version) {
    return '$name actualizada a la versión $version';
  }

  @override
  String pdfPackAlreadyInstalled(String name) {
    return '$name ya está instalada';
  }

  @override
  String pdfPackOlderThanInstalled(String name) {
    return 'Ya hay instalada una versión más reciente de $name';
  }

  @override
  String get pdfPackNotSupported =>
      'Esta versión de Invoiso no puede abrir Invoiso Templates. Descargue la app oficial en invoiso.co.in.';

  @override
  String get pdfPackNotGenuine =>
      'Este no es un archivo de plantilla original de Invoiso.';

  @override
  String get pdfPackNeedsAppUpdate =>
      'Esta plantilla necesita una versión más reciente de Invoiso. Actualice la app.';

  @override
  String pdfPackLicenceNeeded(String name) {
    return 'Se necesita una licencia para actualizar $name. Se mantiene la versión instalada.';
  }

  @override
  String get pdfPackInstalledTitle => 'Plantilla instalada';

  @override
  String pdfPackUseNow(String name) {
    return '$name está instalada. ¿Usarla ahora?';
  }

  @override
  String get pdfPackUseButton => 'Usar';

  @override
  String get pdfPackLaterButton => 'Más tarde';

  @override
  String get pdfPackRemoveTooltip => 'Quitar plantilla';

  @override
  String pdfPackRemoveConfirm(String name) {
    return '¿Quitar $name de este equipo? Las empresas que la usan imprimirán con la plantilla integrada. Puede instalarla de nuevo más tarde.';
  }

  @override
  String pdfPackRemoved(String name) {
    return '$name quitada';
  }

  @override
  String get storeInstalled => 'Instalada';

  @override
  String get pdfPackNoJsonCopy =>
      'No disponible mientras haya una Invoiso Template seleccionada';

  @override
  String get storeDownloadFromAccount => 'Descargar desde la página de cuenta';

  @override
  String licencesEndedReminder(String names, String reason) {
    return 'Licencia de $names: $reason. Ya no se puede usar; las facturas usan la plantilla integrada. Vea Ajustes → Licencias.';
  }

  @override
  String get licencesStatusTrialNeedsCheck => 'Prueba – necesita internet';

  @override
  String get pdfPackStatusNeedsLicence => 'Necesita licencia';

  @override
  String get pdfPackStatusTrialEnded => 'Prueba terminada';

  @override
  String pdfPackStatusTrialUntil(String date) {
    return 'Prueba · termina $date';
  }

  @override
  String licencesTrialOfflineReminder(String names) {
    return 'Su prueba de $names necesita conexión a internet. Conecte este equipo para seguir usándola.';
  }

  @override
  String get settingsNavColumnLabelsLabel => 'Nombres de columnas';

  @override
  String get columnLabelsScreenTitle => 'Personalizar nombres de columnas';

  @override
  String get columnLabelsIntro =>
      'Cambia los encabezados de las columnas de la tabla de artículos en facturas, presupuestos, recibos y notas de crédito/débito. Deja un campo vacío para usar el nombre predeterminado.';

  @override
  String get columnLabelsWarning =>
      'Usa nombres cortos (máx. 20 caracteres). Los nombres largos pueden no caber en la columna y romper el diseño de la factura, sobre todo en A5, A6 y recibos térmicos.';

  @override
  String get columnLabelsScopeNote =>
      'Se aplica a todas las plantillas, incluidas las del Marketplace, y a los recibos térmicos. Cada plantilla mantiene su propio encabezado en los campos vacíos.';

  @override
  String get columnLabelsMetadataNote =>
      'Columnas extra de producto activadas en Ajustes de factura → Columnas de metadatos del producto. Solo se imprimen en plantillas A4.';

  @override
  String get columnLabelsQtyNote =>
      'El nombre de la cantidad se guarda con cada factura nueva. Los demás nombres se aplican a todos los PDF, incluidas las facturas existentes.';

  @override
  String get columnLabelsSavedMessage => 'Nombres de columnas guardados.';

  @override
  String get columnLabelsSuggestionsTooltip => 'Sugerencias';

  @override
  String columnLabelsDefaultHint(String name) {
    return 'Predeterminado: $name';
  }

  @override
  String get columnLabelsSlNoLabel => 'Columna de número de serie';

  @override
  String get columnLabelsItemLabel => 'Columna de artículo';

  @override
  String get columnLabelsHsnLabel => 'Columna HSN/SAC';

  @override
  String get columnLabelsPriceLabel => 'Columna de precio';

  @override
  String get columnLabelsTaxLabel => 'Columna de impuesto';

  @override
  String get columnLabelsDiscountLabel => 'Columna de descuento';

  @override
  String get columnLabelsTotalLabel => 'Columna de total';

  @override
  String get authInstallationIdCopied =>
      'ID de instalación copiado al portapapeles.';

  @override
  String get authCopyInstallationIdTooltip => 'Copiar ID de instalación';

  @override
  String get authShareInstallationId =>
      'Comparte el ID de instalación de abajo con soporte para obtener un código de respuesta.';

  @override
  String get authInvalidOrExpiredCode => 'Código no válido o caducado.';

  @override
  String authTooManyTries(String time) {
    return 'Demasiados intentos fallidos. Inténtalo de nuevo en $time.';
  }

  @override
  String get authBackToLogin => 'Volver al inicio de sesión';

  @override
  String get authLoading => 'Cargando...';

  @override
  String get authResponseCodeLabel => 'Código de respuesta';

  @override
  String get authRecoveryCodeLabel => 'Código de recuperación';

  @override
  String get authUsernameLabel => 'Nombre de usuario';

  @override
  String get authNewPasswordMinLabel => 'Nueva contraseña (mín. 8 caracteres)';

  @override
  String get authConfirmNewPasswordLabel => 'Confirmar nueva contraseña';

  @override
  String get authPasswordTooShort =>
      'La nueva contraseña debe tener al menos 8 caracteres.';

  @override
  String get authPasswordSameAsUsername =>
      'La contraseña no puede ser igual a tu nombre de usuario.';

  @override
  String get authPasswordsDoNotMatch => 'Las contraseñas no coinciden.';

  @override
  String authCompanyLine(String name) {
    return 'Empresa: $name';
  }

  @override
  String get loginForgotUsername => '¿Olvidaste tu usuario?';

  @override
  String get loginForgotPassword => '¿Olvidaste tu contraseña?';

  @override
  String get loginCantSignIn => '¿No puedes iniciar sesión?';

  @override
  String get loginFindMyUsername => 'Buscar mi usuario';

  @override
  String get loginResetMyPassword => 'Restablecer mi contraseña';

  @override
  String get forgotUsernameTitle => 'Encuentra tu nombre de usuario';

  @override
  String get forgotUsernameIntro =>
      'Escribe algo que hayas rellenado tú: el correo o teléfono de la empresa en Datos de la empresa, o tu contraseña.';

  @override
  String get forgotUsernameEmailTab => 'Correo';

  @override
  String get forgotUsernamePhoneTab => 'Teléfono';

  @override
  String get forgotUsernamePasswordTab => 'Contraseña';

  @override
  String get forgotUsernameEmailLabel => 'Correo de la empresa';

  @override
  String get forgotUsernamePhoneLabel => 'Teléfono de la empresa';

  @override
  String get forgotUsernamePasswordLabel => 'Tu contraseña';

  @override
  String get forgotUsernameFillField => 'Rellena el campo.';

  @override
  String get forgotUsernameNoMatch =>
      'No hay coincidencias para esta empresa. Revisa la empresa elegida en la pantalla de inicio de sesión.';

  @override
  String get forgotUsernameFoundOne => 'Tu nombre de usuario es:';

  @override
  String get forgotUsernameFoundMany => 'Nombres de usuario encontrados:';

  @override
  String get forgotUsernameUseThis => 'Usar este usuario';

  @override
  String get forgotUsernameFindButton => 'Buscar usuario';

  @override
  String get forgotUsernameAskSupportLink =>
      '¿No recuerdas nada de esto? Pide un código a soporte';

  @override
  String get forgotUsernameUseOtherLink => 'Usar correo, teléfono o contraseña';

  @override
  String get forgotPasswordTitle => 'Restablecer contraseña';

  @override
  String get forgotPasswordRecoveryTab => 'Código de recuperación';

  @override
  String get forgotPasswordSupportTab => 'Pedir a soporte';

  @override
  String get forgotPasswordRecoveryIntro =>
      'Escribe tu usuario y el código de recuperación que guardaste. ¿No tienes código? Elige \"Pedir a soporte\".';

  @override
  String get forgotPasswordEnterUsernameAndResponse =>
      'Escribe el usuario y el código de respuesta.';

  @override
  String get forgotPasswordEnterUsernameAndRecovery =>
      'Escribe el usuario y el código de recuperación.';

  @override
  String get forgotPasswordStillLoading =>
      'Espera, aún se está cargando la información de instalación.';

  @override
  String get forgotPasswordWrongRecovery =>
      'Usuario o código de recuperación incorrecto.';

  @override
  String get forgotPasswordVerified =>
      'Verificado. Escribe tu nueva contraseña.';

  @override
  String forgotPasswordResettingFor(String name) {
    return 'Restableciendo un acceso de: $name';
  }

  @override
  String get forgotPasswordVerify => 'Verificar';

  @override
  String get forgotPasswordSetNew => 'Guardar nueva contraseña';

  @override
  String get forgotPasswordResetDone =>
      'Contraseña restablecida. Inicia sesión.';

  @override
  String get forgotPasswordResetFailed =>
      'No se pudo restablecer la contraseña. Inténtalo de nuevo.';

  @override
  String get recoveryCodePromptTitle => 'Crea tu código de recuperación';

  @override
  String get recoveryCodePromptBody =>
      'Si alguna vez olvidas tu contraseña, un código de recuperación te permite restablecerla tú mismo, sin contactar con soporte. Solo lleva un minuto.';

  @override
  String get recoveryCodeLater => 'Más tarde';

  @override
  String get recoveryCodeCreateNow => 'Crear ahora';

  @override
  String get recoveryCodeTitle => 'Tu código de recuperación';

  @override
  String recoveryCodeIntro(String username) {
    return 'Si olvidas la contraseña de \"$username\", usa este código en ¿Olvidaste tu contraseña? para poner una nueva. Solo se muestra una vez: guárdalo ahora.';
  }

  @override
  String get recoveryCodeCopy => 'Copiar código';

  @override
  String get recoveryCodeCopied =>
      'Código de recuperación copiado al portapapeles.';

  @override
  String get recoveryCodeSaveTxt => 'Guardar como .txt';

  @override
  String get recoveryCodeSaveDialogTitle => 'Guardar código de recuperación';

  @override
  String get recoveryCodeSaved => 'Guardado.';

  @override
  String recoveryCodeSaveFailed(String error) {
    return 'No se pudo guardar el archivo: $error';
  }

  @override
  String recoveryCodePrintFailed(String error) {
    return 'No se pudo imprimir: $error';
  }

  @override
  String get recoveryCodeWarning =>
      'Mantenlo en privado: cualquiera con este código puede restablecer esta contraseña. Crear un código nuevo anula este.';

  @override
  String get recoveryCodeSavedCheckbox => 'He guardado este código';

  @override
  String get recoveryCodeContinue => 'Continuar';

  @override
  String get recoveryCodeFileTitle => 'Código de recuperación de Invoiso';

  @override
  String recoveryCodeFileUsername(String name) {
    return 'Usuario: $name';
  }

  @override
  String recoveryCodeFileCode(String code) {
    return 'Código: $code';
  }

  @override
  String recoveryCodeFileCreated(String date) {
    return 'Creado: $date';
  }

  @override
  String get recoveryCodeFileHowTo =>
      '¿Olvidaste tu contraseña? En la pantalla de inicio de sesión pulsa \"¿Olvidaste tu contraseña?\" y usa este código.';

  @override
  String get recoveryCodeFilePrivate =>
      'Mantenlo en privado: cualquiera con este código puede restablecer esta contraseña.';

  @override
  String get userMgmtRecoveryCodeButton => 'Código de recuperación';

  @override
  String get userMgmtNewRecoveryCodeTitle =>
      '¿Crear un código de recuperación nuevo?';

  @override
  String get userMgmtNewRecoveryCodeBody =>
      'Ya tienes un código de recuperación. Uno nuevo anula el anterior.';

  @override
  String get userMgmtNewRecoveryCodeConfirm => 'Crear código nuevo';

  @override
  String invoiceMgmtRestoreSourceCancelledDeliveryNote(String number) {
    return 'La nota de entrega #$number se canceló después de enviar esta factura a la papelera. La factura se restaurará, pero la nota de entrega seguirá cancelada y no quedará vinculada a ella.';
  }

  @override
  String invoiceMgmtRestoreSourceDeclinedQuotation(String number) {
    return 'La cotización #$number se rechazó después de enviar esta factura a la papelera. La factura se restaurará, pero la cotización seguirá rechazada y no quedará vinculada a ella.';
  }

  @override
  String get cloudOfflineBanner =>
      'Sin conexión a internet: ahora no se pueden guardar los cambios';

  @override
  String get cloudNotSentMessage =>
      'Sin conexión a internet: no se envió nada. Inténtelo de nuevo cuando vuelva a estar en línea.';

  @override
  String get cloudUnknownOutcomeMessage =>
      'Se perdió la conexión antes de que el servidor respondiera. Si estaba guardando algo, compruebe si se guardó antes de volver a intentarlo.';

  @override
  String cloudImportStoppedMessage(int done, int total) {
    return 'Se importaron $done de $total antes de que se cortara la conexión.';
  }

  @override
  String cloudImportStoppedAtLeastMessage(int done, int total) {
    return 'Se importaron al menos $done de $total antes de que se cortara la conexión.';
  }

  @override
  String get cloudImportAgainMessage =>
      'Importe de nuevo el mismo archivo cuando vuelva a estar en línea: las filas ya importadas aparecen como duplicadas; elija Sobrescribir para que se guarden todos sus datos.';

  @override
  String get cloudImportUnmatchedCustomersMessage =>
      'Los clientes sin correo ni teléfono no se pueden emparejar, así que revise la lista primero.';

  @override
  String get cloudImportUnmatchedSuppliersMessage =>
      'Los proveedores sin GSTIN, teléfono ni correo no se pueden emparejar, así que revise la lista primero.';

  @override
  String get accessibilityMarkupLabel => 'Coste y recargo';

  @override
  String get accessibilityMarkupSubtitle =>
      'Calcula el precio de venta a partir del coste: escribe el % de recargo y se rellena el precio. Nunca se imprime en las facturas.';

  @override
  String get fieldMarkupPercentLabel => 'Recargo %';

  @override
  String get fieldLineCostLabel => 'Coste (sin impuestos)';

  @override
  String get fieldNotOnInvoiceHelper => 'No aparece en la factura';

  @override
  String get accessibilityIdleLogoutLabel => 'Cerrar sesión por inactividad';

  @override
  String get accessibilityIdleLogoutSubtitle =>
      'Cierra la sesión tras este tiempo sin clics, teclas ni desplazamiento. Se pierde lo no guardado. Ninguno = la sesión sigue abierta.';

  @override
  String accessibilityIdleLogoutMinutes(int count) {
    return '$count minutos';
  }

  @override
  String get accessibilityIdleLogoutOneHour => '1 hora';

  @override
  String get backupAutoTitle => 'Copia de seguridad automática';

  @override
  String get backupAutoOff => 'Desactivada';

  @override
  String get backupAutoHourly => 'Cada hora';

  @override
  String get backupAutoDaily => 'Cada día';

  @override
  String get backupAutoWeekly => 'Cada semana';

  @override
  String get backupAutoMonthly => 'Cada mes';

  @override
  String backupAutoDayOfMonth(int day) {
    return 'Día $day';
  }

  @override
  String get backupAutoNote =>
      'Se ejecuta con la aplicación abierta; si se omite una, se le preguntará en el próximo inicio de sesión. Se conservan las 5 más recientes y una de cada uno de los últimos 7 días. Las copias que usted crea nunca se eliminan.';

  @override
  String get backupAutoNoneYet => 'Aún no hay copias automáticas';

  @override
  String backupAutoLast(String date) {
    return 'Última copia automática: $date';
  }

  @override
  String backupAutoFailedMessage(String error) {
    return 'Error en la copia automática: $error';
  }

  @override
  String get backupMissedTitle => 'Copia de seguridad omitida';

  @override
  String get backupFailedTitle => 'Error en la copia de seguridad';

  @override
  String backupMissedBody(String date) {
    return 'La copia automática prevista para $date no se hizo porque esta empresa no estaba abierta en la aplicación en ese momento.';
  }

  @override
  String get backupNowQuestion => '¿Quiere hacer una copia ahora?';

  @override
  String get backupNowButton => 'Hacer copia ahora';
}
