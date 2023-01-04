import 'dart:io';

import 'package:ipfs_family_album/TimelineUser/UserChildrens/UserChildrens.dart';
import 'package:photo_gallery/photo_gallery.dart';

import '../Homepage/DynamicSection/AllSearchUsers/AllSearchUsers.dart';
import '../Homepage/DynamicSection/UserDetail/SearchUser.dart';
import '../TimelineUser/AddAlbum/UserChildsWithPet.dart';
import '../TimelineUser/AlbumImages/UserChildAlbumContent.dart';
import '../TimelineUser/ChildrenProfile/ChildProfileDetail.dart';
import '../TimelineUser/ChildrenProfile/MoreSetting/Storage/TransactionResponse/ChildTransaction.dart';
import '../TimelineUser/FavoriteAlbums/FavAlbumContent.dart';
import '../TimelineUser/FavoriteAlbums/FavoriteAlbums.dart';
import '../TimelineUser/TimeCapsule/ChildLetters.dart';
import '../TimelineUser/UserAlbumComments/UserAlbumComments.dart';
import '../TimelineUser/UsersChildAlbums/UserChildAlbum.dart';
import '../UserProfile/Followers/FollowersRequest.dart';
import '../UserProfile/UserProfileResponse.dart';

class IPFSAlbum {
  int? selectByEmail, selectPage, paidUserFHD;
  bool? newPasswordVisible;
  List<String>? relationoptions;
  List<String>? addAlbumuploadTag;
  List<int>? relationoptionsId;
  List<int>? addAlbumuploadTagID;
  List<bool> isChecked = [];
  List? editContentWithDescription;
  List? contentFiles;
  List<AlbumDetail>? albumDetail;
  UsersFavouriteAlbums? favouriteAlbumDetail;
  List<ChildDetails>? userChildrens;
  ChildPlanTransactionDetail? childPlanTransactionDetail;
  List<AlbumComments>? albumComments;
  List<PetWithChilds>? petWithChilds;
  List<ChildDetails>? userPetsBaby;
  List<ParticularAlbumComment>? particularAlbumComment;
  int? selectedAlbumImagesCount;
  int? gendercurrentIndex;
  int? relationcurrentIndex, addAlbumuploadTagIndex;
  String? selectChild;
  List? selectedAlbumImages;
  String? selectGender, selectedCountryCode, editJournalVisiblity;
  int? counting, albumUplodgroupByDatemedia;
  bool? progressAlbumUploadVisiblity, dateSelected, firstVisit;
  ChildProfileDetail? childProfileDetail;
  ChildLetters? childLetters;
  ChildLetterDetail? particularChildLetter;
  AllSearchUsers? allSearchUsers;
  SearchUser? searchUser;
  FollowerRequest? followerRequest;
  UserProfileResponse? userProfileRespons;
  List? soundTracks;
  String? isChildOldest;
  var JournalProgress;
  var details;
  var albumID;
  var contentId;
  var addToFav;
  var commentID;
  var particulaAlbumImagecommentID;
  var visiblitySelected;
  var visiblitySelectedParticularAlbum;
  List<bool>? batchIsSelect;
  List<int>? batchSelectId;
  List<String>? batchSelectUrl;
  List<SildeContent>? photoStory;
  UserChildAlbumContent? userChildAlbumContent;
  UserFavAlbumContent? userFavAlbumContent;

