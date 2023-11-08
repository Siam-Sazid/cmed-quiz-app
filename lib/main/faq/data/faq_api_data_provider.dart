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
    allowAutoSignedCert = true;
  }

  @override
  Future<List<FaqDTO>> receiveData(String param) async {
    var prescriptions = [
      FaqDTO(
          0,
          'Q: How do I install SuSastho app?',
          'প্রশ্নঃ কিভাবে “SuSastho” অ্যাপ ইনস্টল করবো?',
          """SuSastho app is now available in both android and iOS. For Android version go to Google Play Store, type “SuSastho” in the search box and hit enter. Select and install the app. \n\nFor iOS version go to App Store & type “SuSastho” in the search box and press enter. Select and install the app.""",
          """“SuSastho” অ্যাপ অ্যান্ড্রয়েড এবং আইওএস উভয় ক্ষেত্রেই ব্যবহারযোগ্য করে তৈরী করা হয়েছে। 
অ্যান্ড্রয়েড ফোনের জন্য গুগল প্লে স্টোরে যান, সার্চ বক্সে " SuSastho " টাইপ করুন এবং সার্চ করুন। অ্যাপটি নির্বাচন করুন এবং ইনস্টল করুন।
IOS ভার্সনের জন্য অ্যাপ স্টোরে যান এবং সার্চ বক্সে " SuSastho " টাইপ করুন এবং সার্চ করুন। অ্যাপটি নির্বাচন করুন এবং ইনস্টল করুন।
"""),
      FaqDTO(
          1,
          'Q: How do I log-in?',
          'প্রশ্নঃ কিভাবে লগ-ইন করব?',
          """The default ID and password is be your cell phone number, or the organization will provide you with the credentials.""",
          """নতুন ইউজার হলে রেজিষ্ট্রেশন করতে হবে। পূর্বে রেজিষ্টার করা হয়ে থাকলে ডিফল্ট ইউজার আইডি এবং পাসওয়ার্ড হল আপনার মোবাইল নম্বর, অথবা আপনি আপনার প্রতিষ্ঠান থেকে ইউজার আইডি এবং পাসওয়ার্ড সংগ্রহ করুন।"""),
      FaqDTO(
          2,
          'Q: What should I do if I forget the password?',
          'প্রশ্নঃ পাসওয়ার্ড ভুলে গেলে করনীয় কি?',
          """Select the forgot password option from login page, input your registered user id or phone number then click on “Get OTP” button to get OTP code which will be valid for 5 minutes, after inputting the correct OTP you will need to reset your password. """,
          """লগইন পেজ থেকে “পাসওয়ার্ড ভুলে গেছেন” অপশন নির্বাচন করুন, আপনার রেজিষ্টার্ড ইউজার আইডি (মোবাইল নম্বর) লিখুন এবার ওটিপি কোড পেতে " ওটিপি সংগ্রহ করুন " অপশনে ক্লিক করুন । আপনার মোবাইল নম্বরে (ইউজার আইডি) ৬ সংখ্যার OTP আসবে। এবার সঠিক OTP ইনপুট দিন। এখন আপনি আপনার পাসওয়ার্ড পুনরায় সেট করতে পারবেন৷"""),
      FaqDTO(
          3,
          'Q: How do I create an account?',
          'প্রশ্নঃ কিভাবে সুস্বাস্থ্য অ্যাকাউন্ট তৈরি করব?',
          """ Press “sign-up” option on the bottom of the login page, fill up the information required in the page and press sign-up button to done with the process.""",
          """লগ-ইন পেজ থেকে “নতুন ইউজার রেজিস্ট্রেশন করুন" অপশনে ক্লিক করুন। প্রয়োজনীয় তথ্য পূরণ করুন (স্টার মার্ক করা তথ্য অবশ্যই পূরন করতে হবে) । এবার ৬ ডিজিটের OTP কোর্ড আপনার মোবাইল নম্বরে যাবে, ৫ মিনিটের মধ্যে ভেরিফাই করুন এবং অ্যাপে লগ-ইন করুন। """),
      FaqDTO(
          4,
          'Q: How do I create family member account?',
          'প্রশ্ন: কীভাবে পরিবারের সদস্যদের অ্যাকাউন্ট তৈরি করব?',
          """After successful login to the system the user can see all the available options on the home screen of the app. The user needs to click on “Family Member” option and from pop-up window select “Add New Member” to create family member account.""",
          """অ্যাপ এর হোম পেজ থেকে “পরিবারের সদস্য” অপশনে ক্লিক করুন। এবার “পরিবারের সদস্য যোগ করুন” অপশনে ক্লিক করুন। আপনার সাথে আপনার পরিবারের সদস্যের সম্পর্ক নির্বাচন করুন। পূর্বে থেকে পরিবারের সদস্যের সুস্বাস্থ্য একাউন্ট থাকলে “হ্যাঁ” অপশনে ক্লিক করুন এবং মোবাইল নম্বর টাইপ করুন। পরিবারের সদস্যের সুস্বাস্থ্য একাউন্ট না থাকলে পরিবারের সদস্যের মোবাইল নম্বর লিখুন (যদি থাকে)। পরিবারের সদস্যের মোবাইল নম্বর না থাকলে আপনার মোবাইল নম্বর  লিখুন। এবার ৬ ডিজিটের একটি OTP নির্ধারীত ফোন নম্বরে যাবে। ভেরিফাই করুন এবং পরিবারের সদস্যের একাউন্ট তৈরী করুন। """),
      FaqDTO(
          5,
          'Q: How do I edit family member account?',
          'প্রশ্ন: কীভাবে পরিবারের সদস্যদের অ্যাকাউন্ট এডিট করব?',
          """The user can edit family member information by clicking “Manage Family Member” and click edit option. Make sure “Update” after edit information.""",
          """অ্যাপ এর হোম পেজ থেকে “পরিবারের সদস্য” অপশনে ক্লিক করুন। এবার “পরিবারের সদস্য তথ্য পরিবরর্তন করুন” অপশনে ক্লিক করুন।  যে সদস্যের তথ্য পরিবর্তন করতে চান তার নামের পাশে থাকা এডিট আইকনে ক্লিক করুন। এবার আপনি তথ্য পরিবর্তন করতে পারবেন। """),
      FaqDTO(
          6,
          'Q: How can I get telemedicine service?',
          'প্রশ্ন: কীভাবে টেলিমেডিসিন সেবা পেতে পারি?',
          """To get telemedicine service click on “Call a doctor (24/7)” if telemedicine number is busy then the doctor will reach you""",
          """টেলিমেডিসিনের মাধ্যমে ডাক্তারের সাথে কথা বলতে "ডাক্তারকে কল করুন (24/7)" এ ক্লিক করুন এবং টেলিমাডিসিন নম্বরে কল করে ডাক্তারের সাথে কথা বলুন। অবশ্যই আপনাকে রেজিস্টার করা নম্বর ব্যবহার করে কল করতে হবে।"""),
      FaqDTO(
          7,
          'Q: What if telemedicine number is busy?',
          'প্রশ্ন: টেলিমেডিসিন নম্বর ব্যস্ত থাকলে কী করনীয়?',
          """If the telemedicine number is busy, you may have to wait. A doctor will call you shortly.""",
          """টেলিমেডিসিন নম্বর ব্যস্ত থাকলে, কিছুক্ষন অপেক্ষা করুন এবং পূনরায় কল করুন। পূনরায় কল করার পরেও নম্বর ব্যস্ত থাকলে পরবর্তীতে ডাক্তার আপনাকে কল করবেন।"""),
      FaqDTO(
          8,
          'Q: How can I store my screening report?',
          'প্রশ্ন: কিভাবে স্ক্রীনিং রিপোর্ট সংরক্ষণ করতে পারি?',
          """The user can record/store their health screening report manually by clicking on “Health Screening” option. The user can save the measurement values manually into the app.""",
          """"স্বাস্থ্য পরিমাপ" অপশনে ক্লিক করুন। এবার “ম্যানুয়ালি স্বাস্থ্য তথ্য জমা করুন” অপশনে ক্লিক করুন। নির্ধারীত অপশনে ক্লিক করে স্বাস্থ্য পরিমাপ সংরক্ষণ করুন।"""),
      FaqDTO(
          9,
          'Q: How can I check medical records?',
          'প্রশ্নঃ কিভাবে মেডিকেল রেকর্ড চেক করতে পারি?',
          """A user select “Health Records” option and it will redirect the user to a new page where all the available features of medical records a user can select.""",
          """প্রথমে "স্বাস্থ্য তথ্য" অপশনে ক্লিক করুন। প্রেসক্রিপশন, ল্যাবরিপোর্ট, স্ক্রিনিং রিপোর্ট সহ আপনার স্বাস্থ্য সংক্রান্ত বিভিন্ন তথ্য দেখতে পারবেন। নির্ধারীত অপশনে ক্লিক করে স্বাস্থ্য তথ্য দেখুন। """),
      FaqDTO(
          10,
          'Q: How can I store prescription?',
          'প্রশ্নঃ কিভাবে প্রেসক্রিপশন সংরক্ষণ করতে পারি?',
          """After clicking “Health Records” option, a new page will appear, from there a user need to select “My Prescription” to view the user existing prescriptions or upload the prescriptions of the user by clicking the “upload” button. The user can also filter to get the prescription of their liking.""",
          """"স্বাস্থ্য তথ্য" অপশনে ক্লিক করুন। এবার আপনি “আমার প্রেসক্রিপশন” অপশন দেখতে পারবেন। আপলোড করুন অপশনে ক্লিক করে ডাক্তারের নাম, প্রেসক্রিপশন তারিখ লিখুন। এবার আপনি চাইলে তাৎক্ষণিক ছবি তুলে সংরক্ষন করতে পারবেন অথবা আপনার ফোনের গ্যালারী থেকে ছবি আপলোড করতে পারবেন। """),
      FaqDTO(
          11,
          'Q: How can I store lab report?',
          'প্রশ্নঃ কিভাবে ল্যাব রিপোর্ট সংরক্ষণ করতে পারি?',
          """By clicking “Health Records” option, a new page will appear, from there a user need to select “My Lab Report” to view the user existing reports or upload the reports of the user by clicking the “upload” button. The user can also filter to get the report.""",
          """"স্বাস্থ্য তথ্য" অপশনে ক্লিক করুন। এবার আপনি “আমার ল্যাব রিপোর্ট” অপশন দেখতে পারবেন। আপলোড করুন অপশনে ক্লিক কররে টেষ্টের নাম, হাসপাতাল/ল্যাবের নাম, টেষ্ট করানোর তারিখ লিখুন। এবার আপনি চাইলে তাৎক্ষণিক ছবি তুলে সংরক্ষন করতে পারবেন অথবা আপনার ফোনের গ্যালারী থেকে ছবি আপলোড করতে পারবেন।"""),
      FaqDTO(
          12,
          'Q: How can I download screening report?',
          'প্রশ্নঃ কিভাবে স্ক্রীনিং রিপোর্ট ডাউনলোড করতে পারি?',
          """A new page will appear after clicking the Health Records option, from there select “Screening Report” and download the report by clicking “Download” button, user can also share the screening report.""",
          """"স্বাস্থ্য তথ্য" অপশনে ক্লিক করুন। এবার আপনি “স্ক্রিনিং রিপোর্ট” অপশন দেখতে পারবেন। তারিখ নির্বাচন থেকে কত দিনের তথ্য দেখতে চান তা নির্বাচন করুন। আপনি চাইলে ফিল্টার করে কোন কোন তথ্য ডাউনলোড করতে চান নির্বাচন করতে পারবেন। এবার ডাউনলোড করুন অপশনে ক্লিক করুন। """),
      FaqDTO(
          13,
          'Q: How can I download prescription?',
          'প্রশ্নঃ কিভাবে প্রেসক্রিপশন ডাউনলোড করতে পারি?',
          """All prescriptions are stores under “My Prescription” user can download individual prescription after selecting from the list, from the prescription view the user can download by clicking on “download” button, user can also share the prescription""",
          """"স্বাস্থ্য তথ্য" অপশনে ক্লিক করুন। এবার আপনি “আমার প্রেসক্রিপশন” অপশন দেখতে পারবেন। তারিখ নির্বাচন থেকে কত দিনের তথ্য দেখতে চান তা নির্বাচন করুন। আপনি চাইলে ডাক্তারের নাম ফিল্টার করে সেই অনুযায়ী প্রেসক্রিপশন দেখতে পারবেন। ক্লিক করুন, যেই প্রেসক্রিপশন আপনি ডাউনলোড করতে চান। ডাউনলোড করুন অপশনে ক্লিক করুন এবং ডাউনলোড ফাইলস থেকে চেক করুন। """),
      FaqDTO(
          14,
          'Q: How can I download lab report?',
          'প্রশ্নঃ কিভাবে ল্যাব রিপোর্ট ডাউনলোড করতে পারি?',
          """All lab reports are stored under “My Lab Report” user can download individual report after selecting from the list, from the report view the user can download by clicking on “download” button, user can also share the report.""",
          """স্বাস্থ্য তথ্য" অপশনে ক্লিক করুন। এবার আপনি “আমার ল্যাব রিপোর্ট” অপশন দেখতে পারবেন। তারিখ নির্বাচন থেকে কত দিনের তথ্য দেখতে চান তা নির্বাচন করুন। আপনি চাইলে টেষ্টের নাম ফিল্টার করে সেই অনুযায়ী রিপোর্ট দেখতে পারবেন। ক্লিক করুন, যেই ল্যাব রিপোর্ট আপনি ডাউনলোড করতে চান। ডাউনলোড করুন অপশনে ক্লিক করুন এবং ডাউনলোড ফাইলস থেকে চেক করুন। """),
      FaqDTO(
          15,
          'Q: How can I share lab report?',
          'প্রশ্নঃ কিভাবে ল্যাব রিপোর্ট শেয়ার করতে পারি?',
          """Click “Health Records” then click “My lab report” & chose what lab report you want to share. Now you will find “Share” option. Now you have different shearing mediums, choose and share your lab report. """,
          '"স্বাস্থ্য তথ্য" অপশনে ক্লিক করুন। এবার আপনি “আমার ল্যাব রিপোর্ট” অপশন দেখতে পারবেন। তারিখ নির্বাচন থেকে কত দিনের তথ্য দেখতে চান তা নির্বাচন করুন। আপনি চাইলে টেষ্টের নাম ফিল্টার করে সেই অনুযায়ী রিপোর্ট দেখতে পারবেন। ক্লিক করুন, যেই ল্যাব রিপোর্ট আপনি শেয়ার করতে চান। শেয়ার করুন অপশনে ক্লিক করুন এবং কিভাবে শেয়ার করতে চান তা নির্বাচন করুন এবং শেয়ার করুন। '),
      FaqDTO(
          16,
          'Q: How can I share prescription report?',
          'প্রশ্নঃ প্রেসক্রিপশন রিপোর্ট কিভাবে শেয়ার করতে পারি?',
          """Click “Health Records” then click “My prescription” & chose what lab report you want to share. Now you will find “Share” option. Now you have different shearing mediums, choose and share your lab report. """,
          """"স্বাস্থ্য তথ্য" অপশনে ক্লিক করুন। এবার আপনি “আমার প্রেসক্রিপশন” অপশন দেখতে পারবেন। তারিখ নির্বাচন থেকে কত দিনের তথ্য দেখতে চান তা নির্বাচন করুন। আপনি চাইলে ডাক্তারের নাম ফিল্টার করে সেই অনুযায়ী প্রেসক্রিপশন দেখতে পারবেন। ক্লিক করুন, যেই প্রেসক্রিপশন আপনি শেয়ার করতে চান। শেয়ার করুন অপশনে ক্লিক করুন এবং কিভাবে শেয়ার করতে চান তা নির্বাচন করুন এবং শেয়ার করুন। """),
      FaqDTO(
          17,
          'Q: How can I share screening report?',
          'প্রশ্নঃ কিভাবে স্ক্রীনিং রিপোর্ট শেয়ার করতে পারি?',
          """Click “Health Records” then click “Screening report” & chose what lab report you want to share. Now you will find “Share” option. Now you have different shearing mediums, choose and share your lab report. """,
          """"স্বাস্থ্য তথ্য" অপশনে ক্লিক করুন। এবার আপনি “স্ক্রিনিং রিপোর্ট” অপশন দেখতে পারবেন। তারিখ নির্বাচন থেকে কত দিনের তথ্য দেখতে চান তা নির্বাচন করুন। আপনি চাইলে নাম ফিল্টার করে সেই অনুযায়ী স্ক্রিনিং রিপোর্ট দেখতে পারবেন। শেয়ার করুন অপশনে ক্লিক করুন এবং কিভাবে শেয়ার করতে চান তা নির্বাচন করুন এবং শেয়ার করুন। """),
      FaqDTO(
          18,
          'Q: How can I see health related articles?',
          'প্রশ্নঃ কিভাবে স্বাস্থ্য সম্পর্কিত আর্টিকেলস দেখতে পারি?',
          """All health-related articles can be found under "Articles". Select the topic you want to see.""",
          """স্বাস্থ্য-সম্পর্কিত আর্টিকেলস " আর্টিকেলস " এর অধীনে পাওয়া যাবে।"""),
      FaqDTO(
          19,
          'Q: How can I change my password?',
          'প্রশ্নঃ কিভাবে আমার পাসওয়ার্ড পরিবর্তন করতে পারি?',
          """Go to the menu bar and click Settings. "Change Password" is displayed. Then enter your current password and type new password. Be sure to enter a confirm password and save the password.""",
          """মেনু বারে যান এবং সেটিংস-এ ক্লিক করুন। "পাসওয়ার্ড পরিবর্তন করুন" অপশনে ক্লিক করুন। তারপর আপনার বর্তমান পাসওয়ার্ড লিখুন এবং নতুন পাসওয়ার্ড লিখুন। পূনরায় নতুন পাসওয়ার্ড লিখে পাসওয়ার্ড পরিবর্তন সম্পন্ন করুন।"""),
      FaqDTO(
          20,
          'Q: How can I search blood bank, healthy lifestyle, ambulance? ',
          'প্রশ্ন: কীভাবে ব্লাড ব্যাংক, জিম, সুস্বাস্থ্য সেবা কেন্দ্র, অ্যাম্বুলেন্স অনুসন্ধান করতে পারি?',
          """Click “Search” & you will find blood bank, lifestyle & ambulance. Now you can search by name & can filtered by division & district.""",
          """"সার্চ" এ ক্লিক করুন এবং আপনি ব্লাড ব্যাংক, সুস্বাস্থ্য সেবা কেন্দ্র, লাইফস্টাইল এবং অ্যাম্বুলেন্স পাবেন। আপনি নাম দ্বারা অনুসন্ধান করতে পারেন এবং বিভাগ এবং জেলা দ্বারা ফিল্টার করতে পারেন। একই সাথে কল করতে পারবেন। """),
      FaqDTO(
          21,
          'Q: How can I search hospital?',
          'প্রশ্নঃ কিভাবে হাসপাতাল অনুসন্ধান করতে পারি?',
          """Click “Search” & you will find hospital. Now you can search by name & can filtered by division & district.""",
          """"সার্চ" এ ক্লিক করুন এবং হাসপাতাল অপশনে ক্লিক করুন। আপনি নাম দ্বারা অনুসন্ধান করতে পারেন এবং বিভাগ এবং জেলা দ্বারা ফিল্টার করতে পারেন। একই সাথে কল করতে পারবেন।"""),
      FaqDTO(
          22,
          'Q: How can I search Susastho seba kendra?',
          'প্রশ্ন: কীভাবে সুস্বাস্থ্য সেবা কেন্দ্র অনুসন্ধান করতে পারি?',
          """Click “Search” & you will find SuSastho seba kendra. After clicking on the SuSastho seba kendra you can search by name & can filtered by division & district.""",
          """"সার্চ" এ ক্লিক করুন এবং সুস্বাস্থ্য সেবা কেন্দ্র অপশনে ক্লিক করুন। আপনি নাম দ্বারা অনুসন্ধান করতে পারেন এবং বিভাগ এবং জেলা দ্বারা ফিল্টার করতে পারেন। একই সাথে কল করতে পারবেন।"""),
      FaqDTO(
          23,
          'Q: How can I change my profile information?',
          'প্রশ্ন: কিভাবে আমার প্রোফাইল তথ্য পরিবর্তন করতে পারি?',
          """From the top right corner there is a sidebar which will forward into a new menu, On the top the profile editing option is available, where you can edit your profile information.  """,
          """হোম পেজের ডানদিকে (তিনটি সমান্তরাল চিহ্ন) ক্লিক করুন এবং আপনার নামের উপর ক্লিক করুন। যেই তথ্য পরিবর্তন করতে চান তার উপর ক্লিক করুন। এবার আপনি আপনার প্রোফাইলের তথ্য পরিবর্তন করতে পারবেন।"""),
      FaqDTO(
          24,
          'Q: How can I see my notification?',
          'প্রশ্ন: কিভাবে আমার নোটিফিকেশন দেখতে পারি?',
          """Swipe left on the home screen or click on the top right corner of the home page where the notification option is available.""",
          """হোম পেজের ডানদিকে (তিনটি সমান্তরাল চিহ্ন) ক্লিক করুন । এবার নোটিফিকেশন আইকনে ক্লিক করুন। """),
      FaqDTO(
          25,
          'Q: How can I contact CMED Health Ltd?',
          'প্রশ্নঃকিভাবে CMED Health Ltd এর সাথে যোগাযোগ করতে পারি?',
          """From the side bar select “Contact CMED” from the menu where you can input title, contact number/Email, and write your queries, by simply clicking on send button to get touch with us.""",
          """হোম পেজের ডানদিকে (তিনটি সমান্তরাল চিহ্ন) ক্লিক করুন । এবার “সিমেডের সাথে যোগাযোগ করুন” অপশনে ক্লিক করুন। আপনার প্রশ্ন লিখুন এবং আপনার সাথে যোগাযোগের নম্বর/ইমেইল লিখুন (পরবর্তীতে সিমেড প্রদত্ত নম্বর/ইমেইলে যোগাযোগ করবে) সব শেষে “সেন্ড করুন” অপশনে ক্লিক করুন। """),
      FaqDTO(
          26,
          'Q: How do I search hospital/blood bank/ambulance?',
          'প্রশ্ন: আমি কীভাবে হাসপাতাল/ব্লাড ব্যাংক/ অ্যাম্বুলেন্স অনুসন্ধান করব?',
          """Select the “Search” option from the home screen to get those services as per your requirements.""",
          """"সার্চ" এ ক্লিক করুন এবং হাসপাতাল/ব্লাড ব্যাংক/ অ্যাম্বুলেন্স ক্লিক করুন। আপনি নাম দ্বারা অনুসন্ধান করতে পারবেন এবং বিভাগ এবং জেলা দ্বারা ফিল্টার করতে পারেন। একই সাথে কল করতে পারবেন।"""),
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
