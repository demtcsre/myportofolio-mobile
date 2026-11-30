import 'package:material_ui/material_ui.dart';
import 'package:myportofolio_mobile/models/achievement.dart';

// Format tanggal sama dengan DateField Django (YYYY-MM-DD).
String formatDate(DateTime date) => date.toIso8601String().substring(0, 10);

class AchievementDetailScreen extends StatelessWidget {
  const AchievementDetailScreen({required this.achievement, super.key});

  final Achievement achievement;

  @override
  Widget build(BuildContext context) {
    final organizer = achievement.organizer;
    final certificate = achievement.certificate ?? '';
    return Scaffold(
      appBar: AppBar(
        title: Text(achievement.title),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(
            achievement.title,
            style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          Text('Penyelenggara: ${organizer.isEmpty ? '-' : organizer}'),
          Text('Tanggal Diraih: ${formatDate(achievement.awardedAt)}'),
          const SizedBox(height: 12),
          SelectableText(
            'Sertifikat: ${certificate.isEmpty ? '-' : certificate}',
          ),
        ],
      ),
    );
  }
}
