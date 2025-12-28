import 'package:flutter/material.dart';
import 'package:genderize_app/models/gender_model.dart';
import 'package:genderize_app/services/gender_service.dart';
import 'package:genderize_app/widgets/gender_card.dart';
import 'package:google_fonts/google_fonts.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  Gender? _gender;
  bool _isLoading = false;

  final TextEditingController _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _getGender(String name) async {
    setState(() {
      _isLoading = true;
    });

    try {
      final service = GenderService();
      final result = await service.fetchGender(name);
      setState(() {
        _gender = result;
      });
    } catch (e) {
      setState(() {
        _gender = null;
      });
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const SizedBox(height: 20),

                // Title
                Text(
                  'Genderize',
                  style: GoogleFonts.onest(
                    fontSize: 28,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Predict gender by name',
                  style: GoogleFonts.onest(color: Colors.grey),
                ),

                const SizedBox(height: 24),

                // Input Name
                TextField(
                  controller: _controller,
                  textInputAction: TextInputAction.search,
                  onSubmitted: (value) {
                    if (value.isNotEmpty) {
                      _getGender(value);
                    }
                  },
                  decoration: InputDecoration(
                    hintText: 'Enter name',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    suffixIcon: IconButton(
                      icon: const Icon(Icons.search),
                      onPressed: () {
                        if (_controller.text.isNotEmpty) {
                          _getGender(_controller.text);
                        }
                      },
                    ),
                  ),
                ),

                const SizedBox(height: 32),

                // Gender Cards
                Row(
                  children: [
                    Expanded(
                      child: GenderCard(
                        label: 'Male',
                        icon: Icons.male,
                        isActive: _gender?.gender == 'male',
                        activeColor: Colors.blue,
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: GenderCard(
                        label: 'Female',
                        icon: Icons.female,
                        isActive: _gender?.gender == 'female',
                        activeColor: Colors.pink,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 24),

                // Loading / Result
                if (_isLoading) ...[
                  const CircularProgressIndicator(),
                ] else if (_gender != null) ...[
                  Column(
                    children: [
                      Text(
                        '${_gender!.name} is ${_gender!.gender}',
                        style: GoogleFonts.onest(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Probability: ${(_gender!.probability * 100).round()}%',
                        style: GoogleFonts.onest(color: Colors.grey),
                      ),
                    ],
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
