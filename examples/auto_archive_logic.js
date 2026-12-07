// 7 günlük otomatik arşivleme mantığı (Temsili Örnek)
const SEVEN_DAYS_MS = 7 * 24 * 60 * 60 * 1000;

function shouldArchiveReport(report, currentTime = Date.now()) {
  if (report.status !== "cleaned" || !report.cleanedAt) {
    return false;
  }
  const elapsed = currentTime - new Date(report.cleanedAt).getTime();
  return elapsed >= SEVEN_DAYS_MS;
}

function filterActiveMapReports(reports) {
  return reports.filter((report) => !shouldArchiveReport(report));
}