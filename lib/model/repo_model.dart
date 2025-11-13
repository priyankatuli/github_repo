class RepoModel{

  final String name;
  final String ownerLogin;
  final int stargazersCount;

  RepoModel({
    required this.name,
    required this.ownerLogin,
    required this.stargazersCount}
  );

  factory RepoModel.fromJson(Map<String,dynamic>json){
     return RepoModel(
         name: json['name'] ?? 'Unknown',
         ownerLogin: json['owner']?['login'] ?? 'Unknown',
         stargazersCount: json['stargazers_count'] ?? 0

     );
  }

}