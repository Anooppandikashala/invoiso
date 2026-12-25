<div align="center">
  <img src="landing/assets/images/logo.svg" alt="Invoiso Logo" width="200" />

  <h1>Invoiso</h1>

  <p><strong>Free offline invoice &amp; billing software for Windows, Linux &amp; macOS</strong></p>
  <p>Create professional PDF invoices, track payments, manage customers, products and inventory — offline-first. Built for small businesses, shops and freelancers. No subscription, no cloud, no account needed.</p>

  <p>
    <a href="https://github.com/Anooppandikashala/invoiso/releases/latest">
      <img src="https://img.shields.io/github/v/release/Anooppandikashala/invoiso?label=Latest%20Release&color=4f8ef7" alt="Latest Release" />
    </a>
    <img src="https://img.shields.io/badge/Platform-Windows%20%7C%20Linux%20%7C%20macOS-blue" alt="Platform" />
    <img src="https://img.shields.io/badge/License-MIT-green" alt="License" />
    <img src="https://img.shields.io/badge/Flutter-3.x-02569B?logo=flutter" alt="Flutter" />
    <img src="https://img.shields.io/badge/Price-Free-brightgreen" alt="Free" />
  </p>

  <p>
    <a href="https://www.producthunt.com/products/invoiso?embed=true&utm_source=badge-featured&utm_medium=badge&utm_campaign=badge-invoiso" target="_blank" rel="noopener noreferrer"><img alt="Invoiso - Free Offline Invoice &amp; Billing Software for all. | Product Hunt" width="250" height="54" src="https://api.producthunt.com/widgets/embed-image/v1/featured.svg?post_id=1105229&theme=light&t=1774412242179" /></a>
    &nbsp;
    <a href="https://www.shipit.buzz/products/invoiso?ref=badge" target="_blank" rel="noopener noreferrer"><img src="https://www.shipit.buzz/api/products/invoiso/badge?theme=light" alt="Featured on Shipit" height="54" /></a>
    &nbsp;
    <a href="https://sourceforge.net/projects/invoiso/" target="_blank" rel="noopener noreferrer"><img src="https://sourceforge.net/cdn/syndication/badge_img/4068440/oss-rising-star-black" alt="SourceForge OSS Rising Star" height="54" /></a>
  </p>

  <p>
    <a href="https://invoiso.co.in/">🌐 Website</a> &nbsp;·&nbsp;
    <a href="https://invoiso.co.in/download.html">⬇️ Download</a> &nbsp;·&nbsp;
    <a href="https://invoiso.co.in/faq.html">❓ FAQ</a> &nbsp;·&nbsp;
    <a href="https://github.com/Anooppandikashala/invoiso/issues">🐛 Report a Bug</a>
  </p>

  <p>
    <a href="https://github.com/sponsors/anooppandikashala">
      <img src="https://img.shields.io/badge/Sponsor-%E2%9D%A4-ea4aaa?logo=github-sponsors&logoColor=white" alt="Sponsor on GitHub" />
    </a>
    &nbsp;
    <a href="https://buymeacoffee.com/anoopp">
      <img src="https://img.shields.io/badge/Buy%20Me%20a%20Coffee-support-FFDD00?logo=buy-me-a-coffee&logoColor=black" alt="Buy Me a Coffee" />
    </a>
  </p>

  <br/>

  <img src="landing/assets/images/invoiso_banner.webp" alt="Invoiso — Free Offline Invoice &amp; Billing Software for Windows, Linux and macOS" width="100%" />
</div>

---

