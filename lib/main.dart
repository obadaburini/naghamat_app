import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';

void main() {
  runApp(const MusicWidget());
}

class MusicWidget extends StatelessWidget {
  const MusicWidget({super.key});

  static final AudioPlayer player = AudioPlayer();

  void playMusic(int musicNumber) {
    player.play(AssetSource('music-$musicNumber.mp3'));
  }

  Expanded myButton(int musicNumber, Color buttonColor, String buttonText) {
  return Expanded(
    child: InkWell(
      onTap: () {
        playMusic(musicNumber);
      },
      child: Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          border: Border(
            bottom: BorderSide(color: Colors.grey, width: 0.5),
          ),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 20.0),
        child: Row(
          children: [
            Icon(
              Icons.music_note,
              color: buttonColor,
            ),
            const SizedBox(width: 20),
            Text(
              buttonText,
              style: TextStyle(
                color: buttonColor,
                fontSize: 20,
              ),
            ),
          ],
        ),
      ),
    ),
  );
}

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: Colors.purple[300],
        appBar: AppBar(
          backgroundColor: Colors.purple,
          title: const Text('نغمات'),
        ),
        body: Column(
  crossAxisAlignment: CrossAxisAlignment.stretch,
  children: [
    myButton(1, Colors.red, 'Samsung Galaxy'),
    myButton(2, Colors.green, 'Samsung Note'),
    myButton(3, Colors.black, 'Nokia'),
    myButton(4, Colors.orange, 'iPhone 11'),
    myButton(5, Colors.blue, 'Whatsapp'),
    myButton(6, Colors.purple, 'Samsung S7'),
    myButton(7, Colors.black, 'iPhone 6'),
  ],
),

      ),
    );
  }
}
