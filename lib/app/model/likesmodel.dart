class likemodel {
  int? likeId;
  int? userId;
  int? postId;
  String? createdAt;
  String? updatedAt;

  likemodel(
      {this.likeId, this.userId, this.postId, this.createdAt, this.updatedAt});

  likemodel.fromJson(Map<String, dynamic> json) {
    likeId = json['like_id'];
    userId = json['user_id'];
    postId = json['post_id'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['like_id'] = this.likeId;
    data['user_id'] = this.userId;
    data['post_id'] = this.postId;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    return data;
  }
}