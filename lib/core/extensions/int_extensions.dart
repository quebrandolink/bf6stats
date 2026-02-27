extension IntExtensions on int {
  String secondsToTime() {
    final hours = this ~/ 3600;
    final minutes = (this % 3600) ~/ 60;
    return '${hours}h ${minutes}m';
  }

  String toDistanceMetric() {
    if (this < 1000) {
      return '$this m';
    } else {
      return '${(this / 1000).toStringAsFixed(2)} km';
    }
  }
}
