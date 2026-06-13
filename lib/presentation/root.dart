import 'package:circle_mart_app/core/utils/app_colors.dart';
import 'package:circle_mart_app/core/utils/app_icons.dart';
import 'package:circle_mart_app/presentation/settings/screens/settings_tab.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class Root extends StatefulWidget {
  const Root({super.key});

  @override
  State<Root> createState() => _RootState();
}

class _RootState extends State<Root> {
  int currentScreen = 0;
  final List<Widget> screens = [
    HomeScreen(),
    CategoriesScreen(),
    MapScreen(),
    SettingsTab(),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(index: currentScreen, children: screens),
      bottomNavigationBar: Container(
        height: 90,
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.1),
              blurRadius: 10,
              spreadRadius: 1,
              offset: const Offset(0, -3),
            ),
          ],
        ),
        child: Directionality(
          textDirection: Directionality.of(context),
          child: BottomNavigationBar(
            elevation: 0,
            backgroundColor: AppColors.primary,
            type: BottomNavigationBarType.fixed,
            currentIndex: currentScreen,
            onTap: (index) {
              setState(() {
                currentScreen = index;
              });
            },
            showSelectedLabels: false,
            showUnselectedLabels: false,
            selectedFontSize: 0,
            unselectedFontSize: 0,
            items: [
              BottomNavigationBarItem(
                icon: SizedBox(
                  height: 26,
                  width: 26,
                  child: SvgPicture.asset(
                    AppIcons.home,
                    colorFilter: ColorFilter.mode(
                      currentScreen == 0 ? AppColors.red : AppColors.gray,
                      BlendMode.srcIn,
                    ),
                  ),
                ),
                label: '',
              ),
              BottomNavigationBarItem(
                icon: SizedBox(
                  height: 26,
                  width: 26,
                  child: SvgPicture.asset(
                    AppIcons.categories,
                    colorFilter: ColorFilter.mode(
                      currentScreen == 1 ? AppColors.red : AppColors.gray,
                      BlendMode.srcIn,
                    ),
                  ),
                ),
                label: '',
              ),
              BottomNavigationBarItem(
                icon: SizedBox(
                  height: 26,
                  width: 26,
                  child: SvgPicture.asset(
                    AppIcons.map,
                    colorFilter: ColorFilter.mode(
                      currentScreen == 2 ? AppColors.red : AppColors.gray,
                      BlendMode.srcIn,
                    ),
                  ),
                ),
                label: '',
              ),
              BottomNavigationBarItem(
                icon: SizedBox(
                  height: 26,
                  width: 26,
                  child: SvgPicture.asset(
                    AppIcons.settings,
                    colorFilter: ColorFilter.mode(
                      currentScreen == 3 ? AppColors.red : AppColors.gray,
                      BlendMode.srcIn,
                    ),
                  ),
                ),
                label: '',
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: Colors.red,
      body: Center(
        child: Column(
          children: [
            Text('Home Screen', style: TextStyle(color: Colors.black)),
          ],
        ),
      ),
    );
  }
}

class CategoriesScreen extends StatelessWidget {
  const CategoriesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: Colors.blue,
      body: Center(child: Text('Categories Screen')),
    );
  }
}

class MapScreen extends StatelessWidget {
  const MapScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(body: Center(child: Text('Map Screen')));
  }
}
