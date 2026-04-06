import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'dart:async';

void main() {
  runApp(const NebulaFlowApp());
}

class NebulaFlowApp extends StatelessWidget {
  const NebulaFlowApp({super.key});

  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.light,
      ),
    );
    return MaterialApp(
      title: 'NebulaFlow',
      theme: _buildDarkNeonTheme(),
      debugShowCheckedModeBanner: false,
      home: const WelcomeScreen(),
    );
  }

  ThemeData _buildDarkNeonTheme() {
    return ThemeData(
      brightness: Brightness.dark,
      primaryColor: const Color(0xFF00E5FF),
      scaffoldBackgroundColor: const Color(0xFF0A0A0F),
      colorScheme: const ColorScheme.dark(
        primary: Color(0xFF00E5FF),
        secondary: Color(0xFFA855F7),
        surface: Color(0xFF0D0D14),
        background: Color(0xFF0A0A0F),
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        iconTheme: IconThemeData(color: Color(0xFF00E5FF)),
      ),
      cardTheme: CardThemeData(
        color: const Color(0xFF0D0D14),
        elevation: 5,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: const BorderSide(color: Color(0xFF00E5FF), width: 0.5),
        ),
      ),
    );
  }
}

// ============= WELCOME SCREEN =============
class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({super.key});

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _glowController;
  double _logoScale = 0.5;
  double _opacity = 0;

  @override
  void initState() {
    super.initState();
    _glowController = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    )..repeat(reverse: true);
    
    Future.delayed(const Duration(milliseconds: 500), () {
      setState(() {
        _logoScale = 1;
        _opacity = 1;
      });
    });
  }

  @override
  void dispose() {
    _glowController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: RadialGradient(
            center: Alignment.center,
            radius: 1.5,
            colors: [Color(0xFF0D0D14), Color(0xFF0A0A0F)],
          ),
        ),
        child: Center(
          child: AnimatedOpacity(
            duration: const Duration(seconds: 1),
            opacity: _opacity,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                AnimatedScale(
                  duration: const Duration(milliseconds: 800),
                  scale: _logoScale,
                  curve: Curves.elasticOut,
                  child: AnimatedBuilder(
                    animation: _glowController,
                    builder: (context, child) {
                      final glowValue = _glowController.value;
                      return Container(
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: Color.lerp(
                                const Color(0xFF00E5FF),
                                const Color(0xFFA855F7),
                                glowValue,
                              )!.withOpacity(0.6),
                              blurRadius: 30 + (glowValue * 30),
                              spreadRadius: 10,
                            ),
                          ],
                        ),
                        child: const Icon(
                          Icons.auto_awesome,
                          size: 100,
                          color: Color(0xFF00E5FF),
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(height: 40),
                const Text(
                  'NEBULAFLOW',
                  style: TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 2,
                    color: Color(0xFF00E5FF),
                  ),
                ),
                const SizedBox(height: 10),
                const Text(
                  'Your Calm, Intelligent Life OS',
                  style: TextStyle(
                    fontSize: 14,
                    color: Color(0xFFE0F7FA),
                    letterSpacing: 1,
                  ),
                ),
                const SizedBox(height: 60),
                _buildNeonButton(
                  'Get Started',
                  () {
                    Navigator.pushReplacement(
                      context,
                      PageRouteBuilder(
                        pageBuilder: (_, __, ___) => const LoginScreen(),
                        transitionsBuilder: (_, a, __, c) =>
                            FadeTransition(opacity: a, child: c),
                      ),
                    );
                  },
                ),
                const SizedBox(height: 20),
                _buildGlassButton(
                  'Continue as Guest',
                  () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (_) => const MainDashboard()),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildNeonButton(String text, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 200,
        padding: const EdgeInsets.symmetric(vertical: 15),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [Color(0xFF00E5FF), Color(0xFFA855F7)],
          ),
          borderRadius: BorderRadius.circular(30),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFF00E5FF).withOpacity(0.5),
              blurRadius: 15,
              spreadRadius: 2,
            ),
          ],
        ),
        child: const Center(
          child: Text(
            'Get Started',
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildGlassButton(String text, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 200,
        padding: const EdgeInsets.symmetric(vertical: 15),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.1),
          borderRadius: BorderRadius.circular(30),
          border: Border.all(color: Colors.white.withOpacity(0.2)),
        ),
        child: Center(
          child: Text(
            text,
            style: const TextStyle(color: Color(0xFFE0F7FA)),
          ),
        ),
      ),
    );
  }
}

