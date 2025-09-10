import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class Insights extends StatefulWidget {
  const Insights({super.key});

  @override
  State<Insights> createState() => _InsightsState();
}

class _InsightsState extends State<Insights> {
  // بيانات الإحصائيات
  final List<InsightData> insights = [
    InsightData(
        title: 'Your activity',
        icon: Icons.insert_chart_outlined_rounded,
        currentValue: 4,
        unit: 'posts',
        previousValue: 1,
        previousUnit: 'post',
        chartValue: 4
    ),
    InsightData(
        title: 'Views',
        icon: Icons.visibility_outlined,
        currentValue: 9,
        unit: '',
        previousValue: 109,
        previousUnit: '',
        chartValue: 9
    ),
    InsightData(
        title: 'Replies',
        icon: Icons.chat_bubble_outline,
        currentValue: 0,
        unit: '',
        previousValue: 0,
        previousUnit: '',
        chartValue: 0
    ),
    InsightData(
        title: 'New followers',
        icon: Icons.person_add_outlined,
        currentValue: 0,
        unit: '',
        previousValue: 1,
        previousUnit: '',
        chartValue: 0
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
            "Insights",
            style: TextStyle(fontSize: 18, color: Colors.white, fontWeight: FontWeight.bold)
        ),
        centerTitle: true,
        actions: [
          TextButton(
              onPressed: () {Navigator.pop(context);},
              child: Text('Done', style: TextStyle(fontSize: 18, color: Colors.white))
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // الجزء العلوي مع الأيقونة
            Row(
              children: [
                Spacer(),
                IconButton(
                    onPressed: () {},
                    icon: FaIcon(FontAwesomeIcons.bell, color: Colors.white, size: 20)
                ),
              ],
            ),
            SizedBox(height: 15),

            // صورة الملف الشخصي
            CircleAvatar(
              radius: 26,
              backgroundColor: Colors.grey,
              child: CircleAvatar(
                radius: 25,
                backgroundColor: Colors.grey,
                backgroundImage: const AssetImage('assets/profile.jpg'),
              ),
            ),
            SizedBox(height: 25),

            // العنوان الرئيسي
            Text(
                'Weekly recap',
                style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 28)
            ),
            SizedBox(height: 15),

            // النص التوضيحي
            Text(
                "Here's what happened last week between\n31 Aug and 7 Sep.",
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.grey[400], fontSize: 16)
            ),
            SizedBox(height: 30),

            // قسم الإحصائيات مع الرسوم البيانية
            ...insights.map((insight) => InsightCard(insight: insight)).toList(),

            SizedBox(height: 30),

            // رسم بياني صغير للمقارنة
            Container(
              margin: EdgeInsets.symmetric(horizontal: 20),
              padding: EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Color(0xFF1A1A1A),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "This week's activity",
                    style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w600),
                  ),
                  SizedBox(height: 15),
                  WeeklyBarChart(insights: insights),
                ],
              ),
            ),

            SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}

// كلاس لبيانات الإحصائيات
class InsightData {
  final String title;
  final IconData icon;
  final int currentValue;
  final String unit;
  final int previousValue;
  final String previousUnit;
  final double chartValue;

  InsightData({
    required this.title,
    required this.icon,
    required this.currentValue,
    required this.unit,
    required this.previousValue,
    required this.previousUnit,
    required this.chartValue,
  });
}

// كارد الإحصائية الواحدة
class InsightCard extends StatelessWidget {
  final InsightData insight;

  const InsightCard({Key? key, required this.insight}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Color(0xFF1A1A1A),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // العنوان مع الأيقونة
          Row(
            children: [
              Icon(insight.icon, color: Colors.white, size: 20),
              SizedBox(width: 10),
              Text(
                insight.title,
                style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w600),
              ),
            ],
          ),
          SizedBox(height: 15),

          // القيمة الحالية والرسم البياني
          Row(
            children: [
              // القيم
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${insight.currentValue}${insight.unit.isNotEmpty ? ' ${insight.unit}' : ''}',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 5),
                    Row(
                      children: [
                        Icon(
                          insight.currentValue > insight.previousValue
                              ? Icons.keyboard_arrow_up
                              : insight.currentValue < insight.previousValue
                              ? Icons.keyboard_arrow_down
                              : Icons.remove,
                          color: Colors.grey[500],
                          size: 16,
                        ),
                        Text(
                          'Previous: ${insight.previousValue}${insight.previousUnit.isNotEmpty ? ' ${insight.previousUnit}' : ''}',
                          style: TextStyle(color: Colors.grey[500], fontSize: 13),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              // الرسم البياني الصغير
              MiniBarChart(value: insight.chartValue),
            ],
          ),
        ],
      ),
    );
  }
}

// رسم بياني صغير لكل إحصائية
class MiniBarChart extends StatelessWidget {
  final double value;

  const MiniBarChart({Key? key, required this.value}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 60,
      height: 40,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: List.generate(4, (index) {
          double barHeight = value > 0 ?
          (index <= value ? (20 + (index * 5)).toDouble() : 5) :
          5;
          return Container(
            width: 8,
            height: barHeight,
            decoration: BoxDecoration(
              color: index <= value ? Colors.grey[400] : Colors.grey[700],
              borderRadius: BorderRadius.circular(2),
            ),
          );
        }),
      ),
    );
  }
}

// الرسم البياني الأسبوعي
class WeeklyBarChart extends StatelessWidget {
  final List<InsightData> insights;

  const WeeklyBarChart({Key? key, required this.insights}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    double maxValue = insights.map((e) => e.chartValue).reduce((a, b) => a > b ? a : b);
    if (maxValue == 0) maxValue = 1; // تجنب القسمة على صفر

    return Container(
      height: 120,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: insights.map((insight) {
          return Column(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Container(
                width: 30,
                height: (insight.chartValue / maxValue) * 80 + 10, // الحد الأدنى 10
                decoration: BoxDecoration(
                  color: Colors.grey[400],
                  borderRadius: BorderRadius.circular(6),
                ),
              ),
              SizedBox(height: 8),
              Container(
                width: 50,
                child: Text(
                  insight.title.split(' ').first, // أول كلمة فقط
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 10,
                    color: Colors.grey[500],
                  ),
                ),
              ),
            ],
          );
        }).toList(),
      ),
    );
  }
}