import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_1/data/cubits/details_cubit.dart';
import 'package:flutter_application_1/data/cubits/popular_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:photo_view/photo_view.dart';

import 'details_screen.dart';

class PopularPeopleScreen extends StatelessWidget {
  const PopularPeopleScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Popular People"),
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
      ),
      body: BlocBuilder<PopularCubit, List<dynamic>>(
        builder: (context, people) {
          if (people.isEmpty) {
            return const Center(child: CircularProgressIndicator());
          }
          return ListView.separated(
            itemCount: people.length,
            separatorBuilder: (_, __) => const Divider(),
            itemBuilder: (context, index) {
              final person = people[index];
              final cubit = context.read<PopularCubit>();
              return ListTile(
                leading: GestureDetector(
                  onTap: () {
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => Scaffold(
                            appBar: AppBar(),
                            body: PhotoView(
                              imageProvider: CachedNetworkImageProvider(
                                "https://image.tmdb.org/t/p/w200${person['profile_path']}",
                              ),
                            ),
                          ),
                        ));
                  },
                  child: CircleAvatar(
                    backgroundImage: CachedNetworkImageProvider(
                      "https://image.tmdb.org/t/p/w200${person['profile_path']}",
                    ),
                  ),
                ),
                title: Text(person['name']),
                trailing: IconButton(
                  icon: Icon(
                    cubit.isFavorite(person['id'])
                        ? Icons.favorite
                        : Icons.favorite_border,
                    color: cubit.isFavorite(person['id'])
                        ? Colors.red
                        : Colors.grey,
                  ),
                  onPressed: () {
                    cubit.toggleFavorite(person['id']);
                  },
                ),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => BlocProvider(
                        create: (_) =>
                            DetailsCubit(), // 👈 اعمل Cubit جديد لكل DetailsScreen
                        child: DetailsScreen(id: person['id']),
                      ),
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
