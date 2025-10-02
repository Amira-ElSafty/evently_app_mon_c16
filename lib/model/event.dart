class Event {
  // data class
  //todo: collectionName
  static const String collectionName = 'Events';

  //todo: attributes
  String id;

  String title;

  String description;

  String eventImage;

  String eventName;

  DateTime eventDateTime;

  String eventTime;

  bool isFavorite;

  //todo: constructor
  Event(
      {this.id = '',
      required this.title,
      required this.description,
      required this.eventImage,
      required this.eventName,
      required this.eventDateTime,
      required this.eventTime,
      this.isFavorite = false});

  //todo: json => object
  Event.fromFireStore(Map<String, dynamic> data)
      : this(
            id: data['id'] as String,
            title: data['title'] as String,
            description: data['description'] as String,
            eventName: data['event_name'],
            eventImage: data['event_image'],
            eventDateTime:
                DateTime.fromMillisecondsSinceEpoch(data['event_date_time']),
            eventTime: data['event_time'],
            isFavorite: data['is_favorite'] as bool);

  //todo: object => json
  Map<String, dynamic> toFireStore() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'event_image': eventImage,
      'event_name': eventName,
      'event_date_time': eventDateTime.millisecondsSinceEpoch,
      'event_time': eventTime,
      'is_favorite': isFavorite,
    };
  }
}
