// presentation/ui/pages/screens/main/home/library_screen/stars/starts_list.dart
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lottie/lottie.dart';
import 'package:nebula/business_logic/cubit/stars_cubit/constilation_bloc_cubit.dart';
import 'package:nebula/helpers/on_tap_helper.dart';
import 'package:nebula/presentation/ui/pages/screens/main/home/library_screen/stars/starts_detils.dart';

class ConstellationListScreen extends StatefulWidget {
  const ConstellationListScreen({super.key});

  @override
  State<ConstellationListScreen> createState() => _ConstellationListScreenState();
}

class _ConstellationListScreenState extends State<ConstellationListScreen> {
  @override
  void initState() {
    super.initState();
    context.read<ConstilationBlocCubit>().fetchConstilations();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Constellations")),
      body: BlocBuilder<ConstilationBlocCubit, ConstilationBlocState>(
        builder: (context, state) {
          if (state is ConstilationBlocLoading) {
            return Center(
              child: Lottie.asset(
                'assets/lottie/rocket.json',
                width: 200,
                height: 200,
              ),
            );
          }

          if (state is ConstilationBlocError) {
            return Center(child: Text(state.message));
          }

          if (state is ConstilationBlocLoaded) {
            return ListView.builder(
              itemCount: state.constellations.length,
              itemBuilder: (context, index) {
                final item = state.constellations[index];

                return GestureDetector(
                  onTap: () { 
                    OnTapHelper.onTap(
                     () =>
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => ConstellationDetailsScreen(constellation: item),
                      ),
                    ));
                  },
                  child: Card(
                    margin: const EdgeInsets.all(12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        ClipRRect(
                          borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
                          child: Image.network(
                            item.image.url,
                            height: 200,
                            width: double.infinity,
                            fit: BoxFit.cover,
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
                            item.englishName,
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