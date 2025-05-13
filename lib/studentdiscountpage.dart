// Importing necessary packages
import 'package:flutter/material.dart'; // Flutter UI toolkit for building the app
import 'package:url_launcher/url_launcher.dart'; // Used to launch external URLs (like student discount websites)

// Define a stateless widget for the Student Discount page
class StudentDiscountPage extends StatelessWidget {
  // List of discount information. Each item is a map containing:
  // - title: Name of the discount/service
  // - description: Brief summary of the discount
  // - url: Link to the website
  // - icon: Emoji representing the service visually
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

  // Asynchronously attempts to open a URL in an external application
  Future<void> _openDiscountUrl(BuildContext context, String url) async {
    final Uri uri = Uri.parse(url); // Convert string to Uri
    try {
      // Check if the URL can be launched
      if (await canLaunchUrl(uri)) {
        // Open the URL in an external browser or application
        await launchUrl(uri, mode: LaunchMode.externalApplication);
      } else {
        // If the URL can't be launched, throw an error
        throw Exception('Could not launch $url');
      }
    } catch (e) {
      // If there's an error (e.g. bad URL, no browser), show a snack bar notification
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Failed to open link: $url')),
      );
    }
  }

  // Displays a dialog box when the user taps on a discount card
  void _showDiscountDialog(BuildContext context, Map<String, String> discount) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text(discount['title']!), // Show the title
          content: Text(discount['description']!), // Show the description
          actions: [
            // "Close" button to dismiss the dialog
            TextButton(
              child: Text('Close'),
              onPressed: () => Navigator.pop(context),
            ),
            // "Open Link" button that closes the dialog and opens the URL
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context); // Close dialog first
                _openDiscountUrl(context, discount['url']!); // Then launch URL
              },
              child: Text('Open Link'),
            ),
          ],
        );
      },
    );
  }

  // Main build method that describes the UI layout of the page
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Top app bar with title
      appBar: AppBar(
        title: Text('Student Discounts'),
        backgroundColor: Colors.indigo,
      ),
      // Body contains a scrollable list of discount cards
      body: ListView.builder(
        itemCount: discounts.length, // Total number of discounts to list
        itemBuilder: (context, index) {
          final discount = discounts[index]; // Get each discount map
          return Card(
            margin: EdgeInsets.symmetric(horizontal: 12, vertical: 8), // Card margin
            elevation: 4, // Shadow for a raised look
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)), // Rounded corners
            child: ListTile(
              // Emoji icon displayed on the left
              leading: Text(discount['icon']!, style: TextStyle(fontSize: 28)),
              // Title in bold
              title: Text(discount['title']!,
                  style: TextStyle(fontWeight: FontWeight.bold)),
              // Subtitle is the short description
              subtitle: Text(discount['description']!),
              // On tap, show the dialog box with info and link
              onTap: () => _showDiscountDialog(context, discount),
            ),
          );
        },
      ),
    );
  }
}
