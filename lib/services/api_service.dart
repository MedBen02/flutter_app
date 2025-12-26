import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:my_flutter_app/domain/models/post_model.dart';

class ApiService {
  static const String baseUrl = 'https://jsonplaceholder.typicode.com';
  static const Duration timeoutDuration = Duration(seconds: 10);

  // GET request - Load all posts from API
  Future<List<PostModel>> getPosts() async {
    try {
      final response = await http
          .get(Uri.parse('$baseUrl/posts'))
          .timeout(timeoutDuration);

      if (response.statusCode == 200) {
        final List<dynamic> data = json.decode(response.body);
        // Convert API response to PostModel list
        // Note: API returns different structure, so we adapt it
        return data.map((json) {
          return PostModel.fromMap({
            'id': json['id'].toString(),
            'name': json['title'] ?? json['name'] ?? '',
            'whenPay': DateTime.now().add(const Duration(days: 30)),
            'whenNotify': DateTime.now().add(const Duration(days: 27)),
            'notes': json['body'],
            'imageUrl': null,
          });
        }).toList();
      } else {
        throw ApiException(
          'Failed to load posts: ${response.statusCode}',
          response.statusCode,
        );
      }
    } on http.ClientException catch (e) {
      throw ApiException('No internet connection: ${e.message}', 0);
    } on FormatException catch (e) {
      throw ApiException('Invalid response format: ${e.message}', 0);
    } catch (e) {
      if (e is ApiException) rethrow;
      throw ApiException('Network error: ${e.toString()}', 0);
    }
  }

  // POST request - Create a new post
  Future<PostModel> createPost(PostModel post) async {
    try {
      final response = await http
          .post(
            Uri.parse('$baseUrl/posts'),
            headers: {'Content-Type': 'application/json'},
            body: json.encode({
              'title': post.name,
              'body': post.notes ?? '',
              'userId': 1,
            }),
          )
          .timeout(timeoutDuration);

      if (response.statusCode == 201) {
        final data = json.decode(response.body) as Map<String, dynamic>;
        // Return the created post with API response ID
        return PostModel(
          id: data['id'].toString(),
          name: post.name,
          whenPay: post.whenPay,
          whenNotify: post.whenNotify,
          userId: post.userId,
          imageUrl: post.imageUrl,
          notes: post.notes,
        );
      } else {
        throw ApiException(
          'Failed to create post: ${response.statusCode}',
          response.statusCode,
        );
      }
    } on http.ClientException catch (e) {
      throw ApiException('No internet connection: ${e.message}', 0);
    } on FormatException catch (e) {
      throw ApiException('Invalid response format: ${e.message}', 0);
    } catch (e) {
      if (e is ApiException) rethrow;
      throw ApiException('Network error: ${e.toString()}', 0);
    }
  }

  // PUT request - Update an existing post
  Future<PostModel> updatePost(PostModel post) async {
    try {
      final postId = int.tryParse(post.id) ?? 1;
      final response = await http
          .put(
            Uri.parse('$baseUrl/posts/$postId'),
            headers: {'Content-Type': 'application/json'},
            body: json.encode({
              'id': postId,
              'title': post.name,
              'body': post.notes ?? '',
              'userId': 1,
            }),
          )
          .timeout(timeoutDuration);

      if (response.statusCode == 200) {
        return post; // Return updated post
      } else {
        throw ApiException(
          'Failed to update post: ${response.statusCode}',
          response.statusCode,
        );
      }
    } on http.ClientException catch (e) {
      throw ApiException('No internet connection: ${e.message}', 0);
    } on FormatException catch (e) {
      throw ApiException('Invalid response format: ${e.message}', 0);
    } catch (e) {
      if (e is ApiException) rethrow;
      throw ApiException('Network error: ${e.toString()}', 0);
    }
  }

  // DELETE request - Delete a post
  Future<void> deletePost(String id) async {
    try {
      final postId = int.tryParse(id) ?? 1;
      final response = await http
          .delete(Uri.parse('$baseUrl/posts/$postId'))
          .timeout(timeoutDuration);

      if (response.statusCode != 200 && response.statusCode != 204) {
        throw ApiException(
          'Failed to delete post: ${response.statusCode}',
          response.statusCode,
        );
      }
    } on http.ClientException catch (e) {
      throw ApiException('No internet connection: ${e.message}', 0);
    } catch (e) {
      if (e is ApiException) rethrow;
      throw ApiException('Network error: ${e.toString()}', 0);
    }
  }
}

// Custom exception class for better error handling
class ApiException implements Exception {
  final String message;
  final int statusCode;

  ApiException(this.message, this.statusCode);

  @override
  String toString() => message;
}

