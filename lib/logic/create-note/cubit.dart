import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:notes_app/data/created_data.dart';
import 'package:notes_app/logic/create-note/states.dart';

class CreateNoteCubit extends Cubit<CreateNoteStates> {
  CreateNoteCubit() : super(CreateNotesIntialState());

  Future createNote(NoteModel x) async {
    final User? user = FirebaseAuth.instance.currentUser;
    final String? uid = user?.uid;

    
    emit(CreateNotesLoadingState());
    try {
      await FirebaseFirestore.instance.collection(uid!).add(x.toJson());
      emit(CreateNotesSuccessState());
    } catch (e) {
      emit(CreateNotesErrorState(e.toString()));
    }
  }
}
