import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:notes_app/data/created_data.dart';
import 'package:notes_app/logic/get-note/states.dart';

class GetNoteCubit extends Cubit<GetNotesStates> {
  GetNoteCubit() : super(GetNotesInitialState());

  Future<void> getNotes() async {
    final User? user = FirebaseAuth.instance.currentUser;
    final String? uid = user?.uid;

    emit(GetNotesLoadingState());
    try {
      final response =
          await FirebaseFirestore.instance.collection(uid!).get();

      final finalResult =
          response.docs.map((doc) => NoteModel.fromJson(doc.data())).toList();

      emit(GetNotesSuccessState(finalResult));
    } catch (e) {
      emit(GetNotesErrorState(em: e.toString()));
    }
  }
}
