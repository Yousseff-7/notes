import 'package:notes_app/data/created_data.dart';

class GetNotesStates {}

class GetNotesInitialState extends GetNotesStates {}

class GetNotesLoadingState extends GetNotesStates {}

class GetNotesSuccessState extends GetNotesStates {
  List<NoteModel> data;
  GetNotesSuccessState(this.data);
}

class GetNotesErrorState extends GetNotesStates {
  final String em;
  GetNotesErrorState({required this.em});
}
