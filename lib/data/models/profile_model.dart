import 'package:hive/hive.dart';

part 'profile_model.g.dart';

@HiveType(typeId: 0)
class ProfileModel extends HiveObject {
  @HiveField(0)
  String? id;
  
  @HiveField(1)
  String name;
  
  @HiveField(2)
  String email;
  
  @HiveField(3)
  String? phone;
  
  @HiveField(4)
  String? address;
  
  @HiveField(5)
  List<Education> education;
  
  @HiveField(6)
  String? careerSummary;
  
  @HiveField(7)
  String? profileImagePath;
  
  @HiveField(8)
  DateTime? lastUpdated;

  ProfileModel({
    this.id,
    required this.name,
    required this.email,
    this.phone,
    this.address,
    List<Education>? education,
    this.careerSummary,
    this.profileImagePath,
    this.lastUpdated,
  }) : education = education ?? [];

  // Create a copyWith method to easily create a new instance with updated fields
  ProfileModel copyWith({
    String? id,
    String? name,
    String? email,
    String? phone,
    String? address,
    List<Education>? education,
    String? careerSummary,
    String? profileImagePath,
    DateTime? lastUpdated,
  }) {
    return ProfileModel(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      address: address ?? this.address,
      education: education ?? this.education,
      careerSummary: careerSummary ?? this.careerSummary,
      profileImagePath: profileImagePath ?? this.profileImagePath,
      lastUpdated: lastUpdated ?? this.lastUpdated,
    );
  }
}

@HiveType(typeId: 1)
class Education extends HiveObject {
  @HiveField(0)
  String id;
  
  @HiveField(1)
  String institution;
  
  @HiveField(2)
  String degree;
  
  @HiveField(3)
  String fieldOfStudy;
  
  @HiveField(4)
  DateTime startDate;
  
  @HiveField(5)
  DateTime? endDate;
  
  @HiveField(6)
  bool isCurrent;
  
  @HiveField(7)
  String? description;

  Education({
    required this.id,
    required this.institution,
    required this.degree,
    required this.fieldOfStudy,
    required this.startDate,
    this.endDate,
    this.isCurrent = false,
    this.description,
  });

  // Create a copyWith method for Education
  Education copyWith({
    String? id,
    String? institution,
    String? degree,
    String? fieldOfStudy,
    DateTime? startDate,
    DateTime? endDate,
    bool? isCurrent,
    String? description,
  }) {
    return Education(
      id: id ?? this.id,
      institution: institution ?? this.institution,
      degree: degree ?? this.degree,
      fieldOfStudy: fieldOfStudy ?? this.fieldOfStudy,
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
      isCurrent: isCurrent ?? this.isCurrent,
      description: description ?? this.description,
    );
  }
}
