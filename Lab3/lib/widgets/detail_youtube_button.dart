import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

class DetailYoutubeButton extends StatelessWidget {
  final String? youtube;

  const DetailYoutubeButton({super.key, required this.youtube});

  @override
  Widget build(BuildContext context) {
    if (youtube != null && youtube!.isNotEmpty) {
      return ElevatedButton.icon(
        onPressed: () async {
          final url = Uri.parse(youtube!);

          await launchUrl(url, mode: LaunchMode.externalApplication);
        },
        icon: const Icon(Icons.play_circle),
        label: const Text('Watch on YouTube'),
      );
    }

    return const Text(
      'No YouTube video available',
      style: TextStyle(fontSize: 14, fontStyle: FontStyle.italic),
    );
  }
}
