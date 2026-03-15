import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();

  final employees = FirebaseFirestore.instance.collection('employees');

  String? editId;

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    super.dispose();
  }

  void openEmployeeDialog({DocumentSnapshot? doc}) {
    if (doc != null) {
      editId = doc.id;
      nameController.text = doc['name'];
      emailController.text = doc['email'];
    } else {
      editId = null;
      nameController.clear();
      emailController.clear();
    }

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(editId == null ? "Add Employee" : "Edit Employee"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: nameController,
              decoration: const InputDecoration(labelText: 'Name'),
            ),
            TextField(
              controller: emailController,
              decoration: const InputDecoration(labelText: 'Email'),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            child: Text(editId == null ? 'Add' : 'Update'),
            onPressed: () async {
              final name = nameController.text.trim();
              final email = emailController.text.trim();

              if (name.isEmpty || email.isEmpty) return;

              try {
                if (editId == null) {
                  await employees.add({
                    'name': name,
                    'email': email,
                    'createdAt': FieldValue.serverTimestamp(),
                  });
                } else {
                  await employees.doc(editId).update({
                    'name': name,
                    'email': email,
                    'updatedAt': FieldValue.serverTimestamp(),
                  });
                }
                Navigator.pop(context);
              } catch (e) {
                debugPrint("Firestore error: $e");
              }
            },
          ),
        ],
      ),
    );
  }

  Future<void> deleteEmployee(String id) async {
    try {
      await employees.doc(id).delete();
    } catch (e) {
      debugPrint("Delete error: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        centerTitle: true,
        title: Text("Employee List"),
      ),
      body: StreamBuilder<QuerySnapshot>(
        stream: employees.orderBy('createdAt', descending: true).snapshots(),
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return Center(child: Text('Something went wrong'));
          }

          if (!snapshot.hasData) {
            return Center(child: CircularProgressIndicator());
          }

          final docs = snapshot.data!.docs;

          if (docs.isEmpty) {
            return const Center(child: Text('No employees found'));
          }

          return ListView.builder(
            itemCount: docs.length,
            itemBuilder: (context, index) {
              final doc = docs[index];
              return ListTile(
                title: Text(doc['name']),
                subtitle: Text(
                  doc['email'],
                  style: TextStyle(fontStyle: FontStyle.italic),
                ),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      onPressed: () => openEmployeeDialog(doc: doc),
                      icon: Icon(Icons.edit, color: Colors.grey),
                    ),
                    IconButton(
                      onPressed: () => deleteEmployee(doc.id),
                      icon: Icon(Icons.delete, color: Colors.red),
                    ),
                  ],
                ),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.blue,
        onPressed: () => openEmployeeDialog(),
        child: Icon(Icons.add),
      ),
    );
  }
}
