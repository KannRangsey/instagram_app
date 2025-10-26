import 'dart:io';
import 'package:dio/dio.dart';
import 'package:flutter_application_1/app/model/commentmodel.dart';
import 'package:flutter_application_1/app/model/followerlist.dart';
import 'package:flutter_application_1/app/model/followingmodel.dart';
import 'package:flutter_application_1/app/model/loginmodel.dart';
import 'package:flutter_application_1/app/model/mypostsmodel.dart';
import 'package:flutter_application_1/app/model/postlistmodel.dart';
import 'package:flutter_application_1/app/model/usermodel.dart';
import 'package:get_storage/get_storage.dart';
import 'package:http_parser/http_parser.dart';

class Apiprovider {
  final dio = Dio();
  final box = GetStorage();
  final baseUrl = "http://192.168.1.218:8000/api";
  Future<bool> register({
    required fullname,
    required email,
    required phone,
    required password,
    File? image,
  }) async {
    try {
      var formData = FormData.fromMap({
        "full_name": fullname,
        "email": email,
        "phone": phone,
        "password": password,
        if (image != null) "profile": await MultipartFile.fromFile(image.path),
      });

      final response = await dio.post(
        "$baseUrl/register",
        data: formData,
        options: Options(
          headers: {"Accept": "application/json"},
          followRedirects: false,
          validateStatus: (status) => status! < 500,
        ),
      );

      print("Register Response: ${response.statusCode} => ${response.data}");

      if (response.statusCode == 200) {
        return true;
      } else if (response.statusCode == 422) {
        throw Exception(response.data["errors"].toString());
      } else {
        throw Exception("Something went wrong: ${response.statusMessage}");
      }
    } catch (e) {
      print("Register Error: $e");
      rethrow;
    }
  }

  Future<loginmodel> login({
    required String email,
    required String password,
  }) async {
    try {
      final response = await dio.post(
        "$baseUrl/login",
        data: {"email": email, "password": password},
        options: Options(headers: {"Accept": "application/json"}),
      );

      if (response.statusCode == 200) {
        // Save token locally
        box.write("token", response.data["token"]);

        // Map to model
        return loginmodel.fromJson(response.data);
      } else {
        throw Exception("Something went wrong");
      }
    } catch (e) {
      rethrow;
    }
  }

  //get profile
  Future<UserModel> getprofile() async {
    try {
      final token = box.read("token"); // read token from GetStorage
      print("Token: $token");

      if (token == null) {
        throw Exception("No token found. Please login first.");
      }

      final response = await dio.get(
        "$baseUrl/me",
        options: Options(
          headers: {
            "Accept": "application/json",
            "Authorization": "Bearer $token", // ✅ send token
          },
        ),
      );

      if (response.statusCode == 200) {
        return UserModel.fromJson(response.data);
      } else {
        throw Exception("Something went wrong: ${response.statusCode}");
      }
    } catch (e) {
      rethrow;
    }
  }

  //usrerlist
  Future<List<UserModel>> getAllUsers() async {
    try {
      final token = box.read("token");

      if (token == null) throw Exception("No token found. Please login first.");

      final response = await dio.get(
        "$baseUrl/userlist",
        options: Options(
          headers: {
            "Accept": "application/json",
            "Authorization": "Bearer $token",
          },
        ),
      );

      if (response.statusCode == 200) {
        final data = response.data;

        if (data is List) {
          // Direct list response
          return data.map((e) => UserModel.fromJson(e)).toList();
        } else if (data is Map && data['users'] is List) {
          // Nested under "users"
          return (data['users'] as List)
              .map((e) => UserModel.fromJson(e))
              .toList();
        } else {
          throw Exception("Unexpected response format");
        }
      } else {
        throw Exception("Something went wrong: ${response.statusCode}");
      }
    } catch (e, stack) {
      print("Error in getAllUsers: $e\n$stack");
      rethrow;
    }
  }

