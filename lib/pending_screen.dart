import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'task_provider.dart';

class PendingScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final taskProvider = Provider.of<TaskProvider>(context);
    final pendingTasks =
        taskProvider.tasks.where((task) => !task.isDone).toList();

    return Scaffold(
      appBar: AppBar(
        title: Text('Pending Tasks'),
        backgroundColor: Color(0xFF8D6E63),
      ),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/images/todo.jpg'),
            fit: BoxFit.cover,
          ),
        ),
        child: Padding(
          padding: EdgeInsets.all(16),
          child: Container(
            padding: EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Color(0xFFFFF3E0).withOpacity(0.92),
              borderRadius: BorderRadius.circular(20),
            ),
            child: pendingTasks.isEmpty
                ? Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.inbox,
                          size: 80,
                          color: Color(0xFF6D4C41),
                        ),
                        SizedBox(height: 16),
                        Text(
                          'No pending tasks 📄',
                          style: TextStyle(
                            fontSize: 18,
                            color: Colors.brown,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  )
                : ListView.builder(
                    itemCount: pendingTasks.length,
                    itemBuilder: (context, index) {
                      final task = pendingTasks[index];
                      return Card(
                        color: Colors.white.withOpacity(0.8),
                        margin: EdgeInsets.symmetric(vertical: 8),
                        child: ListTile(
                          leading: Icon(
                            Icons.task,
                            color: Colors.brown,
                            size: 30,
                          ),
                          title: Text(
                            task.title,
                            style: TextStyle(
                              color: Colors.brown,
                              fontWeight: FontWeight.w500,
                              fontSize: 18,
                            ),
                          ),
                          trailing: Checkbox(
                            value: task.isDone,
                            onChanged: (value) {
                              taskProvider.toggleTask(task);
                            },
                            activeColor: Colors.brown,
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ),
      ),
    );
  }
}
