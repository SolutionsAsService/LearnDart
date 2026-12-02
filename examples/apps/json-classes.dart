import 'dart:convert';

class Book {
  final String title;
  final int year;
  final List<String> authors;

  Book({required this.title, required this.year, required this.authors});

  factory Book.fromJson(Map<String, dynamic> json) {
    return Book(
      title: json['title'] as String,
      year: json['year'] as int,
      authors: (json['authors'] as List).cast<String>(),
    );
  }

  // jsonEncode calls toJson() on objects it does not know.
  Map<String, dynamic> toJson() =>
      {'title': title, 'year': year, 'authors': authors};

  @override
  String toString() => '$title ($year) by ${authors.join(' & ')}';
}

void main() {
  final books = [
    Book(title: 'Dart in Practice', year: 2020, authors: ['Ada', 'Grace']),
    Book(title: 'Streams', year: 2022, authors: ['Linus']),
  ];

  final text = jsonEncode(books);
  print(text);

  final decoded = (jsonDecode(text) as List)
      .map((e) => Book.fromJson(e as Map<String, dynamic>))
      .toList();
  for (final b in decoded) {
    print(b);
  }

  // Wrong shape: the cast fails loudly instead of producing a bad object.
  try {
    Book.fromJson(jsonDecode('{"title": "X", "year": "2020", "authors": []}')
        as Map<String, dynamic>);
  } on TypeError {
    print('year was a string: TypeError');
  }

  // Missing key: null is not a String.
  try {
    Book.fromJson({'year': 1, 'authors': <String>[]});
  } on TypeError {
    print('title missing: TypeError');
  }
}
