// presentation/ui/pages/home/screens/main/home/news_screen/news_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lottie/lottie.dart';
import 'package:nebula/business_logic/cubit/nasa_cubit/nasa_cubit.dart';
import 'package:nebula/helpers/on_tap_helper.dart';

class NewsScreen extends StatefulWidget {
  const NewsScreen({super.key});

  @override
  State<NewsScreen> createState() => _NewsScreenState();
}

class _NewsScreenState extends State<NewsScreen> {
  @override
  void initState() {
    super.initState();
    context.read<NasaCubit>().getTodaysPic();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: const Text('NASA Picture of the Day'),
        backgroundColor: Colors.transparent,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () =>  OnTapHelper.onTap(
            () => Navigator.pop(context)
          ),
        ),
      ),
      body: BlocBuilder<NasaCubit, NasaCubitState>(
        builder: (context, state) {
          if (state is NasaCubitLoading) {
            return Center(
              child: Lottie.asset(
                'assets/lottie/rocket.json',
                width: 200,
                height: 200,
              ),
            );
          }

          if (state is NasaCubitLoaded) {
            final data = state.apod;

            return SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ClipRRect(
                    child: Image.network(
                      data.url,
                      width: double.infinity,
                      fit: BoxFit.cover,

                      loadingBuilder: (context, child, loadingProgress) {
                        if (loadingProgress == null) return child;

                        return SizedBox(
                          height: 250,
                          child: Center(
                            child: CircularProgressIndicator(
                              value: loadingProgress.expectedTotalBytes != null
                                  ? loadingProgress.cumulativeBytesLoaded /
                                      loadingProgress.expectedTotalBytes!
                                  : null,
                            ),
                          ),
                        );
                      },

                      errorBuilder: (context, error, stackTrace) {
                        return const SizedBox(
                          height: 250,
                          child: Center(
                            child: Icon(Icons.broken_image, size: 50),
                          ),
                        );
                      },
                    ),
                  ),

                  const SizedBox(height: 32),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Text(
                      data.title,
                      style: const TextStyle(
                        fontSize: 26, // bigger
                        fontWeight: FontWeight.bold, // bold
                    ),
                  )),

                  const SizedBox(height: 24),

Padding(
  padding: const EdgeInsets.symmetric(horizontal: 20),
  child: Text(
    data.explanation,
    textAlign: TextAlign.start,
    style: const TextStyle(
      fontSize: 16,
      height: 1.8,
      letterSpacing: 0.3, 
    ),
  ),
) ,
                  const SizedBox(height: 200),
                ],
              ),
            );
          }

          if (state is NasaCubitError) {
            return Center(
              child: Text(
                state.message,
                style: const TextStyle(fontSize: 16),
                textAlign: TextAlign.center,
              ),
            );
          }

          return const SizedBox();
        },
      ),
    );
  }
}