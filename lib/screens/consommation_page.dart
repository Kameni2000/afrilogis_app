import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';

class ConsommationPage extends StatelessWidget {
  const ConsommationPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Consommation')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Text(
              '📈 Consommation mensuelle (kWh)',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 250, child: _buildLineChart()),

            SizedBox(height: 32),
            Text(
              '👥 Comparaison entre utilisateurs',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 250, child: _buildBarChart()),

            SizedBox(height: 32),
            Text(
              '🏠 Répartition par type de logement',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 250, child: _buildPieChart()),
          ],
        ),
      ),
    );
  }

  Widget _buildLineChart() {
    return LineChart(
      LineChartData(
        titlesData: FlTitlesData(
          bottomTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              getTitlesWidget: (value, _) {
                const months = ['Jan', 'Fév', 'Mar', 'Avr', 'Mai', 'Juin'];
                return Text(months[value.toInt()]);
              },
              interval: 1,
            ),
          ),
          leftTitles: AxisTitles(
            sideTitles: SideTitles(showTitles: true),
          ),
        ),
        borderData: FlBorderData(show: true),
        lineBarsData: [
          LineChartBarData(
            spots: [
              FlSpot(0, 120),
              FlSpot(1, 150),
              FlSpot(2, 130),
              FlSpot(3, 170),
              FlSpot(4, 160),
              FlSpot(5, 180),
            ],
            isCurved: true,
            color: Colors.blueAccent,
            barWidth: 4,
            dotData: FlDotData(show: true),
          ),
        ],
      ),
    );
  }

  Widget _buildBarChart() {
    return BarChart(
      BarChartData(
        alignment: BarChartAlignment.spaceAround,
        titlesData: FlTitlesData(
          bottomTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              getTitlesWidget: (value, _) {
                const users = ['Alice', 'Bob', 'Charlie', 'Diane'];
                return Text(users[value.toInt()]);
              },
              interval: 1,
            ),
          ),
          leftTitles: AxisTitles(
            sideTitles: SideTitles(showTitles: true),
          ),
        ),
        barGroups: [
          BarChartGroupData(x: 0, barRods: [BarChartRodData(toY: 140, color: Colors.green)]),
          BarChartGroupData(x: 1, barRods: [BarChartRodData(toY: 160, color: Colors.orange)]),
          BarChartGroupData(x: 2, barRods: [BarChartRodData(toY: 120, color: Colors.purple)]),
          BarChartGroupData(x: 3, barRods: [BarChartRodData(toY: 180, color: Colors.red)]),
        ],
      ),
    );
  }

  Widget _buildPieChart() {
    return PieChart(
      PieChartData(
        sections: [
          PieChartSectionData(value: 40, title: 'Appartement', color: Colors.blue, radius: 60),
          PieChartSectionData(value: 30, title: 'Maison', color: Colors.orange, radius: 60),
          PieChartSectionData(value: 20, title: 'Studio', color: Colors.green, radius: 60),
          PieChartSectionData(value: 10, title: 'Autre', color: Colors.grey, radius: 60),
        ],
        sectionsSpace: 4,
        centerSpaceRadius: 40,
      ),
    );
  }
}