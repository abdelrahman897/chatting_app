import 'dart:convert';
import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';

abstract final class FirestoreLogs {
  FirestoreLogs._();

  static const String _tag = 'Firestore Logs';

  static bool get _enabled => kDebugMode || kProfileMode;

  static void _print(String message) {
    if (_enabled) {
      log(message, name: _tag);
    }
  }

  static void request({
    required String operation,
    required String collectionName,
    String? documentId,
    Map<String, dynamic>? data,
  }) {
    if (!_enabled) return;

    _print(' $operation');

    _print(' collectionName : $collectionName');
    if (documentId != null) {
      _print(' Document   : $documentId');
    }
    if (data != null) {
      _print(' Data');
      _print(const JsonEncoder.withIndent('  ').convert(data));
    }
  }

  static void success({
    required String operation,
    required String collectionName,
    String? documentId,
  }) {
    if (!_enabled) return;

    _print('✅ SUCCESS');

    _print('Operation : $operation');

    _print('collectionName : $collectionName');

    if (documentId != null) {
      _print('Document : $documentId');
    }
  }

  static void query(
    Query<Map<String, dynamic>> query,
  ) {
    if (!_enabled) return;

    _print('📖 QUERY');

    _print(query.parameters.toString());
  }

  static void info(String message) {
    if (!_enabled) return;

    _print(message);
  }

  static void error(Object error, [StackTrace? stackTrace]) {
    if (!_enabled) return;

    _print('❌ ERROR');

    if (error is FirebaseException) {
      _print('Code    : ${error.code}');
      _print('Plugin  : ${error.plugin}');
      _print('Message : ${error.message}');
    } else {
      _print(error.toString());
    }

    if (stackTrace != null) {
      _print(stackTrace.toString());
    }
  }
}