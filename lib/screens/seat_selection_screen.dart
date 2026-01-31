import 'package:flutter/material.dart';
import 'passenger_info_screen.dart';

class SeatSelectionScreen extends StatefulWidget {
  final String company;
  final String busType;
  final String departureTime;
  final String arrivalTime;
  final String price;
  final String fromCity;
  final String toCity;
  final String date;

  const SeatSelectionScreen({
    super.key,
    required this.company,
    required this.busType,
    required this.departureTime,
    required this.arrivalTime,
    required this.price,
    required this.fromCity,
    required this.toCity,
    required this.date,
  });

  @override
  State<SeatSelectionScreen> createState() => _SeatSelectionScreenState();
}

class _SeatSelectionScreenState extends State<SeatSelectionScreen> {
  List<String> selectedSeats = [];
  
  // Seat status: 0 = available, 1 = selected, 2 = booked
  Map<String, int> seatStatus = {
    'A1': 0, 'A2': 0, 'A3': 0, 'A4': 0,
    'B1': 0, 'B2': 0, 'B3': 0, 'B4': 0,
    'C1': 0, 'C2': 0, 'C3': 0, 'C4': 0,
    'D1': 0, 'D2': 0, 'D3': 0, 'D4': 0,
    'E1': 0, 'E2': 0, 'E3': 0, 'E4': 2,
    'F1': 0, 'F2': 0, 'F3': 0, 'F4': 0,
    'G1': 0, 'G2': 0, 'G3': 0, 'G4': 2,
  };

