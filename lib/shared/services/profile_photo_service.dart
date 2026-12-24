import 'dart:io';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/foundation.dart';

/// Saves the signed-in user's profile photo.
/// File: Storage users/{uid}/{fileName}. Link: Firestore users/{uid}.photoUrl
class ProfilePhotoService {
  final _storage = FirebaseStorage.instance;

  /// Uploads the photo, saves its link, then deletes the previous photo.
  /// Returns the new link. [savePhoto]
  Future<String> savePhoto(File image, {String? previousUrl}) async {
    final uid = FirebaseAuth.instance.currentUser!.uid;
    final fileName = 'avatar_${DateTime.now().millisecondsSinceEpoch}.jpg';

    final upload = await _storage
        .ref()
        .child('users')
        .child(uid)
        .child(fileName)
        .putFile(image);
    final url = await upload.ref.getDownloadURL();

    await FirebaseFirestore.instance.collection('users').doc(uid).set({
      'photoUrl': url,
    }, SetOptions(merge: true));

    // The new photo is already saved, so a failure here is not shown to the user
    if (previousUrl != null) {
      try {
        await _storage.refFromURL(previousUrl).delete();
      } catch (e) {
        debugPrint('Could not delete the previous profile photo: $e');
      }
    }

    return url;
  }
}
