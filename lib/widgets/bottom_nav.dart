import 'package:flutter/material.dart';
import 'package:flutter_banking_app/repo/repository.dart';
import 'package:flutter_banking_app/utils/iconly/iconly_bold.dart';
import 'package:flutter_banking_app/views/home.dart';
import 'package:flutter_banking_app/views/profile.dart';
import 'package:flutter_banking_app/views/stats.dart';
import 'package:flutter_banking_app/views/wallet.dart';

class BottomNav extends StatefulWidget {
  const BottomNav({Key? key}) : super(key: key);

  @override
  State<BottomNav> createState() => _BottomNavState();
}

class _BottomNavState extends State<BottomNav> {
  int _selectedIndex = 0;
  static const List<Widget> _widgetOptions = <Widget>[
    const Home(),
    const Wallet(),
    const Stats(),
    const Profile(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _selectedIndex,
        children: _widgetOptions,
      ),
      bottomNavigationBar: NavigationBar(
        backgroundColor: Repository.navbarColor(context),
        indicatorColor: Repository.selectedItemColor(context).withOpacity(0.15),
        selectedIndex: _selectedIndex,
        onDestinationSelected: _onItemTapped,
        labelBehavior: NavigationDestinationLabelBehavior.onlyShowSelected,
        destinations: const [
          NavigationDestination(
            icon: Icon(IconlyBold.Home),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(IconlyBold.Wallet),
            label: 'Wallet',
          ),
          NavigationDestination(
            icon: Icon(IconlyBold.Chart),
            label: 'Stats',
          ),
          NavigationDestination(
            icon: Icon(IconlyBold.Profile),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}
