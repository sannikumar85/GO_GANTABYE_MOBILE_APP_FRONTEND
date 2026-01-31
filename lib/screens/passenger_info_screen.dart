import 'package:flutter/material.dart';
import 'payment_screen.dart';

class PassengerInfoScreen extends StatefulWidget {
  final String company;
  final String busType;
  final String departureTime;
  final String arrivalTime;
  final List<String> selectedSeats;
  final int totalPrice;
  final String fromCity;
  final String toCity;
  final String date;

  const PassengerInfoScreen({
    super.key,
    required this.company,
    required this.busType,
    required this.departureTime,
    required this.arrivalTime,
    required this.selectedSeats,
    required this.totalPrice,
    required this.fromCity,
    required this.toCity,
    required this.date,
  });

  @override
  State<PassengerInfoScreen> createState() => _PassengerInfoScreenState();
}

class _PassengerInfoScreenState extends State<PassengerInfoScreen> {
  final _formKey = GlobalKey<FormState>();
  final List<TextEditingController> _nameControllers = [];
  final List<TextEditingController> _ageControllers = [];
  final List<String> _genders = [];
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();

  @override
  void initState() {
    super.initState();
    for (int i = 0; i < widget.selectedSeats.length; i++) {
      _nameControllers.add(TextEditingController());
      _ageControllers.add(TextEditingController());
      _genders.add('Male');
    }
  }

