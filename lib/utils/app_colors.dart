
import '../models/project_model.dart';
import '../data/portfolio_data.dart';

int countProjects(List<ProjectModel> items) {
  return items.length;
}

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

String formatNumber(int value) =>
    value.toString().padLeft(2, '0');

String getProjectStatus(ProjectModel project) {
  if (project.progress >= 100) {
    return labels['completed']!;
  } else {
    return labels['inProgress']!;
  }
}
