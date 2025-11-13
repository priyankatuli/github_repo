
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:github_repo/model/repo_model.dart';
import '../../../network/api_service.dart';

class RepoController extends GetxController{

  final apiService = ApiService();
  List<RepoModel> repos = [];
  bool isLoading = false;
  bool hasMore = true;  //hasMore = true mane data aro ashte pare ba ache// false mane data ar nei
  int page = 0;
  String query = 'flutter';
  final int perPage = 10;
  final TextEditingController searchTEController = TextEditingController();
  final ScrollController scrollController = ScrollController();


  @override
  void dispose(){
    super.dispose();
    searchTEController.dispose();
    scrollController.dispose();

  }

  @override
  onInit(){
    super.onInit();
    scrollController.addListener(() {
      if (scrollController.position.pixels ==   ///present scroll position
          scrollController.position.maxScrollExtent &&  // scroll er shesh position
          hasMore &&   //
          !isLoading) {
        fetchRepos();
      }
    });
    fetchRepos(isRefresh: true); //initial load
  }

  Future<void> fetchRepos({bool isRefresh = false}) async{
    print('Test start api calling');
    if(isLoading){
      return;
    }
    print('Loading Done');
    if(isRefresh){  //fetchRepos(isRefresh: true ei method jokhn call hobe tkhn user notun kore data ante chacce eikhaner kaj
      page = 1;
      hasMore = true;
      repos.clear();
    }
    isLoading = true;
    update();
    try{
      final response = await apiService.fetchFlutterRepos(
          query: query,
          page: page,
          perPage: perPage
      );
      print(response);
        if(response.isEmpty){
           hasMore = false;
      }else{
        repos.addAll(response);
        page++;
      }
    }catch(e){
      print('Error: $e');
    }
    isLoading = false;
    update();
  }

  void updateQuery(String newQuery){
    query = newQuery;
    fetchRepos(isRefresh: true);

  }
}