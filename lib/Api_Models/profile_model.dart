class ProfileModel {
  final String id;
  final String name;
  final String email;
  final String phone;
  final String profilePic;
  final String referralCode;
  final String? referredBy;

  ProfileModel({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
    required this.profilePic,
    required this.referralCode,
    this.referredBy,
  });

  factory ProfileModel.fromJson(Map<String, dynamic> json) {
    return ProfileModel(
      id: json['_id'] ?? '',
      name: json['name'] ?? '',
      email: json['email'] ?? '',
      phone: json['phone'] ?? '',
      profilePic: json['profilePic'] ?? '',
      referralCode: json['referralCode'] ?? '',
      referredBy: json['referredBy'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'name': name,
      'email': email,
      'phone': phone,
      'profilePic': profilePic,
      'referralCode': referralCode,
      'referredBy': referredBy,
    };
  }
}
