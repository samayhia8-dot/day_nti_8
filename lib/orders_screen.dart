import 'package:flutter/material.dart';

class OrdersScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: Text('طلباتي'),
          bottom: TabBar(
            tabs: [
              Tab(text: 'قيد التنفيذ'),
              Tab(text: 'مكتملة'),
              Tab(text: 'ملغاة'),
            ],
          ),
        ),
        body: ListView.builder(
          itemCount: 5,
          padding: EdgeInsets.all(10),
          itemBuilder: (context, index) => Card(
            elevation: 2,
            margin: EdgeInsets.only(bottom: 10),
            child: Padding(
              padding: EdgeInsets.all(12),
              child: Row(
                children: [
                  Container(
                    width: 60, height: 60,
                    decoration: BoxDecoration(color: Colors.grey[300], borderRadius: BorderRadius.circular(8)),
                    child: Icon(Icons.image),
                  ),
                  SizedBox(width: 15),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('تصورة لاسواتي', style: TextStyle(fontWeight: FontWeight.bold)),
                        Row(children: [Icon(Icons.info_outline, size: 16), Text(' تفاصيل السعر', style: TextStyle(fontSize: 12))]),
                      ],
                    ),
                  ),
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                    decoration: BoxDecoration(color: Colors.green[100], borderRadius: BorderRadius.circular(5)),
                    child: Text('قيد التوصيل', style: TextStyle(color: Colors.green, fontSize: 10)),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}