  //countfollowig
  Future<int> countfollowing() async {
    try {
      final token = box.read("token");

      if (token == null) throw Exception("No token found. Please login first.");

      final response = await dio.get(
        "$baseUrl/count-following",
        options: Options(
          headers: {
            "Accept": "application/json",
            "Authorization": "Bearer $token",
          },
        ),
      );

      if (response.statusCode == 200) {
        // ✅ safe JSON access
        return response.data["count"];
      } else {
        throw Exception("Something went wrong: ${response.statusCode}");
      }
    } catch (e) {
      rethrow;
    }
  }

  //conutfollowers
  Future<int> countfollowers() async {
    try {
      final token = box.read("token");

      if (token == null) throw Exception("No token found. Please login first.");

      final response = await dio.get(
        "$baseUrl/count-followers",
        options: Options(
          headers: {
            "Accept": "application/json",
            "Authorization": "Bearer $token",
          },
        ),
      );

      print(
        "Count Followers Response: ${response.statusCode} => ${response.data}",
      );

      if (response.statusCode == 200) {
        final data = response.data;
        final count = data["count"];

        // ✅ ensure count is never null and always an int
        if (count is int) {
          return count;
        } else if (count is String) {
          // in case backend returns "5" instead of 5
          return int.tryParse(count) ?? 0;
        } else {
          return 0;
        }
      } else {
        throw Exception("Something went wrong: ${response.statusCode}");
      }
    } catch (e) {
      print("Error in countfollowers(): $e");
      return 0; // ✅ ensure a fallback value
    }
  }

  //followorunfollow
  Future<bool> followUnfollow({required String userId}) async {
    try {
      final response = await dio.post(
        '$baseUrl/follow/$userId',
        options: Options(
          headers: {
            "Accept": "application/json",
            "Authorization": "Bearer ${box.read('token')}",
          },
        ),
      );
      print(
        "Follow/Unfollow Response: ${response.statusCode} => ${response.data}",
      );
      if (response.statusCode == 200) {
        return true;
      } else {
        return false;
      }
    } catch (e) {
      rethrow;
    }
  }

  //getlistfollowing
  Future<List<Followings>> getlistfollowing() async {
    try {
      final token = box.read("token");

      if (token == null) throw Exception("No token found. Please login first.");

      final response = await dio.get(
        "$baseUrl/my-following",
        options: Options(
          headers: {
            "Accept": "application/json",
            "Authorization": "Bearer $token",
          },
        ),
      );
      // print(
      //   "Following List Response: ${response.statusCode} => ${response.data}",
      // );
      if (response.statusCode == 200) {
        final data = response.data;
        if (data is List) {
          // Direct list response
          return data.map((e) => Followings.fromJson(e)).toList();
        } else if (data is Map && data['followings'] is List) {
          // Nested under "followings"
          return (data['followings'] as List)
              .map((e) => Followings.fromJson(e))
              .toList();
        } else {
          throw Exception("Unexpected response format");
        }
      } else {
        throw Exception("Something went wrong: ${response.statusCode}");
      }
    } catch (e) {
      rethrow;
    }
  }

  //getlistfollowers
  Future<List<Followers>> getlistfollowers() async {
    try {
      final token = box.read("token");

      if (token == null) throw Exception("No token found. Please login first.");

      final response = await dio.get(
        "$baseUrl/my-followers",
        options: Options(
          headers: {
            "Accept": "application/json",
            "Authorization": "Bearer $token",
          },
        ),
      );
      print(
        "followers List Response: ${response.statusCode} => ${response.data}",
      );
      if (response.statusCode == 200) {
        final data = response.data;
        if (data is List) {
          // Direct list response
          return data.map((e) => Followers.fromJson(e)).toList();
        } else if (data is Map && data['followers'] is List) {
          // Nested under "followings"
          return (data['followings'] as List)
              .map((e) => Followers.fromJson(e))
              .toList();
        } else {
          throw Exception("Unexpected response format");
        }
      } else {
        throw Exception("Something went wrong: ${response.statusCode}");
      }
    } catch (e) {
      rethrow;
    }
  }

