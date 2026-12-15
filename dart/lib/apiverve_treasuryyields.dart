/// Treasury Yields API client for Dart/Flutter
///
/// Treasury Yields provides current and historical US Treasury constant-maturity market yields across the full curve (1-month through 30-year), plus TIPS real yields. Every plan gets today's full nominal curve. Paid plans add history back to 1990 (any trading day, or a month's closing curve), TIPS real yields, day-over-day changes, curve spreads, inversion flags, the curve's shape and breakeven inflation.
///
/// For more information, visit: https://apiverve.com/marketplace/treasuryyields?utm_source=dart&utm_medium=referral&utm_content=readme
library apiverve_treasuryyields;

export 'src/client.dart';
export 'src/models.dart';
