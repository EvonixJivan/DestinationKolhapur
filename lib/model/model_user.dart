
class UserModelCallBack{
  bool ? result;
  String ? message;
  Users ? users;
  UserModelCallBack(this.result, this.message, this.users);

  UserModelCallBack.fromJson(Map<String, dynamic> json){
    result = json['success'];
    message = json['message'];
    users = json['data'] != null ? Users.fromJson(json['data']) : null;
  }
  Map<String, dynamic> toJson(){
    final Map<String, dynamic>  data= <String, dynamic>{};
    data['success'] = result;
    data['message'] = message;
    if(users != null){
    data['data'] = users!.toJson();
    }
    return data;
  }

}
class Users{
  var  id;
  var  countryId;
  var  stateI;
  var  cityId;
  var  firstName;
  var  lastName;
  var  emailId;
  var  mobileNo;
  var  userName;
  var  password;
  var  profileImage; // baseUrl + image Path
  var  address;
  var  mobileVerifyFlag;
  var  emailVerifyFlag;
  var  rememberToken;
  var  userSessionToken;
  var  createdBy;
  var  createdAt;
  var  updatedBy;
  var  updatedAat;
  var  updateHistory;
  var  deletedAt;
  var  instituteId;
  var  userId;
  var  roleId;
  Users(
      this.id,
      this.countryId,
      this.stateI,
      this.cityId,
      this.firstName,
      this.lastName,
      this.emailId,
      this.mobileNo,
      this.userName,
      this.password,
      this.profileImage,
      this.address,
      this.mobileVerifyFlag,
      this.emailVerifyFlag,
      this.rememberToken,
      this.userSessionToken,
      this.createdBy,
      this.createdAt,
      this.updatedBy,
      this.updatedAat,
      this.updateHistory,
      this.deletedAt,
      this.instituteId,
      this.userId,
      this.roleId);
  Users.fromJson(Map<String, dynamic> json){
    id = json['id'];
    countryId = json['country_id'];
    stateI= json['state_id'];
    cityId= json['city_id'];
    firstName = json['first_name'];
    lastName = json['last_name'];
    emailId = json['email_id'];
    mobileNo = json['mobile_no'];
    userName = json['user_name'];
    password = json['password'];
    profileImage = json['profile_image'];
    address = json['address'];
    mobileVerifyFlag = json['mobile_verify_flag'];
    emailVerifyFlag = json['email_verify_flag'];
    rememberToken = json['remember_token'];
    userSessionToken = json['user_session_token'];
    createdBy = json['created_by'];
    createdAt = json['created_at'];
    updatedBy = json['updated_by'];
    updatedAat = json['updated_at'];
    updateHistory = json['update_history'];
    deletedAt = json['deleted_at'];
    instituteId = json['institute_id'];
    userId = json['user_id'];
    roleId = json['role_id'];
  }
  Map<String, dynamic> toJson(){
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['country_id'] = countryId;
    data['state_id'] = stateI;
    data['city_id'] = cityId;
    data['first_name'] = firstName;
    data['last_name'] = lastName;
    data['email_id']= emailId;
    data['mobile_no'] = mobileNo;
    data['user_name'] = userName;
    data['password'] = password;
    data['profile_image'] = profileImage;
    data['address'] = address;
    data['mobile_verify_flag'] = mobileVerifyFlag;
    data['email_verify_flag'] = emailVerifyFlag;
    data['remember_token'] = rememberToken;
    data['user_session_token'] = userSessionToken;
    data['created_by'] = createdBy;
    data['created_at'] = createdAt;
    data['updated_by'] = updatedBy;
    data['updated_at'] = updatedAat;
    data['update_history']= updateHistory;
    data['deleted_at'] = deletedAt;
    data['institute_id'] = instituteId;
    data['user_id'] = userId;
    data['role_id'] = roleId;
    return data;
  }
}