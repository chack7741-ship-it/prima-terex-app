import 'package:flutter/material.dart';

class AdminDashboard extends StatefulWidget {
  const AdminDashboard({Key? key}) : super(key: key);

  @override
  State<AdminDashboard> createState() => _AdminDashboardState();
}

class _AdminDashboardState extends State<AdminDashboard> {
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
                child: _buildStatCard('Бригады', '8', Colors.blue),
              ),
              SizedBox(width: 12),
              Expanded(
                child: _buildStatCard('Рабочие', '42', Colors.green),
              ),
            ],
          ),
          SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: _buildStatCard('На смене', '38', Colors.orange),
              ),
              SizedBox(width: 12),
              Expanded(
                child: _buildStatCard('Отсутствуют', '4', Colors.red),
              ),
            ],
          ),
          SizedBox(height: 24),
          _buildManagementSection(),
          SizedBox(height: 24),
          Text(
            'Отчёты',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 12),
          _buildReportButtons(),
          SizedBox(height: 24),
          Text(
            'Список сотрудников',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 12),
          ListView.builder(
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            itemCount: 5,
            itemBuilder: (context, index) {
              return Card(
                margin: EdgeInsets.only(bottom: 8),
                child: ListTile(
                  leading: CircleAvatar(
                    child: Text((index + 1).toString()),
                  ),
                  title: Text('Сотрудник ${index + 1}'),
                  subtitle: Text('Электромонтажник'),
                  trailing: PopupMenuButton(
                    itemBuilder: (context) => [
                      PopupMenuItem(
                        child: Text('Редактировать'),
                      ),
                      PopupMenuItem(
                        child: Text('Выдать роль бригадира'),
                      ),
                      PopupMenuItem(
                        child: Text('Удалить'),
                      ),
                    ],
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
      child: Container(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            Text(
              count,
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
            SizedBox(height: 8),
            Text(
              title,
              style: TextStyle(color: Colors.grey, fontSize: 12),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildManagementSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Управление',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        SizedBox(height: 12),
        _buildManagementButton(Icons.people, 'Управление бригадами', Colors.blue),
        _buildManagementButton(Icons.person, 'Управление сотрудниками', Colors.green),
        _buildManagementButton(Icons.location_on, 'Управление объектами', Colors.orange),
      ],
    );
  }

  Widget _buildManagementButton(IconData icon, String title, Color color) {
    return Card(
      margin: EdgeInsets.only(bottom: 8),
      child: ListTile(
        leading: Icon(icon, color: color),
        title: Text(title),
        trailing: Icon(Icons.arrow_forward_ios, size: 16),
        onTap: () {},
      ),
    );
  }

  Widget _buildReportButtons() {
    return Column(
      children: [
        _buildReportButton('Экспорт в Excel', Icons.file_download, Colors.green),
        _buildReportButton('KPI Анализ', Icons.bar_chart, Colors.blue),
        _buildReportButton('Отчёт о присутствии', Icons.calendar_today, Colors.orange),
      ],
    );
  }

  Widget _buildReportButton(String title, IconData icon, Color color) {
    return Card(
      margin: EdgeInsets.only(bottom: 8),
      child: ListTile(
        leading: Icon(icon, color: color),
        title: Text(title),
        trailing: Icon(Icons.arrow_forward_ios, size: 16),
        onTap: () {},
      ),
    );
  }
}
