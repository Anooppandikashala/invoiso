// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get appTitle => 'Invoiso';

  @override
  String get actionSave => 'Enregistrer';

  @override
  String get actionCancel => 'Annuler';

  @override
  String get actionSkip => 'Passer';

  @override
  String get actionNext => 'Suivant';

  @override
  String get actionBack => 'Retour';

  @override
  String get actionGetStarted => 'Commencer';

  @override
  String get commonLanguage => 'Langue';

  @override
  String get commonBeta => 'Bêta';

  @override
  String get commonSystemDefault => 'Par défaut du système';

  @override
  String get commonTheme => 'Thème';

  @override
  String get themeLight => 'Clair';

  @override
  String get themeDark => 'Sombre';

  @override
  String get themeSystem => 'Système';

  @override
  String get onboardingStepCompanyTitle => 'Entreprise';

  @override
  String get onboardingStepCompanySubtitle => 'Parlez-nous de votre entreprise';

  @override
  String get onboardingStepInvoiceTitle => 'Paramètres de facturation';

  @override
  String get onboardingStepInvoiceSubtitle =>
      'Configurez le fonctionnement de vos factures';

  @override
  String get onboardingStepPurchaseBillsTitle =>
      'Factures d\'achat et fournisseurs';

  @override
  String get onboardingStepPurchaseBillsSubtitle =>
      'Suivez les factures fournisseurs et les achats de stock (facultatif)';

  @override
  String get onboardingStepAppearanceTitle => 'Apparence de la facture';

  @override
  String get onboardingStepAppearanceSubtitle =>
      'Choisissez un format de page et un modèle';

  @override
  String get onboardingStepDoneTitle => 'Tout est prêt';

  @override
  String get onboardingCompanyNameLabel => 'Nom de l\'entreprise';

  @override
  String get onboardingCountryLabel => 'Pays';

  @override
  String get onboardingLogoLabel => 'Logo de l\'entreprise';

  @override
  String get onboardingCurrencyLabel => 'Devise';

  @override
  String get onboardingDateFormatLabel => 'Format de date';

  @override
  String get onboardingInvoiceStartingNumberLabel =>
      'Numéro de départ des factures';

  @override
  String get onboardingLeadingZerosLabel => 'Zéros initiaux';

  @override
  String get onboardingLeadingZerosSubtitle =>
      'Compléter les numéros de facture sur 8 chiffres (ex. 00000007)';

  @override
  String get onboardingDefaultTaxRateLabel => 'Taux de taxe par défaut (%)';

  @override
  String get onboardingEnablePurchaseBillsSuppliersLabel =>
      'Activer Factures d\'achat et Fournisseurs';

  @override
  String get onboardingEnablePurchaseBillsSuppliersSubtitle =>
      'Ajoute Factures d\'achat et Fournisseurs au menu du tableau de bord. Vous pouvez modifier cela à tout moment dans les Paramètres.';

  @override
  String get onboardingPageSizeLabel => 'Format de page';

  @override
  String get onboardingTemplateLabel => 'Modèle de facture';

  @override
  String get onboardingDoneHeadline => 'Tout est prêt !';

  @override
  String get onboardingDoneBody =>
      'Les informations de votre entreprise, de vos factures et du modèle sont enregistrées. Vous pouvez les modifier à tout moment depuis les Paramètres.';

  @override
  String get splashInitErrorTitle => 'Erreur d\'initialisation';

  @override
  String splashInitErrorMessage(String error) {
    return 'Échec de l\'initialisation de la base de données.\n\n$error';
  }

  @override
  String get actionRetry => 'Réessayer';

  @override
  String loadFailedMessage(String error) {
    return 'Impossible de charger les données : $error';
  }

  @override
  String get splashInitializingMessage => 'Initialisation de l\'application...';

  @override
  String get testGateNoInternetTitle =>
      'Le programme d\'installation de test nécessite un accès internet pour vérifier.';

  @override
  String get testGateExpiredTitle => 'Cette version de test a expiré.';

  @override
  String get testGateNoInternetSubtitle =>
      'Connectez-vous à internet et réessayez.';

  @override
  String testGateExpiredSubtitle(String email) {
    return 'Contactez le support : $email';
  }

  @override
  String get dashboardSessionExpiredMessage =>
      'Session expirée en raison d\'inactivité.';

  @override
  String get dashboardUnknownTabLabel => 'Onglet inconnu';

  @override
  String dashboardInvoiceLayoutTooltip(String layout) {
    return 'Mise en page facture : $layout — appuyez pour info';
  }

  @override
  String get dashboardLayoutNew => 'Nouvelle';

  @override
  String get dashboardLayoutClassic => 'Classique';

  @override
  String get dashboardInvoiceLayoutDialogTitle => 'Mise en page de la facture';

  @override
  String dashboardInvoiceLayoutDialogBody(String layout) {
    return 'Vous utilisez la mise en page $layout de \"Nouvelle facture\". Vous pouvez la changer depuis Paramètres > Accessibilité. Remarque : changer en cours d\'édition annule les modifications non enregistrées de ce formulaire.';
  }

  @override
  String get actionClose => 'Fermer';

  @override
  String get dashboardOpenSettingsAction => 'Ouvrir les paramètres';

  @override
  String get dashboardCollapseSidebarTooltip => 'Réduire la barre latérale';

  @override
  String get dashboardExpandSidebarTooltip => 'Développer la barre latérale';

  @override
  String get navDashboard => 'Tableau de bord';

  @override
  String get navNewInvoice => 'Nouvelle facture';

  @override
  String get navInvoices => 'Factures';

  @override
  String get navServices => 'Services de change d\'espèces';

  @override
  String get navQuotations => 'Devis';

  @override
  String get navReceipts => 'Reçus';

  @override
  String get navCreditNotes => 'Avoirs';

  @override
  String get navDebitNotes => 'Notes de débit';

  @override
  String get navCustomers => 'Clients';

  @override
  String get navProducts => 'Produits';

  @override
  String get navReports => 'Rapports';

  @override
  String get navPurchaseBills => 'Factures d\'achat';

  @override
  String get navSuppliers => 'Fournisseurs';

  @override
  String get navSettings => 'Paramètres';

  @override
  String get navMarketplace => 'Marketplace';

  @override
  String get navNewBadge => 'NOUVEAU';

  @override
  String get dashboardMarketplaceBannerTitle =>
      'Nouveau : la boutique de modèles';

  @override
  String get dashboardMarketplaceBannerSubtitle =>
      'Des modèles de facture professionnels pour votre entreprise, gratuits et premium, prêts à installer.';

  @override
  String get dashboardMarketplaceBannerAction => 'Voir les modèles';

  @override
  String get dashboardRoleAdmin => 'Administrateur';

  @override
  String get dashboardRoleUser => 'Utilisateur';

  @override
  String get dashboardSupportTooltip => 'Support';

  @override
  String get buyMeCoffeeLabel => 'Buy me a coffee';

  @override
  String get supportInvoisoTitle => 'Aidez Invoiso à grandir';

  @override
  String get supportInvoisoMessage =>
      'Si Invoiso vous facilite le travail, envisagez de contribuer à son développement. Chaque contribution nous aide à améliorer le projet et à le garder gratuit pour tous.';

  @override
  String get supportCoffeeHint => 'Paiement par carte, tous pays';

  @override
  String get supportGithubLabel => 'Sponsoriser sur GitHub';

  @override
  String get supportGithubHint => 'Compte GitHub nécessaire';

  @override
  String get supportUpiLabel => 'Contribuer via UPI';

  @override
  String get supportUpiHint => 'Inde, toute application UPI';

  @override
  String get supportLinkFailedMessage =>
      'Impossible d\'ouvrir le navigateur. Copiez ce lien et ouvrez-le vous-même :';

  @override
  String get dashboardLogoutTooltip => 'Déconnexion';

  @override
  String get dashboardTestBuildBadge => 'VERSION TEST';

  @override
  String get dashboardTestBadgeShort => 'TEST';

  @override
  String get dashboardKeyboardShortcutsTitle => 'Raccourcis clavier';

  @override
  String get dashboardShortcutsBannerTitle => 'Nouveau : raccourcis clavier';

  @override
  String get dashboardShortcutsBannerSubtitle =>
      'Ctrl+Q pour une nouvelle facture, Ctrl+S pour enregistrer, et plus encore.';

  @override
  String get dashboardPurchaseBannerTitle =>
      'Nouveau : Factures d\'achat et Fournisseurs';

  @override
  String get dashboardPurchaseBannerSubtitle =>
      'Enregistrez les factures fournisseurs, mettez à jour le stock automatiquement et suivez ce que vous devez à chaque fournisseur.';

  @override
  String get dashboardPurchaseBannerAction => 'Activer';

  @override
  String get dashboardViewAllAction => 'Tout voir';

  @override
  String get dashboardLayoutBannerTitle =>
      'Nouveau : plusieurs mises en page du tableau de bord';

  @override
  String get dashboardLayoutBannerSubtitle =>
      'Basculez entre Par défaut, Classique, Bento et Flux simple avec l\'icône de grille en haut à droite.';

  @override
  String get actionGotIt => 'Compris';

  @override
  String get dashboardThemeBannerTitle => 'Nouveau : mode sombre';

  @override
  String get dashboardThemeBannerSubtitle =>
      'Nous continuons à l\'améliorer — activez-le depuis Paramètres > Infos entreprise et dites-nous ce qui semble à revoir.';

  @override
  String dashboardSupportBannerTitle(String count) {
    return 'Vous avez créé $count factures !';
  }

  @override
  String get dashboardSupportBannerReviewSubtitle =>
      'Vous appréciez Invoiso ? Un avis rapide aide beaucoup.';

  @override
  String get dashboardSupportBannerSupportSubtitle =>
      'Il semble qu\'Invoiso fasse partie de votre quotidien. Si l\'application vous a été utile, envisagez de soutenir le projet — quand vous le souhaitez.';

  @override
  String get dashboardReviewAction => 'Avis';

  @override
  String get dashboardSupportAction => 'Contribuer';

  @override
  String get dashboardOverviewTitle => 'Aperçu du tableau de bord';

  @override
  String get actionRefresh => 'Actualiser';

  @override
  String get helpSearchTooltip => 'Search Help & Settings';

  @override
  String dashboardOutOfStockCountLabel(int count) {
    return '$count en rupture de stock';
  }

  @override
  String get dashboardRevenueCollectedLabel => 'Revenus encaissés';

  @override
  String get dashboardOutstandingLabel => 'En attente';

  @override
  String dashboardOverdueCountLabel(int count) {
    return '$count en retard';
  }

  @override
  String get dashboardRecentInvoicesTitle => 'Documents récents';

  @override
  String get dashboardLastFiveInvoicesLabel => '5 derniers documents';

  @override
  String get dashboardColDocumentNo => 'N° de document';

  @override
  String get dashboardColType => 'Type';

  @override
  String get dashboardNoInvoicesYetTitle => 'Aucune facture pour l\'instant';

  @override
  String get dashboardNoInvoicesYetSubtitle =>
      'Créez votre première facture pour la voir ici';

  @override
  String get actionView => 'Voir';

  @override
  String get actionEdit => 'Modifier';

  @override
  String get actionDuplicate => 'Dupliquer';

  @override
  String get actionPdfPreview => 'Aperçu PDF';

  @override
  String get actionDownloadPdf => 'Télécharger le PDF';

  @override
  String get actionPrint => 'Imprimer';

  @override
  String get actionPayment => 'Paiement';

  @override
  String get actionDelete => 'Supprimer';

  @override
  String get actionRecordPayment => 'Enregistrer un paiement';

  @override
  String dashboardDueDateLabel(String date) {
    return 'Échéance : $date';
  }

  @override
  String get labelInvoice => 'Facture';

  @override
  String get labelQuotation => 'Devis';

  @override
  String get labelReceipt => 'Reçu';

  @override
  String get labelDeliveryNote => 'Bon de livraison';

  @override
  String get deliveryNoteAgainstInvoiceLabel => 'Sur facture n°';

  @override
  String get deliveryNoteTitleChallanLabel => 'Bon de livraison (challan)';

  @override
  String get createInvoiceDeliveryNoteTitleLabel => 'Titre du bon de livraison';

  @override
  String get invoiceSettingsDefaultDeliveryNoteTitleLabel =>
      'Titre par défaut du bon de livraison';

  @override
  String get invoiceSettingsDeliveryNoteLayoutLabel =>
      'Mise en page du bon de livraison';

  @override
  String get deliveryNoteLayoutSameAsInvoice => 'Comme la facture (avec prix)';

  @override
  String get deliveryNoteLayoutSimpleChallan =>
      'Bon de livraison simple (avec valeurs, GST)';

  @override
  String get deliveryNoteLayoutChallanNoPrices =>
      'Bon de livraison simple (sans prix)';

  @override
  String get navDeliveryNotes => 'Bons de livraison';

  @override
  String get deliveryNoteStatusOpen => 'Ouvert';

  @override
  String get deliveryNoteStatusDelivered => 'Livré';

  @override
  String get deliveryNoteStatusCancelled => 'Annulé';

  @override
  String get deliveryNoteStatusInvoiced => 'Facturé';

  @override
  String get deliveryNoteMarkDeliveredAction => 'Marquer comme livré';

  @override
  String get deliveryNoteCancelAction => 'Annuler le bon de livraison';

  @override
  String get deliveryNoteHideCancelledLabel =>
      'Masquer les bons de livraison annulés';

  @override
  String deliveryNoteCancelConfirmBody(String number) {
    return 'Annuler le bon de livraison n°$number ? Action irréversible. Le stock ne change pas.';
  }

  @override
  String deliveryNoteRestoreBlocked(String number) {
    return 'Le bon de livraison n°$number reste dans la corbeille : sa facture est annulée ou dans la corbeille, ou a déjà un autre bon de livraison actif.';
  }

  @override
  String get deliveryNoteCreateAction => 'Créer un bon de livraison';

  @override
  String deliveryNoteBadge(String number) {
    return 'BL n°$number';
  }

  @override
  String deliveryNoteBlocksInvoiceMessage(String invoice, String note) {
    return 'La facture n°$invoice a le bon de livraison n°$note. Annulez d’abord le bon de livraison.';
  }

  @override
  String deliveryNoteAlreadyExists(String invoice, String note) {
    return 'La facture n°$invoice a déjà le bon de livraison n°$note.';
  }

  @override
  String dashboardWelcomeBackMessage(String username) {
    return 'Bon retour, $username';
  }

  @override
  String get dashboardBusinessGlanceSubtitle =>
      'Voici un aperçu de votre activité';

  @override
  String get dashboardDueSoonTitle => 'Échéance proche';

  @override
  String dashboardInvoiceCountLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count factures',
      one: '1 facture',
    );
    return '$_temp0';
  }

  @override
  String get dashboardTodayTomorrowLabel => 'Aujourd\'hui et demain';

  @override
  String get dashboardDueTodayBadge => 'Échéance aujourd\'hui';

  @override
  String get dashboardDueTomorrowBadge => 'Échéance demain';

  @override
  String get dashboardOverdueSectionTitle => 'En retard';

  @override
  String get dashboardOldestFirstLabel => 'Plus anciennes d\'abord';

  @override
  String dashboardDaysOverdueLabel(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days jours de retard',
      one: '1 jour de retard',
    );
    return '$_temp0';
  }

  @override
  String get dashboardNewStockQuantityLabel => 'Nouvelle quantité en stock';

  @override
  String get actionUpdate => 'Mettre à jour';

  @override
  String get labelService => 'Service';

  @override
  String get labelProduct => 'Produit';

  @override
  String dashboardStockLabel(num count) {
    return 'Stock : $count';
  }

  @override
  String get actionUpdateStock => 'Mettre à jour le stock';

  @override
  String get paymentStatusPaid => 'Payée';

  @override
  String get paymentStatusPartial => 'Partielle';

  @override
  String get paymentStatusUnpaid => 'Impayée';

  @override
  String get dashboardDuplicateInvoiceTitle => 'Dupliquer la facture';

  @override
  String dashboardDuplicateInvoiceBody(String number, String customerName) {
    return 'Créer une copie de la facture n°$number\n($customerName) en tant que :';
  }

  @override
  String get dashboardDeleteInvoiceTitle => 'Supprimer la facture';

  @override
  String dashboardDeleteInvoiceBody(String number) {
    return 'Êtes-vous sûr de vouloir supprimer la facture n°$number ? Cette action est irréversible.';
  }

  @override
  String get dashboardLayoutTooltip => 'Mise en page du tableau de bord';

  @override
  String get dashboardLayoutDefaultTitle => 'Par défaut';

  @override
  String get dashboardLayoutDefaultSubtitle => 'Mise en page d\'origine';

  @override
  String get dashboardLayoutClassicSubtitle => 'Graphiques + grille KPI';

  @override
  String get dashboardLayoutBentoTitle => 'Bento';

  @override
  String get dashboardLayoutBentoSubtitle =>
      'Graphique principal + grille de cartes';

  @override
  String get dashboardLayoutSimpleTitle => 'Flux simple';

  @override
  String get dashboardLayoutSimpleSubtitle => 'Vue en liste épurée';

  @override
  String get dashboardTotalInvoicesLabel => 'Total des factures';

  @override
  String get dashboardRevenueLast6MonthsTitle => 'Revenus — 6 derniers mois';

  @override
  String get dashboardNoPaymentDataYetLabel =>
      'Aucune donnée de paiement pour l\'instant';

  @override
  String get dashboardFinancialOverviewTitle => 'Aperçu financier';

  @override
  String get dashboardCollectedLabel => 'Encaissé';

  @override
  String dashboardInvoiceCountOverdueLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count factures en retard',
      one: '1 facture en retard',
    );
    return '$_temp0';
  }

  @override
  String dashboardLastNLabel(int n) {
    return '$n dernières';
  }

  @override
  String get labelCustomer => 'Client';

  @override
  String get labelAmount => 'Montant';

  @override
  String get dashboardZeroLeftLabel => '0 restant';

  @override
  String get labelStock => 'Stock';

  @override
  String get actionPay => 'Payer';

  @override
  String get dashboardQuickActionsTitle => 'Actions rapides';

  @override
  String get dashboardPdfActionsTooltip => 'Actions PDF';

  @override
  String get dashboardActionsTooltip => 'Actions';

  @override
  String get dashboardTopCustomersTitle => 'Meilleurs clients';

  @override
  String get dashboardTopProductsTitle => 'Meilleurs produits';

  @override
  String dashboardUnitsLabel(String qty) {
    return '$qty unités';
  }

  @override
  String get dashboardBetaBadge => 'BÊTA';

  @override
  String get dashboardOutOfStockSectionTitle => 'Rupture de stock';

  @override
  String dashboardItemCountLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count articles',
      one: '1 article',
    );
    return '$_temp0';
  }

  @override
  String get dashboardTapToRestockLabel => 'Appuyez pour réapprovisionner';

  @override
  String get createInvoiceUnsavedChangesTitle =>
      'Modifications non enregistrées';

  @override
  String get createInvoiceUnsavedChangesMessage =>
      'Vous avez des modifications non enregistrées dans cette facture. Les enregistrer avant de quitter ?';

  @override
  String get createInvoiceKeepEditingButton => 'Continuer la modification';

  @override
  String get actionDiscard => 'Abandonner';

  @override
  String createInvoiceErrorLoadingDataMessage(String e) {
    return 'Erreur de chargement des données : $e';
  }

  @override
  String get createInvoiceInsufficientStockTitle => 'Stock insuffisant';

  @override
  String createInvoiceInsufficientStockMessage(num stock, double qty) {
    return 'Seulement $stock unité(s) disponible(s). Ajouter $qty quand même ?';
  }

  @override
  String get createInvoiceAddAnywayButton => 'Ajouter quand même';

  @override
  String get createInvoiceOutOfStockTitle => 'Rupture de stock';

  @override
  String createInvoiceOutOfStockMessage(String name) {
    return '$name est en rupture de stock. Ajouter quand même ?';
  }

  @override
  String get createInvoiceUnlimitedStockLabel => 'Stock illimité';

  @override
  String createInvoiceAvailableStockLabel(num stock) {
    return 'Stock disponible : $stock';
  }

  @override
  String get fieldDiscountLabel => 'Remise';

  @override
  String get fieldUnitPriceOverrideLabel => 'Prix unitaire (remplacer)';

  @override
  String get fieldExtraCostLabel => 'Coût supplémentaire (facultatif)';

  @override
  String get fieldInsertAtPositionLabel => 'Insérer à la position';

  @override
  String get actionAdd => 'Ajouter';

  @override
  String get createInvoiceProductAlreadyAddedMessage =>
      'Ce produit a déjà été ajouté';

  @override
  String get createInvoiceCustomerNameRequiredMessage =>
      'Veuillez indiquer le nom du client';

  @override
  String get createInvoiceAtLeastOneItemRequiredMessage =>
      'Veuillez ajouter au moins un article';

  @override
  String createInvoiceCreatedSuccessMessage(String invoiceTypeLabel) {
    return '$invoiceTypeLabel créé(e) avec succès !';
  }

  @override
  String createInvoiceErrorCreatingMessage(String e) {
    return 'Erreur lors de la création de la facture : $e';
  }

  @override
  String get createInvoiceEditItemTitle => 'Modifier l\'article';

  @override
  String get createInvoiceCustomItemTitle => 'Article personnalisé';

  @override
  String get fieldItemNameLabel => 'Nom de l\'article';

  @override
  String get fieldAliasForPdfLabel => 'Alias (pour le PDF)';

  @override
  String get fieldUnitPriceLabel => 'Prix unitaire';

  @override
  String get fieldRateLabel => 'Taux';

  @override
  String get fieldTaxRateLabel => 'Taux de taxe (%)';

  @override
  String get fieldPriceIncludesTaxLabel => 'Le prix inclut la taxe';

  @override
  String get createInvoicePhoneAlreadyInUseTitle =>
      'Numéro de téléphone déjà utilisé';

  @override
  String createInvoicePhoneAlreadyInUseMessage(String ownerName) {
    return 'Ce numéro de téléphone appartient à « $ownerName ».\n\nImpossible d\'enregistrer ce client avec un numéro de téléphone appartenant déjà à quelqu\'un d\'autre.';
  }

  @override
  String get actionOk => 'OK';

  @override
  String get createInvoiceCustomerNameRequiredBeforeSavingMessage =>
      'Veuillez saisir un nom de client avant d\'enregistrer';

  @override
  String get createInvoicePhoneChangedTitle => 'Numéro de téléphone modifié';

  @override
  String createInvoicePhoneChangedMessage(String name) {
    return 'Le numéro de téléphone de « $name » a été modifié.\n\nMettre à jour sa fiche existante, ou enregistrer ces informations comme nouveau client ?';
  }

  @override
  String get createInvoiceSaveAsNewButton => 'Enregistrer comme nouveau';

  @override
  String get createInvoiceUpdateExistingButton => 'Mettre à jour l\'existant';

  @override
  String createInvoiceCustomerUpdatedMessage(String name) {
    return '$name mis à jour dans la liste des clients';
  }

  @override
  String get createInvoiceCustomerAlreadyExistsTitle => 'Le client existe déjà';

  @override
  String createInvoiceCustomerAlreadyExistsMessage(String name) {
    return '« $name » est déjà enregistré avec ce numéro de téléphone.\n\nUtiliser ses informations existantes, ou mettre à jour sa fiche avec les informations actuelles ?';
  }

  @override
  String get createInvoiceUseExistingButton => 'Utiliser l\'existant';

  @override
  String createInvoiceUsingExistingCustomerMessage(String name) {
    return 'Utilisation du client existant « $name »';
  }

  @override
  String createInvoiceCustomerSavedMessage(String name) {
    return '$name enregistré dans la liste des clients';
  }

  @override
  String get createInvoiceCustomerRecordGoneMessage =>
      'La fiche client n\'existe plus';

  @override
  String get createInvoiceCustomerRefreshedMessage =>
      'Informations du client actualisées';

  @override
  String get fieldLabelLabel => 'Libellé';

  @override
  String get hintLabelExample => 'ex. Livraison';

  @override
  String get tooltipRemove => 'Supprimer';

  @override
  String get createInvoiceAddRowButton => 'Ajouter une ligne';

  @override
  String get fieldDiscountPerUnitLabel => 'Remise par unité';

  @override
  String get createInvoiceDiscountPerUnitFormulaOn => '(prix − remise) × qté';

  @override
  String get createInvoiceDiscountPerUnitFormulaOff => '(prix × qté) − remise';

  @override
  String get createInvoicePrevBalanceShortLabel => 'Solde préc.';

  @override
  String get createInvoicePreviousBalanceDueLabel => 'Solde précédent dû';

  @override
  String get createInvoicePaymentSectionLabel => 'Paiement';

  @override
  String get createInvoiceBalanceDueLabel => 'Solde dû';

  @override
  String createInvoicePaymentNotRecordedMessage(String error) {
    return 'Facture enregistrée, mais le paiement n\'a pas été enregistré : $error. Ajoutez-le depuis la liste des factures.';
  }

  @override
  String createInvoiceSavedEarlierMessage(String number) {
    return '$number a déjà été enregistrée lors de votre essai précédent (la connexion a été coupée avant la réponse). Les modifications faites ensuite n\'ont pas été enregistrées : modifiez-la pour les ajouter.';
  }

  @override
  String get createInvoiceDueShortLabel => 'Dû';

  @override
  String get createInvoiceTotalDueLabel => 'Total dû';

  @override
  String createInvoiceUpdatedSuccessMessage(String invoiceTypeLabel) {
    return '$invoiceTypeLabel mis(e) à jour avec succès !';
  }

  @override
  String createInvoiceTotalBelowPaidMessage(String paid) {
    return 'Le nouveau total est inférieur aux $paid déjà payés. Supprimez d\'abord des paiements dans Appliquer un paiement, ou gardez un total égal ou supérieur à ce montant.';
  }

  @override
  String createInvoiceErrorUpdatingMessage(String e) {
    return 'Erreur lors de la mise à jour de la facture : $e';
  }

  @override
  String createInvoiceCreatedHeadline(String invoiceTypeLabel) {
    return '$invoiceTypeLabel créé(e) avec succès !';
  }

  @override
  String createInvoiceIdLabel(String invoiceTypeLabel, String invoiceNumber) {
    return 'N° de $invoiceTypeLabel : $invoiceNumber';
  }

  @override
  String get createInvoiceViewDetailsLabel => 'Voir les détails';

  @override
  String get createInvoicePreviewPdfLabel => 'Aperçu du PDF';

  @override
  String get createInvoicePreviewPdfTooltip =>
      'Aperçu du PDF (Raccourci : Ctrl+o)';

  @override
  String get createInvoicePrintPdfLabel => 'Imprimer le PDF';

  @override
  String get createInvoicePrintPdfTooltip =>
      'Imprimer le PDF (Raccourci : Ctrl+p)';

  @override
  String get actionDismiss => 'Fermer';

  @override
  String get createInvoiceCreateNewInvoiceButton =>
      'Créer une nouvelle facture (Raccourci : Ctrl+q)';

  @override
  String createInvoiceAppBarTitle(String invoiceTypeLabel) {
    return 'Créer un(e) nouveau/nouvelle $invoiceTypeLabel';
  }

  @override
  String get commonLoadingDataMessage => 'Chargement des données…';

  @override
  String get createInvoiceAddItemBeforeCreatingMessage =>
      'Ajoutez au moins un article avant de créer la facture.';

  @override
  String createInvoiceCreatedTitleShort(String invoiceTypeLabel) {
    return '$invoiceTypeLabel créé(e)';
  }

  @override
  String createInvoiceEditTitle(String invoiceTypeLabel) {
    return 'Modifier $invoiceTypeLabel';
  }

  @override
  String createInvoiceDuplicateAsTitle(String invoiceTypeLabel) {
    return 'Dupliquer en tant que $invoiceTypeLabel';
  }

  @override
  String get createInvoiceNewShortLabel => 'Nouveau';

  @override
  String get createInvoiceNewInvoiceShortcutLabel =>
      'Nouvelle facture (Raccourci : Ctrl+q)';

  @override
  String get createInvoiceSavingEllipsisLabel => 'Enregistrement…';

  @override
  String get createInvoiceSaveCustomerLabel => 'Enregistrer le client';

  @override
  String get createInvoiceSelectExistingCustomerButton =>
      'Sélectionner parmi les existants';

  @override
  String get createInvoiceRefreshCustomerTooltip =>
      'Actualiser depuis le client enregistré';

  @override
  String get createInvoiceClearCustomerTooltip =>
      'Effacer la sélection du client';

  @override
  String get fieldCustomerNameRequiredLabel => 'Nom du client *';

  @override
  String get fieldBusinessNameLabel => 'Nom de l\'entreprise';

  @override
  String get fieldPhoneLabel => 'Téléphone';

  @override
  String get fieldGstinVatLabel => 'N° TVA / GSTIN';

  @override
  String get fieldEmailLabel => 'E-mail';

  @override
  String get fieldAddressLabel => 'Adresse';

  @override
  String get tooltipEditInLargerView => 'Modifier en vue agrandie';

  @override
  String get createInvoiceChooseCustomerTitle => 'Choisir un client';

  @override
  String get createInvoiceSearchCustomerLabel => 'Rechercher un client';

  @override
  String get createInvoiceNoCustomersFoundMessage => 'Aucun client trouvé';

  @override
  String createInvoiceDetailsHeading(String invoiceTypeLabel) {
    return 'DÉTAILS DE $invoiceTypeLabel';
  }

  @override
  String get createInvoiceTypeFieldLabel => 'Type de facture';

  @override
  String get createInvoiceTypeLockedHelperText =>
      'Le type ne peut pas être modifié après création';

  @override
  String get createInvoiceOrderDateLabel => 'Date de commande';

  @override
  String get createInvoiceOrderTimeLabel => 'Heure de commande';

  @override
  String get createInvoiceDueDateLabel => 'Date d\'échéance';

  @override
  String get createInvoiceGstTitleLabel => 'Titre GST';

  @override
  String get createInvoiceTaxTitleLabel => 'Titre de la taxe';

  @override
  String get gstTitleTaxInvoiceLabel => 'Facture fiscale';

  @override
  String get gstTitleBillOfSupplyLabel => 'Bordereau de livraison';

  @override
  String get gstTitleInvoiceCumBillLabel => 'Facture-bordereau de livraison';

  @override
  String get gstTitleCashBillLabel => 'Cash Bill';

  @override
  String get gstTitleCreditNoteLabel => 'Note de crédit';

  @override
  String get gstTitleDebitNoteLabel => 'Note de débit';

  @override
  String get gstTitleRevisedInvoiceLabel => 'Facture révisée';

  @override
  String get createInvoiceSearchProductLabel =>
      'Rechercher et ajouter un produit ou service (Ctrl+F)';

  @override
  String get createInvoiceCustomItemButton => 'Article personnalisé (Ctrl+M)';

  @override
  String get createInvoiceNoProductsFoundMessage => 'Aucun produit trouvé';

  @override
  String createInvoiceItemAlreadyInProductListMessage(String name) {
    return '« $name » existe déjà dans la liste des produits';
  }

  @override
  String createInvoiceProductSavedMessage(String name) {
    return '$name enregistré dans la liste des produits';
  }

  @override
  String get createInvoiceSaveToProductListTooltip =>
      'Enregistrer dans la liste des produits';

  @override
  String get tooltipEditItem => 'Modifier l\'article';

  @override
  String get tooltipRemoveItem => 'Supprimer l\'article';

  @override
  String get createInvoiceNoItemsAddedMessage =>
      'Aucun article ajouté pour le moment';

  @override
  String get createInvoiceSearchHintMessage =>
      'Recherchez ci-dessous ou appuyez sur Ctrl+F';

  @override
  String get createInvoiceDiscountFieldLabel => 'Remise sur la facture';

  @override
  String get discountTypeAmountShortLabel => 'Mnt';

  @override
  String get createInvoiceNotesOptionalLabel => 'Notes (facultatif)';

  @override
  String get createInvoiceNotesHint =>
      'Conditions de paiement, mot de remerciement…';

  @override
  String get createInvoiceNotesTitle => 'Notes';

  @override
  String get createInvoicePrivateNotesLabel =>
      'Notes privées (visibles uniquement par vous)';

  @override
  String get createInvoicePrivateNotesHint =>
      'Jamais imprimées sur la facture ou le reçu';

  @override
  String get invoiceDetailsPrivateNotesTitle => 'Notes privées';

  @override
  String get invoiceCsvColumnsDialogTitle => 'Choisir les colonnes du CSV';

  @override
  String get invoiceCsvColumnsSelectAll => 'Tout sélectionner';

  @override
  String get invoiceCsvColumnsPrivateHint =>
      'Visibles uniquement par vous — décochez-les avant de partager le fichier';

  @override
  String get attachmentsTitle => 'Pièces jointes';

  @override
  String get backupPhotosNote =>
      'Les sauvegardes de la base de données incluent les photos des factures. Les exports JSON ne contiennent que les données — pas de photos.';

  @override
  String get pdfSettingsAttachmentLayoutLabel =>
      'Mise en page des photos jointes';

  @override
  String get pdfSettingsAttachmentLayoutGrid => 'Grille';

  @override
  String get pdfSettingsAttachmentLayoutList => 'Liste';

  @override
  String get pdfSettingsAttachmentLayoutHelpText =>
      'Comment les photos client s\'impriment dans la section Pièces jointes. Liste affiche une photo par ligne avec sa légende.';

  @override
  String attachmentsTabCustomer(int count, int limit) {
    return 'Client ($count/$limit)';
  }

  @override
  String attachmentsTabPrivate(int count) {
    return 'Privé ($count)';
  }

  @override
  String get attachmentsCustomerSubtitle =>
      'Affichées sur le PDF de la facture';

  @override
  String get attachmentsPrivateSubtitle =>
      'Visibles uniquement par vous — jamais sur la facture';

  @override
  String get attachmentsEmptyHint =>
      'Aucune photo — appuyez sur + pour en ajouter';

  @override
  String get attachmentsAddTitle => 'Ajouter des photos';

  @override
  String get attachmentsAddAsLabel => 'Ajouter comme';

  @override
  String get attachmentsAddAsCustomer => 'Visible par le client';

  @override
  String get attachmentsAddAsPrivate => 'Privé';

  @override
  String attachmentsCustomerFullHint(int limit) {
    return '$limit/$limit atteint';
  }

  @override
  String get attachmentsTakePhoto => 'Prendre une photo';

  @override
  String get attachmentsChooseGallery => 'Choisir dans la galerie';

  @override
  String get attachmentsChooseFiles => 'Choisir des fichiers';

  @override
  String get attachmentsCaptionHint => 'Ajouter une légende';

  @override
  String get attachmentsMoveToPrivate => 'Déplacer vers Privé';

  @override
  String get attachmentsMoveToCustomer => 'Déplacer vers Client';

  @override
  String get attachmentsMoveLeft => 'Déplacer à gauche';

  @override
  String get attachmentsMoveRight => 'Déplacer à droite';

  @override
  String get attachmentsDeleteTitle => 'Supprimer cette photo ?';

  @override
  String attachmentsLimitReachedMessage(int limit, int skipped) {
    return 'Seulement $limit photos client autorisées — $skipped non ajoutées';
  }

  @override
  String get attachmentsDiscardTitle =>
      'Abandonner les modifications des pièces jointes ?';

  @override
  String get attachmentsDiscardBody =>
      'Les photos ajoutées, supprimées ou modifiées ici seront perdues.';

  @override
  String get attachmentsMissingFile => 'Fichier introuvable';

  @override
  String attachmentsSaveFailedMessage(String error) {
    return 'Impossible d\'enregistrer les pièces jointes : $error';
  }

  @override
  String attachmentsSummary(int publicCount, int privateCount) {
    return '$publicCount client · $privateCount privées';
  }

  @override
  String get attachmentsNone => 'Aucune photo';

  @override
  String get attachmentsManage => 'Gérer';

  @override
  String get attachmentsDone => 'Terminé';

  @override
  String attachmentsMenuLabel(int count) {
    return 'Pièces jointes ($count)';
  }

  @override
  String get createInvoiceHideNumberInPdfLabel =>
      'Masquer le numéro de facture dans le PDF';

  @override
  String get createInvoiceCustomNumberLabel =>
      'Numéro personnalisé (facultatif)';

  @override
  String get createInvoiceCustomNumberHint =>
      'ex. QUO-2026-014 — affiché dans le PDF à la place';

  @override
  String get createInvoiceEnableTaxLabel => 'Activer la taxe';

  @override
  String get createInvoiceGlobalRateTooltip => 'Taux global';

  @override
  String get createInvoicePerItemRateTooltip => 'Taux par article';

  @override
  String get createInvoiceDefaultTaxRateLabel => 'Taux de taxe par défaut';

  @override
  String get createInvoiceTaxRateFromProductMessage =>
      'Taux de taxe de chaque produit';

  @override
  String get createInvoiceInterStateLabel => 'Interstate supply (IGST)';

  @override
  String get createInvoicePaymentUpiAccountLabel => 'Compte UPI de paiement';

  @override
  String get commonNoneLabel => 'Aucun';

  @override
  String get createInvoiceBankAccountLabel => 'Compte bancaire';

  @override
  String get fieldSubtotalLabel => 'Sous-total';

  @override
  String get createInvoiceDiscountColonLabel => 'Remise :';

  @override
  String get fieldTaxLabel => 'Taxe';

  @override
  String get createInvoiceExtraCostFallbackLabel => 'Coût supplémentaire';

  @override
  String createInvoiceDiscountPercentLabel(String toStringAsFixed) {
    return 'Remise sur la facture ($toStringAsFixed%) :';
  }

  @override
  String get createInvoiceInvoiceDiscountColonLabel =>
      'Remise sur la facture :';

  @override
  String get fieldTotalLabel => 'Total';

  @override
  String get createInvoicePreviewLabel => 'Aperçu';

  @override
  String get createInvoicePreviewTooltip => 'Aperçu (Raccourci : Ctrl+o)';

  @override
  String get createInvoiceDownloadLabel => 'Télécharger';

  @override
  String get createInvoicePrintTooltip => 'Imprimer (Raccourci : Ctrl+p)';

  @override
  String get fieldUnitOverrideLabel => 'Unité (remplacer)';

  @override
  String get commonCustomEllipsisLabel => 'Personnalisé…';

  @override
  String get fieldCustomUnitLabel => 'Unité personnalisée';

  @override
  String get invoiceMgmtMoveToTrashTitle => 'Déplacer vers la corbeille';

  @override
  String invoiceMgmtMoveToTrashBody(String number) {
    return 'Déplacer la facture #$number vers la corbeille ?';
  }

  @override
  String get invoiceMgmtMovedToTrashMessage =>
      'Facture déplacée vers la corbeille.';

  @override
  String invoiceMgmtFailedToLoadMessage(String error) {
    return 'Échec du chargement des factures : $error';
  }

  @override
  String invoiceMgmtExportToCsvTitle(String type) {
    return 'Exporter $type au format CSV';
  }

  @override
  String get invoiceMgmtExportAllRecordsLabel =>
      'Exporter tous les enregistrements';

  @override
  String get invoiceMgmtFilterByDateRangeLabel =>
      'Ou filtrer par plage de dates :';

  @override
  String get invoiceMgmtFromDateLabel => 'Date de début';

  @override
  String get invoiceMgmtToDateLabel => 'Date de fin';

  @override
  String get invoiceMgmtDateRangeInvalidMessage =>
      'La date de fin doit être postérieure à la date de début.';

  @override
  String get actionExport => 'Exporter';

  @override
  String invoiceMgmtExportedRecordsMessage(int count, String path) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count enregistrements exportés vers : $path',
      one: '1 enregistrement exporté vers : $path',
    );
    return '$_temp0';
  }

  @override
  String invoiceMgmtExportFailedMessage(String error) {
    return 'Échec de l\'exportation : $error';
  }

  @override
  String invoiceMgmtBulkMoveToTrashBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Déplacer $count factures vers la corbeille ?',
      one: 'Déplacer 1 facture vers la corbeille ?',
    );
    return '$_temp0';
  }

  @override
  String invoiceMgmtBulkMovedToTrashMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count factures déplacées vers la corbeille.',
      one: '1 facture déplacée vers la corbeille.',
    );
    return '$_temp0';
  }

  @override
  String invoiceMgmtBulkDeleteFailedMessage(String error) {
    return 'Échec de la suppression groupée : $error';
  }

  @override
  String invoiceMgmtBulkExportedCsvMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count factures exportées en CSV',
      one: '1 facture exportée en CSV',
    );
    return '$_temp0';
  }

  @override
  String invoiceMgmtCsvExportFailedMessage(String error) {
    return 'Échec de l\'exportation CSV : $error';
  }

  @override
  String get invoiceMgmtDownloadPdfsTitle => 'Télécharger les PDF';

  @override
  String invoiceMgmtSavePdfsPromptMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Comment souhaitez-vous enregistrer $count PDF ?',
      one: 'Comment souhaitez-vous enregistrer 1 PDF ?',
    );
    return '$_temp0';
  }

  @override
  String get invoiceMgmtSaveToFolderLabel => 'Enregistrer dans un dossier';

  @override
  String get invoiceMgmtSaveAsZipLabel => 'Enregistrer en ZIP';

  @override
  String get invoiceMgmtChooseFolderDialogTitle =>
      'Choisir le dossier pour enregistrer les PDF';

  @override
  String get invoiceMgmtSaveZipDialogTitle => 'Enregistrer le fichier ZIP';

  @override
  String get invoiceMgmtCreatingZipLabel => 'Création du ZIP';

  @override
  String get invoiceMgmtGeneratingPdfsLabel => 'Génération des PDF';

  @override
  String invoiceMgmtProcessingPdfsMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Traitement de $count PDF...',
      one: 'Traitement de 1 PDF...',
    );
    return '$_temp0';
  }

  @override
  String invoiceMgmtSavedToMessage(String path) {
    return 'Enregistré dans : $path';
  }

  @override
  String invoiceMgmtPdfExportFailedMessage(String error) {
    return 'Échec de l\'exportation PDF : $error';
  }

  @override
  String get invoiceMgmtDownloadByFilterTitle =>
      'Télécharger les PDF par filtre';

  @override
  String get invoiceMgmtByDateLabel => 'Par date';

  @override
  String get invoiceMgmtByInvoiceNumberLabel => 'Par numéro de facture';

  @override
  String get invoiceMgmtFromInvoiceNumberLabel => 'De la facture n°';

  @override
  String get invoiceMgmtToInvoiceNumberLabel => 'À la facture n°';

  @override
  String get invoiceMgmtCheckCountLabel => 'Vérifier le nombre';

  @override
  String invoiceMgmtInvoicesExceedLimitMessage(int count, int limit) {
    return '$count factures — dépasse la limite de $limit';
  }

  @override
  String invoiceMgmtInvoicesMatchMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count factures correspondent',
      one: '1 facture correspond',
    );
    return '$_temp0';
  }

  @override
  String invoiceMgmtMaxPdfsPerDownloadMessage(int limit) {
    return 'Maximum $limit PDF par téléchargement. Affinez votre filtre.';
  }

  @override
  String get invoiceMgmtNoInvoicesForFilterMessage =>
      'Aucune facture trouvée pour le filtre sélectionné.';

  @override
  String invoiceMgmtFilterExceedsLimitMessage(int count, int limit) {
    return 'Le filtre a renvoyé $count factures — le maximum est $limit.';
  }

  @override
  String get invoiceMgmtFilterInvoicesTitle => 'Filtrer les factures';

  @override
  String get invoiceMgmtHideFullyPaidLabel =>
      'Masquer les factures entièrement payées';

  @override
  String get invoiceMgmtHideDeclinedLabel => 'Masquer les factures refusées';

  @override
  String get invoiceMgmtPaymentStatusLabel => 'Statut de paiement';

  @override
  String get invoiceMgmtDueDateLabel => 'Date d\'échéance';

  @override
  String get invoiceMgmtInvoiceDateRangeLabel => 'Plage de dates de facture';

  @override
  String get invoiceMgmtInvoiceNumberRangeLabel =>
      'Plage de numéros de facture';

  @override
  String get invoiceMgmtFromHashLabel => 'De n°';

  @override
  String get invoiceMgmtToHashLabel => 'À n°';

  @override
  String get actionReset => 'Réinitialiser';

  @override
  String get actionApply => 'Appliquer';

  @override
  String get invoiceMgmtSortByTitle => 'Trier par';

  @override
  String get invoiceMgmtSearchHintMessage =>
      'Rechercher par n° de facture ou nom du client…';

  @override
  String get invoiceMgmtFilterLabel => 'Filtrer';

  @override
  String get invoiceMgmtSortLabel => 'Trier';

  @override
  String invoiceMgmtTotalPageStatusLabel(int total, int page, int totalPages) {
    return 'Total : $total   ·   Page $page/$totalPages';
  }

  @override
  String invoiceMgmtSelectedCountLabel(int count) {
    return '$count sélectionné(s)';
  }

  @override
  String get invoiceMgmtDeselectLabel => 'Désélectionner';

  @override
  String get invoiceMgmtSelectPageLabel => 'Sélectionner la page';

  @override
  String get invoiceMgmtMarkPaidLabel => 'Marquer comme payé';

  @override
  String get invoiceMgmtCsvLabel => 'CSV';

  @override
  String get invoiceMgmtPdfsLabel => 'PDF';

  @override
  String get invoiceMgmtTrashLabel => 'Corbeille';

  @override
  String get actionApplyPayment => 'Appliquer un paiement';

  @override
  String get invoiceMgmtMoreActionsTooltip => 'Plus d\'actions';

  @override
  String get invoiceMgmtColSlNo => 'N°';

  @override
  String get invoiceMgmtColInvoiceCustomer => 'Facture / Client';

  @override
  String get invoiceMgmtColTitle => 'Titre';

  @override
  String get invoiceMgmtColDate => 'Date';

  @override
  String get invoiceMgmtColItems => 'Articles';

  @override
  String get invoiceMgmtColStatus => 'Statut';

  @override
  String get invoiceMgmtColOutstanding => 'Solde dû';

  @override
  String get invoiceMgmtColActions => 'Actions';

  @override
  String get invoiceMgmtRowsPerPageLabel => 'Lignes par page :';

  @override
  String get actionPrevious => 'Précédent';

  @override
  String invoiceMgmtPageOfLabel(int page, int totalPages) {
    return 'Page $page sur $totalPages';
  }

  @override
  String invoiceMgmtNoResultsForQueryMessage(String query) {
    return 'Aucun résultat pour « $query »';
  }

  @override
  String invoiceMgmtNoFilteredTypeFoundMessage(String type) {
    return 'Aucun(e) $type trouvé(e)';
  }

  @override
  String invoiceMgmtCreateFirstTypeMessage(String type) {
    return 'Créez votre premier(ère) $type pour le/la voir ici';
  }

  @override
  String get invoiceMgmtTryAdjustingFiltersMessage =>
      'Essayez d\'ajuster votre recherche ou vos filtres';

  @override
  String get invoiceMgmtDownloadByRangeTooltip =>
      'Télécharger les PDF par date ou plage de factures';

  @override
  String get invoiceMgmtExportAllCsvTooltip => 'Tout exporter en CSV';

  @override
  String get invoiceMgmtDownloadByRangeMenuLabel =>
      'Télécharger les PDF par plage';

  @override
  String invoiceMgmtManagementTitle(String type) {
    return 'Gestion des $type';
  }

  @override
  String invoiceMgmtNewDocumentButton(String type) {
    return 'Créer $type';
  }

  @override
  String get invoiceMgmtConvertToInvoiceAction => 'Convertir en facture';

  @override
  String get invoiceMgmtConvertAgainTitle => 'Convertir à nouveau ?';

  @override
  String invoiceMgmtConvertAgainBody(String number) {
    return 'Le devis $number a déjà été converti en facture. Créer une autre facture à partir de celui-ci ?';
  }

  @override
  String get invoiceMgmtMarkAsSent => 'Marquer comme envoyé';

  @override
  String get invoiceMgmtMarkAsAccepted => 'Marquer comme accepté';

  @override
  String get invoiceMgmtMarkAsDeclined => 'Marquer comme refusé';

  @override
  String get quotationStatusDraft => 'Brouillon';

  @override
  String get quotationStatusSent => 'Envoyé';

  @override
  String get quotationStatusAccepted => 'Accepté';

  @override
  String get quotationStatusDeclined => 'Refusé';

  @override
  String get quotationStatusConverted => 'Convertie';

  @override
  String get invoiceMgmtDeclineInvoiceTitle =>
      'Annuler / invalider cette vente ?';

  @override
  String invoiceMgmtDeclineInvoiceBody(String number) {
    return '#$number sera marquée comme refusée. Elle reste dans la liste mais n\'est plus comptée dans les rapports ni les soldes. Cette action est irréversible.';
  }

  @override
  String invoiceMgmtDeclineHasPaymentsMessage(String number) {
    return 'La facture #$number a des paiements enregistrés. Supprimez-les dans Appliquer un paiement avant de la refuser.';
  }

  @override
  String get invoiceMgmtDeclinedSuccessMessage =>
      'Vente annulée, stock restauré.';

  @override
  String get invoiceStatusDeclinedBadge => 'Refusée';

  @override
  String get createInvoiceConvertTitle => 'Convertir en facture';

  @override
  String createInvoiceConvertedSuccessMessage(String invoiceNumber) {
    return 'Converti en facture n° $invoiceNumber';
  }

  @override
  String get createInvoiceTrashQuotationAction => 'Corbeille';

  @override
  String get createInvoiceQuotationTrashedMessage =>
      'Devis déplacé vers la corbeille';

  @override
  String get invoiceMgmtOverdueBadge => 'En retard';

  @override
  String get invoiceMgmtTodayBadge => 'Aujourd\'hui';

  @override
  String get invoiceMgmtTrashIsEmptyLabel => 'La corbeille est vide';

  @override
  String get actionRestore => 'Restaurer';

  @override
  String get invoiceMgmtPermanentlyDeleteTitle => 'Supprimer définitivement';

  @override
  String invoiceMgmtPermanentlyDeleteBody(String number) {
    return 'Supprimer définitivement la facture #$number ? Cette action est irréversible.';
  }

  @override
  String get invoiceMgmtInvoiceRestoredMessage => 'Facture restaurée.';

  @override
  String get invoiceMgmtAnyDateLabel => 'Toutes';

  @override
  String get invoiceMgmtStatusAllLabel => 'Tous';

  @override
  String get invoiceMgmtDueAllLabel => 'Toutes échéances';

  @override
  String get invoiceMgmtDueTodayLabel => 'Échéance aujourd\'hui';

  @override
  String get invoiceMgmtDueWeekLabel => 'Échéance cette semaine';

  @override
  String get invoiceMgmtDueMonthLabel => 'Échéance ce mois-ci';

  @override
  String get invoiceMgmtSortRecentlyAdded => 'Ajouté récemment';

  @override
  String get invoiceMgmtSortOldestAdded => 'Ajouté le plus anciennement';

  @override
  String get invoiceMgmtSortDateNewest =>
      'Date de facture (plus récent d\'abord)';

  @override
  String get invoiceMgmtSortDateOldest =>
      'Date de facture (plus ancien d\'abord)';

  @override
  String get invoiceMgmtSortCustomerAZ => 'Nom du client (A–Z)';

  @override
  String get invoiceMgmtSortCustomerZA => 'Nom du client (Z–A)';

  @override
  String get invoiceMgmtMarkAsPaidTitle => 'Marquer comme payé';

  @override
  String invoiceMgmtMarkAsPaidBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Marquer $count factures comme entièrement payées ?',
      one: 'Marquer 1 facture comme entièrement payée ?',
    );
    return '$_temp0';
  }

  @override
  String invoiceMgmtAlreadyPaidNoteMessage(int count) {
    return '\n($count déjà payée(s) — sera(seront) ignorée(s))';
  }

  @override
  String get invoiceMgmtAllAlreadyPaidMessage =>
      'Toutes les factures sélectionnées sont déjà entièrement payées.';

  @override
  String invoiceMgmtMarkedAsPaidMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count factures marquées comme payées.',
      one: '1 facture marquée comme payée.',
    );
    return '$_temp0';
  }

  @override
  String invoiceMgmtMarkAsPaidFailedMessage(String error) {
    return 'Échec du marquage comme payé : $error';
  }

  @override
  String get fieldNameLabel => 'Nom';

  @override
  String get customerMgmtEditCustomerTitle => 'Modifier le client';

  @override
  String get customerMgmtViewCustomerTitle => 'Voir le client';

  @override
  String fieldTaxVatNumberLabel(String taxWord) {
    return '$taxWord / Numéro de TVA';
  }

  @override
  String get customerMgmtUpdatedMessage => 'Client mis à jour avec succès !';

  @override
  String fieldRequiredMessage(String field) {
    return 'Veuillez saisir $field';
  }

  @override
  String get customerMgmtConfirmDeleteTitle => 'Confirmer la suppression';

  @override
  String customerMgmtDeleteConfirmBody(String name) {
    return 'Êtes-vous sûr de vouloir supprimer \"$name\" ?';
  }

  @override
  String get customerMgmtDeletedMessage => 'Client supprimé avec succès !';

  @override
  String get customerMgmtSaveSampleCsvDialogTitle =>
      'Enregistrer l\'exemple CSV';

  @override
  String get customerMgmtSampleSavedMessage =>
      'Exemple CSV enregistré avec succès !';

  @override
  String customerMgmtErrorSavingSampleMessage(String error) {
    return 'Erreur lors de l\'enregistrement de l\'exemple : $error';
  }

  @override
  String get customerMgmtImportCsvDialogTitle =>
      'Importer des clients depuis un CSV';

  @override
  String get customerMgmtCsvFormatInstructionMessage =>
      'Votre fichier CSV doit utiliser les en-têtes de colonne suivants (orthographe exacte, ordre indifférent) :';

  @override
  String get customerMgmtCsvColColumnHeader => 'Colonne';

  @override
  String get customerMgmtCsvColRequiredHeader => 'Requis';

  @override
  String get customerMgmtCsvColDescriptionHeader => 'Description';

  @override
  String get commonYesLabel => 'Oui';

  @override
  String get commonNoLabel => 'Non';

  @override
  String get customerMgmtCsvDescName => 'Nom complet du client';

  @override
  String get customerMgmtCsvDescEmail => 'Adresse e-mail';

  @override
  String get customerMgmtCsvDescPhone => 'Numéro de téléphone';

  @override
  String get customerMgmtCsvDescAddress => 'Adresse complète';

  @override
  String get customerMgmtCsvDescBusinessName => 'Nom de l\'entreprise';

  @override
  String get customerMgmtCsvDescTaxNumber => 'Numéro de taxe / TVA / GSTIN';

  @override
  String get customerMgmtCsvDescStateCode =>
      'GST state code, e.g. 33 or 33-Tamil Nadu (used when there is no GSTIN)';

  @override
  String customerMgmtCsvMaxRowsNote(int max) {
    return 'Maximum $max lignes par importation.';
  }

  @override
  String get customerMgmtCsvDuplicatesNote =>
      'Les doublons sont détectés par e-mail ou téléphone. Il vous sera demandé d\'écraser ou d\'ignorer chacun d\'eux.';

  @override
  String get customerMgmtCsvMissingNameNote =>
      'Les lignes sans nom sont ignorées et signalées à la fin.';

  @override
  String get customerMgmtCsvEncodingNote =>
      'Encodage UTF-8 recommandé. Le BOM Excel est géré automatiquement.';

  @override
  String get customerMgmtDownloadSampleCsvButton =>
      'Télécharger l\'exemple CSV';

  @override
  String get customerMgmtChooseFileButton => 'Choisir un fichier';

  @override
  String get customerMgmtSelectCsvDialogTitle =>
      'Sélectionner le CSV des clients';

  @override
  String get customerMgmtCsvEmptyMessage => 'Le fichier CSV est vide.';

  @override
  String get customerMgmtCsvMissingNameColumnMessage =>
      'Colonne requise manquante dans le CSV : \"name\"';

  @override
  String customerMgmtUnknownColumnMessage(String col, String expected) {
    return 'Colonne inconnue \"$col\". Attendu : $expected';
  }

  @override
  String customerMgmtCsvTooManyRowsMessage(int count, int max) {
    return 'Le CSV contient $count lignes. Le maximum est $max. Veuillez diviser le fichier.';
  }

  @override
  String get customerMgmtImportingTitle => 'Importation des clients';

  @override
  String customerMgmtValidatingRowsMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Vérification des doublons et validation de $count lignes...',
      one: 'Vérification des doublons et validation de 1 ligne...',
    );
    return '$_temp0';
  }

  @override
  String customerMgmtRowMissingNameMessage(int n) {
    return 'Ligne $n : nom manquant — ignorée';
  }

  @override
  String customerMgmtRowDuplicateInFileMessage(int n, int first) {
    return 'Row $n: same as row $first in this file — skipped';
  }

  @override
  String customerMgmtCsvReadErrorMessage(String error) {
    return 'Erreur de lecture du CSV : $error';
  }

  @override
  String get customerMgmtImportPreviewTitle => 'Aperçu de l\'importation';

  @override
  String customerMgmtNewCountChip(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nouveaux',
      one: '1 nouveau',
    );
    return '$_temp0';
  }

  @override
  String customerMgmtDuplicatesCountChip(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count doublons',
      one: '1 doublon',
    );
    return '$_temp0';
  }

  @override
  String customerMgmtErrorsCountChip(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count erreurs',
      one: '1 erreur',
    );
    return '$_temp0';
  }

  @override
  String get customerMgmtDuplicatesMatchedLabel =>
      'Doublons (identifiés par e-mail ou téléphone) :';

  @override
  String get customerMgmtOverwriteAllButton => 'Tout écraser';

  @override
  String get customerMgmtSkipAllButton => 'Tout ignorer';

  @override
  String get customerMgmtOverwriteLabel => 'Écraser';

  @override
  String get customerMgmtSkippedRowsLabel => 'Lignes ignorées (erreurs) :';

  @override
  String customerMgmtErrorBulletLabel(String error) {
    return '• $error';
  }

  @override
  String customerMgmtWillImportMessage(int total) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '$total clients seront importés.',
      one: '1 client sera importé.',
    );
    return '$_temp0';
  }

  @override
  String customerMgmtImportCountButton(int total) {
    return 'Importer $total';
  }

  @override
  String get customerMgmtDeleteAllTitle => 'Supprimer tous les clients';

  @override
  String get customerMgmtNoCustomersToDeleteMessage =>
      'Aucun client à supprimer.';

  @override
  String customerMgmtDeleteAllBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Cela supprimera définitivement les $count clients. Les factures existantes ne sont pas affectées. Cette action est irréversible.',
      one:
          'Cela supprimera définitivement le 1 client. Les factures existantes ne sont pas affectées. Cette action est irréversible.',
    );
    return '$_temp0';
  }

  @override
  String get customerMgmtDeleteAllButton => 'Tout supprimer';

  @override
  String get customerMgmtAllDeletedMessage =>
      'Tous les clients ont été supprimés.';

  @override
  String customerMgmtDeleteAllErrorMessage(String error) {
    return 'Erreur lors de la suppression des clients : $error';
  }

  @override
  String get customerMgmtSaveCsvDialogTitle => 'Enregistrer le CSV des clients';

  @override
  String get customerMgmtCsvExportedMessage => 'CSV exporté avec succès !';

  @override
  String customerMgmtCsvExportErrorMessage(String error) {
    return 'Erreur lors de l\'exportation du CSV : $error';
  }

  @override
  String get customerMgmtSavePdfDialogTitle => 'Enregistrer le PDF des clients';

  @override
  String get customerMgmtPdfExportedMessage => 'PDF exporté avec succès !';

  @override
  String customerMgmtPdfExportErrorMessage(String error) {
    return 'Erreur lors de l\'exportation du PDF : $error';
  }

  @override
  String get customerMgmtTotalCustomersLabel => 'Total des clients';

  @override
  String get customerMgmtAllCustomersSubtitle => 'Tous les clients';

  @override
  String get customerMgmtBusinessesLabel => 'Entreprises';

  @override
  String get customerMgmtRegisteredBusinessesSubtitle =>
      'Entreprises enregistrées';

  @override
  String get customerMgmtIndividualsLabel => 'Particuliers';

  @override
  String get customerMgmtIndividualCustomersSubtitle => 'Clients particuliers';

  @override
  String customerMgmtTaxRegisteredLabel(String taxWord) {
    return '$taxWord enregistrés';
  }

  @override
  String customerMgmtWithTaxNumberSubtitle(String taxWord) {
    return 'Avec numéro de $taxWord';
  }

  @override
  String customerMgmtWithoutTaxLabel(String taxWord) {
    return 'Sans $taxWord';
  }

  @override
  String get customerMgmtTitle => 'Gestion des clients';

  @override
  String get customerMgmtSubtitle => 'Gérez vos clients et leurs coordonnées';

  @override
  String get actionImport => 'Importer';

  @override
  String get customerMgmtExportPdfMenuLabel => 'Exporter en PDF';

  @override
  String get customerMgmtNewCustomerButton => 'Nouveau client';

  @override
  String get customerMgmtSortNameAZ => 'Nom A-Z';

  @override
  String get customerMgmtSortNameZA => 'Nom Z-A';

  @override
  String get customerMgmtSortIdOldest => 'ID (plus ancien d\'abord)';

  @override
  String get customerMgmtSortIdNewest => 'ID (plus récent d\'abord)';

  @override
  String get customerMgmtSortOutstandingHighLow => 'Solde dû (décroissant)';

  @override
  String get customerMgmtSortOutstandingLowHigh => 'Solde dû (croissant)';

  @override
  String get customerMgmtWithOutstandingLabel => 'Avec solde dû';

  @override
  String customerMgmtSearchHint(String taxWord) {
    return 'Rechercher des clients par nom, entreprise, téléphone, $taxWord, e-mail…';
  }

  @override
  String customerMgmtAllTaxStatusesLabel(String taxWord) {
    return 'Tous les statuts $taxWord';
  }

  @override
  String customerMgmtTaxRegisteredLowerLabel(String taxWord) {
    return '$taxWord enregistrés';
  }

  @override
  String customerMgmtSortWithLabel(String label) {
    return 'Trier : $label';
  }

  @override
  String get customerMgmtColumnsLabel => 'Colonnes';

  @override
  String customerMgmtTaxVatNoColumnLabel(String taxWord) {
    return '$taxWord / N° TVA';
  }

  @override
  String get customerMgmtHideStatCardsTooltip => 'Masquer les statistiques';

  @override
  String get customerMgmtShowStatCardsTooltip => 'Afficher les statistiques';

  @override
  String customerMgmtTabChipLabel(String label, int count) {
    return '$label ($count)';
  }

  @override
  String get customerMgmtColSlNo => 'N°';

  @override
  String get customerMgmtColNameBusiness => 'NOM / ENTREPRISE';

  @override
  String get customerMgmtColPhone => 'TÉLÉPHONE';

  @override
  String get customerMgmtColEmail => 'E-MAIL';

  @override
  String customerMgmtColTaxVatNo(String taxWord) {
    return '$taxWord / N° TVA';
  }

  @override
  String get customerMgmtColAddress => 'ADRESSE';

  @override
  String get customerMgmtColActions => 'ACTIONS';

  @override
  String get customerMgmtViewStatementTooltip =>
      'Voir le relevé (dans Rapports)';

  @override
  String customerMgmtShowingRangeLabel(int from, int to, int total) {
    return 'Affichage de $from à $to sur $total clients';
  }

  @override
  String get customerMgmtRowsPerPageLabel => 'Lignes par page';

  @override
  String customerMgmtOfTotalPagesLabel(int totalPages) {
    return 'sur $totalPages';
  }

  @override
  String get customerMgmtAddAnotherLabel =>
      'Ajouter un autre après l\'enregistrement';

  @override
  String get customerMgmtSaveCustomerButton => 'Enregistrer le client';

  @override
  String get customerMgmtAddFirstCustomerSubtitle =>
      'Ajoutez votre premier client pour commencer';

  @override
  String get customerMgmtTryAdjustingSearchSubtitle =>
      'Essayez d\'ajuster votre recherche';

  @override
  String customerMgmtLoadErrorMessage(String error) {
    return 'Erreur lors du chargement des clients : $error';
  }

  @override
  String get customerMgmtAddedMessage => 'Client ajouté avec succès !';

  @override
  String customerMgmtSaveErrorMessage(String error) {
    return 'Erreur lors de l\'enregistrement du client : $error';
  }

  @override
  String customerMgmtImportedMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count clients importés avec succès !',
      one: '1 client importé avec succès !',
    );
    return '$_temp0';
  }

  @override
  String customerMgmtImportErrorMessage(String error) {
    return 'Erreur d\'importation : $error';
  }

  @override
  String get taxWordGst => 'TPS';

  @override
  String get taxWordTax => 'Taxe';

  @override
  String get commonMoreLabel => 'Plus';

  @override
  String get productMgmtSellingAtLossTitle => 'Vente à perte';

  @override
  String productMgmtSellingAtLossMessage(String purchase, String sale) {
    return 'Le prix d\'achat ($purchase) est supérieur au prix de vente ($sale). Enregistrer quand même ?';
  }

  @override
  String get actionSaveAnyway => 'Enregistrer quand même';

  @override
  String get productMgmtAdvancedInformationLabel => 'Informations avancées';

  @override
  String get productMgmtStorageLocationLabel => 'Emplacement de stockage';

  @override
  String get productMgmtContainerNumberLabel => 'Numéro de conteneur';

  @override
  String get productMgmtBatchNumberLabel => 'Numéro de lot';

  @override
  String get productMgmtExpiryDateLabel => 'Date d\'expiration';

  @override
  String get productMgmtManufactureDateLabel => 'Date de fabrication';

  @override
  String get productMgmtManufactureNameLabel => 'Manufacturer Name';

  @override
  String get productMgmtSupplierNameLabel => 'Nom du fournisseur';

  @override
  String get productMgmtSkuCodeLabel => 'Code SKU';

  @override
  String get productMgmtNotesLabel => 'Notes';

  @override
  String get productMgmtMrpLabel => 'PVC';

  @override
  String get fieldEnterValidPriceMessage => 'Saisissez un prix valide';

  @override
  String get fieldEnterValidStockMessage => 'Saisissez un stock valide';

  @override
  String get fieldTaxRangeMessage =>
      'La taxe doit être comprise entre 0 et 100';

  @override
  String get productMgmtImportProductsCsvTitle =>
      'Importer des produits depuis un CSV';

  @override
  String get productMgmtCsvDescName => 'Nom du produit';

  @override
  String get productMgmtCsvDescPrice => 'Prix unitaire (numérique)';

  @override
  String get productMgmtCsvDescHsnCode => 'Code HSN / SAC';

  @override
  String get productMgmtCsvDescDescription => 'Description courte';

  @override
  String get productMgmtCsvDescTaxRate => 'Taxe % (0–100), par défaut 0';

  @override
  String get productMgmtCsvDescStock => 'Quantité en stock, par défaut 0';

  @override
  String get productMgmtCsvDescType =>
      '« product » ou « service », par défaut product';

  @override
  String get productMgmtCsvDescDefaultDiscount =>
      'Montant de la remise fixe (devise), par défaut 0';

  @override
  String get productMgmtCsvDescPurchasePrice =>
      'Prix de revient (numérique), par défaut 0';

  @override
  String get productMgmtCsvDescAliasName =>
      'Nom d\'affichage en langue locale pour les PDF';

  @override
  String get productMgmtCsvDescUnit =>
      'Unité de mesure (ex. kg, sac, pcs), par défaut pcs';

  @override
  String get productMgmtCsvDescUnlimitedStock =>
      '1/true pour un stock illimité, par défaut 0';

  @override
  String get productMgmtCsvDescPriceIncludesTax =>
      '1/true si le prix inclut déjà la taxe, par défaut 0';

  @override
  String get productMgmtCsvDescLowStockLimit =>
      'Seuil de stock bas du produit, vide = 10 par défaut';

  @override
  String get productMgmtCsvDescUqc =>
      'GST unit code (UQC), e.g. PCS, KGS; NA for services';

  @override
  String get productMgmtCsvDescGstCategory =>
      '0% tax only: blank = nil-rated, exempt, or non_gst';

  @override
  String get productMgmtCsvDescStorageLocation =>
      'Emplacement d\'entrepôt/étagère';

  @override
  String get productMgmtCsvDescContainerNumber => 'Numéro de conteneur/boîte';

  @override
  String get productMgmtCsvDescBatchNumber => 'Numéro de lot';

  @override
  String get productMgmtCsvDescExpiryDate => 'Date d\'expiration';

  @override
  String get productMgmtCsvDescManufactureDate => 'Date de fabrication';

  @override
  String get productMgmtCsvDescManufactureName => 'Manufacturer name';

  @override
  String get productMgmtCsvDescSupplierName => 'Nom du fournisseur';

  @override
  String get productMgmtCsvDescSkuCode => 'Code SKU';

  @override
  String get productMgmtCsvDescNotes => 'Notes en texte libre';

  @override
  String get productMgmtCsvDescMrp =>
      'Prix de vente maximum conseillé (numérique), vide = aucun';

  @override
  String get productMgmtCsvDuplicateNote =>
      'Les doublons sont détectés par nom de produit (insensible à la casse). Vous serez invité à écraser ou ignorer chacun.';

  @override
  String get productMgmtCsvMissingRequiredNote =>
      'Les lignes sans nom ou prix sont ignorées et signalées.';

  @override
  String get productMgmtSelectCsvDialogTitle =>
      'Sélectionner le CSV des produits';

  @override
  String get productMgmtCsvMissingPriceColumnMessage =>
      'Colonne requise manquante dans le CSV : « price »';

  @override
  String productMgmtRowInvalidPriceMessage(int n, String price) {
    return 'Ligne $n : prix invalide « $price » — ignorée';
  }

  @override
  String productMgmtRowValueTooLargeMessage(
      int n, String column, String value) {
    return 'Ligne $n : $column « $value » trop grand (10 chiffres max.) — ignorée';
  }

  @override
  String get productMgmtImportingTitle => 'Importation des produits';

  @override
  String get productMgmtDuplicatesMatchedByNameLabel =>
      'Doublons (correspondant par nom) :';

  @override
  String productMgmtWillImportMessage(int total) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '$total produits seront importés.',
      one: '1 produit sera importé.',
    );
    return '$_temp0';
  }

  @override
  String get productMgmtNoProductsToDeleteMessage =>
      'Aucun produit à supprimer.';

  @override
  String get productMgmtDeleteAllTitle => 'Supprimer tous les produits';

  @override
  String productMgmtDeleteAllBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Cela supprimera définitivement les $count produits. Les factures existantes ne sont pas affectées. Cette action est irréversible.',
      one:
          'Cela supprimera définitivement le seul produit. Les factures existantes ne sont pas affectées. Cette action est irréversible.',
    );
    return '$_temp0';
  }

  @override
  String get productMgmtAllDeletedMessage =>
      'Tous les produits ont été supprimés.';

  @override
  String productMgmtDeleteAllErrorMessage(String error) {
    return 'Erreur lors de la suppression des produits : $error';
  }

  @override
  String get productMgmtSaveProductsCsvDialogTitle =>
      'Enregistrer le CSV des produits';

  @override
  String get productMgmtExportToPdfTitle => 'Exporter en PDF';

  @override
  String productMgmtExportPdfChoiceMessage(int pageSize, int allCount) {
    return 'Exporter la page actuelle ($pageSize produits) ou tous les $allCount produits ?';
  }

  @override
  String get productMgmtCurrentPageLabel => 'Page actuelle';

  @override
  String get productMgmtAllProductsLabel => 'Tous les produits';

  @override
  String get productMgmtSaveProductsPdfDialogTitle =>
      'Enregistrer le PDF des produits';

  @override
  String get productMgmtTitle => 'Gestion des produits';

  @override
  String get productMgmtSubtitle => 'Gérez vos produits et services';

  @override
  String get productMgmtNewProductButton => 'Nouveau produit';

  @override
  String get productMgmtSearchHint =>
      'Rechercher des produits par nom, alias, HSN/SAC, SKU…';

  @override
  String get productMgmtFilterByStockStatusTooltip =>
      'Filtrer par statut de stock';

  @override
  String get productMgmtAllStockLevelsLabel => 'Tous les niveaux de stock';

  @override
  String get productMgmtLowStockLabel => 'Stock faible';

  @override
  String get productMgmtLowStockTabLabel => 'Stock faible';

  @override
  String get productMgmtOutOfStockLabel => 'Rupture de stock';

  @override
  String get productMgmtOutOfStockTabLabel => 'Rupture de stock';

  @override
  String get productMgmtExpiredLabel => 'Expiré';

  @override
  String get productMgmtSortPriceLowHigh => 'Prix croissant';

  @override
  String get productMgmtSortPriceHighLow => 'Prix décroissant';

  @override
  String get productMgmtSortStockLowHigh => 'Stock croissant';

  @override
  String get productMgmtSortStockHighLow => 'Stock décroissant';

  @override
  String get productMgmtServicesTabLabel => 'Services';

  @override
  String get productMgmtColSlNo => 'N° SÉQ.';

  @override
  String get productMgmtColNameAlias => 'NOM / ALIAS';

  @override
  String get productMgmtColHsnSac => 'HSN / SAC';

  @override
  String get productMgmtColPrice => 'PRIX';

  @override
  String get productMgmtColPurchase => 'ACHAT';

  @override
  String get productMgmtColStock => 'STOCK';

  @override
  String get productMgmtColTaxPercent => 'TAXE %';

  @override
  String get productMgmtColExpiryDate => 'DATE D\'EXPIRATION';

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
    return 'Affichage de $from à $to sur $total produits';
  }

  @override
  String get productMgmtAddFirstProductSubtitle =>
      'Ajoutez votre premier produit pour commencer';

  @override
  String get productMgmtColumnsBannerTitle =>
      'Nouveau : personnalisez les champs produit';

  @override
  String get productMgmtColumnsBannerSubtitle =>
      'Choisissez les champs à afficher pour un catalogue plus simple. Paramètres > Personnaliser les détails du produit.';

  @override
  String get productMgmtConfigureAction => 'Configurer';

  @override
  String get customerMgmtDetailsBannerTitle => 'New: Customize customer fields';

  @override
  String get customerMgmtDetailsBannerSubtitle =>
      'Add shipping address, date of birth, age, gender or your own fields. Settings > Customer Details.';

  @override
  String productMgmtAddNewItemTitle(String type) {
    return 'Ajouter un nouveau $type';
  }

  @override
  String get productMgmtEnterProductDetailsSubtitle =>
      'Saisissez les détails du produit';

  @override
  String get productMgmtSaveProductButton => 'Enregistrer le produit';

  @override
  String get productMgmtAliasNameLabel =>
      'Nom d\'alias (pour le PDF de la facture)';

  @override
  String get productMgmtAliasHelperText =>
      'Nom d\'affichage optionnel en langue locale utilisé uniquement sur les factures PDF.';

  @override
  String get productMgmtDescriptionLabel => 'Description';

  @override
  String get productMgmtHsnSacLabel => 'HSN/SAC';

  @override
  String get productMgmtSalePriceLabel => 'Prix de vente';

  @override
  String get productMgmtPurchasePriceLabel => 'Prix d\'achat';

  @override
  String get productMgmtDefaultDiscountLabel => 'Remise par défaut';

  @override
  String get productMgmtTaxPercentLabel => 'Taxe (%)';

  @override
  String get productMgmtPerItemTaxModeOnlyLabel =>
      'Mode taxe par article uniquement';

  @override
  String get productMgmtSectionGeneral => 'Général';

  @override
  String get productMgmtSectionPricing => 'Tarification';

  @override
  String get productMgmtSectionInventory => 'Inventaire';

  @override
  String get productMgmtUnlimitedStockLabel => 'Stock illimité';

  @override
  String get productMgmtTrackInfiniteStockSubtitle =>
      'Suivre un stock infini pour ce produit';

  @override
  String get productMgmtLowStockLimitLabel => 'Seuil de stock bas';

  @override
  String get productMgmtLowStockLimitHelper =>
      'Apparaît dans Stock bas lorsque le stock est inférieur ou égal à ce nombre. Laissez vide pour la valeur par défaut (10).';

  @override
  String get productMgmtTipEnableCustomFieldsMessage =>
      'Astuce : activez des champs personnalisés depuis Colonnes pour ajouter plus de détails.';

  @override
  String get productMgmtEditProductTitle => 'Modifier le produit';

  @override
  String get productMgmtViewProductTitle => 'Voir le produit';

  @override
  String get productMgmtUpdateProductDetailsSubtitle =>
      'Mettre à jour les détails du produit';

  @override
  String get productMgmtProductDetailsSubtitle => 'Détails du produit';

  @override
  String get productMgmtUpdatedMessage =>
      'Produit/Service mis à jour avec succès !';

  @override
  String get productMgmtDeleteProductButton => 'Supprimer le produit';

  @override
  String get productMgmtSaveChangesButton => 'Enregistrer les modifications';

  @override
  String get fieldUnitLabel => 'Unité';

  @override
  String get productMgmtAddedMessage => 'Produit ajouté avec succès !';

  @override
  String productMgmtAddErrorMessage(String error) {
    return 'Erreur lors de l\'ajout du produit : $error';
  }

  @override
  String productMgmtLoadErrorMessage(String error) {
    return 'Erreur lors du chargement des produits : $error';
  }

  @override
  String get productMgmtDeletedMessage => 'Produit supprimé avec succès !';

  @override
  String productMgmtImportedMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count produits importés avec succès !',
      one: '1 produit importé avec succès !',
    );
    return '$_temp0';
  }

  @override
  String get productMgmtTotalItemsSubtitle => 'Total des articles';

  @override
  String get productMgmtTangibleProductsSubtitle => 'Produits tangibles';

  @override
  String get productMgmtNonTangibleServicesSubtitle => 'Services intangibles';

  @override
  String get productMgmtNeedAttentionSubtitle => 'Nécessite une attention';

  @override
  String get productMgmtProductNameLabel => 'Nom du produit';

  @override
  String get productMgmtPriceLabel => 'Prix';

  @override
  String get actionClear => 'Effacer';

  @override
  String get reportsAboutConversionRateTitle =>
      'À propos du taux de conversion';

  @override
  String reportsAgedReceivablesTitle(int count) {
    return 'Créances échues ($count)';
  }

  @override
  String get reportsAllCurrenciesLabel => 'Toutes les devises';

  @override
  String get reportsArAgingSummaryTitle => 'Résumé des créances par ancienneté';

  @override
  String get reportsAvgInvoiceValueLabel => 'Valeur moyenne des factures';

  @override
  String get reportsBalanceColumnLabel => 'Solde';

  @override
  String get reportsBilledLabel => 'Facturé';

  @override
  String get reportsBucket0to30Label => '0 à 30 jours';

  @override
  String get reportsBucket31to60Label => '31 à 60 jours';

  @override
  String get reportsBucket61to90Label => '61 à 90 jours';

  @override
  String get reportsBucket90PlusLabel => '90+ jours';

  @override
  String get reportsBucketLabel => 'Catégorie';

  @override
  String get reportsClosingLabel => 'Solde de clôture';

  @override
  String get reportsCogsColumnLabel => 'COGS';

  @override
  String get reportsConversionRateExplanationBody =>
      'Taux de conversion = Factures créées ÷ Devis émis × 100.\nUn taux supérieur à 100 % signifie que plus de factures que de devis ont été émis pendant la période sélectionnée (courant lorsque les factures sont créées directement sans devis préalable).\n\nRemarque : il s\'agit d\'un ratio au niveau de la période, pas d\'un suivi individuel devis-vers-facture.';

  @override
  String get reportsConversionRateLabel => 'Taux de conversion';

  @override
  String get reportsCreditColumnLabel => 'Crédit';

  @override
  String get reportsCurrencySectionLabel => 'DEVISE';

  @override
  String get reportsCurrentBucketLabel => 'En cours';

  @override
  String reportsCurrentSelectedCurrencyLabel(String currency) {
    return 'Devise actuellement sélectionnée ($currency)';
  }

  @override
  String get reportsCustomRangeLabel => 'Plage personnalisée';

  @override
  String get reportsDailySalesProfitTitle => 'Ventes et bénéfices quotidiens';

  @override
  String reportsDaysCountLabel(int d) {
    return '$d jours';
  }

  @override
  String get reportsDaysOverdueLabel => 'Jours de retard';

  @override
  String get reportsDebitColumnLabel => 'Débit';

  @override
  String get reportsDiscountGivenColumnLabel => 'Remise accordée';

  @override
  String get reportsExportCsvLabel => 'Exporter en CSV';

  @override
  String reportsFilteredToDateLabel(String date) {
    return 'Filtré au $date';
  }

  @override
  String reportsInvoiceCountInPeriodLabel(int count, String scope) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString factures sur la période · $scope',
      one: '1 facture sur la période · $scope',
    );
    return '$_temp0';
  }

  @override
  String get reportsInvoiceIdLabel => 'N° de facture';

  @override
  String get reportsInvoicedLabel => 'Facturé';

  @override
  String get reportsInvoicesColumnLabel => 'Factures';

  @override
  String get reportsInvoicesInPeriodLabel => 'Factures sur la période';

  @override
  String reportsLabelWithCountLabel(String label, int count) {
    return '$label ($count)';
  }

  @override
  String get reportsMarginColumnLabel => 'Marge';

  @override
  String get reportsMaxRangeOneYearMessage =>
      'La plage maximale est de 1 an. La date de fin a été limitée.';

  @override
  String get reportsMaxRangeThirtyOneDaysMessage =>
      'La plage maximale est de 31 jours. La date de fin a été limitée.';

  @override
  String reportsMissingCostBannerMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count articles vendus durant cette période n\'ont pas de prix d\'achat défini — le profit/la marge est sous-évalué pour ces articles jusqu\'à l\'ajout d\'un prix d\'achat au produit.',
      one:
          '1 article vendu durant cette période n\'a pas de prix d\'achat défini — le profit/la marge est sous-évalué pour cet article jusqu\'à l\'ajout d\'un prix d\'achat au produit.',
    );
    return '$_temp0';
  }

  @override
  String get reportsMonthYearLabel => 'Mois et année';

  @override
  String get reportsMonthlyRevenueTrendTitle => 'Tendance des revenus mensuels';

  @override
  String get reportsMonthlyBreakdownTitle => 'Répartition mensuelle';

  @override
  String get reportsMonthColumnLabel => 'Mois';

  @override
  String get reportsTotalRowLabel => 'Total';

  @override
  String get reportsNavDailyReportLabel => 'Rapport quotidien';

  @override
  String get reportsNavWrittenOffLabel => 'Pertes';

  @override
  String get reportsWrittenOffHint =>
      'Créances irrécouvrables / soldes perdus, par date de passage en perte. Non comptés comme encaissés.';

  @override
  String get reportsWrittenOffEmptyMessage => 'Aucune perte sur cette période';

  @override
  String get reportsWrittenOffDateLabel => 'Passé en perte le';

  @override
  String get reportsNavCollectionsLabel => 'Encaissements';

  @override
  String get reportsCollectionsTitle => 'Argent reçu par jour';

  @override
  String get reportsCollectionsHint =>
      'Les paiements comptent le jour où ils sont reçus, même pour des factures plus anciennes. Touchez un jour pour voir ses paiements.';

  @override
  String get reportsCollectionsReceivedLabel => 'Reçu';

  @override
  String get reportsCollectionsRefundsLabel => 'Remboursements';

  @override
  String get reportsCollectionsNetLabel => 'Net reçu';

  @override
  String get reportsCollectionsEmptyMessage =>
      'Aucun paiement reçu sur cette période';

  @override
  String reportsCollectionsBillDateLabel(String date) {
    return 'Facture $date';
  }

  @override
  String get reportsNavInventoryLabel => 'Inventory';

  @override
  String get reportsNavInvoiceStatusLabel => 'Statut des factures';

  @override
  String get reportsNavReceivablesLabel => 'Créances';

  @override
  String get reportsNavRevenueLabel => 'Revenus';

  @override
  String get reportsNavTaxLabel => 'Taxe';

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
      'Aucune donnée client pour cette période';

  @override
  String get reportsNoCustomersMatchSearchMessage =>
      'Aucun client ne correspond à cette recherche';

  @override
  String get reportsNoCustomersWithInvoicesMessage =>
      'Aucun client avec des factures';

  @override
  String get reportsNoDueDateLabel => 'Aucune échéance';

  @override
  String get reportsNoInvoiceDataMessage =>
      'Aucune donnée de facture pour cette période';

  @override
  String get reportsNoInvoicesInPeriodMessage =>
      'Aucune facture pour cette période';

  @override
  String get reportsNoInvoicesMatchFilterMessage =>
      'Aucune facture ne correspond à ce filtre';

  @override
  String get reportsNoOutstandingInvoicesMessage => 'Aucune facture en attente';

  @override
  String get reportsNoProductDataMessage =>
      'Aucune donnée produit pour cette période';

  @override
  String get reportsNoSalesInPeriodMessage => 'Aucune vente pour cette période';

  @override
  String get reportsNoStatementActivityMessage =>
      'Aucune activité de relevé pour ce client';

  @override
  String get reportsNoTaxableItemsMessage =>
      'Aucun article taxable pour cette période';

  @override
  String get reportsNoTransactionsMessage =>
      'Aucune transaction pour cette période';

  @override
  String get reportsOpeningLabel => 'Solde d\'ouverture';

  @override
  String get reportsOverviewLabel => 'Aperçu';

  @override
  String get reportsPaymentStatusBreakdownTitle =>
      'Répartition du statut de paiement';

  @override
  String get reportsPeriodSectionLabel => 'PÉRIODE';

  @override
  String get reportsPresetLast30DaysLabel => '30 derniers jours';

  @override
  String get reportsPresetLast3MonthsLabel => '3 derniers mois';

  @override
  String get reportsPresetLast6MonthsLabel => '6 derniers mois';

  @override
  String get reportsPresetLastFYLabel => 'Exercice précédent';

  @override
  String get reportsPresetThisFYLabel => 'Exercice en cours';

  @override
  String get reportsPresetThisYearLabel => 'Cette année';

  @override
  String get reportsProductServiceColumnLabel => 'Produit / Service';

  @override
  String get reportsProfitLabel => 'Bénéfice';

  @override
  String get reportsQuotationsIssuedLabel => 'Devis émis';

  @override
  String get reportsRankByProfitLabel => 'Classement : Bénéfice';

  @override
  String get reportsRankByRevenueLabel => 'Classement : Revenus';

  @override
  String get reportsReferenceColumnLabel => 'Numéro de document';

  @override
  String get reportsSalesColumnLabel => 'Ventes';

  @override
  String get reportsSaveCsvReportTitle => 'Enregistrer le rapport CSV';

  @override
  String get reportsSavePdfReportTitle => 'Enregistrer le rapport PDF';

  @override
  String reportsSavedAtMessage(String path) {
    return 'Enregistré : $path';
  }

  @override
  String get reportsSelectCustomerTitle => 'Sélectionner un client';

  @override
  String get reportsSelectDailyRangeMaxDaysHelpText =>
      'Sélectionnez une date ou une plage de dates (max 31 jours)';

  @override
  String get reportsSelectDateRangeMaxYearHelpText =>
      'Sélectionnez une plage de dates (max 1 an)';

  @override
  String get reportsShareLabel => 'Part';

  @override
  String reportsShowingInvoicesDatedLabel(String range) {
    return 'Affichage des factures datées $range';
  }

  @override
  String reportsShowingRangeLabel(int start, int end, int total) {
    return '$start – $end sur $total';
  }

  @override
  String get reportsSlColumnLabel => 'N°';

  @override
  String get reportsStatementsLabel => 'Relevés';

  @override
  String get reportsTaxCollectedByRateTitle => 'Taxe collectée par taux';

  @override
  String get reportsTaxCollectedLabel => 'Taxe collectée';

  @override
  String get reportsTaxableAmountLabel => 'Montant imposable';

  @override
  String get reportsGrossAmountLabel => 'Brut';

  @override
  String get reportsTaxAccrualNote =>
      'Taxe facturée sur les factures datées de cette période — comptabilité d\'engagement, avant paiement.';

  @override
  String get reportsTaxRateBucketsLabel => 'Tranches de taux de taxe';

  @override
  String get reportsTodayLabel => 'Aujourd\'hui';

  @override
  String reportsTopCustomersByRevenueTitle(int count) {
    return 'Top $count clients par revenus';
  }

  @override
  String reportsTopProductsByMetricTitle(int count, String metric) {
    return 'Top $count produits / services par $metric';
  }

  @override
  String get reportsTotalBilledLabel => 'Total facturé';

  @override
  String get reportsTotalCollectedLabel => 'Total collecté';

  @override
  String reportsTotalInvoicesCountLabel(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString factures au total',
      one: '1 facture au total',
    );
    return '$_temp0';
  }

  @override
  String get reportsTotalInvoicesLabel => 'Total des factures';

  @override
  String get reportsRealizedProfitLabel => 'Bénéfice réalisé';

  @override
  String get reportsTotalProfitLabel => 'Bénéfice total';

  @override
  String get reportsTotalTaxCollectedLabel => 'Total des taxes collectées';

  @override
  String get reportsTypeColumnLabel => 'Type';

  @override
  String get reportsUnitsSoldColumnLabel => 'Unités vendues';

  @override
  String userMgmtLoadErrorMessage(String error) {
    return 'Erreur lors du chargement des utilisateurs : $error';
  }

  @override
  String get userMgmtAddedMessage => 'Utilisateur ajouté avec succès';

  @override
  String get userMgmtUpdatedMessage => 'Utilisateur mis à jour avec succès';

  @override
  String userMgmtSaveErrorMessage(String error) {
    return 'Erreur lors de l\'enregistrement de l\'utilisateur : $error';
  }

  @override
  String get userMgmtChangePasswordTitle => 'Changer le mot de passe';

  @override
  String userMgmtUserColonLabel(String username) {
    return 'Utilisateur : $username';
  }

  @override
  String get userMgmtCurrentPasswordLabel => 'Mot de passe actuel';

  @override
  String get userMgmtCurrentPasswordRequiredMessage =>
      'Le mot de passe actuel est requis';

  @override
  String get userMgmtNewPasswordLabel => 'Nouveau mot de passe';

  @override
  String get userMgmtNewPasswordRequiredMessage =>
      'Le nouveau mot de passe est requis';

  @override
  String get userMgmtPasswordMinLengthMessage =>
      'Le mot de passe doit contenir au moins 6 caractères';

  @override
  String get userMgmtConfirmNewPasswordLabel =>
      'Confirmer le nouveau mot de passe';

  @override
  String get userMgmtConfirmPasswordRequiredMessage =>
      'Veuillez confirmer votre mot de passe';

  @override
  String get userMgmtPasswordsDoNotMatchMessage =>
      'Les mots de passe ne correspondent pas';

  @override
  String get userMgmtPasswordChangedMessage =>
      'Mot de passe changé avec succès';

  @override
  String get userMgmtCurrentPasswordIncorrectMessage =>
      'Le mot de passe actuel est incorrect';

  @override
  String get userMgmtDeleteUserTitle => 'Supprimer l\'utilisateur';

  @override
  String get userMgmtDeleteUserConfirmLabel =>
      'Êtes-vous sûr de vouloir supprimer l\'utilisateur :';

  @override
  String get userMgmtActionCannotBeUndoneMessage =>
      'Cette action est irréversible.';

  @override
  String get userMgmtDeletedMessage => 'Utilisateur supprimé avec succès';

  @override
  String get userMgmtCantDeleteOwnAccountMessage =>
      'Vous ne pouvez pas supprimer votre propre compte';

  @override
  String get userMgmtCantDemoteLastAdminMessage =>
      'Vous ne pouvez pas modifier le rôle du seul administrateur';

  @override
  String get userMgmtCantChangeOwnRoleMessage =>
      'Vous ne pouvez pas modifier votre propre rôle';

  @override
  String get userMgmtUsernameTakenMessage =>
      'Ce nom d\'utilisateur est déjà pris';

  @override
  String get userMgmtDeleteSelectedTitle =>
      'Supprimer les utilisateurs sélectionnés ?';

  @override
  String userMgmtBulkDeleteBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Cela supprimera définitivement $count utilisateurs. Cette action est irréversible.',
      one:
          'Cela supprimera définitivement 1 utilisateur. Cette action est irréversible.',
    );
    return '$_temp0';
  }

  @override
  String get userMgmtOwnAccountSkippedMessage =>
      'Votre propre compte faisait partie de la sélection mais sera ignoré.';

  @override
  String userMgmtBulkDeletedMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count utilisateurs supprimés',
      one: '1 utilisateur supprimé',
    );
    return '$_temp0';
  }

  @override
  String userMgmtBulkDeleteErrorMessage(String error) {
    return 'Erreur lors de la suppression des utilisateurs : $error';
  }

  @override
  String get userMgmtTitle => 'Gestion des utilisateurs';

  @override
  String get userMgmtSubtitle =>
      'Gérer les utilisateurs de l\'application et les autorisations d\'accès';

  @override
  String get userMgmtAddUserButton => 'Ajouter un utilisateur';

  @override
  String get userMgmtSearchHint =>
      'Rechercher des utilisateurs par nom ou rôle…';

  @override
  String get userMgmtFilterByRoleTooltip => 'Filtrer par rôle';

  @override
  String get userMgmtAllRolesLabel => 'Tous les rôles';

  @override
  String get userMgmtAllLabel => 'Tous';

  @override
  String userMgmtRoleColonLabel(String role) {
    return 'Rôle : $role';
  }

  @override
  String get userMgmtColUser => 'UTILISATEUR';

  @override
  String get userMgmtColRole => 'RÔLE';

  @override
  String get userMgmtYouBadgeLabel => 'Vous';

  @override
  String get userMgmtDeleteSelectedMenuLabel => 'Supprimer la sélection';

  @override
  String get userMgmtBulkActionsTooltip => 'Actions groupées';

  @override
  String get userMgmtBulkActionsLabel => 'Actions groupées';

  @override
  String userMgmtShowingRangeLabel(int from, int to, int total) {
    return 'Affichage de $from à $to sur $total utilisateurs';
  }

  @override
  String get userMgmtNoUsersFoundMessage => 'Aucun utilisateur trouvé';

  @override
  String get userMgmtAddNewUserTitle => 'Ajouter un nouvel utilisateur';

  @override
  String get userMgmtEditUserTitle => 'Modifier l\'utilisateur';

  @override
  String get userMgmtUsernameRequiredLabel => 'Nom d\'utilisateur *';

  @override
  String get userMgmtEnterUsernameHint => 'Entrez le nom d\'utilisateur';

  @override
  String get userMgmtUsernameRequiredMessage =>
      'Le nom d\'utilisateur est requis';

  @override
  String get userMgmtUsernameMinLengthMessage =>
      'Le nom d\'utilisateur doit contenir au moins 3 caractères';

  @override
  String get userMgmtPasswordRequiredLabel => 'Mot de passe *';

  @override
  String get userMgmtEnterPasswordHint => 'Entrez le mot de passe';

  @override
  String get userMgmtPasswordRequiredMessage => 'Le mot de passe est requis';

  @override
  String get userMgmtMinimum6CharsMessage => 'Minimum 6 caractères';

  @override
  String get userMgmtRoleRequiredLabel => 'Rôle *';

  @override
  String get userMgmtRoleRequiredMessage => 'Le rôle est requis';

  @override
  String get userMgmtSaveUserButton => 'Enregistrer l\'utilisateur';

  @override
  String get userMgmtThisIsYourAccountMessage => 'Ceci est votre compte';

  @override
  String get invoiceSettingsAppBarTitle => 'Paramètres de facturation';

  @override
  String get invoiceSettingsSavedMessage =>
      'Paramètres de facturation enregistrés avec succès !';

  @override
  String get invoiceSettingsSignatureTooLargeMessage =>
      'L\'image de signature doit faire moins de 2 Mo.';

  @override
  String get invoiceSettingsWatermarkTooLargeMessage =>
      'L\'image du filigrane doit faire moins de 2 Mo.';

  @override
  String get invoiceSettingsSectionGeneral => 'Général';

  @override
  String get invoiceSettingsSectionBranding => 'Image de marque';

  @override
  String get invoiceSettingsSectionTax => 'Taxe et TPS';

  @override
  String get invoiceSettingsSectionTitlesLayouts => 'Titres et mises en page';

  @override
  String get invoiceSettingsSectionItems => 'Articles de facture';

  @override
  String get invoiceSettingsSectionSuppliers => 'Fournisseurs';

  @override
  String get settingsEnablePurchaseBillsSuppliersLabel =>
      'Activer Factures d\'achat et Fournisseurs';

  @override
  String get settingsEnablePurchaseBillsSuppliersSubtitle =>
      'Affiche Factures d\'achat et Fournisseurs dans le menu du tableau de bord';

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
  String get invoiceSettingsCustomerFieldsHeader => 'Champs client';

  @override
  String get invoiceSettingsCustomerFieldsHint =>
      'Informations supplémentaires à enregistrer sur les clients et les factures. Chacune apparaît dans les formulaires client et facture, et s\'imprime sur les PDF, uniquement si elle est activée.';

  @override
  String get invoiceSettingsShippingAddressLabel =>
      'Adresse de livraison distincte';

  @override
  String get invoiceSettingsShippingAddressSubtitle =>
      'Ajoute un nom, un téléphone et une adresse de livraison. Si elle est identique à la facturation, un seul bloc est imprimé';

  @override
  String get invoiceSettingsCustomerDobLabel => 'Date de naissance';

  @override
  String get invoiceSettingsCustomerDobSubtitle =>
      'Enregistre la date de naissance du client. Si elle est renseignée, l\'âge est calculé à partir de celle-ci';

  @override
  String get invoiceSettingsCustomerAgeLabel => 'Âge';

  @override
  String get invoiceSettingsCustomerAgeSubtitle =>
      'Enregistre l\'âge du client. Utilisé uniquement sans date de naissance';

  @override
  String get invoiceSettingsCustomerGenderLabel => 'Sexe';

  @override
  String get invoiceSettingsCustomerGenderSubtitle =>
      'Enregistre le sexe du client (Homme / Femme / Autre)';

  @override
  String get invoiceSettingsCustomerCustomFieldsLabel =>
      'Champs personnalisés client';

  @override
  String get invoiceSettingsCustomerCustomFieldsSubtitle =>
      'Définissez vos propres champs client (ex. ID patient, groupe sanguin) et remplissez-les pour chaque client';

  @override
  String get invoiceSettingsCustomerCustomFieldHint => 'ex. ID patient';

  @override
  String get invoiceSettingsPrintOnPdfLabel => 'Imprimer sur le PDF';

  @override
  String get invoiceSettingsPrintOnPdfSubtitle =>
      'Afficher ce champ sur les PDF de facture et les tickets thermiques';

  @override
  String get customFieldPrintedOnPdfTooltip =>
      'Imprimé sur le PDF — cliquez pour masquer';

  @override
  String get customFieldNotPrintedOnPdfTooltip =>
      'Non imprimé sur le PDF — cliquez pour imprimer';

  @override
  String customFieldMaxReachedHint(int max) {
    return 'Vous pouvez ajouter jusqu\'à $max champs.';
  }

  @override
  String get customerFieldDobLabel => 'Date de naissance';

  @override
  String get customerFieldClearDobTooltip => 'Effacer la date de naissance';

  @override
  String get customerFieldAgeLabel => 'Âge';

  @override
  String get customerFieldAgeFromDobHelper =>
      'Calculé à partir de la date de naissance';

  @override
  String get customerFieldAgeInvalidMessage =>
      'Saisissez un âge entre 0 et 150';

  @override
  String get customerFieldGenderLabel => 'Sexe';

  @override
  String get customerFieldGenderNotSpecified => 'Non précisé';

  @override
  String get customerFieldGenderMale => 'Homme';

  @override
  String get customerFieldGenderFemale => 'Femme';

  @override
  String get customerFieldGenderOther => 'Autre';

  @override
  String get customerFieldShippingSameAsBillingLabel =>
      'Adresse de livraison identique à la facturation';

  @override
  String get customerFieldShipToNotPrintedHint =>
      'Tant que cette case est cochée, seule l\'adresse de facturation est imprimée sur le PDF.';

  @override
  String get customerFieldShipToHeader => 'Livrer à';

  @override
  String get createInvoiceCustomerDetailsDialogTitle =>
      'Informations du client';

  @override
  String get customerFieldPersonalDetailsHeader => 'Informations personnelles';

  @override
  String get customerFieldAdditionalDetailsHeader =>
      'Informations supplémentaires';

  @override
  String get customerFieldCopyFromBillingButton =>
      'Copier depuis la facturation';

  @override
  String get customerFieldRecipientNameLabel => 'Nom du destinataire';

  @override
  String get customerFieldRecipientPhoneLabel => 'Téléphone du destinataire';

  @override
  String get customerFieldShippingAddressLabel => 'Adresse de livraison';

  @override
  String get customerFieldShippingAddressRequiredMessage =>
      'Saisissez une adresse de livraison ou cochez « identique à la facturation »';

  @override
  String get customerMgmtCsvDescShippingName =>
      'Nom du destinataire de la livraison';

  @override
  String get customerMgmtCsvDescShippingPhone =>
      'Téléphone du destinataire de la livraison';

  @override
  String get customerMgmtCsvDescShippingAddress =>
      'Adresse de livraison. Vide = identique à la facturation';

  @override
  String get customerMgmtCsvDescDob =>
      'Date de naissance, yyyy-MM-dd (ex. 1990-06-15)';

  @override
  String get customerMgmtCsvDescAge =>
      'Âge en années (utilisé uniquement si dob est vide)';

  @override
  String get customerMgmtCsvDescGender => 'male, female ou other';

  @override
  String get customerMgmtCsvDescCustomField =>
      'Une colonne par champ personnalisé client, en-tête custom:<nom du champ> (ex. custom:Patient ID)';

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
  String get invoiceSettingsPrefixLabel => 'Préfixe de facture';

  @override
  String get invoiceSettingsStartingNumberHelper =>
      'La première facture commencera à ce numéro';

  @override
  String get invoiceSettingsStartingNumberLockedMessage =>
      'Le numéro de départ des factures ne peut pas être modifié tant que des factures existent. Veuillez supprimer définitivement toutes les factures/devis (y compris la corbeille) et réessayer.';

  @override
  String get invoiceSettingsQuantityColumnLabel =>
      'Libellé de la colonne Quantité';

  @override
  String get invoiceSettingsAdditionalInfoLabel =>
      'Informations complémentaires';

  @override
  String get invoiceSettingsThankYouNoteLabel => 'Mot de remerciement';

  @override
  String get invoiceSettingsHideInvoiceNumberLabel =>
      'Masquer le numéro de facture par défaut';

  @override
  String get invoiceSettingsHideInvoiceNumberSubtitle =>
      'Activer \"Masquer le numéro de facture dans le PDF\" par défaut lors de la création de nouvelles factures.';

  @override
  String get invoiceSettingsTaxRateHint => 'ex. 18';

  @override
  String get invoiceSettingsTaxRateHelper => 'Appliqué aux nouvelles factures';

  @override
  String get invoiceSettingsTaxEnabledLabel => 'Taxe activée par défaut';

  @override
  String get invoiceSettingsTaxEnabledSubtitle =>
      'Activer le bouton Taxe par défaut lors de la création de nouvelles factures.';

  @override
  String get invoiceSettingsTaxModeLabel => 'Mode de taux de taxe par défaut';

  @override
  String get invoiceSettingsAppliesNewInvoicesOnly =>
      'S\'applique uniquement aux nouvelles factures';

  @override
  String get invoiceSettingsTaxModeGlobal => 'Global';

  @override
  String get invoiceSettingsTaxModePerItem => 'Par article';

  @override
  String get invoiceSettingsShowGstFieldsLabel => 'Activer la TPS';

  @override
  String get invoiceSettingsShowGstFieldsSubtitle =>
      'Pour les entreprises inscrites à la GST en Inde : État, lieu de fourniture, autoliquidation, CGST/SGST, unité GST et rapports GST';

  @override
  String get invoiceSettingsShowCgstSgstLabel => 'Afficher CGST/SGST';

  @override
  String get invoiceSettingsShowCgstSgstSubtitle =>
      'Diviser la taxe en CGST + SGST sur les factures (Inde uniquement).';

  @override
  String get invoiceSettingsDefaultGstTitleLabel =>
      'Titre de facture GST par défaut';

  @override
  String get invoiceSettingsDefaultTaxTitleLabel =>
      'Titre de facture Taxe par défaut';

  @override
  String get invoiceSettingsGstTitleHelperGst =>
      'Présélectionné sur les nouvelles factures — ex. \"Bill of Supply\" pour les commerçants sous régime de composition GST';

  @override
  String get invoiceSettingsGstTitleHelperGeneric =>
      'Présélectionné sur les nouvelles factures';

  @override
  String get quotationTitleEstimateLabel => 'Estimation';

  @override
  String get quotationTitleProformaLabel => 'Facture pro forma';

  @override
  String get createInvoiceQuotationTitleLabel => 'Titre du document';

  @override
  String get invoiceSettingsDefaultQuotationTitleLabel =>
      'Titre de devis par défaut';

  @override
  String get invoiceSettingsQuotationTitleHelper =>
      'Présélectionné sur les nouveaux devis';

  @override
  String get invoiceSettingsShowRoundOffLabel => 'Afficher l\'arrondi';

  @override
  String get invoiceSettingsComputerGeneratedNoteLabel =>
      'Ligne « généré par ordinateur »';

  @override
  String get invoiceSettingsComputerGeneratedNoteSubtitle =>
      'Imprime « This is a computer-generated invoice. » (avec le titre du document) à la fin de chaque PDF et reçu, dans tous les modèles.';

  @override
  String get invoiceSettingsShowRoundOffSubtitle =>
      'Afficher une ligne d\'arrondi + le montant net (arrondi au plus proche) et le montant en lettres sur les PDF de facture.';

  @override
  String get invoiceSettingsShowAliasNameLabel =>
      'Afficher le nom d\'alias dans le PDF';

  @override
  String get invoiceSettingsShowAliasNameSubtitle =>
      'Imprimer l\'alias en langue locale d\'un produit (s\'il est défini) au lieu de son nom réel sur les PDF';

  @override
  String get invoiceSettingsShowDescriptionLabel =>
      'Afficher la description du produit';

  @override
  String get invoiceSettingsShowDescriptionSubtitle =>
      'Imprimer la description de chaque article sur une ligne en dessous dans les PDF A4 (pas sur les reçus thermiques)';

  @override
  String get invoiceSettingsDescriptionNewLineLabel =>
      'Description sur une nouvelle ligne';

  @override
  String get invoiceSettingsDescriptionNewLineSubtitle =>
      'Imprimer la description sur une ligne pleine largeur sous l\'article au lieu d\'une ligne sous son nom';

  @override
  String get invoiceSettingsAllowFractionalQtyLabel =>
      'Autoriser les quantités décimales';

  @override
  String get invoiceSettingsAllowFractionalQtySubtitle =>
      'Activer les quantités décimales (ex. 1,5 h, 0,5 kg)';

  @override
  String get invoiceSettingsShowQuantityLabel => 'Afficher le champ Quantité';

  @override
  String get invoiceSettingsShowQuantitySubtitle =>
      'Masquer la quantité pour la facturation de services ; la colonne prix devient \"Taux\"';

  @override
  String get invoiceSettingsShowDiscountLabel => 'Afficher la colonne Remise';

  @override
  String get invoiceSettingsShowDiscountSubtitle =>
      'Masquer la colonne remise pour les clients qui n\'utilisent pas de remises par article';

  @override
  String get invoiceSettingsShowTypeTagLabel =>
      'Afficher l\'étiquette Produit/Service';

  @override
  String get invoiceSettingsShowTypeTagSubtitle =>
      'Afficher ou masquer l\'étiquette Produit/Service sur chaque article de facture';

  @override
  String get invoiceSettingsAllowDuplicateItemsLabel =>
      'Autoriser les articles de facture en double';

  @override
  String get invoiceSettingsAllowDuplicateItemsSubtitle =>
      'Autoriser l\'ajout du même produit plusieurs fois à une facture';

  @override
  String get invoiceSettingsShowPrevBalanceLabel =>
      'Afficher le solde précédent dû';

  @override
  String get invoiceSettingsShowPrevBalanceSubtitle =>
      'Afficher le solde impayé antérieur calculé sur les PDF de facture';

  @override
  String get invoiceSettingsLogoPositionLabel =>
      'Position du logo de l\'entreprise';

  @override
  String get invoiceSettingsLogoSizeLabel => 'Taille du logo de l\'entreprise';

  @override
  String get commonLeftLabel => 'Gauche';

  @override
  String get commonRightLabel => 'Droite';

  @override
  String get invoiceSettingsSignatureImageLabel => 'Image de signature';

  @override
  String get invoiceSettingsSignatureImageSubtitle =>
      'Imprimée sur les factures comme Signature autorisée';

  @override
  String get invoiceSettingsImageFormatHint => 'PNG, JPG ou JPEG — max 2 Mo';

  @override
  String get invoiceSettingsChangeSignatureButton => 'Changer la signature';

  @override
  String get invoiceSettingsUploadSignatureButton => 'Téléverser une signature';

  @override
  String get invoiceSettingsSignatureSizeLabel => 'Taille de la signature';

  @override
  String get invoiceSettingsSignaturePositionLabel =>
      'Position de la signature';

  @override
  String get invoiceSettingsWatermarkImageLabel => 'Image du filigrane';

  @override
  String get invoiceSettingsWatermarkImageSubtitle =>
      'Affiché sur les PDF de facture (non imprimé sur les reçus thermiques)';

  @override
  String get invoiceSettingsChangeWatermarkButton => 'Changer le filigrane';

  @override
  String get invoiceSettingsUploadWatermarkButton => 'Téléverser un filigrane';

  @override
  String get invoiceSettingsWatermarkPlacementLabel =>
      'Emplacement du filigrane';

  @override
  String get invoiceSettingsWatermarkPlacementItemsTable =>
      'Tableau des articles';

  @override
  String get invoiceSettingsWatermarkPlacementFullPage => 'Page entière';

  @override
  String invoiceSettingsOpacityLabel(int value) {
    return 'Opacité : $value %';
  }

  @override
  String invoiceSettingsPercentValueLabel(int value) {
    return '$value %';
  }

  @override
  String get invoiceSettingsPromoTitle =>
      'Besoin de plus de champs sur vos factures ?';

  @override
  String get invoiceSettingsPromoBody =>
      'Ajoutez un numéro de bon de commande, un code de projet, un service, ou tout champ personnalisé.';

  @override
  String get invoiceSettingsPromoButton => 'Voir les options';

  @override
  String get pdfSettingsTitle => 'Paramètres PDF';

  @override
  String get pdfSettingsSubtitle =>
      'Personnalisez les modèles PDF de factures, devis et reçus';

  @override
  String get pdfSettingsResetToDefaultButton => 'Réinitialiser par défaut';

  @override
  String get pdfSettingsSaveSettingsButton => 'Enregistrer les paramètres';

  @override
  String get pdfSettingsTemplatesLabel => 'Modèles';

  @override
  String pdfSettingsNoTemplatesForPageSizeMessage(String pageSize) {
    return 'Aucun modèle pour $pageSize';
  }

  @override
  String get pdfSettingsSavedSnackbar => 'Paramètres PDF enregistrés';

  @override
  String get commonActiveLabel => 'Actif';

  @override
  String get commonUnavailableLabel => 'Indisponible';

  @override
  String get pdfSettingsDisplayOptionsLabel => 'Options d\'affichage';

  @override
  String get pdfSettingsShowTotalQtyRowLabel =>
      'Afficher la ligne de quantité totale';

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
  String get pdfSettingsItemLayoutLabel => 'Disposition des articles';

  @override
  String get pdfSettingsItemLayoutTableLabel => 'Tableau';

  @override
  String get pdfSettingsItemLayoutDetailedLabel => 'Détaillé';

  @override
  String get pdfSettingsItemLayoutHelpText =>
      'Tableau : une ligne par article (Sl/Nom/Qté/Prix/Total). Détaillé : nom sur sa propre ligne, puis Qté/Prix/Total en dessous.';

  @override
  String get pdfSettingsCompanyNameSizeLabel =>
      'Taille du nom de l\'entreprise';

  @override
  String get pdfSettingsFontSizeLabel => 'Taille du texte du PDF';

  @override
  String get pdfMarginLabel => 'Marges de page';

  @override
  String get pdfMarginTemplate => 'Celles du modèle';

  @override
  String get pdfMarginNarrow => 'Étroites (5 mm)';

  @override
  String get pdfMarginNormal => 'Normales (8 mm)';

  @override
  String get pdfMarginWide => 'Larges (15 mm)';

  @override
  String get pdfLetterheadTopLabel => 'Espace en haut pour en-tête';

  @override
  String pdfLetterheadTopHelp(int max) {
    return 'Espace en plus sur chaque page pour papier à en-tête préimprimé (0–$max mm). Non utilisé pour les tickets thermiques.';
  }

  @override
  String get pdfSettingsSectionSizesLabel => 'Tailles par section';

  @override
  String get pdfSettingsDocTitleSizeLabel => 'Taille du titre du document';

  @override
  String get pdfSettingsTableHeaderSizeLabel =>
      'Taille de l\'en-tête du tableau';

  @override
  String get pdfSettingsTableItemsSizeLabel => 'Taille des articles du tableau';

  @override
  String get pdfSettingsTotalsSizeLabel => 'Taille des totaux';

  @override
  String get pdfFontSizeSameAsOverallLabel => 'Identique au général';

  @override
  String get pdfSettingsThemeColorLabel => 'Couleur du thème';

  @override
  String get pdfSettingsHexErrorText => 'Utilisez #RRGGBB';

  @override
  String get pdfSettingsPickColorTooltip => 'Ouvrir le sélecteur de couleur';

  @override
  String get pdfSettingsPickThemeColorDialogTitle =>
      'Choisir la couleur du thème';

  @override
  String get pdfSettingsPreviewDisclaimer =>
      'L\'aperçu peut légèrement différer du PDF final.';

  @override
  String get pdfSettingsCustomTemplatePromoTitle =>
      'Vous voulez un modèle personnalisé ?';

  @override
  String get pdfSettingsCustomTemplatePromoBody =>
      'Obtenez un design qui correspond à votre marque — couleurs, polices et mise en page.';

  @override
  String get pdfSettingsCustomizationOptionsButton =>
      'Options de personnalisation';

  @override
  String get pdfTemplateClassicName => 'Classique';

  @override
  String get pdfTemplateClassicDescription =>
      'Mise en page traditionnelle avec une structure claire';

  @override
  String get pdfTemplateModernName => 'Moderne';

  @override
  String get pdfTemplateModernDescription =>
      'En-tête audacieux avec un style contemporain';

  @override
  String get pdfTemplateMinimalName => 'Minimal';

  @override
  String get pdfTemplateMinimalDescription => 'Simple et sans distraction';

  @override
  String get pdfTemplateExecutiveName => 'Exécutif';

  @override
  String get pdfTemplateExecutiveDescription =>
      'Mise en page professionnelle haut de gamme avec blocs de facturation structurés';

  @override
  String get pdfTemplateCompactName => 'Compact';

  @override
  String get pdfTemplateCompactDescription =>
      'Mise en page de reçu économe en espace, idéale pour l\'impression A6';

  @override
  String get pdfTemplateThermalName => 'Thermique';

  @override
  String get pdfTemplateThermalDescription =>
      'Mise en page de reçu étroite pour imprimantes thermiques 80mm et 58mm';

  @override
  String get pdfTemplateGridClassicName => 'Grille classique';

  @override
  String get pdfTemplateGridClassicDescription =>
      'Facture tabulaire bordée à l\'ancienne, pour A4, A5 et A6';

  @override
  String get companyInfoAppBarTitle => 'Informations sur l\'entreprise';

  @override
  String get companyInfoUploadLogoLabel => 'Télécharger le logo';

  @override
  String get companyInfoClickToBrowseLabel => 'Cliquez pour parcourir';

  @override
  String get companyInfoRemoveLogoButton => 'Supprimer le logo';

  @override
  String get companyInfoShowOnPdfLabel => 'Afficher sur le PDF';

  @override
  String get companyInfoLogoRequirementsHint =>
      'Max 1080×1080 px · 2 Mo\nPNG ou JPG uniquement';

  @override
  String get companyInfoLogoSectionLabel => 'LOGO DE L\'ENTREPRISE';

  @override
  String get companyInfoDetailsSectionLabel => 'COORDONNÉES DE L\'ENTREPRISE';

  @override
  String get companyInfoBusinessTypeSectionLabel => 'TYPE D\'ACTIVITÉ';

  @override
  String get companyInfoPaymentSettingsSectionLabel => 'PARAMÈTRES DE PAIEMENT';

  @override
  String get companyInfoUpiAccountsSectionLabel => 'COMPTES UPI';

  @override
  String get companyInfoBankAccountsSectionLabel => 'COMPTES BANCAIRES';

  @override
  String get fieldGstinLabel => 'GSTIN';

  @override
  String get fieldTaxVatNoLabel => 'N° Taxe/TVA';

  @override
  String get fieldPanLabel => 'PAN';

  @override
  String get fieldTinLabel => 'TIN';

  @override
  String get fieldVatRegNoLabel => 'Numéro d\'immatriculation TVA';

  @override
  String get companyInfoFssaiCodeLabel => 'Code FSSAI';

  @override
  String get companyInfoRegistrationsSectionLabel => 'Autres immatriculations';

  @override
  String get companyInfoRegistrationsHint =>
      'Numéros de licence ou d\'immatriculation imprimés sous l\'identifiant fiscal, p. ex. CIN, Udyam No., licence pharmaceutique. Jusqu\'à 4.';

  @override
  String get companyInfoRegistrationNumberLabel => 'Numéro';

  @override
  String get companyInfoAddRegistrationButton => 'Ajouter une immatriculation';

  @override
  String get companyInfoPhoneHelperText =>
      'Plusieurs numéros : séparez-les par une virgule';

  @override
  String get fieldWebsiteLabel => 'Site web';

  @override
  String get companyInfoBusinessTypeTitle => 'Type d\'activité';

  @override
  String get companyInfoBusinessTypeSubtitle =>
      'Contrôle les options de type d\'article dans la liste des produits et les factures';

  @override
  String get labelBoth => 'Les deux';

  @override
  String get companyInfoSetAsDefaultTooltip => 'Définir par défaut';

  @override
  String get companyInfoUpiIdLabel => 'ID UPI';

  @override
  String get companyInfoAddUpiAccountButton => 'Ajouter un compte UPI';

  @override
  String get paymentQrSourceUpi => 'Générer depuis l\'ID UPI';

  @override
  String get paymentQrSourceImage => 'Importer des images QR';

  @override
  String get paymentQrSourceHelp =>
      'Utilisez vos propres QR codes (PayPal, Wise, QR bancaire...) au lieu d\'un QR UPI. Choisissez-en un par facture.';

  @override
  String get paymentQrSourceUpiHelp =>
      'Génère un QR UPI avec le montant de la facture déjà rempli, à partir de votre ID UPI. Choisissez-en un par facture.';

  @override
  String get companyInfoPaymentQrSectionLabel => 'IMAGES QR DE PAIEMENT';

  @override
  String get companyInfoAddPaymentQrButton => 'Ajouter une image QR';

  @override
  String get companyInfoPaymentQrLabelHint => 'ex. Payer via PayPal';

  @override
  String get createInvoicePaymentQrLabel => 'QR de paiement';

  @override
  String get paymentQrDefaultTitle => 'Scannez pour payer';

  @override
  String get companyInfoShowQrToggleTitle =>
      'Afficher le code QR sur les factures';

  @override
  String get companyInfoShowQrToggleSubtitle =>
      'Ajoute un code QR de paiement scannable aux PDF générés';

  @override
  String get companyInfoShowBankDetailsToggleTitle =>
      'Afficher les coordonnées bancaires sur les factures';

  @override
  String get companyInfoShowBankDetailsToggleSubtitle =>
      'Imprime les coordonnées bancaires sur les PDF générés';

  @override
  String get fieldBankNameLabel => 'Nom de la banque';

  @override
  String get fieldAccountNumberLabel => 'Numéro de compte';

  @override
  String get fieldIfscCodeLabel => 'Code IFSC';

  @override
  String get fieldIbanLabel => 'IBAN';

  @override
  String get companyInfoAddBankAccountButton => 'Ajouter un compte bancaire';

  @override
  String get companyInfoEditBankAccountTitle => 'Modifier le compte bancaire';

  @override
  String get fieldBankAccountNameLabel => 'Nom du compte';

  @override
  String get tooltipShowOnInvoicePdf => 'Afficher sur le PDF de la facture';

  @override
  String get companyInfoSavedSuccessMessage =>
      'Informations de l\'entreprise enregistrées avec succès';

  @override
  String get companyInfoImageTooLargeMessage =>
      'Le fichier image doit faire moins de 2 Mo.';

  @override
  String get companyInfoInvalidImageMessage => 'Fichier image invalide.';

  @override
  String get companyInfoCmykImageMessage =>
      'Cette image utilise des couleurs CMJN (CMYK), non prises en charge. Enregistrez-la en PNG et importez-la à nouveau.';

  @override
  String get companyInfoImageDimensionsMessage =>
      'L\'image doit faire au maximum 1080x1080 pixels.';

  @override
  String get companyInfoHintExampleBankName => 'ex. Banque HDFC';

  @override
  String get companyInfoHintExampleAccountLabel => 'ex. Compte principal';

  @override
  String get actionConfirm => 'Confirmer';

  @override
  String get actionShare => 'Partager';

  @override
  String get appInfoTitle => 'Informations sur le logiciel';

  @override
  String get appInfoAppDetailsTitle => 'DÉTAILS DE L\'APPLICATION';

  @override
  String get appInfoAppNameLabel => 'Nom de l\'application';

  @override
  String get appInfoVersionLabel => 'Version';

  @override
  String get appInfoLicenseLabel => 'Licence';

  @override
  String get appInfoDeveloperTitle => 'DÉVELOPPEUR';

  @override
  String get appInfoDeveloperLabel => 'Développeur';

  @override
  String get appInfoSupportEmailLabel => 'E-mail d\'assistance';

  @override
  String appInfoFooterCopyright(int year, String developer, String license) {
    return '© $year $developer  |  Publié sous licence $license';
  }

  @override
  String get appInfoCheckingLabel => 'Vérification...';

  @override
  String get appInfoUpdateAvailableLabel => 'Mise à jour disponible';

  @override
  String get appInfoUpToDateLabel => 'À jour';

  @override
  String get appInfoCheckFailedLabel => 'Échec de la vérification';

  @override
  String get appInfoUpdatesTitle => 'MISES À JOUR';

  @override
  String get appInfoCurrentVersionLabel => 'Version actuelle';

  @override
  String get appInfoLatestVersionLabel => 'Dernière version';

  @override
  String get appInfoCheckNowButton => 'Vérifier maintenant';

  @override
  String get backupManagementTitle => 'Gestion des sauvegardes';

  @override
  String get backupCreateDbButton => 'Créer une sauvegarde BD';

  @override
  String get backupExportJsonButton => 'Exporter en JSON';

  @override
  String get backupImportButton => 'Importer une sauvegarde';

  @override
  String get backupNoBackupsFoundMessage => 'Aucune sauvegarde trouvée';

  @override
  String backupSizeLabel(String size) {
    return 'Taille : $size';
  }

  @override
  String backupCreatedLabel(String date) {
    return 'Créée : $date';
  }

  @override
  String backupLoadErrorMessage(String error) {
    return 'Échec du chargement des sauvegardes : $error';
  }

  @override
  String get backupCreatedSuccessMessage => 'Sauvegarde créée avec succès !';

  @override
  String backupCreateErrorMessage(String error) {
    return 'Échec de la création de la sauvegarde : $error';
  }

  @override
  String get backupRestoreConfirmTitle => 'Restaurer la sauvegarde';

  @override
  String get backupRestoreConfirmBody =>
      'Cela remplacera toutes les données actuelles par la sauvegarde. Êtes-vous sûr ?';

  @override
  String backupRestoreErrorMessage(String error) {
    return 'Échec de la restauration de la sauvegarde : $error';
  }

  @override
  String get backupDeleteConfirmTitle => 'Supprimer la sauvegarde';

  @override
  String get backupDeleteConfirmBody =>
      'Voulez-vous vraiment supprimer cette sauvegarde ?';

  @override
  String get backupDeletedSuccessMessage =>
      'Sauvegarde supprimée avec succès !';

  @override
  String get backupDeleteFailedMessage =>
      'Échec de la suppression de la sauvegarde';

  @override
  String backupDeleteErrorMessage(String error) {
    return 'Échec de la suppression de la sauvegarde : $error';
  }

  @override
  String get backupSavedToDownloadsMessage =>
      'Sauvegarde enregistrée dans le dossier Téléchargements.';

  @override
  String backupDownloadErrorMessage(String error) {
    return 'Échec du téléchargement de la sauvegarde : $error';
  }

  @override
  String backupShareErrorMessage(String error) {
    return 'Échec du partage de la sauvegarde : $error';
  }

  @override
  String backupImportErrorMessage(String error) {
    return 'Échec de l\'importation de la sauvegarde : $error';
  }

  @override
  String get backupRestoreSuccessTitle => 'Restauration réussie';

  @override
  String get backupRestoreSuccessBody =>
      'La base de données a été restaurée avec succès.\n\nL\'application doit redémarrer pour appliquer les modifications. Veuillez fermer et rouvrir l\'application.';

  @override
  String get backupCloseLaterButton => 'Fermer plus tard';

  @override
  String get backupCloseAppNowButton => 'Fermer l\'application maintenant';

  @override
  String get commonSuccessTitle => 'Succès';

  @override
  String get commonErrorTitle => 'Erreur';

  @override
  String get productColumnsScreenTitle =>
      'Personnaliser les détails du produit';

  @override
  String get productColumnsSavedMessage => 'Colonnes de produit enregistrées.';

  @override
  String get productColumnsIntroText =>
      'Choisissez les champs qui apparaissent sur les formulaires d\'ajout/modification de produit, la liste des produits et les lignes de facture. Le nom et le prix sont toujours obligatoires.';

  @override
  String get productColumnsNameLabel => 'Nom';

  @override
  String get productColumnsPriceLabel => 'Prix';

  @override
  String get productColumnsAlwaysRequiredSubtitle =>
      'Toujours affiché — obligatoire.';

  @override
  String get productColumnsStockLabel => 'Stock';

  @override
  String get productColumnsStockSubtitle =>
      'Désactivez si vous ne suivez jamais le stock — les produits ont alors un stock illimité par défaut.';

  @override
  String get productColumnsProductFieldsSectionTitle => 'Champs produit';

  @override
  String get productColumnsAliasNameLabel => 'Nom alternatif';

  @override
  String get productColumnsAliasNameSubtitle =>
      'Nom d\'affichage en langue locale pour les PDF/impressions.';

  @override
  String get productColumnsTaxRateLabel => 'Taux de taxe';

  @override
  String get productColumnsTaxRateSubtitle =>
      'Pourcentage de taxe par produit.';

  @override
  String get productColumnsHsnSacLabel => 'HSN/SAC';

  @override
  String get productColumnsHsnSacSubtitle => 'Champ de code HSN ou SAC.';

  @override
  String get productColumnsDescriptionLabel => 'Description';

  @override
  String get productColumnsDescriptionSubtitle =>
      'Description libre du produit.';

  @override
  String get productColumnsPurchasePriceLabel => 'Prix d\'achat';

  @override
  String get productColumnsPurchasePriceSubtitle =>
      'Prix de revient, pour le suivi des marges.';

  @override
  String get productColumnsPurchasePriceAdminOnlyLabel =>
      'Prix d\'achat : administrateurs uniquement';

  @override
  String get productColumnsPurchasePriceAdminOnlySubtitle =>
      'Masque le prix d\'achat, les marges et la valeur du stock aux utilisateurs non administrateurs.';

  @override
  String get productColumnsStockEditAdminOnlyLabel =>
      'Modification du stock : administrateurs uniquement';

  @override
  String get productColumnsStockEditAdminOnlySubtitle =>
      'Les utilisateurs non administrateurs ne peuvent pas définir ni modifier les quantités en stock, ni importer des produits depuis un CSV.';

  @override
  String get productColumnsDefaultDiscountLabel => 'Remise par défaut';

  @override
  String get productColumnsDefaultDiscountSubtitle =>
      'Remise préremplie lors de l\'ajout de ce produit à une facture.';

  @override
  String get productColumnsUnitLabel => 'Unité';

  @override
  String get productColumnsUnitSubtitle =>
      'Unité de mesure (pièces, kg, heures...).';

  @override
  String get productColumnsProductServiceTypeLabel => 'Type Produit/Service';

  @override
  String get productColumnsProductServiceTypeSubtitle =>
      'Sélecteur segmenté Produit vs Service.';

  @override
  String get productColumnsMetadataLabel => 'Métadonnées du produit';

  @override
  String get productColumnsMetadataSubtitle =>
      'Emplacement de stockage, numéro de conteneur/lot, expiration, date de fabrication, fournisseur, SKU, notes.';

  @override
  String get productColumnsMetaStorageLocationLabel =>
      'Emplacement de stockage';

  @override
  String get productColumnsMetaContainerNumberLabel => 'Numéro de conteneur';

  @override
  String get productColumnsMetaBatchNumberLabel => 'Numéro de lot';

  @override
  String get productColumnsMetaExpiryDateLabel => 'Date d\'expiration';

  @override
  String get productColumnsMetaManufactureDateLabel => 'Date de fabrication';

  @override
  String get productColumnsMetaManufactureNameLabel => 'Manufacturer Name';

  @override
  String get productColumnsMetaSupplierNameLabel => 'Nom du fournisseur';

  @override
  String get productColumnsMetaSkuCodeLabel => 'Code SKU';

  @override
  String get productColumnsMetaNotesLabel => 'Notes';

  @override
  String get productColumnsMetaMrpLabel => 'PVC';

  @override
  String get productColumnsExtraCostLabel => 'Coût supplémentaire';

  @override
  String get productColumnsExtraCostSubtitle =>
      'Frais supplémentaires fixes facultatifs sur une ligne de facture.';

  @override
  String get settingsOptionsComingSoonMessage =>
      'Options bientôt disponibles...';

  @override
  String get settingsNavCompanyInfoLabel => 'Infos entreprise';

  @override
  String get settingsNavCompaniesLabel => 'Entreprises';

  @override
  String get settingsNavTeamLabel => 'Équipe';

  @override
  String get settingsNavBackupLabel => 'Sauvegarde';

  @override
  String get settingsNavUsersLabel => 'Utilisateurs';

  @override
  String get settingsNavProductDetailsLabel => 'Détails produit';

  @override
  String get settingsNavCustomerDetailsLabel => 'Customer Details';

  @override
  String get customerDetailsScreenTitle => 'Customize Customer Details';

  @override
  String get customerDetailsSavedMessage => 'Customer details saved.';

  @override
  String get settingsNavCustomizeLabel => 'Personnaliser';

  @override
  String get settingsNavAccessibilityLabel => 'Accessibilité';

  @override
  String get settingsNavSoftwareInfoLabel => 'Infos logiciel';

  @override
  String get companyMgmtTitle => 'Gérer les entreprises';

  @override
  String get companyMgmtActiveBadge => 'Active';

  @override
  String get companyMgmtSwitchButton => 'Changer';

  @override
  String get companyMgmtSwitchConfirmTitle => 'Changer d\'entreprise ?';

  @override
  String companyMgmtSwitchConfirmBody(String name) {
    return 'Invoiso va redémarrer pour passer à « $name ».';
  }

  @override
  String get companyMgmtNewCompanyButton => '+ Nouvelle entreprise';

  @override
  String get companyMgmtNewCompanyTitle => 'Nouvelle entreprise';

  @override
  String get companyMgmtAdminAccountSectionLabel => 'Compte administrateur';

  @override
  String get companyMgmtCreateButton => 'Créer';

  @override
  String get companyMgmtDeleteButton => 'Supprimer cette entreprise';

  @override
  String companyMgmtDeleteConfirmTitle(String name) {
    return 'Supprimer « $name » ?';
  }

  @override
  String get companyMgmtDeleteConfirmBody =>
      'Cela supprime définitivement toutes les données de cette entreprise et ne peut pas être annulé. Tapez le nom de l\'entreprise pour confirmer.';

  @override
  String get companyMgmtRenameTooltip => 'Renommer';

  @override
  String get companyMgmtRenameTitle => 'Renommer l\'entreprise';

  @override
  String get companyMgmtNameTakenMessage =>
      'Une entreprise portant ce nom existe déjà';

  @override
  String companyMgmtSwitchErrorMessage(String error) {
    return 'Échec du changement d\'entreprise : $error';
  }

  @override
  String get companyMgmtSwitchRestartTitle => 'Entreprise changée';

  @override
  String get companyMgmtSwitchRestartBody =>
      'Invoiso doit redémarrer pour terminer le changement d\'entreprise. Veuillez fermer puis rouvrir l\'application.';

  @override
  String get companyMgmtCreateRestartTitle => 'Entreprise créée';

  @override
  String get companyMgmtCreateRestartBody =>
      'Votre nouvelle entreprise est prête. Veuillez fermer puis rouvrir l\'application pour continuer.';

  @override
  String get companyMgmtDeletedMessage => 'Entreprise supprimée';

  @override
  String get companyMgmtDeleteRestartTitle => 'Entreprise supprimée';

  @override
  String get companyMgmtDeleteRestartBody =>
      'L\'entreprise a été supprimée et Invoiso est passé à une autre. Veuillez fermer puis rouvrir l\'application pour continuer.';

  @override
  String get companyMgmtOnlyCompanyTooltip =>
      'Il vous faut au moins une autre entreprise avant de pouvoir supprimer celle-ci';

  @override
  String get companyMgmtHeading => 'Entreprises';

  @override
  String get companyMgmtSubtitle =>
      'Chaque entreprise conserve séparément ses propres factures, clients, stocks et paramètres.';

  @override
  String get companyMgmtPickTitle => 'Choisissez une entreprise';

  @override
  String get companyMgmtPickSubtitle =>
      'Choisissez l\'entreprise à laquelle vous connecter. Chacune a ses propres utilisateurs et données.';

  @override
  String get companyMgmtSignedInTo => 'Connecté à';

  @override
  String get companyMgmtOtherCompanies => 'Autres entreprises';

  @override
  String get companyMgmtAddAnother => 'Ajouter une autre entreprise';

  @override
  String companyMgmtCreatedOn(String date) {
    return 'Créée le $date';
  }

  @override
  String get companyMgmtSwitchSignsOutNote =>
      'Changer d\'entreprise ou en créer une vous déconnecte et revient à l\'écran de connexion.';

  @override
  String get companyMgmtSelected => 'Sélectionnée';

  @override
  String companyMgmtReadyToSignIn(String name) {
    return 'Prêt à vous connecter à $name';
  }

  @override
  String get companyMgmtContinueToSignIn => 'Continuer vers la connexion';

  @override
  String get companyMgmtRenameDeleteHint =>
      'Connectez-vous en tant qu\'administrateur d\'une entreprise pour la renommer ou la supprimer.';

  @override
  String get loginCompanyGearTooltip => 'Gérer les entreprises';

  @override
  String get loginCompanySelectorLabel => 'Entreprise';

  @override
  String get customizationEyebrowLabel => 'PERSONNALISATION';

  @override
  String get customizationHeadline => 'Adapté à votre entreprise';

  @override
  String get customizationSubtitle =>
      'Choisissez ce dont vous avez besoin et envoyez une demande. Nous vous répondrons sous 24 heures.';

  @override
  String get customizationRecommendedBadge => 'Recommandé';

  @override
  String customizationDeliveryLabel(String delivery) {
    return 'Livraison : $delivery';
  }

  @override
  String get customizationRequestButton => 'Demander';

  @override
  String get customizationFormOpenErrorMessage =>
      'Impossible d\'ouvrir le formulaire. Veuillez visiter forms.gle/LyX6Z2kBNR2BpwVu7 dans votre navigateur.';

  @override
  String get customizationDisclaimerMessage =>
      'Les prix sont indicatifs. Le devis final peut varier selon la complexité. Le paiement est perçu après accord sur le périmètre.';

  @override
  String get customizationPdfTemplateTitle => 'Modèle PDF personnalisé';

  @override
  String get customizationPdfTemplateDescription =>
      'Obtenez un modèle de facture conçu selon votre marque — vos couleurs, polices, emplacement du logo et mise en page.';

  @override
  String get customizationPdfTemplateDelivery => '2 à 5 jours';

  @override
  String get customizationCustomFieldsTitle => 'Champs personnalisés';

  @override
  String get customizationCustomFieldsDescription =>
      'Besoin de champs supplémentaires sur vos factures ? (numéro de bon de commande, code projet, service, etc.) Nous les ajouterons pour vous.';

  @override
  String get customizationCustomFieldsDelivery => '1 à 3 jours';

  @override
  String get customizationWhiteLabelTitle =>
      'Marque blanche / Suppression de la marque';

  @override
  String get customizationWhiteLabelDescription =>
      'Supprimez toute la marque Invoiso de l\'application et des PDF, et remplacez-la par l\'identité de votre entreprise.';

  @override
  String get customizationWhiteLabelDelivery => '3 à 6 jours';

  @override
  String get customizationIndustryBuildTitle =>
      'Version spécifique à un secteur';

  @override
  String get customizationIndustryBuildDescription =>
      'Besoin d\'une version adaptée à votre secteur ? (construction, conseil, commerce de détail, etc.) Nous personnaliserons le flux de travail selon vos besoins.';

  @override
  String get customizationIndustryBuildDelivery => '5 à 10 jours';

  @override
  String get accessibilityCreateInvoiceLayoutSectionTitle =>
      'Nouvelle mise en page de création de facture';

  @override
  String get accessibilityClassicLayoutLabel => 'Mise en page classique';

  @override
  String get accessibilityNewLayoutLabel => 'Nouvelle mise en page';

  @override
  String get accessibilityLayoutDescription =>
      'Choisissez quelle conception d\'écran \"Nouvelle facture\" utiliser.';

  @override
  String get accessibilityShortcutsSubtitle =>
      'Accélérez la création de factures sans toucher la souris.';

  @override
  String paymentDialogInvoiceRefLabel(String number, String customer) {
    return '#$number — $customer';
  }

  @override
  String get paymentDialogInvoiceTotalLabel => 'Total de la facture';

  @override
  String get paymentDialogAmountPaidLabel => 'Montant payé';

  @override
  String get paymentDialogHistoryTitle => 'Historique des paiements';

  @override
  String get paymentDialogNoPaymentsMessage =>
      'Aucun paiement enregistré pour le moment';

  @override
  String get paymentDialogFullyPaidExclaimMessage =>
      'Facture entièrement payée !';

  @override
  String get paymentDialogFullyPaidBannerLabel => 'Facture entièrement payée';

  @override
  String paymentDialogRecordedMessage(String symbol, String amount) {
    return 'Paiement enregistré. En attente : $symbol $amount';
  }

  @override
  String paymentDialogRecordFailedMessage(String error) {
    return 'Échec de l\'enregistrement du paiement : $error';
  }

  @override
  String get paymentWriteOffAction => 'Passer en perte';

  @override
  String get paymentWriteOffTitle => 'Passer le solde en perte';

  @override
  String paymentWriteOffBody(String amount) {
    return '$amount sera clôturé en créance irrécouvrable — non reçu. La facture et ses paiements sont conservés, et vous pourrez annuler plus tard.';
  }

  @override
  String get paymentWriteOffReasonLabel => 'Motif (facultatif)';

  @override
  String get paymentWrittenOffLabel => 'Passé en perte';

  @override
  String get paymentPartlyWrittenOffLabel => 'Passé en perte en partie';

  @override
  String get paymentCancelWriteOffAction => 'Annuler la perte';

  @override
  String paymentCancelWriteOffBody(String amount) {
    return '$amount redevient dû.';
  }

  @override
  String get paymentWriteOffDoneMessage => 'Solde passé en perte';

  @override
  String get paymentDialogDeleteTitle => 'Supprimer le paiement';

  @override
  String paymentDialogDeleteConfirmBody(String receiptNumber) {
    return 'Supprimer le reçu $receiptNumber ?\n\nCette action est irréversible.';
  }

  @override
  String get paymentDialogNewPaymentTitle => 'Nouveau paiement';

  @override
  String paymentDialogAmountFieldLabel(String symbol) {
    return 'Montant ($symbol)';
  }

  @override
  String paymentDialogMaxHelperText(String symbol, String amount) {
    return 'Max : $symbol $amount';
  }

  @override
  String get paymentDialogInvalidAmountError => 'Entrez un montant valide';

  @override
  String get paymentDialogExceedsOutstandingError => 'Dépasse le solde restant';

  @override
  String get paymentDialogMethodFieldLabel => 'Méthode de paiement';

  @override
  String get paymentDialogSelectMethodHint => 'Choisir une méthode';

  @override
  String get paymentDialogTaxCoveredLabel => 'Taxe couverte';

  @override
  String get paymentDialogAutoCalculatedHelper => 'Calculé automatiquement';

  @override
  String get paymentDialogNotesFieldLabel => 'Référence / Notes (facultatif)';

  @override
  String get paymentDialogNotesHint => 'ex. n° de chèque, ID de transaction...';

  @override
  String get paymentDialogReceiptColLabel => 'N° de reçu';

  @override
  String get paymentDialogMethodColLabel => 'Méthode';

  @override
  String get paymentDialogDownloadReceiptTooltip => 'Télécharger le reçu';

  @override
  String get paymentDialogDeletePaymentTooltip => 'Supprimer le paiement';

  @override
  String get paymentMethodCash => 'Espèces';

  @override
  String get paymentMethodBankTransfer => 'Virement bancaire';

  @override
  String get paymentMethodCheck => 'Chèque';

  @override
  String get paymentMethodOnline => 'En ligne';

  @override
  String get paymentMethodUpi => 'UPI';

  @override
  String get paymentMethodCard => 'Carte';

  @override
  String get paymentMethodOther => 'Autre';

  @override
  String get accessibilityOptionalFeaturesSectionTitle =>
      'Fonctionnalités optionnelles';

  @override
  String get accessibilityCashExchangeLabel =>
      'Service de change espèces / UPI';

  @override
  String get accessibilityCashExchangeSubtitle =>
      'Ajoute un menu Services de change d\'espèces après Nouvelle facture pour enregistrer les échanges UPI ↔ espèces, les frais de service et les mouvements d\'espèces, avec les soldes Espèces et UPI/Banque.';

  @override
  String get accessibilityReportsAdminOnlyLabel =>
      'Rapports : administrateurs uniquement';

  @override
  String get accessibilityReportsAdminOnlySubtitle =>
      'Masque le menu Rapports aux utilisateurs non administrateurs.';

  @override
  String get accessibilityAttachmentsLabel => 'Pièces jointes de facture';

  @override
  String get accessibilityAttachmentsSubtitle =>
      'Affiche l\'option Pièces jointes dans le formulaire et la liste des factures pour ajouter des photos aux factures.';

  @override
  String get accessibilityPurchaseBillsAdminOnlyLabel =>
      'Purchase Bills & Suppliers: Admins Only';

  @override
  String get accessibilityPurchaseBillsAdminOnlySubtitle =>
      'Hides the Purchase Bills and Suppliers menus from non-admin users.';

  @override
  String get cashExchangeCashLabel => 'Espèces';

  @override
  String get cashExchangeUpiBankLabel => 'UPI/Banque';

  @override
  String get cashExchangeTotalLabel => 'Solde total';

  @override
  String get cashExchangeIncomeTodayLabel =>
      'Revenus de service (aujourd\'hui)';

  @override
  String get cashExchangeIncomeMonthLabel => 'Revenus de service (ce mois-ci)';

  @override
  String get reportsServiceIncomeLabel => 'Revenus de service';

  @override
  String get reportsTxnsLabel => 'Trans.';

  @override
  String get reportsInvoiceProfitLabel => 'Bénéfice des factures';

  @override
  String get reportsTransactionsLabel => 'Transactions';

  @override
  String get reportsCashExchangeTypeLabel => 'Échange d\'espèces';

  @override
  String get reportsCountColumnLabel => 'Nombre';

  @override
  String get cashExchangeExpensesMonthLabel => 'Dépenses (ce mois-ci)';

  @override
  String get cashExchangeSetupTitle => 'Définir les soldes d\'ouverture';

  @override
  String get cashExchangeSetupMessage =>
      'Saisissez les espèces et l\'argent UPI/Banque dont vous disposez à cette date. Les paiements de factures à partir de cette date sont ajoutés aux soldes.';

  @override
  String get cashExchangeSetupAdminOnlyMessage =>
      'Demandez à un administrateur de définir les soldes d\'ouverture.';

  @override
  String get cashExchangeUpiToCash => 'UPI → Espèces';

  @override
  String get cashExchangeCashToUpi => 'Espèces → UPI';

  @override
  String get cashExchangeExpense => 'Dépense';

  @override
  String get cashExchangeWithdrawal => 'Retrait';

  @override
  String get cashExchangeBankDeposit => 'Dépôt bancaire';

  @override
  String get cashExchangeOpeningBalance => 'Solde d\'ouverture';

  @override
  String get cashExchangeAdjustment => 'Ajustement';

  @override
  String get cashExchangeInvoicePayment => 'Paiement de facture';

  @override
  String get cashExchangeAmountLabel => 'Montant';

  @override
  String get cashExchangeFeeLabel => 'Frais de service';

  @override
  String get cashExchangeFeePaidByLabel => 'Frais payés par';

  @override
  String get cashExchangeFromAccountLabel => 'Payé depuis';

  @override
  String get cashExchangeCustomerNameLabel => 'Nom du client (facultatif)';

  @override
  String get cashExchangeCustomerSearchHint =>
      'Rechercher un client ou saisir un nouveau nom';

  @override
  String get cashExchangeCustomerPhoneLabel => 'Téléphone (facultatif)';

  @override
  String get cashExchangeNotesLabel => 'Notes (facultatif)';

  @override
  String get cashExchangeDateTimeLabel => 'Date et heure';

  @override
  String get cashExchangeDateLabel => 'Date';

  @override
  String get cashExchangeCashDeltaLabel => 'Variation des espèces (+ / −)';

  @override
  String get cashExchangeUpiDeltaLabel => 'Variation UPI/Banque (+ / −)';

  @override
  String get cashExchangeDeleteTitle => 'Supprimer l\'entrée';

  @override
  String get cashExchangeDeleteMessage =>
      'Supprimer cette entrée ? Les soldes seront recalculés.';

  @override
  String get cashExchangeEditTitle => 'Modifier l\'entrée';

  @override
  String get cashExchangeEdited => 'Modifiée';

  @override
  String get cashExchangeHistoryTitle => 'Historique des modifications';

  @override
  String get cashExchangeHistoryCurrent => 'Actuelle';

  @override
  String cashExchangeHistoryEdited(String user, String date) {
    return 'Modifiée par $user · $date';
  }

  @override
  String cashExchangeHistoryDeleted(String user, String date) {
    return 'Supprimée par $user · $date';
  }

  @override
  String get cashExchangeChangeLog => 'Journal des modifications';

  @override
  String get cashExchangeDeleted => 'Supprimée';

  @override
  String get cashExchangeNoChanges => 'Aucune modification enregistrée.';

  @override
  String get cashExchangeChangeFailed =>
      'Cette entrée ne peut plus être modifiée. Elle a peut-être été supprimée, ou le délai de modification de 24 heures est dépassé.';

  @override
  String get cashExchangeEmpty => 'Aucune entrée pour cette période.';

  @override
  String get cashExchangePeriodToday => 'Aujourd\'hui';

  @override
  String get cashExchangePeriodMonth => 'Ce mois-ci';

  @override
  String get cashExchangePeriodAll => 'Depuis le début';

  @override
  String get cashExchangePeriodCustom => 'Date personnalisée';

  @override
  String get cashExchangeShowingLabel => 'Affichage';

  @override
  String get cashExchangeChangeDates => 'Modifier les dates';

  @override
  String get cashExchangeClosingBalance => 'Solde de clôture';

  @override
  String get cashExchangeShowBalances => 'Afficher les soldes';

  @override
  String get cashExchangeHideBalances => 'Masquer les soldes';

  @override
  String get cashExchangeAllTypes => 'Tous les types';

  @override
  String cashExchangeSummaryUpiToCash(
      String amount, String fee, String method) {
    return 'Le client envoie $amount par UPI/Banque • Vous donnez $amount en espèces • Frais $fee par $method';
  }

  @override
  String cashExchangeSummaryCashToUpi(
      String amount, String fee, String method) {
    return 'Le client donne $amount en espèces • Vous envoyez $amount par UPI/Banque • Frais $fee par $method';
  }

  @override
  String cashExchangeLowBalanceWarning(String balance, String account) {
    return 'Seulement $balance disponible en $account.';
  }

  @override
  String get customerInfoButtonTooltip => 'Voir les coordonnées';

  @override
  String get customerInfoButtonNoContactMessage =>
      'Aucune coordonnée disponible.';

  @override
  String get updateDialogTitle => 'Mise à jour disponible';

  @override
  String get updateDialogBodyMessage =>
      'Une nouvelle version d\'invoiso est disponible. Visitez la page de téléchargement pour obtenir la dernière version.';

  @override
  String get pageSizeA4Label => 'A4 standard';

  @override
  String get pageSizeA5Label => 'A5 standard';

  @override
  String get pageSizeA6Label => 'A6 standard';

  @override
  String get pageSizeThermal80Label => 'Papier thermique 80mm';

  @override
  String get pageSizeThermal58Label => 'Papier thermique 58mm';

  @override
  String get dateFormatDdmmyyyyLabel => 'JJ/MM/AAAA  (ex. 15/04/2026)';

  @override
  String get dateFormatMmddyyyyLabel => 'MM/JJ/AAAA  (ex. 04/15/2026)';

  @override
  String get dateFormatDdMmmyyyyLabel => 'JJ MMM AAAA  (ex. 15 avr. 2026)';

  @override
  String get dateFormatYyyymmddLabel => 'AAAA-MM-JJ  (ex. 2026-04-15)';

  @override
  String get sizeXSmallLabel => 'Très petit';

  @override
  String get sizeSmallLabel => 'Petit';

  @override
  String get sizeMediumLabel => 'Moyen';

  @override
  String get sizeLargeLabel => 'Grand';

  @override
  String get sizeXLargeLabel => 'Très grand';

  @override
  String get shortcutNewInvoiceDescription =>
      'Nouvelle facture (depuis le tableau de bord) / Réinitialiser le formulaire (dans Créer une facture)';

  @override
  String get shortcutSaveInvoiceDescription => 'Enregistrer / créer la facture';

  @override
  String get shortcutAddProductDescription => 'Ajouter un produit à la facture';

  @override
  String get shortcutAddCustomItemDescription =>
      'Ajouter un article personnalisé';

  @override
  String get shortcutPreviewPdfDescription => 'Aperçu du PDF de la facture';

  @override
  String get shortcutPrintPdfDescription =>
      'Générer / imprimer le PDF de la facture';

  @override
  String supplierMgmtLoadErrorMessage(String error) {
    return 'Échec du chargement des fournisseurs : $error';
  }

  @override
  String get supplierMgmtAddedMessage => 'Fournisseur ajouté avec succès !';

  @override
  String get supplierMgmtUpdatedMessage =>
      'Fournisseur mis à jour avec succès !';

  @override
  String supplierMgmtSaveErrorMessage(String error) {
    return 'Erreur lors de l\'enregistrement du fournisseur : $error';
  }

  @override
  String supplierMgmtOutstandingLabel(String amount) {
    return 'Solde dû : $amount';
  }

  @override
  String supplierMgmtMoveToTrashBody(String name) {
    return 'Déplacer « $name » vers la corbeille ? Les factures d\'achat existantes continueront d\'afficher le nom du fournisseur enregistré.';
  }

  @override
  String get supplierMgmtMovedToTrashMessage =>
      'Fournisseur déplacé vers la corbeille.';

  @override
  String get supplierMgmtRestoredMessage => 'Fournisseur restauré.';

  @override
  String get supplierMgmtAddSupplierButton => 'Ajouter un fournisseur';

  @override
  String get supplierMgmtTitle => 'Fournisseurs';

  @override
  String get supplierMgmtSubtitle =>
      'Gérez les fournisseurs auprès desquels vous achetez du stock';

  @override
  String get supplierMgmtSearchHint =>
      'Rechercher des fournisseurs par nom, téléphone ou GSTIN…';

  @override
  String get supplierMgmtColSupplier => 'Fournisseur';

  @override
  String get supplierMgmtColGstin => 'GSTIN';

  @override
  String supplierMgmtTotalCountLabel(int count) {
    return 'Total : $count';
  }

  @override
  String get supplierMgmtNoSuppliersYetMessage =>
      'Aucun fournisseur pour l\'instant';

  @override
  String get supplierMgmtNoSuppliersMatchMessage =>
      'Aucun fournisseur ne correspond à votre recherche';

  @override
  String get supplierMgmtAddNewTitle => 'Ajouter un nouveau fournisseur';

  @override
  String get supplierMgmtEditTitle => 'Modifier le fournisseur';

  @override
  String get supplierMgmtSaveChangesButton => 'Enregistrer les modifications';

  @override
  String get supplierMgmtTaxVatNumberLabel => 'Numéro de taxe/TVA (GSTIN)';

  @override
  String purchaseBillMgmtLoadErrorMessage(String error) {
    return 'Échec du chargement des factures d\'achat : $error';
  }

  @override
  String get purchaseBillMgmtAlreadyFullyPaidMessage =>
      'Cette facture est déjà entièrement payée.';

  @override
  String purchaseBillMgmtMoveToTrashBody(String billNumber) {
    return 'Déplacer la facture « $billNumber » vers la corbeille ? Le stock sera annulé.';
  }

  @override
  String get purchaseBillMgmtMovedToTrashMessage =>
      'Facture d\'achat déplacée vers la corbeille.';

  @override
  String get purchaseBillMgmtRestoredMessage => 'Facture d\'achat restaurée.';

  @override
  String get purchaseBillMgmtSortByTitle => 'Trier par';

  @override
  String get purchaseBillMgmtSortDateNewest => 'Date (plus récente d\'abord)';

  @override
  String get purchaseBillMgmtSortDateOldest => 'Date (plus ancienne d\'abord)';

  @override
  String get purchaseBillMgmtSortSupplierAZ => 'Fournisseur (A-Z)';

  @override
  String get purchaseBillMgmtSortSupplierZA => 'Fournisseur (Z-A)';

  @override
  String get purchaseBillMgmtSortAmountHighest =>
      'Montant (le plus élevé d\'abord)';

  @override
  String get purchaseBillMgmtSortAmountLowest =>
      'Montant (le plus bas d\'abord)';

  @override
  String get purchaseBillMgmtFilterTitle => 'Filtrer les factures d\'achat';

  @override
  String get purchaseBillMgmtPaymentStatusLabel => 'Statut de paiement';

  @override
  String get purchaseBillMgmtSearchHint =>
      'Rechercher par numéro de facture ou fournisseur…';

  @override
  String get purchaseBillMgmtNewBillButton => 'Nouvelle facture d\'achat';

  @override
  String get purchaseBillMgmtColBill => 'Facture';

  @override
  String get purchaseBillMgmtColBalance => 'Solde';

  @override
  String purchaseBillMgmtTotalCountLabel(int count) {
    return 'Total : $count';
  }

  @override
  String get purchaseBillMgmtNoBillsFoundTitle =>
      'Aucune facture d\'achat trouvée';

  @override
  String get purchaseBillMgmtCreateFirstMessage =>
      'Créez votre première facture d\'achat pour commencer';

  @override
  String get purchaseBillMgmtTryAdjustingMessage =>
      'Essayez d\'ajuster votre recherche ou vos filtres';

  @override
  String get purchaseBillMgmtTitle => 'Factures d\'achat';

  @override
  String get purchaseBillMgmtUnknownSupplierLabel => 'Fournisseur inconnu';

  @override
  String get purchaseBillMgmtNotesSectionLabel => 'Notes';

  @override
  String get purchaseBillMgmtItemsSectionLabel => 'Articles';

  @override
  String get purchaseBillMgmtGrandTotalLabel => 'Total général';

  @override
  String get purchaseBillMgmtBillDetailsTitle => 'Détails de la facture';

  @override
  String get purchaseBillMgmtExistingSupplierLabel => 'Fournisseur existant';

  @override
  String get purchaseBillMgmtWalkInSupplierLabel => 'Fournisseur occasionnel';

  @override
  String get purchaseBillMgmtSupplierRequiredLabel => 'Fournisseur *';

  @override
  String get purchaseBillMgmtBillNumberOptionalLabel =>
      'Numéro de facture (facultatif)';

  @override
  String get purchaseBillMgmtAutoGenerateHint => 'Générer automatiquement';

  @override
  String get purchaseBillMgmtBillDateRequiredLabel => 'Date de la facture *';

  @override
  String get purchaseBillMgmtPickDateTooltip => 'Choisir la date';

  @override
  String get purchaseBillMgmtAddAnyNotesHint => 'Ajouter des notes';

  @override
  String get purchaseBillMgmtAttachmentOptionalLabel =>
      'Pièce jointe (facultatif)';

  @override
  String get purchaseBillMgmtAttachFileHint => 'Joindre un fichier';

  @override
  String get purchaseBillMgmtBrowseTooltip => 'Parcourir';

  @override
  String get purchaseBillMgmtSelectSupplierMessage =>
      'Veuillez sélectionner un fournisseur ou passer en fournisseur occasionnel.';

  @override
  String get purchaseBillMgmtEnterSupplierNameMessage =>
      'Veuillez saisir le nom du fournisseur.';

  @override
  String get purchaseBillMgmtAddAtLeastOneItemMessage =>
      'Ajoutez au moins un article.';

  @override
  String get purchaseBillMgmtUpdatedMessage => 'Facture d\'achat mise à jour !';

  @override
  String get purchaseBillMgmtCreatedMessage => 'Facture d\'achat créée !';

  @override
  String get purchaseBillMgmtDraftSavedMessage =>
      'Brouillon enregistré — stock non mis à jour';

  @override
  String purchaseBillMgmtSaveErrorMessage(String error) {
    return 'Erreur lors de l\'enregistrement de la facture d\'achat : $error';
  }

  @override
  String get purchaseBillMgmtEnterNameMessage => 'Saisissez un nom';

  @override
  String get purchaseBillMgmtAddCustomItemTitle =>
      'Ajouter un article personnalisé';

  @override
  String get purchaseBillMgmtDescriptionOptionalLabel =>
      'Description (facultatif)';

  @override
  String get purchaseBillMgmtQuantityLabel => 'Quantité';

  @override
  String get purchaseBillMgmtCostPerUnitLabel => 'Coût/unité';

  @override
  String get purchaseBillMgmtCostIncludesTaxLabel =>
      'Le coût/unité inclut la taxe';

  @override
  String get purchaseBillMgmtDiscountPercentLabel => 'Remise %';

  @override
  String get purchaseBillMgmtSaleRateLabel => 'Prix de vente (PTR)';

  @override
  String get purchaseBillMgmtBatchAutoTooltip => 'Générer un numéro de lot';

  @override
  String get purchaseBillMgmtBatchRequiredMessage =>
      'Saisissez un numéro de lot';

  @override
  String get invoiceBatchPickerTitle => 'Choisir le lot';

  @override
  String invoiceBatchExpiredConfirm(String batch, String expiry) {
    return 'Le lot $batch est expiré ($expiry). Le vendre quand même ?';
  }

  @override
  String invoiceBatchShortMessage(String batch, num stock, num qty) {
    return 'Le lot $batch n\'a plus que $stock pour $qty. Répartir le reste sur les lots suivants (expiration la plus proche d\'abord) ou ajouter quand même ?';
  }

  @override
  String get invoiceBatchSplitButton => 'Répartir sur les lots';

  @override
  String get invoiceBatchChangeButton => 'Changer de lot';

  @override
  String get productBatchesTitle => 'Lots';

  @override
  String get productBatchesAddButton => 'Ajouter un lot';

  @override
  String get productBatchesEditTitle => 'Modifier le lot';

  @override
  String get productBatchesAdjustTitle => 'Ajuster le stock';

  @override
  String get productBatchesNewStockLabel => 'Nouveau stock';

  @override
  String get productBatchesReasonLabel => 'Motif (facultatif)';

  @override
  String get productBatchesOpeningStockLabel => 'Stock initial';

  @override
  String get productBatchesNumberTakenMessage =>
      'Ce produit a déjà un lot avec ce numéro';

  @override
  String get productBatchesTrackLabel => 'Suivre les lots pour ce produit';

  @override
  String get productBatchesEmptyMessage => 'Aucun lot pour l\'instant';

  @override
  String get productBatchesNegativeTooltip =>
      'Sous zéro : plus est sorti que ce lot n\'a reçu — vérifiez-le ou ajustez son stock';

  @override
  String get productBatchesManagedHelper =>
      'Total des lots — modifiez-le dans Lots';

  @override
  String get productBatchesMrpHelper =>
      'Du lot en stock qui expire en premier — non modifiable ici. Affiche 0 ou vide ? Saisissez le PVC de ce lot dans Lots.';

  @override
  String productBatchesFilterWithStock(int count) {
    return 'En stock ($count)';
  }

  @override
  String productBatchesFilterExpired(int count) {
    return 'Périmés ($count)';
  }

  @override
  String productBatchesFilterAll(int count) {
    return 'Tous ($count)';
  }

  @override
  String get productBatchesSearchHint => 'Rechercher un n° de lot';

  @override
  String get productBatchesNoMatchMessage => 'Aucun lot ne correspond.';

  @override
  String get productBatchesTrackOffTitle =>
      'Ne plus suivre les lots de ce produit ?';

  @override
  String get productBatchesTrackOffBody =>
      'Son stock devient un seul nombre modifiable sur le produit. Les lots sont conservés ; en le réactivant, l\'écart va dans OPENING.';

  @override
  String get productBatchesTrackOffButton => 'Ne plus suivre les lots';

  @override
  String get productBatchesNotTrackedMessage =>
      'Ce produit n\'est pas suivi par lot : son stock est un seul nombre.';

  @override
  String get productBatchesTrackOnButton => 'Suivre les lots';

  @override
  String get invoiceBatchNewButton => 'Nouveau lot';

  @override
  String get productMgmtExportBatchesButton => 'Exporter les lots';

  @override
  String get productMgmtCsvBatchStockNote =>
      'Le stock est ignoré pour les produits existants suivis par lot (il est tenu par lot) ; le stock d\'un nouveau produit devient son premier lot.';

  @override
  String get reportsInventoryValuationTab => 'Valorisation';

  @override
  String get reportsNearExpiryTab => 'Péremption proche';

  @override
  String get reportsBatchStockTab => 'Stock par lot';

  @override
  String reportsExpiringWithinDaysLabel(int days) {
    return 'Périment dans $days jours';
  }

  @override
  String get reportsExpiredBatchesLabel => 'Périmés';

  @override
  String reportsNearExpiryTitle(int days) {
    return 'Lots périmés ou périmant sous $days jours';
  }

  @override
  String reportsDaysOption(int days) {
    return '$days jours';
  }

  @override
  String get reportsNoNearExpiryMessage =>
      'Aucun lot périmé ou proche de la péremption sur cette période.';

  @override
  String get reportsBatchStockTitle => 'Stock par lot';

  @override
  String get reportsNoBatchStockMessage => 'Aucun lot n\'a de stock.';

  @override
  String get dashboardBatchExpiryTitle => 'Péremption des lots';

  @override
  String dashboardBatchesExpiringLabel(int count) {
    return '$count périment sous 30 jours';
  }

  @override
  String dashboardBatchesExpiredLabel(int count) {
    return '$count périmés';
  }

  @override
  String get purchaseBillMgmtEnterItemNameMessage =>
      'Saisissez un nom d\'article';

  @override
  String get purchaseBillMgmtInvalidValueMessage => 'Invalide';

  @override
  String get purchaseBillMgmtEditItemTitle => 'Modifier l\'article';

  @override
  String get purchaseBillMgmtEditItemTooltip => 'Modifier l\'article';

  @override
  String get purchaseBillMgmtRemoveItemTooltip => 'Supprimer l\'article';

  @override
  String get purchaseBillMgmtNoItemsAddedMessage =>
      'Aucun article ajouté pour l\'instant';

  @override
  String purchaseBillMgmtLastCostLabel(String amount) {
    return 'Dernier coût : $amount';
  }

  @override
  String get purchaseBillMgmtSearchProductsHint =>
      'Rechercher des produits à ajouter…';

  @override
  String get purchaseBillMgmtCustomBadgeLabel => 'Personnalisé';

  @override
  String get purchaseBillMgmtQtyDetailLabel => 'Qté';

  @override
  String get purchaseBillMgmtUnitCostDetailLabel => 'Coût unitaire';

  @override
  String purchaseBillMgmtTaxInclusiveLabel(String rate) {
    return '$rate% inclus';
  }

  @override
  String get purchaseBillMgmtNetCostDetailLabel => 'Coût net';

  @override
  String get purchaseBillMgmtEditPurchaseBillTitle =>
      'Modifier la facture d\'achat';

  @override
  String get purchaseBillMgmtUpdateSubtitle =>
      'Mettre à jour cette facture d\'achat';

  @override
  String get purchaseBillMgmtCreateSubtitle =>
      'Créer une nouvelle facture d\'achat pour votre fournisseur';

  @override
  String get purchaseBillMgmtSaveDraftButton => 'Enregistrer le brouillon';

  @override
  String get purchaseBillMgmtSavePurchaseBillButton =>
      'Enregistrer la facture d\'achat';

  @override
  String get purchaseBillMgmtSelectSupplierFromListMessage =>
      'Sélectionnez un fournisseur dans la liste';

  @override
  String get purchaseBillMgmtSearchSupplierHint => 'Rechercher un fournisseur';

  @override
  String get purchaseBillMgmtColItem => 'Article';

  @override
  String get purchaseBillMgmtColCost => 'Coût';

  @override
  String get purchaseBillMgmtColTaxPercent => 'Taxe %';

  @override
  String get purchaseBillMgmtPaymentRecordedMessage => 'Paiement enregistré.';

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
  String get deliveryNotesSettingTitle => 'Bons de livraison';

  @override
  String get deliveryNotesSettingSubtitle =>
      'Ajoute un menu Bons de livraison pour enregistrer les marchandises envoyées aux clients, depuis une facture ou avant facturation, et les convertir en factures.';

  @override
  String get accessibilityBatchStockLabel => 'Stock par lot';

  @override
  String get accessibilityBatchStockSubtitle =>
      'Gérez le stock par lot, chacun avec sa date d\'expiration et son PVC. Saisissez les lots dans les achats et choisissez le lot à la facturation (expiration la plus proche d\'abord).';

  @override
  String get batchStockEnableDialogTitle => 'Activer le stock par lot ?';

  @override
  String get batchStockEnableDialogMessage =>
      'Le stock actuel de chaque produit devient son premier lot (son numéro de lot, ou OPENING). Les services et les produits à stock illimité ne changent pas. Vous pourrez le désactiver plus tard ; les lots sont conservés.';

  @override
  String get batchStockEnableButton => 'Activer';

  @override
  String batchStockEnabledMessage(int count) {
    return 'Stock par lot activé pour $count produits';
  }

  @override
  String get deliveryNotePrefixLabel => 'Préfixe des bons de livraison';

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
  String get invoiceMgmtCancelVoidAction => 'Annuler / Invalider';

  @override
  String get invoiceMgmtDeclineReturnStockLabel =>
      'Remettre tous les articles en stock';

  @override
  String get invoiceMgmtDeclineReturnStockHint =>
      'Décochez si la marchandise n\'est pas revenue (abîmée, utilisée ou conservée).';

  @override
  String get invoiceMgmtDeclinedNoStockMessage =>
      'Vente annulée. Stock inchangé.';

  @override
  String get invoiceMgmtTrashNoStockHint =>
      'La corbeille ne remet pas le stock. Pour annuler une vente, utilisez Annuler / Invalider.';

  @override
  String get amountSeparatorLabel => 'Format des nombres';

  @override
  String get amountSeparatorNoneLabel => 'Sans séparateur  (1234567.89)';

  @override
  String get amountSeparatorInternationalLabel =>
      'International  (1,234,567.89)';

  @override
  String get amountSeparatorIndianLabel => 'Indien  (12,34,567.89)';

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
      'L\'aperçu est en cours de génération, veuillez patienter...';

  @override
  String pdfLayoutPrintError(String error) {
    return 'Erreur d\'impression : $error';
  }

  @override
  String get pdfLayoutRemoveTitle => 'Supprimer la mise en page personnalisée';

  @override
  String pdfLayoutRemoveConfirm(String name) {
    return 'Voulez-vous vraiment supprimer « $name » ? Les modèles par défaut ne peuvent pas être supprimés.';
  }

  @override
  String pdfLayoutRemovedSnackbar(String name) {
    return 'Mise en page « $name » supprimée';
  }

  @override
  String get pdfLayoutAddTitle => 'Ajouter un modèle';

  @override
  String get pdfLayoutAddSubtitle =>
      'Importez ou créez une mise en page, installez un Invoiso Template ou saisissez une clé de licence.';

  @override
  String get pdfLayoutCreateEditJsonTitle => 'Créer / modifier le JSON';

  @override
  String get pdfLayoutCreateEditJsonSubtitle =>
      'Collez ou modifiez la configuration avec une vérification en direct';

  @override
  String get pdfLayoutImportFileTitle => 'Importer depuis un fichier JSON';

  @override
  String get pdfLayoutImportFileSubtitle =>
      'Sélectionnez un fichier .json sur votre appareil';

  @override
  String get pdfLayoutSaveCurrentTitle =>
      'Enregistrer les réglages actuels comme mise en page';

  @override
  String get pdfLayoutSaveCurrentSubtitle =>
      'Créez un modèle réutilisable à partir des options actuelles';

  @override
  String get pdfLayoutDefaultName => 'Ma mise en page personnalisée';

  @override
  String get pdfLayoutDefaultDescription =>
      'Modèle personnalisé avec votre style';

  @override
  String get pdfLayoutTooLarge =>
      'La mise en page est trop volumineuse (512 Ko max).';

  @override
  String get pdfLayoutCreateFromJsonTitle =>
      'Créer une mise en page depuis un JSON';

  @override
  String get pdfLayoutEditJsonTitle => 'Modifier le JSON de la mise en page';

  @override
  String get pdfLayoutEditJsonHelp =>
      'Modifiez la configuration JSON. Un JSON invalide est refusé et ne remplace jamais la mise en page enregistrée.';

  @override
  String get pdfLayoutPreviewButton => 'Aperçu';

  @override
  String get pdfLayoutSaveApplyButton => 'Enregistrer et appliquer';

  @override
  String get pdfLayoutAppliedToPreview =>
      'Mise en page appliquée à l\'aperçu. Enregistrez les paramètres pour l\'activer.';

  @override
  String pdfLayoutCouldNotSave(String error) {
    return 'Impossible d\'enregistrer la mise en page : $error';
  }

  @override
  String get pdfLayoutJsonError => 'Erreur dans le fichier JSON';

  @override
  String pdfLayoutImportedSnackbar(String name) {
    return 'Mise en page « $name » importée avec succès !';
  }

  @override
  String get pdfLayoutSaveAsTitle =>
      'Enregistrer comme mise en page personnalisée';

  @override
  String get pdfLayoutNameLabel => 'Nom de la mise en page';

  @override
  String get pdfLayoutDescriptionLabel => 'Description';

  @override
  String get pdfLayoutSaveButton => 'Enregistrer la mise en page';

  @override
  String get pdfLayoutFallbackName => 'Mise en page personnalisée';

  @override
  String pdfLayoutSavedSnackbar(String name) {
    return 'Mise en page « $name » enregistrée !';
  }

  @override
  String get pdfLayoutAddButton => 'Ajouter un modèle';

  @override
  String get pdfLayoutInsertedSection => 'VOS MISES EN PAGE AJOUTÉES';

  @override
  String get pdfLayoutDefaultSection => 'MODÈLES PAR DÉFAUT';

  @override
  String get pdfLayoutInsertButton => 'Insérer une mise en page';

  @override
  String get pdfLayoutPreviewModePdf => 'PDF';

  @override
  String get pdfLayoutPreviewModeMock => 'Maquette';

  @override
  String get pdfLayoutGeneratingPreview =>
      'Génération d\'un aperçu d\'impression fidèle...';

  @override
  String get pdfLayoutEditTooltip => 'Modifier le JSON';

  @override
  String get pdfLayoutRemoveTooltip => 'Supprimer la mise en page ajoutée';

  @override
  String get pdfLayoutInsertedBadge => 'Ajouté';

  @override
  String get pdfLayoutPaperSizeLocked =>
      'Le format du papier est défini par le modèle personnalisé sélectionné.';

  @override
  String get pdfSettingsRepeatTableHeaderLabel =>
      'Répéter l\'en-tête du tableau sur chaque page';

  @override
  String get licencesTitle => 'Licences';

  @override
  String get licencesThisComputer => 'Cet ordinateur';

  @override
  String get licencesActivationCodeLabel => 'Code d\'activation';

  @override
  String get licencesActivationCodeHelp =>
      'Indiquez ce code lors de l\'achat d\'un modèle. Une licence fonctionne pour toutes les entreprises de cet ordinateur.';

  @override
  String get licencesCopy => 'Copier';

  @override
  String get licencesEnterKey => 'Saisir une clé de licence';

  @override
  String get licencesGetMore => 'Obtenir plus de modèles…';

  @override
  String get licencesEmpty =>
      'Aucune licence de modèle sur cet ordinateur pour l\'instant.';

  @override
  String get licencesOverdueBanner =>
      'Impossible de vérifier votre licence de modèle depuis 30 jours. Connectez-vous à internet et vérifiez maintenant, ou renouvelez hors ligne.';

  @override
  String get licencesPendingBanner =>
      'Vérification de licence en attente : les modèles payants s\'impriment avec un filigrane jusqu\'à une vérification réussie.';

  @override
  String get licencesTemplatesAll =>
      'Tous les Invoiso Templates (Template Pass)';

  @override
  String licencesLastCheck(String date) {
    return 'Dernière vérification : $date';
  }

  @override
  String licencesValidUntil(String date) {
    return 'Valable jusqu\'au $date';
  }

  @override
  String get licencesCheckNow => 'Vérifier maintenant';

  @override
  String get licencesRenewOffline => 'Renouveler hors ligne';

  @override
  String get licencesDeactivate => 'Désactiver';

  @override
  String get licencesRemove => 'Retirer';

  @override
  String get licencesDeactivateConfirm =>
      'Retirer cette licence de cet ordinateur ? La clé pourra ensuite être activée sur un autre ordinateur.';

  @override
  String get licencesDeactivated => 'Licence retirée de cet ordinateur';

  @override
  String get licencesStatusActive => 'Active';

  @override
  String get licencesStatusOverdue => 'Vérification en retard';

  @override
  String get licencesStatusPending => 'Vérification en attente';

  @override
  String get licencesStatusRevoked => 'Révoquée';

  @override
  String get licencesStatusRefunded => 'Remboursée';

  @override
  String get licencesStatusExpired => 'Expirée';

  @override
  String get licencesStatusMoved => 'Déplacée vers un autre ordinateur';

  @override
  String get licencesKeyDialogTitle => 'Saisir une clé de licence';

  @override
  String get licencesKeyLabel => 'Clé de licence';

  @override
  String get licencesEmailLabel => 'E-mail utilisé pour l\'achat';

  @override
  String get licencesEmailHelp => 'L\'e-mail auquel la licence a été envoyée';

  @override
  String get licencesKeyHelp =>
      'Collez la clé reçue après l\'achat et saisissez l\'e-mail utilisé pour l\'achat. Elle active cet ordinateur.';

  @override
  String get licencesActivate => 'Activer';

  @override
  String get licencesActivated => 'Licence activée';

  @override
  String get licencesChecked => 'Vérification des licences terminée';

  @override
  String get licencesRenewTitle => 'Renouveler hors ligne';

  @override
  String get licencesRenewStep1 =>
      '1. Envoyez-nous ce code de demande par e-mail :';

  @override
  String get licencesRenewStep2 => '2. Collez le code de renouvellement reçu :';

  @override
  String get licencesRenewCodeLabel => 'Code de renouvellement';

  @override
  String get licencesRenewed => 'Licence renouvelée';

  @override
  String get licencesStartupReminder =>
      'Impossible de vérifier votre licence de modèle depuis 30 jours. Ouvrez Paramètres → Licences pour vérifier ou renouveler hors ligne.';

  @override
  String get licenceErrInvalidKey =>
      'La clé de licence ou l\'e-mail n\'est pas correct. Vérifiez les deux et réessayez.';

  @override
  String get licenceErrActiveElsewhere =>
      'Cette clé est utilisée sur un autre ordinateur. Désactivez-la d\'abord là-bas ou sur la page de votre compte.';

  @override
  String get licenceErrBadGstin =>
      'Le GSTIN des informations de l\'entreprise n\'est pas valide. Corrigez-le et réessayez.';

  @override
  String get licenceErrBadActivationCode =>
      'Le code d\'activation de cet ordinateur a été refusé. Veuillez nous contacter.';

  @override
  String get licenceErrTooManyMoves =>
      'Cette clé a été déplacée trop souvent entre ordinateurs. Veuillez nous contacter.';

  @override
  String get licenceErrRevoked => 'Cette licence a été révoquée.';

  @override
  String get licenceErrInvalidLicence =>
      'Cette licence n\'a pas pu être vérifiée. Veuillez nous contacter.';

  @override
  String get licenceErrRefunded => 'Cette licence a été remboursée.';

  @override
  String get licenceErrExpired => 'Cette licence a expiré.';

  @override
  String get licenceErrMoved =>
      'Cette licence est maintenant active sur un autre ordinateur.';

  @override
  String get licenceErrRateLimited =>
      'Trop de tentatives. Patientez quelques minutes et réessayez.';

  @override
  String get licenceErrNetwork =>
      'Impossible de joindre le serveur de licences. Vérifiez la connexion internet et réessayez.';

  @override
  String get licenceErrInvalidRenewal =>
      'Ce code de renouvellement n\'est pas valide.';

  @override
  String get licenceErrWrongLicence =>
      'Ce code de renouvellement concerne une autre licence ou un autre ordinateur.';

  @override
  String licenceErrUnknown(String code) {
    return 'Une erreur s\'est produite ($code).';
  }

  @override
  String get storeTitle => 'Invoiso Templates';

  @override
  String get marketplaceTabTemplates => 'Modèles';

  @override
  String get storeDownload => 'Télécharger';

  @override
  String get storeSubtitle =>
      'Des modèles de facture prêts à l\'emploi. Gratuit : téléchargez-le sur la page du modèle, puis choisissez Ajouter un modèle → Installer un modèle… ici. Payant : envoyez une demande sur la page du modèle ; nous répondons avec les infos de paiement et votre clé de licence.';

  @override
  String get storeOffline =>
      'Impossible de charger la liste des modèles. Vérifiez la connexion internet.';

  @override
  String get storeOfflineCached =>
      'Vous êtes hors ligne — affichage de la dernière liste enregistrée.';

  @override
  String get marketplaceSubtitle =>
      'Des modèles de facture professionnels pour votre entreprise';

  @override
  String get marketplaceTabMine => 'Mes modèles';

  @override
  String get storeSearchHint => 'Rechercher des modèles…';

  @override
  String get storeFilterAll => 'Tous les modèles';

  @override
  String get storeFilterPaid => 'Payant';

  @override
  String get storeFeatured => 'À la une';

  @override
  String get storePreview => 'Aperçu';

  @override
  String get storeNoMatches => 'Aucun modèle ne correspond à votre recherche.';

  @override
  String get storeMineEmpty =>
      'Les modèles que vous achetez ou installez apparaissent ici.';

  @override
  String get storeSamplePdf => 'PDF d’exemple';

  @override
  String storeReviewCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count avis',
      one: '1 avis',
    );
    return '$_temp0';
  }

  @override
  String storeDownloadCount(String count) {
    return '$count téléchargements';
  }

  @override
  String get storeOpenWebsite => 'Ouvrir le site';

  @override
  String get storeFree => 'Gratuit';

  @override
  String storeOfferUntil(String date) {
    return 'Offre jusqu\'au $date';
  }

  @override
  String get storeLicensed => 'Sous licence';

  @override
  String get storeComingSoon => 'Bientôt disponible';

  @override
  String get storeBuy => 'Acheter';

  @override
  String get storeGetFree => 'Télécharger gratuitement';

  @override
  String get storeViewOnWebsite => 'Voir sur le site';

  @override
  String storeNoEmailApp(String email) {
    return 'Aucune application de messagerie trouvée. Écrivez à $email.';
  }

  @override
  String get pdfLayoutGetMoreTitle => 'Obtenir plus de modèles…';

  @override
  String get pdfLayoutGetMoreSubtitle =>
      'Parcourez Invoiso Templates et achetez un modèle';

  @override
  String get pdfStoreCardTitle => 'Plus de modèles';

  @override
  String pdfStoreCardSubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count modèles à ajouter',
      one: '1 modèle à ajouter',
      zero: 'Modèles de facture gratuits et payants',
    );
    return '$_temp0';
  }

  @override
  String get pdfLayoutEnterKeyTitle => 'Saisir une clé de licence…';

  @override
  String get pdfLayoutEnterKeySubtitle => 'Activez un modèle acheté';

  @override
  String get pdfPackInstallTitle => 'Installer un modèle…';

  @override
  String get pdfPackInstallSubtitle =>
      'Ajouter un fichier Invoiso Template (.invoiso)';

  @override
  String get pdfPackStatusFree => 'Gratuit';

  @override
  String get pdfPackStatusLicensed => 'Sous licence';

  @override
  String get pdfPackStatusPending => 'Vérification de licence en attente';

  @override
  String get pdfPackStatusUnavailable => 'Impossible à ouvrir';

  @override
  String pdfPackVersion(int version) {
    return 'Version $version';
  }

  @override
  String get pdfFixedSignatureNote =>
      'Ce modèle garde la signature à un endroit fixe : le réglage Position de la signature ne s\'applique pas.';

  @override
  String pdfPackUpdated(String name, int version) {
    return '$name mis à jour en version $version';
  }

  @override
  String pdfPackAlreadyInstalled(String name) {
    return '$name est déjà installé';
  }

  @override
  String pdfPackOlderThanInstalled(String name) {
    return 'Une version plus récente de $name est déjà installée';
  }

  @override
  String get pdfPackNotSupported =>
      'Cette version d\'Invoiso ne peut pas ouvrir les Invoiso Templates. Téléchargez l\'application officielle sur invoiso.co.in.';

  @override
  String get pdfPackNotGenuine =>
      'Ce fichier n\'est pas un modèle Invoiso authentique.';

  @override
  String get pdfPackNeedsAppUpdate =>
      'Ce modèle nécessite une version plus récente d\'Invoiso. Veuillez mettre l\'application à jour.';

  @override
  String pdfPackLicenceNeeded(String name) {
    return 'Une licence est nécessaire pour mettre à jour $name. La version installée est conservée.';
  }

  @override
  String get pdfPackInstalledTitle => 'Modèle installé';

  @override
  String pdfPackUseNow(String name) {
    return '$name est installé. L\'utiliser maintenant ?';
  }

  @override
  String get pdfPackUseButton => 'Utiliser';

  @override
  String get pdfPackLaterButton => 'Plus tard';

  @override
  String get pdfPackRemoveTooltip => 'Retirer le modèle';

  @override
  String pdfPackRemoveConfirm(String name) {
    return 'Retirer $name de cet ordinateur ? Les entreprises qui l\'utilisent imprimeront avec le modèle intégré. Vous pourrez le réinstaller plus tard.';
  }

  @override
  String pdfPackRemoved(String name) {
    return '$name retiré';
  }

  @override
  String get storeInstalled => 'Installé';

  @override
  String get pdfPackNoJsonCopy =>
      'Indisponible lorsqu\'un Invoiso Template est sélectionné';

  @override
  String get storeDownloadFromAccount => 'Télécharger depuis la page du compte';

  @override
  String licencesEndedReminder(String names, String reason) {
    return 'Licence de $names : $reason. Il ne peut plus être utilisé ; les factures utilisent le modèle intégré. Voir Paramètres → Licences.';
  }

  @override
  String get licencesStatusTrialNeedsCheck => 'Essai – connexion requise';

  @override
  String get pdfPackStatusNeedsLicence => 'Licence requise';

  @override
  String get pdfPackStatusTrialEnded => 'Essai terminé';

  @override
  String pdfPackStatusTrialUntil(String date) {
    return 'Essai · fin le $date';
  }

  @override
  String licencesTrialOfflineReminder(String names) {
    return 'Votre essai de $names nécessite une connexion internet. Connectez cet ordinateur pour continuer à l\'utiliser.';
  }

  @override
  String get settingsNavColumnLabelsLabel => 'Noms des colonnes';

  @override
  String get columnLabelsScreenTitle => 'Personnaliser les noms des colonnes';

  @override
  String get columnLabelsIntro =>
      'Renommez les en-têtes des colonnes du tableau des articles sur les factures, devis, reçus et avoirs/notes de débit. Laissez un champ vide pour garder le nom par défaut.';

  @override
  String get columnLabelsWarning =>
      'Utilisez des noms courts (20 caractères max.). Un nom long peut ne pas tenir dans la colonne et casser la mise en page de la facture, surtout en A5, A6 et sur les tickets thermiques.';

  @override
  String get columnLabelsScopeNote =>
      'S\'applique à tous les modèles, y compris ceux du Marketplace, et aux tickets thermiques. Un modèle garde son propre en-tête pour chaque champ laissé vide.';

  @override
  String get columnLabelsMetadataNote =>
      'Colonnes produit supplémentaires activées dans Paramètres de facture → Colonnes de métadonnées produit. Imprimées uniquement sur les modèles A4.';

  @override
  String get columnLabelsQtyNote =>
      'Le nom de la quantité est enregistré avec chaque nouvelle facture. Les autres noms s\'appliquent à tous les PDF, y compris les factures existantes.';

  @override
  String get columnLabelsSavedMessage => 'Noms des colonnes enregistrés.';

  @override
  String get columnLabelsSuggestionsTooltip => 'Suggestions';

  @override
  String columnLabelsDefaultHint(String name) {
    return 'Par défaut : $name';
  }

  @override
  String get columnLabelsSlNoLabel => 'Colonne numéro';

  @override
  String get columnLabelsItemLabel => 'Colonne article';

  @override
  String get columnLabelsHsnLabel => 'Colonne HSN/SAC';

  @override
  String get columnLabelsPriceLabel => 'Colonne prix';

  @override
  String get columnLabelsTaxLabel => 'Colonne taxe';

  @override
  String get columnLabelsDiscountLabel => 'Colonne remise';

  @override
  String get columnLabelsTotalLabel => 'Colonne total';

  @override
  String get authInstallationIdCopied =>
      'ID d\'installation copié dans le presse-papiers.';

  @override
  String get authCopyInstallationIdTooltip => 'Copier l\'ID d\'installation';

  @override
  String get authShareInstallationId =>
      'Partagez l\'ID d\'installation ci-dessous avec le support pour obtenir un code de réponse.';

  @override
  String get authInvalidOrExpiredCode => 'Code invalide ou expiré.';

  @override
  String authTooManyTries(String time) {
    return 'Trop d\'essais incorrects. Réessayez dans $time.';
  }

  @override
  String get authBackToLogin => 'Retour à la connexion';

  @override
  String get authLoading => 'Chargement...';

  @override
  String get authResponseCodeLabel => 'Code de réponse';

  @override
  String get authRecoveryCodeLabel => 'Code de récupération';

  @override
  String get authUsernameLabel => 'Nom d\'utilisateur';

  @override
  String get authNewPasswordMinLabel =>
      'Nouveau mot de passe (8 caractères min.)';

  @override
  String get authConfirmNewPasswordLabel => 'Confirmer le nouveau mot de passe';

  @override
  String get authPasswordTooShort =>
      'Le nouveau mot de passe doit comporter au moins 8 caractères.';

  @override
  String get authPasswordSameAsUsername =>
      'Le mot de passe ne peut pas être identique à votre nom d\'utilisateur.';

  @override
  String get authPasswordsDoNotMatch =>
      'Les mots de passe ne correspondent pas.';

  @override
  String authCompanyLine(String name) {
    return 'Entreprise : $name';
  }

  @override
  String get loginForgotUsername => 'Nom d\'utilisateur oublié ?';

  @override
  String get loginForgotPassword => 'Mot de passe oublié ?';

  @override
  String get loginCantSignIn => 'Impossible de vous connecter ?';

  @override
  String get loginFindMyUsername => 'Retrouver mon nom d\'utilisateur';

  @override
  String get loginResetMyPassword => 'Réinitialiser mon mot de passe';

  @override
  String get forgotUsernameTitle => 'Retrouver votre nom d\'utilisateur';

  @override
  String get forgotUsernameIntro =>
      'Saisissez une information que vous avez renseignée vous-même : l\'e-mail ou le téléphone de l\'entreprise (Infos entreprise), ou votre mot de passe.';

  @override
  String get forgotUsernameEmailTab => 'E-mail';

  @override
  String get forgotUsernamePhoneTab => 'Téléphone';

  @override
  String get forgotUsernamePasswordTab => 'Mot de passe';

  @override
  String get forgotUsernameEmailLabel => 'E-mail de l\'entreprise';

  @override
  String get forgotUsernamePhoneLabel => 'Téléphone de l\'entreprise';

  @override
  String get forgotUsernamePasswordLabel => 'Votre mot de passe';

  @override
  String get forgotUsernameFillField => 'Veuillez remplir le champ.';

  @override
  String get forgotUsernameNoMatch =>
      'Aucune correspondance pour cette entreprise. Vérifiez l\'entreprise choisie sur l\'écran de connexion.';

  @override
  String get forgotUsernameFoundOne => 'Votre nom d\'utilisateur est :';

  @override
  String get forgotUsernameFoundMany => 'Noms d\'utilisateur trouvés :';

  @override
  String get forgotUsernameUseThis => 'Utiliser ce nom';

  @override
  String get forgotUsernameFindButton => 'Rechercher';

  @override
  String get forgotUsernameAskSupportLink =>
      'Vous ne vous souvenez de rien de tout cela ? Demandez un code au support';

  @override
  String get forgotUsernameUseOtherLink =>
      'Utiliser l\'e-mail, le téléphone ou le mot de passe';

  @override
  String get forgotPasswordTitle => 'Réinitialiser le mot de passe';

  @override
  String get forgotPasswordRecoveryTab => 'Code de récupération';

  @override
  String get forgotPasswordSupportTab => 'Contacter le support';

  @override
  String get forgotPasswordRecoveryIntro =>
      'Saisissez votre nom d\'utilisateur et le code de récupération enregistré. Pas de code ? Choisissez « Contacter le support ».';

  @override
  String get forgotPasswordEnterUsernameAndResponse =>
      'Saisissez le nom d\'utilisateur et le code de réponse.';

  @override
  String get forgotPasswordEnterUsernameAndRecovery =>
      'Saisissez le nom d\'utilisateur et le code de récupération.';

  @override
  String get forgotPasswordStillLoading =>
      'Veuillez patienter, chargement des informations d\'installation.';

  @override
  String get forgotPasswordWrongRecovery =>
      'Nom d\'utilisateur ou code de récupération incorrect.';

  @override
  String get forgotPasswordVerified =>
      'Vérification réussie. Saisissez votre nouveau mot de passe.';

  @override
  String forgotPasswordResettingFor(String name) {
    return 'Réinitialisation d\'un accès pour : $name';
  }

  @override
  String get forgotPasswordVerify => 'Vérifier';

  @override
  String get forgotPasswordSetNew => 'Définir le nouveau mot de passe';

  @override
  String get forgotPasswordResetDone =>
      'Mot de passe réinitialisé. Veuillez vous connecter.';

  @override
  String get forgotPasswordResetFailed =>
      'Échec de la réinitialisation. Veuillez réessayer.';

  @override
  String get recoveryCodePromptTitle => 'Créez votre code de récupération';

  @override
  String get recoveryCodePromptBody =>
      'Si vous oubliez votre mot de passe, un code de récupération vous permet de le réinitialiser vous-même, sans contacter le support. Cela prend une minute.';

  @override
  String get recoveryCodeLater => 'Plus tard';

  @override
  String get recoveryCodeCreateNow => 'Créer maintenant';

  @override
  String get recoveryCodeTitle => 'Votre code de récupération';

  @override
  String recoveryCodeIntro(String username) {
    return 'Si vous oubliez le mot de passe de « $username », utilisez ce code dans Mot de passe oublié pour en définir un nouveau. Il n\'est affiché qu\'une seule fois : enregistrez-le maintenant.';
  }

  @override
  String get recoveryCodeCopy => 'Copier le code';

  @override
  String get recoveryCodeCopied =>
      'Code de récupération copié dans le presse-papiers.';

  @override
  String get recoveryCodeSaveTxt => 'Enregistrer en .txt';

  @override
  String get recoveryCodeSaveDialogTitle =>
      'Enregistrer le code de récupération';

  @override
  String get recoveryCodeSaved => 'Enregistré.';

  @override
  String recoveryCodeSaveFailed(String error) {
    return 'Impossible d\'enregistrer le fichier : $error';
  }

  @override
  String recoveryCodePrintFailed(String error) {
    return 'Impossible d\'imprimer : $error';
  }

  @override
  String get recoveryCodeWarning =>
      'Gardez-le secret : toute personne ayant ce code peut réinitialiser ce mot de passe. Créer un nouveau code désactive celui-ci.';

  @override
  String get recoveryCodeSavedCheckbox => 'J\'ai enregistré ce code';

  @override
  String get recoveryCodeContinue => 'Continuer';

  @override
  String get recoveryCodeFileTitle => 'Code de récupération Invoiso';

  @override
  String recoveryCodeFileUsername(String name) {
    return 'Nom d\'utilisateur : $name';
  }

  @override
  String recoveryCodeFileCode(String code) {
    return 'Code : $code';
  }

  @override
  String recoveryCodeFileCreated(String date) {
    return 'Créé le : $date';
  }

  @override
  String get recoveryCodeFileHowTo =>
      'Mot de passe oublié ? Sur l\'écran de connexion, appuyez sur « Mot de passe oublié ? » et utilisez ce code.';

  @override
  String get recoveryCodeFilePrivate =>
      'Gardez-le secret : toute personne ayant ce code peut réinitialiser ce mot de passe.';

  @override
  String get userMgmtRecoveryCodeButton => 'Code de récupération';

  @override
  String get userMgmtNewRecoveryCodeTitle =>
      'Créer un nouveau code de récupération ?';

  @override
  String get userMgmtNewRecoveryCodeBody =>
      'Vous avez déjà un code de récupération. Un nouveau code désactive l\'ancien.';

  @override
  String get userMgmtNewRecoveryCodeConfirm => 'Créer un nouveau code';

  @override
  String invoiceMgmtRestoreSourceCancelledDeliveryNote(String number) {
    return 'Le bon de livraison n°$number a été annulé après la mise à la corbeille de cette facture. La facture sera restaurée, mais le bon de livraison reste annulé et ne lui sera pas lié.';
  }

  @override
  String invoiceMgmtRestoreSourceDeclinedQuotation(String number) {
    return 'Le devis n°$number a été refusé après la mise à la corbeille de cette facture. La facture sera restaurée, mais le devis reste refusé et ne lui sera pas lié.';
  }

  @override
  String get cloudOfflineBanner =>
      'Pas de connexion internet — impossible d\'enregistrer les modifications pour le moment';

  @override
  String get cloudNotSentMessage =>
      'Pas de connexion internet — rien n\'a été envoyé. Réessayez une fois de nouveau en ligne.';

  @override
  String get cloudUnknownOutcomeMessage =>
      'Connexion perdue avant la réponse du serveur. Si vous enregistriez quelque chose, vérifiez s\'il a été enregistré avant de réessayer.';

  @override
  String cloudImportStoppedMessage(int done, int total) {
    return '$done sur $total importés avant la coupure de la connexion.';
  }

  @override
  String cloudImportStoppedAtLeastMessage(int done, int total) {
    return 'Au moins $done sur $total importés avant la coupure de la connexion.';
  }

  @override
  String get cloudImportAgainMessage =>
      'Importez à nouveau le même fichier une fois en ligne : les lignes déjà importées apparaissent comme doublons — choisissez Écraser pour qu\'elles soient enregistrées en entier.';

  @override
  String get cloudImportUnmatchedCustomersMessage =>
      'Les clients sans e-mail ni téléphone ne peuvent pas être reconnus : vérifiez d\'abord la liste.';

  @override
  String get cloudImportUnmatchedSuppliersMessage =>
      'Les fournisseurs sans GSTIN, téléphone ni e-mail ne peuvent pas être reconnus : vérifiez d\'abord la liste.';

  @override
  String get accessibilityMarkupLabel => 'Coût et majoration';

  @override
  String get accessibilityMarkupSubtitle =>
      'Calcule le prix de vente à partir du coût : saisissez un % de majoration et le prix est rempli. Jamais imprimé sur les factures.';

  @override
  String get fieldMarkupPercentLabel => 'Majoration %';

  @override
  String get fieldLineCostLabel => 'Coût (hors taxe)';

  @override
  String get fieldNotOnInvoiceHelper => 'Non affiché sur la facture';

  @override
  String get accessibilityIdleLogoutLabel => 'Déconnexion en cas d\'inactivité';

  @override
  String get accessibilityIdleLogoutSubtitle =>
      'Déconnecte après cette durée sans clic, touche ni défilement. Le travail non enregistré est perdu. Aucun = rester connecté.';

  @override
  String accessibilityIdleLogoutMinutes(int count) {
    return '$count minutes';
  }

  @override
  String get accessibilityIdleLogoutOneHour => '1 heure';

  @override
  String get backupAutoTitle => 'Sauvegarde automatique';

  @override
  String get backupAutoOff => 'Désactivée';

  @override
  String get backupAutoHourly => 'Toutes les heures';

  @override
  String get backupAutoDaily => 'Tous les jours';

  @override
  String get backupAutoWeekly => 'Toutes les semaines';

  @override
  String get backupAutoMonthly => 'Tous les mois';

  @override
  String backupAutoDayOfMonth(int day) {
    return 'Jour $day';
  }

  @override
  String get backupAutoNote =>
      'S\'exécute lorsque l\'application est ouverte ; si l\'une est manquée, vous êtes averti à la prochaine connexion. Les 5 plus récentes sont conservées, plus une pour chacun des 7 derniers jours. Les sauvegardes que vous créez ne sont jamais supprimées.';

  @override
  String get backupAutoNoneYet =>
      'Aucune sauvegarde automatique pour le moment';

  @override
  String backupAutoLast(String date) {
    return 'Dernière sauvegarde automatique : $date';
  }

  @override
  String backupAutoFailedMessage(String error) {
    return 'Échec de la sauvegarde automatique : $error';
  }

  @override
  String get backupMissedTitle => 'Sauvegarde manquée';

  @override
  String get backupFailedTitle => 'Échec de la sauvegarde';

  @override
  String backupMissedBody(String date) {
    return 'La sauvegarde automatique prévue pour $date n\'a pas été faite, car cette entreprise n\'était pas ouverte dans l\'application à ce moment-là.';
  }

  @override
  String get backupNowQuestion => 'Voulez-vous sauvegarder maintenant ?';

  @override
  String get backupNowButton => 'Sauvegarder maintenant';
}
