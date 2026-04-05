import 'package:intl/intl.dart';

extension StringExtensions on String {
  // Validation Extensions
  bool get isNullOrEmpty => isEmpty;
  
  bool get isNotNullOrEmpty => isNotEmpty;
  
  bool get isValidEmail {
    final emailRegExp = RegExp(
      r'^[a-zA-Z0-9.!#$%&'*+/=?^_`{|}~-]+@[a-zA-Z0-9](?:[a-zA-Z0-9-]{0,253}[a-zA-Z0-9])?(?:\.[a-zA-Z0-9](?:[a-zA-Z0-9-]{0,253}[a-zA-Z0-9])?)*$',
    );
    return emailRegExp.hasMatch(this);
  }
  
  bool get isValidPassword {
    // At least 8 characters, 1 uppercase, 1 lowercase, 1 number, 1 special character
    final passwordRegExp = RegExp(
      r'^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[@$!%*?&])[A-Za-z\d@$!%*?&]{8,}$',
    );
    return passwordRegExp.hasMatch(this);
  }
  
  bool get isValidPhoneNumber {
    final phoneRegExp = RegExp(r'^\+?[0-9]{10,15}$');
    return phoneRegExp.hasMatch(replaceAll(RegExp(r'\s+'), ''));
  }
  
  bool get isValidUrl {
    final urlRegExp = RegExp(
      r'^(https?:\/\/)?([\da-z\.-]+)\.([a-z\.]{2,6})([\/\w \.-]*)*\/?$',
    );
    return urlRegExp.hasMatch(this);
  }
  
  bool get isNumeric => double.tryParse(this) != null;
  
  bool get isInteger => int.tryParse(this) != null;
  
  // Formatting Extensions
  String get capitalize {
    if (isEmpty) return this;
    return '${this[0].toUpperCase()}${substring(1)}';
  }
  
  String get capitalizeWords {
    if (isEmpty) return this;
    return split(' ').map((word) => word.capitalize).join(' ');
  }
  
  String get toCamelCase {
    if (isEmpty) return this;
    final words = split(RegExp(r'[_\s-]+'));
    return words.first.toLowerCase() + 
           words.skip(1).map((w) => w.capitalize).join();
  }
  
  String get toSnakeCase {
    if (isEmpty) return this;
    return replaceAllMapped(
      RegExp(r'[A-Z]'),
      (match) => '_${match.group(0)!.toLowerCase()}',
    ).replaceAll(RegExp(r'[\s-]+'), '_').toLowerCase();
  }
  
  String get toKebabCase {
    return toSnakeCase.replaceAll('_', '-');
  }
  
  String get removeExtraSpaces {
    return replaceAll(RegExp(r'\s+'), ' ').trim();
  }
  
  String get removeSpecialCharacters {
    return replaceAll(RegExp(r'[^a-zA-Z0-9\s]'), '');
  }
  
  String get removeNumbers {
    return replaceAll(RegExp(r'[0-9]'), '');
  }
  
  String get removeLetters {
    return replaceAll(RegExp(r'[a-zA-Z]'), '');
  }
  
  // Truncation Extensions
  String truncate(int maxLength, {String suffix = '...'}) {
    if (length <= maxLength) return this;
    return '${substring(0, maxLength - suffix.length)}$suffix';
  }
  
  String truncateWords(int maxWords, {String suffix = '...'}) {
    final words = split(' ');
    if (words.length <= maxWords) return this;
    return '${words.take(maxWords).join(' ')}$suffix';
  }
  
  // Masking Extensions
  String mask({int visibleChars = 4, String maskChar = '*'}) {
    if (length <= visibleChars * 2) return this;
    final start = substring(0, visibleChars);
    final end = substring(length - visibleChars);
    final maskedLength = length - visibleChars * 2;
    return '$start${maskChar * maskedLength}$end';
  }
  
  String get maskEmail {
    if (!isValidEmail) return this;
    final parts = split('@');
    final local = parts[0];
    final domain = parts[1];
    final maskedLocal = local.length > 2 
      ? '${local[0]}${'*' * (local.length - 2)}${local[local.length - 1]}'
      : local;
    return '$maskedLocal@$domain';
  }
  
  // Date/Time Extensions
  DateTime? get toDateTime {
    try {
      return DateTime.parse(this);
    } catch (e) {
      return null;
    }
  }
  
  String formatDate(String pattern, {String? locale}) {
    final date = toDateTime;
    if (date == null) return this;
    return DateFormat(pattern, locale).format(date);
  }
  
  // Number Extensions
  double? get toDouble => double.tryParse(this);
  
  int? get toInt => int.tryParse(this);
  
  String get formatNumber {
    final number = toDouble;
    if (number == null) return this;
    return NumberFormat('#,##0.##').format(number);
  }
  
  String get formatCurrency {
    final number = toDouble;
    if (number == null) return this;
    return NumberFormat.currency(symbol: '\$').format(number);
  }
  
  // File Extensions
  String get fileExtension {
    final lastDot = lastIndexOf('.');
    return lastDot == -1 ? '' : substring(lastDot + 1).toLowerCase();
  }
  
  String get fileName {
    final lastSlash = lastIndexOf(RegExp(r'[/\\]'));
    return lastSlash == -1 ? this : substring(lastSlash + 1);
  }
  
  String get fileNameWithoutExtension {
    final name = fileName;
    final lastDot = name.lastIndexOf('.');
    return lastDot == -1 ? name : name.substring(0, lastDot);
  }
  
  // JSON Extensions
  String get escapeJson {
    return replaceAll('\\', '\\\\')
        .replaceAll('"', '\\"')
        .replaceAll('\n', '\\n')
        .replaceAll('\r', '\\r')
        .replaceAll('\t', '\\t');
  }
  
  String get unescapeJson {
    return replaceAll('\\"', '"')
        .replaceAll('\\n', '\n')
        .replaceAll('\\r', '\r')
        .replaceAll('\\t', '\t')
        .replaceAll('\\\\', '\\');
  }
}
