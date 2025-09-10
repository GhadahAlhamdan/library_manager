import 'dart:io';
import 'dart:async';
import 'package:library_management/Book.dart';
import 'package:library_management/Magazine.dart';

Future<String> asyncInput(String prompt) async {
  stdout.write(prompt);
  return stdin.readLineSync() ?? "";
}

Future<int> asyncIntInput(String prompt) async {
  while (true) {
    String input = await asyncInput(prompt);
    int? number = int.tryParse(input);
    if (number != null) {
      return number;
    } else {
      print("Invalid input. Please enter a valid number.");
    }
  }
}

Future<void> main() async {
  List<Book> books = [];
  List<Magazine> magazines = [];

  //Books
  int book =
      int.tryParse(
        await asyncInput("How many books would you like to add? "),
      ) ??
      0;
  for (int i = 1; i <= book; i++) {
    print(" ");

    print("\nEnter details for book #$i:");
    String title = await asyncInput("Title: ");
    String author = await asyncInput("Author: ");
    int year = await asyncIntInput("Year: ");

    books.add(Book(title, year, author));
  }

  int magazine =
      int.tryParse(
        await asyncInput("\nHow many magazines would you like to add? "),
      ) ??
      0;
  for (int i = 1; i <= magazine; i++) {
    print(" ");
    print("\nEnter details for magazine #$i:");
    String title = await asyncInput("Title: ");
    int issue_number = await asyncIntInput("Issue Number: ");
    int year = await asyncIntInput("Year: ");

    magazines.add(Magazine(title, year, issue_number));
  }

  //Display
  print("\nBooks in Library:");
  if (books.isNotEmpty) {
    for (var book in books) {
      print("${book.title} by ${book.author} (${book.year})");
    }
  } else {
    print("No books added.");
  }

  print("\nMagazines in Library:");
  if (magazines.isNotEmpty) {
    for (var mag in magazines) {
      print("${mag.title} – Issue ${mag.issueNumber} (${mag.year})");
    }
  } else {
    print("No magazines added.");
  }
}
