import 'package:get/get.dart';
import 'package:ipfs_family_album/TimelineUser/AlbumImages/UserChildAlbumContent.dart';
import 'package:photo_gallery/photo_gallery.dart';

import 'IPFS_State_Management.dart';

class MyController extends GetxController {
  //selectByPhone paidUserFHD
  var selectByEmail = IPFSAlbum(selectByEmail: 0).obs;
  var paidUserFHD = IPFSAlbum.paidUserFHD(paidUserFHD: 1).obs;
  var selectPage = IPFSAlbum.selectPage(selectPage: 1).obs;
  var gendercurrentIndex =
      IPFSAlbum.gendercurrentIndex(gendercurrentIndex: 0).obs;
  var relationcurrentIndex =
      IPFSAlbum.relationcurrentIndex(relationcurrentIndex: 0).obs;
  var journalProgress = IPFSAlbum.JournalProgress(JournalProgress: 0).obs;

  var addToFav = IPFSAlbum.addToFav(addToFav: null).obs;
  var relationoptions = IPFSAlbum.relationoptions(relationoptions: [
    'Add +',
  ]).obs;
  var addAlbumuploadTagIndex =
      IPFSAlbum.addAlbumuploadTagIndex(addAlbumuploadTagIndex: 0).obs;
  var addAlbumuploadTag = IPFSAlbum.addAlbumuploadTag(addAlbumuploadTag: [
    '',
  ]).obs;
  var relationoptionsId =
      IPFSAlbum.relationoptionsId(relationoptionsId: [0]).obs;

  var addAlbumuploadTagID =
      IPFSAlbum.addAlbumuploadTagID(addAlbumuploadTagID: []).obs;
  var newPasswordVisible =
      IPFSAlbum.newPasswordVisible(newPasswordVisible: false).obs;
  var isVisibleOption = IPFSAlbum.isvisibleOption(visibleOption: false).obs;
//addAlbumuploadTagID particulaAlbumImagecommentID photoStory visibleOption
  var commentID = IPFSAlbum.commentID(commentID: 0).obs;
  var particulaAlbumImagecommentID =
      IPFSAlbum.particulaAlbumImagecommentID(particulaAlbumImagecommentID: 0)
          .obs;
  var userChildrens = IPFSAlbum.userChildrens(userChildrens: []).obs;
  var photoStory = IPFSAlbum.userChildphotoStory(photoStory: []).obs;
  var userpetWithChilds = IPFSAlbum.userpetWithChilds(petWithChilds: []).obs;
  var userPetsBaby = IPFSAlbum.userPetsBaby(userPetsBaby: []).obs;
  var contentFiles = IPFSAlbum.contentFiles(contentFiles: []).obs;
  var editContentWithDescription =
      IPFSAlbum.editContentWithDescription(editContentWithDescription: []).obs;
  var selectedAlbumImages =
      IPFSAlbum.selectedAlbumImages(selectedAlbumImages: []).obs;
  var selectChild = IPFSAlbum.selectChild(selectChild: "").obs; //selectGender

  var selectGender = IPFSAlbum.selectGender(selectGender: "")
      .obs; //selectGender selectedCountryCode editContentWithDescription isChildOldest
  var isChildOldest = IPFSAlbum.isChildOldest(isChildOldest: null).obs;
  var selectedCountryCode =
      IPFSAlbum.selectedCountryCode(selectedCountryCode: "IN").obs;

  var selectedAlbumImagesCount =
      IPFSAlbum.selectedAlbumImagesCount(selectedAlbumImagesCount: 0).obs;
  var albumUplodedcounting = IPFSAlbum.albumUplodedcounting(counting: 0).obs;
  var albumUplodgroupByDatemedia =
      IPFSAlbum.albumUplodgroupByDatemedia(albumUplodgroupByDatemedia: 0).obs;
  var progressAlbumUploadVisiblity = IPFSAlbum.progressAlbumUploadVisiblity(
          progressAlbumUploadVisiblity: false)
      .obs;
  var dateSelected = IPFSAlbum.dateSelected(dateSelected: false).obs;
  var firstVisitd = IPFSAlbum.firstVisit(firstVisit: false).obs;
  var batchIsSelect = IPFSAlbum.batchIsSelect(batchIsSelect: []).obs;
  var editJournalVisiblity =
      IPFSAlbum.editJournalVisiblity(editJournalVisiblity: "").obs;
  var isCheckeded = IPFSAlbum.isChecked(
          isChecked: []) //editJournalVisiblity dateSelected  firstVisit disputeReason albumComments userChildAlbumContent
      .obs;
  var allSearchUsers = IPFSAlbum.allSearchUsers(allSearchUsers: null).obs;
  var childPlanTransactionDetail =
      IPFSAlbum.userchildPlanTransactionDetail(childPlanTransactionDetail: null)
          .obs;

