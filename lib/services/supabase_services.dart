// ignore_for_file: camel_case_types, strict_top_level_inference, non_constant_identifier_names

import 'package:flutter/material.dart';
import 'package:flutter_money_tracking_app/Models/supabase_class.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class Supabase_Services {
  final SupabaseClient supabase = Supabase.instance.client;
  final String tablename = 'money_tracking_tb';

  Future<List<money_tracking_tb>> getMoneyTracking(context) async {
    try {
      final data = await supabase
          .from(tablename)
          .select("*")
          .order('created_at', ascending: false);
      final List<money_tracking_tb> MoneyTracking =
          data.map((e) => money_tracking_tb.formMap(e)).toList();
      return MoneyTracking;
    } catch (ex) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'พบปัญหาในการดึงข้อมูล : $ex',
            style: TextStyle(
              color: Colors.white,
            ),
          ),
        ),
      );
      throw Exception('พบปัญหาในการดึงข้อมูล : $ex');
    }
  }

  Future<bool> addMoneyorOut(money_tracking_tb MoneyTracking) async {
    final MoneyTrackingMap = MoneyTracking.toMapAddMoney();
    try {
      await supabase.from(tablename).insert(MoneyTrackingMap);
      return true;
    } catch (ex) {
      print(ex);
      return false;
    }
  }
}
