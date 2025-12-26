import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:my_flutter_app/domain/models/post_model.dart';
import 'package:my_flutter_app/services/api_service.dart';
import 'package:my_flutter_app/services/email_service.dart';
import 'package:my_flutter_app/services/auth_service.dart';

part 'posts_event.dart';
part 'posts_state.dart';

class PostsBloc extends Bloc<PostsEvent, PostsState> {
  final Box<PostModel> _postsBox;
  final ApiService _apiService;
  final EmailService _emailService;
  final AuthService _authService;
  String? _currentUserId;

  PostsBloc(this._postsBox, this._apiService, this._emailService, this._authService) : super(PostsInitial()) {
    on<LoadPosts>(_onLoadPosts);
    on<LoadPost>(_onLoadPost);
    on<CreatePost>(_onCreatePost);
    on<EditPost>(_onEditPost);
    on<DeletePost>(_onDeletePost);
    on<SyncPosts>(_onSyncPosts);
  }

  void setUserId(String userId) {
    _currentUserId = userId;
  }

  Future<void> _onLoadPosts(LoadPosts event, Emitter<PostsState> emit) async {
    try {
      // Load only from local storage (Hive) filtered by userId
      final allPosts = _postsBox.values.toList();
      debugPrint('Total posts in Hive: ${allPosts.length}');
      debugPrint('Current userId: $_currentUserId');
      
      final List<PostModel> localPosts = _currentUserId != null
          ? allPosts.where((post) => post.userId == _currentUserId || post.userId.isEmpty).toList()
          : <PostModel>[];
      
      debugPrint('Filtered posts for user: ${localPosts.length}');
      emit(PostsLoaded(localPosts));
    } catch (e) {
      emit(PostsError('Failed to load posts: ${e.toString()}'));
    }
  }

  Future<void> _onSyncPosts(SyncPosts event, Emitter<PostsState> emit) async {
    // SyncPosts is kept for future use but not used currently
    // We only use local data to avoid mixing with API test data
    try {
      final allPosts = _postsBox.values.toList();
      final List<PostModel> localPosts = _currentUserId != null
          ? allPosts.where((post) => post.userId == _currentUserId || post.userId.isEmpty).toList()
          : <PostModel>[];
      emit(PostsLoaded(localPosts));
    } catch (e) {
      debugPrint('Sync error: ${e.toString()}');
    }
  }

  Future<void> _onLoadPost(LoadPost event, Emitter<PostsState> emit) async {
    try {
      final post = _postsBox.get(event.id);
      if (post != null) {
        emit(PostLoaded(post));
      } else {
        emit(PostsError('Post not found'));
      }
    } catch (e) {
      emit(PostsError(e.toString()));
    }
  }

  Future<void> _onCreatePost(CreatePost event, Emitter<PostsState> emit) async {
    try {
      final postModel = PostModel(
        id: event.id,
        name: event.name,
        whenPay: event.whenPay,
        whenNotify: event.whenNotify,
        userId: event.userId,
        imageUrl: event.imageUrl,
        notes: event.notes,
      );
      
      // Save to local storage first (fast)
      await _postsBox.put(event.id, postModel);
      // Force flush to ensure data is persisted (especially on web)
      await _postsBox.flush();
      debugPrint('Post saved to Hive: ${postModel.id} for user: ${postModel.userId}');
      
      // Try to sync with API in background
      try {
        await _apiService.createPost(postModel);
        debugPrint('Post created successfully on API');
      } on ApiException catch (e) {
        // API failed, but local save succeeded - continue
        debugPrint('API create failed (saved locally): ${e.message}');
      }
      
      // Schedule email notification
      try {
        final user = _authService.currentUser;
        if (user != null && user.email != null) {
          await _emailService.scheduleEmailNotification(
            post: postModel,
            userEmail: user.email!,
            userDisplayName: user.displayName,
          );
          debugPrint('Email notification scheduled for post: ${postModel.id}');
        }
      } catch (e) {
        debugPrint('Failed to schedule email notification: $e');
        // Don't fail the post creation if email scheduling fails
      }
      
      emit(PostCreated(postModel));
      // Reload posts after creation
      add(const LoadPosts(syncWithApi: false));
    } catch (e) {
      emit(PostsError('Failed to create post: ${e.toString()}'));
    }
  }

  Future<void> _onEditPost(EditPost event, Emitter<PostsState> emit) async {
    try {
      final postModel = PostModel(
        id: event.id,
        name: event.name,
        whenPay: event.whenPay,
        whenNotify: event.whenNotify,
        userId: event.userId,
        imageUrl: event.imageUrl,
        notes: event.notes,
      );
      
      // Update local storage first (fast)
      await _postsBox.put(event.id, postModel);
      // Force flush to ensure data is persisted (especially on web)
      await _postsBox.flush();
      debugPrint('Post updated in Hive: ${postModel.id} for user: ${postModel.userId}');
      
      // Try to sync with API in background
      try {
        await _apiService.updatePost(postModel);
        debugPrint('Post updated successfully on API');
      } on ApiException catch (e) {
        // API failed, but local update succeeded - continue
        debugPrint('API update failed (updated locally): ${e.message}');
      }
      
      // Cancel old notification and schedule new one
      try {
        await _emailService.cancelEmailNotification(postId: postModel.id);
        final user = _authService.currentUser;
        if (user != null && user.email != null) {
          await _emailService.scheduleEmailNotification(
            post: postModel,
            userEmail: user.email!,
            userDisplayName: user.displayName,
          );
          debugPrint('Email notification rescheduled for post: ${postModel.id}');
        }
      } catch (e) {
        debugPrint('Failed to reschedule email notification: $e');
        // Don't fail the post update if email scheduling fails
      }
      
      // Emit PostLoaded to keep the post screen showing the updated post
      emit(PostLoaded(postModel));
      // Don't call LoadPosts() here - let the screen handle navigation
    } catch (e) {
      emit(PostsError('Failed to update post: ${e.toString()}'));
    }
  }

  Future<void> _onDeletePost(DeletePost event, Emitter<PostsState> emit) async {
    try {
      // Delete from local storage first (fast)
      await _postsBox.delete(event.id);
      // Force flush to ensure data is persisted (especially on web)
      await _postsBox.flush();
      debugPrint('Post deleted from Hive: ${event.id}');
      
      // Try to sync with API in background
      try {
        await _apiService.deletePost(event.id);
        debugPrint('Post deleted successfully on API');
      } on ApiException catch (e) {
        // API failed, but local delete succeeded - continue
        debugPrint('API delete failed (deleted locally): ${e.message}');
      }
      
      // Cancel email notification
      try {
        await _emailService.cancelEmailNotification(postId: event.id);
        debugPrint('Email notification cancelled for post: ${event.id}');
      } catch (e) {
        debugPrint('Failed to cancel email notification: $e');
        // Don't fail the post deletion if email cancellation fails
      }
      
      // Reload posts after deletion
      add(const LoadPosts(syncWithApi: false));
    } catch (e) {
      emit(PostsError('Failed to delete post: ${e.toString()}'));
    }
  }
}
