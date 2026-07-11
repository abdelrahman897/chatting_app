import 'package:equatable/equatable.dart';

class User extends Equatable {
  final String id;
  final String? email;
  final String? name;
  final String? phone;
  final String? photoUrl;

  const User({
    this.name,
    this.email,
    this.phone,
    this.photoUrl,
    required this.id,
  });

  @override
  List<Object?> get props => [id, email, name, phone, photoUrl];
}
