import '../../../exports.dart';
import '../../../main.dart';

class LocalStorage {
  static const String userProfile = "userProfile";
  static const String adminData = "adminData";
  static const String adminTeamLength = "adminTeamLength";

  // user Data profile
  saveUserData(UserDataModel? model) async {
    localStorage.write(userProfile, jsonEncode(model));
  }

  UserDataModel? getUserData() {
    final String? jsonString = localStorage.read(userProfile);
    if (jsonString != null) {
      return UserDataModel.fromJson(jsonDecode(jsonString));
    }
    return null;
  }

  saveAdminData(Map data) {
    localStorage.write(adminData, data);
  }

  getAdminData() {
    return localStorage.read(adminData);
  }
  deleteAdminData(){
    localStorage.remove(adminData);
  }

  saveAdminTeamLength(int length){
    print(length);
    localStorage.write(adminTeamLength, length);
  }
  readAdminTeamLength(){
    return  localStorage.read(adminTeamLength);
  }


  deleteAllData() {
    localStorage.remove(userProfile);
  }
}
