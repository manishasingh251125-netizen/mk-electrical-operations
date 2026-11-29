import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'core/app_theme.dart';
import 'features/auth/login_screen.dart';
import 'features/dashboard/dashboard_screen.dart';
import 'features/sites/sites_screen.dart';
void main()=>runApp(const MKElectricalsApp());
final _router=GoRouter(routes:[GoRoute(path:'/',builder:(_,__)=>const LoginScreen()),GoRoute(path:'/dashboard',builder:(_,__)=>const DashboardScreen()),GoRoute(path:'/sites',builder:(_,__)=>const SitesScreen())]);
class MKElectricalsApp extends StatelessWidget{const MKElectricalsApp({super.key});@override Widget build(BuildContext context)=>MaterialApp.router(title:'MK Electricals',debugShowCheckedModeBanner:false,theme:AppTheme.light(),routerConfig:_router);}