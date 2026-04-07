class Device {
  final String id;
  final String name;
  final bool isOnline;
  final double kwReading;

  Device({
    required this.id,
    required this.name,
    required this.isOnline,
    required this.kwReading,
  });

  Device copyWith ({
   String? id,
   String? name,
   bool? isOnline,
   double? kwReading,
}) {
    return Device (
      id: id ?? this.id,
      name: name ?? this.name,
      isOnline: isOnline ?? this.isOnline,
      kwReading: kwReading ?? this.kwReading,
    );
  }

  // this will store device to json string
  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'isOnline': isOnline,
    'kwReading': kwReading,
  };

  factory Device.fromJson(Map<String, dynamic> json) => Device (
    id: json['id'],
    name: json['name'],
    isOnline: json['isOnline'],
    kwReading: json['kwReading']
  );
}
