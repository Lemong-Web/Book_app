// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:book_app/model/book_model.dart';

class ContentScreen extends StatefulWidget {
  final String title;
  final String description;
  final String author;
  final String image;
  final String genre;
  final int initalPage;
  final List<Chapter> chapters;
  
  const ContentScreen({
    super.key,
    required this.title,
    required this.description,
    required this.author,
    required this.image,
    required this.genre,
    required this.initalPage,
    required this.chapters,
  });

  @override
  State<ContentScreen> createState() => _ContentScreenState();
}

class _ContentScreenState extends State<ContentScreen> {
  Dio dio = Dio();
  late PageController _pageController;

  @override
  void initState() {
    super.initState();
    _pageController = PageController(initialPage: widget.initalPage);
  }
  

  Future<String> readFile(String url) async {
    final response = await dio.get(url);
    return response.data;
  }
  
  Future<String> loadFile(int index) async {
    String content = await readFile(widget.chapters[index].content);
    return content;
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.brown,
        title: Text(widget.title),
      ),
      body: PageView.builder(
        controller: _pageController,
        itemCount: widget.chapters.length,
        itemBuilder: (context, index) {
          return FutureBuilder(
            future: loadFile(index), 
            builder: (context, snapshot) {
               if (snapshot.connectionState == ConnectionState.waiting){
                return const Center(child: CircularProgressIndicator());
               } else if (snapshot.hasError) {
                  return Center(child: Text("Error: ${snapshot.error}"));
               } else {
                 return SingleChildScrollView(
                   child: Padding(
                     padding: const EdgeInsets.all(8.0),
                     child: Text(snapshot.data ?? ""),
                   ),
                 );
               }
              }
            );
          },
        ),
      );
    }
  }