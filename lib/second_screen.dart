import 'package:flutter/material.dart';
import 'package:practice_wlsf/decleared_datatypes.dart';

class SecondScreen extends StatefulWidget {
  const SecondScreen({super.key});

  @override
  State<SecondScreen> createState() => _SecondScreenState();
}

class _SecondScreenState extends State<SecondScreen> {
  final TextEditingController titleController = TextEditingController();
  final TextEditingController amountController = TextEditingController();

  List<MusicItem> musicList = [];

  void addMusic() {
    final title = titleController.text.trim();
    final amountText = amountController.text.trim();

    if (title.isNotEmpty && amountText.isNotEmpty) {
      final amount = int.tryParse(amountText) ?? 0;

      setState(() {
        musicList.add(MusicItem(title: title, amount: amount));
      });

      titleController.clear();
      amountController.clear();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('MUSIC TITLES')),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: titleController,
              decoration: InputDecoration(
                labelText: 'Music Title',
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 10),
            TextField(
              controller: amountController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: 'Amount',
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 10),

            Expanded(
              child: musicList.isEmpty
                  ? Center(
                      child: Text(
                        "No Music Title added yet",
                        style: TextStyle(
                          fontSize: 25,
                          color: const Color.fromARGB(255, 255, 255, 255),
                        ),
                      ),
                    )
                  : ListView.builder(
                      itemCount: musicList.length,
                      itemBuilder: (context, index) {
                        final item = musicList[index];
                        return ListTile(
                          leading: CircleAvatar(child: Text('${index + 1}')),
                          title: Text(item.title),
                          trailing: Text('GH ${item.amount.toString()}'),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
      floatingActionButton: ElevatedButton(
        onPressed: addMusic,
        child: Text('Add Music'),
      ),
      // SizedBox(height: 20),
    );
  }
}
