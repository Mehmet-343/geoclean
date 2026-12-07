import 'dart:math';
import '1_report_model.dart';

class GeoFilterService {
  static const double _earthRadiusKm = 6371.0;

  /// İki koordinat arasındaki kuş uçuşu mesafeyi kilometre cinsinden hesaplar
  double calculateDistanceKm(
    double lat1,
    double lon1,
    double lat2,
    double lon2,
  ) {
    final dLat = _degToRad(lat2 - lat1);
    final dLon = _degToRad(lon2 - lon1);

    final a = sin(dLat / 2) * sin(dLat / 2) +
        cos(_degToRad(lat1)) *
            cos(_degToRad(lat2)) *
            sin(dLon / 2) *
            sin(dLon / 2);

    final c = 2 * atan2(sqrt(a), sqrt(1 - a));
    return _earthRadiusKm * c;
  }

  /// Kullanıcının etrafındaki aktif veya henüz arşivlenmemiş bildirimleri getirir
  List<PollutionReport> getNearbyReports({
    required List<PollutionReport> allReports,
    required double userLat,
    required double userLon,
    double radiusKm = 5.0,
  }) {
    return allReports.where((report) {
      if (report.isExpired || report.status == ReportStatus.archived) {
        return false;
      }
      final distance = calculateDistanceKm(
        userLat,
        userLon,
        report.latitude,
        report.longitude,
      );
      return distance <= radiusKm;
    }).toList();
  }

  double _degToRad(double deg) => deg * (pi / 180.0);
}