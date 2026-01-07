class Endpoints {
  static String login = 'auth/login';
  static String resetPassword = 'auth/resetpassword/';
  static String getVisitor = 'visitor/getvisitor?id';
  static String getVisitorsOnHomepage = 'visitor/getvisitorsbybranch';
  static String updateVisitor = 'visitor/updtevisitordetails';
  static String getReceptionistDashboard = 'dashboard/receptionist?id=';
  static String validateOTP = 'meeting/entermeetingotp?meetingOtp=';
  static String registerUser = 'auth/registermanager';
  static String forgotPassword = 'auth/forgotpassword';
  static String verifyCode = 'auth/verifycode';
  static String refreshToken = 'auth/refresh-token';
  static String resentOtp = 'auth/resentOtp';
  static String notification = 'notification/notify';
  static String getNotifications = 'notification/getnotifications';
  static String notificationMark = 'notification/markasread';
  static String  dashboardHome = 'dashboard/user/home?userId=';
  static String  branches = 'dashboard/manager/branch?companyId=3&pageNum=0&pageSize=15';
  static String  branchesList  = 'branch/getbranchesincompany?companyId=1';
  static String  profileEmployee = 'dashboard/manager/profiles/employee?companyId=3&role=user&pageNum=0&pageSize=15';
  static String profileAdmin = 'dashboard/manager/profiles/admin?companyId=3&role=admin';
  static String meetingHQ = 'dashboard/manager/meeting?companyId=3';
   static String createUserEmployee = 'user/getusersfromcompany?companyId=3&role=user&pageNum=0&pageSize=15&gender=&status=false&search=&branchId=0';
   static String createEmployee = 'user/registeruser'; 


}
