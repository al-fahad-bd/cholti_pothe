class UserProfile {
  final String uid;
  final String displayName;
  final String? photoPath; // local file path
  final String? phone;
  final DateTime? birthday;
  final String? address;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  const UserProfile({
    required this.uid,
    required this.displayName,
    this.photoPath,
    this.phone,
    this.birthday,
    this.address,
    this.createdAt,
    this.updatedAt,
  });

  bool get isComplete =>
      displayName.trim().isNotEmpty;

  bool get hasPhoto => photoPath != null && photoPath!.isNotEmpty;

  /// Returns the first letter of displayName for the avatar placeholder
  String get avatarInitial =>
      displayName.trim().isNotEmpty ? displayName.trim()[0].toUpperCase() : '?';

  UserProfile copyWith({
    String? uid,
    String? displayName,
    String? photoPath,
    String? phone,
    DateTime? birthday,
    String? address,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return UserProfile(
      uid: uid ?? this.uid,
      displayName: displayName ?? this.displayName,
      photoPath: photoPath ?? this.photoPath,
      phone: phone ?? this.phone,
      birthday: birthday ?? this.birthday,
      address: address ?? this.address,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'uid': uid,
      'displayName': displayName,
      'photoPath': photoPath,
      'phone': phone,
      'birthday': birthday?.toIso8601String(),
      'address': address,
      'createdAt': createdAt?.toIso8601String(),
      'updatedAt': updatedAt?.toIso8601String(),
    };
  }

  factory UserProfile.fromMap(Map<String, dynamic> map) {
    return UserProfile(
      uid: map['uid'] as String? ?? '',
      displayName: map['displayName'] as String? ?? '',
      photoPath: map['photoPath'] as String?,
      phone: map['phone'] as String?,
      birthday: map['birthday'] != null
          ? DateTime.tryParse(map['birthday'] as String)
          : null,
      address: map['address'] as String?,
      createdAt: map['createdAt'] != null
          ? DateTime.tryParse(map['createdAt'] as String)
          : null,
      updatedAt: map['updatedAt'] != null
          ? DateTime.tryParse(map['updatedAt'] as String)
          : null,
    );
  }

  factory UserProfile.empty(String uid) {
    return UserProfile(
      uid: uid,
      displayName: '',
      createdAt: DateTime.now(),
    );
  }
}
