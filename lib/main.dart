import 'package:flutter/material.dart';
import 'dart:async';

void main() {
  runApp(const MyApp());
}

// ========== SIMPLE WORKAROUND ==========
class MouseSafeWidget extends StatefulWidget {
  final Widget child;

  const MouseSafeWidget({super.key, required this.child});

  @override
  State<MouseSafeWidget> createState() => _MouseSafeWidgetState();
}

class _MouseSafeWidgetState extends State<MouseSafeWidget> {
  bool _mouseSafe = false;

  @override
  void initState() {
    super.initState();
    // Wait for next frame to make mouse tracker safe
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        setState(() {
          _mouseSafe = true;
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    // Use IgnorePointer initially to block mouse events
    return _mouseSafe ? widget.child : IgnorePointer(child: widget.child);
  }
}
// ======================================

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  bool _showSplash = true;

  @override
  void initState() {
    super.initState();
    // Simple timer without callbacks
    Timer(const Duration(seconds: 3), () {
      if (mounted) {
        setState(() {
          _showSplash = false;
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Elevia Daily Planner',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFFF8BBD0)),
        useMaterial3: true,
        fontFamily: 'Georgia',
      ),
      // WRAP THE ENTIRE APP in MouseSafeWidget
      home: MouseSafeWidget(
        child: _showSplash ? const SplashScreen() : const DailyPlannerPage(),
      ),
    );
  }
}

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              '624578137_788958753538336_9051384704409831895_n.png',
              width: 200,
              height: 200,
              errorBuilder: (context, error, stackTrace) => const Icon(Icons.logo_dev, size: 100, color: Color(0xFFF8BBD0)),
            ),
            const SizedBox(height: 30),
            const CircularProgressIndicator(
              color: Color(0xFFF8BBD0),
              strokeWidth: 3,
            ),
          ],
        ),
      ),
    );
  }
}

// Rest of your DailyPlannerPage code EXACTLY as you had it originally
class DailyPlannerPage extends StatefulWidget {
  const DailyPlannerPage({super.key});

  @override
  State<DailyPlannerPage> createState() => _DailyPlannerPageState();
}

