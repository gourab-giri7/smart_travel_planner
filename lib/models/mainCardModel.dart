class CardModel {
  final String placeName;
  final String city;
  final String country;
  final String temperature;
  final String weatherType;
  final String placeImage;
  final String desc;
  final String date;

  CardModel({
    required this.placeName,
    required this.city,
    required this.country,
    required this.temperature,
    required this.weatherType,
    required this.placeImage,
    required this.desc,
    this.date = '',
  });

  Map<String, dynamic> toJson() {
    return {
      'placeName': placeName,
      'city': city,
      'country': country,
      'temperature': temperature,
      'weatherType': weatherType,
      'placeImage': placeImage,
      'desc': desc,
      'date':date,
    };
  }

  factory CardModel.fromJson(Map<String, dynamic> json) {
    return CardModel(
      placeName: json['placeName'] ?? '',
      city: json['city'] ?? '',
      country: json['country'] ?? '',
      temperature: (json['temperature'] ?? ''),
      weatherType: json['weatherType'] ?? '',
      placeImage: json['placeImage'] ?? '',
      desc: json['desc'] ?? '',
      date: json['date'] ?? '',
    );
  }
}
