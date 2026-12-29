import 'package:flutter/widgets.dart';

import '../../l10n/generated/app_localizations.dart';

/// Localized display name for a NewsAPI category id.
String categoryName(BuildContext context, String id) {
  final l10n = AppLocalizations.of(context);
  switch (id) {
    case 'business':
      return l10n.business;
    case 'entertainment':
      return l10n.entertainment;
    case 'health':
      return l10n.health;
    case 'science':
      return l10n.science;
    case 'sports':
      return l10n.sports;
    case 'technology':
      return l10n.technology;
    case 'general':
    default:
      return l10n.general;
  }
}
