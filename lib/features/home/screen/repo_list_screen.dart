import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controller/repo_controller.dart';

class RepoListScreen extends StatelessWidget{
  const RepoListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<RepoController>();

    return Scaffold(
      appBar: AppBar(
        title: Text('Flutter Repositories'),
        bottom: PreferredSize(
          preferredSize: Size.fromHeight(60),
          child: Padding(
            padding: EdgeInsets.all(8),
            child: TextFormField(
              decoration: InputDecoration(
                filled: true,
                fillColor: Colors.white,
                hintText: 'Search Repositories',
                prefixIcon: Icon(Icons.search_rounded),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              onChanged: (value){
                controller.updateQuery(value.isEmpty ? 'flutter' : value);
              },
            ),
          ),
        ),
      ),
      body: GetBuilder<RepoController>(
        builder: (_) {
          if(controller.isLoading && controller.repos.isEmpty){
            return Center(child: CircularProgressIndicator());
          }
          if(controller.repos.isEmpty){
            return Center(child: Text('No Repositories found'));
          }
          return ListView.builder(
            controller: controller.scrollController,
            itemCount: controller.repos.length + (controller.hasMore ? 1 : 0),
            itemBuilder: (context,index){
              if(index < controller.repos.length){
                final repo = controller.repos[index];
                return ListTile(
                  title: Text(repo.name),
                  subtitle: Text(repo.ownerLogin),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(repo.stargazersCount.toString()),
                      SizedBox(width: 5),
                      Icon(Icons.star, color: Colors.amber),
                    ],
                  ),
                );
              } else {
                return Padding(
                  padding: EdgeInsets.all(8),
                  child: Center(child: CircularProgressIndicator()),
                );
              }
            },
          );
        },
      ),
    );
  }
}
