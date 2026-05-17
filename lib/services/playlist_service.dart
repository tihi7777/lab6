import 'package:on_audio_query/on_audio_query.dart'
    as audio_query; // Đặt tên đại diện để tránh trùng tên SongModel
import '../models/song_model.dart';

class PlaylistService {
  final audio_query.OnAudioQuery _audioQuery = audio_query.OnAudioQuery();

  // Quét toàn bộ danh sách bài hát hợp lệ từ bộ nhớ ngoài của máy
  Future<List<SongModel>> getAllSongs() async {
    try {
      // Gọi thư viện quét nhạc hệ thống Android sử dụng tiền tố đại diện
      final List<audio_query.SongModel> systemSongs = await _audioQuery
          .querySongs(
            sortType: audio_query.SongSortType.TITLE,
            orderType: audio_query.OrderType.ASC_OR_SMALLER,
            uriType: audio_query.UriType.EXTERNAL,
            ignoreCase: true,
          );

      // Chuyển đổi dữ liệu thô từ hệ thống sang danh sách kiểu SongModel của app tự định nghĩa
      return systemSongs
          .map((audio) => SongModel.fromAudioQuery(audio))
          .toList();
    } catch (e) {
      throw Exception('Error loading songs: $e');
    }
  }

  // Lọc bài hát theo tên ca sĩ phát hành
  Future<List<SongModel>> getSongsByArtist(String artist) async {
    final allSongs = await getAllSongs();
    return allSongs.where((song) => song.artist == artist).toList();
  }

  // Lọc bài hát theo Album lưu trữ
  Future<List<SongModel>> getSongsByAlbum(String album) async {
    final allSongs = await getAllSongs();
    return allSongs.where((song) => song.album == album).toList();
  }

  // Tìm kiếm bài hát theo từ khóa (tiêu đề, ca sĩ, album)
  Future<List<SongModel>> searchSongs(String query) async {
    final allSongs = await getAllSongs();
    final lowerQuery = query.toLowerCase();
    return allSongs.where((song) {
      return song.title.toLowerCase().contains(lowerQuery) ||
          song.artist.toLowerCase().contains(lowerQuery) ||
          (song.album?.toLowerCase().contains(lowerQuery) ?? false);
    }).toList();
  }
}