  //countpost
  Future<int> countpost() async {
    try {
      final token = box.read("token");

      if (token == null) throw Exception("No token found. Please login first.");

      final response = await dio.get(
        "$baseUrl/count-posts",
        options: Options(
          headers: {
            "Accept": "application/json",
            "Authorization": "Bearer $token",
          },
        ),
      );

      if (response.statusCode == 200) {
        // ✅ safe JSON access
        return response.data["count"];
      } else {
        throw Exception("Something went wrong: ${response.statusCode}");
      }
    } catch (e) {
      rethrow;
    }
  }
  //mypost

  Future<PostListmodel> getallposts() async {
    try {
      final response = await dio.get(
        "$baseUrl/posts",
        options: Options(
          headers: {
            "Accept": "application/json",
            "Authorization": "Bearer ${box.read("token")}",
          },
          followRedirects: false,
          validateStatus: (status) => status! < 500,
        ),
      );
      if (response.statusCode == 200) {
        return PostListmodel.fromJson(response.data);
      } else if (response.statusCode == 401) {
        throw Exception("Unauthorized");
      } else {
        throw Exception("filed to fetch posts");
      }
    } catch (e) {
      rethrow;
    }
  }

  //like dilike
  Future<bool> likeDislike({required String postId}) async {
    try {
      final response = await dio.post(
        '$baseUrl/like-dislike/$postId',
        options: Options(
          headers: {
            "Accept": "application/json",
            "Authorization": "Bearer ${box.read('token')}",
          },
          followRedirects: false,
          validateStatus: (status) {
            return status! < 500;
          },
        ),
      );
      if (response.statusCode == 200) {
        return true;
      } else if (response.statusCode == 401) {
        throw Exception("Unauthorized");
      } else {
        throw Exception("Failed to like or dislike post");
      }
    } catch (e) {
      rethrow;
    }
  }

  //getcomments
  Future<CommentModels> getComments({required String post_id}) async {
    try {
      final response = await dio.get(
        '$baseUrl/comments/$post_id',
        options: Options(
          headers: {
            "Accept": "application/json",
            "Authorization": "Bearer ${box.read('token')}",
          },
          followRedirects: false,
          validateStatus: (status) {
            return status! < 500;
          },
        ),
      );

      // Printing the raw response data
      // print('Response data: ${response.data}');

      if (response.statusCode == 200) {
        // Convert the response data to CommentResModel
        return CommentModels.fromJson(response.data);
      } else if (response.statusCode == 401) {
        throw Exception("Unauthorized");
      } else {
        throw Exception("Failed to get comments data");
      }
    } catch (e) {
      rethrow;
    }
  }

  //addcommenst
  Future<bool> addcomment({
    required String post_id,
    required String text,
  }) async {
    try {
      final response = await dio.post(
        '$baseUrl/comment',
        data: {"post_id": post_id, "text": text},
        options: Options(
          headers: {
            "Accept": "application/json",
            "Authorization": "Bearer ${box.read('token')}",
          },
        ),
      );

      print(response.data); // Debug print

      if (response.statusCode != null &&
          response.statusCode! >= 200 &&
          response.statusCode! < 300) {
        return true; // success
      } else if (response.statusCode == 401) {
        throw Exception("Unauthorized");
      } else {
        throw Exception("Failed to add comment");
      }
    } catch (e) {
      rethrow;
    }
  }

  //updatecomment
  Future<bool> updatecomment({
    required String postId,
    required String commentId,
    required String text,
  }) async {
    try {
      final response = await dio.put(
        '$baseUrl/comment/$commentId', // no ID here
        data: {"post_id": postId, "text": text},
        options: Options(
          headers: {
            "Accept": "application/json",
            "Authorization":
                "Bearer ${box.read('token')}", // include your auth token
          },
        ),
      );

      print(response.data);
      if (response.statusCode == 200) {
        return true;
      } else if (response.statusCode == 401) {
        throw Exception("Unauthorized");
      } else {
        throw Exception("Failed to like or dislike post");
      }
    } catch (e) {
      rethrow;
    }
  }

