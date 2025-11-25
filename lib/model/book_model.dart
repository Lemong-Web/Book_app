class BookModel {
    String title;
    String description;
    String author;
    String image;
    String genre;
    List<Chapter> chapters;

    BookModel (
      {
        required this.title,
        required this.description,
        required this.author,
        required this.image,
        required this.genre,
        required this.chapters,
      }
    );

    factory BookModel.fromJson(Map <String, dynamic> data) {
      final title = data['title'] as String;
      final description = data['description'] as String;
      final author = data['author'] as String;
      final image = data['image'] as String;
      final genre = data['genre'] as String;
      final chapters = (data['chapters'] as List<dynamic>?)
          ?.map((e) => Chapter.fromJson(e as Map<String, dynamic>))
          .toList() ?? <Chapter>[];
          return BookModel (
            title: title, 
            description: description, 
            author: author, 
            image: image,
            genre: genre, 
            chapters: chapters
      );
    }
  }

class Chapter {
    String chapterID;
    String chapterName;
    String content;

    Chapter(
      {
        required this.chapterID,
        required this.chapterName,
        required this.content,
      }
    );

    factory Chapter.fromJson(Map<String, dynamic> data) {
      final chapterID = data['chapterID'] as String;
      final chapterName = data['chapterName'] as String? ?? 'Chapter';
      final content = data['content'] as String;
      return Chapter(
        chapterID: chapterID, 
        chapterName: chapterName, 
        content: content
        );
      }
    }