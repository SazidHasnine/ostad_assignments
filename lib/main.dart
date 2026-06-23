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
      title: 'Profile Card',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: const ProfileScreen(),
    );
  }
}

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  // Simple state to track if the user is following
  bool _isFollowing = false;

  // Method to show the details dialog
  void _showProfileDetailsDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('User Details'),
          content: const SingleChildScrollView(
            child: ListBody(
              children: <Widget>[
                Text('Name: John Doe', style: TextStyle(fontWeight: FontWeight.bold)),
                SizedBox(height: 8),
                Text('Profession: Flutter Developer'),
                SizedBox(height: 8),
                Text('Email: john.doe@example.com'),
                SizedBox(height: 8),
                Text('Phone: +123 456 7890'),
                SizedBox(height: 8),
                Text('Bio: Passionate about creating user-friendly and engaging digital experiences.'),
              ],
            ),
          ),
          actions: <Widget>[
            TextButton(
              child: const Text('Close'),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F7),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Main Profile Card
              Card(
                color: Colors.white,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                  side: BorderSide(color: Colors.grey.shade200),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Column(
                    children: [
                      // Profile Picture
                      const CircleAvatar(
                        radius: 60,
                        backgroundImage: NetworkImage(
                          'https://faceshape-detect.com/blog/square.webp',
                        ),
                      ),
                      const SizedBox(height: 16),

                      // Name
                      const Text(
                        'John Doe',
                        style: TextStyle(
                          fontSize: 26,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF333333),
                        ),
                      ),
                      const SizedBox(height: 4),

                      // Profession
                      Text(
                        'Flutter Developer',
                        style: TextStyle(
                          fontSize: 16,
                          color: Colors.grey.shade600,
                        ),
                      ),
                      const SizedBox(height: 16),

                      // Short Bio
                      const Text(
                        'Passionate about creating user-friendly and engaging digital experiences.',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 14,
                          color: Color(0xFF666666),
                          height: 1.4,
                        ),
                      ),
                      const SizedBox(height: 16),
                      const Divider(height: 1),
                      const SizedBox(height: 16),

                      // Email Contact row
                      Row(
                        children: [
                          Icon(Icons.email, color: Colors.grey.shade700, size: 20),
                          const SizedBox(width: 12),
                          Text(
                            'john.doe@example.com',
                            style: TextStyle(color: Colors.grey.shade800, fontSize: 15),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),

                      // Phone Contact row
                      Row(
                        children: [
                          Icon(Icons.phone, color: Colors.grey.shade700, size: 20),
                          const SizedBox(width: 12),
                          Text(
                            '+123 456 7890',
                            style: TextStyle(color: Colors.grey.shade800, fontSize: 15),
                          ),
                        ],
                      ),
                      const SizedBox(height: 24),

                      // Interaction Buttons
                      Row(
                        children: [
                          // Follow / Unfollow Button
                          Expanded(
                            child: ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: _isFollowing ? Colors.grey.shade300 : const Color(0xFF1E60D5),
                                foregroundColor: _isFollowing ? Colors.black87 : Colors.white,
                                elevation: 0,
                                padding: const EdgeInsets.symmetric(vertical: 14),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8),
                                ),
                              ),
                              onPressed: () {
                                setState(() {
                                  _isFollowing = !_isFollowing;
                                });
                                // Triggering SnackBar
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text(_isFollowing ? 'Following John Doe' : 'Unfollowed John Doe'),
                                    duration: const Duration(seconds: 2),
                                  ),
                                );
                              },
                              child: Text(_isFollowing ? 'Following' : 'Follow'),
                            ),
                          ),
                          const SizedBox(width: 12),

                          // Message / View Details Button
                          Expanded(
                            child: OutlinedButton(
                              style: OutlinedButton.styleFrom(
                                side: BorderSide(color: Colors.grey.shade300),
                                foregroundColor: Colors.black87,
                                padding: const EdgeInsets.symmetric(vertical: 14),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8),
                                ),
                              ),
                              onPressed: () => _showProfileDetailsDialog(context),
                              child: const Text('Message'),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),

              // Interests Header
              Row(
                children: [
                  const Expanded(child: Divider()),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16.0),
                    child: Text(
                      'Interests',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.grey.shade800,
                      ),
                    ),
                  ),
                  const Expanded(child: Divider()),
                ],
              ),
              const SizedBox(height: 16),

              // Interests Row
              Row(
                children: [
                  // Travel Card
                  Expanded(
                    child: _buildInterestCard(
                      imageUrl: 'https://images.unsplash.com/photo-1507525428034-b723cf961d3e?auto=format&fit=crop&q=80&w=300',
                      title: 'Travel',
                      subtitle: 'Exploring new places around the world',
                    ),
                  ),
                  const SizedBox(width: 12),
                  // Photography Card
                  Expanded(
                    child: _buildInterestCard(
                      imageUrl: 'https://images.unsplash.com/photo-1516035069371-29a1b244cc32?auto=format&fit=crop&q=80&w=300',
                      title: 'Photography',
                      subtitle: 'Capturing moments through the lens',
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

  // Helper widget to build individual Interest Cards
  Widget _buildInterestCard({required String imageUrl, required String title, required String subtitle}) {
    return Card(
      color: Colors.white,
      elevation: 0,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(color: Colors.grey.shade200),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Image.network(
            imageUrl,
            height: 100,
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
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: TextStyle(color: Colors.grey.shade600, fontSize: 11),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 10),
                SizedBox(
                  width: double.infinity,
                  height: 32,
                  child: TextButton(
                    style: TextButton.styleFrom(
                      backgroundColor: Colors.grey.shade100,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
                      padding: EdgeInsets.zero,
                    ),
                    onPressed: () {},
                    child: const Text('View More', style: TextStyle(fontSize: 12, color: Colors.blueAccent)),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}