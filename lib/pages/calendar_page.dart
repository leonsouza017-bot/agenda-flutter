import 'package:flutter/material.dart';
import 'package:table_calendar/table_calendar.dart';
import 'tasks_page.dart';

class CalendarPage extends StatefulWidget {
  const CalendarPage({super.key});

  @override
  State<CalendarPage>
    createState() => _CalendarPageState();
  }

class _CalendarPageState extends State<CalendarPage> {
  DateTime today = DateTime.now();
  DateTime selectedDay = DateTime.now();

  @override
  void initState() {
    super.initState();
    selectedDay = DateTime.now();
  }

@override 
Widget build(BuildContext context) {
  return Scaffold(
    backgroundColor: const Color(0xFFF8EFFF),
    appBar: AppBar(
      title: const Text('Calendário'),
      backgroundColor: Color(0xFFD946EF),
      foregroundColor: Colors.white,
    ),
    body: Padding(padding: 
    const EdgeInsets.all(16),
    child: Column(
      children: [
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            boxShadow: const [
              BoxShadow(
                color: Colors.black12,
                blurRadius: 8,
                offset: Offset(0, 4),
              ),
            ],
          ),
          child: TableCalendar(
            firstDay: 
            DateTime.utc(2020, 1, 1),
            lastDay: 
            DateTime.utc(2030, 12, 31),
            focusedDay: today,
            selectedDayPredicate: (day) {
              return
              isSameDay(selectedDay, day);
            },
            onDaySelected: (selectedDay, focusedDay) 
            {
              setState(() {
                this.selectedDay = selectedDay;
                today = focusedDay;
              });
            },
            calendarStyle: const CalendarStyle(
              todayDecoration: BoxDecoration(
                color: Color(0xFFD946EF),
                shape: BoxShape.circle,
              ),
              selectedDecoration: BoxDecoration(
                color: Color(0xFF5B0E8B),
                shape: BoxShape.circle,
              ),
            ),
            headerStyle: const HeaderStyle(
              titleCentered: true,
              formatButtonVisible: false,
            ),
          ),
        ),
        const SizedBox(height: 24,), 
        Container(
          width: double.infinity,
          padding: const
          EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: const Color(0xFFD946EF),
            borderRadius:
            BorderRadius.circular(20),
          ),
          child: Column(
            children: [
              const Text(
                'Dia selecionado', 
                style: TextStyle(
                  fontSize: 18,
                  color: Colors.white70,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                '${selectedDay!.day}/${selectedDay!.month}/${selectedDay!.year}',
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ],
          ),
        ),
        const Spacer(),

        SizedBox(
          width: double.infinity,
          height: 52,
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF5B0E8B),
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
            ),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => TasksPage(
                  dataSelecionada: selectedDay!,
                ),
              ),
            );
          },
          child: const Text(
            'Ir para tarefas',
            style: TextStyle(fontSize: 18),
          ),
         ),
         )
        ],
       ),
    ),
  );
}
}
