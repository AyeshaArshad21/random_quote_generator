import 'dart:math';

import 'package:flutter/material.dart';

class QuoteScreen extends StatefulWidget {
  const QuoteScreen({super.key});

  @override
  State<QuoteScreen> createState() => _QuoteScreenState();
}

class _QuoteScreenState extends State<QuoteScreen> {
  // list
  final List<String> quotes = [
    "Believe you can and you're halfway there.",
    "Success is not final, failure is not fatal.",
    "Push yourself, because no one else will do it for you.",
    "Dream it. Wish it. Do it.",
    "Don’t stop until you’re proud.",
    "Your limitation—it's only your imagination.",
    "Great things never come from comfort zones.",
    "Dream bigger. Do bigger." ,
    "Don’t wait for opportunity. Create it.",
    "Work hard in silence, let success make the noise.",
  ];

  String currentQuote = "Believe you can and you're halfway there.";

  // random quote
  void showRandomQuote(){
    setState(() {
      currentQuote = quotes[Random().nextInt(quotes.length)];
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
body: GestureDetector(
  onTap: showRandomQuote,
  child: Container(
    color: Colors.blueGrey[50],
    width: double.infinity,
    height: double.infinity,
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        // quote text
        Padding(
          padding: const EdgeInsets.all(25.0),
          child: Text(currentQuote,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 26,
            fontWeight: FontWeight.bold
          ),
          ),
        ),
  
        SizedBox(height: 30),
  
        // hint text
        Text("Tap anywhere for a new quote",
        style: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.w500,
          color: Colors.grey[700],
        ),
        ),
  
      ],
    ),
  ),
),
    );
  }
}