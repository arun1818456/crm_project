import '../../exports.dart';

checkingRoute(
    {required bool subscriptionMode,
    required String userType,
    required bool newUser}) {
  print("-subscriptionMode-$subscriptionMode---userType-$userType----newUser-$newUser");
//  User is In [Subscription Mode] checking route.
  if (subscriptionMode == true) {
    //  user is Admin
    if (userType == 'team_admin') {
      Get.offAllNamed(AppRoutes.adminHome,);
    }
    // user is Team Member or My Self
    else {
      Get.offAllNamed(AppRoutes.mainScreen,
          arguments: {"expire": false, "user_type": userType});
    }
  }
  //  user is [Not In subscription Mode && New User] checking Route.
  else if (newUser == true) {
    // user is New and My Self Person
    if (userType == "my_self") {
      Get.offAllNamed(AppRoutes.subscriptionScreen);
    }else
    // user is new and team_admin
    if (userType == "team_admin") {
      Get.offAllNamed(AppRoutes.teamSubscriptionScreen);
    }else
    //user is team Member
    if (userType == "team_member") {
      Get.offAllNamed(AppRoutes.subscriptionScreen);
    }else
    if(userType=="not_selected"){
      Get.offAllNamed(AppRoutes.passKeyScreen);
    }
  }
  //user is Old Subscription Person checking Route
  else {
    //user is team admin  not subscribed
    if (userType == "team_admin") {
      Get.offAllNamed(AppRoutes.adminHome);
    }
    // user is my self or team member  but not subscribed
    if (userType == "my_self" || userType == "team_member") {
      Get.offAllNamed(AppRoutes.mainScreen,
          arguments: {"expire": true, "user_type": userType});
    }
    // other  if user is created account but details not verified
    else {
      Get.offAllNamed(AppRoutes.passKeyScreen);
    }
  }
}