  var searchUser = IPFSAlbum.SearchUser(searchUser: null).obs;
  var userFavAlbumContent =
      IPFSAlbum.userFavAlbumContent(userFavAlbumContent: null).obs;
  var userChildAlbumContent =
      IPFSAlbum.userChildAlbumContent(userChildAlbumContent: null).obs;
  var followerRequest = IPFSAlbum.followerRequest(followerRequest: null).obs;
  var userchildProfileDetail =
      IPFSAlbum.userchildProfileDetail(childProfileDetail: null).obs;
  var childLetters = IPFSAlbum.userchildLetters(childLetters: null).obs;
  var particularChildLetter =
      IPFSAlbum.userparticularChildLetter(particularChildLetter: null).obs;
  var userProfileRespons =
      IPFSAlbum.userProfileRespons(userProfileRespons: null).obs;
  var albumComments = IPFSAlbum.albumComments(albumComments: []).obs;
  //particularAlbumComment parents userProfileRespons
  var soundTracks = IPFSAlbum.soundTracks(soundTracks: []).obs;
  var visiblitySelectedParticularAlbum =
      IPFSAlbum.visiblitySelectedParticularAlbum(
              visiblitySelectedParticularAlbum: "")
          .obs;
  var visiblitySelected =
      IPFSAlbum.visiblitySelected(visiblitySelected: "").obs;
  var particularAlbumComment =
      IPFSAlbum.particularAlbumComment(particularAlbumComment: []).obs;
  var albumDetail = IPFSAlbum.albumDetail(albumDetail: [])
      .obs; //favouriteAlbumDetail batchSelectUrl
  var batchSelectId = IPFSAlbum.batchSelectId(batchSelectId: []).obs;
  var batchSelectUrl = IPFSAlbum.batchSelectUrl(batchSelectUrl: []).obs;
  var favouriteAlbumDetail =
      IPFSAlbum.favouriteAlbumDetail(favouriteAlbumDetail: null)
          .obs; //favouriteAlbumDetail
  var details = IPFSAlbum.details(details: []).obs;
  var albumIDs = IPFSAlbum.albumID(albumID: 0).obs;
  var contentId = IPFSAlbum.contentId(contentId: 0).obs;

  void updateSoundTracks(var tracks) {
    soundTracks.update((val) {
      val?.soundTracks = tracks;
    });
  }

  void updateisChildOldest(var old) {
    isChildOldest.update((date) {
      date?.isChildOldest = old;
    });
  }

  void updateaddToFav(var detail) {
    addToFav.update((val) {
      val?.addToFav = detail;
    });
  }

  void updateparticularAlbumComment(var detail) {
    particularAlbumComment.update((val) {
      val?.particularAlbumComment = detail;
    });
  }

  void updateuserChildAlbumvisiblitySelectedParticularAlbum(var detail) {
    print("contentId ${detail}");
    visiblitySelectedParticularAlbum.update((val) {
      val?.visiblitySelectedParticularAlbum = detail;
    });
  }

  void updateuserChildAlbumvisiblitySelected(var detail) {
    print("contentId ${detail}");
    visiblitySelected.update((val) {
      val?.visiblitySelected = detail;
    });
  }

//userchildProfileDetail childLetters particularChildLetter userProfileRespons
  void updateuserProfileRespons(var detail) {
    print("contentId ${detail}");
    userProfileRespons.update((val) {
      val?.userProfileRespons = detail;
    });
  }

  void updateparticularChildLetter(var detail) {
    print("contentId ${detail}");
    particularChildLetter.update((val) {
      val?.particularChildLetter = detail;
    });
  }

  void updateuserchildLetters(var detail) {
    print("contentId ${detail}");
    childLetters.update((val) {
      val?.childLetters = detail;
    });
  }

  void updatefavouriteAlbumDetail(var detail) {
    favouriteAlbumDetail.update((val) {
      val?.favouriteAlbumDetail = detail;
    });
  }

  void updateuserchildProfileDetail(var detail) {
    print("contentId ${detail}");
    userchildProfileDetail.update((val) {
      val?.childProfileDetail = detail;
    });
  }

  void updateuserChildAlbumContent(var detail) {
    print("contentId ${detail}");
    userChildAlbumContent.update((val) {
      val?.userChildAlbumContent = detail;
    });
  }

  void updatefollowerRequest(var detail) {
    print("contentId ${detail}");
    followerRequest.update((val) {
      val?.followerRequest = detail;
    });
  }

//allSearchUsers  searchUser followerRequest childPlanTransactionDetail
  void updatechildPlanTransactionDetail(var detail) {
    print("contentId ${detail}");
    childPlanTransactionDetail.update((val) {
      val?.childPlanTransactionDetail = detail;
    });
  }

