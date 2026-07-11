import 'package:chatting_app/core/errors/handlers/dio_exception_handler.dart';
import 'package:chatting_app/core/errors/handlers/error_mapper.dart';
import 'package:chatting_app/core/firebase_handler/firebase_constants.dart';
import 'package:chatting_app/core/firebase_handler/firestore_interface.dart';
import 'package:chatting_app/core/network_handler/api_interface.dart';
import 'package:chatting_app/core/network_handler/end_point.dart';
import 'package:chatting_app/core/params/params.dart';
import 'package:chatting_app/core/utils/firebase_auth.dart';
import 'package:chatting_app/features/authentication/data/models/user_model.dart';
import 'package:dio/dio.dart';
import 'package:firebase_auth/firebase_auth.dart';

abstract interface class AuthRemoteDataSource {
  Future<UserModel> signInWithGoogle();
  Future<UserModel> signInWithFacebook();
  Future<UserModel> signInWithGitHub();
  Future<UserModel> signInWithEmailAndPassword({required SignInParams params});
  Future<UserModel> signUpWithCredentials({required SignUpParams params});
  Future<void> verifyEmail({required String email});
  Future<String> confirmVerificationCode({required VerificationParams params});
  Future<void> createNewPassword({required ResetPasswordParams params});
  // sign-out
  Future<void> signOut();
}

class AuthRemoteDataSourceImp implements AuthRemoteDataSource {
  const AuthRemoteDataSourceImp({
    required ApiInterface apiInterface,
    required FirebaseAuthInterface firebaseAuth,
    required FirestoreInterface firestoreInterface,
  }) : _firestoreInterface = firestoreInterface,
       _firebaseAuth = firebaseAuth,
       _apiInterface = apiInterface;

  final ApiInterface _apiInterface;
  final FirebaseAuthInterface _firebaseAuth;
  final FirestoreInterface _firestoreInterface;

  @override
  Future<void> verifyEmail({required String email}) async {
    try {
      await _apiInterface.post(EndPoint.verifyEmail, body: {'email': email});
    } on DioException catch (dioException) {
      throw DioExceptionHandler.handle(dioException);
    }
  }

  @override
  Future<String> confirmVerificationCode({
    required VerificationParams params,
  }) async {
    try {
      final response = await _apiInterface.post(
        EndPoint.confirmCode,
        body: params.toJson(),
      );
      final data = response.data;
      if (data is Map<String, dynamic> && data['resetToken'] is String) {
        return data['resetToken'] as String;
      } else {
        throw Exception("resetToken not exists.");
      }
    } on DioException catch (dioException) {
      throw DioExceptionHandler.handle(dioException);
    }
  }

  @override
  Future<void> createNewPassword({required ResetPasswordParams params}) async {
    try {
      await _apiInterface.post(EndPoint.resetPassword, body: params.toJson());
    } on DioException catch (dioException) {
      throw DioExceptionHandler.handle(dioException);
    }
  }

  @override
  Future<UserModel> signInWithEmailAndPassword({
    required SignInParams params,
  }) async {
    try {
      final response = await _firebaseAuth.signInWithEmailAndPassword(
        params: params,
      );
      return UserModel.fromFirebase(response);
    } on FirebaseAuthException catch (firebaseException) {
      throw ErrorMapper.mapExceptionToFailure(firebaseException);
    } on DioException catch (dioException) {
      throw DioExceptionHandler.handle(dioException);
    }
  }

  @override
  Future<UserModel> signInWithFacebook() async {
    try {
      final response = await _firebaseAuth.signInWithFacebook();
      final userModel = UserModel.fromFirebase(response);
      if (userModel.isNewUser) {
      await _firestoreInterface.setDocument(
        collectionName: NameCollections.users,
        documentId: userModel.id,
        data: userModel.toMap(),
      );
    }
      return userModel;
    } on FirebaseAuthException catch (firebaseException) {
      throw ErrorMapper.mapExceptionToFailure(firebaseException);
    } on DioException catch (dioException) {
      throw DioExceptionHandler.handle(dioException);
    }
  }

  @override
  Future<UserModel> signInWithGitHub() async {
    try {
      final response = await _firebaseAuth.signInWithGitHub();
      final userModel = UserModel.fromFirebase(response);
      if (userModel.isNewUser) {
      await _firestoreInterface.setDocument(
        collectionName: NameCollections.users,
        documentId: userModel.id,
        data: userModel.toMap(),
      );
    }
      return userModel;
    } on FirebaseAuthException catch (firebaseException) {
      throw ErrorMapper.mapExceptionToFailure(firebaseException);
    } on DioException catch (dioException) {
      throw DioExceptionHandler.handle(dioException);
    }
  }

  @override
  Future<UserModel> signInWithGoogle() async {
    try {
      final response = await _firebaseAuth.signInWithGoogle();
       final userModel = UserModel.fromFirebase(response);
      if (userModel.isNewUser) {
      await _firestoreInterface.setDocument(
        collectionName: NameCollections.users,
        documentId: userModel.id,
        data: userModel.toMap(),
      );
    }
      return userModel;
    } on FirebaseAuthException catch (firebaseException) {
      throw ErrorMapper.mapExceptionToFailure(firebaseException);
    } on DioException catch (dioException) {
      throw DioExceptionHandler.handle(dioException);
    }
  }

  @override
  Future<UserModel> signUpWithCredentials({
    required SignUpParams params,
  }) async {
    try {
      final response = await _firebaseAuth.signUpWithCredentials(
        params: params,
      );
      final user = response.user;
      if (user == null) {
        throw Exception('User created but uid came back null');
      }
      final UserModel userModel;
      try {
        userModel = UserModel.fromFirebase(
          response,
        ).copyWith(name: params.name, phone: params.phone);
        await user.updateDisplayName(params.name);
        await _firestoreInterface.setDocument(
          collectionName: NameCollections.users,
          documentId: user.uid,
          data: userModel.toMap(),
        );
      } catch (_) {
        await user.delete();
        rethrow;
      }
      return userModel;
    } on FirebaseAuthException catch (firebaseException) {
      throw ErrorMapper.mapExceptionToFailure(firebaseException);
    } on FirebaseException catch (firestoreException) {
      throw ErrorMapper.mapExceptionToFailure(firestoreException);
    } on DioException catch (dioException) {
      throw DioExceptionHandler.handle(dioException);
    }
  }

  @override
  Future<void> signOut() async {
    try {
      await _firebaseAuth.signOut();
    } on FirebaseAuthException catch (firebaseException) {
      throw ErrorMapper.mapExceptionToFailure(firebaseException);
    } on FirebaseException catch (firestoreException) {
      throw ErrorMapper.mapExceptionToFailure(firestoreException);
    } on DioException catch (dioException) {
      throw DioExceptionHandler.handle(dioException);
    }
  }
}