// import 'package:get/get.dart';

// class AuthController extends GetxController {
//   RxBool signUpLoading = false.obs;
//   RxBool otpCodeLoading = false.obs;
//   RxBool loginLoading = false.obs;
//   RxBool changePasswordLoading = false.obs;

//   RxBool profileLoading = false.obs;
//   RxBool showProfileIdIsLoading = false.obs;

//   RxString imagePathh = ''.obs;

//   Rx<GetProfileModel> profileData = GetProfileModel(
//     totalRatings: 0,
//     id: 0,
//     user: 0,
//     role: "",
//     fullName: "",
//     address: "",
//     image: "",
//     skillTitle: "",
//     categories: [],
//     isVerified: false,
//     averageRating: 0,
//   ).obs;
//   Rx<JobsPostedModel> jobsPosterDataList = JobsPostedModel(totalJobsPosted: 0, jobs: []).obs;

//   Rxn<GetProfileByIdModel> showProfileByIdData = Rxn<GetProfileByIdModel>();

//   RxList<current.CurrentJobsDoerModel> currentDoerJobsDataList = <current.CurrentJobsDoerModel>[].obs;

//   RxList<GetCategoryListModel> getAllCategoryDataList = [GetCategoryListModel(id: 0, name: '', icon: '')].obs;
//   RxList<GetCompletedJobsModel> getCompltedJobs = <GetCompletedJobsModel>[].obs;

//   RxList<GetCategoryListModel> filteredCategoryDataList = [GetCategoryListModel(id: 0, name: '', icon: '')].obs;

//   RxList<GetAllJobsModel> filteredJobsByCategoryList = <GetAllJobsModel>[].obs;

//   RxList<DoerListModel> getAllDoerDataList = [DoerListModel(user: 0, fullName: '', address: '', image: '', role: '', skillTitle: '', categories: [])].obs;

//   RxList<GetAllJobsModel> allJobsDataList = [GetAllJobsModel(posterProfileId: 0, id: 0, title: '', skillRequirements: '', address: '', datePosted: DateTime.now(), jobDescription: '', image: '', paymentType: '', amount: '', status: '', poster: 0, doer: 0, jobCategory: 0)].obs;

//   RxList<recommended.RecommendedJobsDoerModel> recommendedJobsDoerDataList = <recommended.RecommendedJobsDoerModel>[].obs;

//   RxList<ShowBidsOfJobModel> showBidsList = <ShowBidsOfJobModel>[].obs;

//   RxBool forgotPasswordLoading = false.obs;
//   RxString idCardFront = "".obs;
//   RxString workSubmissionImage = "".obs;

//   RxBool isDocumentVerificationLoading = false.obs;
//   RxBool isPostJobLoading = false.obs;
//   RxBool updateStatusIsLoading = false.obs;
//   RxBool updateStatusByPosterIsLoading = false.obs;

//   RxBool applyJobIsLoading = false.obs;

//   RxBool isProfileUpdateLoading = false.obs;
//   RxBool isAllJobsLoading = false.obs;

//   RxBool currentDoerJobLoading = false.obs;
//   RxBool categoryListLoading = false.obs;
//   RxBool compltedJobsIsLoading = false.obs;

//   RxBool getDoerLoading = false.obs;
//   RxBool showBidsIsLoading = false.obs;

//   RxBool recommendedJobsDoerJobLoading = false.obs;

//   RxString idCardBack = "".obs;
//   RxString characterCertificate = "".obs;
//   RxString postJobImage = "".obs;

//   Future<bool> signUpUserController({required String fullName, required String email, required String password, required String phoneNumber, required bool isPoster}) async {
//     try {
//       signUpLoading.value = true;
//       var userSigup = await AuthApis().userSignupMethod(fullName: fullName, userEmail: email, password: password, phoneNumber: phoneNumber, isPoster: isPoster);
//       if (userSigup) {
//         print('controller signup done');
//         signUpLoading.value = false;

//         return true;
//       }
//       signUpLoading.value = false;

//       return false;
//     } catch (e) {
//       showErrorSnackbar("unexpected error occurred :${e.toString()}");
//       signUpLoading.value = false;
//       return false;
//     }
//   }

//   Future<bool> verifyOtpController({required String email, required String otpCode}) async {
//     try {
//       otpCodeLoading.value = true;
//       bool userSigup = await AuthApis().verifyOtp(userEmail: email, otpCode: otpCode);
//       if (userSigup) {
//         print('controller otp done');
//         otpCodeLoading.value = false;

//         return true;
//       }
//       otpCodeLoading.value = false;

//       return false;
//     } catch (e) {
//       showErrorSnackbar("unexpected error occurred :${e.toString()}");
//       otpCodeLoading.value = false;
//       return false;
//     }
//   }

