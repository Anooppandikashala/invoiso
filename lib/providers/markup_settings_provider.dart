import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Whether the Markup % fields are shown. Live provider state so toggling it
/// in Settings > Accessibility applies immediately (mirrors
/// attachments_settings_provider).
final markupEnabledProvider = StateProvider<bool>((ref) => false);