// ============= LOGIN SCREEN =============
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  bool _isLoading = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF0A0A0F), Color(0xFF0D0D14)],
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                IconButton(
                  icon: const Icon(Icons.arrow_back, color: Color(0xFF00E5FF)),
                  onPressed: () => Navigator.pop(context),
                ),
                const SizedBox(height: 40),
                const Text(
                  'Welcome Back',
                  style: TextStyle(
                    fontSize: 36,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF00E5FF),
                  ),
                ),
                const SizedBox(height: 10),
                const Text(
                  'Sign in to continue your journey',
                  style: TextStyle(color: Color(0xFFE0F7FA), fontSize: 14),
                ),
                const SizedBox(height: 40),
                _buildNeonInput(_emailController, 'Email', Icons.email),
                const SizedBox(height: 20),
                _buildNeonInput(_passwordController, 'Password', Icons.lock,
                    obscure: true),
                const SizedBox(height: 10),
                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton(
                    onPressed: () {},
                    child: const Text(
                      'Forgot Password?',
                      style: TextStyle(color: Color(0xFF00E5FF)),
                    ),
                  ),
                ),
                const SizedBox(height: 30),
                _isLoading
                    ? const Center(child: CircularProgressIndicator())
                    : _buildNeonButton('Sign In', _handleLogin),
                const SizedBox(height: 20),
                Row(
                  children: [
                    Expanded(child: Divider(color: Colors.white.withOpacity(0.2))),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Text('OR', style: TextStyle(color: Colors.white.withOpacity(0.5))),
                    ),
                    Expanded(child: Divider(color: Colors.white.withOpacity(0.2))),
                  ],
                ),
                const SizedBox(height: 20),
                _buildSocialButton('Continue with Google', Icons.g_mobiledata),
                const SizedBox(height: 10),
                _buildSocialButton('Continue with Apple', Icons.apple),
                const SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text("Don't have an account? ",
                        style: TextStyle(color: Color(0xFFE0F7FA))),
                    TextButton(
                      onPressed: () {},
                      child: const Text('Sign Up',
                          style: TextStyle(color: Color(0xFF00E5FF))),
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

  Widget _buildNeonInput(TextEditingController controller, String label,
      IconData icon, {bool obscure = false}) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF0D0D14),
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: const Color(0xFF00E5FF).withOpacity(0.3)),
      ),
      child: TextField(
        controller: controller,
        obscureText: obscure,
        style: const TextStyle(color: Colors.white),
        decoration: InputDecoration(
          labelText: label,
          labelStyle: TextStyle(color: const Color(0xFF00E5FF).withOpacity(0.7)),
          prefixIcon: Icon(icon, color: const Color(0xFF00E5FF)),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.all(16),
        ),
      ),
    );
  }

  Widget _buildNeonButton(String text, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 15),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [Color(0xFF00E5FF), Color(0xFFA855F7)],
          ),
          borderRadius: BorderRadius.circular(15),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFF00E5FF).withOpacity(0.5),
              blurRadius: 15,
            ),
          ],
        ),
        child: const Center(
          child: Text('Sign In', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        ),
      ),
    );
  }

  Widget _buildSocialButton(String text, IconData icon) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.05),
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: Colors.white.withOpacity(0.2)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: const Color(0xFF00E5FF), size: 20),
          const SizedBox(width: 10),
          Text(text, style: const TextStyle(color: Color(0xFFE0F7FA))),
        ],
      ),
    );
  }

  void _handleLogin() {
    setState(() => _isLoading = true);
    Future.delayed(const Duration(seconds: 2), () {
      setState(() => _isLoading = false);
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const MainDashboard()),
      );
    });
  }
}

