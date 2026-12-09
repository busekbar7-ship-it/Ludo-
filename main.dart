import 'dart:math';
import 'package:flutter/material.dart';

void main() => runApp(const LudoRealApp());

const navy = Color(0xFF172554);
const gold = Color(0xFFFFC857);
const red = Color(0xFFE94B5F);
const green = Color(0xFF20B486);
const blue = Color(0xFF4385F5);
const yellow = Color(0xFFFFC928);

class LudoRealApp extends StatelessWidget {
  const LudoRealApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Ludo Real',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFF5F7FC),
        colorScheme: ColorScheme.fromSeed(seedColor: navy),
        fontFamily: 'Roboto',
      ),
      home: const WelcomeScreen(),
    );
  }
}

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF172554), Color(0xFF3157A4), Color(0xFF6A54B8)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              children: [
                const Spacer(),
                Container(
                  width: 116, height: 116,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(32),
                    boxShadow: const [BoxShadow(color: Colors.black26, blurRadius: 24, offset: Offset(0, 10))],
                  ),
                  child: const Icon(Icons.casino_rounded, size: 76, color: Color(0xFF3157A4)),
                ),
                const SizedBox(height: 22),
                const Text('LUDO REAL', style: TextStyle(color: Colors.white, fontSize: 34, fontWeight: FontWeight.w900, letterSpacing: 2)),
                const SizedBox(height: 8),
                const Text('Roll. Play. Win together.', style: TextStyle(color: Colors.white70, fontSize: 16)),
                const Spacer(),
                SizedBox(
                  width: double.infinity,
                  height: 56,
                  child: FilledButton(
                    style: FilledButton.styleFrom(backgroundColor: gold, foregroundColor: navy, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18))),
                    onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const LoginScreen())),
                    child: const Text('GET STARTED', style: TextStyle(fontWeight: FontWeight.w900, letterSpacing: 1)),
                  ),
                ),
                const SizedBox(height: 18),
                const Text('A new way to enjoy classic Ludo', style: TextStyle(color: Colors.white60, fontSize: 12)),
                const SizedBox(height: 18),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Welcome to Ludo Real'), backgroundColor: Colors.transparent),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SizedBox(height: 24),
            const Text('Let’s get you in the game', style: TextStyle(fontSize: 25, fontWeight: FontWeight.w900, color: navy)),
            const SizedBox(height: 10),
            const Text('Choose how you want to sign in.', style: TextStyle(color: Colors.black54)),
            const SizedBox(height: 32),
            OutlinedButton.icon(
              icon: const Icon(Icons.g_mobiledata, size: 30),
              label: const Text('Continue with Google'),
              style: outlinedStyle(),
              onPressed: () => _showSetupMessage(context, 'Google Sign-In'),
            ),
            const SizedBox(height: 14),
            FilledButton.icon(
              icon: const Icon(Icons.phone_android),
              label: const Text('Continue with Mobile Number'),
              style: FilledButton.styleFrom(backgroundColor: navy, minimumSize: const Size.fromHeight(54), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16))),
              onPressed: () => _showSetupMessage(context, 'Phone OTP Login'),
            ),
            const Spacer(),
            const Text('Authentication will be connected through Firebase in the next setup step.', textAlign: TextAlign.center, style: TextStyle(color: Colors.black45, fontSize: 12)),
          ],
        ),
      ),
    );
  }

  ButtonStyle outlinedStyle() => OutlinedButton.styleFrom(
    minimumSize: const Size.fromHeight(54),
    foregroundColor: navy,
    side: const BorderSide(color: Color(0xFFD8DEEA)),
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
  );

  void _showSetupMessage(BuildContext context, String feature) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('$feature: Firebase configuration is required to activate this feature.')),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('LUDO REAL', style: TextStyle(fontWeight: FontWeight.w900, letterSpacing: 1.2)),
        actions: [IconButton(onPressed: () {}, icon: const Icon(Icons.account_circle_outlined))],
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Container(
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              gradient: const LinearGradient(colors: [navy, Color(0xFF4968C8)]),
              borderRadius: BorderRadius.circular(26),
            ),
            child: const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('READY TO PLAY?', style: TextStyle(color: gold, fontWeight: FontWeight.w900, letterSpacing: 1)),
              SizedBox(height: 8),
              Text('Bring your friends\\nto the Ludo table.', style: TextStyle(color: Colors.white, fontSize: 25, fontWeight: FontWeight.w900)),
              SizedBox(height: 12),
              Text('Classic fun. A fresh experience.', style: TextStyle(color: Colors.white70)),
            ]),
          ),
          const SizedBox(height: 22),
          _ModeCard(title: 'Play Online', subtitle: 'Find players around the world', icon: Icons.public, color: blue, onTap: () => _comingSoon(context)),
          _ModeCard(title: 'Play with Friends', subtitle: 'Create or join a private room', icon: Icons.groups_rounded, color: green, onTap: () => _comingSoon(context)),
          _ModeCard(title: 'Play with Computer', subtitle: 'Practice at your own pace', icon: Icons.smart_toy_outlined, color: red, onTap: () {
            Navigator.push(context, MaterialPageRoute(builder: (_) => const GameScreen()));
          }),
          const SizedBox(height: 12),
          const Center(child: Text('More modes and rewards are coming soon', style: TextStyle(color: Colors.black45, fontSize: 12))),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: 0,
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home_rounded), label: 'Home'),
          NavigationDestination(icon: Icon(Icons.emoji_events_outlined), label: 'Ranking'),
          NavigationDestination(icon: Icon(Icons.person_outline), label: 'Profile'),
        ],
      ),
    );
  }

  void _comingSoon(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Online multiplayer will be enabled after backend setup.')));
  }
}