//   Future<bool> loginController({required String email, required String password}) async {
//     try {
//       loginLoading.value = true;
//       bool userSigup = await AuthApis().loginMethod(Password: password, email: email);

//       if (userSigup) {
//         print('controller login done');
//         loginLoading.value = false;

//         return true;
//       }
//       loginLoading.value = false;

//       return false;
//     } catch (e) {
//       showErrorSnackbar("unexpected error occurred :${e.toString()}");
//       loginLoading.value = false;
//       return false;
//     }
//   }

//   Future<bool> changePasswordController({required String currentPassword, required String newPassword, required String confirmNewPassword}) async {
//     try {
//       changePasswordLoading.value = true;
//       bool changePassword = await AuthApis().changePasswordMethod(currentPassword: currentPassword, newPassword: newPassword, confirmNewPassword: confirmNewPassword);

//       if (changePassword) {
//         print('controller change password done');
//         changePasswordLoading.value = false;

//         showSuccessSnackbar('Password changed sucessfully');

//         return true;
//       }
//       print('controller change password not done');

//       changePasswordLoading.value = false;

//       return false;
//     } catch (e) {
//       showErrorSnackbar("unexpected error occurred :${e.toString()}");
//       changePasswordLoading.value = false;
//       return false;
//     }
//   }

//   Future<bool> getProfileDataController() async {
//     try {
//       // profileLoading.value = true;
//       var userProfiledata = await AuthApis().getProfileDataMethod();
//       print(userProfiledata);
//       // if (userProfiledata != null) {
//       //   print('get profile done');
//       profileData.value = userProfiledata;
//       //   profileLoading.value = false;

//       //   return true;
//       // }
//       profileLoading.value = false;

//       return false;
//     } catch (e) {
//       showErrorSnackbar("unexpected error occurred :${e.toString()}");
//       profileLoading.value = false;
//       return false;
//     }
//   }

//   void filteredCategoryController(String text) {
//     filteredCategoryDataList.value = getAllCategoryDataList.where((element) => element.name.toLowerCase().contains(text.toLowerCase())).toList();
//   }

//   Future<bool> forgotPasswordController({required String email}) async {
//     try {
//       forgotPasswordLoading.value = true;
//       bool userSigup = await AuthApis().forgotPasswordMethod(email: email);
//       if (userSigup) {
//         print('controller forgotPassword done');
//         forgotPasswordLoading.value = false;

//         return true;
//       }
//       forgotPasswordLoading.value = false;

//       return false;
//     } catch (e) {
//       showErrorSnackbar("unexpected error occurred :${e.toString()}");
//       forgotPasswordLoading.value = false;
//       return false;
//     }
//   }

//   Future<bool> documentVerificationController({required String characterCertificatePath, required String nationalIdFrontPath, required String nationalIdBackPath}) async {
//     try {
//       isDocumentVerificationLoading.value = true;
//       bool documentVerfication = await AuthApis().verificationDocumentsUploadMethod(characterCertificatePath: characterCertificatePath, nationalIdFrontPath: nationalIdFrontPath, nationalIdBackPath: nationalIdBackPath);
//       if (documentVerfication) {
//         print('controller login done');
//         isDocumentVerificationLoading.value = false;

//         return true;
//       }
//       isDocumentVerificationLoading.value = false;

//       return false;
//     } catch (e) {
//       showErrorSnackbar("unexpected error occurred :${e.toString()}");
//       isDocumentVerificationLoading.value = false;
//       return false;
//     }
//   }

//   Future<bool> postJobController({required String jobTitle, required String skillRequirements, required String jobCategory, required String amount, required String paymentType, required String address, required String jobDescription, required String imagePath}) async {
//     try {
//       isPostJobLoading.value = true;
//       bool documentVerfication = await AuthApis().jobPostMethod(
//         address: address,
//         amount: amount,
//         imagePath: imagePath,
//         jobCategory: jobCategory,
//         jobDescription: jobDescription,
//         paymentType: paymentType,
//         skillRequirements: skillRequirements,
//         skillTitle: jobTitle,
//       );
//       if (documentVerfication) {
//         print('controller post job done');
//         isPostJobLoading.value = false;

//         return true;
//       }
//       isPostJobLoading.value = false;

//       return false;
//     } catch (e) {
//       showErrorSnackbar("unexpected error occurred :${e.toString()}");
//       isPostJobLoading.value = false;
//       return false;
//     }
//   }

//   Future<bool> updateProfileController({required String imagePath, required String address, required String fullName, required String skillTitle}) async {
//     try {
//       isProfileUpdateLoading.value = true;
//       bool documentVerfication = await AuthApis().updatingProfileMethod(imagePath: imagePath, address: address, fullName: fullName, skillTitle: skillTitle);
//       if (documentVerfication) {
//         print('controller login done');
//         isProfileUpdateLoading.value = false;

