class Event {
  final int? id;
  final String title;
  final String tag;
  final String date;
  final String time;
  final String location;
  final String phone;
  final String price;
  final String description;
  final String primaryActionLabel;
  final String secondaryActionLabel;

  const Event({
    this.id,
    required this.title,
    required this.tag,
    required this.date,
    required this.time,
    required this.location,
    required this.phone,
    required this.price,
    required this.description,
    required this.primaryActionLabel,
    required this.secondaryActionLabel,
  });

  factory Event.fromJson(Map<String, dynamic> json) {
    return Event(
      id: json['id'] as int?,
      title: json['title'] as String,
      tag: json['tag'] as String,
      date: json['date'] as String,
      time: json['time'] as String,
      location: json['location'] as String,
      phone: json['phone'] as String,
      price: json['price'] as String,
      description: json['description'] as String,
      primaryActionLabel: json['primary_action_label'] as String,
      secondaryActionLabel: json['secondary_action_label'] as String,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'tag': tag,
        'date': date,
        'time': time,
        'location': location,
        'phone': phone,
        'price': price,
        'description': description,
        'primary_action_label': primaryActionLabel,
        'secondary_action_label': secondaryActionLabel,
      };
}
