extension StringExtensions on String {
  ///Make first character capital.
  String get capitalize {
    if (isEmpty) {
      return this;
    }
    return this[0].toUpperCase() + substring(1).toLowerCase();
  }

  String get camelToTitle {
    if (isEmpty) return '';

    final result = replaceAllMapped(
      RegExp(r'([A-Z])'),
      (match) => ' ${match.group(0)}',
    );

    return result[0].toUpperCase() + result.substring(1);
  }
}