  bool? visibleOption;
  IPFSAlbum.isvisibleOption({this.visibleOption});
  IPFSAlbum.batchSelectUrl({this.batchSelectUrl});
  IPFSAlbum.isChildOldest({this.isChildOldest});
  IPFSAlbum.batchIsSelect({this.batchIsSelect});
  IPFSAlbum.batchSelectId({this.batchSelectId});
  IPFSAlbum.firstVisit({this.firstVisit});
  IPFSAlbum.userFavAlbumContent({required this.userFavAlbumContent});
  //"user_id":75,"childs_id":53 , album_id=19 paidUserFHD
  IPFSAlbum.paidUserFHD({required this.paidUserFHD});
  IPFSAlbum({required this.selectByEmail});
  IPFSAlbum.visiblitySelectedParticularAlbum(
      {required this.visiblitySelectedParticularAlbum});
  IPFSAlbum.addToFav({required this.addToFav});
  IPFSAlbum.visiblitySelected({required this.visiblitySelected});
  IPFSAlbum.particulaAlbumImagecommentID(
      {required this.particulaAlbumImagecommentID});
  IPFSAlbum.allSearchUsers({required this.allSearchUsers});
  IPFSAlbum.followerRequest({required this.followerRequest});
  IPFSAlbum.SearchUser({required this.searchUser});
  IPFSAlbum.userparticularChildLetter({required this.particularChildLetter});
  IPFSAlbum.userchildLetters({required this.childLetters});
  IPFSAlbum.userchildProfileDetail(
      {required this.childProfileDetail}); //photoStory userProfileRespons JournalProgress
  IPFSAlbum.JournalProgress({required this.JournalProgress});
  IPFSAlbum.userProfileRespons({required this.userProfileRespons});
  IPFSAlbum.userchildPlanTransactionDetail(
      {required this.childPlanTransactionDetail});
  IPFSAlbum.userChildphotoStory({required this.photoStory});

  IPFSAlbum.userChildAlbumContent({required this.userChildAlbumContent});
  IPFSAlbum.albumDetail({required this.albumDetail});
  IPFSAlbum.favouriteAlbumDetail({required this.favouriteAlbumDetail});
  IPFSAlbum.commentID({required this.commentID});
  IPFSAlbum.albumID({required this.albumID});
  IPFSAlbum.soundTracks({required this.soundTracks});
  IPFSAlbum.contentId({required this.contentId});
  IPFSAlbum.details(
      {this.details}); //dateSelected editJournalVisiblity favouriteAlbumDetail allSearchUsers
  IPFSAlbum.dateSelected({this.dateSelected});
  IPFSAlbum.editJournalVisiblity({this.editJournalVisiblity});
  IPFSAlbum.progressAlbumUploadVisiblity({this.progressAlbumUploadVisiblity});
  IPFSAlbum.albumUplodedcounting({this.counting});
  IPFSAlbum.albumUplodgroupByDatemedia({this.albumUplodgroupByDatemedia});
  IPFSAlbum.selectPage({this.selectPage});

  IPFSAlbum.selectedAlbumImages({this.selectedAlbumImages});

  IPFSAlbum.selectedCountryCode({this.selectedCountryCode});

  IPFSAlbum.selectGender({this.selectGender});
  IPFSAlbum.isChecked({required this.isChecked});
  IPFSAlbum.contentFiles({required this.contentFiles});
  IPFSAlbum.editContentWithDescription(
      {required this.editContentWithDescription});
  IPFSAlbum.newPasswordVisible({this.newPasswordVisible});
  IPFSAlbum.selectedAlbumImagesCount({this.selectedAlbumImagesCount});
  IPFSAlbum.selectChild({this.selectChild});
  IPFSAlbum.gendercurrentIndex({this.gendercurrentIndex});
  IPFSAlbum.relationcurrentIndex({this.relationcurrentIndex});

  IPFSAlbum.addAlbumuploadTagIndex({this.addAlbumuploadTagIndex});

  IPFSAlbum.relationoptions({this.relationoptions});
  IPFSAlbum.addAlbumuploadTag({this.addAlbumuploadTag});

//addAlbumuploadTagID

  IPFSAlbum.addAlbumuploadTagID({this.addAlbumuploadTagID});
  IPFSAlbum.relationoptionsId({this.relationoptionsId});
//albumComments particularAlbumComment
  IPFSAlbum.particularAlbumComment({this.particularAlbumComment});
  IPFSAlbum.albumComments({this.albumComments});
  IPFSAlbum.userChildrens({this.userChildrens});

  IPFSAlbum.userpetWithChilds({this.petWithChilds});
  IPFSAlbum.userPetsBaby({this.userPetsBaby});
}
