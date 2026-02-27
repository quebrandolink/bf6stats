extension DoubleExtensions on double {
  String toPercentage() {
    return '${toStringAsFixed(2).replaceAll('.', ',')}%';
  }
}
