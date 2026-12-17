import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

// #region kabuk_ekrani
class KabukEkrani extends StatelessWidget {
  const KabukEkrani({super.key, required this.kabuk});

  final StatefulNavigationShell kabuk;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: kabuk,
      bottomNavigationBar: NavigationBar(
        selectedIndex: kabuk.currentIndex,
        onDestinationSelected: (i) =>
            kabuk.goBranch(i, initialLocation: i == kabuk.currentIndex),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.view_list_outlined),
            label: 'Katalog',
          ),
          NavigationDestination(
            icon: Icon(Icons.calendar_view_week_outlined),
            label: 'Program',
          ),
          NavigationDestination(
            icon: Icon(Icons.campaign_outlined),
            label: 'Duyurular',
          ),
        ],
      ),
    );
  }
}
// #endregion kabuk_ekrani
