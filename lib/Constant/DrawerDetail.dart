class DrawerDetail {
  String? title;
  String? imagePath;
  DrawerDetail({
    this.title,
    this.imagePath,
  });
}

List<DrawerDetail> drawerDetails = [
  DrawerDetail(title: "Home", imagePath: "assets/Images/home.png"),
  DrawerDetail(
      title: "Credit Item", imagePath: "assets/Images/creditCardDetail.png"),
  DrawerDetail(title: "Dispute Letters", imagePath: "assets/Images/Email.png"),
  DrawerDetail(title: "My History", imagePath: "assets/Images/PayHistory.png"),
  DrawerDetail(
      title: "Notification", imagePath: "assets/Images/Notification.png"),
  DrawerDetail(title: "Profile", imagePath: "assets/Images/Setting.png"),
  DrawerDetail(title: "Sign Out", imagePath: "assets/Images/Logout.png"),
];
