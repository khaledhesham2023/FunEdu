abstract final class AppRoutes {
  static const String splash = '/splash';
  static const String onboarding = '/onboarding';
  static const String signIn = '/auth';
  static const String signUpPath = 'sign-up';
  static const String signUpLocation = '$signIn/$signUpPath';
  static const String learn = '/learn';
  static const String leaderboard = '/leaderboard';
  static const String profile = '/profile';
  static const String shop = '/shop';
  static const String lessonPath = 'lesson/:lessonId';
  static String lessonLocation(String id) => '$learn/lesson/$id';
}
