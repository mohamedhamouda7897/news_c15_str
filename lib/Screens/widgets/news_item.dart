import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:news_c15_str/models/NewsDataResponse.dart';

class NewsItem extends StatelessWidget {
  Articles article;

  NewsItem({super.key, required this.article});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: Colors.black),
      ),
      padding: EdgeInsets.all(8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 12,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(18),
            child: CachedNetworkImage(
              imageUrl: article.urlToImage ?? "",
              width: double.infinity,
              fit: BoxFit.cover,
              height: 220,
              placeholder: (context, url) =>
                  Center(child: CircularProgressIndicator()),
              errorWidget: (context, url, error) => Icon(Icons.error),
            ),
          ),
          Text(
            article.title ?? "",
            style: GoogleFonts.aBeeZee(
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  article.author ?? "",
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.aBeeZee(
                    fontSize: 12,
                    color: Color(0xFFA0A0A0),
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              Text(
                article.publishedAt!.substring(0, 10) ?? "",
                style: GoogleFonts.aBeeZee(
                  fontSize: 12,
                  color: Color(0xFFA0A0A0),
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
