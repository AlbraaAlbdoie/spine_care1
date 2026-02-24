class ScanModel {
  final int? id;
  final String userEmail;
  final String imagePath;
  final String className;
  final double confidence;
  final String date;

  ScanModel({
    this.id,
    required this.userEmail,
    required this.imagePath,
    required this.className,
    required this.confidence,
    required this.date,
  });

  // Convert a ScanModel into a Map. The keys must correspond to the names of the
  // columns in the database.
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'user_email': userEmail,
      'image_path': imagePath,
      'class_name': className,
      'confidence': confidence,
      'date': date,
    };
  }

  // Implement toString to make it easier to see information about
  // each scan when using the print statement.
  @override
  String toString() {
    return 'ScanModel{id: $id, userEmail: $userEmail, imagePath: $imagePath, className: $className, confidence: $confidence, date: $date}';
  }

  // Extract a ScanModel object from a Map object
  factory ScanModel.fromMap(Map<String, dynamic> map) {
    return ScanModel(
      id: map['id'],
      userEmail: map['user_email'],
      imagePath: map['image_path'],
      className: map['class_name'],
      confidence: map['confidence'],
      date: map['date'],
    );
  }
}
