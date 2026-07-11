enum FirestoreFilterType {
  isEqualTo,
  isNotEqualTo,
  isGreaterThan,
  isGreaterThanOrEqualTo,
  isLessThan,
  isLessThanOrEqualTo,
  arrayContains,
  arrayContainsAny,
  whereIn,
  whereNotIn,
  isNull,
}

final class FirestoreFilter {
  final String field;
  final FirestoreFilterType fliter;
  final dynamic value;

  const FirestoreFilter({
    required this.field,
    required this.fliter,
    this.value,
  });
}
