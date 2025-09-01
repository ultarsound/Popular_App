import 'package:flutter_application_1/data/tmdb_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

class PopularCubit extends Cubit<List<dynamic>> {
  PopularCubit() : super([]);

  List<int> favoriteIds = [];

  Future<void> fetchPopularPeople() async {
    final people = await TmdbRepository().fetchPopularPeople();
    emit(people);
    await loadFavorites();
  }

  Future<void> toggleFavorite(int id) async {
    final prefs = await SharedPreferences.getInstance();
    if (favoriteIds.contains(id)) {
      favoriteIds.remove(id);
    } else {
      favoriteIds.add(id);
    }
    await prefs.setStringList(
        'favorites', favoriteIds.map((e) => e.toString()).toList());
    emit(List.from(state)); // تحديث UI
  }

  Future<void> loadFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    favoriteIds =
        prefs.getStringList('favorites')?.map(int.parse).toList() ?? [];
    emit(List.from(state));
  }

  bool isFavorite(int id) {
    return favoriteIds.contains(id);
  }

  List<dynamic> getFavoritePeople() {
    return state.where((person) => favoriteIds.contains(person['id'])).toList();
  }
}
