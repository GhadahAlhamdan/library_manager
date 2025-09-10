import 'package:library_management/LibraryItem.dart';

class Magazine extends LibraryItem {
  int issueNumber;

  Magazine(super.title, super.year, this.issueNumber);

  @override
  void display() {
    print("Magazine Title: $title, \nYear: $year, \nIssue No: $issueNumber");
  }
}
