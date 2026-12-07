enum ReportStatus {
  active,    // Aktif kirlilik bildirimi
  cleaned,   // Temizlendi ve doğrulandı (7 gün haritada kalır)
  archived,  // 7 gün doldu, haritadan gizlendi
}

class PollutionReport {
  final String id;
  final double latitude;
  final double longitude;
  final String description;
  final String beforeImageUrl;
  final String? afterImageUrl;
  final ReportStatus status;
  final DateTime createdAt;
  final DateTime? cleanedAt;

  PollutionReport({
    required this.id,
    required this.latitude,
    required this.longitude,
    required this.description,
    required this.beforeImageUrl,
    this.afterImageUrl,
    this.status = ReportStatus.active,
    required this.createdAt,
    this.cleanedAt,
  });

  /// 7 günlük görünürlük süresinin dolup dolmadığını kontrol eder
  bool get isExpired {
    if (status != ReportStatus.cleaned || cleanedAt == null) return false;
    return DateTime.now().difference(cleanedAt!).inDays >= 7;
  }

  Map<String, dynamic> toMap() {
    return {
      'latitude': latitude,
      'longitude': longitude,
      'description': description,
      'beforeImageUrl': beforeImageUrl,
      'afterImageUrl': afterImageUrl,
      'status': status.name,
      'createdAt': createdAt.toIso8601String(),
      'cleanedAt': cleanedAt?.toIso8601String(),
    };
  }
}