// ============= MAIN DASHBOARD =============
class MainDashboard extends StatefulWidget {
  const MainDashboard({super.key});

  @override
  State<MainDashboard> createState() => _MainDashboardState();
}

class _MainDashboardState extends State<MainDashboard>
    with SingleTickerProviderStateMixin {
  int _selectedIndex = 0;
  late AnimationController _animationController;
  final List<Widget> _pages = [
    const DashboardHome(),
    const PlannerScreen(),
    const HabitsScreen(),
    const NotesScreen(),
    const ExpensesScreen(),
    const FocusScreen(),
    const ProfileScreen(),
  ];

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AnimatedSwitcher(
        duration: const Duration(milliseconds: 300),
        child: _pages[_selectedIndex],
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: const Color(0xFF0D0D14),
          borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFF00E5FF).withOpacity(0.1),
              blurRadius: 10,
            ),
          ],
        ),
        child: BottomNavigationBar(
          currentIndex: _selectedIndex,
          onTap: (index) {
            setState(() => _selectedIndex = index);
            _animationController.forward(from: 0);
          },
          type: BottomNavigationBarType.fixed,
          backgroundColor: Colors.transparent,
          selectedItemColor: const Color(0xFF00E5FF),
          unselectedItemColor: Colors.grey,
          showUnselectedLabels: true,
          elevation: 0,
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.dashboard), label: 'Home'),
            BottomNavigationBarItem(icon: Icon(Icons.calendar_today), label: 'Planner'),
            BottomNavigationBarItem(icon: Icon(Icons.track_changes), label: 'Habits'),
            BottomNavigationBarItem(icon: Icon(Icons.note), label: 'Notes'),
            BottomNavigationBarItem(icon: Icon(Icons.attach_money), label: 'Expenses'),
            BottomNavigationBarItem(icon: Icon(Icons.timer), label: 'Focus'),
            BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
          ],
        ),
      ),
    );
  }
}

