import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_1/data/cubits/popular_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'details_screen.dart';

class FavoriteScreen extends StatelessWidget {
  const FavoriteScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Favorites"),
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
      ),
      body: BlocBuilder<PopularCubit, List<dynamic>>(
        builder: (context, people) {
          final cubit = context.read<PopularCubit>();
          final favorites = cubit.getFavoritePeople();

          if (favorites.isEmpty) {
            return const Center(child: Text("No favorites yet."));
          }

          return ListView.builder(
            itemCount: favorites.length,
            itemBuilder: (context, index) {
              final person = favorites[index];
              return ListTile(
                leading: CircleAvatar(
                  backgroundImage: CachedNetworkImageProvider(
                    "https://image.tmdb.org/t/p/w200${person['profile_path']}",
                  ),
                ),
                title: Text(person['name']),
                onTap: () {
                  final id = (person['id'] as num).toInt(); // تأكيد إنه int
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => DetailsScreen(id: id),
                    ),
                  );
                },
              );
            },
          );
        },
      ),
    );
  }
}
