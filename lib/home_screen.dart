import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: Icon(Icons.menu),
        title: Text('الرئيسية'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            TextField(
              decoration: InputDecoration(
                hintText: 'حقل البحث',
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
              ),
            ),
            SizedBox(height: 20),
            Text('الفئات', style: TextStyle(fontWeight: FontWeight.bold)),
            SizedBox(height: 10),
            Container(
              height: 100,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: [
                  _categoryItem(Icons.laptop, 'إلكترونيات'),
                  _categoryItem(Icons.checkroom, 'ملابس'),
                  _categoryItem(Icons.home, 'منزل'),
                  _categoryItem(Icons.book, 'كتب'),
                ],
              ),
            ),
            SizedBox(height: 20),
            Text('منتجات مميزة', style: TextStyle(fontWeight: FontWeight.bold)),
            GridView.builder(
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 10,
                crossAxisSpacing: 10,
              ),
              itemCount: 4,
              itemBuilder: (context, index) => Container(
                decoration: BoxDecoration(
                  color: Colors.grey[200],
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Icon(Icons.image, size: 50, color: Colors.grey),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _categoryItem(IconData icon, String label) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 10),
      child: Column(
        children: [
          CircleAvatar(radius: 30, backgroundColor: Colors.grey[200], child: Icon(icon, color: Colors.black)),
          Text(label, style: TextStyle(fontSize: 12)),
        ],
      ),
    );
  }
}