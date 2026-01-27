// lib/services/quote_service.dart
import 'dart:convert';
import 'dart:math';
import 'package:http/http.dart' as http;

class QuoteService {
  static const String _baseUrl = 'https://api.quotable.io/random';

  static final List<Map<String, String>> _fallbackQuotes = [
    {
      'content': 'The way to get started is to quit talking and begin doing.',
      'author': 'Walt Disney'
    },
    {
      'content':
          'Success is not final, failure is not fatal: it is the courage to continue that counts.',
      'author': 'Winston Churchill'
    },
    {
      'content': 'Don\'t let yesterday take up too much of today.',
      'author': 'Will Rogers'
    },
    {
      'content':
          'The future belongs to those who believe in the beauty of their dreams.',
      'author': 'Eleanor Roosevelt'
    },
    {
      'content':
          'It is during our darkest moments that we must focus to see the light.',
      'author': 'Aristotle'
    },
    {
      'content':
          'Success is walking from failure to failure with no loss of enthusiasm.',
      'author': 'Winston Churchill'
    },
    {
      'content': 'The only impossible journey is the one you never begin.',
      'author': 'Tony Robbins'
    },
    {
      'content': 'In the middle of difficulty lies opportunity.',
      'author': 'Albert Einstein'
    },
    {
      'content': 'Believe you can and you\'re halfway there.',
      'author': 'Theodore Roosevelt'
    },
    {
      'content': 'The only way to do great work is to love what you do.',
      'author': 'Steve Jobs'
    },
  ];

  static Future<Map<String, dynamic>?> getDailyQuote() async {
    try {
      final response = await http.get(
        Uri.parse('$_baseUrl?tags=motivational|success|wisdom'),
        headers: {
          'Accept': 'application/json',
          'User-Agent': 'StudySync-App/1.0',
        },
      ).timeout(Duration(seconds: 5));

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        return {
          'content': data['content'],
          'author': data['author'],
        };
      } else {
        print('API returned status: ${response.statusCode}');
        return _getRandomFallbackQuote();
      }
    } catch (e) {
      print('Quote fetch error (using fallback): $e');
      return _getRandomFallbackQuote();
    }
  }

  static Map<String, dynamic> _getRandomFallbackQuote() {
    final random = Random();
    final quote = _fallbackQuotes[random.nextInt(_fallbackQuotes.length)];
    return {
      'content': quote['content']!,
      'author': quote['author']!,
    };
  }
}
