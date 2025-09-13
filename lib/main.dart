import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';

void main() => runApp(XylophoneApp());

class XylophoneApp extends StatelessWidget {
  void playSound(int soundNumber) {
    final player = AudioPlayer();
    player.play(AssetSource('note$soundNumber.wav'));
  }

  Expanded buildKey(int sounds, {required Color color}) {
    return Expanded(
      child: TextButton(
        style: TextButton.styleFrom(
          shape: RoundedRectangleBorder(
            borderRadius: const BorderRadius.all(Radius.circular(0)),
          ),
          backgroundColor: color,
        ),
        onPressed: () {
          playSound(sounds);
        },
        child: Text('Sound1'),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: Colors.black,
        body: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              buildKey(1, color: Colors.red),
              buildKey(2, color: Colors.blue),
              buildKey(3, color: Colors.green),
              buildKey(4, color: Colors.orange),
              buildKey(5, color: Colors.purple),
              buildKey(6, color: Colors.yellow),
              buildKey(7, color: Colors.teal),
            ],
          ),
        ),
      ),
    );
  }
}
