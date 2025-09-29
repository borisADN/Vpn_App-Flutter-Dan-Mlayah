import 'package:application/custom_clipper.dart';
import 'package:application/utils.dart';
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
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(fontFamily: 'Baloo', primarySwatch: Colors.blue),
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
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgColor,
      body: ListView(
        children: [
          Stack(
            clipBehavior: Clip.none,
            alignment: Alignment.topCenter,
            children: [
              upperCurvedContainer(context),
              circularButtonWidget(context),
            ],
          ),
          SizedBox(height: MediaQuery.of(context).size.width * 0.4),
          connectedStatusTextWidget(),
          SizedBox(height: 20),
          locationCard(),
        ],
      ),
    );
  }
}

Widget upperCurvedContainer(BuildContext context) {
  return ClipPath(
    clipper: MyCustomClipper(),
    child: Container(
      padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 36),
      height: 320,
      width: MediaQuery.of(context).size.width,
      decoration: BoxDecoration(gradient: curveGradient),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          _topRow(),
          Text("Turbo VPN", style: vpnStyle),
          _bottomRow(),
        ],
      ),
    ),
  );
}

Widget _topRow() {
  return Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        height: 50,
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          // mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Image.asset("assets/images/premiumcrown.png", height: 36),
            const SizedBox(width: 12),

            Text("Go Premium", style: TextStyle(color: Colors.white)),
          ],
        ),
      ),
      Container(
        height: 50,
        width: 50,
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Center(child: Icon(Icons.tune, size: 26, color: Colors.white)),
      ),
    ],
  );
}

Widget _bottomRow() {
  return Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      Text("Upload\n 564kb/s", style: txtSpeedStyle),
      Text("Download\n 32kb/s", style: txtSpeedStyle),
    ],
  );
}

Widget circularButtonWidget(BuildContext context) {
  return Positioned(
    bottom: -MediaQuery.of(context).size.width * 0.36,
    child: Stack(
      alignment: Alignment.center,
      children: [
        Container(
          height: MediaQuery.of(context).size.width * 0.51,
          width: MediaQuery.of(context).size.width * 0.51,
          decoration: BoxDecoration(
            // color: Colors.white,
            gradient: curveGradient,
            shape: BoxShape.circle,
          ),
          child: Center(
            child: Container(
              height: MediaQuery.of(context).size.width * 0.4,
              width: MediaQuery.of(context).size.width * 0.4,
              decoration: const BoxDecoration(
                color: bgColor,
                shape: BoxShape.circle,
              ),
              child: Center(
                child: Container(
                  height: MediaQuery.of(context).size.width * 0.3,
                  width: MediaQuery.of(context).size.width * 0.3,
                  decoration: BoxDecoration(
                    // color: Colors.white,
                    gradient: greenGradient,
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: Color(0XFF00D58D).withOpacity(.2),
                        spreadRadius: 15,
                        blurRadius: 15,
                      ),
                    ],
                  ),
                  child: Center(
                    child: Icon(Icons.wifi_lock, color: Colors.white, size: 50),
                  ),
                ),
              ),
            ),
          ),
        ),

        Positioned(
          left: 8,
          top: 30,
          child: Container(
            padding: const EdgeInsets.all(8),
            height: 60,
            width: 60,
            decoration: const BoxDecoration(
              color: bgColor,
              shape: BoxShape.circle,
            ),
            child: Center(
              child: CircleAvatar(backgroundImage: NetworkImage(kenyaFlagUrl)),
            ),
          ),
        ),
      ],
    ),
  );
}

Widget connectedStatusTextWidget() {
  return Align(
    alignment: Alignment.center,
    child: RichText(
      textAlign: TextAlign.center,
      text: TextSpan(
        text: 'Status :',
        style: connectedStyle,
        children: [
          TextSpan(text: ' connected\n', style: connectedGreenStyle),
          TextSpan(text: '00:22:45', style: connectedSubtitle),
        ],
      ),
    ),
  );
}

Widget locationCard() {
  return Container(
    margin: const EdgeInsets.symmetric(horizontal: 32, vertical: 8),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Text("Random Location", style: locationTitleStyle),
        SizedBox(height: 14),
        Container(
          height: 80,
          padding: EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: Colors.transparent,
            border: Border.all(
              color: Color(0XFF9BB1BD),
              style: BorderStyle.solid,
              width: 0.5,
            ),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Center(
            child: ListTile(
              leading: CircleAvatar(
                backgroundImage: NetworkImage(ugandaFlagUrl),
              ),
              title: Text(
                "Canada",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),
              ),
              trailing: Icon(Icons.refresh, size: 28, color: Colors.white70),
            ),
          ),
        ),
      ],
    ),
  );
}


// 09:00