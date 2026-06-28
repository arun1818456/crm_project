//main.dart  ,

export 'package:crm_project/app/modules/Auth/view/subscription_screen.dart';
export 'dart:io';
export 'package:flutter/material.dart';
export 'package:flutter/services.dart';
export 'package:crm_project/my_app.dart';
export 'package:get_storage/get_storage.dart';
export 'package:crm_project/app/modules/screens/common/model/calling_model.dart';
export 'package:cloud_firestore/cloud_firestore.dart';
export 'package:firebase_core/firebase_core.dart';
export 'firebase_options.dart';
//my_app.dart
export 'package:crm_project/app/widgets/login_signup_ui_widget.dart';

export 'package:get/get_core/src/get_main.dart';
export 'package:crm_project/app/routes/app_pages.dart';
export 'package:get/get_navigation/get_navigation.dart';
export 'package:get/get_navigation/src/root/get_material_app.dart';
export 'package:crm_project/app/data/binding/initial_binding.dart';

// Authentication
export 'package:crm_project/app/modules/Auth/controller/signup_controller.dart';
export 'package:crm_project/app/widgets/full_screen_loader.dart';
export 'package:crm_project/app/widgets/text_field.dart';
export 'package:flutter/gestures.dart';
export 'package:crm_project/app/modules/Auth/controller/pass_key_controller.dart';
export 'package:crm_project/app/modules/Auth/controller/login_controller.dart';
export 'package:crm_project/app/modules/Auth/controller/forget_controller.dart';
export 'package:crm_project/app/widgets/network_image_widget.dart';
export 'package:crm_project/app/modules/Auth/controller/detail_controller.dart';
export 'package:crm_project/exports.dart';
export 'package:razorpay_flutter/razorpay_flutter.dart';
export 'package:crm_project/app/values/validations.dart';
export 'package:firebase_messaging/firebase_messaging.dart';
export 'package:firebase_storage/firebase_storage.dart';
export 'package:image_picker/image_picker.dart';
export 'dart:convert';
//initial_binding.dart

export 'package:get/get_instance/src/bindings_interface.dart';
export 'package:crm_project/app/data/binding/local_source_bindings.dart';

//local_source_binding
export 'package:get/get_instance/src/extension_instance.dart';
export 'package:crm_project/app/data/local_data/preference.dart';
//calling_binding.dart
export 'package:crm_project/app/modules/screens/common/controllers/calling_controller.dart';

//calling_controller.dart
export 'package:get/get_state_manager/src/simple/get_controllers.dart';

//calling_screen

export 'package:url_launcher/url_launcher.dart';
export 'package:crm_project/app/values/app_color.dart';
export 'package:crm_project/app/values/text_styles.dart';
export 'package:crm_project/app/widgets/custom_switch.dart';
export 'package:get/get_state_manager/src/simple/get_state.dart';

//add_data_binding.dart
export 'package:crm_project/app/modules/screens/leads/controller/add_data_controller.dart';

//bottom_binding
export 'package:crm_project/app/modules/screens/common/controllers/bottom_controller.dart';
export 'package:crm_project/app/modules/screens/leads/controller/home_controller.dart';

//add_data_controller.dart
export 'package:file_picker/file_picker.dart';

//bottom_controller.dart
export 'package:crm_project/app/modules/screens/common/model/user_model.dart';
export 'package:crm_project/app/modules/screens/tasks/views/task_screen.dart';
export 'package:crm_project/app/modules/screens/leads/views/home_screen.dart';
export 'package:crm_project/app/modules/screens/reports/views/report_screen.dart';
export 'package:crm_project/app/modules/screens/common/model/navigation_item.dart';
export 'package:crm_project/app/modules/screens/prioritizer/views/prioritizer_screen.dart';

//add_data
export 'package:crm_project/app/widgets/button.dart';
export 'package:crm_project/app/values/app_assets.dart';
export 'package:crm_project/app/routes/app_routes.dart';
export 'package:crm_project/app/widgets/list_body.dart';
// prioritizer_screen

export 'package:crm_project/app/modules/screens/prioritizer/controllers/prioritizer_controller.dart';

//report_binding
export 'package:crm_project/app/modules/screens/reports/controllers/report_controller.dart';
export 'package:crm_project/app/modules/screens/leads/controller/notification_controller.dart';
// report screen
export 'package:pie_chart/pie_chart.dart';
//task_binding
export 'package:crm_project/app/values/toast_message.dart';
export 'package:crm_project/app/modules/screens/tasks/controllers/task_controller.dart';
//task controller
export 'package:get/get_rx/src/rx_types/rx_types.dart';
//splash binding
export 'package:crm_project/app/modules/splash/controller/splash_controller.dart';
export 'dart:async';

