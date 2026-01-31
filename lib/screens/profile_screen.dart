import 'package:flutter/material.dart';
import 'home_screen.dart';
import 'bookings_screen.dart';
import 'offers_screen.dart';
import 'support_screen.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  int _selectedIndex = 4;
  bool _notificationsEnabled = true;
  String _selectedGender = 'Female';
  final TextEditingController _nameController = TextEditingController(text: 'Name');
  final TextEditingController _phoneController = TextEditingController(text: '000000 000000');
  final TextEditingController _emailController = TextEditingController(text: 'abc@gmail.com');
  final TextEditingController _ageController = TextEditingController(text: '21');

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _emailController.dispose();
    _ageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Map Background
          Positioned.fill(
            child: Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Color(0xFF4A90A4),
                    Color(0xFF6FA8DC),
                  ],
                ),
              ),
            ),
          ),
          Positioned.fill(
            child: Opacity(
              opacity: 0.2,
              child: Image.asset(
                'assets/images/map.png',
                fit: BoxFit.cover,
              ),
            ),
          ),
          // Main Content
          SafeArea(
            child: Column(
              children: [
                // Header
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Row(
                    children: [
                      IconButton(
                        onPressed: () {
                          Navigator.of(context).pop();
                        },
                        icon: const Icon(
                          Icons.arrow_back,
                          color: Colors.white,
                          size: 24,
                        ),
                      ),
                      const SizedBox(width: 8),
                      const Text(
                        'Profile',
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ),
                
                const SizedBox(height: 10),
                
                // Content Area
                Expanded(
                  child: Container(
                    width: double.infinity,
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(30),
                        topRight: Radius.circular(30),
                      ),
                    ),
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Profile Photo and Edit Button
                          Row(
                            children: [
                              Container(
                                height: 80,
                                width: 80,
                                decoration: const BoxDecoration(
                                  shape: BoxShape.circle,
                                ),
                                child: ClipOval(
                                  child: Image.asset(
                                    'assets/images/logo.jpeg',
                                    fit: BoxFit.cover,
                                  ),
                                ),
                              ),
                              const Spacer(),
                              ElevatedButton.icon(
                                onPressed: () {
                                  // Handle edit
                                },
                                icon: const Icon(
                                  Icons.edit,
                                  size: 16,
                                  color: Colors.white,
                                ),
                                label: const Text(
                                  'Edit',
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.white,
                                  ),
                                ),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: const Color(0xFF4285F4),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                                ),
                              ),
                            ],
                          ),
                          
                          const SizedBox(height: 24),
                          
                          // Profile Section Header
                          const Text(
                            'Profile Section',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF1A1A1A),
                            ),
                          ),
                          
                          const SizedBox(height: 20),
                          
                          // Name Field
                          _buildTextField(
                            label: 'Name',
                            controller: _nameController,
                          ),
                          
                          const SizedBox(height: 16),
                          
                          // Mobile Number Field
                          _buildTextField(
                            label: 'Mobile Number',
                            controller: _phoneController,
                          ),
                          
                          const SizedBox(height: 16),
                          
                          // Email Field
                          _buildTextField(
                            label: 'Email',
                            controller: _emailController,
                          ),
                          
                          const SizedBox(height: 16),
                          
                          // Age and Gender Row
                          Row(
                            children: [
                              // Age Field
                              Expanded(
                                child: _buildTextField(
                                  label: 'Age',
                                  controller: _ageController,
                                ),
                              ),
                              
                              const SizedBox(width: 16),
                              
                              // Gender Selection
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const Text(
                                      'Gender',
                                      style: TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.w500,
                                        color: Color(0xFF1A1A1A),
                                      ),
                                    ),
                                    const SizedBox(height: 8),
                                    Row(
                                      children: [
                                        Expanded(
                                          child: GestureDetector(
                                            onTap: () {
                                              setState(() {
                                                _selectedGender = 'Male';
                                              });
                                            },
                                            child: Container(
                                              padding: const EdgeInsets.symmetric(vertical: 12),
                                              decoration: BoxDecoration(
                                                color: _selectedGender == 'Male' 
                                                    ? const Color(0xFF4285F4).withOpacity(0.1)
                                                    : const Color(0xFFF5F5F5),
                                                borderRadius: BorderRadius.circular(8),
                                                border: Border.all(
                                                  color: _selectedGender == 'Male'
                                                      ? const Color(0xFF4285F4)
                                                      : const Color(0xFFE0E0E0),
                                                ),
                                              ),
                                              child: Column(
                                                children: [
                                                  Icon(
                                                    Icons.male,
                                                    color: _selectedGender == 'Male'
                                                        ? const Color(0xFF4285F4)
                                                        : const Color(0xFF999999),
                                                    size: 20,
                                                  ),
                                                  const SizedBox(height: 4),
                                                  Text(
                                                    'Male',
                                                    style: TextStyle(
                                                      fontSize: 12,
                                                      color: _selectedGender == 'Male'
                                                          ? const Color(0xFF4285F4)
                                                          : const Color(0xFF999999),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),
                                        ),
                                        
                                        const SizedBox(width: 8),
                                        
                                        Expanded(
                                          child: GestureDetector(
                                            onTap: () {
                                              setState(() {
                                                _selectedGender = 'Female';
                                              });
                                            },
                                            child: Container(
                                              padding: const EdgeInsets.symmetric(vertical: 12),
                                              decoration: BoxDecoration(
                                                color: _selectedGender == 'Female' 
                                                    ? const Color(0xFF4285F4).withOpacity(0.1)
                                                    : const Color(0xFFF5F5F5),
                                                borderRadius: BorderRadius.circular(8),
                                                border: Border.all(
                                                  color: _selectedGender == 'Female'
                                                      ? const Color(0xFF4285F4)
                                                      : const Color(0xFFE0E0E0),
                                                ),
                                              ),
                                              child: Column(
                                                children: [
                                                  Icon(
                                                    Icons.female,
                                                    color: _selectedGender == 'Female'
                                                        ? const Color(0xFF4285F4)
                                                        : const Color(0xFF999999),
                                                    size: 20,
                                                  ),
                                                  const SizedBox(height: 4),
                                                  Text(
                                                    'Female',
                                                    style: TextStyle(
                                                      fontSize: 12,
                                                      color: _selectedGender == 'Female'
                                                          ? const Color(0xFF4285F4)
                                                          : const Color(0xFF999999),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          
                          const SizedBox(height: 32),
                          
                          // General Settings
                          const Text(
                            'General Settings',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF1A1A1A),
                            ),
                          ),
                          
                          const SizedBox(height: 16),
                          
                          // Notifications Setting
                          _buildSettingItem(
                            icon: Icons.notifications,
                            title: 'Notifications',
                            trailing: Switch(
                              value: _notificationsEnabled,
                              onChanged: (value) {
                                setState(() {
                                  _notificationsEnabled = value;
                                });
                              },
                              activeColor: const Color(0xFF4285F4),
                            ),
                          ),
                          
                          const SizedBox(height: 12),
                          
                          // Language Setting
                          _buildSettingItem(
                            icon: Icons.language,
                            title: 'Language',
                            trailing: const Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  'English',
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: Color(0xFF666666),
                                  ),
                                ),
                                SizedBox(width: 8),
                                Icon(
                                  Icons.arrow_forward_ios,
                                  size: 16,
                                  color: Color(0xFF999999),
                                ),
                              ],
                            ),
                          ),
                          
                          const SizedBox(height: 32),
                          
                          // Official Documents
                          const Text(
                            'Official Documents',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF1A1A1A),
                            ),
                          ),
                          
                          const SizedBox(height: 16),
                          
                          _buildDocumentItem(
                            icon: Icons.description,
                            title: 'Terms & Conditions',
                          ),
                          
                          const SizedBox(height: 12),
                          
                          _buildDocumentItem(
                            icon: Icons.security,
                            title: 'Privacy & Security',
                          ),
                          
                          const SizedBox(height: 12),
                          
                          _buildDocumentItem(
                            icon: Icons.info,
                            title: 'About Us',
                          ),
                          
                          const SizedBox(height: 20),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: _buildBottomNavigationBar(),
    );
  }

  Widget _buildTextField({
    required String label,
    required TextEditingController controller,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w500,
            color: Color(0xFF1A1A1A),
          ),
        ),
        const SizedBox(height: 8),
        Container(
          decoration: BoxDecoration(
            color: const Color(0xFFF5F5F5),
            borderRadius: BorderRadius.circular(8),
            border: Border.all(
              color: const Color(0xFFE0E0E0),
            ),
          ),
          child: TextField(
            controller: controller,
            decoration: const InputDecoration(
              border: InputBorder.none,
              contentPadding: EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 12,
              ),
            ),
            style: const TextStyle(
              fontSize: 16,
              color: Color(0xFF333333),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSettingItem({
    required IconData icon,
    required String title,
    required Widget trailing,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: const Color(0xFFF8F9FA),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          Icon(
            icon,
            color: const Color(0xFF4285F4),
            size: 24,
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Text(
              title,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w500,
                color: Color(0xFF333333),
              ),
            ),
          ),
          trailing,
        ],
      ),
    );
  }

  Widget _buildDocumentItem({
    required IconData icon,
    required String title,
  }) {
    return GestureDetector(
      onTap: () {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Opening $title'),
            backgroundColor: const Color(0xFF4285F4),
          ),
        );
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        decoration: BoxDecoration(
          color: const Color(0xFFF8F9FA),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(
          children: [
            Icon(
              icon,
              color: const Color(0xFF4285F4),
              size: 24,
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Text(
                title,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  color: Color(0xFF333333),
                ),
              ),
            ),
            const Icon(
              Icons.arrow_forward_ios,
              size: 16,
              color: Color(0xFF999999),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBottomNavigationBar() {
    return Container(
      decoration: const BoxDecoration(
        color: Color(0xFF2D5A7B),
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20),
        ),
      ),
      child: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) {
          if (_selectedIndex != index) {
            setState(() {
              _selectedIndex = index;
            });
            
            // Navigate to respective screens
            switch (index) {
              case 0:
                Navigator.of(context).pushAndRemoveUntil(
                  MaterialPageRoute(
                    builder: (context) => const HomeScreen(),
                  ),
                  (route) => false,
                );
                break;
              case 1:
                Navigator.of(context).pushAndRemoveUntil(
                  MaterialPageRoute(
                    builder: (context) => const BookingsScreen(),
                  ),
                  (route) => false,
                );
                break;
              case 2:
                Navigator.of(context).pushAndRemoveUntil(
                  MaterialPageRoute(
                    builder: (context) => const OffersScreen(),
                  ),
                  (route) => false,
                );
                break;
              case 3:
                Navigator.of(context).pushAndRemoveUntil(
                  MaterialPageRoute(
                    builder: (context) => const SupportScreen(),
                  ),
                  (route) => false,
                );
                break;
              case 4:
                // Already on profile screen
                break;
            }
          }
        },
        type: BottomNavigationBarType.fixed,
        backgroundColor: Colors.transparent,
        elevation: 0,
        selectedItemColor: Colors.white,
        unselectedItemColor: Colors.white70,
        selectedLabelStyle: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
        unselectedLabelStyle: const TextStyle(fontSize: 12),
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home, size: 24),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.confirmation_number, size: 24),
            label: 'Booking',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.local_offer, size: 24),
            label: 'Offers',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.headset_mic, size: 24),
            label: 'Support',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person, size: 24),
            label: 'Account',
          ),
        ],
      ),
    );
  }
}