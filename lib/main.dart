import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Gears of War OST',
      theme: ThemeData.dark().copyWith(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.red.shade900),
        scaffoldBackgroundColor: const Color(0xFF101010),
        textTheme: const TextTheme(
          bodyLarge: TextStyle(
            fontFamily: 'Roboto',
            color: Colors.white,
          ),
        ),
      ),
      home: const MyHomePage(),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  final AudioPlayer _audioPlayer = AudioPlayer();
  String? _currentSong;

  // Lista de canciones en orden cronológico (Gears 1 → 5 + Judgment)
  final List<Map<String, String>> gearsSongs = [
    {'label': '🎮 Gears of War (2006)', 'file': 'G1mergenceDay.mp3'},
    {'label': '⚔️ Gears of War 2 (2008)', 'file': 'G2ReturnOfTheOmen.mp3'},
    {'label': '💀 Gears of War 3 (2011)', 'file': 'G3Restless.mp3'},
    {'label': '🔫 Gears of War: Judgment (2013)', 'file': 'GJudgment.mp3'},
    {'label': '🔥 Gears of War 4 (2016)', 'file': 'G4Prologue.mp3'},
    {'label': '🩸 Gears 5 (2019)', 'file': 'G5Family.mp3'},
  ];

  void _playSong(String fileName) async {
    await _audioPlayer.stop();
    await _audioPlayer.play(AssetSource('audio/$fileName'));
    setState(() => _currentSong = fileName);
  }

  void _stopSong() async {
    await _audioPlayer.stop();
    setState(() => _currentSong = null);
  }

  @override
  void dispose() {
    _audioPlayer.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          '🎧 Gears of War OST',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 22,
            color: Colors.white,
          ),
        ),
        centerTitle: true,
        elevation: 8,
        backgroundColor: Colors.red.shade900,
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF1A1A1A), Color(0xFF101010)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            const Text(
              'Selecciona una canción épica:',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w700,
                color: Colors.white,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            Expanded(
              child: ListView.separated(
                itemCount: gearsSongs.length,
                separatorBuilder: (context, index) => const SizedBox(height: 18),
                itemBuilder: (context, index) {
                  final song = gearsSongs[index];
                  final isActive = _currentSong == song['file'];

                  return ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      minimumSize: const Size(double.infinity, 75),
                      backgroundColor: isActive
                          ? Colors.green.shade700
                          : Colors.red.shade800,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                        side: const BorderSide(color: Colors.black, width: 2),
                      ),
                      elevation: 6,
                    ),
                    onPressed: () => _playSong(song['file']!),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          isActive
                              ? Icons.play_circle_fill_rounded
                              : Icons.music_note_rounded,
                          size: 36,
                          color: Colors.white,
                        ),
                        const SizedBox(width: 12),
                        Flexible(
                          child: Text(
                            song['label']!,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _stopSong,
        backgroundColor: Colors.grey.shade800,
        icon: const Icon(Icons.stop_circle_rounded, size: 28),
        label: const Text(
          'Detener',
          style: TextStyle(fontSize: 18),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }
}