class _DailyPlannerPageState extends State<DailyPlannerPage> {
  String _selectedMood = '';
  String _selectedDay = '';
  IconData? _selectedWeather;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('Elevia back.jpeg'),
            fit: BoxFit.cover,
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 24.0),
            child: Column(
              children: [
                _buildHeader(),
                const SizedBox(height: 20),
                _buildTopRow(),
                const SizedBox(height: 12),
                _buildSecondRow(),
                const SizedBox(height: 12),
                _buildThirdRow(),
                const SizedBox(height: 12),
                _buildFourthRow(),
                const SizedBox(height: 12),
                _buildBottomRow(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Stack(
      alignment: Alignment.center,
      children: [
        const Text(
          'Daily Planner',
          style: TextStyle(
            fontSize: 48,
            fontFamily: 'Cursive',
            fontWeight: FontWeight.w400,
            color: Color(0xFFC06C84),
            shadows: [Shadow(color: Colors.white, offset: Offset(2, 2), blurRadius: 2)],
          ),
        ),
        Positioned(
          right: 20,
          top: 0,
          child: Icon(Icons.favorite, color: Colors.pinkAccent.shade100, size: 50),
        )
      ],
    );
  }

  Widget _buildTopRow() {
    return Row(
      children: [
        Expanded(
          flex: 3,
          child: _buildSectionBox(
            title: 'Mood',
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _moodButton('😊'), _moodButton('🙂'), _moodButton('😐'), _moodButton('🙁'), _moodButton('😫'),
              ],
            ),
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          flex: 2,
          child: _buildSectionBox(
            title: 'Date:',
            child: Column(
              children: [
                const SizedBox(height: 4),
                const Divider(height: 1, thickness: 1),
                const SizedBox(height: 4),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: ['M', 'T', 'W', 'T', 'F', 'S', 'S'].map((day) => _dayButton(day)).toList(),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          flex: 2,
          child: _buildSectionBox(
            title: 'Weather',
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _weatherButton(Icons.wb_sunny_outlined),
                _weatherButton(Icons.cloud_outlined),
                _weatherButton(Icons.beach_access_outlined),
                _weatherButton(Icons.ac_unit),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _moodButton(String emoji) {
    bool isSelected = _selectedMood == emoji;
    return InkWell(
      onTap: () => setState(() => _selectedMood = emoji),
      borderRadius: BorderRadius.circular(20),
      child: Container(
        padding: const EdgeInsets.all(4),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFFF8BBD0).withOpacity(0.5) : Colors.transparent,
          shape: BoxShape.circle,
        ),
        child: Text(emoji, style: const TextStyle(fontSize: 18)),
      ),
    );
  }

  Widget _dayButton(String day) {
    bool isSelected = _selectedDay == day;
    return InkWell(
      onTap: () => setState(() => _selectedDay = day),
      borderRadius: BorderRadius.circular(10),
      child: Container(
        width: 18, height: 18,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFFF8BBD0) : Colors.transparent,
          border: Border.all(color: const Color(0xFFF8BBD0), width: 0.5),
          shape: BoxShape.circle,
        ),
        child: Text(day, style: TextStyle(fontSize: 9, fontWeight: FontWeight.bold, color: isSelected ? Colors.white : const Color(0xFFC06C84))),
      ),
    );
  }

  Widget _weatherButton(IconData icon) {
    bool isSelected = _selectedWeather == icon;
    return InkWell(
      onTap: () => setState(() => _selectedWeather = icon),
      borderRadius: BorderRadius.circular(20),
      child: Container(
        padding: const EdgeInsets.all(4),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFFF8BBD0).withOpacity(0.5) : Colors.transparent,
          shape: BoxShape.circle,
        ),
        child: Icon(icon, size: 16, color: isSelected ? const Color(0xFFC06C84) : Colors.grey),
      ),
    );
  }

  Widget _buildSecondRow() {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            child: _buildSectionBox(
              title: 'Daily Reflection:',
              height: 140,
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  gradient: LinearGradient(colors: [Colors.blue.shade50, Colors.white], begin: Alignment.topCenter, end: Alignment.bottomCenter),
                ),
                child: const Center(child: Icon(Icons.cloud_queue, color: Colors.white, size: 40)),
              ),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              children: [
                _buildSectionBox(
                  title: 'Hours of sleep:',
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(7, (index) => const Icon(Icons.star_border, size: 14, color: Color(0xFFC06C84))),
                  ),
                ),
                const SizedBox(height: 8),
                Expanded(
                  child: _buildSectionBox(
                    title: 'Schedule',
                    child: Column(
                      children: [
                        const Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Text('Time', style: TextStyle(fontSize: 8)), Text('Activity', style: TextStyle(fontSize: 8))]),
                        const Divider(height: 4),
                        Expanded(child: ListView.separated(
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount: 4,
                          separatorBuilder: (context, index) => const Divider(height: 12),
                          itemBuilder: (context, index) => const SizedBox(height: 8),
                        )),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: _buildSectionBox(
              title: 'Reminder to:',
              height: 140,
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  gradient: LinearGradient(colors: [Colors.orange.shade50, Colors.white], begin: Alignment.topCenter, end: Alignment.bottomCenter),
                ),
                child: const Center(child: Icon(Icons.wb_sunny_outlined, color: Colors.white, size: 40)),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildThirdRow() {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            flex: 1,
            child: Column(
              children: [
                _buildSectionBox(
                  title: 'Water',
                  child: Wrap(spacing: 4, runSpacing: 4, children: List.generate(8, (index) => const Icon(Icons.water_drop_outlined, color: Colors.lightBlue, size: 16))),
                ),
                const SizedBox(height: 8),
                _buildSectionBox(
                  title: 'Exercise',
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text('Workout:', style: TextStyle(fontSize: 9)), Divider(height: 10),
                      Text('Total minutes:', style: TextStyle(fontSize: 9)), Divider(height: 10),
                      Text('Total steps:', style: TextStyle(fontSize: 9)),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            flex: 1,
            child: _buildSectionBox(
              title: 'Schedule (Cont.)',
              height: 200,
              child: ListView.separated(
                physics: const NeverScrollableScrollPhysics(),
                itemCount: 8,
                separatorBuilder: (context, index) => const Divider(height: 16),
                itemBuilder: (context, index) => const SizedBox(height: 10),
              ),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            flex: 1,
            child: _buildSectionBox(
              title: 'To Do',
              height: 200,
              child: ListView.separated(
                physics: const NeverScrollableScrollPhysics(),
                itemCount: 8,
                separatorBuilder: (context, index) => const Divider(height: 16),
                itemBuilder: (context, index) => Row(children: [
                  Container(width: 12, height: 12, decoration: BoxDecoration(border: Border.all(color: Colors.grey.shade400), borderRadius: BorderRadius.circular(2))),
                  const SizedBox(width: 4),
                ]),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFourthRow() {
    return Row(
      children: [
        Expanded(child: _buildSectionBox(title: 'Money tracker', child: Column(children: [_trackerRow('Money in', 'From'), const Divider(height: 1), const SizedBox(height: 15), const Divider(height: 1), _trackerRow('Money out', 'From'), const Divider(height: 1), const SizedBox(height: 15)]))),
        const SizedBox(width: 8),
        Expanded(child: _buildSectionBox(title: 'Today i\'m grateful for:', height: 110, child: Container(decoration: BoxDecoration(borderRadius: BorderRadius.circular(8), gradient: LinearGradient(colors: [Colors.purple.shade50, Colors.white], begin: Alignment.bottomCenter, end: Alignment.topCenter))))),
        const SizedBox(width: 8),
        Expanded(child: _buildSectionBox(title: 'Meal tracker', child: Column(children: [_trackerRow('Breakfast', 'Lunch'), const Divider(height: 1), const SizedBox(height: 15), const Divider(height: 1), _trackerRow('Dinner', 'Snacks'), const Divider(height: 1), const SizedBox(height: 15)]))),
      ],
    );
  }

  Widget _buildBottomRow() {
    return Row(
      children: [
        Expanded(child: _buildSectionBox(title: 'Notes', height: 120, child: Column(children: List.generate(5, (index) => const Divider(height: 18))))),
        const SizedBox(width: 8),
        Expanded(child: _buildSectionBox(title: 'For tomorrow', height: 120, child: Column(children: List.generate(5, (index) => const Divider(height: 18))))),
      ],
    );
  }

  Widget _buildSectionBox({required String title, required Widget child, double? height}) {
    return Container(
      height: height,
      padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 6.0),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.85),
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: const Color(0xFFF8BBD0), width: 1.5),
        boxShadow: [BoxShadow(color: Colors.pink.withOpacity(0.05), blurRadius: 4, offset: const Offset(0, 2))],
      ),
      child: Stack(
        children: [
          const Positioned(top: -2, left: -2, child: Icon(Icons.auto_awesome, size: 10, color: Color(0xFFF8BBD0))),
          const Positioned(top: -2, right: -2, child: Icon(Icons.auto_awesome, size: 10, color: Color(0xFFF8BBD0))),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              const SizedBox(height: 4),
              Center(child: Text(title, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: Color(0xFFC06C84)), textAlign: TextAlign.center)),
              const SizedBox(height: 4),
              Expanded(child: child),
            ],
          ),
        ],
      ),
    );
  }

  Widget _trackerRow(String left, String right) {
    return Row(
      children: [
        Expanded(child: Text(left, style: const TextStyle(fontSize: 8, fontWeight: FontWeight.w600, color: Color(0xFFC06C84)))),
        Container(width: 1, height: 10, color: const Color(0xFFF8BBD0)),
        Expanded(child: Padding(padding: const EdgeInsets.only(left: 4.0), child: Text(right, style: const TextStyle(fontSize: 8, fontWeight: FontWeight.w600, color: Color(0xFFC06C84))))),
      ],
    );
  }
}