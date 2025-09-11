import 'package:flutter/material.dart';
import 'package:xcrm/app/constants.dart';
import 'package:xcrm/utils/utils.dart';

class HomeTabBarPage extends StatefulWidget {
  const HomeTabBarPage({super.key});

  @override
  State<HomeTabBarPage> createState() => _HomeTabBarPageState();
}

class _HomeTabBarPageState extends State<HomeTabBarPage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: tabList.length, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Home"),
        leading: IconButton(
          icon: const Icon(Icons.menu),
          onPressed: () => customPrintLog("Menu pressed"),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.account_circle),
            onPressed: () => customPrintLog("Account pressed"),
          ),
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              customPrintLog("Logout pressed");
              Navigator.pop(context);
            },
          ),
        ],
        bottom: TabBar(
          controller: _tabController,
          tabs: tabList.map((tab) => Tab(text: tab.label)).toList(),
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: tabList.map((tab) => tab.content).toList(),
      ),
    );
  }
}
