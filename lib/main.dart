import 'dart:async';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:quran/quran.dart' as quran;
import 'package:just_audio/just_audio.dart';
void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});


  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
    
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
       home:  SplashScreen(),
    );
  }
}
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
   Timer(const Duration(seconds: 3), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const audioscreen()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF2596BE),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset("assets/images/QURAN.png", width: 150, height: 150),
            const SizedBox(height: 20),
            Text(
              "Quran Audio App",
              style: GoogleFonts.amiriQuran(
                fontSize: 28,
                color: Colors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }
}


class audio extends StatefulWidget {
  var surahnumber;
 audio(this.surahnumber,{super.key});

  @override
  State<audio> createState() => _audioState();
}

class _audioState extends State<audio> {
  AudioPlayer audioPlayer = AudioPlayer();
  IconData playpausebtn =Icons.play_arrow_rounded;
  bool isplaying = true;

  ToggleButton()async{
    final audiourl = await quran.getAudioURLBySurah(widget.surahnumber);
    audioPlayer.setUrl(audiourl);
if(isplaying){
  audioPlayer.play();
  setState(() {
    isplaying=false;
     playpausebtn = Icons.pause;
  });
}else{
  audioPlayer.pause();
  setState(() {
    isplaying=true;
     playpausebtn = Icons.play_arrow_rounded;
  });
}
  }
 @override
 void dispose(){
  super.dispose();
  audioPlayer.dispose();
 }
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [Text(quran.getSurahNameArabic(widget.surahnumber),style: GoogleFonts.amiriQuran(fontSize: 30),
          ),
          CircleAvatar(radius: 100,  backgroundColor: Color(0xFF2596BE),backgroundImage: AssetImage("assets/images/alafasy.jpg"),),
          Container(width: double.infinity,color: Color(0xFF2596BE),child: IconButton(onPressed: ToggleButton, icon: Icon(
            playpausebtn,color: Colors.white,
          )),),
          ],
        ),
      ),
    );
  }
}
class audioscreen extends StatefulWidget {
  const audioscreen({super.key});

  @override
  State<audioscreen> createState() => _audioscreenState();
}

class _audioscreenState extends State<audioscreen> {
  @override
  Widget build(BuildContext context) {
     return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        centerTitle: true,
        title: Image.asset(
          "assets/images/QURAN.png",
          width: 100,
          height: 100,
        ),
      ),
      body: ListView.builder(
        itemCount: 114,
        itemBuilder: (context, index) {
          return ListTile(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => audio(index + 1)
                ),
              );
            },
            leading: CircleAvatar(
               backgroundColor: Color(0xFF00ACC2),
                foregroundColor: Colors.white,
              child: Text("${index + 1}")
            ),
            
            title:Text(quran.getSurahNameArabic(index+1),style: GoogleFonts.amiriQuran(),), 
            subtitle: Text("Sheikh Mishary",style: GoogleFonts.openSans(fontSize: 14, color: Colors.grey[700]),),
            trailing: Column(
              children: [
                quran.getPlaceOfRevelation(index+1)=="Makkah"?
                Image.asset("assets/images/Makkah.png",width: 30,
                          height: 30,):
                          Image.asset("assets/images/madina.png", 
                           width: 30,
                          height: 30,),
                        Text("verses"+quran.getVerseCount(index+1).toString()),
              ],),
          );
        },
      ),
    );
  }
} 