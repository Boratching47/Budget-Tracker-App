import 'package:hive/hive.dart';
import '../models/transaction_model.dart';

class HiveService {
  static final HiveService _inst = HiveService._internal();
  factory HiveService() => _inst;
  HiveService._internal();

  final Box box = Hive.box('transactions');

  List<TransactionModel> getAll() {
    final list = box.values.map((e) => TransactionModel.fromMap(Map.from(e))).toList();
    list.sort((a, b) => b.date.compareTo(a.date));
    return list;
  }

  Future<void> add(TransactionModel t) async => await box.put(t.id, t.toMap());
  Future<void> update(TransactionModel t) async => await box.put(t.id, t.toMap());
  Future<void> delete(String id) async => await box.delete(id);
  Future<void> clearAll() async => await box.clear();
}