  void updateSearchUsers(var detail) {
    print("contentId ${detail}");
    searchUser.update((val) {
      val?.searchUser = detail;
    });
  }

  void updateAllSearchUsers(var detail) {
    print("contentId ${detail}");
    allSearchUsers.update((val) {
      val?.allSearchUsers = detail;
    });
  }

  void updateuserFavAlbumContent(var detail) {
    print("contentId ${detail}");
    userFavAlbumContent.update((val) {
      val?.userFavAlbumContent = detail;
    });
  }

  void updatecontentId(var detail) {
    print("contentId ${detail}");
    contentId.update((val) {
      val?.contentId = detail;
    });
  }

  void updateparticulaAlbumImagecommentID(var detail) {
    print("particulaAlbumImagecommentID ${detail}");
    particulaAlbumImagecommentID.update((val) {
      val?.particulaAlbumImagecommentID = detail;
    });
  }

  void updatecommentID(var detail) {
    print("id ${detail}");
    commentID.update((val) {
      val?.commentID = detail;
    });
  }

  void updatealbumID(var detail) {
    print("id ${detail}");
    albumIDs.update((val) {
      val?.albumID = detail;
    });
  }

  void updatealbumComments(var detail) {
    albumComments.update((val) {
      val?.albumComments = detail;
    });
  }
//favouriteAlbumDetail

  void updatealbumDetail(var detail) {
    albumDetail.update((val) {
      val?.albumDetail = detail;
    });
  }

  void updatedetails(var detail) {
    details.update((val) {
      val?.details = detail;
    });
  }

  void updateAlbumdetails(var dataindex, var index, var detail) {
    details.update((val) {
      val?.details[dataindex][index] = detail;
    });
  }

  void updatelengthChecked(var length) {
    isCheckeded.update((val) {
      val?.isChecked = List.generate(length, (index) => false);
    });
  }

  void updateIsChecked(var val, var index) {
    isCheckeded.update((isCheck) {
      isCheck?.isChecked[index] = val;
    });
  }

  void updatebatchIsSelect(var length) {
    batchIsSelect.update((val) {
      val?.batchIsSelect = List.generate(length, (index) => false);
    });
  }

  void updatebatchSelection(var val, var index) {
    batchIsSelect.update((isCheck) {
      isCheck?.batchIsSelect?[index] = val;
    });
  }

//dateSelected editJournalVisiblity firstVisit batchIsSelect
  void updatefirstVisit(var val) {
    firstVisitd.update((code) {
      code!.firstVisit = val;
    });
  }

  void updateeditJournalVisiblity(var val) {
    editJournalVisiblity.update((code) {
      code!.editJournalVisiblity = val;
    });
  }

  void updatedateSelected(var val) {
    dateSelected.update((code) {
      code!.dateSelected = val;
    });
  }

  void updateprogressAlbumUploadVisiblity(var val) {
    progressAlbumUploadVisiblity.update((code) {
      code!.progressAlbumUploadVisiblity = val;
    });
  }

  void updatealbumUplodgroupByDatemedia(var val) {
    albumUplodgroupByDatemedia.update((code) {
      code!.albumUplodgroupByDatemedia = val;
    });
  }

  void updatealbumUplodedcounting(var val) {
    albumUplodedcounting.update((code) {
      code!.counting = val;
    });
  }

  void updateselectedCountryCode(var val) {
    selectedCountryCode.update((code) {
      code!.selectedCountryCode = val;
    });
  }

  void updateselectGender(var val) {
    selectGender.update((gender) {
      gender!.selectGender = val;
    });
  }

  void updatenewPasswordVisible(var val) {
    newPasswordVisible.update((newPass) {
      newPass!.newPasswordVisible = val;
    });
  }

  void updateisVisibleOption(var val) {
    isVisibleOption.update((visiblity) {
      visiblity!.visibleOption = val;
    });
  }

  void updateselectedAlbumImages(var val, var indexid) {
    print(val.toString());
    print(indexid);
    // final index = val.indexWhere((Medium element) => element.id == indexid);
    // if (index >= 0) { isVisibleOption
    //   print('Using indexWhere: ${val[index]}');
    selectedAlbumImages.update((selectedAlbumImage) {
      selectedAlbumImage?.selectedAlbumImages?[indexid] = val;
    });
    // }
  }

  void updateselectedAlbumlength(var length) {
    print("initial $length");
    selectedAlbumImages.update((lengthupdate) {
      lengthupdate?.selectedAlbumImages = List.generate(length, (index) => "");
    });
  }
  // void updatelengthChecked(var length) {
  //   isCheckeded.update((val) {
  //     val?.isChecked = List.generate(length, (index) => false);
  //   });
  // }

