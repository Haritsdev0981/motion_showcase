
import 'package:flutter/material.dart';
import '../models/project_model.dart';
import '../data/portfolio_data.dart';
import '../utils/app_colors.dart';
import '../utils/portfolio_helper.dart';

class ProjectCard extends StatelessWidget {
  final ProjectModel project;

  const ProjectCard({
    super.key,
    required this.project,
  });

  // Map untuk menentukan ikon proyek
  static const Map<String, IconData> projectIcons = {
    'education': Icons.school_outlined,
    'career': Icons.description_outlined,
    'notes': Icons.edit_note_rounded,
  };

  // Map untuk menentukan background ikon
  static const Map<String, Color> projectColors = {
    'education': AppColors.lavender,
    'career': AppColors.peach,
    'notes': AppColors.sage,
  };

  @override
  Widget build(BuildContext context) {
    // Percabangan menggunakan operator ternary
    final Color statusColor = project.progress >= 100
        ? AppColors.green
        : AppColors.orange;

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: AppColors.border,
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // Ikon proyek
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: projectColors[project.iconKey] ??
                  AppColors.lavender,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(
              projectIcons[project.iconKey] ??
                  Icons.folder_outlined,
              color: AppColors.dark,
              size: 26,
            ),
          ),

          const SizedBox(width: 12),

          // Informasi proyek
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  project.title,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: AppColors.dark,
                  ),
                ),

                const SizedBox(height: 4),

                Text(
                  project.category,
                  style: const TextStyle(
                    fontSize: 11,
                    color: AppColors.secondary,
                  ),
                ),

                // Null safety menggunakan pengecekan null
                if (project.description != null) ...[
                  const SizedBox(height: 4),
                  Text(
                    project.description!,
                    style: const TextStyle(
                      fontSize: 11,
                      color: AppColors.secondary,
                    ),
                  ),
                ],

                const SizedBox(height: 6),

                Text(
                  getProjectStatus(project),
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    color: statusColor,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(width: 4),

          // Tombol aksi proyek
          TextButton(
            style: TextButton.styleFrom(
              padding: const EdgeInsets.all(8),
              minimumSize: const Size(48, 48),
              backgroundColor: AppColors.background,
              shape: const CircleBorder(),
            ),
            onPressed: () => debugPrint(
              '${labels['detail']}: ${project.title}',
            ),
            child: const Icon(
              Icons.arrow_outward_rounded,
              size: 18,
              color: AppColors.dark,
            ),
          ),
        ],
      ),
    );
  }
}
