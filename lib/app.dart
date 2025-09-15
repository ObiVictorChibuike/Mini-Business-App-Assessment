import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'features/businesses/presentation/providers/businesses_provider.dart';
import 'features/businesses/repository/businesses_repository.dart';
import 'features/businesses/data/datasources/businesses_remote_data_source.dart';
import 'core/network/dio_local_adapter.dart';
import 'features/businesses/presentation/pages/business_list_page.dart';

class App extends StatefulWidget {
  const App({super.key});
  @override
  State<App> createState() => _AppState();
}

class _AppState extends State<App> {
  late Dio dio;

  @override
  void initState() {
    super.initState();
    dio = Dio();
    dio.httpClientAdapter = DioLocalAssetAdapter(routeToAsset: {
      'http://local.assets/businesses': 'assets/data/businesses.json',
    });
  }

  @override
  Widget build(BuildContext context) {
    final remote = BusinessesRemoteDataSourceImpl(dio);
    final repo = BusinessesRepository(remote: remote, hive: Hive);

    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => BusinessesProvider(repo: repo)),
      ],
      child: MaterialApp(
        title: 'Mini Businesses',
        theme: ThemeData(primarySwatch: Colors.blue),
        home: const BusinessListPage(),
      ),
    );
  }
}