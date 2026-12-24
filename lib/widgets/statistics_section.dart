
import 'package:flutter/material.dart';
import '../models/project_model.dart';
import '../data/portfolio_data.dart';
import '../utils/app_colors.dart';
import '../utils/portfolio_helper.dart' hide formatProgress, calculateProgress, countCompleted;

class StatisticsSection extends StatelessWidget {
  final List<ProjectModel> projects;

  const StatisticsSection({
    super.key,
    required this.projects,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: _buildStatCard(
            value: formatNumber(countProjects(projects)),
            label: labels['projects']!,
            icon: Icons.layers_outlined,
            color: AppColors.peach,
          ),
        ),

        const SizedBox(width: 10),

        Expanded(
          child: _buildStatCard(
            value: formatNumber(countCompleted(projects)),
            label: labels['completed']!,
            icon: Icons.check_circle_outline,
            color: AppColors.sage,
          ),
        ),

        const SizedBox(width: 10),

        Expanded(
          child: _buildStatCard(
            value: formatProgress(
              calculateProgress(projects),
            ),
            label: labels['progress']!,
            icon: Icons.bar_chart_rounded,
            color: AppColors.lavender,
          ),
        ),
      ],
    );
  }

  // Fungsi untuk membuat kartu statistik
  Widget _buildStatCard({
    required String value,
    required String label,
    required IconData icon,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(
        vertical: 18,
        horizontal: 4,
      ),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Icon(
            icon,
            size: 22,
            color: AppColors.dark,
          ),

          const SizedBox(height: 8),

          Text(
            value,
            style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: AppColors.dark,
            ),
          ),

          const SizedBox(height: 4),

          Text(
            label,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 11,
              color: AppColors.dark,
            ),
          ),
        ],
      ),
    );
  }
}
