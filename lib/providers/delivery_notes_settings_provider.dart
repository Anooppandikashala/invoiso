import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Whether the Delivery Notes (challans) feature is shown. Live provider
/// state so toggling it in Settings > Accessibility updates the dashboard
/// immediately (mirrors returns_settings_provider).
final deliveryNotesEnabledProvider = StateProvider<bool>((ref) => false);
