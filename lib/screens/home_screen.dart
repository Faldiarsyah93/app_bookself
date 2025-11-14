import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/book_controller.dart';

class HomeScreen extends StatelessWidget {
  HomeScreen({Key? key}) : super(key: key);

  final titleController = TextEditingController();
  final authorController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final bookCtrl = Get.find<BookController>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('My Book Shelf'),
        centerTitle: true,
        backgroundColor: Colors.deepPurple,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: titleController,
              decoration: const InputDecoration(
                hintText: 'Judul Buku',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: authorController,
              decoration: const InputDecoration(
                hintText: 'Penulis (opsional)',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            ElevatedButton.icon(
              onPressed: () {
                bookCtrl.addBook(titleController.text, authorController.text);
                titleController.clear();
                authorController.clear();
              },
              icon: const Icon(Icons.add),
              label: const Text('Tambah Buku'),
              style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
            ),
            const SizedBox(height: 20),
            Obx(() {
              return Expanded(
                child: bookCtrl.books.isEmpty
                    ? const Center(child: Text('Rak bukumu kosong 😢'))
                    : ListView.builder(
                  itemCount: bookCtrl.books.length,
                  itemBuilder: (context, index) {
                    final book = bookCtrl.books[index];
                    return Card(
                      margin: const EdgeInsets.symmetric(vertical: 6),
                      elevation: 4,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: ListTile(
                        leading: Container(
                          width: 40,
                          decoration: BoxDecoration(
                            color: Color(int.parse('0xFF${book.coverColor.substring(1)}')),
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: const Icon(Icons.book, color: Colors.white, size: 20),
                        ),
                        title: Text(
                          book.title,
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                        subtitle: Text('by ${book.author}'),
                        trailing: IconButton(
                          icon: const Icon(Icons.delete, color: Colors.red),
                          onPressed: () {
                            Get.defaultDialog(
                              title: 'Hapus Buku?',
                              content: Text('Yakin ingin menghapus "${book.title}"?'),
                              confirm: TextButton(
                                onPressed: () {
                                  bookCtrl.removeBook(book);
                                  Get.back();
                                },
                                child: const Text('Ya'),
                              ),
                              cancel: TextButton(
                                onPressed: () => Get.back(),
                                child: const Text('Batal'),
                              ),
                            );
                          },
                        ),
                      ),
                    );
                  },
                ),
              );
            }),
          ],
        ),
      ),
    );
  }
}