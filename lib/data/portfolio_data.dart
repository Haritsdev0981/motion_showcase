import '../models/profile_model.dart';
import '../models/project_model.dart';

const profile = ProfileModel(
  name: 'Harits',
  role: 'Front-End Developer & UI/UX',
  bio: 'Passionate about design and technology.',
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
    progress: 100,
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
  'appTitle': 'MyPortfolio.',
  'projects': 'Projects',
  'completed': 'Completed',
  'progress': 'Progress',
  'inProgress': 'In Progress',
  'sectionTitle': 'Selected Projects',
  'detail': 'Detail',
  'contact': 'Contact Me',
  'emptyBio': 'No biography available',
  'emptyDescription': 'No description available',
};