//         return true;
//       }
//       isProfileUpdateLoading.value = false;

//       return false;
//     } catch (e) {
//       showErrorSnackbar("unexpected error occurred :${e.toString()}");
//       isProfileUpdateLoading.value = false;
//       return false;
//     }
//   }

//   Future<bool> getjobPosterController() async {
//     try {
//       profileLoading.value = true;
//       var documentVerfication = await AuthApis().getPostedJobsMethod();
//       if (documentVerfication == null) {
//       } else {
//         jobsPosterDataList.value = documentVerfication;
//         profileLoading.value = false;
//         print('controller poster get jobs done');
//         print(jobsPosterDataList.value.jobs);

//         return true;
//       }
//       profileLoading.value = false;

//       return false;
//     } catch (e) {
//       showErrorSnackbar("unexpected error occurred :${e.toString()}");
//       profileLoading.value = false;
//       return false;
//     }
//   }

//   Future<bool> showProfileById({required String id}) async {
//     try {
//       showProfileIdIsLoading.value = true;
//       var showProfile = await AuthApis().getProfileByIdMethod(id: id);
//       if (showProfile == null) {
//       } else {
//         showProfileByIdData.value = showProfile;
//         showProfileIdIsLoading.value = false;
//         print('controller poster get jobs done');
//         print(jobsPosterDataList.value.jobs);

//         return true;
//       }
//       showProfileIdIsLoading.value = false;

//       return false;
//     } catch (e) {
//       showErrorSnackbar("unexpected error occurred :${e.toString()}");
//       showProfileIdIsLoading.value = false;
//       return false;
//     }
//   }

//   Future getCompletedJobsController() async {
//     try {
//       compltedJobsIsLoading.value = true;
//       var compltedJobs = await AuthApis().getCompletedJobsMethod();
//       if (compltedJobs == null) {
//       } else {
//         print('controller current Doer jobs done');
//         getCompltedJobs.value = compltedJobs;
//         print(getCompltedJobs.length);
//         compltedJobsIsLoading.value = false;

//         return true;
//       }
//       compltedJobsIsLoading.value = false;

//       return false;
//     } catch (e) {
//       showErrorSnackbar("unexpected error occurred :${e.toString()}");
//       compltedJobsIsLoading.value = false;
//       return false;
//     }
//   }

//   Future getAllJobsController() async {
//     try {
//       isAllJobsLoading.value = true;
//       var allJobsMethod = await AuthApis().getAllJobsMethod();
//       if (allJobsMethod == null) {
//       } else {
//         print('controller poster jobs done');
//         allJobsDataList.value = allJobsMethod;
//         filteredJobsByCategoryList.value = allJobsMethod;
//         print(allJobsDataList[0].address);
//         isAllJobsLoading.value = false;

//         return true;
//       }
//       isAllJobsLoading.value = false;

//       return false;
//     } catch (e) {
//       showErrorSnackbar("unexpected error occurred :${e.toString()}");
//       isAllJobsLoading.value = false;
//       return false;
//     }
//   }

//   void filteredJobsByCategoryController({required List<int> category}) {
//     filteredJobsByCategoryList.value = allJobsDataList
//         .where((e) => category.contains(e.jobCategory)) // Corrected condition
//         .toList();
//   }

//   Future getCurrentDoerJobs() async {
//     try {
//       currentDoerJobLoading.value = true;
//       var currentDoerJobs = await AuthApis().getCurrentDoerJobsMethod();
//       if (currentDoerJobs == null) {
//       } else {
//         print('controller current Doer jobs done');
//         currentDoerJobsDataList.value = currentDoerJobs;
//         print(currentDoerJobsDataList);
//         currentDoerJobLoading.value = false;

//         return true;
//       }
//       currentDoerJobLoading.value = false;

//       return false;
//     } catch (e) {
//       showErrorSnackbar("unexpected error occurred :${e.toString()}");
//       currentDoerJobLoading.value = false;
//       return false;
//     }
//   }

//   Future getAllCategoryListController() async {
//     try {
//       categoryListLoading.value = true;
//       var currentDoerJobs = await AuthApis().getAllCategoryMethod();
//       if (currentDoerJobs == null) {
//       } else {
//         print('controller current Doer jobs done');
//         getAllCategoryDataList.value = currentDoerJobs;
//         filteredCategoryDataList.value = getAllCategoryDataList;
//         print(currentDoerJobsDataList);
//         categoryListLoading.value = false;

//         return true;
//       }
//       categoryListLoading.value = false;

//       return false;
//     } catch (e) {
//       showErrorSnackbar("unexpected error occurred :${e.toString()}");
//       categoryListLoading.value = false;
//       return false;
//     }
//   }

