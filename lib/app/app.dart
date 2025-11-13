import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';
import 'package:github_repo/features/home/bindings/home_binding.dart';

import '../features/home/screen/repo_list_screen.dart';

class CrudApp extends StatelessWidget{
  const CrudApp({super.key});

  @override
  Widget build(BuildContext context) {
     return GetMaterialApp(
       initialRoute: '/home',
       getPages: [
         GetPage(
             name: '/home',
             page: () => RepoListScreen(),
             binding: HomeBinding()
         )
       ],
       title: 'Crud App',
       debugShowCheckedModeBanner: false,
       home: RepoListScreen(),
     );
  }



}