import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:invoiso/common/app_config.dart';
import 'package:invoiso/common/constants.dart';
import 'package:invoiso/l10n/app_localizations.dart';
import 'package:url_launcher/url_launcher.dart';

/// Opens a support link in the browser. If that fails, shows the link with a
/// Copy button.
Future<void> openSupportLink(BuildContext context, String url) async {
  final opened =
      await launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication)
          .catchError((_) => false);
  if (opened || !context.mounted) return;
  final l10n = AppLocalizations.of(context)!;
  final messenger = ScaffoldMessenger.of(context);
  await showDialog<void>(
    context: context,
    builder: (ctx) => AlertDialog(
      title: Text(l10n.supportInvoisoTitle),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(l10n.supportLinkFailedMessage),
          const SizedBox(height: 12),
          SelectableText(url),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(ctx),
          child: Text(l10n.actionClose),
        ),
        FilledButton(
          onPressed: () async {
            await Clipboard.setData(ClipboardData(text: url));
            if (ctx.mounted) Navigator.pop(ctx);
            messenger.showSnackBar(
                SnackBar(content: Text(l10n.copiedToClipboardMessage(url))));
          },
          child: Text(l10n.copyToClipboardTooltip),
        ),
      ],
    ),
  );
}

/// The three ways to support Invoiso, same links and order as the website.
/// UPI opens our pay page: a QR to scan on computers, "Open UPI app" on phones.
Future<void> showSupportDialog(BuildContext context) => showDialog<void>(
      context: context,
      builder: (ctx) {
        final l10n = AppLocalizations.of(ctx)!;
        return AlertDialog(
          scrollable: true,
          title: Text(l10n.supportInvoisoTitle),
          content: SizedBox(
            width: 380,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(l10n.supportInvoisoMessage),
                const SizedBox(height: 16),
                _SupportRow(
                  logo: _coffeeLogo,
                  logoColor: _coffeeYellow,
                  label: l10n.buyMeCoffeeLabel,
                  hint: l10n.supportCoffeeHint,
                  url: AppConfig.buyMeCoffee,
                ),
                const SizedBox(height: 8),
                _SupportRow(
                  logo: _heart,
                  label: l10n.supportGithubLabel,
                  hint: l10n.supportGithubHint,
                  url: AppConfig.githubSponsors,
                ),
                const SizedBox(height: 8),
                _SupportRow(
                  logo: _upiLogo,
                  label: l10n.supportUpiLabel,
                  hint: l10n.supportUpiHint,
                  url: AppConfig.upiSupport,
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: Text(l10n.actionClose),
            ),
          ],
        );
      },
    );

const _coffeeYellow = Color(0xFFFFDD00);
const _heart = Icon(Icons.favorite, color: Color(0xFFDB61A2), size: 20);
final _coffeeLogo = SvgPicture.asset('assets/images/bmc_logo.svg', height: 20);
final _upiLogo = SvgPicture.asset('assets/images/upi.svg', height: 14);

class _SupportRow extends StatelessWidget {
  final Widget logo;
  final Color logoColor;
  final String label;
  final String hint;
  final String url;

  const _SupportRow({
    required this.logo,
    this.logoColor = Colors.white, // logos are drawn for a light background
    required this.label,
    required this.hint,
    required this.url,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return OutlinedButton(
      style: OutlinedButton.styleFrom(
        padding: const EdgeInsets.all(12),
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppBorderRadius.xsmall)),
      ),
      onPressed: () => openSupportLink(context, url),
      child: Row(
        children: [
          Container(
            width: 68,
            height: 36,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: logoColor,
              borderRadius: BorderRadius.circular(6),
              border: Border.all(color: scheme.outlineVariant),
            ),
            child: logo,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label,
                    style: TextStyle(
                        fontSize: AppFontSize.small,
                        fontWeight: FontWeight.w600,
                        color: scheme.onSurface)),
                Text(hint,
                    style: TextStyle(
                        fontSize: AppFontSize.xsmall,
                        color: scheme.onSurfaceVariant)),
              ],
            ),
          ),
          Icon(Icons.open_in_new, size: 16, color: scheme.onSurfaceVariant),
        ],
      ),
    );
  }
}

/// The same three options as buttons, for the Software Info page.
class SupportButtons extends StatelessWidget {
  const SupportButtons({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final light = FilledButton.styleFrom(
      backgroundColor: Colors.white,
      foregroundColor: const Color(0xFF24292F),
      side: BorderSide(color: Theme.of(context).colorScheme.outlineVariant),
    );
    return Wrap(
      alignment: WrapAlignment.center,
      spacing: 12,
      runSpacing: 12,
      children: [
        FilledButton.icon(
          style: FilledButton.styleFrom(
            backgroundColor: _coffeeYellow,
            foregroundColor: Colors.black,
          ),
          icon: _coffeeLogo,
          label: Text(l10n.buyMeCoffeeLabel,
              style: const TextStyle(fontFamily: 'Cookie', fontSize: 22)),
          onPressed: () => openSupportLink(context, AppConfig.buyMeCoffee),
        ),
        FilledButton.icon(
          style: light,
          icon: _heart,
          label: Text(l10n.supportGithubLabel),
          onPressed: () => openSupportLink(context, AppConfig.githubSponsors),
        ),
        FilledButton.icon(
          style: light,
          icon: _upiLogo,
          label: Text(l10n.supportUpiLabel),
          onPressed: () => openSupportLink(context, AppConfig.upiSupport),
        ),
      ],
    );
  }
}
