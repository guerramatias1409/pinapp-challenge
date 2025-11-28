import 'package:shared_preferences/shared_preferences.dart';

const _likedPostsKey = 'liked_posts_ids';

abstract class LikedPostsLocalDataSource {
  Future<Set<int>> getLikedPostIds();
  Future<void> saveLikedPostIds(Set<int> ids);
}

class LikedPostsLocalDataSourceImpl implements LikedPostsLocalDataSource {
  @override
  Future<Set<int>> getLikedPostIds() async {
    final prefs = await SharedPreferences.getInstance();
    final list = prefs.getStringList(_likedPostsKey) ?? [];
    return list.map(int.parse).toSet();
  }

  @override
  Future<void> saveLikedPostIds(Set<int> ids) async {
    final prefs = await SharedPreferences.getInstance();
    final list = ids.map((e) => e.toString()).toList();
    await prefs.setStringList(_likedPostsKey, list);
  }
}
