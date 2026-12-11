import 'package:material_ui/material_ui.dart';

class LandingPgButton extends StatelessWidget {
  final String title;
  final VoidCallback onPressed;
  final bool isPrimary;

  const LandingPgButton({
    super.key,
    required this.title,
    required this.onPressed,
    this.isPrimary = true,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 250,
      height: 50,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: isPrimary ? null : Colors.white,
          foregroundColor: isPrimary ? null : Colors.green,
          side: isPrimary
              ? null
              : BorderSide(color: Colors.green.shade200, width: 1),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        ),
        onPressed: onPressed,
        child: Text(title, style: const TextStyle(fontSize: 20)),
      ),
    );
  }
}
