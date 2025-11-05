class ApiConstants {
  static const String baseUrl = "https://api.themoviedb.org/3";
  static const String imageBaseUrl = "https://image.tmdb.org/t/p/w500";

  static const String apiKey = "62c38ce17863ef484bc7ed6f96bca2a0";
  static const String bearerToken = "eyJhbGciOiJIUzI1NiJ9.eyJhdWQiOiI2MmMzOGNlMTc4NjNlZjQ4NGJjN2VkNmY5NmJjYTJhMCIsIm5iZiI6MTYzMzg0MTQ0MS42NDk5OTk5LCJzdWIiOiI2MTYyNzEyMTg5ZDk3ZjAwODlkMDY1ZjciLCJzY29wZXMiOlsiYXBpX3JlYWQiXSwidmVyc2lvbiI6MX0.bKhjPSRphr_bfzMPPynwITIYSaT8jfVz8YmrhGknrg0";

  // Endpoints
  static const String trendingAllDay = "/trending/all/day";
  static const String nowPlayingMovies = "/movie/now_playing";
  static const String topRatedMovies = "/movie/top_rated";
  static const String searchMovie = "/search/movie";
}