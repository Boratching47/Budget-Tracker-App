import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../models/transaction_model.dart';

class FirebaseService {
  final _auth = FirebaseAuth.instance;
  final _fire = FirebaseFirestore.instance;

  Future<UserCredential> signInAnon() async => await _auth.signInAnonymously();

  Future<void> uploadTransaction(TransactionModel t) async {
    final uid = _auth.currentUser?.uid;
    if (uid == null) return;
    await _fire.collection('users').doc(uid).collection('transactions').doc(t.id).set(t.toMap());
  }
}