class _ModeCard extends StatelessWidget {
  final String title, subtitle;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;
  const _ModeCard({required this.title, required this.subtitle, required this.icon, required this.color, required this.onTap});

  @override
  Widget build(BuildContext context) => Card(
    elevation: 0,
    color: Colors.white,
    margin: const EdgeInsets.only(bottom: 13),
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
    child: ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
      leading: Container(width: 52, height: 52, decoration: BoxDecoration(color: color.withOpacity(.12), borderRadius: BorderRadius.circular(16)), child: Icon(icon, color: color, size: 28)),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.w800, color: navy)),
      subtitle: Text(subtitle),
      trailing: const Icon(Icons.arrow_forward_ios_rounded, size: 16),
      onTap: onTap,
    ),
  );
}

class GameScreen extends StatefulWidget {
  const GameScreen({super.key});
  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  int dice = 1;
  int turn = 0;
  final Random random = Random();
  final List<Color> players = [red, green, yellow, blue];

  void rollDice() {
    setState(() {
      dice = random.nextInt(6) + 1;
      if (dice != 6) turn = (turn + 1) % 4;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Classic Ludo')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Text('${['RED', 'GREEN', 'YELLOW', 'BLUE'][turn]} PLAYER TURN', style: TextStyle(color: players[turn], fontWeight: FontWeight.w900, letterSpacing: 1.2)),
            const SizedBox(height: 12),
            Expanded(child: AspectRatio(aspectRatio: 1, child: _LudoBoard())),
            const SizedBox(height: 14),
            Row(
              children: [
                Container(width: 62, height: 62, decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 10)]), child: Center(child: Text('$dice', style: const TextStyle(fontSize: 32, fontWeight: FontWeight.w900, color: navy)))),
                const SizedBox(width: 14),
                Expanded(child: FilledButton.icon(
                  onPressed: rollDice,
                  icon: const Icon(Icons.casino),
                  label: const Text('ROLL DICE'),
                  style: FilledButton.styleFrom(backgroundColor: navy, minimumSize: const Size.fromHeight(58), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16))),
                )),
              ],
            ),
            const SizedBox(height: 8),
            const Text('Starter demo: dice and turn rotation only. Full token movement/rules are next.', style: TextStyle(color: Colors.black45, fontSize: 11), textAlign: TextAlign.center),
          ],
        ),
      ),
    );
  }
}

class _LudoBoard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(7),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(18), boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 14)]),
      child: Column(children: [
        Expanded(child: Row(children: [Expanded(child: _HomeZone(color: red)), Expanded(child: _TrackZone()), Expanded(child: _HomeZone(color: green))])),
        Expanded(child: Row(children: [Expanded(child: _TrackZone()), Expanded(child: _CenterStar()), Expanded(child: _TrackZone())])),
        Expanded(child: Row(children: [Expanded(child: _HomeZone(color: blue)), Expanded(child: _TrackZone()), Expanded(child: _HomeZone(color: yellow))])),
      ]),
    );
  }
}

class _HomeZone extends StatelessWidget {
  final Color color;
  const _HomeZone({required this.color});
  @override
  Widget build(BuildContext context) => Container(
    margin: const EdgeInsets.all(2),
    decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(8)),
    child: Center(child: Container(
      margin: const EdgeInsets.all(12),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(8)),
      child: GridView.count(
        crossAxisCount: 2,
        padding: const EdgeInsets.all(8),
        physics: const NeverScrollableScrollPhysics(),
        children: List.generate(4, (_) => Center(child: Container(width: 20, height: 20, decoration: BoxDecoration(color: color, shape: BoxShape.circle, border: Border.all(color: Colors.white, width: 3))))),
      ),
    )),
  );
}

class _TrackZone extends StatelessWidget {
  @override
  Widget build(BuildContext context) => Container(
    margin: const EdgeInsets.all(2),
    decoration: BoxDecoration(border: Border.all(color: const Color(0xFFE4E8F0)), borderRadius: BorderRadius.circular(4)),
    child: GridView.count(
      crossAxisCount: 3,
      physics: const NeverScrollableScrollPhysics(),
      children: List.generate(9, (i) => Container(
        margin: const EdgeInsets.all(1),
        decoration: BoxDecoration(color: i % 4 == 0 ? const Color(0xFFF0F3F9) : Colors.white, border: Border.all(color: const Color(0xFFF0F1F5), width: .5)),
      )),
    ),
  );
}

class _CenterStar extends StatelessWidget {
  @override
  Widget build(BuildContext context) => Container(
    margin: const EdgeInsets.all(2),
    decoration: BoxDecoration(color: const Color(0xFFF0F3F9), borderRadius: BorderRadius.circular(4)),
    child: const Center(child: Icon(Icons.star_rounded, color: gold, size: 48)),
  );
}
