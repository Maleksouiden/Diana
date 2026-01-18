import 'package:equatable/equatable.dart';

/// Entité User du domaine
class User extends Equatable {
  const User({
    required this.id,
    required this.email,
    this.name,
    this.photoUrl,
  });

  final String id;
  final String email;
  final String? name;
  final String? photoUrl;

  @override
  List<Object?> get props => [id, email, name, photoUrl];
}
