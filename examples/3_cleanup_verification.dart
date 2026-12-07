import '1_report_model.dart';

class CleanupWorkflowService {
  /// Temizlenen alanın doğrulama görselini işleyip kaydı 'cleaned' durumuna geçirir
  PollutionReport verifyCleanup({
    required PollutionReport currentReport,
    required String uploadedAfterImageUrl,
  }) {
    if (uploadedAfterImageUrl.trim().isEmpty) {
      throw ArgumentError('Doğrulama için temizlik sonrası fotoğrafı zorunludur.');
    }

    return PollutionReport(
      id: currentReport.id,
      latitude: currentReport.latitude,
      longitude: currentReport.longitude,
      description: currentReport.description,
      beforeImageUrl: currentReport.beforeImageUrl,
      afterImageUrl: uploadedAfterImageUrl,
      status: ReportStatus.cleaned,
      createdAt: currentReport.createdAt,
      cleanedAt: DateTime.now(),
    );
  }

  /// Haritada gösterilecek güncel kayıtları süresine göre ayıklar
  List<PollutionReport> syncMapVisibility(List<PollutionReport> reports) {
    return reports.map((report) {
      if (report.isExpired) {
        return PollutionReport(
          id: report.id,
          latitude: report.latitude,
          longitude: report.longitude,
          description: report.description,
          beforeImageUrl: report.beforeImageUrl,
          afterImageUrl: report.afterImageUrl,
          status: ReportStatus.archived,
          createdAt: report.createdAt,
          cleanedAt: report.cleanedAt,
        );
      }
      return report;
    }).where((r) => r.status != ReportStatus.archived).toList();
  }
}