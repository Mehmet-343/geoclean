import '1_report_model.dart';

class MapMarkerConfig {
  final String reportId;
  final double lat;
  final double lng;
  final String hexColor;
  final String badgeLabel;

  MapMarkerConfig({
    required this.reportId,
    required this.lat,
    required this.lng,
    required this.hexColor,
    required this.badgeLabel,
  });

  factory MapMarkerConfig.fromReport(PollutionReport report) {
    final isCleaned = report.status == ReportStatus.cleaned;
    return MapMarkerConfig(
      reportId: report.id,
      lat: report.latitude,
      lng: report.longitude,
      hexColor: isCleaned ? '#2ECC71' : '#E74C3C', // Temiz: Yeşil, Aktif: Kırmızı
      badgeLabel: isCleaned ? 'Temizlendi (Doğrulandı)' : 'Kirlilik Bildirimi',
    );
  }
}