  @override
  void dispose() {
    for (var controller in _nameControllers) {
      controller.dispose();
    }
    for (var controller in _ageControllers) {
      controller.dispose();
    }
    _phoneController.dispose();
    _emailController.dispose();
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
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              widget.company,
                              style: const TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                            Text(
                              '${widget.busType} | ${widget.departureTime}',
                              style: const TextStyle(
                                fontSize: 14,
                                color: Colors.white70,
                              ),
                            ),
                            Text(
                              'Seats - ${widget.selectedSeats.join(', ')}',
                              style: const TextStyle(
                                fontSize: 14,
                                color: Colors.white70,
                              ),
                            ),
                          ],
                        ),
                      ),
                      IconButton(
                        onPressed: () {
                          // Handle chat
                        },
                        icon: const Icon(
                          Icons.chat_bubble_outline,
                          color: Colors.white,
                          size: 24,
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
                    child: Form(
                      key: _formKey,
                      child: SingleChildScrollView(
                        padding: const EdgeInsets.all(20),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Passenger Information Section
                            Container(
                              width: double.infinity,
                              padding: const EdgeInsets.all(20),
                              decoration: BoxDecoration(
                                color: const Color(0xFFF8F9FA),
                                borderRadius: BorderRadius.circular(16),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text(
                                    'Passenger Information',
                                    style: TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold,
                                      color: Color(0xFF1A1A1A),
                                    ),
                                  ),
                                  
                                  const SizedBox(height: 20),
                                  
                                  // Passenger forms
                                  ...List.generate(widget.selectedSeats.length, (index) {
                                    return Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          'Passenger ${index + 1}',
                                          style: const TextStyle(
                                            fontSize: 16,
                                            fontWeight: FontWeight.w600,
                                            color: Color(0xFF333333),
                                          ),
                                        ),
                                        
                                        const SizedBox(height: 12),
                                        
                                        // Full Name
                                        Container(
                                          decoration: BoxDecoration(
                                            color: Colors.white,
                                            borderRadius: BorderRadius.circular(8),
                                            border: Border.all(
                                              color: const Color(0xFFE0E0E0),
                                            ),
                                          ),
                                          child: TextFormField(
                                            controller: _nameControllers[index],
                                            decoration: const InputDecoration(
                                              hintText: 'Full Name',
                                              hintStyle: TextStyle(
                                                color: Color(0xFF999999),
                                                fontSize: 16,
                                              ),
                                              border: InputBorder.none,
                                              contentPadding: EdgeInsets.symmetric(
                                                horizontal: 16,
                                                vertical: 12,
                                              ),
                                            ),
                                            validator: (value) {
                                              if (value == null || value.isEmpty) {
                                                return 'Please enter passenger name';
                                              }
                                              return null;
                                            },
                                          ),
                                        ),
                                        
                                        const SizedBox(height: 12),
                                        
                                        // Age and Gender Row
                                        Row(
                                          children: [
                                            // Age Field
                                            Expanded(
                                              child: Container(
                                                decoration: BoxDecoration(
                                                  color: Colors.white,
                                                  borderRadius: BorderRadius.circular(8),
                                                  border: Border.all(
                                                    color: const Color(0xFFE0E0E0),
                                                  ),
                                                ),
                                                child: TextFormField(
                                                  controller: _ageControllers[index],
                                                  keyboardType: TextInputType.number,
                                                  decoration: const InputDecoration(
                                                    hintText: 'Age',
                                                    hintStyle: TextStyle(
                                                      color: Color(0xFF999999),
                                                      fontSize: 16,
                                                    ),
                                                    border: InputBorder.none,
                                                    contentPadding: EdgeInsets.symmetric(
                                                      horizontal: 16,
                                                      vertical: 12,
                                                    ),
                                                  ),
                                                  validator: (value) {
                                                    if (value == null || value.isEmpty) {
                                                      return 'Age required';
                                                    }
                                                    return null;
                                                  },
                                                ),
                                              ),
                                            ),
                                            
                                            const SizedBox(width: 16),
                                            
                                            // Gender Selection
                                            Expanded(
                                              child: Row(
                                                children: [
                                                  Expanded(
                                                    child: GestureDetector(
                                                      onTap: () {
                                                        setState(() {
                                                          _genders[index] = 'Male';
                                                        });
                                                      },
                                                      child: Container(
                                                        padding: const EdgeInsets.symmetric(vertical: 12),
                                                        decoration: BoxDecoration(
                                                          color: _genders[index] == 'Male'
                                                              ? const Color(0xFF4285F4).withOpacity(0.1)
                                                              : Colors.white,
                                                          borderRadius: BorderRadius.circular(8),
                                                          border: Border.all(
                                                            color: _genders[index] == 'Male'
                                                                ? const Color(0xFF4285F4)
                                                                : const Color(0xFFE0E0E0),
                                                          ),
                                                        ),
                                                        child: Column(
                                                          children: [
                                                            Icon(
                                                              Icons.male,
                                                              color: _genders[index] == 'Male'
                                                                  ? const Color(0xFF4285F4)
                                                                  : const Color(0xFF999999),
                                                              size: 16,
                                                            ),
                                                            const SizedBox(height: 2),
                                                            Text(
                                                              'Male',
                                                              style: TextStyle(
                                                                fontSize: 10,
                                                                color: _genders[index] == 'Male'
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
                                                          _genders[index] = 'Female';
                                                        });
                                                      },
                                                      child: Container(
                                                        padding: const EdgeInsets.symmetric(vertical: 12),
                                                        decoration: BoxDecoration(
                                                          color: _genders[index] == 'Female'
                                                              ? const Color(0xFF4285F4).withOpacity(0.1)
                                                              : Colors.white,
                                                          borderRadius: BorderRadius.circular(8),
                                                          border: Border.all(
                                                            color: _genders[index] == 'Female'
                                                                ? const Color(0xFF4285F4)
                                                                : const Color(0xFFE0E0E0),
                                                          ),
                                                        ),
                                                        child: Column(
                                                          children: [
                                                            Icon(
                                                              Icons.female,
                                                              color: _genders[index] == 'Female'
                                                                  ? const Color(0xFF4285F4)
                                                                  : const Color(0xFF999999),
                                                              size: 16,
                                                            ),
                                                            const SizedBox(height: 2),
                                                            Text(
                                                              'Female',
                                                              style: TextStyle(
                                                                fontSize: 10,
                                                                color: _genders[index] == 'Female'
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
                                            ),
                                          ],
                                        ),
                                        
                                        if (index < widget.selectedSeats.length - 1)
                                          const SizedBox(height: 20),
                                      ],
                                    );
                                  }),
                                ],
                              ),
                            ),
                            
                            const SizedBox(height: 24),
                            
                            // Contact Details Section
                            Container(
                              width: double.infinity,
                              padding: const EdgeInsets.all(20),
                              decoration: BoxDecoration(
                                color: const Color(0xFFF8F9FA),
                                borderRadius: BorderRadius.circular(16),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text(
                                    'Contact Details',
                                    style: TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold,
                                      color: Color(0xFF1A1A1A),
                                    ),
                                  ),
                                  
                                  const SizedBox(height: 20),
                                  
                                  // Phone Number
                                  Container(
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(8),
                                      border: Border.all(
                                        color: const Color(0xFFE0E0E0),
                                      ),
                                    ),
                                    child: TextFormField(
                                      controller: _phoneController,
                                      keyboardType: TextInputType.phone,
                                      decoration: const InputDecoration(
                                        hintText: 'Phone Number',
                                        hintStyle: TextStyle(
                                          color: Color(0xFF999999),
                                          fontSize: 16,
                                        ),
                                        border: InputBorder.none,
                                        contentPadding: EdgeInsets.symmetric(
                                          horizontal: 16,
                                          vertical: 12,
                                        ),
                                      ),
                                      validator: (value) {
                                        if (value == null || value.isEmpty) {
                                          return 'Please enter phone number';
                                        }
                                        return null;
                                      },
                                    ),
                                  ),
                                  
                                  const SizedBox(height: 16),
                                  
                                  // Email
                                  Container(
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(8),
                                      border: Border.all(
                                        color: const Color(0xFFE0E0E0),
                                      ),
                                    ),
                                    child: TextFormField(
                                      controller: _emailController,
                                      keyboardType: TextInputType.emailAddress,
                                      decoration: const InputDecoration(
                                        hintText: 'Email',
                                        hintStyle: TextStyle(
                                          color: Color(0xFF999999),
                                          fontSize: 16,
                                        ),
                                        border: InputBorder.none,
                                        contentPadding: EdgeInsets.symmetric(
                                          horizontal: 16,
                                          vertical: 12,
                                        ),
                                      ),
                                      validator: (value) {
                                        if (value == null || value.isEmpty) {
                                          return 'Please enter email';
                                        }
                                        if (!value.contains('@')) {
                                          return 'Please enter a valid email';
                                        }
                                        return null;
                                      },
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            
                            const SizedBox(height: 32),
                            
                            // Proceed to Book Button
                            SizedBox(
                              width: double.infinity,
                              height: 54,
                              child: ElevatedButton(
                                onPressed: () {
                                  if (_formKey.currentState!.validate()) {
                                    Navigator.of(context).push(
                                      MaterialPageRoute(
                                        builder: (context) => PaymentScreen(
                                          company: widget.company,
                                          busType: widget.busType,
                                          departureTime: widget.departureTime,
                                          arrivalTime: widget.arrivalTime,
                                          selectedSeats: widget.selectedSeats,
                                          totalPrice: widget.totalPrice,
                                          fromCity: widget.fromCity,
                                          toCity: widget.toCity,
                                          date: widget.date,
                                        ),
                                      ),
                                    );
                                  }
                                },
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: const Color(0xFF4285F4),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(27),
                                  ),
                                  elevation: 2,
                                ),
                                child: const Text(
                                  'Proceed to Book',
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                            ),
                            
                            const SizedBox(height: 20),
                          ],
                        ),
                      ),
                    ),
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