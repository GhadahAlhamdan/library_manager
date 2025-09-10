import 'package:library_management/LibraryItem.dart';

class Book extends LibraryItem {
  String author;

  Book(super.title, super.year, this.author);

  @override
  void display() {
    print("Book Title: $title, \nYear: $year, \nAuthor: $author");
  }
}