  // void updateIsChecked(var val, var index) {
  //   log(val.toString());
  //   isCheckeded.update((isCheck) {
  //     isCheck?.isChecked[index] = val;
  //   });
  // void removeSelectedAlbumImages(var index) {
  //   print("object $index");
  //   selectedAlbumImages.update((selectedAlbumImage) {
  //     print(selectedAlbumImage?.selectedAlbumImages.toString());
  //     //selectedAlbumImage?.selectedAlbumImages?.elementAt(index)
  //     selectedAlbumImage?.selectedAlbumImages?.removeAt(index);
  //   });
  // }

  void updateselectedAlbumImagesCount(var val) {
    selectedAlbumImagesCount.update((childCount) {
      childCount?.selectedAlbumImagesCount = val;
    });
  }

  void updateselectChild(var val) {
    selectChild.update((child) {
      child?.selectChild = val;
    });
  }

//photoStory    1189  1192 1183 1184 isChildOldest
  void updateuserChildrens(var val) {
    userChildrens.update((childrens) {
      childrens?.userChildrens?.addAll(val);
    });
  }

  void updateuserChildrensDelete() {
    userChildrens.update((childrens) {
      childrens?.userChildrens?.clear();
    });
  }

  void updateuserpetWithChilds(var val) {
    userpetWithChilds.update((childrens) {
      childrens?.petWithChilds?.addAll(val);
    });
  }

  void updateuserPetsBaby(var val) {
    userPetsBaby.update((childrens) {
      childrens?.userPetsBaby?.addAll(val);
    });
  }

//contentFiles batchSelectId batchSelectUrl photoStory
  void updatephotoStory(var val) {
    photoStory.update((userChildAlbumContent) {
      userChildAlbumContent?.photoStory?.addAll(val);
    });
  }

  void updatebatchSelectUrl(var val) {
    batchSelectUrl.update((childrens) {
      childrens?.batchSelectUrl?.add(val);
    });
  }

  void updatebatchSelectUrlRemove(var val) {
    batchSelectUrl.update((childrens) {
      childrens?.batchSelectUrl?.remove(val);
    });
  }

  void updatecontentFiles(var val) {
    contentFiles.update((childrens) {
      childrens?.contentFiles?.add(val);
    });
  }

  void updatebatchSelectId(var val) {
    batchSelectId.update((childrens) {
      childrens?.batchSelectId?.add(val);
    });
  }

  void updatebatchSelectIdRemove(var val) {
    batchSelectId.update((childrens) {
      childrens?.batchSelectId?.remove(val);
    });
  }

  void updateeditContentWithDescription(var val) {
    editContentWithDescription.update((childrens) {
      childrens?.editContentWithDescription?.add(val);
    });
  }

  void updateeditContentWithDescriptionremove(var val) {
    editContentWithDescription.update((childrens) {
      childrens?.editContentWithDescription?.remove(val);
    });
  }

//addAlbumuploadTag editContentWithDescription

  void updateaddAlbumuploadTag(var val) {
    addAlbumuploadTag.update((tag) {
      tag?.addAlbumuploadTag?.add(val);
    });
  }

  void updaterelationoptions(var val) {
    relationoptions.update((relationoptions) {
      relationoptions?.relationoptions?.add(val);
    });
  }

//addAlbumuploadTagID
  void updateaddAlbumuploadTagID(var val) {
    addAlbumuploadTagID.update((relationoptionID) {
      relationoptionID?.addAlbumuploadTagID?.add(val);
    });
  }

  void updaterelationoptionsId(var val) {
    relationoptionsId.update((relationoptionID) {
      relationoptionID?.relationoptionsId?.add(val);
    });
  }

  void updategendercurrentIndex(var val) {
    gendercurrentIndex.update((index) {
      index?.gendercurrentIndex = val;
    });
  }

//addAlbumuploadTagIndex JournalProgress
  void updateaddAlbumuploadTagIndex(var val) {
    addAlbumuploadTagIndex.update((index) {
      index?.addAlbumuploadTagIndex = val;
    });
  }

  void updateJournalProgress(var val) {
    journalProgress.update((index) {
      index?.JournalProgress = val;
    });
  }

  void updaterelationcurrentIndex(var val) {
    relationcurrentIndex.update((index) {
      index?.relationcurrentIndex = val;
    });
  }

  void updateselectPage(var val) {
    selectPage.update((page) {
      page?.selectPage = val;
    });
  }

  void updatepaidUserFHD(var val) {
    paidUserFHD.update((FHD) {
      FHD?.paidUserFHD = val;
    });
  }

  void updateselectByEmail(var val) {
    selectByEmail.update((email) {
      email?.selectByEmail = val;
    });
  }
}
