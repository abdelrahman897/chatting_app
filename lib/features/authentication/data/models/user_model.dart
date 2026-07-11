import 'package:chatting_app/core/firebase_handler/firebase_constants.dart';
import 'package:firebase_auth/firebase_auth.dart';

class UserModel {
  final String id;
  final String? email;
  final String? name;
  final String? phone;
  final String? photoUrl;
  final bool emailVerified;
  final bool isNewUser;
  final String provider;
  final DateTime? createdAt;

  const UserModel({
    required this.id,
    this.email,
    this.name,
    this.photoUrl,
    required this.emailVerified,
    required this.isNewUser,
    required this.provider,
    this.createdAt,
    this.phone,
  });

  factory UserModel.fromFirebase(UserCredential credential) {
    final user = credential.user!;
    final additionalInfo = credential.additionalUserInfo;
    return UserModel(
      id: user.uid,
      email: user.email,
      name: user.displayName,
      phone: user.phoneNumber,
      photoUrl: user.photoURL,
      emailVerified: user.emailVerified,
      isNewUser: additionalInfo?.isNewUser ?? false,
      provider:
          additionalInfo?.providerId ??
          (user.providerData.isNotEmpty
              ? user.providerData.first.providerId
              : 'unknown'),
      createdAt: user.metadata.creationTime,
    );
  }


  Map<String, dynamic> toMap() {
    return {
      FirestoreKeys.id: id,
      FirestoreKeys.email: email,
      FirestoreKeys.phone: phone,
      FirestoreKeys.name: name,
      FirestoreKeys.photoUrl: photoUrl,
      FirestoreKeys.emailVerified: emailVerified,
      FirestoreKeys.isNewUser: isNewUser,
      FirestoreKeys.provider: provider,
      FirestoreKeys.createdAt: createdAt?.millisecondsSinceEpoch,
    };
  }

  factory UserModel.fromMap(Map<String, dynamic> map) {
    return UserModel(
      id: map[FirestoreKeys.id] as String,
      email: map[FirestoreKeys.email] as String?,
      phone: map[FirestoreKeys.phone] as String?,
      name: map[FirestoreKeys.name] as String?,
      photoUrl: map[FirestoreKeys.photoUrl] as String?,
      emailVerified: map[FirestoreKeys.emailVerified] ?? false,
      isNewUser: map[FirestoreKeys.isNewUser] ?? false,
      provider: map[FirestoreKeys.provider] ?? 'unknown',
      createdAt: map[FirestoreKeys.createdAt] != null
          ? DateTime.fromMillisecondsSinceEpoch(map[FirestoreKeys.createdAt])
          : null,
    );
  }
   UserModel copyWith({
    String? id,
    String? email,
    String? name,
    String? phone,
    String? photoUrl,
    bool? emailVerified,
    bool? isNewUser,
    String? provider,
    DateTime? createdAt,
  }) {
    return UserModel(
      id: id ?? this.id,
      email: email ?? this.email,
      name: name ?? this.name,
      phone: phone ?? this.phone,
      photoUrl: photoUrl ?? this.photoUrl,
      emailVerified: emailVerified ?? this.emailVerified,
      isNewUser: isNewUser ?? this.isNewUser,
      provider: provider ?? this.provider,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
