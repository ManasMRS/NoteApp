import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';

import 'NoteAppController.dart';
class AddNewNotePage extends StatelessWidget {
  const AddNewNotePage({super.key});

  @override
  Widget build(BuildContext context) {
    NoteAppController noteAppController = Get.put(NoteAppController());
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text("New Note", style: TextStyle(color: Colors.white),),
        backgroundColor: Colors.deepPurple,
      ),
      backgroundColor: Colors.deepPurple.shade100,
      body:Padding(
          padding: const EdgeInsets.all(10),
      child: Column(
          children: [
            TextField(
              controller: noteAppController.titleController,
              decoration: InputDecoration(
                hintText: 'Note Title',
                filled: true,
                fillColor: Colors.white,
                prefixIcon: Icon(Icons.title),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                )
              ),
            ),
            SizedBox(height: 10,),
            TextField(
              controller: noteAppController.contentController,
              maxLines: 10,
              decoration: InputDecoration(
                hintText: 'Note Content',
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10)
                )
              ),
            ),
            SizedBox(height: 10,),
            ElevatedButton(onPressed: (){
              noteAppController.addNote();
            },
                child:Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.save),
                    SizedBox(width: 5,),
                    Text('Save Note'),
                  ],
                ),
            ),
          ],
      ),
      ),
    );
  }
}
