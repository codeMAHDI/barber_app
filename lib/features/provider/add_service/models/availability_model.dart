class TimeSlotModel {
  String from;
  String to;

  TimeSlotModel({required this.from, required this.to});

  Map<String, dynamic> toJson() {
    return {
      "from": from,
      "to": to,
    };
  }

  factory TimeSlotModel.fromJson(Map<String, dynamic> json) {
    return TimeSlotModel(
      from: json['from'] ?? "",
      to: json['to'] ?? "",
    );
  }
}

class AvailabilityModel {
  String date; // Format: "Oct 24"
  String availableSeats; 
  List<TimeSlotModel> slots;

  AvailabilityModel({
    required this.date, 
    required this.availableSeats, 
    required this.slots
  });

  Map<String, dynamic> toJson() {
    return {
      "date": date,
      "availableSeats": availableSeats,
      "slots": slots.map((e) => e.toJson()).toList(),
    };
  }

  factory AvailabilityModel.fromJson(Map<String, dynamic> json) {
    var slotList = json['slots'] as List? ?? [];
    return AvailabilityModel(
      date: json['date'] ?? "",
      availableSeats: json['availableSeats']?.toString() ?? "1",
      slots: slotList.map((e) => TimeSlotModel.fromJson(e)).toList(),
    );
  }
}
