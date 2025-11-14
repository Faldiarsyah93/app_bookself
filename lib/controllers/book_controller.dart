import 'package:get/get.dart';
import '../models/book.dart';

class BookController extends GetxController {
  var books = <Book>[].obs;

  @override
  void onInit() {
    books.addAll([
      Book(title: 'Harry Potter', author: 'J.K. Rowling', coverColor: '#FFB74D'),
      Book(title: 'The Hobbit', author: 'J.R.R. Tolkien', coverColor: '#4DB6AC'),
      Book(title: '1984', author: 'George Orwell', coverColor: '#E57373'),
    ]);
    super.onInit();
  }

  void addBook(String title, String author) {
    if (title.trim().isEmpty) return;
    books.add(Book(
      title: title.trim(),
      author: author.trim().isNotEmpty ? author.trim() : 'Unknown',
      coverColor: '#9575CD',
    ));
  }

  void removeBook(Book book) {
    books.remove(book);
  }
}