class Followers {
  int? userId;
  int? followerId;
  String? createdAt;
  String? updatedAt;
  User? user;

  Followers(
      {this.userId,
      this.followerId,
      this.createdAt,
      this.updatedAt,
      this.user});

  Followers.fromJson(Map<String, dynamic> json) {
    userId = json['user_id'];
    followerId = json['follower_id'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    user = json['user'] != null ? new User.fromJson(json['user']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['user_id'] = this.userId;
    data['follower_id'] = this.followerId;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    if (this.user != null) {
      data['user'] = this.user!.toJson();
    }
    return data;
  }
}

class User {
  int? id;
  String? phone;
  String? email;
  String? fullName;
  String? bio;
  String? profile;
  String? createdAt;
  String? updatedAt;

  User(
      {this.id,
      this.phone,
      this.email,
      this.fullName,
      this.bio,
      this.profile,
      this.createdAt,
      this.updatedAt});

  User.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    phone = json['phone'];
    email = json['email'];
    fullName = json['full_name'];
    bio = json['bio'];
    profile = json['profile'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['phone'] = this.phone;
    data['email'] = this.email;
    data['full_name'] = this.fullName;
    data['bio'] = this.bio;
    data['profile'] = this.profile;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    return data;
  }
}