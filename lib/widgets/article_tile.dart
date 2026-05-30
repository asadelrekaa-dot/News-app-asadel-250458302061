// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:news_appgetx2/main.dart';

import 'package:news_appgetx2/models/article.dart';

class ArticleGridCard extends StatelessWidget {
  const ArticleGridCard({Key? key, required this.article, required this.onTap})
    : super(key: key);

  final Article article;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(18),
      child: Ink(
        padding: EdgeInsets.all(12),
        child: Ink(
          padding: EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: MainApp.navy.withValues(alpha: 0.1)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: 92,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: MainApp.navy.withValues(alpha: 0.1),
                ),
                alignment: Alignment.center,
                child: Icon(
                  Icons.article_rounded,
                  color: MainApp.navy,
                  size: 35,
                ),
              ),
              SizedBox(height: 10),
              Row(
                children: [
                  Flexible(
                    child: Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 15,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: MainApp.beige,
                        borderRadius: BorderRadius.circular(999),
                        border: Border.all(
                          color: MainApp.navy.withValues(alpha: 0.15),
                        ),
                      ),
                      child: Text(
                        article.title,
                        style: GoogleFonts.poppins(
                          fontWeight: FontWeight.w800,
                          color: MainApp.navy,
                        ),
                      ),
                    ),
                  ),
                  Spacer(),
                  Text(
                    article.time,
                    style: GoogleFonts.poppins(
                      fontSize: 12,
                      color: MainApp.navy.withValues(alpha: 0.5),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
