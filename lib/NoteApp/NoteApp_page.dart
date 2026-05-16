import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:flutter/material.dart';
import 'package:note_app/NoteApp/AddNewNotePage.dart';
import 'package:note_app/NoteApp/NoteAppController.dart';

import 'ViewNotePage.dart';

class NoteAppPage extends StatelessWidget {
  const NoteAppPage({super.key});

  @override
  Widget build(BuildContext context) {
    NoteAppController noteAppController = Get.put(NoteAppController());
    String _formatDate(String? dateString){
      if(dateString == null || dateString.isEmpty) return "No Date";
      try{
        final date = DateTime.parse(dateString);
        return DateFormat('dd MMM yyyy, hh:mm a').format(date);
      }catch(e){
        return "Invalid Date";
      }
    }

    return Scaffold(
      backgroundColor: Colors.deepPurple.shade100,
      appBar: AppBar(
        // actions: [
        //   IconButton(onPressed: (){
        //     Get.to(Homepage());
        //   }, icon: Icon(Icons.home, color: Colors.white,))
        // ],
        centerTitle: true,
        title: const Text('Note App', style: TextStyle(color: Colors.white),),
        backgroundColor: Colors.deepPurple,
      ),
      floatingActionButton: FloatingActionButton(onPressed: (){
Get.to(AddNewNotePage());
      },child: Icon(Icons.add),),
      body: Padding(
        padding: const EdgeInsets.all(10),
        child: Obx(() => GridView.builder(
          itemCount: noteAppController.noteList.length,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
        mainAxisSpacing: 10,
        crossAxisSpacing: 10,

      ),
          itemBuilder: (context, index) {
            final note = noteAppController.noteList[index];
            return InkWell(
              onTap: () {
                Get.to(() => ViewNotePage(note: note));
              },
              child: Container(
                padding: EdgeInsets.all(8.0),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  color: Colors.white,
                ),
                child: Column(
                 children: [
                   Row(
                     children: [
                       const Icon(Icons.bookmark, color: Colors.deepPurple,),
                       const SizedBox(width: 10,),
                       Expanded(
                         child: Text(note.title ?? "No Title",
                           maxLines: 1,
                           overflow: TextOverflow.ellipsis,
                           style: const TextStyle(
                             fontWeight: FontWeight.bold,
                             fontSize: 16,
                             color: Colors.deepPurple,
                           ),),
                       ),
                       IconButton(
                         onPressed: () {
                           Get.defaultDialog(
                             title: "Delete Note",
                             middleText: "Are you sure you want to delete this note?",
                             textConfirm: "Delete",
                             textCancel: "Cancel",
                             confirmTextColor: Colors.deepPurple,
                             buttonColor: Colors.deepPurple.shade300,
                             onConfirm: () {
                               if (note.id != null) {
                                 noteAppController.deleteNote(note.id!);
                               }
                               Get.back(); // Close dialog
                             },
                           );
                         },
                         icon: const Icon(Icons.delete, color: Colors.deepPurple, size: 20,),
                         padding: EdgeInsets.zero,
                         constraints: const BoxConstraints(),
                       )
                     ],
                   ),
                   Row(
                     mainAxisAlignment: MainAxisAlignment.start,
                     children: [
                       Text( _formatDate(note.createdAt),
                         style: const TextStyle(
                           fontSize: 12,
                           color: Colors.deepPurple,
                         ),
                       )
                     ],
                   ),
                   Row(
                     children: [
                       Flexible(child: Text(note.content ?? "No Content",
                       maxLines: 8,
                           overflow: TextOverflow.ellipsis,
                         style: TextStyle(
                           fontSize: 14,
                           color: Colors.deepPurple,
                         ),
                       ))
                     ],
                   ),

                 ],
                ),
              ),
            );
          }
        ))
    )

    );
  }
}
