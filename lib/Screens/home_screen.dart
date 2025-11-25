import 'package:book_app/Screens/detail_screen.dart';
import 'package:book_app/model/book_model.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';


class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final dio = Dio();
  TextEditingController textController = TextEditingController();

  @override
  void initState() {
    super.initState();
  }

  Future<List<BookModel>> getBooks() async{
    final response = await dio.get("https://lemong-web.github.io/Book_app_Json/home.json");
    final List<dynamic> body = response.data;
    // Biến List<dynamic> body trở thành List<BookModel> từ class BookModel
    return body.map((e) {
      return BookModel.fromJson(e);
    }).toList();
  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.brown,
        title: const Text("Home"),
      ),
      body: _buildUI(context),
    );
  }

  Widget _buildUI(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(16.0),
          child: TextField(
            decoration: InputDecoration(
              focusColor: Colors.brown,
              hintText: "Search",
              border: OutlineInputBorder(),
            ),
          ),
        ),
        Expanded(
          child: FutureBuilder<List<BookModel>>(
            future: getBooks(), 
            builder: (context, snapshot) {
             if(snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator(),);
             } else if (snapshot.hasError) {
              return Center(child: Text("Error: ${snapshot.error}"));
             } else if (snapshot.hasData) {
              List<BookModel> books = snapshot.data!;
              return _buildList(context, books);
             } else {
              return const Center(child: Text("No data found!"));
             }
            }
          ),
        )
      ],
    );
  }
}

Widget _buildList(context, List<BookModel> books) {
  return Column(
    children: [
      Expanded(
        child: ListView.builder(
          itemCount: books.length,
          itemBuilder: (context, index) {
            // index dungd de lay ra tung phan tu trong danh sach
            // print(books[index].title); 
            // books[index] la 1 doi tuong BookModel, nên có thể truy cập các thuộc tính của nó
            return GestureDetector(
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (context) => DetailScreen(
                  title: books[index].title, 
                  description: books[index].description, 
                  author: books[index].author, 
                  image: books[index].image, 
                  genre: books[index].genre, chapters: books[index].chapters)));
              },
              child: ListTile(
                leading: Image.network(books[index].image),
                title: Text(books[index].title),
                subtitle: Text(books[index].author,                
                ),
              )
            );
          },
        )
      )
    ],
  );
}

 



