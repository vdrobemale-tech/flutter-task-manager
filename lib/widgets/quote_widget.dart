import 'package:flutter/material.dart';
import '../services/quote_service.dart';

class QuoteWidget extends StatefulWidget {
  const QuoteWidget({super.key});

  @override
  State<QuoteWidget> createState() => _QuoteWidgetState();
}

class _QuoteWidgetState extends State<QuoteWidget> {
  final _quoteService = QuoteService();
  Map<String, String>? _quoteData;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadQuote();
  }

  Future<void> _loadQuote() async {
    setState(() => _isLoading = true);
    final data = await _quoteService.fetchQuote();
    setState(() {
      _quoteData = data;
      _isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Colors.deepPurple, Colors.purpleAccent],
        ),
        borderRadius: BorderRadius.circular(12),
      ),
      child: _isLoading
          ? const Center(
              child: CircularProgressIndicator(color: Colors.white))
          : Column(
              children: [
                const Icon(Icons.format_quote, color: Colors.white, size: 28),
                const SizedBox(height: 4),
                Text(
                  _quoteData?['quote'] ?? '',
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                      fontStyle: FontStyle.italic),
                ),
                const SizedBox(height: 8),
                Text(
                  '— ${_quoteData?['author'] ?? ''}',
                  style: const TextStyle(
                      color: Colors.white70, fontWeight: FontWeight.bold),
                ),
                TextButton(
                  onPressed: _loadQuote,
                  child: const Text('New Quote',
                      style: TextStyle(color: Colors.white)),
                ),
              ],
            ),
    );
  }
}