// ============= DASHBOARD HOME =============
class DashboardHome extends StatelessWidget {
  const DashboardHome({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF0A0A0F), Color(0xFF0D0D14)],
        ),
      ),
      child: CustomScrollView(
        slivers: [
          const SliverAppBar(
            expandedHeight: 200,
            floating: true,
            backgroundColor: Colors.transparent,
            flexibleSpace: FlexibleSpaceBar(
              title: Text('NebulaFlow',
                  style: TextStyle(color: Color(0xFF00E5FF), fontWeight: FontWeight.bold)),
              background: Center(
                child: Icon(Icons.auto_awesome, size: 80, color: Color(0xFF00E5FF)),
              ),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.all(16),
            sliver: SliverGrid(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                childAspectRatio: 1.2,
              ),
              delegate: SliverChildBuilderDelegate(
                (context, index) {
                  final List<Map<String, dynamic>> items = [
                    {'icon': Icons.calendar_today, 'title': 'Planner', 'color': const Color(0xFF00E5FF)},
                    {'icon': Icons.track_changes, 'title': 'Habits', 'color': const Color(0xFFA855F7)},
                    {'icon': Icons.note, 'title': 'Notes', 'color': const Color(0xFF3B82F6)},
                    {'icon': Icons.attach_money, 'title': 'Expenses', 'color': const Color(0xFF00E5FF)},
                    {'icon': Icons.timer, 'title': 'Focus', 'color': const Color(0xFFA855F7)},
                    {'icon': Icons.auto_awesome, 'title': 'AI Assistant', 'color': const Color(0xFF00E5FF)},
                  ];
                  return _buildGlassCard(
                    icon: items[index]['icon'] as IconData,
                    title: items[index]['title'] as String,
                    color: items[index]['color'] as Color,
                  );
                },
                childCount: 6,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildGlassCard({required IconData icon, required String title, required Color color}) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.05),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color.withOpacity(0.3)),
        boxShadow: [
          BoxShadow(color: color.withOpacity(0.2), blurRadius: 10),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 40, color: color),
          const SizedBox(height: 10),
          Text(title, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}

// ============= PLANNER SCREEN =============
class PlannerScreen extends StatefulWidget {
  const PlannerScreen({super.key});

  @override
  State<PlannerScreen> createState() => _PlannerScreenState();
}

class _PlannerScreenState extends State<PlannerScreen> {
  final List<Map<String, dynamic>> _tasks = [];
  final TextEditingController _taskController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Smart Planner', style: TextStyle(color: Color(0xFF00E5FF))),
        actions: [
          IconButton(
            icon: const Icon(Icons.auto_awesome, color: Color(0xFF00E5FF)),
            onPressed: () => _showAIDialog(),
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Expanded(
                  child: Container(
                    decoration: BoxDecoration(
                      color: const Color(0xFF0D0D14),
                      borderRadius: BorderRadius.circular(15),
                      border: Border.all(color: const Color(0xFF00E5FF).withOpacity(0.3)),
                    ),
                    child: TextField(
                      controller: _taskController,
                      style: const TextStyle(color: Colors.white),
                      decoration: const InputDecoration(
                        hintText: 'Add a new task...',
                        hintStyle: TextStyle(color: Colors.grey),
                        border: InputBorder.none,
                        contentPadding: EdgeInsets.all(16),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                _buildNeonIconButton(Icons.add, () {
                  if (_taskController.text.isNotEmpty) {
                    setState(() {
                      _tasks.add({
                        'title': _taskController.text,
                        'completed': false,
                        'priority': 'medium',
                      });
                      _taskController.clear();
                    });
                  }
                }),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: _tasks.length,
              itemBuilder: (context, index) {
                final Map<String, dynamic> task = _tasks[index];
                return _buildTaskCard(task, index);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTaskCard(Map<String, dynamic> task, int index) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF0D0D14),
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: const Color(0xFF00E5FF).withOpacity(0.3)),
      ),
      child: Row(
        children: [
          Checkbox(
            value: task['completed'],
            onChanged: (bool? value) {
              setState(() => task['completed'] = value);
            },
            activeColor: const Color(0xFF00E5FF),
          ),
          Expanded(
            child: Text(
              task['title'],
              style: TextStyle(
                color: task['completed'] == true ? Colors.grey : Colors.white,
                decoration: task['completed'] == true ? TextDecoration.lineThrough : null,
              ),
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: _getPriorityColor(task['priority']).withOpacity(0.2),
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: _getPriorityColor(task['priority'])),
            ),
            child: Text(task['priority'], style: TextStyle(color: _getPriorityColor(task['priority']))),
          ),
        ],
      ),
    );
  }

  Color _getPriorityColor(String priority) {
    if (priority == 'high') {
      return Colors.red;
    } else if (priority == 'medium') {
      return const Color(0xFF00E5FF);
    } else {
      return Colors.green;
    }
  }

  Widget _buildNeonIconButton(IconData icon, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          gradient: const LinearGradient(colors: [Color(0xFF00E5FF), Color(0xFFA855F7)]),
          borderRadius: BorderRadius.circular(15),
        ),
        child: Icon(icon, color: Colors.white),
      ),
    );
  }

  void _showAIDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: const Color(0xFF0D0D14),
          title: const Text('AI Suggestion', style: TextStyle(color: Color(0xFF00E5FF))),
          content: const Text('Based on your schedule, I recommend focusing on high-priority tasks first thing in the morning.', style: TextStyle(color: Colors.white)),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Got it', style: TextStyle(color: Color(0xFF00E5FF))),
            ),
          ],
        );
      },
    );
  }
}

