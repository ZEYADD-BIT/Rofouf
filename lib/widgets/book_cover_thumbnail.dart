import 'package:final_project/models/book.dart';
import 'package:flutter/material.dart';

class BookCoverThumbnail extends StatelessWidget {
  final Book book;
  final double width;
  final double height;

  const BookCoverThumbnail({
    super.key,
    required this.book,
    this.width = 68,
    this.height = 98,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: book.coverColor,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Center(
        child: Text(
          book.title,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          textAlign: TextAlign.center,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 11,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
