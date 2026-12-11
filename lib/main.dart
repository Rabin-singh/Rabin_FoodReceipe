import 'package:material_ui/material_ui.dart'
    show
        Brightness,
        BuildContext,
        Color,
        ColorScheme,
        GlobalKey,
        Icon,
        Icons,
        IndexedStack,
        MaterialApp,
        NavigationBar,
        NavigationDestination,
        Scaffold,
        State,
        StatefulWidget,
        ThemeData,
        Widget,
        WidgetsFlutterBinding,
        runApp;

import 'screens/favorites_screen.dart';
import 'screens/home_screen.dart';
import 'screens/search_screen.dart';
import 'services/favorites_storage.dart';
import 'services/meal_api.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const RecipeApp());
}

class RecipeApp extends StatefulWidget {
  const RecipeApp({super.key});

  @override
  State<RecipeApp> createState() => _RecipeAppState();
}

class _RecipeAppState extends State<RecipeApp> {
  final MealApi _api = MealApi();
  final FavoritesStorage _favoritesStorage = FavoritesStorage();
  final GlobalKey<FavoritesScreenState> _favoritesKey =
      GlobalKey<FavoritesScreenState>();

  int _selectedIndex = 0;

  void _onFavoritesChanged() {
    _favoritesKey.currentState?.reloadFavorites();
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      HomeScreen(api: _api, onFavoritesChanged: _onFavoritesChanged),
      SearchScreen(api: _api, onFavoritesChanged: _onFavoritesChanged),
      FavoritesScreen(
        key: _favoritesKey,
        api: _api,
        storage: _favoritesStorage,
        onFavoritesChanged: _onFavoritesChanged,
      ),
    ];

    return MaterialApp(
      title: 'Rabin Recipe Explorer',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF5A7D6B),
          brightness: Brightness.light,
        ),
      ),
      home: Scaffold(
        body: IndexedStack(index: _selectedIndex, children: pages),
        bottomNavigationBar: NavigationBar(
          selectedIndex: _selectedIndex,
          onDestinationSelected: (index) {
            setState(() => _selectedIndex = index);
          },
          destinations: const [
            NavigationDestination(
              icon: Icon(Icons.home_outlined),
              selectedIcon: Icon(Icons.home),
              label: 'Home',
            ),
            NavigationDestination(
              icon: Icon(Icons.search_outlined),
              selectedIcon: Icon(Icons.search),
              label: 'Search',
            ),
            NavigationDestination(
              icon: Icon(Icons.favorite_border),
              selectedIcon: Icon(Icons.favorite),
              label: 'Favorites',
            ),
          ],
        ),
      ),
    );
  }
}
