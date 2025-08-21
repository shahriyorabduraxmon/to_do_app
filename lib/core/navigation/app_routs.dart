import 'package:to_do_app/core/constants/constants.dart';
import 'package:to_do_app/core/navigation/custom_transition_page.dart';
import 'package:to_do_app/core/navigation/routs_contact.dart';
import 'package:go_router/go_router.dart';
import 'package:to_do_app/features/create_task/presentation/views/create_task_page.dart';
import 'package:to_do_app/features/main/presentation/views/main_view.dart';
import 'package:to_do_app/features/splash/presentation/view/splash_page.dart';
import 'package:to_do_app/features/tasks/presentation/views/tasks_page.dart';

sealed class AppRouts {

  static GoRouter router = GoRouter(
    navigatorKey: navigatorKey,
    initialLocation: '/splash',
    routes: [
      GoRoute(
        name: RoutsContact.splash,
        path: '/splash',
        pageBuilder: (context, state) => customTransitionPage(
          context: context,
          state: state,
          child: const SplashPage(),
        ),
      ),
      GoRoute(
        name: RoutsContact.main,
        path: '/main',
        pageBuilder: (context, state) => customTransitionPage(
          context: context,
          state: state,
          child: MainView(),
        ),
      ),
      GoRoute(
        name: RoutsContact.createTask,
        path: '/create_task',
        pageBuilder: (context, state) => customTransitionPage(
          context: context,
          state: state,
          child: CreateTaskPage(),
        ),
      ),
      GoRoute(
        name: RoutsContact.tasks,
        path: '/tasks',
        pageBuilder: (context, state) => customTransitionPage(
          context: context,
          state: state,
          child: TasksPage(),
        ),
      ),
    ],
  );
}
