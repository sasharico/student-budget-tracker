import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class StudentDiscountPage extends StatelessWidget {
  final List<Map<String, String>> discounts = [
    {
      'title': 'Apple Education Store',
      'description': 'Special pricing on Macs and iPads for students.',
      'url': 'https://www.apple.com/us-hed/shop',
      'icon': '💻'
    },
    {
      'title': 'Spotify Premium for Students',
      'description': 'Music + Hulu for a discounted student rate.',
      'url': 'https://www.spotify.com/us/student/',
      'icon': '🎧'
    },
    {
      'title': 'Amazon Prime Student',
      'description': '6-month trial + 50% off Prime for college students.',
      'url': 'https://www.amazon.com/PrimeStudent',
      'icon': '📦'
    },
    {
      'title': 'Drexel Software Discounts',
      'description': 'Access to free or discounted software via Drexel.',
      'url': 'https://drexel.edu/it/help/a-z/software/',
      'icon': '🛠️'
    },
  ];

  Future<void> _openDiscountUrl(BuildContext context, String url) async {
    final Uri uri = Uri.parse(url);
    try {
      if (await canLaunchUrl(uri)) {
        await launchUrl(uri, mode: LaunchMode.externalApplication);
      } else {
        throw Exception('Could not launch $url');
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Failed to open link: $url')),
      );
    }
  }

  void _showDiscountDialog(BuildContext context, Map<String, String> discount) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text(discount['title']!),
          content: Text(discount['description']!),
          actions: [
            TextButton(
              child: Text('Close'),
              onPressed: () => Navigator.pop(context),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
                _openDiscountUrl(context, discount['url']!);
              },
              child: Text('Open Link'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Student Discounts'),
        backgroundColor: Colors.indigo,
      ),
      body: ListView.builder(
        itemCount: discounts.length,
        itemBuilder: (context, index) {
          final discount = discounts[index];
          return Card(
            margin: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            elevation: 4,
            shape:
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            child: ListTile(
              leading: Text(discount['icon']!, style: TextStyle(fontSize: 28)),
              title: Text(discount['title']!,
                  style: TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text(discount['description']!),
              onTap: () => _showDiscountDialog(context, discount),
            ),
          );
        },
      ),
    );
  }
}

