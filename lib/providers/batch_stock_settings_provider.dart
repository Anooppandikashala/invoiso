import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Whether batch-wise stock is on (BatchStockPlan.md). Live provider state so
/// purchase / invoice screens follow the Settings > Accessibility toggle
/// without a restart (mirrors delivery_notes_settings_provider).
final batchStockModeProvider = StateProvider<bool>((ref) => false);
