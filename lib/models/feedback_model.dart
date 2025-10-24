class FeedbackModel {
  final String nama;
  final String komentar;
  final int rating;
  final DateTime tanggal;

  FeedbackModel({
    required this.nama,
    required this.komentar,
    required this.rating,
    required this.tanggal,
  });

  String get ratingText {
    switch (rating) {
      case 1:
        return 'Sangat Buruk';
      case 2:
        return 'Buruk';
      case 3:
        return 'Cukup';
      case 4:
        return 'Baik';
      case 5:
        return 'Sangat Baik';
      default:
        return 'Tidak Ada Rating';
    }
  }

  String get ratingEmoji {
    switch (rating) {
      case 1:
        return '😢';
      case 2:
        return '😕';
      case 3:
        return '😐';
      case 4:
        return '😊';
      case 5:
        return '😍';
      default:
        return '❓';
    }
  }
}