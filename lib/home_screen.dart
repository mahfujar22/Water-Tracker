import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:watertracker/water_consume.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _glassCountTEController =
      TextEditingController(text: '1');
  List<WaterConsume> waterConsumeList = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Water Tracker'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildWaterConsumeButton(),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Hestory',
                  style: TextStyle(
                    fontSize: 18,
                  ),
                ),
                Text(
                  'Count is: ${_getWaterConsumeCount()}',
                  style: TextStyle(
                    fontSize: 18,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            const Divider(
              height: 20,
            ),
            _buildWaterTrackerListView()
          ],
        ),
      ),
    );
  }

  Widget _buildWaterConsumeButton() {
    return GestureDetector(
            onTap: _addWaterConsume,
            child: Center(
              child: Column(
                children: [
                  Container(
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.amber, width: 8),
                      borderRadius: BorderRadius.circular(50),
                    ),
                    child: const Padding(
                      padding: const EdgeInsets.all(24),
                      child: Column(
                        children: [
                          Icon(Icons.back_hand_outlined, size: 32),
                          Text('Tap Here'),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 25),
                  _buildNoOfListGlassCounter(),
                ],
              ),
            ),
          );
  }

  Widget _buildNoOfListGlassCounter() {
    return SizedBox(
                    width: 100,
                    child: TextField(
                      controller: _glassCountTEController,
                      textAlign: TextAlign.center,
                      keyboardType: TextInputType.number,
                      decoration: InputDecoration(
                          labelText: 'No of glass',
                          contentPadding: EdgeInsets.symmetric(
                              vertical: 10, horizontal: 8),
                          enabledBorder: OutlineInputBorder(
                            borderSide: BorderSide(color: Colors.brown),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderSide: BorderSide(color: Colors.green),
                          )),
                    ),
                  );
  }

  Widget _buildWaterTrackerListView() {
    return Expanded(
            child: ListView.builder(
              itemCount: waterConsumeList.length,
              itemBuilder: (context, index) {
                return _buildSingleListItem(waterConsumeList[index], index+1);
              },
            ),
          );
  }

  Widget _buildSingleListItem(WaterConsume waterConsume, int serialNo) {
    return ListTile(
                  title: Text(
                    DateFormat.yMEd()
                        .add_jms()
                        .format(waterConsume.time),
                  ),
                  leading: CircleAvatar(
                    child: Text('$serialNo'),
                  ),
                  trailing:
                      Text(waterConsume.glassCount.toString()),
                );
  }

  void _addWaterConsume() {
    int glassCount = int.tryParse(_glassCountTEController.text) ?? 1;

    WaterConsume waterConsume =
        WaterConsume(time: DateTime.now(), glassCount: glassCount);
    waterConsumeList.add(waterConsume);
    setState(() {});
  }

  int _getWaterConsumeCount() {
    int totalCount = 0;
    for (WaterConsume waterConsume in waterConsumeList) {
      totalCount += waterConsume.glassCount;
    }
    return totalCount;
  }
}

