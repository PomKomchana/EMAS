import 'dart:io';
import 'package:flutter/material.dart';

/// Round profile photo. Shows [file] while a new photo is being saved, then
/// [photoUrl]. Shows a person icon when there is no photo or it cannot load. [UserAvatar]
class UserAvatar extends StatelessWidget {
  const UserAvatar({
    super.key,
    required this.radius,
    required this.backgroundColor,
    this.photoUrl,
    this.file,
  });

  final double radius;
  final Color backgroundColor;
  final String? photoUrl;
  final File? file;

  @override
  Widget build(BuildContext context) {
    final size = radius * 2;
    final icon = Icon(Icons.person, color: Colors.white, size: radius * 1.08);

    Widget content = icon;
    if (file != null) {
      content = Image.file(file!, width: size, height: size, fit: BoxFit.cover);
    } else if (photoUrl != null) {
      content = Image.network(
        photoUrl!,
        width: size,
        height: size,
        fit: BoxFit.cover,
        loadingBuilder: (_, child, progress) => progress == null ? child : icon,
        errorBuilder: (_, _, _) => icon,
      );
    }

    return CircleAvatar(
      radius: radius,
      backgroundColor: backgroundColor,
      child: ClipOval(child: content),
    );
  }
}
