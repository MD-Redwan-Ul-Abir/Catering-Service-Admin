class CounterEntity {
  final int count;

  CounterEntity(this.count);

  CounterEntity copyWith({int? count}) {
    return CounterEntity(count ?? this.count);
  }
}