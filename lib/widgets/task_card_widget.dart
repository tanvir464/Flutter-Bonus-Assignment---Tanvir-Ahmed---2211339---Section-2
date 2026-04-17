import 'package:flutter/material.dart';

class TaskCardWidget extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData? icon;
  final VoidCallback? onTap;
  final VoidCallback? onDelete;

  const TaskCardWidget({
    super.key,
    required this.title,
    required this.subtitle,
    this.icon,
    this.onTap,
    this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    void handleTap() {
      print("The card was tapped for $title: $subtitle");
    }

    return Card(
      elevation: 1,
      child: ListTile(
        title: Text(title,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
        subtitle: Text(subtitle),
        leading: Icon(icon ?? Icons.task),
        trailing: onDelete != null
            ? IconButton(
                onPressed: onDelete,
                icon: const Icon(Icons.delete_outline),
                color: Colors.redAccent,
                tooltip: 'Delete task',
              )
            : IconButton(
                onPressed: onTap ?? handleTap,
                icon: const Icon(Icons.arrow_forward_ios),
              ),
      ),
    );
  }
}
