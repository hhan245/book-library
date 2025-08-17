class Book {
  final int id;
  final String title;
  final String author;
  final String genre;
  final String status;
  final int rating;
  final int progress;
  final String bookCover;
  final String userFeeling;

  Book({
    required this.id,
    required this.title,
    required this.author,
    required this.genre,
    required this.status,
    required this.rating,
    required this.progress,
    required this.bookCover,
    required this.userFeeling,
  });

  factory Book.fromJson(Map<String, dynamic> json) {
    return Book(
      id: json['id'],
      title: json['attributes']['title'],
      author: json['attributes']['author'],
      genre: json['attributes']['genre'],
      status: json['attributes']['statusofUser'],
      rating: json['attributes']['rating'],
      progress: json['attributes']['progress'],
      bookCover: json['attributes']['bookCover']['url'],
      userFeeling: json['attributes']['userFeeling'],
    );
  }
}
