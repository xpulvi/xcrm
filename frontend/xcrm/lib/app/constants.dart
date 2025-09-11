import 'package:flutter/material.dart';
import 'package:xcrm/domain/models/home_tab.dart';
import 'package:xcrm/presentation/pages/home/tab/grid_tab.dart';
import 'package:xcrm/presentation/pages/home/tab/list_future_tab.dart';
import 'package:xcrm/presentation/pages/home/tab/list_tab.dart';

final List<HomeTab> tabList = [
  HomeTab(label: "List", icon: Icons.list_alt, content: const ListTab()),
  HomeTab(label: "Grid", icon: Icons.grid_view, content: const GridTab()),
  HomeTab(
    label: "List Future",
    icon: Icons.cloud_download,
    content: const ListFutureTab(),
  ),
];

final List<HomeTab> tabBascketList = [
  HomeTab(label: "Live", icon: Icons.sports_basketball, content: Placeholder()),
  HomeTab(label: "set_point", icon: Icons.equalizer, content: Placeholder()),
];
