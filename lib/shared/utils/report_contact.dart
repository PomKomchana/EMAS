import 'package:cloud_firestore/cloud_firestore.dart';

/// Reporter name and phone, kept apart from the report so that only the
/// reporter and admins can read them. Path: reports/{reportId}/private/contact
DocumentReference<Map<String, dynamic>> reportContactRef(String reportId) {
  return FirebaseFirestore.instance
      .collection('reports')
      .doc(reportId)
      .collection('private')
      .doc('contact');
}

/// Loads the reporter's name and phone. Falls back to the fields on the report
/// itself, where older reports kept them. [loadReportContact]
Future<({String username, String phone})> loadReportContact(
  String reportId,
  Map<String, dynamic> report,
) async {
  final contact = (await reportContactRef(reportId).get()).data();

  return (
    username: '${contact?['username'] ?? report['username'] ?? '-'}',
    phone: '${contact?['phone'] ?? report['phone'] ?? '-'}',
  );
}
