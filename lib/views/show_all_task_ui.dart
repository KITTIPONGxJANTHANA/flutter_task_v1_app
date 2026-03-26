import 'package:flutter/material.dart';
import 'package:flutter_task_app/models/task.dart';
import 'package:flutter_task_app/services/supabase_services.dart';
import 'package:flutter_task_app/views/add_task_ui.dart';

class ShowAllTaskUi extends StatefulWidget {
  const ShowAllTaskUi({super.key});

  @override
  State<ShowAllTaskUi> createState() => _ShowAllTaskUiState();
}

class _ShowAllTaskUiState extends State<ShowAllTaskUi> {
  final service = SupabaseServices();
  List<Task> tasks = [];

  void loadTasks() async {
    final data = await service.getTasks();

    print('DATA LENGTH: ${data.length}');
    print('DATA: $data');

    setState(() {
      tasks = data;
    });
  }

  @override
  void initState() {
    super.initState();
    loadTasks();
  }

  @override
  Widget build(BuildContext context) {
    print('TASKS IN UI: ${tasks.length}');

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.green,
        title: const Text(
          'Task Na Ja V.1',
          style: TextStyle(color: Colors.white),
        ),
        centerTitle: true,
      ),

      // 🔘 ปุ่มเพิ่มงาน
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.green,
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const AddTaskUi(),
            ),
          );
        },
        child: const Icon(Icons.add, color: Colors.white),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,

      // 📦 BODY
      body: Column(
        children: [
          const SizedBox(height: 40),

          // ✅ LOGO
          Image.asset(
            'assets/images/logo.png',
            width: 180,
            height: 180,
            fit: BoxFit.cover,
          ),

          const SizedBox(height: 20),

          // 📋 LIST TASK
          Expanded(
            child: tasks.isEmpty
                ? const Center(
                    child: Text(
                      'ไม่มีข้อมูล',
                      style: TextStyle(fontSize: 18),
                    ),
                  )
                : ListView.builder(
                    itemCount: tasks.length,
                    itemBuilder: (context, index) {
                      final task = tasks[index];

                      return Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 35,
                          vertical: 10,
                        ),
                        child: ListTile(
                          onTap: () {},

                          // 🖼️ รูป
                          leading: (task.task_imge_url ?? "").isNotEmpty
                              ? Image.network(
                                  task.task_imge_url!,
                                  width: 50,
                                  height: 50,
                                  fit: BoxFit.cover,
                                )
                              : Image.asset(
                                  'assets/images/logo.png',
                                  width: 50,
                                  height: 50,
                                  fit: BoxFit.cover,
                                ),

                          // 📝 ชื่อ
                          title: Text(
                            'งาน: ${task.task_name ?? "-"}',
                          ),

                          // 📌 สถานะ
                          subtitle: Text(
                            'สถานะ: ${task.tesk_status == true ? 'เสร็จ' : 'ยังไม่เสร็จ'}',
                          ),

                          // ℹ️ icon
                          trailing: const Icon(
                            Icons.info,
                            color: Colors.red,
                          ),

                          // 🎨 สีสลับ
                          tileColor: index % 2 == 0
                              ? Colors.green[50]
                              : Colors.pink[50],

                          contentPadding: const EdgeInsets.all(10),

                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}