class TreatmentEntry {
  final dynamic treatment;
  final int maleCount;
  final int femaleCount;

  TreatmentEntry({
    required this.treatment,
    this.maleCount = 0,
    this.femaleCount = 0,
  });

  String get displayName => (treatment.name ?? 'Unnamed').length > 25
      ? '${treatment.name!.substring(0, 20)}...'
      : treatment.name ?? 'Unnamed';

  Map<String, dynamic> toJson() {
    return {
      "treatment": treatment?.id ?? treatment,
      "male": maleCount,
      "female": femaleCount,
    };
  }
}
