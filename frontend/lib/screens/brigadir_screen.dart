import 'package:flutter/material.dart';

class BrigadirScreen extends StatefulWidget {
  const BrigadirScreen({Key? key}) : super(key: key);

  @override
  State<BrigadirScreen> createState() => _BrigadirScreenState();
}

class _BrigadirScreenState extends State<BrigadirScreen> {
  final List<Map<String, dynamic>> _workers = [
    {'id': 1, 'name': 'Иван Петров', 'status': 'На смене', 'isPresent': true},
    {'id': 2, 'name': 'Алексей Попов', 'status': 'На смене', 'isPresent': true},
    {'id': 3, 'name': 'Максим Максимов', 'status': 'Не на смене', 'isPresent': false},
    {'id': 4, 'name': 'Сергей Иванов', 'status': 'Не отметился', 'isPresent': false},
  ];

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: _buildStatCard('На смене', '2', Colors.green),
              ),
              SizedBox(width: 12),
              Expanded(
                child: _buildStatCard('Не отметились', '1', Colors.red),
              ),
            ],
          ),
          SizedBox(height: 24),
          SizedBox(
            width: double.infinity,
            height: 50,
            child: ElevatedButton(
              onPressed: _confirmAttendance,
              style: ElevatedButton.styleFrom(
                backgroundColor: Color(0xFF003DA5),
              ),
              child: Text('ПОДТВЕРДИТЬ ПРИБЫТИЕ БРИГАДЫ'),
            ),
          ),
          SizedBox(height: 24),
          Text(
            'Состав бригады',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 12),
          ListView.builder(
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            itemCount: _workers.length,
            itemBuilder: (context, index) {
              final worker = _workers[index];
              return Card(
                margin: EdgeInsets.only(bottom: 8),
                child: ListTile(
                  leading: Checkbox(
                    value: worker['isPresent'],
                    onChanged: (value) {
                      setState(() => worker['isPresent'] = value ?? false);
                    },
                  ),
                  title: Text(worker['name']),
                  subtitle: Text(worker['status']),
                  trailing: Icon(
                    worker['isPresent'] ? Icons.check_circle : Icons.cancel,
                    color: worker['isPresent'] ? Colors.green : Colors.red,
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildStatCard(String title, String count, Color color) {
    return Card(
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            Text(
              count,
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
            SizedBox(height: 8),
            Text(
              title,
              style: TextStyle(color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }

  void _confirmAttendance() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Прибытие бригады подтверждено')),
    );
  }
}
