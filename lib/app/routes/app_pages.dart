import 'package:crm_project/app/modules/screens/common/views/edit_lead_screen.dart';
import 'package:crm_project/app/modules/screens/leads/views/short_by_screen.dart';
import 'package:crm_project/app/modules/screens/reports/views/done_task.dart';
import 'package:crm_project/app/modules/screens/reports/views/missed_tasks.dart';
import 'package:crm_project/app/modules/screens/reports/views/task_scheduled.dart';
import 'package:crm_project/app/modules/screens/reports/views/total_calls.dart';

import '../../exports.dart';

class AppPages {
  static const init = AppRoutes.splashRoute;

  static final routes = [
    GetPage(
      name: AppRoutes.splashRoute,
      page: () => const SplashScreen(),
      bindings: [SplashBinding()],
    ),
    GetPage(
      name: AppRoutes.homeScreen,
      page: () => const HomeScreen(),
      bindings: [HomeBinding()],
    ),
    GetPage(
      name: AppRoutes.mainScreen,
      page: () => const BottomBar(),
      bindings: [BottomBinding()],
    ),
    GetPage(
      name: AppRoutes.taskScreen,
      page: () => const TaskScreen(),
      bindings: [TaskBinding()],
    ),
    GetPage(
      name: AppRoutes.callingScreen,
      page: () => const CallingScreen(),
      bindings: [CallingScreenBinding()],
    ),
    GetPage(
      name: AppRoutes.addLeadDataScreen,
      page: () => const AddLeadDataScreen(),
      bindings: [AddLeadDataBinding()],
    ),
    GetPage(
      name: AppRoutes.signUpScreen,
      page: () => const SignUpScreen(),
      bindings: [SignupBinding()],
    ),
    GetPage(
      name: AppRoutes.loginScreen,
      page: () => const LoginScreen(),
      bindings: [LoginBinding()],
    ),
    GetPage(
      name: AppRoutes.detailsScreen,
      page: () => const DetailsScreen(),
      bindings: [DetailsBinding()],
    ),
    GetPage(
      name: AppRoutes.subscriptionScreen,
      page: () => const SubscriptionScreen(),
      bindings: [SubscriptionBinding()],
    ),
    GetPage(
      name: AppRoutes.teamSubscriptionScreen,
      page: () => const TeamSubscriptionScreen(),
      bindings: [TeamSubscriptionBinding()],
    ),
    GetPage(
      name: AppRoutes.forgetPasswordScreen,
      page: () => const ForgotPasswordScreen(),
      bindings: [ForgetBinding()],
    ),
    GetPage(
      name: AppRoutes.notificationScreen,
      page: () => const NotificationScreen(),
      bindings: [NotificationBinding()],
    ),
    GetPage(
      name: AppRoutes.uniqueViewScreen,
      page: () => const UniqueScreen(),
      bindings: [UniqueBinding()],
    ),
    GetPage(
      name: AppRoutes.successfulPage,
      page: () => const SuccessFullPage(),
    ),
    GetPage(
      name: AppRoutes.passKeyScreen,
      page: () => const PassKeyScreen(),
      bindings: [PassKeyBinding()],
    ),
    GetPage(
      name: AppRoutes.memberWelcomeScreen,
      page: () => const MemberWelcome(),
    ),
    GetPage(
      name: AppRoutes.addCallData,
      page: () => const AddCallDataScreen(),
      bindings: [AddCallDataBinding()],
    ),
    GetPage(
      name: AppRoutes.callResponseScreen,
      page: () => const CallResponse(),
      bindings: [CallResponseBinding()],
    ),
    GetPage(
      name: AppRoutes.staging,
      page: () => const StagingScreen(),
      bindings: [StagingBinding()],
    ),
    GetPage(
      name: AppRoutes.blockLeadPage,
      page: () => const BlockLeadPage(),
      bindings: [BlockLeadBinding()],
    ),
    GetPage(
      name: AppRoutes.editLeadScreen,
      page: () => const EditLeadScreen(),
    ),
    GetPage(
      name: AppRoutes.totalCallScreen,
      page: () => const TotalCallScreen(),
    ),
    GetPage(
      name: AppRoutes.taskScheduled,
      page: () => const TaskScheduled(),
    ),
    GetPage(
      name: AppRoutes.doneTask,
      page: () => const DoneTasks(),
    ),
    GetPage(
      name: AppRoutes.missedTasks,
      page: () => const MissedTasks(),
    ),
 GetPage(
      name: AppRoutes.shortByFilter,
      page: () => const ShortByFilter(),
    ),

    //Admin Routes

    GetPage(
      name: AppRoutes.startPage,
      page: () => const StartPage(),
    ),
    GetPage(
      name: AppRoutes.adminHome,
      page: () => const AdminHome(),
      bindings: [AdminHomeBinding()],
    ),
    GetPage(
      name: AppRoutes.teamPerformance,
      page: () => const TeamPerformance(),
      bindings: [TeamPerformanceBinding()],
    ),
    GetPage(
      name: AppRoutes.accessPage,
      page: () => const AccessPage(),
      bindings: [AccessBinding()],
    ),
    GetPage(
      name: AppRoutes.ownProfile,
      page: () => const OwnProfile(),
      bindings: [OwnProfileBinding()],
    ),
  ];
}
