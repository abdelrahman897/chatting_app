import 'package:chatting_app/core/firebase_handler/firestore_filter.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

abstract interface class FirestoreInterface {
  // --- One-Time Reads

  /// Document
  /// CRUD methods
  Future<Map<String, dynamic>?> getDocument({
    required String collectionName,
    required String documentId,
  });

  Future<String> addDocument(
    String collectionName, {
    required Map<String, dynamic> data,
  });

  Future<void> deleteDocument({
    required String collectionName,
    required String documentId,
  });

  Future<void> updateDocument({
    required String collectionName,
    required String documentId,
    required Map<String, dynamic> data,
  });

  Future<void> setDocument({
    required String collectionName,
    required String documentId,
    required Map<String, dynamic> data,
    bool merge = false,
  });

  Future<bool> documentExists({
    required String collectionName,
    required String documentId,
  });

  /// Collection
  Future<List<Map<String, dynamic>>> getCollection(
    String collectionName, {
    List<FirestoreFilter>? filters,
    String? orderBy,
    bool descending = false,
    int? limit,
  });

  // Real-time Streams
  Stream<Map<String, dynamic>?> streamDocument({
    required String collectionName,
    required String documentId,
  });

  Stream<List<Map<String, dynamic>>> streamCollection(
    String collectionName, {
    List<FirestoreFilter>? filters,
    String? orderBy,
    bool descending = false,
    int? limit,
  });

  // Batch
  WriteBatch batch();

  // Transaction
  Future<T> runTransaction<T>({required TransactionHandler<T> handler});

  // Utils
  Future<void> clearPersistence();
  Future<void> terminate();
  FirebaseFirestore get instance;
}
