import 'package:xcrm/presentation/ui/user/user_register_view.dart';
import 'package:xcrm/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:xcrm/presentation/pages/form_db_page.dart';
import 'package:xcrm/presentation/pages/home/home_navbar_page.dart';
import 'package:xcrm/presentation/pages/home/home_tabbar_page.dart';
import 'package:xcrm/presentation/styles/dimens.dart';
import 'package:xcrm/presentation/ui/navigation_button.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Login")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          spacing: kSpaceHuge,
          children: [
            Image.asset('assets/images/basket_1.png', width: 150, height: 150),
            NavigationButton(
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const HomeNavigationBarPage(),
                ),
              ),
              label: 'Home con NavigationBar',
            ),
            NavigationButton(
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const HomeTabBarPage()),
              ),
              label: 'Home con TabBar',
            ),
            NavigationButton(
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const FormDbPage()),
              ),
              label: 'Form con Database',
            ),
            NavigationButton(
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const Placeholder()),
              ),
              label: 'List Games',
            ),
            NavigationButton(
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const Placeholder()),
              ),
              label: 'Live Games',
            ),
            NavigationButton(
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const UserRegisterView(),
                ),
              ),
              label: "registration",
            ),
          ],
        ),
      ),
    );
  }
}