// ============= HABITS SCREEN =============
class HabitsScreen extends StatefulWidget {
  const HabitsScreen({super.key});

  @override
  State<HabitsScreen> createState() => _HabitsScreenState();
}

class _HabitsScreenState extends State<HabitsScreen> {
  final List<Map<String, dynamic>> _habits = [
    {'name': 'Meditation', 'streak': 5, 'completed': false, 'color': const Color(0xFF00E5FF)},
    {'name': 'Exercise', 'streak': 3, 'completed': false, 'color': const Color(0xFFA855F7)},
    {'name': 'Reading', 'streak': 7, 'completed': false, 'color': const Color(0xFF3B82F6)},
    {'name': 'Water', 'streak': 12, 'completed': false, 'color': const Color(0xFF00E5FF)},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Habit Tracker', style: TextStyle(color: Color(0xFF00E5FF))),
        actions: [
          IconButton(
            icon: const Icon(Icons.auto_awesome, color: Color(0xFF00E5FF)),
            onPressed: () => _showAIHabitSuggestion(),
          ),
        ],
      ),
      body: Column(
        children: [
          _buildStreakCard(),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: _habits.length,
              itemBuilder: (context, index) => _buildHabitCard(_habits[index], index),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStreakCard() {
    int totalStreak = 0;
    for (int i = 0; i < _habits.length; i++) {
      totalStreak = totalStreak + (_habits[i]['streak'] as int);
    }
    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(colors: [Color(0xFF00E5FF), Color(0xFFA855F7)]),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(color: const Color(0xFF00E5FF).withOpacity(0.3), blurRadius: 15),
        ],
      ),
      child: Column(
        children: [
          const Text('Total Streak', style: TextStyle(color: Colors.white, fontSize: 16)),
          const SizedBox(height: 10),
          Text('$totalStreak days', style: const TextStyle(color: Colors.white, fontSize: 32, fontWeight: FontWeight.bold)),
          LinearProgressIndicator(
            value: totalStreak / 30,
            backgroundColor: Colors.white.withOpacity(0.3),
            color: Colors.white,
          ),
        ],
      ),
    );
  }

  Widget _buildHabitCard(Map<String, dynamic> habit, int index) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF0D0D14),
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: (habit['color'] as Color).withOpacity(0.5)),
      ),
      child: Row(
        children: [
          Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: habit['color'], width: 2),
            ),
            child: Center(
              child: Text(
                '${habit['streak']}',
                style: TextStyle(color: habit['color'], fontWeight: FontWeight.bold),
              ),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(habit['name'], style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                Text('${habit['streak']} day streak', style: const TextStyle(color: Colors.grey, fontSize: 12)),
              ],
            ),
          ),
          Checkbox(
            value: habit['completed'],
            onChanged: (bool? value) {
              setState(() {
                habit['completed'] = value;
                if (value == true) {
                  habit['streak'] = (habit['streak'] as int) + 1;
                }
              });
            },
            activeColor: habit['color'],
          ),
        ],
      ),
    );
  }

  void _showAIHabitSuggestion() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: const Color(0xFF0D0D14),
          title: const Text('AI Habit Suggestion', style: TextStyle(color: Color(0xFF00E5FF))),
          content: const Text('Based on your activity, try adding "Journaling" to your daily routine. It improves mental clarity by 40 percent!', style: TextStyle(color: Colors.white)),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Add', style: TextStyle(color: Color(0xFF00E5FF))),
            ),
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Later', style: TextStyle(color: Colors.grey)),
            ),
          ],
        );
      },
    );
  }
}

// ============= NOTES SCREEN =============
class NotesScreen extends StatefulWidget {
  const NotesScreen({super.key});

  @override
  State<NotesScreen> createState() => _NotesScreenState();
}

