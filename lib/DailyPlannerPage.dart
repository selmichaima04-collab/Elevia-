import 'package:flutter/material.dart';

class DailyPlannerPage extends StatefulWidget {
  const DailyPlannerPage({super.key});

  @override
  State<DailyPlannerPage> createState() => _DailyPlannerPageState();
}

class _DailyPlannerPageState extends State<DailyPlannerPage> {
  String _selectedMood = '';
  String _selectedDay = '';
  IconData? _selectedWeather;
  int _sleepHours = 0;
  int _waterGlasses = 0;

  final TextEditingController _reflectionController = TextEditingController();
  final TextEditingController _gratefulController = TextEditingController();
  final TextEditingController _notesController = TextEditingController();
  final TextEditingController _tomorrowController = TextEditingController();

  final List<bool> _todoStates = List.generate(9, (_) => false);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/elevia_back.jpeg'),
            fit: BoxFit.cover,
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 20.0),
            child: Column(
              children: [
                _buildHeader(),
                const SizedBox(height: 16),
                _buildTopRow(),
                const SizedBox(height: 12),
                _buildSecondRow(),
                const SizedBox(height: 12),
                _buildThirdRow(),
                const SizedBox(height: 12),
                _buildFourthRow(),
                const SizedBox(height: 12),
                _buildBottomRow(),
                const SizedBox(height: 40),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Column(
      children: [
        const Text(
          'Daily Planner',
          style: TextStyle(
            fontSize: 42,
            fontFamily: 'Cursive',
            fontWeight: FontWeight.bold,
            color: Color(0xFFC06C84),
            shadows: [Shadow(color: Colors.white, offset: Offset(2, 2), blurRadius: 2)],
          ),
        ),
        Align(
          alignment: Alignment.topRight,
          child: Padding(
            padding: const EdgeInsets.only(right: 10),
            child: Icon(Icons.favorite, color: Colors.pinkAccent.shade100, size: 30),
          ),
        )
      ],
    );
  }

  Widget _buildTopRow() {
    return Row(
      children: [
        Expanded(
          flex: 4,
          child: _buildSectionBox(
            title: 'Mood',
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: ['😊', '🙂', '😐', '🙁', '😫']
                    .map((e) => GestureDetector(
                          onTap: () => setState(() => _selectedMood = e),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 2),
                            child: Text(e,
                                style: TextStyle(
                                    fontSize: 18,
                                    backgroundColor: _selectedMood == e ? Colors.pink.shade50 : null)),
                          ),
                        ))
                    .toList(),
              ),
            ),
          ),
        ),
        const SizedBox(width: 6),
        Expanded(
          flex: 3,
          child: _buildSectionBox(
            title: 'Date:',
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: ['M', 'T', 'W', 'T', 'F', 'S', 'S']
                    .map((e) => GestureDetector(
                          onTap: () => setState(() => _selectedDay = e),
                          child: Container(
                            padding: const EdgeInsets.all(2),
                            margin: const EdgeInsets.symmetric(horizontal: 1),
                            decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: _selectedDay == e ? const Color(0xFFF8BBD0) : null),
                            child: Text(e,
                                style: TextStyle(
                                    fontSize: 8,
                                    fontWeight: FontWeight.bold,
                                    color: _selectedDay == e ? Colors.white : Colors.black)),
                          ),
                        ))
                    .toList(),
              ),
            ),
          ),
        ),
        const SizedBox(width: 6),
        Expanded(
          flex: 3,
          child: _buildSectionBox(
            title: 'Weather',
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Icons.wb_sunny_outlined,
                  Icons.cloud_outlined,
                  Icons.beach_access_outlined,
                  Icons.ac_unit
                ].map((e) => GestureDetector(
                          onTap: () => setState(() => _selectedWeather = e),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 2),
                            child: Icon(e,
                                size: 16,
                                color: _selectedWeather == e ? const Color(0xFFC06C84) : Colors.grey),
                          ),
                        ))
                    .toList(),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSecondRow() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          flex: 3,
          child: _buildSectionBox(
            title: 'Daily Reflection:',
            height: 140,
            child: _buildPaddedTextField(_reflectionController, maxLines: 5),
          ),
        ),
        const SizedBox(width: 6),
        Expanded(
          flex: 4,
          child: _buildSectionBox(
            title: 'Hours of sleep:',
            height: 140,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text('Sleep Hours', style: TextStyle(fontSize: 8, fontWeight: FontWeight.bold, color: Color(0xFFC06C84))),
                const SizedBox(height: 8),
                FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(
                      8,
                      (i) => GestureDetector(
                        onTap: () => setState(() => _sleepHours = i + 1),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 1),
                          child: Column(
                            children: [
                              Icon(Icons.brightness_2_outlined,
                                  size: 16, color: i < _sleepHours ? const Color(0xFFC06C84) : Colors.grey.shade300),
                              Text('${i + 1}', style: TextStyle(fontSize: 7, color: i < _sleepHours ? const Color(0xFFC06C84) : Colors.grey)),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(width: 6),
        Expanded(
          flex: 3,
          child: _buildSectionBox(
            title: 'Reminder to:',
            height: 140,
            child: _buildPaddedTextField(TextEditingController(), maxLines: 6),
          ),
        ),
      ],
    );
  }

  Widget _buildThirdRow() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          flex: 3,
          child: Column(
            children: [
              _buildSectionBox(
                title: 'Water',
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Wrap(
                    children: List.generate(
                      8,
                      (i) => GestureDetector(
                        onTap: () => setState(() => _waterGlasses = i + 1),
                        child: Icon(i < _waterGlasses ? Icons.water_drop : Icons.water_drop_outlined,
                            color: Colors.blue, size: 16),
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 8),
              _buildSectionBox(
                title: 'Exercise',
                child: Column(
                  children: [
                    _buildExerciseItem('Workout:'),
                    const SizedBox(height: 4),
                    _buildExerciseItem('Mins:'),
                    const SizedBox(height: 4),
                    _buildExerciseItem('Steps:'),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: 6),
        Expanded(
          flex: 4,
          child: _buildSectionBox(
            title: 'Schedule',
            height: 250,
            child: Column(
              children: [
                const Row(
                  children: [
                    SizedBox(width: 35, child: Center(child: Text('Time', style: TextStyle(fontSize: 8, fontWeight: FontWeight.bold)))),
                    SizedBox(width: 1, height: 12, child: DecoratedBox(decoration: BoxDecoration(color: Color(0xFFF8BBD0)))),
                    Expanded(child: Center(child: Text('Activity', style: TextStyle(fontSize: 8, fontWeight: FontWeight.bold)))),
                  ],
                ),
                const Divider(height: 1, color: Color(0xFFF8BBD0)),
                Expanded(
                  child: ListView.builder(
                    padding: EdgeInsets.zero,
                    shrinkWrap: true,
                    itemCount: 10,
                    itemBuilder: (context, index) => Container(
                      height: 22,
                      decoration: const BoxDecoration(border: Border(bottom: BorderSide(color: Color(0xFFF8BBD0), width: 0.3))),
                      child: Row(
                        children: [
                          const SizedBox(width: 35, child: TextField(textAlign: TextAlign.center, style: TextStyle(fontSize: 8), decoration: InputDecoration(border: InputBorder.none, contentPadding: EdgeInsets.zero))),
                          Container(width: 0.5, color: const Color(0xFFF8BBD0)),
                          const Expanded(child: TextField(textAlign: TextAlign.center, style: TextStyle(fontSize: 8), decoration: InputDecoration(border: InputBorder.none, contentPadding: EdgeInsets.zero))),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(width: 6),
        Expanded(
          flex: 3,
          child: _buildSectionBox(
            title: 'To Do',
            height: 250,
            child: ListView.builder(
              padding: EdgeInsets.zero,
              shrinkWrap: true,
              itemCount: 8,
              itemBuilder: (context, index) => Container(
                margin: const EdgeInsets.only(bottom: 4),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(6),
                  border: Border.all(color: const Color(0xFFF8BBD0), width: 1),
                ),
                child: Row(
                  children: [
                    const SizedBox(width: 4),
                    GestureDetector(
                      onTap: () => setState(() => _todoStates[index] = !_todoStates[index]),
                      child: Container(
                        width: 14, height: 14,
                        decoration: BoxDecoration(
                          border: Border.all(color: const Color(0xFFC06C84), width: 1),
                          borderRadius: BorderRadius.circular(4),
                          color: _todoStates[index] ? const Color(0xFFF8BBD0) : Colors.transparent,
                        ),
                        child: _todoStates[index] ? const Icon(Icons.check, size: 10, color: Colors.white) : null,
                      ),
                    ),
                    const SizedBox(width: 4),
                    const Expanded(child: SizedBox(height: 24, child: TextField(textAlign: TextAlign.center, decoration: InputDecoration(border: InputBorder.none, contentPadding: EdgeInsets.zero), style: TextStyle(fontSize: 8)))),
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildExerciseItem(String label) {
    return Container(
      decoration: BoxDecoration(border: Border.all(color: const Color(0xFFF8BBD0)), borderRadius: BorderRadius.circular(6)),
      padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 1),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: const TextStyle(fontSize: 7, fontWeight: FontWeight.w600)),
          const SizedBox(height: 16, child: TextField(textAlign: TextAlign.center, style: TextStyle(fontSize: 8), decoration: InputDecoration(border: InputBorder.none, contentPadding: EdgeInsets.zero))),
        ],
      ),
    );
  }

  Widget _buildFourthRow() {
    return Row(
      children: [
        Expanded(
          flex: 1,
          child: _buildSectionBox(
            title: 'Money Tracker',
            height: 120,
            child: Column(
              children: [
                Expanded(
                  child: Row(
                    children: [
                      _buildMoneyCell('In'),
                      const VerticalDivider(width: 1, color: Color(0xFFF8BBD0)),
                      _buildMoneyCell('From'),
                    ],
                  ),
                ),
                const Divider(height: 1, color: Color(0xFFF8BBD0)),
                Expanded(
                  child: Row(
                    children: [
                      _buildMoneyCell('Out'),
                      const VerticalDivider(width: 1, color: Color(0xFFF8BBD0)),
                      _buildMoneyCell('From'),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(width: 6),
        Expanded(
          flex: 1,
          child: _buildSectionBox(
            title: 'Grateful',
            height: 120,
            child: _buildPaddedTextField(_gratefulController, maxLines: 4),
          ),
        ),
        const SizedBox(width: 6),
        Expanded(
          flex: 1,
          child: _buildSectionBox(
            title: 'Meals',
            height: 120,
            child: Row(
              children: [
                _buildMealSection('B'),
                const VerticalDivider(width: 4, color: Color(0xFFF8BBD0)),
                _buildMealSection('L'),
                const VerticalDivider(width: 4, color: Color(0xFFF8BBD0)),
                _buildMealSection('D'),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildMoneyCell(String title) {
    return Expanded(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(title, style: const TextStyle(fontSize: 7, color: Color(0xFFC06C84), fontWeight: FontWeight.bold)),
          const Expanded(child: TextField(maxLines: null, textAlign: TextAlign.center, decoration: InputDecoration(border: InputBorder.none, contentPadding: EdgeInsets.zero), style: TextStyle(fontSize: 8))),
        ],
      ),
    );
  }

  Widget _buildMealSection(String title) {
    return Expanded(
      child: Column(
        children: [
          Text(title, style: const TextStyle(fontSize: 7, fontStyle: FontStyle.italic, color: Color(0xFFC06C84))),
          const Expanded(child: TextField(maxLines: null, textAlign: TextAlign.center, decoration: InputDecoration(border: InputBorder.none, contentPadding: EdgeInsets.zero), style: TextStyle(fontSize: 8))),
        ],
      ),
    );
  }

  Widget _buildBottomRow() {
    return Row(
      children: [
        Expanded(
          child: _buildSectionBox(
            title: 'Notes',
            height: 120,
            child: _buildPaddedTextField(_notesController, maxLines: 5),
          ),
        ),
        const SizedBox(width: 6),
        Expanded(
          child: _buildSectionBox(
            title: 'Tomorrow',
            height: 120,
            child: _buildPaddedTextField(_tomorrowController, maxLines: 5),
          ),
        ),
      ],
    );
  }

  Widget _buildSectionBox({required String title, required Widget child, double? height}) {
    return Container(
      height: height,
      padding: const EdgeInsets.all(6.0),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.85),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFF8BBD0), width: 1.2),
        boxShadow: [
          BoxShadow(color: Colors.pink.withOpacity(0.05), blurRadius: 4, offset: const Offset(0, 2))
        ],
      ),
      child: Stack(
        children: [
          const Positioned(top: -2, left: -2, child: Icon(Icons.auto_awesome, size: 8, color: Color(0xFFF8BBD0))),
          const Positioned(top: -2, right: -2, child: Icon(Icons.auto_awesome, size: 8, color: Color(0xFFF8BBD0))),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Center(
                child: Text(
                  title,
                  style: const TextStyle(
                      fontSize: 9, fontWeight: FontWeight.bold, color: Color(0xFFC06C84)),
                ),
              ),
              const SizedBox(height: 2),
              height != null ? Expanded(child: child) : child,
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildPaddedTextField(TextEditingController controller, {int maxLines = 1}) {
    return TextField(
      controller: controller,
      maxLines: maxLines,
      textAlign: TextAlign.center,
      style: const TextStyle(fontSize: 8),
      decoration: const InputDecoration(
        isDense: true,
        border: InputBorder.none,
        contentPadding: EdgeInsets.zero,
        hintText: '...',
        hintStyle: TextStyle(fontSize: 7, color: Colors.grey),
      ),
    );
  }
}
