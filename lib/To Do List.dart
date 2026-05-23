import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  final List<Map<String, dynamic>> tasks = const [
    {
      "id": "01",
      "title": "Market Research",
      "time": "10:00 AM (10 minutes ago)",
      "status": "Done",
      "color": Colors.deepPurple,
    },
    {
      "id": "02",
      "title": "Competitive Analysis",
      "time": "12:00 PM",
      "status": "In Progress",
      "color": Colors.orange,
    },
    {
      "id": "03",
      "title": "Create Low-fidelity Wireframe",
      "time": "07:00 PM",
      "status": "To-do",
      "color": Colors.blue,
    },
    {
      "id": "04",
      "title": "How to pitch a Design Sprint",
      "time": "09:00 PM",
      "status": "To-do",
      "color": Colors.blue,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF5F5F5),

      appBar: AppBar(
        elevation: 0,
        backgroundColor: const Color(0xffF5F5F5),

        title: const Text(
          "To-Do List",
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
            fontSize: 30,
          ),
        ),
      ),

      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: tasks.length,

        itemBuilder: (context, index) {
          final task = tasks[index];

          return Container(
            margin: const EdgeInsets.only(bottom: 16),
            padding: const EdgeInsets.all(16),

            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
            ),

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                Row(
                  mainAxisAlignment:
                  MainAxisAlignment.spaceBetween,

                  children: [

                    Text(
                      "ID: ${task["id"]}",
                      style: const TextStyle(
                        color: Colors.grey,
                      ),
                    ),

                    CircleAvatar(
                      radius: 18,

                      backgroundColor:
                      task["color"].withOpacity(.15),

                      child: Icon(
                        Icons.shopping_bag,
                        color: task["color"],
                        size: 18,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 12),

                Text(
                  task["title"],
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                  ),
                ),

                const SizedBox(height: 14),

                Row(
                  mainAxisAlignment:
                  MainAxisAlignment.spaceBetween,

                  children: [

                    Row(
                      children: [

                        Icon(
                          Icons.access_time,
                          size: 18,
                          color: task["color"],
                        ),

                        const SizedBox(width: 5),

                        Text(
                          task["time"],
                          style: TextStyle(
                            color: task["color"],
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),

                    Container(
                      padding:
                      const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),

                      decoration: BoxDecoration(
                        color:
                        task["color"].withOpacity(.12),

                        borderRadius:
                        BorderRadius.circular(12),
                      ),

                      child: Text(
                        task["status"],
                        style: TextStyle(
                          color: task["color"],
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          );
        },
      ),

      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.deepPurple,

        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) =>
              const AddTaskScreen(),
            ),
          );
        },

        child: const Icon(Icons.add),
      ),
    );
  }
}

class AddTaskScreen extends StatelessWidget {
  const AddTaskScreen({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: const Color(0xffF5F5F5),

      appBar: AppBar(
        elevation: 0,
        centerTitle: true,
        backgroundColor: const Color(0xffF5F5F5),

        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },

          icon: const Icon(
            Icons.arrow_back_ios,
            color: Colors.black,
          ),
        ),

        title: const Text(
          "Add Task",
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),

        child: Column(
          children: [

            Container(
              padding: const EdgeInsets.all(16),

              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(18),
              ),

              child: TextFormField(
                decoration: const InputDecoration(
                  border: InputBorder.none,

                  labelText: "Task Group",

                  prefixIcon: Icon(
                    Icons.shopping_bag,
                    color: Colors.pink,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 20),

            Container(
              padding: const EdgeInsets.all(16),

              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(18),
              ),

              child: TextFormField(
                maxLines: 7,

                decoration: const InputDecoration(
                  border: InputBorder.none,
                  labelText: "Description",
                ),
              ),
            ),
          ],
        ),
      ),

      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(20),

        child: SizedBox(
          width: double.infinity,
          height: 60,

          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.deepPurple,

              shape: RoundedRectangleBorder(
                borderRadius:
                BorderRadius.circular(18),
              ),
            ),

            onPressed: () {},

            child: const Text(
              "Add",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ),
        ),
      ),
    );
  }
}