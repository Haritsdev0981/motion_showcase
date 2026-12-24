class ProfileModel {
  final String name;
  final String nim;
  final String role;
  final String? bio;
  final String imagePath;

  const ProfileModel({
    required this.name,
    required this.nim,
    required this.role,
    this.bio,
    required this.imagePath,
  });
}
