import 'dart:io';

import 'package:get/get_connect/connect.dart';

import '../../../env/environment.dart';
import '../domain/dto/faq_dto.dart';
import 'i_faq_remote_data_provider.dart';

class FaqDataProvider extends GetConnect implements IFaqRemoteDataProvider {
  @override
  void onInit() {
    super.onInit();
    httpClient.defaultDecoder =
        (list) => List<FaqDTO>.from(list.map((x) => FaqDTO.fromJson(x)));
    httpClient.timeout = const Duration(seconds: 20);
    httpClient.baseUrl = Environment.environment?.baseUrl;
  }

  @override
  Future<List<FaqDTO>> receiveData(String param) async {
    var prescriptions = [
      FaqDTO(0, 'Q: How do I install CMED app?', """CMED app is now available in both android and iOS. For Android version go to Google Play Store, type “CMED” in the search box and hit enter. Select and install the app. \n\nFor iOS version go to App Store & type “CMED Health” in the search box and press enter. Select and install the app."""),
      FaqDTO(1, 'Q: How do I log-in?', """The default ID and password is be your cell phone number, or the organization will provide you with the credentials."""),
      FaqDTO(2, 'Q: What should I do if I forget the password?', """Select the forgot password option from login page, input your registered user id or phone number then click on “Get OTP” button to get OTP code which will be valid for 5 minutes, after inputting the correct OTP you will need to reset your password. """),
      FaqDTO(3, 'Q: How do I create an account?', """ Press “sign-up” option on the bottom of the login page, fill up the information required in the page and press sign-up button to done with the process."""),
      FaqDTO(4, 'Q: How do I create family member account?', """After successful login to the system the user can see all the available options on the home screen of the app. The user needs to click on “Family Member” option and from pop-up window select “Add New Member” to create family member account."""),
      FaqDTO(5, 'Q: How do I edit family member account?', """The user can edit family member information by clicking “Manage Family Member” and click edit option. Make sure “Update” after edit information."""),
      FaqDTO(6, 'Q: How can I get telemedicine service?', """To get telemedicine service click on “Call a doctor (24/7)” if telemedicine number is busy then the doctor will reach you"""),
      FaqDTO(7, 'Q: What if telemedicine number is busy?', """If the telemedicine number is busy, you may have to wait. A doctor will call you shortly."""),
      FaqDTO(8, 'Q: How can I store my screening report?', """The user can record/store their health screening report manually by clicking on “Health Screening” option. The user can save the measurement values manually into the app."""),
      FaqDTO(9, 'Q: How can I check medical records?', """A user select “Health Records” option and it will redirect the user to a new page where all the available features of medical records a user can select."""),
      FaqDTO(10, 'Q: How can I store prescription?', """After clicking “Health Records” option, a new page will appear, from there a user need to select “My Prescription” to view the user existing prescriptions or upload the prescriptions of the user by clicking the “upload” button. The user can also filter to get the prescription of their liking."""),
      FaqDTO(11, 'Q: How can I store lab report?', """By clicking “Health Records” option, a new page will appear, from there a user need to select “My Lab Report” to view the user existing reports or upload the reports of the user by clicking the “upload” button. The user can also filter to get the report."""),
      FaqDTO(12, 'Q: How can I download screening report?', """A new page will appear after clicking the Health Records option, from there select “Screening Report” and download the report by clicking “Download” button, user can also share the screening report."""),
      FaqDTO(13, 'Q: How can I download prescription?', """All prescriptions are stores under “My Prescription” user can download individual prescription after selecting from the list, from the prescription view the user can download by clicking on “download” button, user can also share the prescription"""),
      FaqDTO(14, 'Q: How can I download lab report?', """All lab reports are stored under “My Lab Report” user can download individual report after selecting from the list, from the report view the user can download by clicking on “download” button, user can also share the report."""),
      FaqDTO(15, 'Q: How can I share lab report?', """Click “Health Records” then click “My lab report” & chose what lab report you want to share. Now you will find “Share” option. Now you have different shearing mediums, choose and share your lab report. """),
      FaqDTO(16, 'Q: How can I share prescription report?', """Click “Health Records” then click “My prescription” & chose what lab report you want to share. Now you will find “Share” option. Now you have different shearing mediums, choose and share your lab report. """),
      FaqDTO(17, 'Q: How can I share screening report?', """Click “Health Records” then click “Screening report” & chose what lab report you want to share. Now you will find “Share” option. Now you have different shearing mediums, choose and share your lab report. """),
      FaqDTO(18, 'Q: How can I see health related articles?', """All health-related articles can be found under "Articles". Select the topic you want to see."""),
      FaqDTO(19, 'Q: How can I change my password?', """Go to the menu bar and click Settings. "Change Password" is displayed. Then enter your current password and type new password. Be sure to enter a confirm password and save the password."""),
      FaqDTO(20, 'Q: How can I search blood bank, healthy lifestyle, ambulance? ', """Click “Search” & you will find blood bank, lifestyle & ambulance. Now you can search by name & can filtered by division & district."""),
      FaqDTO(21, 'Q: How can I search hospital?', """Click “Search” & you will find hospital. Now you can search by name & can filtered by division & district."""),
      FaqDTO(22, 'Q: How can I search Susastho seba kendra?', """Click “Search” & you will find SuSastho seba kendra. After clicking on the SuSastho seba kendra you can search by name & can filtered by division & district."""),
      FaqDTO(23, 'Q: How can I change my profile information?', """From the top right corner there is a sidebar which will forward into a new menu, On the top the profile editing option is available, where you can edit your profile information.  """),
      FaqDTO(24, 'Q: How can I see my notification?', """Swipe left on the home screen or click on the top right corner of the home page where the notification option is available."""),
      FaqDTO(25, 'Q: How can I contact CMED Health Ltd?', """From the side bar select “Contact CMED” from the menu where you can input title, contact number/Email, and write your queries, by simply clicking on send button to get touch with us."""),
      FaqDTO(26, 'Q: How do I search hospital/blood bank/ambulance?', """Select the “Search” option from the home screen to get those services as per your requirements."""),
    ];
    return prescriptions;
  }

  @override
  Future sendData(String param, data) {
    throw UnimplementedError();
  }

  @override
  Future<Response<File?>> receiveFaqFile(String path) {
    return get<File?>(path);
  }
}
