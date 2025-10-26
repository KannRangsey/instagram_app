class myposts {
  int? postId;
  String? caption;
  String? media;
  int? userId;
  String? createdAt;
  String? updatedAt;

  myposts(
      {this.postId,
      this.caption,
      this.media,
      this.userId,
      this.createdAt,
      this.updatedAt});

  myposts.fromJson(Map<String, dynamic> json) {
    postId = json['post_id'];
    caption = json['caption'];
    media = json['media'];
    userId = json['user_id'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['post_id'] = this.postId;
    data['caption'] = this.caption;
    data['media'] = this.media;
    data['user_id'] = this.userId;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    return data;
  }
}