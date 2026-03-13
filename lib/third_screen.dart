import 'package:flutter/material.dart';

class ThirdScreen extends StatefulWidget {
  const ThirdScreen({super.key});

  @override
  State<ThirdScreen> createState() => _ThirdScreenState();
}

class _ThirdScreenState extends State<ThirdScreen> {
  bool isOn = false;

  void showAlarmOptions() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(25)),
      ),
      builder: (context) {
        return Container(
          padding: const EdgeInsets.all(20),
          height: 270,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "Alarm Options",
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 15),

              ListTile(
                leading: const Icon(Icons.timer),
                title: const Text("Set Alarm Time"),
                onTap: () {},
              ),
              ListTile(
                trailing: const Icon(Icons.music_note),
                title: const Text("Select Alarm Tone"),
                onTap: () {},
              ),
              ListTile(
                leading: const Icon(Icons.delete),
                title: const Text("Clear Alarm"),
                onTap: () {},
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('ALARM SCREEN')),

      floatingActionButton: FloatingActionButton(
        onPressed: showAlarmOptions,
        child: Icon(Icons.more_vert),
      ),

      body: Container(
        decoration: const BoxDecoration(
          gradient: SweepGradient(
            colors: [
              Color.fromARGB(255, 210, 247, 255),
              Color.fromARGB(255, 23, 199, 239),
              Color.fromARGB(255, 210, 247, 255),
              Color.fromARGB(255, 27, 107, 123),
              Color.fromARGB(255, 253, 255, 255),
            ],
          ),
        ),
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                isOn ? Icons.alarm_on : Icons.alarm_off,
                size: 70,
                color: isOn ? Colors.red : Colors.green,
              ),
              const SizedBox(height: 15),
              ElevatedButton(
                onPressed: () {
                  setState(() {
                    isOn = !isOn;
                  });
                },
                child: Text(
                  isOn ? "Off" : "On",
                  style: const TextStyle(fontSize: 20),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
