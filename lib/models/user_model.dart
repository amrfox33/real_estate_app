class UserModel {
  final String uid;
  final String fullName;
  final String email;
  final String phone;
  final String accountType; // 'normal', 'agent', 'owner'
  final String city;
  final String governorate;
  final List<String> favorites;
  final DateTime joinedAt;

  UserModel({
    required this.uid,
    required this.fullName,
    required this.email,
    this.phone = '',
    this.accountType = 'normal',
    this.city = '',
    this.governorate = '',
    this.favorites = const [],
    required this.joinedAt,
  });

  // 1. إنشاء الكائن من Map محلية
  factory UserModel.fromMap(Map<String, dynamic> map, String documentId) {
    return UserModel(
      uid: documentId,
      fullName: map['fullName'] ?? '',
      email: map['email'] ?? '',
      phone: map['phone'] ?? '',
      accountType: map['accountType'] ?? 'normal',
      city: map['location']?['city'] ?? '',
      governorate: map['location']?['governorate'] ?? '',
      favorites: List<String>.from(map['favorites'] ?? []),
      joinedAt: map['joinedAt'] != null 
          ? DateTime.parse(map['joinedAt']) 
          : DateTime.now(),
    );
  }

  // 2. تحويل كائن المستخدم إلى Map للتخزين المحلي
  Map<String, dynamic> toMap() {
    return {
      'fullName': fullName,
      'email': email,
      'phone': phone,
      'accountType': accountType,
      'location': {
        'city': city,
        'governorate': governorate,
      },
      'favorites': favorites,
      'joinedAt': joinedAt.toIso8601String(),
    };
  }
}