import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_app_check/firebase_app_check.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:seatfix_agent/staff_seeder.dart';
import 'package:seatfix_agent/tickets_seeder.dart';
import 'firebase_options.dart';
import 'package:firebase_ai/firebase_ai.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  await FirebaseAppCheck.instance.activate(
    providerAndroid: kDebugMode
        ? const AndroidDebugProvider()
        : const AndroidPlayIntegrityProvider(),
    providerApple: kDebugMode
        ? const AppleDebugProvider()
        : const AppleAppAttestWithDeviceCheckFallbackProvider(),
    providerWeb: kDebugMode
        ? WebDebugProvider()
        : ReCaptchaEnterpriseProvider('your-recaptcha-site-key'),
  );

  await FirebaseAuth.instance.signInAnonymously();

  runApp(const SeatFixApp());
  //runApp(const TempSeedScreen());
}

Future<String> runQuickTestCall() async {
  final model = FirebaseAI.agentPlatform().generativeModel(
    model: 'gemini-3.8-flash',
  );

  final response = await model.generateContent([
    Content.text(
      'Reply in one short sentence: Confirm SeatFix coworking agent is online.',
    ),
  ]);

  return response.text ?? 'No text returned';
}

class SeatFixApp extends StatefulWidget {
  const SeatFixApp({super.key});

  @override
  State<SeatFixApp> createState() => _SeatFixAppState();
}

class _SeatFixAppState extends State<SeatFixApp> {
  String _status = 'SeatFix Firebase Ready';
  bool _loading = false;

  Future<void> _onTestPressed() async {
    setState(() {
      _loading = true;
      _status = 'Calling Gemini...';
    });

    try {
      final result = await runQuickTestCall();
      setState(() => _status = result);
    } catch (e) {
      setState(() => _status = 'Error: $e');
    } finally {
      setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: const Text('SeatFix Agent Test')),
        body: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(_status, textAlign: TextAlign.center),
              const SizedBox(height: 20),

              ElevatedButton(
                onPressed: _loading ? null : _onTestPressed,
                child: Text(_loading ? 'Testing...' : 'Run Quick Test Call'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class TempSeedScreen extends StatefulWidget {
  const TempSeedScreen({super.key});

  @override
  State<TempSeedScreen> createState() => _TempSeedScreenState();
}

class _TempSeedScreenState extends State<TempSeedScreen> {
  bool _isSeedingStaff = false;
  bool _isSeedingTickets = false;
  bool _staffSeeded = false;
  bool _ticketsSeeded = false;

  void _showMessage(String text) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(text)));
  }

  Future<void> _handleSeedStaff() async {
    setState(() => _isSeedingStaff = true);
    try {
      await StaffSeeder.seedOnce();
      if (!mounted) return;
      setState(() => _staffSeeded = true);
      _showMessage('Seeded 20 staff records to Firestore.');
    } catch (e) {
      _showMessage('Staff seed failed: $e');
    } finally {
      if (mounted) {
        setState(() => _isSeedingStaff = false);
      }
    }
  }

  Future<void> _handleSeedTickets() async {
    setState(() => _isSeedingTickets = true);
    try {
      await TicketSeeder.seedOnce();
      if (!mounted) return;
      setState(() => _ticketsSeeded = true);
      _showMessage('Seeded 5 ticket records to Firestore.');
    } catch (e) {
      _showMessage('Ticket seed failed: $e');
    } finally {
      if (mounted) {
        setState(() => _isSeedingTickets = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: const Text('SeatFix Seed Setup')),
        body: Padding(
          padding: const EdgeInsets.all(24),
          child: Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                ElevatedButton(
                  onPressed: (_isSeedingStaff || _staffSeeded)
                      ? null
                      : _handleSeedStaff,
                  child: Text(
                    _isSeedingStaff
                        ? 'Seeding Staff...'
                        : _staffSeeded
                        ? 'Staff Seeded'
                        : 'Seed Staff Data',
                  ),
                ),
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: (_isSeedingTickets || _ticketsSeeded)
                      ? null
                      : _handleSeedTickets,
                  child: Text(
                    _isSeedingTickets
                        ? 'Seeding Tickets...'
                        : _ticketsSeeded
                        ? 'Tickets Seeded'
                        : 'Seed Tickets Data',
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
