class UserModel {
  final String uid;
  final String name;
  final String role; // "patient" veya "caregiver"
  final String? caregiverId;

  UserModel({
    required this.uid,
    required this.name,
    required this.role,
    this.caregiverId,
  });

  // Firebase'den gelen veriyi (JSON) Dart nesnesine çevirmek için
  factory UserModel.fromMap(Map<String, dynamic> data, String documentId) {
    return UserModel(
      uid: documentId,
      name: data['name'] ?? '',
      role: data['role'] ?? 'patient',
      caregiverId: data['caregiverId'],
    );
  }
}