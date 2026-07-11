import 'package:chatting_app/core/firebase_handler/firebase_logged.dart';
import 'package:chatting_app/core/firebase_handler/firestore_filter.dart';
import 'package:chatting_app/core/firebase_handler/firestore_interface.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class FirestoreClient implements FirestoreInterface {
  final FirebaseFirestore _firestore;

  FirestoreClient({required FirebaseFirestore firestore})
    : _firestore = firestore;

  @override
  FirebaseFirestore get instance => _firestore;

  @override
  Future<Map<String, dynamic>?> getDocument({
    required String collectionName,
    required String documentId,
  }) async {
     FirestoreLogs.request(
        operation: 'GET DOCUMENT',
        collectionName: collectionName,
        documentId: documentId,
      );
    final snapShot = await _firestore
        .collection(collectionName)
        .doc(documentId)
        .get();
        
      FirestoreLogs.success(
        operation: 'GET DOCUMENT',
        collectionName: collectionName,
        documentId: documentId,
      );
    return snapShot.exists ? snapShot.data() : null;
  }

  @override
  Future<List<Map<String, dynamic>>> getCollection(
    String collectionName, {
    List<FirestoreFilter>? filters,
    String? orderBy,
    bool descending = false,
    int? limit,
  }) async {
    FirestoreLogs.request(
        operation: 'GET COLLECTION',
        collectionName: collectionName,
      );
    final query = _buildQuery(
      collectionName,
      filters: filters,
      orderBy: orderBy,
      descending: descending,
      limit: limit,
    );
    
    final snapShot = await query.get();
    
      FirestoreLogs.success(
        operation: 'GET COLLECTION',
        collectionName: collectionName,
      );
    final snapShotList = snapShot.docs.map((doc) => doc.data()).toList();
    return snapShotList;
  }

  @override
  Future<String> addDocument(
    String collectionName, {
    required Map<String, dynamic> data,
  }) async {
    final docRef = await _firestore.collection(collectionName).add(data);
    return docRef.id;
  }

  @override
  Future<void> setDocument({
    required String collectionName,
    required String documentId,
    required Map<String, dynamic> data,
    bool merge = false,
  }) async {
      FirestoreLogs.request(
        operation: 'SET',
        collectionName: collectionName,
        documentId: documentId,
        data: data,
      );
    await _firestore
        .collection(collectionName)
        .doc(documentId)
        .set(data, SetOptions(merge: merge));
         FirestoreLogs.success(
        operation: 'SET',
        collectionName: collectionName,
        documentId: documentId,
      );
  }

  @override
  Future<void> updateDocument({
    required String collectionName,
    required String documentId,
    required Map<String, dynamic> data,
  }) async {
     FirestoreLogs.request(
        operation: 'UPDATE',
        collectionName: collectionName,
        documentId: documentId,
        data: data,
      );
       FirestoreLogs.success(
        operation: 'UPDATE',
        collectionName: collectionName,
        documentId: documentId,
      );
    await _firestore.collection(collectionName).doc(documentId).update(data);
  }

  @override
  Future<void> deleteDocument({
    required String collectionName,
    required String documentId,
  }) async {
    FirestoreLogs.request(
        operation: 'DELETE',
        collectionName: collectionName,
        documentId: documentId,
      );
    await _firestore.collection(collectionName).doc(documentId).delete();

      FirestoreLogs.success(
        operation: 'DELETE',
        collectionName: collectionName,
        documentId: documentId,
      );
  }

  @override
  Future<bool> documentExists({
    required String collectionName,
    required String documentId,
  }) async {
    final snapShot = await _firestore
        .collection(collectionName)
        .doc(documentId)
        .get();
    return snapShot.exists;
  }

  @override
  Stream<Map<String, dynamic>?> streamDocument({
    required String collectionName,
    required String documentId,
  }) {
    FirestoreLogs.request(
      operation: 'DOCUMENT STREAM',
      collectionName: collectionName,
      documentId: documentId,
    );
    return _firestore
        .collection(collectionName)
        .doc(documentId)
        .snapshots()
        .map((snap) => snap.exists ? snap.data() : null);
  }

  @override
  Stream<List<Map<String, dynamic>>> streamCollection(
    String collectionName, {
    List<FirestoreFilter>? filters,
    String? orderBy,
    bool descending = false,
    int? limit,
  }) {
    final query = _buildQuery(
      collectionName,
      filters: filters,
      orderBy: orderBy,
      descending: descending,
      limit: limit,
    );
    return query.snapshots().map(
      (snap) => snap.docs.map((doc) => doc.data()).toList(),
    );
  }

  @override
  WriteBatch batch() {
    FirestoreLogs.info('CREATE WRITE BATCH');
    return _firestore.batch();
  }

  @override
  Future<T> runTransaction<T>({required TransactionHandler<T> handler}) async {
    FirestoreLogs.info('RUN TRANSACTION');
    return await _firestore.runTransaction(handler);
  }

  @override
  Future<void> clearPersistence() async {
    await _firestore.clearPersistence();
  }

  @override
  Future<void> terminate() async {
    await _firestore.terminate();
  }

  Query<Map<String, dynamic>> _buildQuery(
    String collectionName, {
    List<FirestoreFilter>? filters,
    String? orderBy,
    bool descending = false,
    int? limit,
  }) {
    Query<Map<String, dynamic>> query = _firestore.collection(collectionName);
    if (filters != null) {
      for (var filter in filters) {
        query = _applyFilter(query: query, filter: filter);
      }
    }
    if (orderBy != null) {
      query = query.orderBy(orderBy, descending: descending);
    }
    if (limit != null) {
      query = query.limit(limit);
    }
    return query;
  }

  Query<Map<String, dynamic>> _applyFilter({
    required Query<Map<String, dynamic>> query,
    required FirestoreFilter filter,
  }) {
    return switch (filter.fliter) {
      FirestoreFilterType.isEqualTo => query.where(
        filter.field,
        isEqualTo: filter.value,
      ),
      FirestoreFilterType.isNotEqualTo => query.where(
        filter.field,
        isNotEqualTo: filter.value,
      ),
      FirestoreFilterType.isGreaterThan => query.where(
        filter.field,
        isGreaterThan: filter.value,
      ),
      FirestoreFilterType.isGreaterThanOrEqualTo => query.where(
        filter.field,
        isGreaterThanOrEqualTo: filter.value,
      ),
      FirestoreFilterType.isLessThan => query.where(
        filter.field,
        isLessThan: filter.value,
      ),
      FirestoreFilterType.isLessThanOrEqualTo => query.where(
        filter.field,
        isLessThanOrEqualTo: filter.value,
      ),
      FirestoreFilterType.arrayContains => query.where(
        filter.field,
        arrayContains: filter.value,
      ),
      FirestoreFilterType.arrayContainsAny => query.where(
        filter.field,
        arrayContainsAny: filter.value as List<dynamic>,
      ),
      FirestoreFilterType.whereIn => query.where(
        filter.field,
        whereIn: filter.value as List<dynamic>,
      ),
      FirestoreFilterType.whereNotIn => query.where(
        filter.field,
        whereNotIn: filter.value as List<dynamic>,
      ),
      FirestoreFilterType.isNull => query.where(filter.field, isNull: true),
    };
  }
}
