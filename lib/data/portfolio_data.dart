import '../models/profile_model.dart';
import '../models/project_model.dart';

const ProfileModel profile = ProfileModel(
  name: 'Harits',
  nim: '607012500069',
  role: 'Front-End Developer & UI/UX',
  bio: 'I enjoy turning ideas into thoughtful designs '
      'and meaningful digital experiences.',
  imagePath: 'assets/images/profile.png',
);

const List<ProjectModel> projects = [
  ProjectModel(
    title: 'JagoAcademy',
    category: 'QA Engineer',
    description: 'Ai Powered education platform',
    progress: 100,
    iconKey: 'academy',
  ),
  ProjectModel(
    title: 'JagoCV',
    category: 'Front-End Development',
    description: 'AI resume builder that helps job seekers create ATS-friendly CVs',
    progress: 80,
    iconKey: 'cv',
  ),
  ProjectModel(
    title: 'Notes App',
    category: 'Mobile Development',
    progress: 100,
    iconKey: 'mobile',
  ),
];

const Map<String, String> labels = {
  'appTitle': 'harits.',
  'greeting': "HELLO, I'M",
  'projects': 'Projects',
  'completed': 'Completed',
  'progress': 'Progress',
  'inProgress': 'In Progress',
  'sectionTitle': 'Selected works.',
  'sectionSubtitle':
      "A little bit of what I've been working on.",
  'contact': "Let's work together",
  'footer': 'Designed & developed by Harits.',
  'detail': 'View project',
  'emptyBio': 'No biography available.',
  'emptyDescription': 'No description available.',
};

int countCompleted(List<ProjectModel> items) {
  int total = 0;

  for (var item in items) {
    if (item.progress >= 100) {
      total++;
    }
  }

  return total;
}

double calculateProgress(List<ProjectModel> items) {
  if (items.isEmpty) {
    return 0;
  }

  int total = 0;

  for (var item in items) {
    total += item.progress;
  }

  return total / items.length;
}

String formatProgress(double value) =>
    '${value.round()}%';

String getStatus(ProjectModel item) {
  if (item.progress >= 100) {
    return labels['completed']!;
  } else {
    return labels['inProgress']!;
  }
}