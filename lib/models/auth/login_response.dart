import 'package:json_annotation/json_annotation.dart';
import 'package:equatable/equatable.dart';

part 'login_response.g.dart';

@JsonSerializable()
class LoginResponse extends Equatable {
  @JsonKey(name: 'access_token')
  final String? accessToken;
  @JsonKey(name: 'refresh_token')
  final String? refreshToken;
  final User? user;
  final String? message;
  final bool? success;

  const LoginResponse({
    this.accessToken,
    this.refreshToken,
    this.user,
    this.message,
    this.success,
  });

  factory LoginResponse.fromJson(Map<String, dynamic> json) =>
      _$LoginResponseFromJson(json);

  Map<String, dynamic> toJson() => _$LoginResponseToJson(this);

  @override
  List<Object?> get props => [
        accessToken,
        refreshToken,
        user,
        message,
        success,
      ];
}

@JsonSerializable()
class User extends Equatable {
  final String? id;
  final String? email;
  final String? name;

  const User({
    this.id,
    this.email,
    this.name,
  });

  factory User.fromJson(Map<String, dynamic> json) => _$UserFromJson(json);

  Map<String, dynamic> toJson() => _$UserToJson(this);

  @override
  List<Object?> get props => [id, email, name];
}

