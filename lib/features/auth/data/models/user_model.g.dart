// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_UserModel _$UserModelFromJson(Map<String, dynamic> json) => _UserModel(
  id: json['id'] as String,
  fullName: json['fullName'] as String,
  email: json['email'] as String,
  phone: json['phone'] as String,
  avatarUrl: json['avatarUrl'] as String? ?? '',
  driverStatus: json['driverStatus'] as String? ?? 'offline',
  rating: (json['rating'] as num?)?.toDouble() ?? 0.0,
  totalDeliveries: (json['totalDeliveries'] as num?)?.toInt() ?? 0,
);

Map<String, dynamic> _$UserModelToJson(_UserModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'fullName': instance.fullName,
      'email': instance.email,
      'phone': instance.phone,
      'avatarUrl': instance.avatarUrl,
      'driverStatus': instance.driverStatus,
      'rating': instance.rating,
      'totalDeliveries': instance.totalDeliveries,
    };
