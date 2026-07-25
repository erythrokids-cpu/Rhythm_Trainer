import 'package:flutter/material.dart';

import 'controller/trainer_controller.dart';
import 'model/rhythm_library.dart';
import 'model/rhythm_pattern.dart';

void main() {
  runApp(const RhythmTrainerApp());
}

class RhythmTrainerApp extends StatelessWidget {
  const RhythmTrainerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Rhythm Trainer',
      theme: ThemeData(
        brightness: Brightness.dark,
        colorSchemeSeed: Colors.orange,
        useMaterial3: true,
      ),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  final controller = TrainerController();

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: Text(controller.selectedPattern.name),
        centerTitle: true,
      ),

      body: Padding(

        padding: const EdgeInsets.all(20),

        child: Column(

          children: [

            ...RhythmLibrary.all.map((RhythmPattern pattern) {

              final selected =
                  pattern.id == controller.selectedPattern.id;

              return Padding(

                padding: const EdgeInsets.only(bottom: 12),

                child: Card(

                  child: ListTile(

                    leading: Icon(
                      selected
                          ? Icons.radio_button_checked
                          : Icons.radio_button_off,
                    ),

                    title: Text(pattern.name),

                    onTap: () {

                      setState(() {

                        controller.selectPattern(pattern);

                      });

                    },

                  ),

                ),

              );

            }),

            const SizedBox(height: 30),

Text(
  "${controller.bpm.round()} BPM\n"
  "${controller.schedule.events.length} events",
              style: const TextStyle(

                fontSize: 28,

                fontWeight: FontWeight.bold,

              ),

            ),

            Slider(

              min: 40,

              max: 200,

              divisions: 160,

              value: controller.bpm,

              onChanged: (value) {

                setState(() {

                  controller.setBpm(value);

                });

              },

            ),

            const Spacer(),

            FilledButton(
  onPressed: () async {
  if (controller.isPlaying) {
    setState(() {
      controller.stop();
    });
  } else {
    await controller.play();
    setState(() {});
  }
},

              style: FilledButton.styleFrom(

                shape: const CircleBorder(),

                padding: const EdgeInsets.all(28),

              ),

              child: Icon(
  controller.isPlaying
      ? Icons.stop
      : Icons.play_arrow,
                size: 42,
              ),

            ),

            const SizedBox(height: 20),

          ],

        ),

      ),

    );

  }

}