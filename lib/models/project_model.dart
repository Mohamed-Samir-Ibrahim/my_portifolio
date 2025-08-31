class Project {
  final String title;
  final String description;
  final String image;
  final List<String> technologies;
  final String? liveUrl;
  final String? githubUrl;

  Project({
    required this.title,
    required this.description,
    required this.image,
    required this.technologies,
    this.liveUrl,
    this.githubUrl,
  });
}
