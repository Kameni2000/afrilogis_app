import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

// Pages à afficher
import 'home_page.dart';
import 'logements_page.dart';
import 'consommation_page.dart';
import 'historique_page.dart';
import 'profil_page.dart';

// Provider pour l’index de navigation
final navIndexProvider = StateProvider<int>((ref) => 0);

class DashboardScreen extends ConsumerWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentIndex = ref.watch(navIndexProvider);

    final pages = [
      const HomePage(key: ValueKey('home')),
      const LogementsPage(key: ValueKey('logements')),
      const ConsommationPage(key: ValueKey('conso')),
      const HistoriquePage(key: ValueKey('historique')),
      const ProfilPage(key: ValueKey('profil')),
    ];

    return Scaffold(
      body: AnimatedSwitcher(
        duration: const Duration(milliseconds: 300),
        switchInCurve: Curves.easeInOut,
        switchOutCurve: Curves.easeInOut,
        transitionBuilder: (child, animation) {
          return SlideTransition(
            position: Tween<Offset>(
              begin: const Offset(1.0, 0.0),
              end: Offset.zero,
            ).animate(animation),
            child: child,
          );
        },
        child: pages[currentIndex],
      ),

      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          boxShadow: [
            BoxShadow(color: Colors.black12, blurRadius: 8),
          ],
        ),
        child: BottomNavigationBar(
          currentIndex: currentIndex,
          onTap: (index) =>
              ref.read(navIndexProvider.notifier).state = index,
          selectedItemColor: Colors.blueAccent,
          unselectedItemColor: Colors.grey,
          backgroundColor: Colors.white,
          type: BottomNavigationBarType.fixed,
          showUnselectedLabels: false,
          items: const [
            BottomNavigationBarItem(
                icon: Icon(Icons.home_outlined), label: 'Accueil'),
            BottomNavigationBarItem(
                icon: Icon(Icons.house_outlined), label: 'Logements'),
            BottomNavigationBarItem(
                icon: Icon(Icons.bolt_outlined), label: 'Conso'),
            BottomNavigationBarItem(
                icon: Icon(Icons.history), label: 'Historique'),
            BottomNavigationBarItem(
                icon: Icon(Icons.person_outline), label: 'Profil'),
          ],
        ),
      ),
    );
  }
}