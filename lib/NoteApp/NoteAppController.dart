import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

import 'NoteApp_page.dart';
import 'NoteModel.dart';

class NoteAppController extends GetxController {
  RxList<NoteModel> noteList = <NoteModel>[].obs;

  String LOCAL_STORAGE_NAME = "NOTES_LIST";
  final box = GetStorage();
  TextEditingController titleController = TextEditingController();
  TextEditingController contentController = TextEditingController();

  @override
  void onInit(){
    super.onInit();
    getNotesFromStorage();
  }

  void addNote(){
    print(titleController.text);
    print(contentController.text);

  final  newNote = NoteModel(
    id: DateTime.now().microsecondsSinceEpoch.toString(),
    title: titleController.text,
    content: contentController.text,
    createdAt: DateTime.now().toString(),
  );
  noteList.add(newNote);
  box.write(LOCAL_STORAGE_NAME, noteList.map((e)=>e.toJson()).toList());
  //print("Notes Created");
    Get.snackbar("Success", "Notes Added Successful");
    titleController.clear();
    contentController.clear();
    //Get.back();
    Get.offAll(NoteAppPage());
}
  void getNotesFromStorage(){
    final storedNotes = box.read<List>(LOCAL_STORAGE_NAME);
    print("Stored Notes: $storedNotes");
    if(storedNotes != null){
      noteList.value = List<Map<String, dynamic>>.from(storedNotes,).map((e)=> NoteModel.fromJson(e)).toList();
    }
  }

  void deleteNote(String id) {
    noteList.removeWhere((element) => element.id == id);
    box.write(LOCAL_STORAGE_NAME, noteList.map((e) => e.toJson()).toList());
    Get.snackbar("Success", "Note Deleted Successfully",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red.withOpacity(0.1),
        colorText: Colors.red);
  }
}
