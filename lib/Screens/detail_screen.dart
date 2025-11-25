// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:book_app/Screens/content_screen.dart';
import 'package:flutter/material.dart';

import 'package:book_app/model/book_model.dart';

class DetailScreen extends StatefulWidget {
    final String title;
    final String description;
    final String author;
    final String image;
    final String genre;
    final List<Chapter> chapters;

  const DetailScreen({
    super.key,
    required this.title,
    required this.description,
    required this.author,
    required this.image,
    required this.genre,
    required this.chapters,
  });

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  bool isFavorite = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.brown,
        title: const Text("Detail"),
      ),
      body: _buildUI(),
    );
  }

  Widget _buildUI() {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Container(
            width: double.infinity,
            height: 200,
            decoration: BoxDecoration(
              border: Border.all(color: Colors.black),
            ),
            child: Row(
              children: [
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: SizedBox(
                    width: 130,
                    height: 180,
                    child: Image.network(widget.image),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.title,
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 17),
                        ),
                      Text("Tác giả: ${widget.author}"),
                      SizedBox(
                        width: 230,
                        height: 60,
                        child: SingleChildScrollView(
                          child: Text("Thể loại: ${widget.genre}"),
                        ),
                      ),
    
                    Row(
                      children: [
                        IconButton(
                          onPressed: () {
                            setState (() {
                              isFavorite = !isFavorite;
                            });
                          }, 
                          icon: Icon(
                            Icons.star,
                            color: isFavorite ? Colors.yellow : Colors.grey,
                          )
                        ),
                        Text( 
                          isFavorite 
                            ? "Sách đã được lưu!"
                            : "Sách không được lưu." ),
                        ],
                      )
                    ],
                  ),
                )
              ],
            ),
          ),
        ),
        Text(
          "Tóm Tắt",
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: SizedBox(
            height: 150,
            width: double.infinity,
            child: SingleChildScrollView(
              child: Text(widget.description),
            ),
          ),
        ),

        Text(
          "Content",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 20),
          ),

        Expanded (
          child: ListView.builder(  
            itemCount: widget.chapters.length,
            itemBuilder: (context, index){
              return GestureDetector(
                onTap: () {
                  Navigator.push(context, MaterialPageRoute(
                    builder: (context) => ContentScreen(
                      title: widget.title, 
                      description: widget.description, 
                      author: widget.author, 
                      image: widget.image,
                      initalPage: index,
                      genre: widget.genre, chapters: widget.chapters )));
                },
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Container(
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.black),
                      borderRadius: BorderRadius.circular(12)
                    ),
                    child: ListTile(
                      // Chapter[index] la 1 doi tuong Chapter, nen co the truy cap cac thuoc tinh cua no
                      // khác với chapter là 1 danh sach chua cac doi tuong Chapter
                      title: Text(widget.chapters[index].chapterName),
                      subtitle: Text(widget.chapters[index].chapterID),
                    ),
                  ),
                ),
              );
            }
          )
        ),
      ],
    );
  }
}