extension ObjectExtension on Object? {
  bool isNullObject() => this == null;

  bool isNotNull() => !isNullObject();

  bool isNullOrEmpty() {
    if (this is String) {
      return (isNullObject() || (this as String).isEmpty);
    } else if (this is List) {
      return (isNullObject() || (this as List).isEmpty);
    } else {
      return isNullObject();
    }
  }

  bool isNotNullOrEmpty() => !isNullOrEmpty();
}