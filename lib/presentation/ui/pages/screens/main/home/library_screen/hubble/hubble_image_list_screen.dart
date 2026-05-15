// presentation/ui/pages/screens/main/home/library_screen/hubble/hubble_image_list_screen.dart

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lottie/lottie.dart';
import 'package:nebula/business_logic/cubit/hubble_cubit/hubble_cubit.dart';
import 'package:nebula/presentation/ui/pages/screens/main/home/library_screen/hubble/hubblie_details_screen.dart';

class HubbleListScreen extends StatefulWidget {
  const HubbleListScreen({super.key});

  @override
  State<HubbleListScreen> createState() => _HubbleListScreenState();
}

class _HubbleListScreenState extends State<HubbleListScreen> {

  @override
  void initState() {
    super.initState();
    context.read<HubbleCubit>().getHubblePhotos();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Hubble Gallery")),
      body: BlocBuilder<HubbleCubit, HubbleState>(
        builder: (context, state) {

          if (state is HubbleLoading) {
            return Center(
              child: Lottie.asset(
                'assets/lottie/rocket.json',
                width: 200,
                height: 200,
              ),
            );
          }

          if (state is HubbleError) {
            return Center(child: Text(state.message));
          }

          if (state is HubbleLoaded) {
            return ListView.builder(
              itemCount: state.photos.length,
              itemBuilder: (context, index) {
                final photo = state.photos[index];

                return GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => HubbleDetailsScreen(photo: photo),
                      ),
                    );
                  },
                  child: Card(
                    margin: const EdgeInsets.all(12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    elevation: 4,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        ClipRRect(
                          borderRadius: const BorderRadius.vertical(
                            top: Radius.circular(16),
                          ),
                          child: Image.network(
                            photo.image.url,
                            height: 200,
                            width: double.infinity,
                            fit: BoxFit.cover,

                            /// ✅ better UX
                            loadingBuilder: (context, child, progress) {
                              if (progress == null) return child;
                              return const SizedBox(
                                height: 200,
                                child: Center(child: CircularProgressIndicator()),
                              );
                            },

                            errorBuilder: (context, error, stackTrace) {
                              return const SizedBox(
                                height: 200,
                                child: Center(child: Icon(Icons.broken_image)),
                              );
                            },
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(12),
                          child: Text(
                            photo.title,
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            );
          }

          return const Center(child: Text("No data yet"));
        },
      ),
    );
  }
}