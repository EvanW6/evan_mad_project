import 'package:evan_mad_project/PopularRamenShopPage.dart';
import 'package:evan_mad_project/RamenShopPage.dart';
import 'package:flutter/material.dart';
import 'AboutPage.dart';
import 'Drawer.dart';
import 'HomePage.dart';
import 'LoginPage.dart';
import 'ProfilePage.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: LoginPage(),
    );
  }
}

class MainHome extends StatefulWidget {
  final String emailId;

  const MainHome({super.key, required this.emailId});

  @override
  State<MainHome> createState() => _MainHomeState();
}

class _MainHomeState extends State<MainHome> {
  int _drawerIndex = 0;

  final List<String> _titles = [
    'Home',
    'Restaurants',
    'Profile',
    'About',
  ];
  late final ProfilePage _profilePage;

@override
void initState() {
  super.initState();
  _profilePage = ProfilePage(emailId: widget.emailId);
}

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3, // Home, Shops, Popular
      child: Scaffold(
        appBar: AppBar(
          title: Text(_titles[_drawerIndex]),
          backgroundColor: Colors.redAccent,
          bottom: _drawerIndex <= 0
              ? const TabBar(
                  tabs: [
                    Tab(icon: Icon(Icons.home), text: 'Home'),
                    Tab(icon: Icon(Icons.store), text: 'Restaurants'),
                    Tab(icon: Icon(Icons.local_fire_department), text: 'Popular'),
                  ],
                )
              : null,
        ),
        drawer: MyDrawer(
          emailId: widget.emailId,
          onTap: (context, i, txt) {
            Navigator.pop(context);
            setState(() {
              _drawerIndex = i;
            });
          },
        ),
        body: _buildBody(),
      ),
    );
  }

  Widget _buildBody() {
    switch (_drawerIndex) {
      case 0:
      return TabBarView(
          children: [
            Home(emailId: widget.emailId),
            RamenShopPage(emailId: widget.emailId),
            PopularRamenShopPage(emailId: widget.emailId),
          ],
        );
      case 1:
        return RamenShopPage(emailId: widget.emailId);
      case 2:
        return _profilePage;
      case 3:
        return const About();
      default:
        return Home(emailId: widget.emailId,);
    }
  }
}