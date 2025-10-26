class addpostmodel {
  String? message;
  Post? post;

  addpostmodel({this.message, this.post});

  addpostmodel.fromJson(Map<String, dynamic> json) {
    message = json['message'];
    post = json['post'] != null ? new Post.fromJson(json['post']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['message'] = this.message;
    if (this.post != null) {
      data['post'] = this.post!.toJson();
    }
    return data;
  }
}

class Post {
  String? caption;
  String? media;
  int? userId;
  String? updatedAt;
  String? createdAt;
  int? postId;

  Post(
      {this.caption,
      this.media,
      this.userId,
      this.updatedAt,
      this.createdAt,
      this.postId});

  Post.fromJson(Map<String, dynamic> json) {
    caption = json['caption'];
    media = json['media'];
    userId = json['user_id'];
    updatedAt = json['updated_at'];
    createdAt = json['created_at'];
    postId = json['post_id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['caption'] = this.caption;
    data['media'] = this.media;
    data['user_id'] = this.userId;
    data['updated_at'] = this.updatedAt;
    data['created_at'] = this.createdAt;
    data['post_id'] = this.postId;
    return data;
  }
}