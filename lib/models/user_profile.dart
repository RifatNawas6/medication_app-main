class UserProfile {
  final String name;
  final String? relationship;
  final String? age;
  final String? emergencyContact;
  final String? medicalConditions;
  final String? imagePath;
  final String? profileType;

  UserProfile({
    required this.name,
    this.relationship,
    this.age,
    this.emergencyContact,
    this.medicalConditions,
    this.imagePath,
    this.profileType,
  });

  UserProfile copyWith({
    String? name,
    String? relationship,
    String? age,
    String? emergencyContact,
    String? medicalConditions,
    String? imagePath,
    String? profileType,
  }) {
    return UserProfile(
      name: name ?? this.name,
      relationship: relationship ?? this.relationship,
      age: age ?? this.age,
      emergencyContact: emergencyContact ?? this.emergencyContact,
      medicalConditions: medicalConditions ?? this.medicalConditions,
      imagePath: imagePath ?? this.imagePath,
      profileType: profileType ?? this.profileType,
    );
  }

  Map<String, dynamic> toMap() => {
        "name": name,
        "relationship": relationship,
        "age": age,
        "emergencyContact": emergencyContact,
        "medicalConditions": medicalConditions,
        "imagePath": imagePath,
        "profileType": profileType,
      };

  factory UserProfile.fromMap(Map<String, dynamic> map) => UserProfile(
        name: map["name"],
        relationship: map["relationship"],
        age: map["age"],
        emergencyContact: map["emergencyContact"],
        medicalConditions: map["medicalConditions"],
        imagePath: map["imagePath"],
        profileType: map["profileType"],
      );
}
