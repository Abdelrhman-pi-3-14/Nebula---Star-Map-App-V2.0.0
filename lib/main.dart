// main.dart
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:nebula/business_logic/cubit/hubble_cubit/hubble_cubit.dart';
import 'package:nebula/business_logic/cubit/nasa_cubit/nasa_cubit.dart';
import 'package:nebula/business_logic/cubit/night_sky_cubit/night_sky_cubit.dart';
import 'package:nebula/business_logic/cubit/settings_cubit/settings_cubit.dart';
import 'package:nebula/business_logic/cubit/stars_cubit/constilation_bloc_cubit.dart';
import 'package:nebula/data/local/cache/constellation_cache.dart';
import 'package:nebula/data/local/cache/hubble_cache.dart';
import 'package:nebula/data/local/cache/image_cache.dart';
import 'package:nebula/data/local/cache/nasa_api_cache.dart';
import 'package:nebula/data/local/shared_prefrences/shared_prefrences.dart';
import 'package:nebula/data/repositories/hubble_repo.dart';
import 'package:nebula/data/repositories/sensor_repos.dart';
import 'package:nebula/data/repositories/star_constellations.dart';
import 'package:nebula/data/services/local/caching/constlation_caching.dart';
import 'package:nebula/data/services/local/caching/hubble_caching.dart';
import 'package:nebula/data/services/local/caching/nasa_caching.dart';
import 'package:nebula/data/services/remote/constilation_service.dart';
import 'package:nebula/data/services/remote/hubble_service.dart';
import 'package:nebula/data/services/remote/nasa_pic_of_day.dart';
import 'package:nebula/data/repositories/nasa_api_repo.dart';
import 'package:nebula/presentation/navigation/app_routes.dart';
import 'package:nebula/presentation/theme/app_theme.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

// Load environment variables from .env file
  await dotenv.load(fileName: ".env");

// Initialize Hive and register adapters
  await Hive.initFlutter();
  Hive.registerAdapter(ConstellationModelCacheAdapter());
  Hive.registerAdapter(ImageModelCacheAdapter());
  Hive.registerAdapter(HubblePhotoCacheAdapter());
  Hive.registerAdapter(ApodModelCachingAdapter());

// SharedPreferences cleanup for testing (uncomment if needed)
  await UserSharedPrefs.init();

// Open Hive boxes for caching
  final apodCacheBox = await Hive.openBox<ApodModelCaching>('apodCache');
  final metaBox = await Hive.openBox('meta');
  final hubbleImagesBox =
      await Hive.openBox<List<HubblePhotoCacheModel>>('hubbleImagesCache');
  final constellationBox =
      await Hive.openBox<List<ConstellationModelCache>>('constellationCache');

// Initialize caching and service layers
  final nasaCaching = NasaApiCaching(apodCacheBox, metaBox);
  final nasaService = NasaPicOfDay();
  final nasaRepo = NasaApiRepo(nasaCaching, nasaService);

  final hubbleCaching = HubbleCaching(hubbleImagesBox);
  final hubbleService = HubbleService();
  final hubbleRepo = HubbleRepo(hubbleService, hubbleCaching);

  final constellationCaching = ConstellationCaching(constellationBox);
  final constellationService = ConstellationsService();
  final constellationRepo =
  ConstellationsRepo(constellationService, constellationCaching);

  final sensorRepo = SensorRepository();

  runApp(MyApp(
      nasaRepo: nasaRepo,
      hubbleRepo: hubbleRepo,
      constellationRepo: constellationRepo,
      sensorRepo: sensorRepo));
}

class MyApp extends StatelessWidget {
  final NasaApiRepo nasaRepo;
  final HubbleRepo hubbleRepo;
  final ConstellationsRepo constellationRepo;
  final SensorRepository sensorRepo;

  const MyApp(
      {super.key,
      required this.nasaRepo,
      required this.hubbleRepo,
      required this.constellationRepo,
      required this.sensorRepo});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => NasaCubit(nasaRepo)),
        BlocProvider(create: (_) => HubbleCubit(hubbleRepo)),
        BlocProvider(create: (_) => ConstilationBlocCubit(constellationRepo)),
        BlocProvider(create: (_) => NightSkyCubit(repository: sensorRepo)),
        BlocProvider(create: (_) => SettingsCubit()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: AppTheme().lightTheme,
        darkTheme: AppTheme().darkTheme,
        themeMode: ThemeMode.system,
        initialRoute: AppRoutes.firstScreen,
        routes: AppRoutes.routes(),
      ),
    );
  }
}
