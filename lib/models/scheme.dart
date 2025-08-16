class Scheme {
  final String id;
  final String nameEnglish;
  final String nameTelugu;
  final String descriptionEnglish;
  final String descriptionTelugu;
  final String eligibilityEnglish;
  final String eligibilityTelugu;
  final String benefitsEnglish;
  final String benefitsTelugu;
  final String applicationProcessEnglish;
  final String applicationProcessTelugu;
  final String documentsRequiredEnglish;
  final String documentsRequiredTelugu;
  final String contactInfoEnglish;
  final String contactInfoTelugu;
  final String category;
  final String officialWebsite;
  final bool isActive;

  Scheme({
    required this.id,
    required this.nameEnglish,
    required this.nameTelugu,
    required this.descriptionEnglish,
    required this.descriptionTelugu,
    required this.eligibilityEnglish,
    required this.eligibilityTelugu,
    required this.benefitsEnglish,
    required this.benefitsTelugu,
    required this.applicationProcessEnglish,
    required this.applicationProcessTelugu,
    required this.documentsRequiredEnglish,
    required this.documentsRequiredTelugu,
    required this.contactInfoEnglish,
    required this.contactInfoTelugu,
    required this.category,
    required this.officialWebsite,
    this.isActive = true,
  });

  factory Scheme.fromMap(Map<String, dynamic> map, String id) {
    return Scheme(
      id: id,
      nameEnglish: map['nameEnglish'] ?? '',
      nameTelugu: map['nameTelugu'] ?? '',
      descriptionEnglish: map['descriptionEnglish'] ?? '',
      descriptionTelugu: map['descriptionTelugu'] ?? '',
      eligibilityEnglish: map['eligibilityEnglish'] ?? '',
      eligibilityTelugu: map['eligibilityTelugu'] ?? '',
      benefitsEnglish: map['benefitsEnglish'] ?? '',
      benefitsTelugu: map['benefitsTelugu'] ?? '',
      applicationProcessEnglish: map['applicationProcessEnglish'] ?? '',
      applicationProcessTelugu: map['applicationProcessTelugu'] ?? '',
      documentsRequiredEnglish: map['documentsRequiredEnglish'] ?? '',
      documentsRequiredTelugu: map['documentsRequiredTelugu'] ?? '',
      contactInfoEnglish: map['contactInfoEnglish'] ?? '',
      contactInfoTelugu: map['contactInfoTelugu'] ?? '',
      category: map['category'] ?? '',
      officialWebsite: map['officialWebsite'] ?? '',
      isActive: map['isActive'] ?? true,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'nameEnglish': nameEnglish,
      'nameTelugu': nameTelugu,
      'descriptionEnglish': descriptionEnglish,
      'descriptionTelugu': descriptionTelugu,
      'eligibilityEnglish': eligibilityEnglish,
      'eligibilityTelugu': eligibilityTelugu,
      'benefitsEnglish': benefitsEnglish,
      'benefitsTelugu': benefitsTelugu,
      'applicationProcessEnglish': applicationProcessEnglish,
      'applicationProcessTelugu': applicationProcessTelugu,
      'documentsRequiredEnglish': documentsRequiredEnglish,
      'documentsRequiredTelugu': documentsRequiredTelugu,
      'contactInfoEnglish': contactInfoEnglish,
      'contactInfoTelugu': contactInfoTelugu,
      'category': category,
      'officialWebsite': officialWebsite,
      'isActive': isActive,
    };
  }

  String getName(bool isEnglish) => isEnglish ? nameEnglish : nameTelugu;
  String getDescription(bool isEnglish) =>
      isEnglish ? descriptionEnglish : descriptionTelugu;
  String getEligibility(bool isEnglish) =>
      isEnglish ? eligibilityEnglish : eligibilityTelugu;
  String getBenefits(bool isEnglish) =>
      isEnglish ? benefitsEnglish : benefitsTelugu;
  String getApplicationProcess(bool isEnglish) =>
      isEnglish ? applicationProcessEnglish : applicationProcessTelugu;
  String getDocumentsRequired(bool isEnglish) =>
      isEnglish ? documentsRequiredEnglish : documentsRequiredTelugu;
  String getContactInfo(bool isEnglish) =>
      isEnglish ? contactInfoEnglish : contactInfoTelugu;
}
