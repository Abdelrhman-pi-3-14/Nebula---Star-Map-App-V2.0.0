// test/widget_test.dart
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive/hive.dart';
import 'package:nebula/data/local/cache/constellation_cache.dart';
import 'package:nebula/data/local/cache/hubble_cache.dart';
import 'package:nebula/data/local/cache/nasa_api_cache.dart';
import 'package:nebula/data/repositories/hubble_repo.dart';
import 'package:nebula/data/repositories/nasa_api_repo.dart';
import 'package:nebula/data/repositories/sensor_repos.dart';
import 'package:nebula/data/repositories/star_constellations.dart';
import 'package:nebula/data/services/local/caching/constlation_caching.dart';
import 'package:nebula/data/services/local/caching/hubble_caching.dart';
import 'package:nebula/data/services/local/caching/nasa_caching.dart';
import 'package:nebula/data/services/remote/constilation_service.dart';
import 'package:nebula/data/services/remote/hubble_service.dart';
import 'package:nebula/data/services/remote/nasa_pic_of_day.dart';

import 'package:nebula/main.dart';

void main() {
  testWidgets('App builds without crashing', (WidgetTester tester) async {
    final apodCacheBox = await Hive.openBox<ApodModelCaching>('apodCache');
    final metaBox = await Hive.openBox('meta');
    final hubbleImagesBox =
    await Hive.openBox<List<HubblePhotoCacheModel>>('hubbleImagesCache');
    final constellationBox =
    await Hive.openBox<List<ConstellationModelCache>>('constellationCache');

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

    await tester.pumpWidget(MyApp(
      nasaRepo: nasaRepo,
      hubbleRepo: hubbleRepo,
      constellationRepo: constellationRepo,
      sensorRepo: sensorRepo,
    ));

    await tester.pump();

    expect(find.byType(MaterialApp), findsOneWidget);
  });
}