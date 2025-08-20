import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:kolhapur_tourism/model/appInfoModel.dart';

final kNoDataTextStyle = GoogleFonts.raleway(
    fontWeight: FontWeight.w800, fontSize: 18, color: AppColors.textColor);

AppInfoModel appInfoData = AppInfoModel();

class AppColors {
  // Name
  static String appName = "Destination Kolhapur";

  // Material Design Color
  // static Color lightPrimary = Color(0xFF4F0537);
//LOGIN

  static Color textColor = const Color(0xFF171C23);
  static Color btnPinkColor = const Color(0xFFB83058);
  static Color btnTextColor = const Color(0xFFFFFFFF);
  static Color appBarColor = const Color(0xFFF6F6F6);
  //Home Screen
  static Color hometextColor = const Color(0xFF002660);
  static Color btnBackBlueColor = const Color(0xFF3B5998);
  static Color greyTextColor = const Color(0xFF6D6D6D);
  static Color TextBlue = const Color(0xFF2E68BF);
  static Color textGray = const Color(0xFF747174);
  static Color textLightGrey = const Color(0xFF9E9E9E);
  static Color textSignUpGrey = const Color(0xFF3D3D3D);
  static Color txtTermsCondition = const Color(0xFF0745A3);
  static Color txtGrayAccount = const Color(0xFF515151);
  static Color check_purpul = const Color(0xFF723DA7);
  static Color pink_circle = const Color(0xFFFF1A5D);
  static Color blue_circle = const Color(0xFF4872B1);
  static Color color_red = const Color(0xFFAF2B2B);
  static Color color_yellow = const Color(0xFFC5821E);
  static Color greyAccountTextColor = const Color(0xFF515151);
  static Color greyAccountTextColor1 = const Color(0xFF3D3D3D);
  static Color purpleForgTextColor1 = const Color(0xFF723DA7);
  //Login Screen
  static Color TextHeritageTrail = const Color(0xFFFF709A);
  static Color TabColor = const Color(0xFFF3F3F3);
  //Phone Login Screen
  static Color welcomeText = const Color(0xFF7D7979);
  static Color borderColor = const Color(0xFF898989);
  static Color textMobileColor = const Color(0xFF171C23);
  static Color greenTickColor = const Color(0xFF48CA21);
  //verify otp
  static Color textPhonescreen = const Color(0xFF393131);
  static Color textVerificationCode = const Color(0xFF484343);
//Historical Screen
  static Color listTextHeadingColor = const Color(0xFF171C23);
  static Color listTextParaColor = const Color(0xFF353C43);
  static Color listTextDeviderColor = const Color(0xFF707070);
  //Shopping Screen
  static Color shoppingCart = const Color(0xFFF0F0F0);
  static Color shoppingCartText = const Color(0xFF171C23);
  static Color lightPrimary = const Color(0xFFE7582F);
  static Color lightAccent = Colors.white;
  static Color lightBackground = const Color(0xfffcfcff);
  //book a guide
  static Color txtSubTextColor = const Color(0xFF171C23);
  //FAQ
  static Color faqTitleTextColor = const Color(0xFF000000);
  //DAys Plan
  static Color daysPlanLocationBgColor = const Color(0xFFE8E8E8);
  static Color daysPlanParaText = const Color(0xFF171C23);
  //Travel Agent
  static Color travelAgentSearchText = const Color(0xFF939393);
  //news & events
  static Color newsEventsSubtitleText = const Color(0xFF888888);
  static Color newsEventsTitleText = const Color(0xFF484750);
  //Edit Profile
  static Color profileSettingText = const Color(0xFF0A0A0A);
  static Color profileSettingTextfieldText = const Color(0xFF3D3D3D);
  static Color cancelBtnBg = const Color(0xFF5F5F5F);
  static Color titleColor = const Color(0xFF171C23);
  static Color editText = const Color(0xFF4A4848);
  static Color bookGuideDetailBoldText = const Color(0xFF171C23);
  static Color HMDetailText = const Color(0xFF4A4B4D);
  static Color starYellowColor = const Color(0xFFFFDD00);
  static Color starGreyColor = const Color(0xFFC5C5C5);
  static Color basedReviewColor = const Color(0xFF4A4B4D);
  static Color DaysGoColor = const Color(0xFF919191);
  static Color paraColor = const Color(0xFF3A3A3A);
  static Color divider = const Color(0xFF888888);
  static Color comments = const Color(0xFF4E37B0);
  static Color time = const Color(0xFF919191);
  static Color comments_details = const Color(0xFF3A3A3A);
  static Color name_comments = const Color(0xFF353535);
  static Color newsDetailsTitle = const Color(0xFF484750);
  static Color subTitleColor = const Color(0xFF888888);
  static Color pink_title = const Color(0xFFB83058);
  static Color pink_card = const Color(0xFFD62169);
  static Color purpleColor = const Color(0xFF640CFF);
  static Color leaveCommentTextColor = const Color(0xFF1A1A1A);
  //help And Support
  static Color help_support_subtitle = const Color(0xFF393D48);
  //Challaenges
  static Color title_Challenge_for_kids = const Color(0xFF393939);
  static Color green_card = const Color(0xFF76C741);
  static Color light_pink_card = const Color(0xFFCF0EBC);
  static Color lightTextColor = const Color(0xFF171C23);
  static Color greyTextColorTab = const Color(0xFFCDCACA);

  static var white;
}

