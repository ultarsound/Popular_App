import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_application_1/data/cubits/details_cubit.dart';

class DetailsScreen extends StatefulWidget {
  final int id; // هنا هنستقبل الـ id بس مش الـ Map كله

  const DetailsScreen({super.key, required this.id});

  @override
  State<DetailsScreen> createState() => _DetailsScreenState();
}

class _DetailsScreenState extends State<DetailsScreen> {
  @override
  void initState() {
    super.initState();
    context.read<DetailsCubit>().getDetails(widget.id);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Details"),
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
      ),
      body: BlocBuilder<DetailsCubit, DetailsState>(
        builder: (context, state) {
          if (state is DetailsLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is DetailsError) {
            return const Center(child: Text("Failed to load details"));
          } else if (state is DetailsSuccess) {
            final details =
                context.read<DetailsCubit>().popularPeopleDetailsModel;

            if (details == null) {
              return const Center(child: Text("No details found"));
            }

            return ListView(
              padding: const EdgeInsets.all(16),
              children: [
                // صورة البروفايل
                if (details.profilePath != null)
                  Center(
                    // 👈 عشان تيجي في النص
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(
                          16), // ممكن تخليها 0 لو عايزاها مربع خالص
                      child: Image.network(
                        "https://image.tmdb.org/t/p/w500${details.profilePath}",
                        height: 200,
                        width: 200,
                        fit: BoxFit.contain,
                      ),
                    ),
                  ),
                const SizedBox(height: 20),
//name
                Text(
                  details.name ?? "",
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 12),

                // bio
                if (details.biography != null && details.biography!.isNotEmpty)
                  Text(
                    details.biography!,
                    style: const TextStyle(fontSize: 16, color: Colors.black87),
                  ),

                const SizedBox(height: 20),

                // birthday
                if (details.birthday != null)
                  Text(
                    "Birthday: ${details.birthday}",
                    style: const TextStyle(fontSize: 16),
                  ),

                const SizedBox(height: 10),

                // deathday
                if (details.deathday != null)
                  Text(
                    "Deathday: ${details.deathday}",
                    style: const TextStyle(fontSize: 16, color: Colors.red),
                  ),
              ],
            );
          }
          return const SizedBox();
        },
      ),
    );
  }
}