class _NotesScreenState extends State<NotesScreen> {
  final List<Map<String, dynamic>> _notes = [];
  final TextEditingController _noteController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Notes', style: TextStyle(color: Color(0xFF00E5FF))),
        actions: [
          IconButton(
            icon: const Icon(Icons.auto_awesome, color: Color(0xFF00E5FF)),
            onPressed: () => _showAISummaryDialog(),
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Container(
              decoration: BoxDecoration(
                color: const Color(0xFF0D0D14),
                borderRadius: BorderRadius.circular(15),
                border: Border.all(color: const Color(0xFF00E5FF).withOpacity(0.3)),
              ),
              child: TextField(
                controller: _noteController,
                maxLines: 3,
                style: const TextStyle(color: Colors.white),
                decoration: const InputDecoration(
                  hintText: 'Write your note here...',
                  hintStyle: TextStyle(color: Colors.grey),
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.all(16),
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                Expanded(
                  child: _buildNeonButton('Save Note', () {
                    if (_noteController.text.isNotEmpty) {
                      setState(() {
                        _notes.insert(0, {
                          'content': _noteController.text,
                          'date': DateTime.now(),
                        });
                        _noteController.clear();
                      });
                    }
                  }),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: _notes.length,
              itemBuilder: (context, index) => _buildNoteCard(_notes[index], index),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNoteCard(Map<String, dynamic> note, int index) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF0D0D14),
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: const Color(0xFF00E5FF).withOpacity(0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            note['content'],
            style: const TextStyle(color: Colors.white),
          ),
          const SizedBox(height: 8),
          Text(
            _formatDate(note['date']),
            style: const TextStyle(color: Colors.grey, fontSize: 12),
          ),
        ],
      ),
    );
  }

  Widget _buildNeonButton(String text, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          gradient: const LinearGradient(colors: [Color(0xFF00E5FF), Color(0xFFA855F7)]),
          borderRadius: BorderRadius.circular(15),
        ),
        child: Center(
          child: Text(text, style: const TextStyle(color: Colors.white)),
        ),
      ),
    );
  }

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year} ${date.hour}:${date.minute}';
  }

  void _showAISummaryDialog() {
    if (_notes.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('No notes to summarize')),
      );
      return;
    }
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: const Color(0xFF0D0D14),
          title: const Text('AI Summary', style: TextStyle(color: Color(0xFF00E5FF))),
          content: Text(
            'You have ${_notes.length} notes. Your latest note: "${_notes.first['content']}"',
            style: const TextStyle(color: Colors.white),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Close', style: TextStyle(color: Color(0xFF00E5FF))),
            ),
          ],
        );
      },
    );
  }
}

// ============= EXPENSES SCREEN =============
class ExpensesScreen extends StatefulWidget {
  const ExpensesScreen({super.key});

  @override
  State<ExpensesScreen> createState() => _ExpensesScreenState();
}

class _ExpensesScreenState extends State<ExpensesScreen> {
  final List<Map<String, dynamic>> _expenses = [];
  final TextEditingController _amountController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();
  String _selectedCategory = 'Food';
  double _totalExpenses = 0;
  double _budget = 1000;

