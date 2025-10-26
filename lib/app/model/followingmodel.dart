class Followings {
  final int? userId;
  final int? followingId;
  final String? createdAt;
  final String? updatedAt;
  final Following? following;

  Followings({
    this.userId,
    this.followingId,
    this.createdAt,
    this.updatedAt,
    this.following,
  });

  factory Followings.fromJson(Map<String, dynamic> json) {
    return Followings(
      userId: json['user_id'],
      followingId: json['following_id'],
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
      following: json['following'] != null
          ? Following.fromJson(json['following'])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'user_id': userId,
      'following_id': followingId,
      'created_at': createdAt,
      'updated_at': updatedAt,
      if (following != null) 'following': following!.toJson(),
    };
  }
}

class Following {
  final int? id;
  final String? phone;
  final String? email;
  final String? fullName;
  final String? bio;
  final String? profile;
  final String? createdAt;
  final String? updatedAt;

  Following({
    this.id,
    this.phone,
    this.email,
    this.fullName,
    this.bio,
    this.profile,
    this.createdAt,
    this.updatedAt,
  });

  factory Following.fromJson(Map<String, dynamic> json) {
    return Following(
      id: json['id'],
      phone: json['phone'],
      email: json['email'],
      fullName: json['full_name'],
      bio: json['bio'],
      profile: json['profile'],
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'phone': phone,
      'email': email,
      'full_name': fullName,
      'bio': bio,
      'profile': profile,
      'created_at': createdAt,
      'updated_at': updatedAt,
    };
  }
}
