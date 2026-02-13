class CreateNoteStates {}

class CreateNotesIntialState extends CreateNoteStates {}

class CreateNotesLoadingState extends CreateNoteStates {}

class CreateNotesSuccessState extends CreateNoteStates {}

class CreateNotesErrorState extends CreateNoteStates {
  String em;
  CreateNotesErrorState(this.em);
}
