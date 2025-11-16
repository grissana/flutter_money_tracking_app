// ignore_for_file: non_constant_identifier_names

// import 'dart:ffi';

class money_tracking_tb {
  final String? id;
  final DateTime? created_at;
  final String? title_io;
  final double? money_io;
  final int? type_io;

  money_tracking_tb({
    this.id,
    this.created_at,
    this.title_io,
    this.money_io,
    this.type_io,
  });

  factory money_tracking_tb.formMap(Map<String, dynamic> map) {
    final num? moneyValue = map['money_io'] as num?;
    return money_tracking_tb(
      //create map for platlerm supabase
      id: map['id'] as String,
      created_at: DateTime.parse(map['created_at'] as String),
      title_io: map['title_io'] as String,
      money_io: moneyValue?.toDouble() ?? 0.0,
      type_io: map['type_io'] as int,
    );
  }
  Map<String, dynamic> toMapAddMoney() {
    //Source for add data to supabase
    return {
      'title_io': title_io,
      'money_io': money_io,
      'type_io': type_io,
    };
  }
}
