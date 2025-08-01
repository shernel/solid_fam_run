import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:solid_fam_run/pages/home/home_page.dart';
import 'package:solid_fam_run/pages/scan/scan_page.dart';

GoRouter router() {
  return GoRouter(
    initialLocation: '/',
    routes: <RouteBase>[
      GoRoute(
        path: '/',
        builder: (BuildContext context, GoRouterState state) {
          return HomePage();
        },
        routes: <RouteBase>[
          GoRoute(
            path: '/scan',
            builder: (BuildContext context, GoRouterState state) {
              return ScanPage();
            },
          ),
        ],
      ),
    ],
  );
}
