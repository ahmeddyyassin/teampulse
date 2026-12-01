import 'dart:typed_data';

import 'package:supabase_flutter/supabase_flutter.dart';

/// Shared file: changes need team approval.
/// The upload and signed-URL methods are built by work area D.
///
/// Proof photos in the private `proof-images` bucket (DATABASE_DESIGN.md 14).
/// - Photos can't be replaced or deleted by users, so uploads use
///   `upsert: false` and this service never deletes files.
/// - The table stores the path, not a link. Show a photo with [signedUrl].
class StorageService {
  StorageService(this.client);

  final SupabaseClient client;

  static const bucket = 'proof-images';

  /// How long a signed link works (DATABASE_DESIGN.md 14.2).
  static const signedUrlSeconds = 3600;

  /// Builds the photo's path. The storage rules read these folders to decide
  /// who may upload and view, so this exact format is required:
  /// `{project_id}/{task_id}/{user_id}/{timestamp}.jpg`
  static String proofImagePath({
    required String projectId,
    required String taskId,
    required String userId,
    DateTime? time,
  }) {
    final timestamp = (time ?? DateTime.now()).millisecondsSinceEpoch;
    return '$projectId/$taskId/$userId/$timestamp.jpg';
  }

  /// Uploads a proof photo for a task the current user is working on and
  /// returns its path, ready for `submit_proof`.
  ///
  /// NOT BUILT YET (work area D): fails with a clear error until then.
  /// Steps: build the path with [proofImagePath], upload [bytes] as
  /// `image/jpeg` with `upsert: false`, and return the path.
  Future<String> uploadProofImage({
    required String projectId,
    required String taskId,
    required String userId,
    required Uint8List bytes,
  }) async {
    throw UnimplementedError('StorageService.uploadProofImage (work area D)');
  }

  /// A temporary link to show a proof photo.
  ///
  /// NOT BUILT YET (work area D): fails with a clear error until then.
  /// Use `createSignedUrl(path, signedUrlSeconds)` on [bucket].
  Future<String> signedUrl(String path) async {
    throw UnimplementedError('StorageService.signedUrl (work area D)');
  }
}