  final List<String> _categories = ['Food', 'Transport', 'Entertainment', 'Bills', 'Shopping', 'Health'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Expense Manager', style: TextStyle(color: Color(0xFF00E5FF))),
        actions: [
          IconButton(
            icon: const Icon(Icons.auto_awesome, color: Color(0xFF00E5FF)),
            onPressed: () => _showAIOptimization(),
          ),
        ],
      ),
      body: Column(
        children: [
          _buildBudgetCard(),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Container(
              decoration: BoxDecoration(
                color: const Color(0xFF0D0D14),
                borderRadius: BorderRadius.circular(15),
                border: Border.all(color: const Color(0xFF00E5FF).withOpacity(0.3)),
              ),
              child: Column(
                children: [
                  TextField(
                    controller: _amountController,
                    keyboardType: TextInputType.number,
                    style: const TextStyle(color: Colors.white),
                    decoration: const InputDecoration(
                      hintText: 'Amount',
                      hintStyle: TextStyle(color: Colors.grey),
                      border: InputBorder.none,
                      contentPadding: EdgeInsets.all(16),
                    ),
                  ),
                  Divider(color: Colors.white.withOpacity(0.1)),
                  TextField(
                    controller: _descriptionController,
                    style: const TextStyle(color: Colors.white),
                    decoration: const InputDecoration(
                      hintText: 'Description',
                      hintStyle: TextStyle(color: Colors.grey),
                      border: InputBorder.none,
                      contentPadding: EdgeInsets.all(16),
                    ),
                  ),
                  Divider(color: Colors.white.withOpacity(0.1)),
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: DropdownButtonFormField<String>(
                      value: _selectedCategory,
                      dropdownColor: const Color(0xFF0D0D14),
                      style: const TextStyle(color: Colors.white),
                      decoration: const InputDecoration(
                        border: InputBorder.none,
                      ),
                      items: _categories.map((String category) {
                        return DropdownMenuItem<String>(
                          value: category,
                          child: Text(category),
                        );
                      }).toList(),
                      onChanged: (String? value) {
                        setState(() => _selectedCategory = value!);
                      },
                    ),
                  ),
                  _buildNeonButton('Add Expense', _addExpense),
                ],
              ),
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: _expenses.length,
              itemBuilder: (context, index) => _buildExpenseCard(_expenses[index], index),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBudgetCard() {
    double percentage = _totalExpenses / _budget;
    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(colors: [Color(0xFF00E5FF), Color(0xFFA855F7)]),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Budget', style: TextStyle(color: Colors.white)),
              Text('\$${_budget.toStringAsFixed(0)}', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Spent', style: TextStyle(color: Colors.white)),
              Text('\$${_totalExpenses.toStringAsFixed(2)}', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
            ],
          ),
          const SizedBox(height: 10),
          LinearProgressIndicator(
            value: percentage > 1 ? 1 : percentage,
            backgroundColor: Colors.white.withOpacity(0.3),
            color: percentage > 0.8 ? Colors.red : Colors.white,
          ),
        ],
      ),
    );
  }

  Widget _buildExpenseCard(Map<String, dynamic> expense, int index) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF0D0D14),
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: const Color(0xFF00E5FF).withOpacity(0.3)),
      ),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: const Color(0xFF00E5FF).withOpacity(0.1),
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Icon(Icons.attach_money, color: Color(0xFF00E5FF)),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(expense['description'], style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                Text(expense['category'], style: const TextStyle(color: Colors.grey, fontSize: 12)),
              ],
            ),
          ),
          Text(
            '\$${expense['amount']}',
            style: const TextStyle(color: Color(0xFF00E5FF), fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }

  Widget _buildNeonButton(String text, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          gradient: const LinearGradient(colors: [Color(0xFF00E5FF), Color(0xFFA855F7)]),
          borderRadius: BorderRadius.circular(15),
        ),
        child: Center(
          child: Text(text, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        ),
      ),
    );
  }

  void _addExpense() {
    if (_amountController.text.isNotEmpty && _descriptionController.text.isNotEmpty) {
      double amount = double.parse(_amountController.text);
      setState(() {
        _expenses.insert(0, {
          'amount': amount,
          'description': _descriptionController.text,
          'category': _selectedCategory,
          'date': DateTime.now(),
        });
        _totalExpenses = _totalExpenses + amount;
        _amountController.clear();
        _descriptionController.clear();
      });
    }
  }

  void _showAIOptimization() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: const Color(0xFF0D0D14),
          title: const Text('AI Spending Insights', style: TextStyle(color: Color(0xFF00E5FF))),
          content: const Text('You spent 30 percent more on Food this month. Consider meal prepping to save 150 dollars!', style: TextStyle(color: Colors.white)),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Thanks', style: TextStyle(color: Color(0xFF00E5FF))),
            ),
          ],
        );
      },
    );
  }
}

