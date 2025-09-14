import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../features/auth/views/login_screen.dart';
import '../features/auth/views/signup_screen.dart';
import '../features/posts/views/post_screen.dart';
import '../features/auth/repos/auth_repository.dart';

final routerProvider = Provider<GoRouter>((ref) {
  final auth = ref.watch(authRepositoryProvider);

  return GoRouter(
    initialLocation: "/",
    refreshListenable: auth, // 로그인 상태 변경 시 라우터 새로고침
    redirect: (context, state) {
      final isLoggedIn = auth.currentUser != null;

      if (!isLoggedIn) {
        if (state.subloc != "/login" && state.subloc != "/signup") {
          return "/login";
        }
      } else {
        if (state.subloc == "/login" || state.subloc == "/signup") {
          return "/";
        }
      }
      return null;
    },
    routes: [
      GoRoute(
        path: "/",
        builder: (context, state) => const PostScreen(),
      ),
      GoRoute(
        path: "/login",
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: "/signup",
        builder: (context, state) => const SignupScreen(),
      ),
    ],
  );
});
