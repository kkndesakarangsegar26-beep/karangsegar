import 'package:flutter/material.dart';
import 'package:karangsegar/MenuType.dart';
import 'package:karangsegar/section/home_section.dart';
import 'package:karangsegar/section/kontak_section.dart';
import 'package:karangsegar/section/potensi_section.dart';
import 'package:karangsegar/section/profile_section.dart';
import 'package:karangsegar/widgets/navbar.dart';
import 'package:karangsegar/widgets/footer.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  MenuType activeMenu = MenuType.home;

  Widget _buildContent() {
    switch (activeMenu) {
      case MenuType.profil:
        return const ProfilSection();
      case MenuType.potensi:
        return const PotensiSection();
      case MenuType.kontak:
        return const KontakSection();
      case MenuType.home:
        return const HomeSection();
      default:
        return const HomeSection();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Navbar(
            activeMenu: activeMenu,
            onMenuSelected: (MenuType menu) {
              setState(() {
                activeMenu = menu;
              });
            },
          ),
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  _buildContent(),
                  const Footer(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}