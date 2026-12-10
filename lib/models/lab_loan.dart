class LabLoan {
  final int id;
  final String equipmentName;
  final String borrowerName;
  final String notes;
  final bool isReturned;
  final double latitude;
  final double longitude;

  LabLoan({
    required this.id,
    required this.equipmentName,
    required this.borrowerName,
    this.notes = '',
    required this.isReturned,
    required this.latitude,
    required this.longitude,
  });

  factory LabLoan.fromJson(Map<String, dynamic> json) {
    final int parsedId = json['id'] is int
        ? json['id']
        : int.tryParse(json['id']?.toString() ?? '0') ?? 0;
    final int userId = json['userId'] is int
        ? json['userId']
        : int.tryParse(json['userId']?.toString() ?? '1') ?? 1;

    return LabLoan(
      id: parsedId,
      equipmentName: json['equipmentName'] ?? json['title'] ?? 'Unknown Equipment',
      borrowerName: json['borrowerName'] ?? 'Mahasiswa Lab $userId',
      notes: json['notes'] ?? '',
      isReturned: json['isReturned'] ?? false,
      latitude: (json['latitude'] as num?)?.toDouble() ?? 0.0,
      longitude: (json['longitude'] as num?)?.toDouble() ?? 0.0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': equipmentName,
      'equipmentName': equipmentName,
      'borrowerName': borrowerName,
      'notes': notes,
      'isReturned': isReturned,
      'latitude': latitude,
      'longitude': longitude,
      'userId': 1,
    };
  }

  LabLoan copyWith({
    int? id,
    String? equipmentName,
    String? borrowerName,
    String? notes,
    bool? isReturned,
    double? latitude,
    double? longitude,
  }) {
    return LabLoan(
      id: id ?? this.id,
      equipmentName: equipmentName ?? this.equipmentName,
      borrowerName: borrowerName ?? this.borrowerName,
      notes: notes ?? this.notes,
      isReturned: isReturned ?? this.isReturned,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
    );
  }
}