  @override
  Widget build(BuildContext context) {
    double totalPrice = selectedSeats.length * 550.0;
    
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
                              '${widget.fromCity} To ${widget.toCity}',
                              style: const TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                            Text(
                              widget.date,
                              style: const TextStyle(
                                fontSize: 14,
                                color: Colors.white70,
                              ),
                            ),
                          ],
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
                    child: Column(
                      children: [
                        const SizedBox(height: 20),
                        
                        // Bus Info Header
                        Container(
                          margin: const EdgeInsets.symmetric(horizontal: 20),
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: const Color(0xFFF8F9FA),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Row(
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      '${widget.departureTime} - ${widget.arrivalTime}',
                                      style: const TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold,
                                        color: Color(0xFF1A1A1A),
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      widget.company,
                                      style: const TextStyle(
                                        fontSize: 14,
                                        color: Color(0xFF666666),
                                      ),
                                    ),
                                    Text(
                                      widget.busType,
                                      style: const TextStyle(
                                        fontSize: 12,
                                        color: Color(0xFF999999),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Column(
                                children: [
                                  const Text(
                                    '₹ 550',
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                      color: Color(0xFF4285F4),
                                    ),
                                  ),
                                  const Text(
                                    '8 hours',
                                    style: TextStyle(
                                      fontSize: 12,
                                      color: Color(0xFF666666),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        
                        const SizedBox(height: 24),
                        
                        // Legend
                        Container(
                          margin: const EdgeInsets.symmetric(horizontal: 20),
                          child: Row(
                            children: [
                              _buildLegendItem('Available', const Color(0xFFE0E0E0)),
                              const SizedBox(width: 20),
                              _buildLegendItem('Selected', const Color(0xFF4285F4)),
                              const SizedBox(width: 20),
                              _buildLegendItem('Booked', const Color(0xFF666666)),
                            ],
                          ),
                        ),
                        
                        const SizedBox(height: 24),
                        
                        // Bus Layout
                        Expanded(
                          child: SingleChildScrollView(
                            padding: const EdgeInsets.symmetric(horizontal: 40),
                            child: Column(
                              children: [
                                // Driver seat
                                const Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(
                                      Icons.directions_bus,
                                      size: 40,
                                      color: Color(0xFF666666),
                                    ),
                                  ],
                                ),
                                
                                const SizedBox(height: 20),
                                
                                // Seat rows
                                ..._buildSeatRows(),
                                
                                const SizedBox(height: 40),
                              ],
                            ),
                          ),
                        ),
                        
                        // Bottom section with selected info and continue button
                        if (selectedSeats.isNotEmpty)
                          Container(
                            padding: const EdgeInsets.all(20),
                            decoration: const BoxDecoration(
                              color: Color(0xFFF8F9FA),
                              borderRadius: BorderRadius.only(
                                topLeft: Radius.circular(20),
                                topRight: Radius.circular(20),
                              ),
                            ),
                            child: Column(
                              children: [
                                Row(
                                  children: [
                                    Text(
                                      'Seats: ${selectedSeats.join(', ')}',
                                      style: const TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.w600,
                                        color: Color(0xFF333333),
                                      ),
                                    ),
                                    const Spacer(),
                                    Text(
                                      '₹ ${totalPrice.toInt()}',
                                      style: const TextStyle(
                                        fontSize: 18,
                                        fontWeight: FontWeight.bold,
                                        color: Color(0xFF4285F4),
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 16),
                                SizedBox(
                                  width: double.infinity,
                                  height: 50,
                                  child: ElevatedButton(
                                    onPressed: () {
                                      Navigator.of(context).push(
                                        MaterialPageRoute(
                                          builder: (context) => PassengerInfoScreen(
                                            company: widget.company,
                                            busType: widget.busType,
                                            departureTime: widget.departureTime,
                                            arrivalTime: widget.arrivalTime,
                                            selectedSeats: selectedSeats,
                                            totalPrice: totalPrice.toInt(),
                                            fromCity: widget.fromCity,
                                            toCity: widget.toCity,
                                            date: widget.date,
                                          ),
                                        ),
                                      );
                                    },
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: const Color(0xFF4285F4),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                    ),
                                    child: const Text(
                                      'Continue',
                                      style: TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.w600,
                                        color: Colors.white,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                      ],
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

  Widget _buildLegendItem(String label, Color color) {
    return Row(
      children: [
        Container(
          width: 16,
          height: 16,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(4),
          ),
        ),
        const SizedBox(width: 6),
        Text(
          label,
          style: const TextStyle(
            fontSize: 12,
            color: Color(0xFF666666),
          ),
        ),
      ],
    );
  }

  List<Widget> _buildSeatRows() {
    List<Widget> rows = [];
    List<String> rowLabels = ['A', 'B', 'C', 'D', 'E', 'F', 'G'];
    
    for (String row in rowLabels) {
      rows.add(
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _buildSeat('${row}1'),
              _buildSeat('${row}2'),
              const SizedBox(width: 40), // Aisle
              _buildSeat('${row}3'),
              _buildSeat('${row}4'),
            ],
          ),
        ),
      );
    }
    
    return rows;
  }

  Widget _buildSeat(String seatNumber) {
    int status = seatStatus[seatNumber] ?? 0;
    bool isSelected = selectedSeats.contains(seatNumber);
    
    Color seatColor;
    switch (status) {
      case 2: // Booked
        seatColor = const Color(0xFF666666);
        break;
      case 1: // Selected
        seatColor = const Color(0xFF4285F4);
        break;
      default: // Available
        seatColor = const Color(0xFFE0E0E0);
    }
    
    return GestureDetector(
      onTap: () {
        if (status != 2) { // Only allow selection if not booked
          setState(() {
            if (isSelected) {
              selectedSeats.remove(seatNumber);
              seatStatus[seatNumber] = 0;
            } else {
              selectedSeats.add(seatNumber);
              seatStatus[seatNumber] = 1;
            }
          });
        }
      },
      child: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: seatColor,
          borderRadius: BorderRadius.circular(8),
          border: status == 2 ? null : Border.all(
            color: isSelected ? const Color(0xFF4285F4) : const Color(0xFFCCCCCC),
            width: 1,
          ),
        ),
        child: Center(
          child: Text(
            seatNumber,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: status == 2 || isSelected ? Colors.white : const Color(0xFF666666),
            ),
          ),
        ),
      ),
    );
  }
}