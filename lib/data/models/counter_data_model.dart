class CounterDataModel {
  final int count;

  CounterDataModel({required this.count});

  factory CounterDataModel.fromJson(Map<String, dynamic> json) {
    return CounterDataModel(
      count: json['count'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'count': count,
    };
  }

  CounterDataModel copyWith({int? count}) {
    return CounterDataModel(
      count: count ?? this.count,
    );
  }
}