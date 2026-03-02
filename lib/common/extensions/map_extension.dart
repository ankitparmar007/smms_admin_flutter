extension MapExtension<T> on List<T> {
  ///indexed map
  List<R> indexedMap<R>(R Function(int index, T element) mapper) {
    final List<R> result = [];
    for (var i = 0; i < length; i++) {
      result.add(mapper(i, elementAt(i)));
    }
    return result;
  }
}
