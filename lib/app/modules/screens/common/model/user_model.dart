class UserDataModel {
  String? adminUid;
  String? uid;
  bool? trial;
  String? name;
  String? email;
  String? bonus;
  String? phone;
  bool? newUser;
  int? memberPack;
  String? userType;
  String? provider;
  String? lastLogin;
  List? teamMembers;
  String? paymentId;
  String? profileUrl;
  String? deviceToken;
  bool? emailVerified;
  String? joiningDate;
  bool? subscriptionMode;
  String? subscriptionLastDay;
  String? subscriptionStartDay;

  UserDataModel(
      {this.uid,
      this.name,
      this.email,
      this.phone,
      this.trial,
      this.bonus,
      this.newUser,
      this.provider,
      this.userType,
      this.lastLogin,
      this.paymentId,
      this.memberPack,
      this.profileUrl,
      this.deviceToken,
      this.joiningDate,
      this.teamMembers,
      this.emailVerified,
      this.subscriptionMode,
      this.subscriptionLastDay,
      this.subscriptionStartDay,
        this.adminUid
      });

  UserDataModel.fromJson(Map<String, dynamic> json) {
    uid = json['uid'];
    adminUid = json['admin_uid'];
    name = json['name'];
    trial = json['trial'];
    phone = json['phone'];
    bonus = json['bonus'];
    email = json['email'];
    adminUid = json['admin_uid'];
    newUser = json['new_user'];
    provider = json['provider'];
    userType = json['user_type'];
    lastLogin = json['last_login'];
    paymentId = json['payment_id'];
    memberPack = json['member_pack'];
    profileUrl = json['profile_url'];
    joiningDate = json['joining_date'];
    teamMembers = json['team_members'];
    deviceToken = json['device_token'];
    emailVerified = json['email_verified'];
    subscriptionMode = json['subscription_mode'];
    subscriptionLastDay = json['subscription_last_day'];
    subscriptionStartDay = json['subscription_start_day'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['uid'] = uid;
    data['name'] = name;
    data['phone'] = phone;
    data['trial'] = trial;
    data['bonus'] = bonus;
    data['email'] = email;
    data['admin_uid'] = adminUid;
    data['new_user'] = newUser;
    data['provider'] = provider;
    data['user_type'] = userType;
    data['payment_id'] = paymentId;
    data['last_login'] = lastLogin;
    data['member_pack'] = memberPack;
    data['profile_url'] = profileUrl;
    data['joining_date'] = joiningDate;
    data['team_members'] = teamMembers;
    data['device_token'] = deviceToken;
    data['email_verified'] = emailVerified;
    data['subscription_mode'] = subscriptionMode;
    data['subscription_last_day'] = subscriptionLastDay;
    data['subscription_start_day'] = subscriptionStartDay;
    return data;
  }
}
