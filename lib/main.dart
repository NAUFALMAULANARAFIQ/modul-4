import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flexible',
      theme: ThemeData.dark(),
      home: const MusicPlayerPage(),
      // home: Scaffold(
      //   body: Center(
      //     child: Column(
      //       children: [
              // Flexible(
              //   fit:FlexFit.tight, flex: 1, child: KotakBiruKecil()
              //   ),
              // Flexible(
              //   fit:FlexFit.tight, flex: 3, child: KotakBiruKecil()
              //   ),
              // Flexible(
              //   fit:FlexFit.loose, flex: 2, child: KotakBiruKecil()
              //   ),
              // _kotakUji(Colors.amber, 150, 'Normal'),
              // _kotakUji(Colors.green, 100, 'Flexible'),
              // _kotakUji(Colors.amber, 250, 'Expanded'),
              // Flexible(fit:FlexFit.loose,flex: 1, child: _kotakUji(Colors.green.shade300, 100, 'Flexible')),
              //Expanded(flex:3, child: _kotakUji(Colors.black54, 150, 'Expended')),
              // Expanded(flex: 4,child: Text('Pemutar Musik',style: TextStyle(fontSize:24))),
        //     ],
        //   ),
        // ),
      // ),
      );
    
  }
}

class KotakBiruKecil extends StatelessWidget {
  const KotakBiruKecil({super.key});
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 75,
      height: 75,
      decoration: BoxDecoration(
        color: Colors.blue,
        border: Border.all(color:Colors.black, width: 2),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Icon(
        Icons.thumb_up,
        color: Colors.white,
        size: 40,
      ),
    );
  }
}

// ignore: unused_element
Container _kotakUji(Color warna, double tinggi, String teks)
{
  return Container(
    width: double.infinity,
    height: tinggi,
    color: warna,
    alignment: const Alignment(0.0, 0.0),
    child: Text(
      teks,
      style: TextStyle(fontSize: 30, color: Colors.white),
    ),
  );
}

class MusicPlayerPage extends StatelessWidget {
  const MusicPlayerPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: const Center(
        child: Text(
          "Pemutar Musik",
          style: TextStyle(fontSize: 20),
        ),
      ),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
        color: Colors.black54, 
        child: Row(
          children: [
            Expanded(
                child: Icon(
                Icons.shuffle,
                color: Colors.white,
                size: 25,
              ),
            ),
            Expanded(
               child: Icon(
                Icons.skip_previous,
                color: Colors.white,
                size: 25,
              ),
            ),
            Flexible(
              flex: 2,
              fit: FlexFit.tight,
               child: Icon(
                Icons.play_circle_fill,
                color: Colors.white,
                size: 40,
              ),
            ),
            Expanded(
              child: Icon(
                Icons.skip_next,
                color: Colors.white,
                size: 25,
              ),
            ),
            Expanded(
                child: Icon(
                Icons.repeat,
                color: Colors.white,
                size: 25,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

