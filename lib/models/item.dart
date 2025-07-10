// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

class Item {
  int id;
  String img;
  bool isLiked;
  int price;
  Itemtype itemtype;
  String humidity;
  String height;
  String diameter;
  String sunlight;
  String title;
  String descritption;
  String rating;
  String reviewsCount;
  String currency;
  Item({
    required this.id,
    required this.img,
    required this.isLiked,
    required this.price,
    required this.humidity,
    required this.height,
    required this.diameter,
    required this.sunlight,
    required this.title,
    required this.descritption,
    required this.rating,
    required this.reviewsCount,
    required this.currency,
    this.itemtype = Itemtype.all,
  });

  Item copyWith({
    int? id,
    String? img,
    bool? isLiked,
    int? price,
    String? humidity,
    String? height,
    String? diameter,
    String? sunlight,
    String? title,
    String? descritption,
    String? rating,
    String? reviewsCount,
    String? currency,
  }) {
    return Item(
      id: id ?? this.id,
      img: img ?? this.img,
      isLiked: isLiked ?? this.isLiked,
      price: price ?? this.price,
      humidity: humidity ?? this.humidity,
      height: height ?? this.height,
      diameter: diameter ?? this.diameter,
      sunlight: sunlight ?? this.sunlight,
      title: title ?? this.title,
      descritption: descritption ?? this.descritption,
      rating: rating ?? this.rating,
      reviewsCount: reviewsCount ?? this.reviewsCount,
      currency: currency ?? this.currency,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'img': img,
      'isLiked': isLiked,
      'price': price,
      'humidity': humidity,
      'height': height,
      'diameter': diameter,
      'sunlight': sunlight,
      'title': title,
      'descritption': descritption,
      'rating': rating,
      'reviewsCount': reviewsCount,
      'currency': currency,
    };
  }

  factory Item.fromMap(Map<String, dynamic> map) {
    return Item(
      id: map['id'] as int,
      img: map['img'] as String,
      isLiked: map['isLiked'] as bool,
      price: map['price'] as int,
      humidity: map['humidity'] as String,
      height: map['height'] as String,
      diameter: map['diameter'] as String,
      sunlight: map['sunlight'] as String,
      title: map['title'] as String,
      descritption: map['descritption'] as String,
      rating: map['rating'] as String,
      reviewsCount: map['reviewsCount'] as String,
      currency: map['currency'] as String,
    );
  }

  String toJson() => json.encode(toMap());

  factory Item.fromJson(String source) =>
      Item.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() {
    return 'Item(id: $id, img: $img, isLiked: $isLiked, price: $price, humidity: $humidity, height: $height, diameter: $diameter, sunlight: $sunlight, title: $title, descritption: $descritption, rating: $rating, reviewsCount: $reviewsCount, currency: $currency)';
  }

  @override
  bool operator ==(covariant Item other) {
    if (identical(this, other)) return true;

    return other.id == id &&
        other.img == img &&
        other.isLiked == isLiked &&
        other.price == price &&
        other.humidity == humidity &&
        other.height == height &&
        other.diameter == diameter &&
        other.sunlight == sunlight &&
        other.title == title &&
        other.descritption == descritption &&
        other.rating == rating &&
        other.reviewsCount == reviewsCount &&
        other.currency == currency;
  }

  @override
  int get hashCode {
    return id.hashCode ^
        img.hashCode ^
        isLiked.hashCode ^
        price.hashCode ^
        humidity.hashCode ^
        height.hashCode ^
        diameter.hashCode ^
        sunlight.hashCode ^
        title.hashCode ^
        descritption.hashCode ^
        rating.hashCode ^
        reviewsCount.hashCode ^
        currency.hashCode;
  }
}

enum Itemtype { all, indoor, outdoor, popular }