//   Future getAllDoerListController() async {
//     try {
//       getDoerLoading.value = true;
//       var doerList = await AuthApis().getAllDoersMethod();
//       if (doerList == null) {
//       } else {
//         print('controller current Doer jobs done');
//         getAllDoerDataList.value = doerList;
//         print(currentDoerJobsDataList);
//         getDoerLoading.value = false;

//         return true;
//       }
//       getDoerLoading.value = false;

//       return false;
//     } catch (e) {
//       showErrorSnackbar("unexpected error occurred :${e.toString()}");
//       getDoerLoading.value = false;
//       return false;
//     }
//   }

//   Future filterDoerListController(String id) async {
//     try {
//       getDoerLoading.value = true;
//       var doerList = await AuthApis().filterDoerListMethod(id);
//       if (doerList == null) {
//       } else {
//         print('controller current Doer jobs done');
//         getAllDoerDataList.value = doerList;
//         print(currentDoerJobsDataList);
//         getDoerLoading.value = false;

//         return true;
//       }
//       getDoerLoading.value = false;

//       return false;
//     } catch (e) {
//       showErrorSnackbar("unexpected error occurred :${e.toString()}");
//       getDoerLoading.value = false;
//       return false;
//     }
//   }

//   Future getRecommendedJobsDoersController() async {
//     try {
//       recommendedJobsDoerJobLoading.value = true;
//       var recommendedDoerJobs = await AuthApis().getRecommendedDoerJobsMethod();
//       if (recommendedDoerJobs == null) {
//         recommendedJobsDoerDataList.value = [];
//       } else {
//         print('controller current Doer jobs done');
//         recommendedJobsDoerDataList.value = recommendedDoerJobs;
//         print(currentDoerJobsDataList);
//         recommendedJobsDoerJobLoading.value = false;

//         return true;
//       }
//       recommendedJobsDoerJobLoading.value = false;

//       return false;
//     } catch (e) {
//       showErrorSnackbar("unexpected error occurred :${e.toString()}");
//       recommendedJobsDoerJobLoading.value = false;
//       return false;
//     }
//   }

//   Future<bool> applyForJobController({required String amount, required String message, required int id}) async {
//     try {
//       applyJobIsLoading.value = true;
//       bool applyjob = await AuthApis().applyForJobMethod(amount: amount, id: id, message: message);
//       if (applyjob) {
//         print('controller apply job doen');
//         applyJobIsLoading.value = false;

//         return true;
//       }
//       applyJobIsLoading.value = false;

//       return false;
//     } catch (e) {
//       showErrorSnackbar("unexpected error occurred :${e.toString()}");
//       applyJobIsLoading.value = false;
//       return false;
//     }
//   }

//   Future<bool> updateStatusController({required String message, required String id}) async {
//     try {
//       updateStatusIsLoading.value = true;
//       bool updateStatus = await AuthApis().updateJobStatusMethod(imagePath: workSubmissionImage.value, message: message, id: id);
//       if (updateStatus) {
//         print('controller update Status done');
//         updateStatusIsLoading.value = false;

//         return true;
//       }
//       updateStatusIsLoading.value = false;

//       return false;
//     } catch (e) {
//       showErrorSnackbar("unexpected error occurred :${e.toString()}");
//       updateStatusIsLoading.value = false;
//       return false;
//     }
//   }

//   Future showBidsOfOneJobController({required String id}) async {
//     try {
//       showBidsIsLoading.value = true;
//       var bidsList = await AuthApis().showBidsOfJob(id: id);
//       if (bidsList == null) {
//       } else {
//         print('controller show bids jobs done');
//         showBidsList.value = bidsList;
//         print(showBidsList);
//         showBidsIsLoading.value = false;

//         return true;
//       }
//       showBidsList.value = [];
//       showBidsIsLoading.value = false;

//       return false;
//     } catch (e) {
//       showBidsList.value = [];

//       showErrorSnackbar("unexpected error occurred :${e.toString()}");
//       showBidsIsLoading.value = false;
//       return false;
//     }
//   }

//   Future<bool> updateStatusByPosterController({required String id, required String status}) async {
//     try {
//       updateStatusByPosterIsLoading.value = true;
//       bool updateStatus = await AuthApis().updateStatusByPosterMethod(id: id, status: status);
//       if (updateStatus) {
//         print('controller update Status done');
//         updateStatusByPosterIsLoading.value = false;

//         return true;
//       }
//       updateStatusByPosterIsLoading.value = false;

//       return false;
//     } catch (e) {
//       showErrorSnackbar("unexpected error occurred :${e.toString()}");
//       updateStatusByPosterIsLoading.value = false;
//       return false;
//     }
//   }
// }
