class ApiConstants {
  static const String baseUrl = "https://jsonplaceholder.typicode.com";
  static const String usersEndpoint = "/users";
  static String get usersUrl => "$baseUrl$usersEndpoint";
  static const String postsEndpoint = "/posts";
  static const String albumsEndpoint = "/albums";
}