## 🤝 Acknowledgements & QA
Special thanks to [sparsh1220](https://github.com/sparsh1220) for thoroughly testing the end product and ensuring its stability.

## ✨ Features

### Invoicing
- **Offline-first** — All data stored locally in SQLite. The app checks for updates on launch and sends an anonymous install heartbeat (no personal data); both can be turned off in Settings.
- **Invoices, Quotations & Drafts** — Create invoices and quotations, save drafts, convert a quotation to an invoice, clone, decline or cancel/void.
- **PDF Invoice Generation** — Built-in Classic, Modern, Minimal, Compact, Executive and Grid Classic templates; A4/A5/A6, landscape, text size, page margins and letterhead space.
- **Template Marketplace** — Optional extra invoice templates from the in-app Marketplace; the app itself stays free.
- **Thermal Receipts** — Print receipts to thermal printers (PDF and ESC/POS).
- **Discounts & Charges** — Per-line (% or fixed) and invoice-level discounts, extra charges, round off.
- **Invoice Photos & Private Notes** — Attach photos (optionally printed on the PDF) and keep notes that never print.
- **Credit & Debit Notes** — Product returns as credit notes, with optional debit notes.
- **Bulk Actions** — Multi-select invoices to bulk export CSV, generate PDFs, or move to trash.
- **Soft Delete / Trash** — Deleted invoices go to a recoverable Trash view.

### Payment Tracking
- **Payment Recording** — Record partial or full payments (Cash, UPI, Card and more), including while creating an invoice.
- **Payment Status** — Automatic Unpaid / Partial / Paid tracking with colour-coded chips.
- **Bulk Settlement** — Settle several invoices of one customer in one payment.
- **Write Off** — Write off unrecoverable balances as bad debt.
- **Payment Receipts** — Download a professional PDF receipt for every payment.
- **PDF Payment Summary** — Invoice PDFs show Amount Paid, Amount Due, and a PAID IN FULL stamp.

### Finance & Compliance
- **Multi-Currency** — Over 150 currencies, stored per invoice, with amounts in words. Reports are shown per currency — amounts in different currencies are never added together, as no exchange-rate conversion is performed.
- **GST Ready** — GSTIN, HSN/SAC, CGST/SGST/IGST, Place of Supply, reverse charge, decimal tax rates and GST on charges.
- **GSTR-1 & GSTR-3B** — GSTR-1 export in the GST Offline Tool Excel layout and a GSTR-3B summary.
- **International Tax** — Show your own tax ID label and number on PDFs.
- **Payment QR** — Embed a UPI QR code or your own uploaded payment QR images in PDFs.

### Purchases & Inventory
- **Suppliers & Purchase Bills** — Record purchase bills and supplier payments; stock and purchase prices update automatically.
- **Product & Inventory Management** — SKU, units, low-stock limits, stock checks on save.

### Reports
- **Reports Dashboard** — Revenue, Collections, Receivables, Written Off, Tax, Purchases and Payables.
- **Top Customers & Products** — Ranked by revenue and invoice count.
- **Invoice Status Report** — Paid, unpaid, and overdue invoices with filter chips.
- **Customer & Supplier Statements** — Customer statements (with PDF) and supplier statements.
- **CSV Export** — One-click CSV export on every report tab.

### Data Management
- **Multiple Companies** — Separate company files with a quick company switcher.
- **Customer Management** — Ship To address, date of birth/age/gender and custom fields.
- **CSV Import / Export** — Products, customers and suppliers, with preview and sample files.
- **Backup & Restore** — One-click per-company backup to any location on your machine.

### Security & Access Control
- **Multi-User Login** — Username and password authentication with session timeout.
- **Role-Based Access** — Admin and standard user roles; purchase prices, stock edits and reports can be limited to admins.
- **Admin-Only Actions** — Company settings, PDF settings, backup/restore, and all deletes restricted to admins. Reports and Purchase Bills access can also be restricted to admins in Settings (off by default).
- **Password Reset** — Forced password change on first login and self-service forgot-password reset.

### General
- **Languages** — English, Hindi, Spanish, French, Chinese, Nepali and Tibetan.
- **No Registration** — No account, no email, no cloud sync required.
- **Free Forever** — MIT licensed, open source.

---

## 📸 Screenshots

<div align="center">

| Dashboard | Create Invoice | Invoice PDF |
|:---------:|:--------------:|:-----------:|
| ![Dashboard](landing/assets/images/screenshots/dashboard.png) | ![Create Invoice](landing/assets/images/screenshots/create_new_invoice1.png) | ![Invoice PDF](landing/assets/images/screenshots/invoice_pdf_view.png) |

| Classic Template | Modern Template | Minimal Template |
|:---------------:|:---------------:|:----------------:|
| ![Classic](landing/assets/images/screenshots/template_classic.png) | ![Modern](landing/assets/images/screenshots/template_modern.png) | ![Minimal](landing/assets/images/screenshots/template_minimal.png) |

| Reports Dashboard | Invoice Status Report | Customer Statement |
|:-----------------:|:---------------------:|:------------------:|
| ![Reports](landing/assets/images/screenshots/report_screen_with_multiple_types.png) | ![Invoice Status](landing/assets/images/screenshots/report_invoice_status.png) | ![Customer Statement](landing/assets/images/screenshots/report_customer_wise_statement.png) |

</div>

---

## 🔐 Default Login

| Username | Password |
|----------|----------|
| `admin`  | `admin`  |

> You will be prompted to change the password on first login.

---

## ⬇️ Download

**Latest version:** see [GitHub Releases](https://github.com/Anooppandikashala/invoiso/releases/latest)

| Platform | Format | Link |
|----------|--------|------|
| **Windows** | `.exe` Installer | [Download](https://invoiso.co.in/download.html) |
| **Linux** | `.AppImage` (portable) | [Download](https://invoiso.co.in/download.html) |
| **Linux** | `.deb` Package | [Download](https://invoiso.co.in/download.html) |
| **macOS** | `.dmg` Installer | [GitHub Releases](https://github.com/Anooppandikashala/invoiso/releases/latest) |

### Linux Quick Install

Use the DEB option for Ubuntu 22.04 or 24.04:

```bash
curl -fsSL https://invoiso.co.in/install.sh | bash -s -- --deb
```

Use the AppImage option for other Linux distributions or when you want a portable app:

```bash
curl -fsSL https://invoiso.co.in/install.sh | bash -s -- --appimage
```

The quick-install script downloads the latest release from GitHub. DEB installs through `apt-get`; AppImage is saved to `~/Applications`.

> **Verify before you install:** every GitHub release publishes a `SHA256SUMS` file (plus an SBOM listing the app's dependencies) alongside the installers. Before running the installer, download the installer file and `SHA256SUMS` from the [GitHub releases page](https://github.com/Anooppandikashala/invoiso/releases/latest) into the same folder and check the hash:
>
> ```bash
> sha256sum -c SHA256SUMS
> ```
>
> Only install if the hash matches. The quick-install script itself does not verify the download yet — verify the file yourself first, or install from the release page directly.

> Always download from the [official website](https://invoiso.co.in/download.html) or the [GitHub releases page](https://github.com/Anooppandikashala/invoiso/releases/latest).

---

## 🛠️ Build from Source

### Prerequisites

- [Flutter SDK](https://flutter.dev/docs/get-started/install) 3.x (Dart SDK `>=3.3.3 <4.0.0`)
- Linux: `clang`, `cmake`, `ninja-build`, `libgtk-3-dev`
- Windows: Visual Studio 2022 with "Desktop development with C++" workload
- macOS: Xcode 14+, CocoaPods

### Steps

```bash
# 1. Clone the repository
git clone https://github.com/Anooppandikashala/invoiso.git
cd invoiso

# 2. Install dependencies
flutter pub get

# 3. Run in debug mode
flutter run -d linux      # Linux
flutter run -d windows    # Windows
flutter run -d macos      # macOS

# 4. Build a release binary
flutter build linux --release    # Linux
flutter build windows --release  # Windows
flutter build macos --release    # macOS
```

Output locations:
- **Linux:** `build/linux/x64/release/bundle/`
- **Windows:** `build/windows/x64/runner/Release/`
- **macOS:** `build/macos/Build/Products/Release/invoiso.app`

---

## 🏗️ Tech Stack

| Layer | Technology |
|-------|-----------|
| Framework | [Flutter](https://flutter.dev) 3.x (Dart) |
| Database | SQLite via [sqflite](https://pub.dev/packages/sqflite) + [sqflite_common_ffi](https://pub.dev/packages/sqflite_common_ffi) |
| PDF Generation | [pdf](https://pub.dev/packages/pdf) + [printing](https://pub.dev/packages/printing) |
| PDF Preview | [syncfusion_flutter_pdfviewer](https://pub.dev/packages/syncfusion_flutter_pdfviewer) |
| QR Codes | [qr](https://pub.dev/packages/qr) |
| State Management | [flutter_riverpod](https://pub.dev/packages/flutter_riverpod) |
| File Picker | [file_picker](https://pub.dev/packages/file_picker) |
| CSV Export | [csv](https://pub.dev/packages/csv) |
| File Sharing | [share_plus](https://pub.dev/packages/share_plus) |
| Image Processing | [image](https://pub.dev/packages/image) |
| Window Management | [window_manager](https://pub.dev/packages/window_manager) |
| Security | [crypto](https://pub.dev/packages/crypto) |

---

## 📁 Project Structure

```
lib/
├── main.dart                        # App entry point and window setup
├── backup/                          # Backup and restore logic
├── common/                          # Shared enums, constants, colours, currencies, GST utils
├── database/                        # SQLite init, migrations, CRUD services
├── domain/                          # Invoice/bill totals, statements, ageing
├── l10n/                            # Localisation strings
├── models/                          # Invoice, payment, customer, product, user models
├── providers/                       # Riverpod state providers
├── repositories/                    # Data access layer
├── screens/                         # Login, dashboard, invoice, settings, admin screens
├── services/                        # PDF, receipt, export, update services
├── theme/                           # App theme
├── utils/                           # Logging, formatting, passwords, sessions, errors
└── widgets/                         # Shared dialogs, buttons, update UI
```

---

## 🤝 Contributing

Contributions, bug reports, and feature requests are welcome.

1. **Fork** the repository
2. **Create** a feature branch: `git checkout -b feature/your-feature`
3. **Commit** your changes: `git commit -m "Add your feature"`
4. **Push** to the branch: `git push origin feature/your-feature`
5. **Open a Pull Request**

For bug reports and feature requests, please use [GitHub Issues](https://github.com/Anooppandikashala/invoiso/issues).

---

## 📄 License

Invoiso is released under the [MIT License](LICENSE).<br>
Copyright © 2025–present [Anoop Pandikashala](https://github.com/Anooppandikashala)

---

<div align="center">
  <p>If Invoiso saves you time, consider supporting its development.</p>

  [![Buy Me a Coffee](https://img.buymeacoffee.com/button-api/?text=Buy%20me%20a%20coffee&emoji=☕&slug=anoopp&button_colour=FFDD00&font_colour=000000&font_family=Cookie&outline_colour=000000&coffee_colour=ffffff)](https://www.buymeacoffee.com/anoopp)
</div>
