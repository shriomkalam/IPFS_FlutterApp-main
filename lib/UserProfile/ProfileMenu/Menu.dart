class ProfileMenu {
  String? title;
  String? imagePath;
  ProfileMenu({
    this.title,
    this.imagePath,
  });
}

List<ProfileMenu> ProfileMenus = [
  ProfileMenu(title: "All albums", imagePath: "assets/images/AllAlbum.png"),
  ProfileMenu(title: "Upload Queue", imagePath: "assets/images/upload.png"),
  ProfileMenu(title: "Followers", imagePath: "assets/images/followers.png"),
  ProfileMenu(
      title: "Account & Security", imagePath: "assets/images/Security.png"),
  ProfileMenu(title: "Help & Feedback", imagePath: "assets/images/help.png"),
  ProfileMenu(title: "Settings", imagePath: "assets/images/Settings.png"),
  ProfileMenu(title: "Logout", imagePath: "assets/images/logout.png"),
];

class ProfilePlansMenu {
  String? title;
  String? imagePath;
  String? subtitle;
  ProfilePlansMenu({
    this.title,
    this.subtitle,
    this.imagePath,
  });
}

List<ProfilePlansMenu> childProfileFreePlan = [
  ProfilePlansMenu(
      title: "Today's photos from previous years",
      subtitle: "",
      imagePath: "assets/images/NotAvailable.png"),
  ProfilePlansMenu(
      title: "30s Movie",
      subtitle: "(Every 3 Months)",
      imagePath: "assets/images/Available.png"),
  ProfilePlansMenu(
      title: "60s Birthday Movie",
      subtitle: "",
      imagePath: "assets/images/NotAvailable.png"),
  ProfilePlansMenu(
      title: "Video Length",
      subtitle: "(Up to 3 Min)",
      imagePath: "assets/images/Available.png"),
  ProfilePlansMenu(
      title: "Visibility Options for Photos and Videos",
      subtitle: "(Parents Only)",
      imagePath: "assets/images/Available.png"),
  ProfilePlansMenu(
      title: "Single Child Manage",
      subtitle: "1 Child",
      imagePath: "assets/images/Available.png"),
  ProfilePlansMenu(
      title: "Story Slideshows",
      subtitle: "(Shows up to 3 photos)",
      imagePath: "assets/images/Available.png"),
];
List<ProfilePlansMenu> childProfilePremiumPlan = [
  ProfilePlansMenu(
      title: "Today's photos from previous years",
      subtitle: "Story (daily push)",
      imagePath: "assets/images/Available.png"),
  ProfilePlansMenu(
      title: "30s Movie",
      subtitle: "(Every Month)",
      imagePath: "assets/images/Available.png"),
  ProfilePlansMenu(
      title: "60s Birthday Movie",
      subtitle: "(Every Years)",
      imagePath: "assets/images/Available.png"),
  ProfilePlansMenu(
      title: "Video Length",
      subtitle: "(Up to 10 Min)",
      imagePath: "assets/images/Available.png"),
  ProfilePlansMenu(
      title: "Visibility Options for Photos and Videos",
      subtitle: "(All Family,Parents,Custom Groups)",
      imagePath: "assets/images/Available.png"),
  ProfilePlansMenu(
      title: "Multiple Child's Manage",
      subtitle: "(Unlimited )",
      imagePath: "assets/images/Available.png"),
  ProfilePlansMenu(
      title: "Story Slideshows",
      subtitle: "(Unlimited slideshows)",
      imagePath: "assets/images/Available.png"),
];
