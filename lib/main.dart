import 'package:flutter/material.dart';
import 'package:flutter_seat_app/seat_bottom.dart';
import 'package:flutter_seat_app/seat_select_box.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: SeatPage());
  }
}

class SeatPage extends StatefulWidget {
  // 스테이트풀 클래스는 스테이트 클래스까지 음??
  @override
  State<SeatPage> createState() => _SeatPageState(); // State<SeatPage> 이거는 왜?
}

class _SeatPageState extends State<SeatPage> {
  int?
  selectedRow; //클래스가 바뀌었을 경우 저장이 잘안되는 경우 핫리로드 기능 이용 ( command + shift + f5 )
  int? selectedCol;

  void onSelected(int row, int col) {
    setState(() {
      selectedRow = row;
      selectedCol = col;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Seats')),
      backgroundColor: Colors.grey[200],
      body: Column(
        children: [
          SeatSelectBox(selectedCol, selectedRow, onSelected),
          SeatBottom(selectedCol, selectedRow),
        ],
      ),
    );
  }
}