class AppConstants {
  static String appName = "Destination Kolhapur";
  static String hearderContentType = "application/json";
  static String hearderAuthorization = "";
  static String FromMainScreen = "MainScreen";
  static String FromInnerScreen = "InnerScreen";
  //static String success='success';
  static String success = 'success';
  static String failure = 'failure';
  static String noInternet = 'No Internet';
  static String someThingWrong = 'Something wrong';
  static String validOTP = 'Please enter valid OTP';
}

class AppDimension {
  static double headerHeight = 228.5;
  static double mainPadding = 20.0;
}

class AppAssetsConstants {
  static String Logo = "assets/images/Logo.png";
  static String KTLogo = "assets/images/KTLogo.png";
  static String WhiteKTLogo = "assets/images/WhiteKTLogo.png";
  static String user = "assets/images/user_logo.png";
  static String notification_icon = "assets/images/notification.png";
  static String travel_guide = "assets/images/start_travel_guide.png";
  static String top_places = "assets/images/top_places.png";
  static String historical_movement = "assets/images/historical_movment.png";
  static String plan_trip = "assets/images/plan_trip.png";
  static String travel_guide_dashboard =
      "assets/images/travel_guide_dashboard.png";
  static String lang_dashboard = "assets/images/lang_dashboard.png";
  static String near_me_dash = "assets/images/near_me_dash.png";
  static String travel_essential = "assets/images/travel_essential.png";
  static String plan_trip_dashboard = "assets/images/plan_trip_dashboard.png";
  static String plan_trip_dashboardGIF =
      "assets/images/plan_trip_dashboard.gif";
  static String plan_trip_dashboardnGIF =
      "assets/images/plan_trip_dashboardn.gif";
  static String plan_trip_dashboardmGIF =
      "assets/images/plan_trip_dashboardm.gif";
  static String Facebook = "assets/images/Facebook.png";
  static String Twitter = "assets/images/twitter.png";
  static String star_travel_guide_dash = "assets/images/star_travel_guide.png";
  static String loginBackImg = "assets/images/loginBackImg.png";
  static String OTPImg = "assets/images/OTPImg.png";
  static String historical_momentColor =
      "assets/images/historical_momentColor.png";
  static String PhoneIcon = "assets/images/PhoneIcon.png";
  //Book a Guide
  static String BookAGuideImg = "assets/images/BookAGuideImg.png";
  //FAQ
  static String KolhapurFAQ = "assets/images/KolhapurFAQ.png";
  //profile
  static String profileImg = "assets/images/profileImg.png";
  static String Gourmet_Food1 = "assets/images/Gourmet_Food1.png";
  static String lock_icon = "assets/images/lock.png";
  static String Handicraft_Artisans = "assets/images/Handicraft_Artisans.png";
  static String phone_icon1 = "assets/images/phone_icon1.png";
  static String pepoleIcon = "assets/images/pepoleIcon.png";
  static String delete_icon = "assets/images/bin.png";
//PlanYourTrip
  static String wether = "assets/images/wether.png";
  static String travel_agent = "assets/images/travel_agent.png";
  static String calender = "assets/images/calender.png";
  static String plan_trip_logo = "assets/images/plan_trip_logo.png";
  //Help And Support
  static String support_icon = "assets/images/support_image.png";
  static String contact_us_icon = "assets/images/contact_us.png";
  static String email_us_icon = "assets/images/email_us.png";
  //Challenges for Kids
  static String maharaja_palace = "assets/images/kolhapur_maharajas_palace.png";
  static String classmates_working_together =
      "assets/images/classmates_working_together.png";
  static String khidrapur = "assets/images/khidrapur.png";
  static String arrow_icon =
      "assets/images/Icon_awesome_arrow_circle_right.png";
  static String home_icon = "assets/images/Icon_awesome_home.png";
  static String bottom_nav_bar = "assets/images/bottom_nav_bar_logo1.png";
  static String bottom_nav_bar2 = "assets/images/bottom_nav_bar_logo2.png";
  //Make My Plan
  static String dams = "assets/images/Dams_and_water_bodies.png";
  static String temple = "assets/images/temple.png";
  static String cultural_events = "assets/images/culture_events.png";
  //Dash
  static String profile_dash = "assets/images/profile_dash.png";
  static String help_dash = "assets/images/help_dash.png";
  static String logout = "assets/images/logout.png";
  static String stay = "assets/images/stay.png";
  static String support = "assets/images/support.png";
  static String waytotravel = "assets/images/waytotravel.png";
  static String pdf_download = "assets/images/pdf_download.png";
  static String instagram = "assets/images/instagram.png";
  static String noImage = "assets/images/noimage.png";
  static String track = "assets/images/track1.png";
  static String bookingIcon = "assets/images/bookingIcon.png";
  static String agodaIcon = "assets/images/agodaIcon.png";
  static String cleartripIcon = "assets/images/cleartripIcon.png";
  static String goibiboIcon = "assets/images/goibiboIcon.png";
  static String makeMytripeIcon = "assets/images/makeMytripeIcon.png";
  static String truvagoIcon = "assets/images/truvagoIcon.png";
  static String trackingIocn = "assets/images/trakingIcon.png";
}

class AlertMessages {
  static String emptyMobileNo = "Please enter mobile number";
  static String invalidMobileNo = "Please enter valid mobile number";
}

class AppTheme {
  static ThemeData lightTheme(BuildContext context) {
    return ThemeData(
      primaryColor: AppColors.lightPrimary,
      //cursorColor: AppColors.lightAccent,
      scaffoldBackgroundColor: AppColors.lightBackground, colorScheme: ColorScheme.fromSwatch().copyWith(secondary: AppColors.lightAccent).copyWith(surface: AppColors.lightBackground),
    );
  }
}
