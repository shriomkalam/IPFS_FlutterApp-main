class VisiblityAccess {
  String title, description, value;
  VisiblityAccess(
      {required this.title, required this.description, required this.value});
}

//Not/*,   'private', 'parents', 'family', 'family_other'
List<VisiblityAccess> visiblityAccess = [
  VisiblityAccess(
      title: "Private", description: "Only visible to me", value: "private"),
  VisiblityAccess(
      title: "Parents",
      description: "Only visible to parents",
      value: "parents"),
  VisiblityAccess(
      title: "Family", description: "Only visible to family", value: "family"),
  VisiblityAccess(
      title: "Family and Others",
      description: "Visible to family and follower",
      value: "family_other")
];

class PermissionVisiblityAccess {
  String title, value;
  PermissionVisiblityAccess({required this.title, required this.value});
}

List<PermissionVisiblityAccess> permissionVisiblityAccess = [
  PermissionVisiblityAccess(title: "Admin", value: "admin"),
  PermissionVisiblityAccess(title: "Read Only", value: "read_only")
];

/*
  "id": 609,
   "user_id": 1,
   "album_id": 80,
   "child_id": 31,
   "content_type": "video",
   "name": null,
   "cid": "bafybeihumykcowmy3jfjykhuma7zhfvjtwiq5m5gve6d7ykrcasjw2pxwe",
   "url": "https:\/\/bafybeihumykcowmy3jfjykhuma7zhfvjtwiq5m5gve6d7ykrcasjw2pxwe.ipfs.nftstorage.link\/Screenrecorder-2022-07-06-20-09-03-629.mp4",
   "ipfs_url": "https:\/\/ipfs.io\/ipfs\/bafybeihumykcowmy3jfjykhuma7zhfvjtwiq5m5gve6d7ykrcasjw2pxwe\/Screenrecorder-2022-07-06-20-09-03-629.mp4",
   "thumb_url": "https:\/\/bafybeig3v3brgsoclnkxlw677hnqplts7fy7rmprivxronju6ddt3gv3r4.ipfs.nftstorage.link\/Screenrecorder-2022-07-06-20-09-03-629.png",
   "ipfs_thumb_url": "https:\/\/ipfs.io\/ipfs\/bafybeig3v3brgsoclnkxlw677hnqplts7fy7rmprivxronju6ddt3gv3r4\/Screenrecorder-2022-07-06-20-09-03-629.png",
   "duration": "20.366",
   "date": "06 Jul, 2022",
   "old_date": "11Y-11M-21Ds old",
   "child_birth_date": "Jul 15, 2010",
   "old_birth_date": "12Y-10Ds old",
   "description": "videos",
   "edit_delete_option": true,
   "visible": "parents",
   "like": 0,
   "share": "",
   "tags": [{"id": 73,"tags_id": 2,"name": "friends"}],
   "comment_count": 0,
   "comments": []



Center(
                child: Material(
                  color: Theme.of(context).primaryColor.withOpacity(0),
                  child: const Center(
                    child: CircularProgressIndicator(
                      color: Colors.white,
                      backgroundColor: Color(0xFF6790D3),
                    ),
                  ),
                ),
              ),


 */