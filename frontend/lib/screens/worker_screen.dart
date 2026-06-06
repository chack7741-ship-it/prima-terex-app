import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class WorkerScreen extends StatefulWidget {
  const WorkerScreen({Key? key}) : super(key: key);

  @override
  State<WorkerScreen> createState() => _WorkerScreenState();
}

class _WorkerScreenState extends State<WorkerScreen> {
  bool _isWorking = false;
  DateTime? _startTime;
  Duration _workedTime = Duration.zero;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: EdgeInsets.all(16),
      child: Column(
        children: [
          Card(
            elevation: 4,
            child: Padding(
              padding: EdgeInsets.all(20),
              child: Column(
                children: [
                  Container(
                    width: 100,
                    height: 100,
                    decoration: BoxDecoration(
                      color: _isWorking ? Colors.green : Colors.grey,
                      shape: BoxShape.circle,
                    ),
                    child: Center(
                      child: Icon(
                        _isWorking ? Icons.check_circle : Icons.cancel,
                        color: Colors.white,
                        size: 50,
                      ),
                    ),
                  ),
                  SizedBox(height: 16),
                  Text(
                    _isWorking ? 'НА СМЕНЕ' : 'НЕ НА СМЕНЕ',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: _isWorking ? Colors.green : Colors.grey,
                    ),
                  ),
                ],
              ),
            ),
          ),
          SizedBox(height: 24),
          if (_isWorking)
            Card(
              child: Padding(
                padding: EdgeInsets.all(20),
                child: Column(
                  children: [
                    Text(
                      'Время работы',
                      style: TextStyle(fontSize: 16, color: Colors.grey),
                    ),
                    SizedBox(height: 12),
                    Text(
                      '${_workedTime.inHours.toString().padLeft(2, '0')}:${(_workedTime.inMinutes % 60).toString().padLeft(2, '0')}:${(_workedTime.inSeconds % 60).toString().padLeft(2, '0')}',
                      style: TextStyle(
                        fontSize: 36,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF003DA5),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          SizedBox(height: 24),
          SizedBox(
            width: double.infinity,
            height: 60,
            child: ElevatedButton(
              onPressed: _toggleWork,
              style: ElevatedButton.styleFrom(
                backgroundColor: _isWorking ? Colors.red : Colors.green,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: Text(
                _isWorking ? 'ЗАВЕРШИТЬ РАБОТУ' : 'НАЧАТЬ РАБОТУ',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),
          ),
          SizedBox(height: 16),
          Text(
            'Смены за сегодня',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 12),
          ListView.builder(
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            itemCount: 3,
            itemBuilder: (context, index) {
              return Card(
                margin: EdgeInsets.only(bottom: 8),
                child: ListTile(
                  leading: Icon(Icons.schedule),
                  title: Text('Смена #${index + 1}'),
                  subtitle: Text('08:00 - 17:00'),
                  trailing: Text('9ч'),
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  void _toggleWork() {
    setState(() {
      if (!_isWorking) {
        _startTime = DateTime.now();
        _isWorking = true;
        _startTimer();
      } else {
        _isWorking = false;
      }
    });
  }

  void _startTimer() {
    Future.delayed(Duration(seconds: 1), () {
      if (_isWorking) {
        setState(() {
          _workedTime = DateTime.now().difference(_startTime!);
        });
        _startTimer();
      }
    });
  }
}
