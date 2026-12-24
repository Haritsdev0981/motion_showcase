class ProjectModel {
  final String title;
  final String category;
  final String? description;
  final int progress;
  final String iconKey;

  const ProjectModel({
    required this.title,
    required this.category,
    this.description,
    required this.progress,
    required this.iconKey,
  });
}
