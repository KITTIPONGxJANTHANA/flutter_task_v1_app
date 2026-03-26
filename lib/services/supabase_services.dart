import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/task.dart';

class SupabaseServices {
  final supabase = Supabase.instance.client;

  Future<List<Task>> getTasks() async {
    final data = await supabase
        .from('task') // ✅ สำคัญมาก
        .select();

    print('RAW DATA: $data');

    return (data as List)
        .map((e) => Task.fromJson(e))
        .toList();
  }
}