//app_pages
export 'package:crm_project/app/modules/splash/view/splash_screen.dart';
export 'package:crm_project/app/modules/screens/leads/views/add_data.dart';
export 'package:crm_project/app/modules/splash/binding/splash_binding.dart';
export 'package:crm_project/app/modules/screens/common/views/bottom_bar.dart';
export 'package:crm_project/app/modules/screens/tasks/bindings/task_binding.dart';
export 'package:crm_project/app/modules/screens/leads/bindings/home_binding.dart';
export 'package:crm_project/app/modules/screens/common/views/calling_screen.dart';
export 'package:crm_project/app/modules/screens/common/bindings/calling_binding.dart';
export 'package:crm_project/app/modules/screens/leads/bindings/add_data_binding.dart';
export 'package:crm_project/app/modules/screens/common/bindings/bottom_binding.dart';
export 'package:crm_project/app/modules/Auth/binding/details_binding.dart';
export 'package:crm_project/app/modules/Auth/binding/forget_binding.dart';
export 'package:crm_project/app/modules/Auth/binding/login_binding.dart';
export 'package:crm_project/app/modules/Auth/binding/pass_key_binding.dart';
export 'package:crm_project/app/modules/Auth/binding/signup_binding.dart';
export 'package:crm_project/app/modules/Auth/binding/subscription_binding.dart';
export 'package:crm_project/app/modules/Auth/binding/team_subscription_binding.dart';
export 'package:crm_project/app/modules/Auth/view/details_screen.dart';
export 'package:crm_project/app/modules/Auth/view/forget_pass_screen.dart';
export 'package:crm_project/app/modules/Auth/view/login.dart';
export 'package:crm_project/app/modules/Auth/view/pass_key_screen.dart';
export 'package:crm_project/app/modules/Auth/view/payment_success_page.dart';
export 'package:crm_project/app/modules/Auth/view/signup.dart';
export 'package:crm_project/app/modules/Auth/view/team_subscription_screen.dart';
export 'package:crm_project/app/modules/screens/leads/bindings/notification_binding.dart';
export 'package:crm_project/app/modules/screens/leads/bindings/unique_binding.dart';
export 'package:crm_project/app/modules/screens/leads/views/notification_screen.dart';
export 'package:crm_project/app/modules/screens/leads/views/unique_view_screen.dart';
export 'package:crm_project/app/admin/binding/access_binding.dart';
export 'package:crm_project/app/admin/binding/admin_home_binding.dart';
export 'package:crm_project/app/admin/binding/own_profile_binding.dart';
export 'package:crm_project/app/admin/binding/team_performance_binding.dart';
export 'package:crm_project/app/admin/view/access_page.dart';
export 'package:crm_project/app/admin/view/admin_home.dart';
export 'package:crm_project/app/admin/view/own_profile.dart';
export 'package:crm_project/app/admin/view/start_page.dart';
export 'package:crm_project/app/admin/view/team_performance.dart';
export 'package:crm_project/app/modules/Auth/view/member_welcome.dart';
export 'package:crm_project/app/modules/screens/common/bindings/add_call_data_binding.dart';
export 'package:crm_project/app/modules/screens/common/bindings/call_response_binding.dart';
export 'package:crm_project/app/modules/screens/common/bindings/staging_binding.dart';
export 'package:crm_project/app/modules/screens/common/views/add_call_data_screen.dart';
export 'package:crm_project/app/modules/screens/common/views/call_response.dart';
export 'package:crm_project/app/modules/screens/common/views/staging_screen.dart';
export 'package:crm_project/app/modules/screens/menu_drawer/binding/block_lead_binding.dart';
export 'package:crm_project/app/modules/screens/menu_drawer/view/block_lead_page.dart';
//custom loader

//sign up
export 'package:firebase_auth/firebase_auth.dart';
export 'package:google_sign_in/google_sign_in.dart';
export 'package:crm_project/app/data/server/social_auth.dart';
export 'package:crm_project/app/data/server/payment_server.dart';

// others
export 'package:cached_network_image/cached_network_image.dart';
export 'package:fluttertoast/fluttertoast.dart';

// unique View Screen

export 'package:crm_project/app/modules/screens/leads/controller/unique_view_controller.dart';
export 'package:crm_project/app/widgets/circular_button.dart';

// SubscriptionScreen
export 'package:crm_project/app/modules/Auth/controller/team_subscription_controller.dart';
export 'package:crm_project/app/widgets/subscription_detail_widget.dart';
export 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
export 'package:crm_project/app/modules/Auth/controller/subscription_controller.dart';

//bindings
export 'package:crm_project/app/admin/controller/access_controller.dart';
export 'package:crm_project/app/admin/controller/admin_home_controller.dart';
export 'package:crm_project/app/admin/controller/own_profile_controller.dart';
export 'package:crm_project/app/admin/controller/team_performance_controller.dart';
// admin Screen

export 'package:share_plus/share_plus.dart';
export 'package:crm_project/app/widgets/plan_expire_widget.dart';
export 'package:crm_project/app/widgets/folder_text_widget.dart';
export 'package:crm_project/app/widgets/search_field_box.dart';


// Services
export 'package:app_settings/app_settings.dart';
export 'package:crm_project/app/data/server/server_message.dart';
export 'package:crm_project/app/data/server/user_api.dart';


