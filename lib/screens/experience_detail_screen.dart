import 'package:material_ui/material_ui.dart';
import 'package:myportofolio_mobile/models/experience.dart';

class ExperienceDetailScreen extends StatelessWidget {
  final Experience experience;

  const ExperienceDetailScreen({super.key, required this.experience});

  Widget _buildDetail(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              color: Color(0xFF9A7777),
            ),
          ),
          const SizedBox(height: 4),
          Text(value),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Experience Detail'),
        backgroundColor: const Color(0xFFF1B4AF),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildDetail('Title', experience.title),
            _buildDetail('Description', experience.description),
            _buildDetail('Category', experience.category),
            _buildDetail('Started At', experience.startedAt),
            _buildDetail('Ended At', experience.endedAt ?? 'Currently Ongoing'),
            _buildDetail(
              'Status',
              experience.isOngoing ? 'Ongoing' : 'Completed',
            ),
            _buildDetail('Star Count', experience.starCount.toString()),
            _buildDetail('Is Starred', experience.isStarred ? 'Yes' : 'No'),
            _buildDetail(
              'Thumbnail URL',
              experience.thumbnail ?? 'No thumbnail',
            ),
            if (experience.thumbnail != null &&
                experience.thumbnail!.isNotEmpty) ...[
              const SizedBox(height: 12),
              Image.network(
                experience.thumbnail!,
                errorBuilder: (context, error, stackTrace) {
                  return const Text('Unable to load thumbnail');
                },
              ),
            ],
          ],
        ),
      ),
    );
  }
}
