import 'package:flutter/foundation.dart';

@immutable
class Person {
  final int id;
  final String? title;
  final String firstName;
  final String? middleName;
  final String lastName;
  final String gender;
  final String? dateOfBirth;
  final String? dateOfDeath;
  final String? placeOfBirth;
  final String? nationality;
  final String? state;
  final String? lga;
  final String? village;
  final String? homeAddress;
  final String? currentAddress;
  final String? occupation;
  final String? company;
  final String? phone;
  final String? email;
  final String? religion;
  final String? tribe;
  final String maritalStatus;
  final String? bloodGroup;
  final String? genotype;
  final String? biography;
  final String? passport;
  final int? fatherId;
  final int? motherId;
  final Person? father;
  final Person? mother;
  final int? createdBy;
  final String status;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  const Person({
    required this.id,
    this.title,
    required this.firstName,
    this.middleName,
    required this.lastName,
    required this.gender,
    this.dateOfBirth,
    this.dateOfDeath,
    this.placeOfBirth,
    this.nationality,
    this.state,
    this.lga,
    this.village,
    this.homeAddress,
    this.currentAddress,
    this.occupation,
    this.company,
    this.phone,
    this.email,
    this.religion,
    this.tribe,
    required this.maritalStatus,
    this.bloodGroup,
    this.genotype,
    this.biography,
    this.passport,
    this.fatherId,
    this.motherId,
    this.father,
    this.mother,
    this.createdBy,
    required this.status,
    this.createdAt,
    this.updatedAt,
  });

  /// Full display name including title if available.
  String get fullName {
    final parts = <String>[
      if (title != null && title!.trim().isNotEmpty) title!.trim(),
      firstName.trim(),
      if (middleName != null && middleName!.trim().isNotEmpty) middleName!.trim(),
      lastName.trim(),
    ];
    return parts.join(' ');
  }

  /// Short display name (First + Last).
  String get shortName => '$firstName $lastName'.trim();

  /// Initials for avatar fallback.
  String get initials {
    final f = firstName.isNotEmpty ? firstName[0].toUpperCase() : '';
    final l = lastName.isNotEmpty ? lastName[0].toUpperCase() : '';
    return '$f$l';
  }