  //deletecomment
  Future<bool> deletecomment({
    required String postId,
    required String commentId,
  }) async {
    try {
      final response = await dio.delete(
        '$baseUrl/comment/$commentId', // no ID here
        options: Options(
          headers: {
            "Accept": "application/json",
            "Authorization":
                "Bearer ${box.read('token')}", // include your auth token
          },
        ),
      );

      print(response.data);
      if (response.statusCode == 200) {
        return true;
      } else if (response.statusCode == 401) {
        throw Exception("Unauthorized");
      } else {
        throw Exception("Failed to like or dislike post");
      }
    } catch (e) {
      rethrow;
    }
  }

  //addpost
  Future<bool> addpost({required String caption, required File media}) async {
    try {
      final response = await dio.post(
        '$baseUrl/post',
        data: FormData.fromMap({
          'caption': caption,
          'media': await MultipartFile.fromFile(
            media.path,
            filename: media.path.split('/').last,
            contentType: MediaType('image', 'jpeg'),
          ),
        }),
        options: Options(
          headers: {
            "Accept": "application/json",
            "Authorization": "Bearer ${box.read('token')}",
          },
          followRedirects: false,
          validateStatus: (status) => status! < 500,
        ),
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        return true;
      } else if (response.statusCode == 401) {
        throw Exception("Unauthorized");
      } else if (response.statusCode == 422) {
        throw Exception("Validation error: ${response.data}");
      } else {
        throw Exception("Failed to add post: ${response.statusCode}");
      }
    } catch (e) {
      rethrow;
    }
  }

  //updatepost
  Future<bool> updatepost({
    required String postId,
    required String caption,
    File? media,
  }) async {
    try {
      final formData = FormData.fromMap({
        'caption': caption,
        if (media != null) // only send if user selected a new image
          'media': await MultipartFile.fromFile(
            media.path,
            filename: media.path.split('/').last,
          ),
      });

      final response = await dio.post(
        // some APIs require POST+_method=PUT
        '$baseUrl/post/$postId',
        data: formData,
        options: Options(
          method: 'PUT', // explicitly set to PUT
          headers: {
            "Accept": "application/json",
            "Authorization": "Bearer ${box.read('token')}",
          },
          followRedirects: false,
          validateStatus: (status) => status! < 500,
        ),
      );

      if (response.statusCode == 200) {
        return true;
      } else if (response.statusCode == 401) {
        throw Exception("Unauthorized");
      } else if (response.statusCode == 422) {
        throw Exception("Validation error: ${response.data}");
      } else {
        throw Exception("Failed to update post: ${response.statusCode}");
      }
    } catch (e) {
      rethrow;
    }
  }

  //deletepost
  Future<bool> deletepost({required String postId}) async {
    try {
      final response = await dio.delete(
        '$baseUrl/post/$postId',
        options: Options(
          headers: {
            "Accept": "application/json",
            "Authorization": "Bearer ${box.read('token')}",
          },
          followRedirects: false,
          validateStatus: (status) => status! < 500,
        ),
      );

      if (response.statusCode == 200) {
        return true;
      } else if (response.statusCode == 401) {
        throw Exception("Unauthorized");
      } else {
        throw Exception("Failed to delete post: ${response.statusCode}");
      }
    } catch (e) {
      rethrow;
    }
  }

  //getmypost
  Future<List<myposts>> getMyPosts() async {
    try {
      final response = await dio.get(
        "$baseUrl/my-posts",
        options: Options(
          headers: {
            "Accept": "application/json",
            "Authorization": "Bearer ${box.read("token")}",
          },
          followRedirects: false,
          validateStatus: (status) => status! < 500,
        ),
      );

      // print("My Posts Response: ${response.statusCode} => ${response.data}");

      if (response.statusCode == 200) {
        // ✅ Response is a List, not a Map
        final List<dynamic> data = response.data;
        // ✅ Convert each JSON object to a myposts instance
        return data.map((json) => myposts.fromJson(json)).toList();
      } else if (response.statusCode == 401) {
        throw Exception("Unauthorized - Invalid token");
      } else {
        throw Exception("Failed to fetch my posts: ${response.statusCode}");
      }
    } catch (e) {
      print("Error fetching my posts: $e");
      rethrow;
    }
  }
}