// ============= FOCUS SCREEN =============
class FocusScreen extends StatefulWidget {
  const FocusScreen({super.key});

  @override
  State<FocusScreen> createState() => _FocusScreenState();
}

class _FocusScreenState extends State<FocusScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _breathingController;
  int _secondsRemaining = 25 * 60;
  Timer? _timer;
  bool _isTimerRunning = false;
  int _completedSessions = 0;

  @override
  void initState() {
    super.initState();
    _breathingController = AnimationController(
      duration: const Duration(seconds: 4),
      vsync: this,
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _breathingController.dispose();
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Focus Mode', style: TextStyle(color: Color(0xFF00E5FF))),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AnimatedBuilder(
              animation: _breathingController,
              builder: (BuildContext context, Widget? child) {
                final double scale = 0.8 + (_breathingController.value * 0.4);
                return Transform.scale(
                  scale: scale,
                  child: Container(
                    width: 200,
                    height: 200,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: const RadialGradient(
                        colors: [Color(0xFF00E5FF), Color(0xFFA855F7)],
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: const Color(0xFF00E5FF).withOpacity(0.5),
                          blurRadius: 30,
                          spreadRadius: 10,
                        ),
                      ],
                    ),
                    child: Center(
                      child: Text(
                        _formatTime(_secondsRemaining),
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 32,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
            const SizedBox(height: 40),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _buildControlButton(
                  _isTimerRunning ? Icons.pause : Icons.play_arrow,
                  _toggleTimer,
                ),
                const SizedBox(width: 20),
                _buildControlButton(Icons.refresh, _resetTimer),
              ],
            ),
            const SizedBox(height: 40),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFF0D0D14),
                borderRadius: BorderRadius.circular(15),
              ),
              child: Column(
                children: [
                  const Text('Productivity Score', style: TextStyle(color: Colors.white)),
                  const SizedBox(height: 10),
                  Text(
                    '${(_completedSessions * 10).clamp(0, 100)}',
                    style: const TextStyle(
                      color: Color(0xFF00E5FF),
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  LinearProgressIndicator(
                    value: (_completedSessions * 10) / 100,
                    backgroundColor: Colors.white.withOpacity(0.1),
                    color: const Color(0xFF00E5FF),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildControlButton(IconData icon, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          gradient: const LinearGradient(colors: [Color(0xFF00E5FF), Color(0xFFA855F7)]),
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: const Color(0xFF00E5FF).withOpacity(0.5),
              blurRadius: 15,
            ),
          ],
        ),
        child: Icon(icon, color: Colors.white, size: 32),
      ),
    );
  }

  String _formatTime(int seconds) {
    int minutes = seconds ~/ 60;
    int remainingSeconds = seconds % 60;
    return '${minutes.toString().padLeft(2, '0')}:${remainingSeconds.toString().padLeft(2, '0')}';
  }

  void _toggleTimer() {
    if (_isTimerRunning) {
      _timer?.cancel();
    } else {
      _timer = Timer.periodic(const Duration(seconds: 1), (Timer timer) {
        if (_secondsRemaining > 0) {
          setState(() => _secondsRemaining--);
        } else {
          _timerComplete();
        }
      });
    }
    setState(() => _isTimerRunning = !_isTimerRunning);
  }

  void _resetTimer() {
    _timer?.cancel();
    setState(() {
      _secondsRemaining = 25 * 60;
      _isTimerRunning = false;
    });
  }

  void _timerComplete() {
    _timer?.cancel();
    setState(() {
      _isTimerRunning = false;
      _completedSessions++;
      _secondsRemaining = 25 * 60;
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Focus session completed! Great job!')),
    );
  }
}

// ============= PROFILE SCREEN =============
class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  bool _isPremium = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appB
