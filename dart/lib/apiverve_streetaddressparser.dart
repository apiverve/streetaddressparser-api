/// Street Address Parser API client for Dart/Flutter
///
/// Street Address Parser is an address parsing API that breaks raw US street addresses into structured location components. Pass any single-line address string to extract the building number, directional, street name, street type, unit, city, state abbreviation, and postal code. Set standardize=true to get the address type (street, PO box or intersection) free, and on paid plans the mailing-format delivery line, last line and ZIP+4.
///
/// For more information, visit: https://apiverve.com/marketplace/streetaddressparser?utm_source=dart&utm_medium=referral&utm_content=readme
library apiverve_streetaddressparser;

export 'src/client.dart';
export 'src/models.dart';
