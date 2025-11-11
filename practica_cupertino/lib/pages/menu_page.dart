import 'package:flutter/cupertino.dart';
import 'list_view_page.dart';

class MenuPage extends StatelessWidget {
  const MenuPage({super.key});

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      navigationBar: const CupertinoNavigationBar(
        middle: Text('MENU'),
      ),
      child: SafeArea(
        child: ListView(
          children: [
            CupertinoButton(
              child: const Text('Home'),
              onPressed: () {
                Navigator.push(
                  context,
                  CupertinoPageRoute(builder: (_) => const ListViewPage()),
                );
              },
            ),
            CupertinoButton(
              child: const Text('Profile'),
              onPressed: () {},
            ),
            CupertinoButton(
              child: const Text('Settings'),
              onPressed: () {},
            ),
            CupertinoButton(
              child: const Text('Logout'),
              onPressed: () {
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
    );
  }
}