  factory Person.fromJson(Map<String, dynamic> json) {
    int parseId(dynamic value) {
      if (value is int) return value;
      if (value is String) return int.tryParse(value) ?? 0;
      return 0;
    }

    int? parseNullableInt(dynamic value) {
      if (value == null) return null;
      if (value is int) return value;
      if (value is String) return int.tryParse(value);
      return null;
    }

    DateTime? parseNullableDate(dynamic value) {
      if (value == null) return null;
      if (value is String) return DateTime.tryParse(value);
      if (value is DateTime) return value;
      return null;
    }

    String? parseNullableString(dynamic value) {
      if (value == null) return null;
      final str = value.toString().trim();
      return str.isNotEmpty ? str : null;
    }

    return Person(
      id: parseId(json['id']),
      title: parseNullableString(json['title']),
      firstName: json['first_name']?.toString().trim() ?? '',
      middleName: parseNullableString(json['middle_name']),
      lastName: json['last_name']?.toString().trim() ?? '',
      gender: json['gender']?.toString().trim().toLowerCase() ?? 'other',
      dateOfBirth: parseNullableString(json['date_of_birth']),
      dateOfDeath: parseNullableString(json['date_of_death']),
      placeOfBirth: parseNullableString(json['place_of_birth']),
      nationality: parseNullableString(json['nationality']),
      state: parseNullableString(json['state']),
      lga: parseNullableString(json['lga']),
      village: parseNullableString(json['village']),
      homeAddress: parseNullableString(json['home_address']),
      currentAddress: parseNullableString(json['current_address']),
      occupation: parseNullableString(json['occupation']),
      company: parseNullableString(json['company']),
      phone: parseNullableString(json['phone']),
      email: parseNullableString(json['email']),
      religion: parseNullableString(json['religion']),
      tribe: parseNullableString(json['tribe']),
      maritalStatus: json['marital_status']?.toString().trim().toLowerCase() ?? 'single',
      bloodGroup: parseNullableString(json['blood_group']),
      genotype: parseNullableString(json['genotype']),
      biography: parseNullableString(json['biography']),
      passport: parseNullableString(json['passport']),
      fatherId: parseNullableInt(json['father_id']),
      motherId: parseNullableInt(json['mother_id']),
      father: json['father'] is Map<String, dynamic>
          ? Person.fromJson(json['father'] as Map<String, dynamic>)
          : null,
      mother: json['mother'] is Map<String, dynamic>
          ? Person.fromJson(json['mother'] as Map<String, dynamic>)
          : null,
      createdBy: parseNullableInt(json['created_by']),
      status: json['status']?.toString().trim().toLowerCase() ?? 'alive',
      createdAt: parseNullableDate(json['created_at']),
      updatedAt: parseNullableDate(json['updated_at']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      if (title != null) 'title': title,
      'first_name': firstName,
      if (middleName != null) 'middle_name': middleName,
      'last_name': lastName,
      'gender': gender,
      if (dateOfBirth != null) 'date_of_birth': dateOfBirth,
      if (dateOfDeath != null) 'date_of_death': dateOfDeath,
      if (placeOfBirth != null) 'place_of_birth': placeOfBirth,
      if (nationality != null) 'nationality': nationality,
      if (state != null) 'state': state,
      if (lga != null) 'lga': lga,
      if (village != null) 'village': village,
      if (homeAddress != null) 'home_address': homeAddress,
      if (currentAddress != null) 'current_address': currentAddress,
      if (occupation != null) 'occupation': occupation,
      if (company != null) 'company': company,
      if (phone != null) 'phone': phone,
      if (email != null) 'email': email,
      if (religion != null) 'religion': religion,
      if (tribe != null) 'tribe': tribe,
      'marital_status': maritalStatus,
      if (bloodGroup != null) 'blood_group': bloodGroup,
      if (genotype != null) 'genotype': genotype,
      if (biography != null) 'biography': biography,
      if (passport != null) 'passport': passport,
      if (fatherId != null) 'father_id': fatherId,
      if (motherId != null) 'mother_id': motherId,
      if (createdBy != null) 'created_by': createdBy,
      'status': status,
      if (createdAt != null) 'created_at': createdAt?.toIso8601String(),
      if (updatedAt != null) 'updated_at': updatedAt?.toIso8601String(),
    };
  }

  /// Builds the request body for POST / PUT operations.
  Map<String, dynamic> toRequestBody() {
    return {
      if (title != null && title!.trim().isNotEmpty) 'title': title!.trim(),
      'first_name': firstName.trim(),
      if (middleName != null && middleName!.trim().isNotEmpty) 'middle_name': middleName!.trim(),
      'last_name': lastName.trim(),
      'gender': gender.trim().toLowerCase(),
      if (dateOfBirth != null && dateOfBirth!.trim().isNotEmpty) 'date_of_birth': dateOfBirth!.trim(),
      if (dateOfDeath != null && dateOfDeath!.trim().isNotEmpty) 'date_of_death': dateOfDeath!.trim(),
      if (placeOfBirth != null && placeOfBirth!.trim().isNotEmpty) 'place_of_birth': placeOfBirth!.trim(),
      if (nationality != null && nationality!.trim().isNotEmpty) 'nationality': nationality!.trim(),
      if (state != null && state!.trim().isNotEmpty) 'state': state!.trim(),
      if (lga != null && lga!.trim().isNotEmpty) 'lga': lga!.trim(),
      if (village != null && village!.trim().isNotEmpty) 'village': village!.trim(),
      if (homeAddress != null && homeAddress!.trim().isNotEmpty) 'home_address': homeAddress!.trim(),
      if (currentAddress != null && currentAddress!.trim().isNotEmpty) 'current_address': currentAddress!.trim(),
      if (occupation != null && occupation!.trim().isNotEmpty) 'occupation': occupation!.trim(),
      if (company != null && company!.trim().isNotEmpty) 'company': company!.trim(),
      if (phone != null && phone!.trim().isNotEmpty) 'phone': phone!.trim(),
      if (email != null && email!.trim().isNotEmpty) 'email': email!.trim().toLowerCase(),
      if (religion != null && religion!.trim().isNotEmpty) 'religion': religion!.trim(),
      if (tribe != null && tribe!.trim().isNotEmpty) 'tribe': tribe!.trim(),
      'marital_status': maritalStatus.trim().toLowerCase(),
      if (bloodGroup != null && bloodGroup!.trim().isNotEmpty) 'blood_group': bloodGroup!.trim(),
      if (genotype != null && genotype!.trim().isNotEmpty) 'genotype': genotype!.trim(),
      if (biography != null && biography!.trim().isNotEmpty) 'biography': biography!.trim(),
      if (passport != null && passport!.trim().isNotEmpty) 'passport': passport!.trim(),
      if (fatherId != null) 'father_id': fatherId,
      if (motherId != null) 'mother_id': motherId,
      'status': status.trim().toLowerCase(),
    };
  }

  Person copyWith({
    int? id,
    String? title,
    String? firstName,
    String? middleName,
    String? lastName,
    String? gender,
    String? dateOfBirth,
    String? dateOfDeath,
    String? placeOfBirth,
    String? nationality,
    String? state,
    String? lga,
    String? village,
    String? homeAddress,
    String? currentAddress,
    String? occupation,
    String? company,
    String? phone,
    String? email,
    String? religion,
    String? tribe,
    String? maritalStatus,
    String? bloodGroup,
    String? genotype,
    String? biography,
    String? passport,
    int? fatherId,
    int? motherId,
    Person? father,
    Person? mother,
    int? createdBy,
    String? status,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Person(
      id: id ?? this.id,
      title: title ?? this.title,
      firstName: firstName ?? this.firstName,
      middleName: middleName ?? this.middleName,
      lastName: lastName ?? this.lastName,
      gender: gender ?? this.gender,
      dateOfBirth: dateOfBirth ?? this.dateOfBirth,
      dateOfDeath: dateOfDeath ?? this.dateOfDeath,
      placeOfBirth: placeOfBirth ?? this.placeOfBirth,
      nationality: nationality ?? this.nationality,
      state: state ?? this.state,
      lga: lga ?? this.lga,
      village: village ?? this.village,
      homeAddress: homeAddress ?? this.homeAddress,
      currentAddress: currentAddress ?? this.currentAddress,
      occupation: occupation ?? this.occupation,
      company: company ?? this.company,
      phone: phone ?? this.phone,
      email: email ?? this.email,
      religion: religion ?? this.religion,
      tribe: tribe ?? this.tribe,
      maritalStatus: maritalStatus ?? this.maritalStatus,
      bloodGroup: bloodGroup ?? this.bloodGroup,
      genotype: genotype ?? this.genotype,
      biography: biography ?? this.biography,
      passport: passport ?? this.passport,
      fatherId: fatherId ?? this.fatherId,
      motherId: motherId ?? this.motherId,
      father: father ?? this.father,
      mother: mother ?? this.mother,
      createdBy: createdBy ?? this.createdBy,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Person &&
          runtimeType == other.runtimeType &&
          id == other.id &&
          firstName == other.firstName &&
          lastName == other.lastName &&
          gender == other.gender &&
          phone == other.phone &&
          email == other.email &&
          status == other.status;

  @override
  int get hashCode =>
      id.hashCode ^
      firstName.hashCode ^
      lastName.hashCode ^
      gender.hashCode ^
      (phone?.hashCode ?? 0) ^
      (email?.hashCode ?? 0) ^
      status.hashCode;
}
