import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:findoc_app/features/home/bloc/home_bloc.dart';
import 'package:findoc_app/features/home/models/photo_model.dart';
import 'package:google_fonts/google_fonts.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Home Feed', style: GoogleFonts.montserrat()),
        //backgroundColor: Colors.blueGrey[800],
      ),
      body: BlocBuilder<HomeBloc, HomeState>(
        builder: (context, state) {
          switch (state.status) {
            case HomeStatus.loading:
            case HomeStatus.initial:
              return const Center(child: CircularProgressIndicator());
            case HomeStatus.error:
              return Center(child: Text(state.errorMessage ?? 'An error occurred'));
            case HomeStatus.loaded:
              return GridView.builder(
          padding: const EdgeInsets.all(8.0),
          itemCount: state.photos.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2, // This creates two columns
            crossAxisSpacing: 8,
            mainAxisSpacing: 8,
            childAspectRatio: 2 / 3, // Adjusts the shape of the grid items
          ),
          itemBuilder: (context, index) {
            final photo = state.photos[index];
            return PhotoCard(photo: photo);
          },
        );
          }
        },
      ),
    );
  }
}





class PhotoCard extends StatelessWidget {
  final Photo photo;
  const PhotoCard({super.key, required this.photo});

  @override
  Widget build(BuildContext context) {
    // We'll request a smaller image from the API for better performance
    final imageUrl = 'https://picsum.photos/id/${photo.id}/400/600';

    return Card(
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 5,
      child: CachedNetworkImage(
        imageUrl: imageUrl,
        fit: BoxFit.cover,
        placeholder: (context, url) => const Center(child: CircularProgressIndicator()),
        errorWidget: (context, url, error) => const Icon(Icons.error),
      ),
    );
  }
}