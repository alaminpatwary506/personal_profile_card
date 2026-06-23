import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Personal Profile Card',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        scaffoldBackgroundColor: const Color(0xFFF5F5F7), // Light, clean background matching the screenshot
      ),
      home: const PersonalProfileScreen(),
    );
  }
}

class PersonalProfileScreen extends StatefulWidget {
  const PersonalProfileScreen({super.key});

  @override
  State<PersonalProfileScreen> createState() => _PersonalProfileScreenState();
}

class _PersonalProfileScreenState extends State<PersonalProfileScreen> {
  // State variable to track the follow button status
  bool _isFollowing = false;

  // Mock Profile Data matching the screenshot requirements
  final String _name = "John Doe";
  final String _profession = "Flutter Developer";
  final String _bio = "Passionate about creating user-friendly and engaging digital experiences.";
  final String _email = "john.doe@example.com";
  final String _phone = "+123 456 7890";

  // Free placeholder images from Unsplash to match the design
  final String _profilePicUrl = "https://images.unsplash.com/photo-1534528741775-53994a69daeb?q=80&w=250&auto=format&fit=crop";
  final String _travelPicUrl = "https://images.unsplash.com/photo-1507525428034-b723cf961d3e?q=80&w=300&auto=format&fit=crop";
  final String _photoPicUrl = "https://images.unsplash.com/photo-1516035069371-29a1b244cc32?q=80&w=300&auto=format&fit=crop";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Top Core Profile Card Structure
                _buildMainProfileCard(),
                const SizedBox(height: 20),

                // Section Header for Interests
                _buildSectionHeader("Interests"),
                const SizedBox(height: 12),

                // Bottom Layout: Grid/Row for Interests (Travel & Photography)
                Row(
                  children: [
                    Expanded(
                      child: _buildInterestCard(
                        "Travel",
                        "Exploring new places around the world",
                        _travelPicUrl,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _buildInterestCard(
                        "Photography",
                        "Capturing moments through the lens",
                        _photoPicUrl,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // Component 1: Renders the primary profile overview block
  Widget _buildMainProfileCard() {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      color: Colors.white,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 24.0),
        child: Column(
          children: [
            // User Profile Image Container
            CircleAvatar(
              radius: 65,
              backgroundColor: Colors.grey[200],
              backgroundImage: NetworkImage(_profilePicUrl),
            ),
            const SizedBox(height: 16),

            // Profile Identity Elements
            Text(
              _name,
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Color(0xFF2D3142)),
            ),
            const SizedBox(height: 4),
            Text(
              _profession,
              style: TextStyle(fontSize: 15, color: Colors.grey[600], fontWeight: FontWeight.w500),
            ),
            const SizedBox(height: 14),
            Text(
              _bio,
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 13, color: Colors.grey[600], height: 1.4),
            ),
            const SizedBox(height: 20),

            // Separation Boundary Divider Line
            Divider(color: Colors.grey[200], thickness: 1),
            const SizedBox(height: 14),

            // Contact Info Channels Block
            _buildContactRow(Icons.email, _email),
            const SizedBox(height: 10),
            _buildContactRow(Icons.phone, _phone),
            const SizedBox(height: 24),

            // Action Execution Button Array Layer
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: _handleFollowAction,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: _isFollowing ? Colors.grey[300] : const Color(0xFF007AFF),
                      foregroundColor: _isFollowing ? Colors.black87 : Colors.white,
                      elevation: 0,
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                    ),
                    child: Text(
                      _isFollowing ? "Following" : "Follow",
                      style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: OutlinedButton(
                    onPressed: _showProfileDetailsDialog,
                    style: OutlinedButton.styleFrom(
                      foregroundColor: const Color(0xFF2D3142),
                      side: BorderSide(color: Colors.grey[300]!, width: 1),
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                    ),
                    child: const Text(
                      "Message", // Styled to match the design screenshot
                      style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // Helper Widget: Builds contact details rows with icons
  Widget _buildContactRow(IconData icon, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(icon, size: 16, color: const Color(0xFF4F5D75)),
        const SizedBox(width: 10),
        Text(
          value,
          style: const TextStyle(fontSize: 13, color: Color(0xFF4F5D75), fontWeight: FontWeight.w500),
        ),
      ],
    );
  }

  // Helper Widget: Title labels separating sections
  Widget _buildSectionHeader(String title) {
    return Row(
      children: [
        Expanded(child: Divider(color: Colors.grey[300], thickness: 1)),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12.0),
          child: Text(
            title,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xFF4F5D75)),
          ),
        ),
        Expanded(child: Divider(color: Colors.grey[300], thickness: 1)),
      ],
    );
  }

  // Component 2: Bottom interest card items (Travel & Photography)
  Widget _buildInterestCard(String title, String subtitle, String imageUrl) {
    return Card(
      elevation: 1,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      color: Colors.white,
      clipBehavior: Clip.antiAlias, // Clips image overflow smoothly at the borders
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Image.network(
            imageUrl,
            height: 90,
            width: double.infinity,
            fit: BoxFit.cover,
          ),
          Padding(
            padding: const EdgeInsets.all(10.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Color(0xFF2D3142)),
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: TextStyle(fontSize: 11, color: Colors.grey[600], height: 1.3),
                ),
                const SizedBox(height: 10),
                SizedBox(
                  width: double.infinity,
                  height: 28,
                  child: ElevatedButton(
                    onPressed: () => _showInterestToast(title),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFF0F4F8),
                      foregroundColor: const Color(0xFF007AFF),
                      elevation: 0,
                      padding: EdgeInsets.zero,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
                    ),
                    child: const Text("View More", style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold)),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Method: Intercepts Follow states and alerts the user via a SnackBar
  void _handleFollowAction() {
    setState(() {
      _isFollowing = !_isFollowing;
    });

    ScaffoldMessenger.of(context).clearSnackBars();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(_isFollowing ? 'You are now following $_name' : 'Unfollowed $_name'),
        behavior: SnackBarBehavior.floating,
        duration: const Duration(seconds: 2),
      ),
    );
  }

  // Method: Simple confirmation banner for the interest items
  void _showInterestToast(String interestName) {
    ScaffoldMessenger.of(context).clearSnackBars();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Opening details for $interestName...'),
        duration: const Duration(milliseconds: 1500),
      ),
    );
  }

  // Method: Displays an AlertDialog containing full system records for the user
  void _showProfileDetailsDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          title: Row(
            children: [
              const Icon(Icons.account_circle, color: Color(0xFF007AFF)),
              const SizedBox(width: 8),
              const Text("User Profile Details", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            ],
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildDialogInfoField("Full Name", _name),
              _buildDialogInfoField("Profession", _profession),
              _buildDialogInfoField("Email", _email),
              _buildDialogInfoField("Phone", _phone),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Close", style: TextStyle(color: Color(0xFF007AFF), fontWeight: FontWeight.bold)),
            ),
          ],
        );
      },
    );
  }

  // Dialog Helper Component: Text layout formats inside the dialog body
  Widget _buildDialogInfoField(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: RichText(
        text: TextSpan(
          style: const TextStyle(fontSize: 14, color: Colors.black87),
          children: [
            TextSpan(text: "$label: ", style: const TextStyle(fontWeight: FontWeight.bold)),
            TextSpan(text: value),
          ],
        ),
      ),
    );
  }
}