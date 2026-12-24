import 'dart:io';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/photo.dart';

class PhotoService {
  final SupabaseClient _client = Supabase.instance.client;
  static const String _table = 'photos';
  static const String _bucket = 'photos';

  Stream<List<Photo>> streamPhotos() {
    return _client
        .from(_table)
        .stream(primaryKey: ['id'])
        .order('created_at', ascending: false)
        .map((rows) => rows.map((row) => Photo.fromMap(row)).toList());
  }

  Future<List<Photo>> getPhotos({String? keyword}) async {
    var query = _client.from(_table).select();
    if (keyword != null && keyword.trim().isNotEmpty) {
      query = query.ilike('title', '%${keyword.trim()}%');
    }
    final data = await query.order('created_at', ascending: false);
    return (data as List)
        .map((row) => Photo.fromMap(row as Map<String, dynamic>))
        .toList();
  }

  Future<Photo> createPhoto({
    required String title,
    String? description,
    required File image,
  }) async {
    final ext = image.path.split('.').last;
    final fileName = '${DateTime.now().millisecondsSinceEpoch}.$ext';
    final imagePath = 'uploads/$fileName';

    await _client.storage.from(_bucket).upload(imagePath, image);
    final imageUrl = _client.storage.from(_bucket).getPublicUrl(imagePath);

    final row = await _client
        .from(_table)
        .insert({
          'title': title,
          'description': description,
          'image_url': imageUrl,
          'image_path': imagePath,
        })
        .select()
        .single();

    return Photo.fromMap(row);
  }

  Future<Photo> updatePhoto({
    required Photo photo,
    required String title,
    String? description,
    File? newImage,
  }) async {
    String imageUrl = photo.imageUrl;
    String imagePath = photo.imagePath;

    if (newImage != null) {
      final ext = newImage.path.split('.').last;
      final fileName = '${DateTime.now().millisecondsSinceEpoch}.$ext';
      final newPath = 'uploads/$fileName';

      await _client.storage.from(_bucket).upload(newPath, newImage);
      imageUrl = _client.storage.from(_bucket).getPublicUrl(newPath);

      if (photo.imagePath.isNotEmpty) {
        await _client.storage.from(_bucket).remove([photo.imagePath]);
      }
      imagePath = newPath;
    }

    final row = await _client
        .from(_table)
        .update({
          'title': title,
          'description': description,
          'image_url': imageUrl,
          'image_path': imagePath,
        })
        .eq('id', photo.id)
        .select()
        .single();

    return Photo.fromMap(row);
  }

  Future<void> deletePhoto(Photo photo) async {
    await _client.from(_table).delete().eq('id', photo.id);
    if (photo.imagePath.isNotEmpty) {
      await _client.storage.from(_bucket).remove([photo.imagePath]);
    }
  }
}
