import 'package:flutter/material.dart';

void main() => runApp(const MyApp()); 

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key); 

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Grid Page", 
      theme: ThemeData(primarySwatch: Colors.blue), 
      debugShowCheckedModeBanner: false, 
      
      home: const GridViewExample(),
    );
  }
}

class GridViewExample extends StatelessWidget {
  const GridViewExample({Key? key}) : super(key: key); 

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Grid View Page")),
      // ใส่ Padding รอบๆ เพื่อไม่ให้ชิดขอบจอเกินไป
      body: Padding(
        padding: const EdgeInsets.all(10.0),
        child: GridView.builder(
          itemCount: 25, // จำนวนรายการทั้งหมด
          
          // gridDelegate คือตัวกำหนดรูปแบบและสัดส่วนของตาราง
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,    // จำนวนคอลัมน์ในแนวขวาง (ในที่นี้คือ 2 คอลัมน์)
            crossAxisSpacing: 10, // ระยะห่างระหว่างช่องในแนวขวาง (ซ้าย-ขวา)
            mainAxisSpacing: 10,  // ระยะห่างระหว่างช่องในแนวตั้ง (บน-ล่าง)
            childAspectRatio: 1,  // สัดส่วน กว้าง:ยาว ของแต่ละช่อง (1 หมายถึงสี่เหลี่ยมจัตุรัส)
          ),
          
          // itemBuilder ทำหน้าที่สร้างแต่ละช่อง (เหมือน ListView)
          itemBuilder: (BuildContext context, int index) {
            return Card(
              color: Colors.blue.shade50,
              elevation: 2, // เพิ่มเงาเล็กน้อยให้ดูมีมิติ
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center, // จัดให้อยู่กึ่งกลาง
                children: [
                  const Icon(
                    Icons.widgets, // เปลี่ยนไอคอนได้ตามต้องการ
                    size: 40, 
                    color: Colors.blue,
                  ),
                  const SizedBox(height: 10), // เว้นระยะห่างระหว่างไอคอนกับตัวหนังสือ
                  Text(
                    "Grid Item $index", 
                    style: const TextStyle(
                      fontSize: 16, 
                      fontWeight: FontWeight.bold,
                      color: Colors.blue,
                    ), 
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
} 