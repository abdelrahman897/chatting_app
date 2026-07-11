import 'package:chatting_app/features/authentication/data/models/user_model.dart';
import 'package:chatting_app/features/authentication/domain/entities/user.dart';

extension UserMapper on UserModel {
  User get toEntity =>
      User(id: id, name: name, email: email, phone: phone, photoUrl: photoUrl);
}
