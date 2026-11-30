import 'package:material_ui/material_ui.dart';
import 'package:myportofolio_mobile/models/experience.dart';
import 'package:myportofolio_mobile/screens/achievement_detail_screen.dart';

// Periode pengalaman; ended_at kosong berarti masih berjalan.
String formatPeriod(Experience experience) {
  final end = experience.endedAt;
  return '${formatDate(experience.startedAt)} – '
      '${end == null ? 'sekarang' : formatDate(end)}';
}

class ExperienceDetailScreen extends StatelessWidget {
  const ExperienceDetailScreen({required this.experience, super.key});

  final Experience experience;

  @override
  Widget build(BuildContext context) {
    final organization = experience.organization;
    final category = experience.categoryDisplay.isEmpty
        ? experience.category
        : experience.categoryDisplay;
    final thumbnail = experience.thumbnail ?? '';
    return Scaffold(
      appBar: AppBar(
        title: Text(experience.title),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(
            category,
            style: TextStyle(color: Theme.of(context).colorScheme.primary),
          ),
          Text(
            experience.title,
            style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          Text('Organisasi: ${organization.isEmpty ? '-' : organization}'),
          Text('Periode: ${formatPeriod(experience)}'),
          const SizedBox(height: 12),
          Text(experience.description),
          const SizedBox(height: 12),
          SelectableText('Thumbnail: ${thumbnail.isEmpty ? '-' : thumbnail}'),
        ],
      ),
    );
  }
}
